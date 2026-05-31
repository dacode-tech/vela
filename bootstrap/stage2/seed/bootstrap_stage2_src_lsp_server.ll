; ModuleID = 'bootstrap/stage2/src/lsp/server.vl'
source_filename = "bootstrap/stage2/src/lsp/server.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.3 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"completionProvider\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.5 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"triggerCharacters\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c":[\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.10 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"hoverProvider\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c":true,\00" }>
@.vstr.12 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"definitionProvider\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c":true,\00" }>
@.vstr.14 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"textDocumentSync\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c":1\00" }>
@.vstr.16 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"capabilities\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.19 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fn\00" }>
@.vstr.20 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"function declaration\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"pub\00" }>
@.vstr.22 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"public visibility\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.24 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"struct declaration\00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.26 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"enum declaration\00" }>
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.28 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"trait declaration\00" }>
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"impl\00" }>
@.vstr.30 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"trait implementation\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"const\00" }>
@.vstr.32 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"immutable binding\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"var\00" }>
@.vstr.34 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"mutable binding\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"if\00" }>
@.vstr.36 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"conditional branch\00" }>
@.vstr.37 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"else\00" }>
@.vstr.38 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"else branch\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"for\00" }>
@.vstr.40 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"for loop\00" }>
@.vstr.41 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"while\00" }>
@.vstr.42 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"while loop\00" }>
@.vstr.43 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"match\00" }>
@.vstr.44 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"pattern match\00" }>
@.vstr.45 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"return\00" }>
@.vstr.46 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"return value\00" }>
@.vstr.47 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"test\00" }>
@.vstr.48 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"test block\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"use\00" }>
@.vstr.50 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"import module\00" }>
@.vstr.51 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"async\00" }>
@.vstr.52 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"async function\00" }>
@.vstr.53 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"await\00" }>
@.vstr.54 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"await expression\00" }>
@.vstr.55 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"defer\00" }>
@.vstr.56 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"deferred call\00" }>
@.vstr.57 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"errdefer\00" }>
@.vstr.58 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"error deferred call\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.60 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"8-bit signed integer\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.62 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"16-bit signed integer\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.64 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"32-bit signed integer\00" }>
@.vstr.65 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.66 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"64-bit signed integer\00" }>
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.68 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"8-bit unsigned integer\00" }>
@.vstr.69 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.70 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"16-bit unsigned integer\00" }>
@.vstr.71 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.72 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"32-bit unsigned integer\00" }>
@.vstr.73 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.74 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"64-bit unsigned integer\00" }>
@.vstr.75 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.76 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"32-bit float\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.78 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"64-bit float\00" }>
@.vstr.79 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.80 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"boolean type\00" }>
@.vstr.81 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.82 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"string type\00" }>
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.84 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"byte alias\00" }>
@.vstr.85 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.86 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.87 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.88 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.89 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.90 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.91 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.92 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.93 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"jsonrpc\00" }>
@.vstr.94 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.95 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"2.0\00" }>
@.vstr.96 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.97 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"id\00" }>
@.vstr.98 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.99 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.100 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"result\00" }>
@.vstr.101 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.102 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.103 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.104 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.105 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.106 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"range\00" }>
@.vstr.107 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.108 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"start\00" }>
@.vstr.109 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.110 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.111 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.112 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.113 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.114 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.115 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.116 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"end\00" }>
@.vstr.117 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.118 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.119 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.120 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.121 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.122 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.123 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.124 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"severity\00" }>
@.vstr.125 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.126 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.127 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.128 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.129 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.130 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"source\00" }>
@.vstr.131 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.132 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"jsonrpc\00" }>
@.vstr.133 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.134 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"2.0\00" }>
@.vstr.135 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.136 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"method\00" }>
@.vstr.137 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.138 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"textDocument/publishDiagnostics\00" }>
@.vstr.139 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.140 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"params\00" }>
@.vstr.141 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.142 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"uri\00" }>
@.vstr.143 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.144 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.145 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"diagnostics\00" }>
@.vstr.146 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c":[\00" }>
@.vstr.147 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.148 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"method\00" }>
@.vstr.149 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.150 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.151 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.152 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @str_eq(i64, i64)

declare i64 @json_dq_char()

declare i64 @find_word_at(i64, i64, i64)

declare i64 @scan_and_find(i64, i64, i64)

declare i64 @cross_file_definition(i64, i64, i64)

declare i64 @use_line_goto(i64, i64, i64, i64)

define i64 @Position.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @Position.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Position.__field_get_character(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %character = load i64, ptr %f.ptr, align 8
  ret i64 %character
}

define i64 @Position.__field_set_character(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_start_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %start_line = load i64, ptr %f.ptr, align 8
  ret i64 %start_line
}

define i64 @Range.__field_set_start_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_start_character(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %start_character = load i64, ptr %f.ptr, align 8
  ret i64 %start_character
}

define i64 @Range.__field_set_start_character(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_end_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %end_line = load i64, ptr %f.ptr, align 8
  ret i64 %end_line
}

define i64 @Range.__field_set_end_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_end_character(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %end_character = load i64, ptr %f.ptr, align 8
  ret i64 %end_character
}

define i64 @Range.__field_set_end_character(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Location.__field_get_uri(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %uri = load i64, ptr %f.ptr, align 8
  ret i64 %uri
}

define i64 @Location.__field_set_uri(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Location.__field_get_range(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %range = load i64, ptr %f.ptr, align 8
  ret i64 %range
}

define i64 @Location.__field_set_range(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TextDocument.__field_get_uri(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %uri = load i64, ptr %f.ptr, align 8
  ret i64 %uri
}

define i64 @TextDocument.__field_set_uri(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TextDocument.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @TextDocument.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TextDocument.__field_get_content(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %content = load i64, ptr %f.ptr, align 8
  ret i64 %content
}

define i64 @TextDocument.__field_set_content(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TextDocument.__field_get_language_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %language_id = load i64, ptr %f.ptr, align 8
  ret i64 %language_id
}

define i64 @TextDocument.__field_set_language_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CompletionItem.__field_get_label(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %label = load i64, ptr %f.ptr, align 8
  ret i64 %label
}

define i64 @CompletionItem.__field_set_label(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CompletionItem.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @CompletionItem.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CompletionItem.__field_get_detail(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %detail = load i64, ptr %f.ptr, align 8
  ret i64 %detail
}

define i64 @CompletionItem.__field_set_detail(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CompletionItem.__field_get_insert_text(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %insert_text = load i64, ptr %f.ptr, align 8
  ret i64 %insert_text
}

define i64 @CompletionItem.__field_set_insert_text(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_range(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %range = load i64, ptr %f.ptr, align 8
  ret i64 %range
}

define i64 @Diagnostic.__field_set_range(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_severity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %severity = load i64, ptr %f.ptr, align 8
  ret i64 %severity
}

define i64 @Diagnostic.__field_set_severity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @Diagnostic.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_source(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %source = load i64, ptr %f.ptr, align 8
  ret i64 %source
}

define i64 @Diagnostic.__field_set_source(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspMessage.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @LspMessage.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspMessage.__field_get_method(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %method = load i64, ptr %f.ptr, align 8
  ret i64 %method
}

define i64 @LspMessage.__field_set_method(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspMessage.__field_get_is_notification(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %is_notification = load i64, ptr %f.ptr, align 8
  ret i64 %is_notification
}

define i64 @LspMessage.__field_set_is_notification(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspResponse.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @LspResponse.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspResponse.__field_get_result(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %result = load i64, ptr %f.ptr, align 8
  ret i64 %result
}

define i64 @LspResponse.__field_set_result(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspResponse.__field_get_error(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error = load i64, ptr %f.ptr, align 8
  ret i64 %error
}

define i64 @LspResponse.__field_set_error(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_initialized(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %initialized = load i64, ptr %f.ptr, align 8
  ret i64 %initialized
}

define i64 @LspState.__field_set_initialized(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_shutdown(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %shutdown = load i64, ptr %f.ptr, align 8
  ret i64 %shutdown
}

define i64 @LspState.__field_set_shutdown(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_doc_uris(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %doc_uris = load i64, ptr %f.ptr, align 8
  ret i64 %doc_uris
}

define i64 @LspState.__field_set_doc_uris(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_doc_contents(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %doc_contents = load i64, ptr %f.ptr, align 8
  ret i64 %doc_contents
}

define i64 @LspState.__field_set_doc_contents(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_doc_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %doc_versions = load i64, ptr %f.ptr, align 8
  ret i64 %doc_versions
}

define i64 @LspState.__field_set_doc_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_capabilities(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %capabilities = load i64, ptr %f.ptr, align 8
  ret i64 %capabilities
}

define i64 @LspState.__field_set_capabilities(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @contains_substr(i64 %0, i64 %1) !dbg !2 {
entry:
  %haystack = alloca i64, align 8
  store i64 %0, ptr %haystack, align 8
  %needle = alloca i64, align 8
  store i64 %1, ptr %needle, align 8
  %needle1 = load i64, ptr %needle, align 8, !tbaa !9
  %call = call i64 @len(i64 %needle1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %haystack2 = load i64, ptr %haystack, align 8, !dbg !13, !tbaa !9
  %call3 = call i64 @len(i64 %haystack2), !dbg !13
  %needle4 = load i64, ptr %needle, align 8, !dbg !13, !tbaa !9
  %call5 = call i64 @len(i64 %needle4), !dbg !13
  %lt = icmp slt i64 %call3, %call5, !dbg !13
  %lt.i64 = zext i1 %lt to i64, !dbg !13
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !13
  br i1 %cond6, label %then7, label %else8, !dbg !13

then7:                                            ; preds = %merge
  ret i64 0, !dbg !14

else8:                                            ; preds = %merge
  br label %merge9, !dbg !14

merge9:                                           ; preds = %else8
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !15, !tbaa !9
  %call11 = call i64 @len(i64 %haystack10), !dbg !15
  %needle12 = load i64, ptr %needle, align 8, !dbg !15, !tbaa !9
  %call13 = call i64 @len(i64 %needle12), !dbg !15
  %sub = sub i64 %call11, %call13, !dbg !15
  %add = add i64 %sub, 1, !dbg !15
  %limit = alloca i64, align 8, !dbg !15
  store i64 %add, ptr %limit, align 8, !dbg !15
    #dbg_declare(ptr %limit, !6, !DIExpression(), !16)
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17, !tbaa !9
    #dbg_declare(ptr %i, !8, !DIExpression(), !18)
  br label %while.cond, !dbg !19

while.cond:                                       ; preds = %merge29, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !19, !tbaa !9
  %lt15 = icmp slt i64 %i14, %add, !dbg !19
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !19
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !19
  br i1 %cond17, label %while.body, label %while.end, !dbg !19

while.body:                                       ; preds = %while.cond
  %haystack18 = load i64, ptr %haystack, align 8, !dbg !19, !tbaa !9
  %i19 = load i64, ptr %i, align 8, !dbg !19, !tbaa !9
  %i20 = load i64, ptr %i, align 8, !dbg !19, !tbaa !9
  %needle21 = load i64, ptr %needle, align 8, !dbg !19, !tbaa !9
  %call22 = call i64 @len(i64 %needle21), !dbg !19
  %add23 = add i64 %i20, %call22, !dbg !19
  %call24 = call i64 @slice(i64 %haystack18, i64 %i19, i64 %add23), !dbg !19
  %needle25 = load i64, ptr %needle, align 8, !dbg !19, !tbaa !9
  %streq = call i64 @str_eq(i64 %call24, i64 %needle25), !dbg !19
  %cond26 = trunc i64 %streq to i1, !dbg !19
  br i1 %cond26, label %then27, label %else28, !dbg !19

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !20

then27:                                           ; preds = %while.body
  ret i64 1, !dbg !21

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !21

merge29:                                          ; preds = %else28
  %i30 = load i64, ptr %i, align 8, !dbg !22, !tbaa !9
  %add31 = add i64 %i30, 1, !dbg !22
  store i64 %add31, ptr %i, align 8, !dbg !22, !tbaa !9
  br label %while.cond, !dbg !22
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

define internal i64 @find_doc_index(i64 %0, i64 %1) !dbg !23 {
entry:
  %state = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %state, align 8, !dbg !20
  %uri = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %uri, align 8, !dbg !20
  %i = alloca i64, align 8, !dbg !26
  store i64 0, ptr %i, align 8, !dbg !26, !tbaa !9
    #dbg_declare(ptr %i, !25, !DIExpression(), !27)
  br label %while.cond, !dbg !28

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !28, !tbaa !9
  %state2 = load i64, ptr %state, align 8, !dbg !28, !tbaa !9
  %s.ptr = inttoptr i64 %state2 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !28
  %doc_uris = load i64, ptr %field, align 8, !dbg !28
  %call = call i64 @List.len(i64 %doc_uris), !dbg !28
  %lt = icmp slt i64 %i1, %call, !dbg !28
  %lt.i64 = zext i1 %lt to i64, !dbg !28
  %cond = trunc i64 %lt.i64 to i1, !dbg !28
  br i1 %cond, label %while.body, label %while.end, !dbg !28

while.body:                                       ; preds = %while.cond
  %state3 = load i64, ptr %state, align 8, !dbg !28, !tbaa !9
  %s.ptr4 = inttoptr i64 %state3 to ptr, !dbg !28
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !28
  %doc_uris6 = load i64, ptr %field5, align 8, !dbg !28
  %i7 = load i64, ptr %i, align 8, !dbg !28, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %doc_uris6, i64 %i7), !dbg !28
  %uri8 = load i64, ptr %uri, align 8, !dbg !28, !tbaa !9
  %call9 = call i64 @str_eq(i64 %tget, i64 %uri8), !dbg !28
  %eq = icmp eq i64 %call9, 1, !dbg !28
  %eq.i64 = zext i1 %eq to i64, !dbg !28
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !28
  br i1 %cond10, label %then, label %else, !dbg !28

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !29

then:                                             ; preds = %while.body
  %i11 = load i64, ptr %i, align 8, !dbg !30, !tbaa !9
  ret i64 %i11, !dbg !30

else:                                             ; preds = %while.body
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !31, !tbaa !9
  %add = add i64 %i12, 1, !dbg !31
  store i64 %add, ptr %i, align 8, !dbg !31, !tbaa !9
  br label %while.cond, !dbg !31
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @make_completion(i64 %0, i64 %1, i64 %2) !dbg !32 {
entry:
  %label = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %label, align 8, !dbg !29
  %kind = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %kind, align 8, !dbg !29
  %detail = alloca i64, align 8, !dbg !29
  store i64 %2, ptr %detail, align 8, !dbg !29
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %label1 = load i64, ptr %label, align 8, !dbg !33, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !33
  store i64 %label1, ptr %field, align 8, !dbg !33
  %kind2 = load i64, ptr %kind, align 8, !dbg !33, !tbaa !9
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !33
  store i64 %kind2, ptr %field3, align 8, !dbg !33
  %detail4 = load i64, ptr %detail, align 8, !dbg !33, !tbaa !9
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !33
  store i64 %detail4, ptr %field5, align 8, !dbg !33
  %label6 = load i64, ptr %label, align 8, !dbg !33, !tbaa !9
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !33
  store i64 %label6, ptr %field7, align 8, !dbg !33
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !33
  ret i64 %struct.i64, !dbg !33
}

declare noalias ptr @malloc(i32)

define i64 @create_lsp_state() !dbg !34 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !35
  store i64 0, ptr %field, align 8, !dbg !35
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !35
  store i64 0, ptr %field1, align 8, !dbg !35
  %call = call i64 @List.new(), !dbg !35
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !35
  store i64 %call, ptr %field2, align 8, !dbg !35
  %call3 = call i64 @List.new(), !dbg !35
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !35
  store i64 %call3, ptr %field4, align 8, !dbg !35
  %call5 = call i64 @List.new(), !dbg !35
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !35
  store i64 %call5, ptr %field6, align 8, !dbg !35
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !35
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !35
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !35
  ret i64 %struct.i64, !dbg !35
}

declare i64 @List.new()

define i64 @handle_initialize(i64 %0) !dbg !36 {
entry:
  %state = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %state, align 8, !dbg !35
  %lb = alloca i64, align 8, !dbg !42
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !42
    #dbg_declare(ptr %lb, !38, !DIExpression(), !43)
  %rb = alloca i64, align 8, !dbg !44
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !44
    #dbg_declare(ptr %rb, !39, !DIExpression(), !45)
  %call = call i64 @json_dq_char(), !dbg !46
  %q = alloca i64, align 8, !dbg !46
  store i64 %call, ptr %q, align 8, !dbg !46
    #dbg_declare(ptr %q, !40, !DIExpression(), !47)
  %state1 = load i64, ptr %state, align 8, !dbg !48, !tbaa !9
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  store i64 1, ptr %field, align 8, !dbg !48
  %caps = alloca i64, align 8, !dbg !49
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call), !dbg !49
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !49
  %concat3 = call i64 @__vela_string_concat(i64 %concat2, i64 %call), !dbg !49
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !49
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !49
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 %call), !dbg !49
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !49
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 %call), !dbg !49
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !49
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 %call), !dbg !49
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !49
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 %call), !dbg !49
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !49
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !49
  store i64 %concat14, ptr %caps, align 8, !dbg !49, !tbaa !9
    #dbg_declare(ptr %caps, !41, !DIExpression(), !50)
  %caps15 = load i64, ptr %caps, align 8, !dbg !51, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %caps15), !dbg !51
  %concat16 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !51
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 %call), !dbg !51
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !51
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 %call), !dbg !51
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !51
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 %call), !dbg !51
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !51
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 %call), !dbg !51
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !51
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 %call), !dbg !51
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !51
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 %call), !dbg !51
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !51
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !51
  store i64 %concat29, ptr %caps, align 8, !dbg !51, !tbaa !9
  %caps30 = load i64, ptr %caps, align 8, !dbg !52, !tbaa !9
  %state31 = load i64, ptr %state, align 8, !dbg !52, !tbaa !9
  %s.ptr32 = inttoptr i64 %state31 to ptr, !dbg !52
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 5, !dbg !52
  store i64 %caps30, ptr %field33, align 8, !dbg !52
  %concat34 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call), !dbg !53
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !53
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 %call), !dbg !53
  %concat37 = call i64 @__vela_string_concat(i64 %concat36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !53
  %caps38 = load i64, ptr %caps, align 8, !dbg !53, !tbaa !9
  %istr39 = call i64 @__vela_i64_to_string(i64 %caps38), !dbg !53
  %concat40 = call i64 @__vela_string_concat(i64 %concat37, i64 %istr39), !dbg !53
  %concat41 = call i64 @__vela_string_concat(i64 %concat40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !53
  ret i64 %concat41, !dbg !53
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @handle_shutdown(i64 %0) !dbg !54 {
entry:
  %state = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %state, align 8, !dbg !53
  %state1 = load i64, ptr %state, align 8, !dbg !55, !tbaa !9
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !55
  store i64 1, ptr %field, align 8, !dbg !55
  %state2 = load i64, ptr %state, align 8, !dbg !56, !tbaa !9
  %s.ptr3 = inttoptr i64 %state2 to ptr, !dbg !56
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !56
  store i64 0, ptr %field4, align 8, !dbg !56
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !57
}

define i64 @handle_did_open(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !58 {
entry:
  %state = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %state, align 8, !dbg !57
  %uri = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %uri, align 8, !dbg !57
  %text = alloca i64, align 8, !dbg !57
  store i64 %2, ptr %text, align 8, !dbg !57
  %version = alloca i64, align 8, !dbg !57
  store i64 %3, ptr %version, align 8, !dbg !57
  %state1 = load i64, ptr %state, align 8, !dbg !57, !tbaa !9
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !57
  %doc_uris = load i64, ptr %field, align 8, !dbg !57
  %uri2 = load i64, ptr %uri, align 8, !dbg !57, !tbaa !9
  %call = call i64 @List.push(i64 %doc_uris, i64 %uri2), !dbg !57
  %state3 = load i64, ptr %state, align 8, !dbg !57, !tbaa !9
  %s.ptr4 = inttoptr i64 %state3 to ptr, !dbg !57
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !57
  %doc_contents = load i64, ptr %field5, align 8, !dbg !57
  %text6 = load i64, ptr %text, align 8, !dbg !57, !tbaa !9
  %call7 = call i64 @List.push(i64 %doc_contents, i64 %text6), !dbg !57
  %state8 = load i64, ptr %state, align 8, !dbg !57, !tbaa !9
  %s.ptr9 = inttoptr i64 %state8 to ptr, !dbg !57
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !57
  %doc_versions = load i64, ptr %field10, align 8, !dbg !57
  %version11 = load i64, ptr %version, align 8, !dbg !57, !tbaa !9
  %call12 = call i64 @List.push(i64 %doc_versions, i64 %version11), !dbg !57
  ret i64 %call12, !dbg !57
}

declare i64 @List.push(i64, i64)

define i64 @handle_did_change(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !59 {
entry:
  %state = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %state, align 8, !dbg !57
  %uri = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %uri, align 8, !dbg !57
  %text = alloca i64, align 8, !dbg !57
  store i64 %2, ptr %text, align 8, !dbg !57
  %version = alloca i64, align 8, !dbg !57
  store i64 %3, ptr %version, align 8, !dbg !57
  %new_uris = alloca i64, align 8, !dbg !65
  %call = call i64 @List.new(), !dbg !65
  store i64 %call, ptr %new_uris, align 8, !dbg !65, !tbaa !9
    #dbg_declare(ptr %new_uris, !61, !DIExpression(), !66)
  %new_contents = alloca i64, align 8, !dbg !67
  %call1 = call i64 @List.new(), !dbg !67
  store i64 %call1, ptr %new_contents, align 8, !dbg !67, !tbaa !9
    #dbg_declare(ptr %new_contents, !62, !DIExpression(), !68)
  %new_versions = alloca i64, align 8, !dbg !69
  %call2 = call i64 @List.new(), !dbg !69
  store i64 %call2, ptr %new_versions, align 8, !dbg !69, !tbaa !9
    #dbg_declare(ptr %new_versions, !63, !DIExpression(), !70)
  %i = alloca i64, align 8, !dbg !71
  store i64 0, ptr %i, align 8, !dbg !71, !tbaa !9
    #dbg_declare(ptr %i, !64, !DIExpression(), !72)
  br label %while.cond, !dbg !73

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !73, !tbaa !9
  %state4 = load i64, ptr %state, align 8, !dbg !73, !tbaa !9
  %s.ptr = inttoptr i64 %state4 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !73
  %doc_uris = load i64, ptr %field, align 8, !dbg !73
  %call5 = call i64 @List.len(i64 %doc_uris), !dbg !73
  %lt = icmp slt i64 %i3, %call5, !dbg !73
  %lt.i64 = zext i1 %lt to i64, !dbg !73
  %cond = trunc i64 %lt.i64 to i1, !dbg !73
  br i1 %cond, label %while.body, label %while.end, !dbg !73

while.body:                                       ; preds = %while.cond
  %state6 = load i64, ptr %state, align 8, !dbg !73, !tbaa !9
  %s.ptr7 = inttoptr i64 %state6 to ptr, !dbg !73
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !73
  %doc_uris9 = load i64, ptr %field8, align 8, !dbg !73
  %i10 = load i64, ptr %i, align 8, !dbg !73, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %doc_uris9, i64 %i10), !dbg !73
  %uri11 = load i64, ptr %uri, align 8, !dbg !73, !tbaa !9
  %call12 = call i64 @str_eq(i64 %tget, i64 %uri11), !dbg !73
  %eq = icmp eq i64 %call12, 1, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond13, label %then, label %else, !dbg !73

while.end:                                        ; preds = %while.cond
  %new_uris46 = load i64, ptr %new_uris, align 8, !dbg !74, !tbaa !9
  %state47 = load i64, ptr %state, align 8, !dbg !74, !tbaa !9
  %s.ptr48 = inttoptr i64 %state47 to ptr, !dbg !74
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !74
  store i64 %new_uris46, ptr %field49, align 8, !dbg !74
  %new_contents50 = load i64, ptr %new_contents, align 8, !dbg !75, !tbaa !9
  %state51 = load i64, ptr %state, align 8, !dbg !75, !tbaa !9
  %s.ptr52 = inttoptr i64 %state51 to ptr, !dbg !75
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 3, !dbg !75
  store i64 %new_contents50, ptr %field53, align 8, !dbg !75
  %new_versions54 = load i64, ptr %new_versions, align 8, !dbg !76, !tbaa !9
  %state55 = load i64, ptr %state, align 8, !dbg !76, !tbaa !9
  %s.ptr56 = inttoptr i64 %state55 to ptr, !dbg !76
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 4, !dbg !76
  store i64 %new_versions54, ptr %field57, align 8, !dbg !76
  ret i64 %new_versions54, !dbg !76

then:                                             ; preds = %while.body
  %new_uris14 = load i64, ptr %new_uris, align 8, !dbg !73, !tbaa !9
  %uri15 = load i64, ptr %uri, align 8, !dbg !73, !tbaa !9
  %call16 = call i64 @List.push(i64 %new_uris14, i64 %uri15), !dbg !73
  %new_contents17 = load i64, ptr %new_contents, align 8, !dbg !73, !tbaa !9
  %text18 = load i64, ptr %text, align 8, !dbg !73, !tbaa !9
  %call19 = call i64 @List.push(i64 %new_contents17, i64 %text18), !dbg !73
  %new_versions20 = load i64, ptr %new_versions, align 8, !dbg !73, !tbaa !9
  %version21 = load i64, ptr %version, align 8, !dbg !73, !tbaa !9
  %call22 = call i64 @List.push(i64 %new_versions20, i64 %version21), !dbg !73
  br label %merge, !dbg !73

else:                                             ; preds = %while.body
  %new_uris23 = load i64, ptr %new_uris, align 8, !dbg !73, !tbaa !9
  %state24 = load i64, ptr %state, align 8, !dbg !73, !tbaa !9
  %s.ptr25 = inttoptr i64 %state24 to ptr, !dbg !73
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !73
  %doc_uris27 = load i64, ptr %field26, align 8, !dbg !73
  %i28 = load i64, ptr %i, align 8, !dbg !73, !tbaa !9
  %tget29 = call i64 @__typed_list_get_8(i64 %doc_uris27, i64 %i28), !dbg !73
  %call30 = call i64 @List.push(i64 %new_uris23, i64 %tget29), !dbg !73
  %new_contents31 = load i64, ptr %new_contents, align 8, !dbg !73, !tbaa !9
  %state32 = load i64, ptr %state, align 8, !dbg !73, !tbaa !9
  %s.ptr33 = inttoptr i64 %state32 to ptr, !dbg !73
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !73
  %doc_contents = load i64, ptr %field34, align 8, !dbg !73
  %i35 = load i64, ptr %i, align 8, !dbg !73, !tbaa !9
  %tget36 = call i64 @__typed_list_get_8(i64 %doc_contents, i64 %i35), !dbg !73
  %call37 = call i64 @List.push(i64 %new_contents31, i64 %tget36), !dbg !73
  %new_versions38 = load i64, ptr %new_versions, align 8, !dbg !73, !tbaa !9
  %state39 = load i64, ptr %state, align 8, !dbg !73, !tbaa !9
  %s.ptr40 = inttoptr i64 %state39 to ptr, !dbg !73
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !73
  %doc_versions = load i64, ptr %field41, align 8, !dbg !73
  %i42 = load i64, ptr %i, align 8, !dbg !73, !tbaa !9
  %tget43 = call i64 @__typed_list_get_8(i64 %doc_versions, i64 %i42), !dbg !73
  %call44 = call i64 @List.push(i64 %new_versions38, i64 %tget43), !dbg !73
  br label %merge, !dbg !73

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call22, %then ], [ %call44, %else ], !dbg !73
  %i45 = load i64, ptr %i, align 8, !dbg !77, !tbaa !9
  %add = add i64 %i45, 1, !dbg !77
  store i64 %add, ptr %i, align 8, !dbg !77, !tbaa !9
  br label %while.cond, !dbg !77
}

define i64 @handle_did_close(i64 %0, i64 %1) !dbg !78 {
entry:
  %state = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %state, align 8, !dbg !76
  %uri = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %uri, align 8, !dbg !76
  %new_uris = alloca i64, align 8, !dbg !84
  %call = call i64 @List.new(), !dbg !84
  store i64 %call, ptr %new_uris, align 8, !dbg !84, !tbaa !9
    #dbg_declare(ptr %new_uris, !80, !DIExpression(), !85)
  %new_contents = alloca i64, align 8, !dbg !86
  %call1 = call i64 @List.new(), !dbg !86
  store i64 %call1, ptr %new_contents, align 8, !dbg !86, !tbaa !9
    #dbg_declare(ptr %new_contents, !81, !DIExpression(), !87)
  %new_versions = alloca i64, align 8, !dbg !88
  %call2 = call i64 @List.new(), !dbg !88
  store i64 %call2, ptr %new_versions, align 8, !dbg !88, !tbaa !9
    #dbg_declare(ptr %new_versions, !82, !DIExpression(), !89)
  %i = alloca i64, align 8, !dbg !90
  store i64 0, ptr %i, align 8, !dbg !90, !tbaa !9
    #dbg_declare(ptr %i, !83, !DIExpression(), !91)
  br label %while.cond, !dbg !92

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !92, !tbaa !9
  %state4 = load i64, ptr %state, align 8, !dbg !92, !tbaa !9
  %s.ptr = inttoptr i64 %state4 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !92
  %doc_uris = load i64, ptr %field, align 8, !dbg !92
  %call5 = call i64 @List.len(i64 %doc_uris), !dbg !92
  %lt = icmp slt i64 %i3, %call5, !dbg !92
  %lt.i64 = zext i1 %lt to i64, !dbg !92
  %cond = trunc i64 %lt.i64 to i1, !dbg !92
  br i1 %cond, label %while.body, label %while.end, !dbg !92

while.body:                                       ; preds = %while.cond
  %state6 = load i64, ptr %state, align 8, !dbg !92, !tbaa !9
  %s.ptr7 = inttoptr i64 %state6 to ptr, !dbg !92
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !92
  %doc_uris9 = load i64, ptr %field8, align 8, !dbg !92
  %i10 = load i64, ptr %i, align 8, !dbg !92, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %doc_uris9, i64 %i10), !dbg !92
  %uri11 = load i64, ptr %uri, align 8, !dbg !92, !tbaa !9
  %call12 = call i64 @str_eq(i64 %tget, i64 %uri11), !dbg !92
  %eq = icmp eq i64 %call12, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond13, label %then, label %else, !dbg !92

while.end:                                        ; preds = %while.cond
  %new_uris37 = load i64, ptr %new_uris, align 8, !dbg !93, !tbaa !9
  %state38 = load i64, ptr %state, align 8, !dbg !93, !tbaa !9
  %s.ptr39 = inttoptr i64 %state38 to ptr, !dbg !93
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !93
  store i64 %new_uris37, ptr %field40, align 8, !dbg !93
  %new_contents41 = load i64, ptr %new_contents, align 8, !dbg !94, !tbaa !9
  %state42 = load i64, ptr %state, align 8, !dbg !94, !tbaa !9
  %s.ptr43 = inttoptr i64 %state42 to ptr, !dbg !94
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 3, !dbg !94
  store i64 %new_contents41, ptr %field44, align 8, !dbg !94
  %new_versions45 = load i64, ptr %new_versions, align 8, !dbg !95, !tbaa !9
  %state46 = load i64, ptr %state, align 8, !dbg !95, !tbaa !9
  %s.ptr47 = inttoptr i64 %state46 to ptr, !dbg !95
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 4, !dbg !95
  store i64 %new_versions45, ptr %field48, align 8, !dbg !95
  ret i64 %new_versions45, !dbg !95

then:                                             ; preds = %while.body
  %new_uris14 = load i64, ptr %new_uris, align 8, !dbg !92, !tbaa !9
  %state15 = load i64, ptr %state, align 8, !dbg !92, !tbaa !9
  %s.ptr16 = inttoptr i64 %state15 to ptr, !dbg !92
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !92
  %doc_uris18 = load i64, ptr %field17, align 8, !dbg !92
  %i19 = load i64, ptr %i, align 8, !dbg !92, !tbaa !9
  %tget20 = call i64 @__typed_list_get_8(i64 %doc_uris18, i64 %i19), !dbg !92
  %call21 = call i64 @List.push(i64 %new_uris14, i64 %tget20), !dbg !92
  %new_contents22 = load i64, ptr %new_contents, align 8, !dbg !92, !tbaa !9
  %state23 = load i64, ptr %state, align 8, !dbg !92, !tbaa !9
  %s.ptr24 = inttoptr i64 %state23 to ptr, !dbg !92
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !92
  %doc_contents = load i64, ptr %field25, align 8, !dbg !92
  %i26 = load i64, ptr %i, align 8, !dbg !92, !tbaa !9
  %tget27 = call i64 @__typed_list_get_8(i64 %doc_contents, i64 %i26), !dbg !92
  %call28 = call i64 @List.push(i64 %new_contents22, i64 %tget27), !dbg !92
  %new_versions29 = load i64, ptr %new_versions, align 8, !dbg !92, !tbaa !9
  %state30 = load i64, ptr %state, align 8, !dbg !92, !tbaa !9
  %s.ptr31 = inttoptr i64 %state30 to ptr, !dbg !92
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !92
  %doc_versions = load i64, ptr %field32, align 8, !dbg !92
  %i33 = load i64, ptr %i, align 8, !dbg !92, !tbaa !9
  %tget34 = call i64 @__typed_list_get_8(i64 %doc_versions, i64 %i33), !dbg !92
  %call35 = call i64 @List.push(i64 %new_versions29, i64 %tget34), !dbg !92
  br label %merge, !dbg !92

else:                                             ; preds = %while.body
  br label %merge, !dbg !92

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call35, %then ], [ 0, %else ], !dbg !92
  %i36 = load i64, ptr %i, align 8, !dbg !96, !tbaa !9
  %add = add i64 %i36, 1, !dbg !96
  store i64 %add, ptr %i, align 8, !dbg !96, !tbaa !9
  br label %while.cond, !dbg !96
}

define i64 @get_vela_keywords() !dbg !97 {
entry:
  %items = alloca i64, align 8, !dbg !100
  %call = call i64 @List.new(), !dbg !100
  store i64 %call, ptr %items, align 8, !dbg !100, !tbaa !9
    #dbg_declare(ptr %items, !99, !DIExpression(), !101)
  %items1 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call2 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !100
  %call3 = call i64 @List.push(i64 %items1, i64 %call2), !dbg !100
  %items4 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call5 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !100
  %call6 = call i64 @List.push(i64 %items4, i64 %call5), !dbg !100
  %items7 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call8 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !100
  %call9 = call i64 @List.push(i64 %items7, i64 %call8), !dbg !100
  %items10 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call11 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !100
  %call12 = call i64 @List.push(i64 %items10, i64 %call11), !dbg !100
  %items13 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call14 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !100
  %call15 = call i64 @List.push(i64 %items13, i64 %call14), !dbg !100
  %items16 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call17 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !100
  %call18 = call i64 @List.push(i64 %items16, i64 %call17), !dbg !100
  %items19 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call20 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !100
  %call21 = call i64 @List.push(i64 %items19, i64 %call20), !dbg !100
  %items22 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call23 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !100
  %call24 = call i64 @List.push(i64 %items22, i64 %call23), !dbg !100
  %items25 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call26 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !100
  %call27 = call i64 @List.push(i64 %items25, i64 %call26), !dbg !100
  %items28 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call29 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !100
  %call30 = call i64 @List.push(i64 %items28, i64 %call29), !dbg !100
  %items31 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call32 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !100
  %call33 = call i64 @List.push(i64 %items31, i64 %call32), !dbg !100
  %items34 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call35 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !100
  %call36 = call i64 @List.push(i64 %items34, i64 %call35), !dbg !100
  %items37 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call38 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !100
  %call39 = call i64 @List.push(i64 %items37, i64 %call38), !dbg !100
  %items40 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call41 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !100
  %call42 = call i64 @List.push(i64 %items40, i64 %call41), !dbg !100
  %items43 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call44 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !100
  %call45 = call i64 @List.push(i64 %items43, i64 %call44), !dbg !100
  %items46 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call47 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !100
  %call48 = call i64 @List.push(i64 %items46, i64 %call47), !dbg !100
  %items49 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call50 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !100
  %call51 = call i64 @List.push(i64 %items49, i64 %call50), !dbg !100
  %items52 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call53 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !100
  %call54 = call i64 @List.push(i64 %items52, i64 %call53), !dbg !100
  %items55 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call56 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !100
  %call57 = call i64 @List.push(i64 %items55, i64 %call56), !dbg !100
  %items58 = load i64, ptr %items, align 8, !dbg !100, !tbaa !9
  %call59 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !100
  %call60 = call i64 @List.push(i64 %items58, i64 %call59), !dbg !100
  %items61 = load i64, ptr %items, align 8, !dbg !102, !tbaa !9
  ret i64 %items61, !dbg !102
}

define i64 @get_builtin_types() !dbg !103 {
entry:
  %items = alloca i64, align 8, !dbg !106
  %call = call i64 @List.new(), !dbg !106
  store i64 %call, ptr %items, align 8, !dbg !106, !tbaa !9
    #dbg_declare(ptr %items, !105, !DIExpression(), !107)
  %items1 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call2 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !106
  %call3 = call i64 @List.push(i64 %items1, i64 %call2), !dbg !106
  %items4 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call5 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !106
  %call6 = call i64 @List.push(i64 %items4, i64 %call5), !dbg !106
  %items7 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call8 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !106
  %call9 = call i64 @List.push(i64 %items7, i64 %call8), !dbg !106
  %items10 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call11 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !106
  %call12 = call i64 @List.push(i64 %items10, i64 %call11), !dbg !106
  %items13 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call14 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !106
  %call15 = call i64 @List.push(i64 %items13, i64 %call14), !dbg !106
  %items16 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call17 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !106
  %call18 = call i64 @List.push(i64 %items16, i64 %call17), !dbg !106
  %items19 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call20 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !106
  %call21 = call i64 @List.push(i64 %items19, i64 %call20), !dbg !106
  %items22 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call23 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !106
  %call24 = call i64 @List.push(i64 %items22, i64 %call23), !dbg !106
  %items25 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call26 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !106
  %call27 = call i64 @List.push(i64 %items25, i64 %call26), !dbg !106
  %items28 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call29 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !106
  %call30 = call i64 @List.push(i64 %items28, i64 %call29), !dbg !106
  %items31 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call32 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !106
  %call33 = call i64 @List.push(i64 %items31, i64 %call32), !dbg !106
  %items34 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call35 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !106
  %call36 = call i64 @List.push(i64 %items34, i64 %call35), !dbg !106
  %items37 = load i64, ptr %items, align 8, !dbg !106, !tbaa !9
  %call38 = call i64 @make_completion(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !106
  %call39 = call i64 @List.push(i64 %items37, i64 %call38), !dbg !106
  %items40 = load i64, ptr %items, align 8, !dbg !108, !tbaa !9
  ret i64 %items40, !dbg !108
}

define i64 @handle_completion(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !109 {
entry:
  %state = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %state, align 8, !dbg !108
  %uri = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %uri, align 8, !dbg !108
  %line = alloca i64, align 8, !dbg !108
  store i64 %2, ptr %line, align 8, !dbg !108
  %col = alloca i64, align 8, !dbg !108
  store i64 %3, ptr %col, align 8, !dbg !108
  %result = alloca i64, align 8, !dbg !115
  %call = call i64 @List.new(), !dbg !115
  store i64 %call, ptr %result, align 8, !dbg !115, !tbaa !9
    #dbg_declare(ptr %result, !111, !DIExpression(), !116)
  %call1 = call i64 @get_vela_keywords(), !dbg !117
  %keywords = alloca i64, align 8, !dbg !117
  store i64 %call1, ptr %keywords, align 8, !dbg !117
    #dbg_declare(ptr %keywords, !112, !DIExpression(), !118)
  %i = alloca i64, align 8, !dbg !119
  store i64 0, ptr %i, align 8, !dbg !119, !tbaa !9
    #dbg_declare(ptr %i, !113, !DIExpression(), !120)
  br label %while.cond, !dbg !121

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !121, !tbaa !9
  %call3 = call i64 @List.len(i64 %call1), !dbg !121
  %lt = icmp slt i64 %i2, %call3, !dbg !121
  %lt.i64 = zext i1 %lt to i64, !dbg !121
  %cond = trunc i64 %lt.i64 to i1, !dbg !121
  br i1 %cond, label %while.body, label %while.end, !dbg !121

while.body:                                       ; preds = %while.cond
  %result4 = load i64, ptr %result, align 8, !dbg !121, !tbaa !9
  %i5 = load i64, ptr %i, align 8, !dbg !121, !tbaa !9
  %idx = call i64 @List.__index(i64 %call1, i64 %i5), !dbg !121
  %call6 = call i64 @List.push(i64 %result4, i64 %idx), !dbg !121
  %i7 = load i64, ptr %i, align 8, !dbg !122, !tbaa !9
  %add = add i64 %i7, 1, !dbg !122
  store i64 %add, ptr %i, align 8, !dbg !122, !tbaa !9
  br label %while.cond, !dbg !122

while.end:                                        ; preds = %while.cond
  %call8 = call i64 @get_builtin_types(), !dbg !123
  %types = alloca i64, align 8, !dbg !123
  store i64 %call8, ptr %types, align 8, !dbg !123
    #dbg_declare(ptr %types, !114, !DIExpression(), !124)
  store i64 0, ptr %i, align 8, !dbg !125, !tbaa !9
  br label %while.cond9, !dbg !126

while.cond9:                                      ; preds = %while.body10, %while.end
  %i12 = load i64, ptr %i, align 8, !dbg !126, !tbaa !9
  %call13 = call i64 @List.len(i64 %call8), !dbg !126
  %lt14 = icmp slt i64 %i12, %call13, !dbg !126
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !126
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !126
  br i1 %cond16, label %while.body10, label %while.end11, !dbg !126

while.body10:                                     ; preds = %while.cond9
  %result17 = load i64, ptr %result, align 8, !dbg !126, !tbaa !9
  %i18 = load i64, ptr %i, align 8, !dbg !126, !tbaa !9
  %idx19 = call i64 @List.__index(i64 %call8, i64 %i18), !dbg !126
  %call20 = call i64 @List.push(i64 %result17, i64 %idx19), !dbg !126
  %i21 = load i64, ptr %i, align 8, !dbg !127, !tbaa !9
  %add22 = add i64 %i21, 1, !dbg !127
  store i64 %add22, ptr %i, align 8, !dbg !127, !tbaa !9
  br label %while.cond9, !dbg !127

while.end11:                                      ; preds = %while.cond9
  %result23 = load i64, ptr %result, align 8, !dbg !128, !tbaa !9
  ret i64 %result23, !dbg !128
}

declare i64 @List.__index(i64, i64)

define i64 @handle_hover(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !129 {
entry:
  %state = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %state, align 8, !dbg !128
  %uri = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %uri, align 8, !dbg !128
  %line = alloca i64, align 8, !dbg !128
  store i64 %2, ptr %line, align 8, !dbg !128
  %col = alloca i64, align 8, !dbg !128
  store i64 %3, ptr %col, align 8, !dbg !128
  %state1 = load i64, ptr %state, align 8, !dbg !132, !tbaa !9
  %uri2 = load i64, ptr %uri, align 8, !dbg !132, !tbaa !9
  %call = call i64 @find_doc_index(i64 %state1, i64 %uri2), !dbg !132
  %idx = alloca i64, align 8, !dbg !132
  store i64 %call, ptr %idx, align 8, !dbg !132
    #dbg_declare(ptr %idx, !131, !DIExpression(), !133)
  %lt = icmp slt i64 %call, 0, !dbg !132
  %lt.i64 = zext i1 %lt to i64, !dbg !132
  %cond = trunc i64 %lt.i64 to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !134

else:                                             ; preds = %entry
  br label %merge, !dbg !134

merge:                                            ; preds = %else
  %state3 = load i64, ptr %state, align 8, !dbg !134, !tbaa !9
  %s.ptr = inttoptr i64 %state3 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !134
  %doc_contents = load i64, ptr %field, align 8, !dbg !134
  %tget = call i64 @__typed_list_get_8(i64 %doc_contents, i64 %call), !dbg !134
  %call4 = call i64 @len(i64 %tget), !dbg !134
  %eq = icmp eq i64 %call4, 0, !dbg !134
  %eq.i64 = zext i1 %eq to i64, !dbg !134
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !134
  br i1 %cond5, label %then6, label %else7, !dbg !134

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), !dbg !135

else7:                                            ; preds = %merge
  br label %merge8, !dbg !135

merge8:                                           ; preds = %else7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !136
}

define i64 @handle_goto_definition(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !137 {
entry:
  %state = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %state, align 8, !dbg !136
  %uri = alloca i64, align 8, !dbg !136
  store i64 %1, ptr %uri, align 8, !dbg !136
  %line = alloca i64, align 8, !dbg !136
  store i64 %2, ptr %line, align 8, !dbg !136
  %col = alloca i64, align 8, !dbg !136
  store i64 %3, ptr %col, align 8, !dbg !136
  %state1 = load i64, ptr %state, align 8, !dbg !144, !tbaa !9
  %uri2 = load i64, ptr %uri, align 8, !dbg !144, !tbaa !9
  %call = call i64 @find_doc_index(i64 %state1, i64 %uri2), !dbg !144
  %idx = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %idx, align 8, !dbg !144
    #dbg_declare(ptr %idx, !139, !DIExpression(), !145)
  %lt = icmp slt i64 %call, 0, !dbg !144
  %lt.i64 = zext i1 %lt to i64, !dbg !144
  %cond = trunc i64 %lt.i64 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  %state3 = load i64, ptr %state, align 8, !dbg !147, !tbaa !9
  %s.ptr = inttoptr i64 %state3 to ptr, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !147
  %doc_contents = load i64, ptr %field, align 8, !dbg !147
  %tget = call i64 @__typed_list_get_8(i64 %doc_contents, i64 %call), !dbg !147
  %content = alloca i64, align 8, !dbg !147
  store i64 %tget, ptr %content, align 8, !dbg !147
    #dbg_declare(ptr %content, !140, !DIExpression(), !148)
  %call4 = call i64 @len(i64 %tget), !dbg !147
  %eq = icmp eq i64 %call4, 0, !dbg !147
  %eq.i64 = zext i1 %eq to i64, !dbg !147
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !147
  br i1 %cond5, label %then6, label %else7, !dbg !147

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), !dbg !149

else7:                                            ; preds = %merge
  br label %merge8, !dbg !149

merge8:                                           ; preds = %else7
  %line9 = load i64, ptr %line, align 8, !dbg !150, !tbaa !9
  %col10 = load i64, ptr %col, align 8, !dbg !150, !tbaa !9
  %call11 = call i64 @find_word_at(i64 %tget, i64 %line9, i64 %col10), !dbg !150
  %word = alloca i64, align 8, !dbg !150
  store i64 %call11, ptr %word, align 8, !dbg !150
    #dbg_declare(ptr %word, !141, !DIExpression(), !151)
  %call12 = call i64 @len(i64 %call11), !dbg !150
  %eq13 = icmp eq i64 %call12, 0, !dbg !150
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !150
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !150
  br i1 %cond15, label %then16, label %else17, !dbg !150

then16:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), !dbg !152

else17:                                           ; preds = %merge8
  br label %merge18, !dbg !152

merge18:                                          ; preds = %else17
  %uri19 = load i64, ptr %uri, align 8, !dbg !153, !tbaa !9
  %call20 = call i64 @scan_and_find(i64 %tget, i64 %uri19, i64 %call11), !dbg !153
  %local = alloca i64, align 8, !dbg !153
  store i64 %call20, ptr %local, align 8, !dbg !153
    #dbg_declare(ptr %local, !142, !DIExpression(), !154)
  %call21 = call i64 @len(i64 %call20), !dbg !153
  %gt = icmp sgt i64 %call21, 0, !dbg !153
  %gt.i64 = zext i1 %gt to i64, !dbg !153
  %cond22 = trunc i64 %gt.i64 to i1, !dbg !153
  br i1 %cond22, label %then23, label %else24, !dbg !153

then23:                                           ; preds = %merge18
  ret i64 %call20, !dbg !155

else24:                                           ; preds = %merge18
  br label %merge25, !dbg !155

merge25:                                          ; preds = %else24
  %uri26 = load i64, ptr %uri, align 8, !dbg !156, !tbaa !9
  %line27 = load i64, ptr %line, align 8, !dbg !156, !tbaa !9
  %call28 = call i64 @use_line_goto(i64 %tget, i64 %uri26, i64 %line27, i64 %call11), !dbg !156
  %use_result = alloca i64, align 8, !dbg !156
  store i64 %call28, ptr %use_result, align 8, !dbg !156
    #dbg_declare(ptr %use_result, !143, !DIExpression(), !157)
  %call29 = call i64 @len(i64 %call28), !dbg !156
  %gt30 = icmp sgt i64 %call29, 0, !dbg !156
  %gt.i6431 = zext i1 %gt30 to i64, !dbg !156
  %cond32 = trunc i64 %gt.i6431 to i1, !dbg !156
  br i1 %cond32, label %then33, label %else34, !dbg !156

then33:                                           ; preds = %merge25
  ret i64 %call28, !dbg !158

else34:                                           ; preds = %merge25
  br label %merge35, !dbg !158

merge35:                                          ; preds = %else34
  %uri36 = load i64, ptr %uri, align 8, !dbg !159, !tbaa !9
  %call37 = call i64 @cross_file_definition(i64 %tget, i64 %uri36, i64 %call11), !dbg !159
  ret i64 %call37, !dbg !159
}

define i64 @format_json_response(i64 %0, i64 %1) !dbg !160 {
entry:
  %id = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %id, align 8, !dbg !159
  %result = alloca i64, align 8, !dbg !159
  store i64 %1, ptr %result, align 8, !dbg !159
  %lb = alloca i64, align 8, !dbg !165
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !165
    #dbg_declare(ptr %lb, !162, !DIExpression(), !166)
  %rb = alloca i64, align 8, !dbg !167
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !167
    #dbg_declare(ptr %rb, !163, !DIExpression(), !168)
  %call = call i64 @json_dq_char(), !dbg !169
  %q = alloca i64, align 8, !dbg !169
  store i64 %call, ptr %q, align 8, !dbg !169
    #dbg_declare(ptr %q, !164, !DIExpression(), !170)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), i64 %call), !dbg !171
  %concat1 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !171
  %concat2 = call i64 @__vela_string_concat(i64 %concat1, i64 %call), !dbg !171
  %concat3 = call i64 @__vela_string_concat(i64 %concat2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !171
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 %call), !dbg !171
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !171
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 %call), !dbg !171
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !171
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 %call), !dbg !171
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !171
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 %call), !dbg !171
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !171
  %id12 = load i64, ptr %id, align 8, !dbg !171, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %id12), !dbg !171
  %concat13 = call i64 @__vela_string_concat(i64 %concat11, i64 %istr), !dbg !171
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !171
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 %call), !dbg !171
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !171
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 %call), !dbg !171
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !171
  %result19 = load i64, ptr %result, align 8, !dbg !171, !tbaa !9
  %concat20 = call i64 @__vela_string_concat(i64 %concat18, i64 %result19), !dbg !171
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !171
  ret i64 %concat21, !dbg !171
}

define i64 @format_diagnostics(i64 %0, i64 %1) !dbg !172 {
entry:
  %uri = alloca i64, align 8, !dbg !171
  store i64 %0, ptr %uri, align 8, !dbg !171
  %diagnostics = alloca i64, align 8, !dbg !171
  store i64 %1, ptr %diagnostics, align 8, !dbg !171
  %lb = alloca i64, align 8, !dbg !182
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !182
    #dbg_declare(ptr %lb, !174, !DIExpression(), !183)
  %rb = alloca i64, align 8, !dbg !184
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !184
    #dbg_declare(ptr %rb, !175, !DIExpression(), !185)
  %call = call i64 @json_dq_char(), !dbg !186
  %q = alloca i64, align 8, !dbg !186
  store i64 %call, ptr %q, align 8, !dbg !186
    #dbg_declare(ptr %q, !176, !DIExpression(), !187)
  %items = alloca i64, align 8, !dbg !188
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), ptr %items, align 8, !dbg !188, !tbaa !9
    #dbg_declare(ptr %items, !177, !DIExpression(), !189)
  %i = alloca i64, align 8, !dbg !190
  store i64 0, ptr %i, align 8, !dbg !190, !tbaa !9
    #dbg_declare(ptr %i, !178, !DIExpression(), !191)
  br label %while.cond, !dbg !192

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !192, !tbaa !9
  %diagnostics2 = load i64, ptr %diagnostics, align 8, !dbg !192, !tbaa !9
  %tlen = call i64 @__typed_list_len(i64 %diagnostics2), !dbg !192
  %lt = icmp slt i64 %i1, %tlen, !dbg !192
  %lt.i64 = zext i1 %lt to i64, !dbg !192
  %cond = trunc i64 %lt.i64 to i1, !dbg !192
  br i1 %cond, label %while.body, label %while.end, !dbg !192

while.body:                                       ; preds = %while.cond
  %diagnostics3 = load i64, ptr %diagnostics, align 8, !dbg !193, !tbaa !9
  %i4 = load i64, ptr %i, align 8, !dbg !193, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %diagnostics3, i64 %i4), !dbg !193
  %d = alloca i64, align 8, !dbg !193
  store i64 %tget, ptr %d, align 8, !dbg !193
    #dbg_declare(ptr %d, !179, !DIExpression(), !194)
  %i5 = load i64, ptr %i, align 8, !dbg !193, !tbaa !9
  %gt = icmp sgt i64 %i5, 0, !dbg !193
  %gt.i64 = zext i1 %gt to i64, !dbg !193
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !193
  br i1 %cond6, label %then, label %else, !dbg !193

while.end:                                        ; preds = %while.cond
  %out = alloca i64, align 8, !dbg !195
  %concat117 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), i64 %call), !dbg !195
  %concat118 = call i64 @__vela_string_concat(i64 %concat117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !195
  %concat119 = call i64 @__vela_string_concat(i64 %concat118, i64 %call), !dbg !195
  %concat120 = call i64 @__vela_string_concat(i64 %concat119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !195
  %concat121 = call i64 @__vela_string_concat(i64 %concat120, i64 %call), !dbg !195
  %concat122 = call i64 @__vela_string_concat(i64 %concat121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !195
  %concat123 = call i64 @__vela_string_concat(i64 %concat122, i64 %call), !dbg !195
  store i64 %concat123, ptr %out, align 8, !dbg !195, !tbaa !9
    #dbg_declare(ptr %out, !181, !DIExpression(), !196)
  %out124 = load i64, ptr %out, align 8, !dbg !197, !tbaa !9
  %istr125 = call i64 @__vela_i64_to_string(i64 %out124), !dbg !197
  %concat126 = call i64 @__vela_string_concat(i64 %istr125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !197
  %concat127 = call i64 @__vela_string_concat(i64 %concat126, i64 %call), !dbg !197
  %concat128 = call i64 @__vela_string_concat(i64 %concat127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64)), !dbg !197
  %concat129 = call i64 @__vela_string_concat(i64 %concat128, i64 %call), !dbg !197
  %concat130 = call i64 @__vela_string_concat(i64 %concat129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !197
  %concat131 = call i64 @__vela_string_concat(i64 %concat130, i64 %call), !dbg !197
  %concat132 = call i64 @__vela_string_concat(i64 %concat131, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !197
  %concat133 = call i64 @__vela_string_concat(i64 %concat132, i64 %call), !dbg !197
  store i64 %concat133, ptr %out, align 8, !dbg !197, !tbaa !9
  %out134 = load i64, ptr %out, align 8, !dbg !198, !tbaa !9
  %istr135 = call i64 @__vela_i64_to_string(i64 %out134), !dbg !198
  %concat136 = call i64 @__vela_string_concat(i64 %istr135, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !198
  %concat137 = call i64 @__vela_string_concat(i64 %concat136, i64 %call), !dbg !198
  %concat138 = call i64 @__vela_string_concat(i64 %concat137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !198
  %concat139 = call i64 @__vela_string_concat(i64 %concat138, i64 %call), !dbg !198
  %concat140 = call i64 @__vela_string_concat(i64 %concat139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !198
  %concat141 = call i64 @__vela_string_concat(i64 %concat140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !198
  %concat142 = call i64 @__vela_string_concat(i64 %concat141, i64 %call), !dbg !198
  %concat143 = call i64 @__vela_string_concat(i64 %concat142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !198
  %concat144 = call i64 @__vela_string_concat(i64 %concat143, i64 %call), !dbg !198
  %concat145 = call i64 @__vela_string_concat(i64 %concat144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !198
  %concat146 = call i64 @__vela_string_concat(i64 %concat145, i64 %call), !dbg !198
  %uri147 = load i64, ptr %uri, align 8, !dbg !198, !tbaa !9
  %concat148 = call i64 @__vela_string_concat(i64 %concat146, i64 %uri147), !dbg !198
  %concat149 = call i64 @__vela_string_concat(i64 %concat148, i64 %call), !dbg !198
  store i64 %concat149, ptr %out, align 8, !dbg !198, !tbaa !9
  %out150 = load i64, ptr %out, align 8, !dbg !199, !tbaa !9
  %istr151 = call i64 @__vela_i64_to_string(i64 %out150), !dbg !199
  %concat152 = call i64 @__vela_string_concat(i64 %istr151, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64)), !dbg !199
  %concat153 = call i64 @__vela_string_concat(i64 %concat152, i64 %call), !dbg !199
  %concat154 = call i64 @__vela_string_concat(i64 %concat153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !199
  %concat155 = call i64 @__vela_string_concat(i64 %concat154, i64 %call), !dbg !199
  %concat156 = call i64 @__vela_string_concat(i64 %concat155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !199
  %items157 = load i64, ptr %items, align 8, !dbg !199, !tbaa !9
  %concat158 = call i64 @__vela_string_concat(i64 %concat156, i64 %items157), !dbg !199
  %concat159 = call i64 @__vela_string_concat(i64 %concat158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !199
  %concat160 = call i64 @__vela_string_concat(i64 %concat159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !199
  %concat161 = call i64 @__vela_string_concat(i64 %concat160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !199
  store i64 %concat161, ptr %out, align 8, !dbg !199, !tbaa !9
  %out162 = load i64, ptr %out, align 8, !dbg !200, !tbaa !9
  ret i64 %out162, !dbg !200

then:                                             ; preds = %while.body
  %items7 = load i64, ptr %items, align 8, !dbg !201, !tbaa !9
  %concat = call i64 @__vela_string_concat(i64 %items7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !201
  store i64 %concat, ptr %items, align 8, !dbg !201, !tbaa !9
  br label %merge, !dbg !201

else:                                             ; preds = %while.body
  br label %merge, !dbg !201

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !201
  %entry8 = alloca i64, align 8, !dbg !202
  %concat9 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), i64 %call), !dbg !202
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !202
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 %call), !dbg !202
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !202
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !202
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 %call), !dbg !202
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !202
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 %call), !dbg !202
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !202
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !202
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 %call), !dbg !202
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !202
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 %call), !dbg !202
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !202
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !202
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !202
  %range = load i64, ptr %field, align 8, !dbg !202
  %s.ptr23 = inttoptr i64 %range to ptr, !dbg !202
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !202
  %start_line = load i64, ptr %field24, align 8, !dbg !202
  %istr = call i64 @__vela_i64_to_string(i64 %start_line), !dbg !202
  %concat25 = call i64 @__vela_string_concat(i64 %concat22, i64 %istr), !dbg !202
  store i64 %concat25, ptr %entry8, align 8, !dbg !202, !tbaa !9
    #dbg_declare(ptr %entry8, !180, !DIExpression(), !203)
  %entry26 = load i64, ptr %entry8, align 8, !dbg !204, !tbaa !9
  %istr27 = call i64 @__vela_i64_to_string(i64 %entry26), !dbg !204
  %concat28 = call i64 @__vela_string_concat(i64 %istr27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !204
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 %call), !dbg !204
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !204
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 %call), !dbg !204
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !204
  %s.ptr33 = inttoptr i64 %tget to ptr, !dbg !204
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !204
  %range35 = load i64, ptr %field34, align 8, !dbg !204
  %s.ptr36 = inttoptr i64 %range35 to ptr, !dbg !204
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !204
  %start_character = load i64, ptr %field37, align 8, !dbg !204
  %istr38 = call i64 @__vela_i64_to_string(i64 %start_character), !dbg !204
  %concat39 = call i64 @__vela_string_concat(i64 %concat32, i64 %istr38), !dbg !204
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !204
  store i64 %concat40, ptr %entry8, align 8, !dbg !204, !tbaa !9
  %entry41 = load i64, ptr %entry8, align 8, !dbg !205, !tbaa !9
  %istr42 = call i64 @__vela_i64_to_string(i64 %entry41), !dbg !205
  %concat43 = call i64 @__vela_string_concat(i64 %istr42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !205
  %concat44 = call i64 @__vela_string_concat(i64 %concat43, i64 %call), !dbg !205
  %concat45 = call i64 @__vela_string_concat(i64 %concat44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !205
  %concat46 = call i64 @__vela_string_concat(i64 %concat45, i64 %call), !dbg !205
  %concat47 = call i64 @__vela_string_concat(i64 %concat46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !205
  %concat48 = call i64 @__vela_string_concat(i64 %concat47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !205
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 %call), !dbg !205
  %concat50 = call i64 @__vela_string_concat(i64 %concat49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !205
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 %call), !dbg !205
  %concat52 = call i64 @__vela_string_concat(i64 %concat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !205
  %s.ptr53 = inttoptr i64 %tget to ptr, !dbg !205
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 0, !dbg !205
  %range55 = load i64, ptr %field54, align 8, !dbg !205
  %s.ptr56 = inttoptr i64 %range55 to ptr, !dbg !205
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !205
  %end_line = load i64, ptr %field57, align 8, !dbg !205
  %istr58 = call i64 @__vela_i64_to_string(i64 %end_line), !dbg !205
  %concat59 = call i64 @__vela_string_concat(i64 %concat52, i64 %istr58), !dbg !205
  store i64 %concat59, ptr %entry8, align 8, !dbg !205, !tbaa !9
  %entry60 = load i64, ptr %entry8, align 8, !dbg !206, !tbaa !9
  %istr61 = call i64 @__vela_i64_to_string(i64 %entry60), !dbg !206
  %concat62 = call i64 @__vela_string_concat(i64 %istr61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !206
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 %call), !dbg !206
  %concat64 = call i64 @__vela_string_concat(i64 %concat63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !206
  %concat65 = call i64 @__vela_string_concat(i64 %concat64, i64 %call), !dbg !206
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !206
  %s.ptr67 = inttoptr i64 %tget to ptr, !dbg !206
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 0, !dbg !206
  %range69 = load i64, ptr %field68, align 8, !dbg !206
  %s.ptr70 = inttoptr i64 %range69 to ptr, !dbg !206
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 3, !dbg !206
  %end_character = load i64, ptr %field71, align 8, !dbg !206
  %istr72 = call i64 @__vela_i64_to_string(i64 %end_character), !dbg !206
  %concat73 = call i64 @__vela_string_concat(i64 %concat66, i64 %istr72), !dbg !206
  %concat74 = call i64 @__vela_string_concat(i64 %concat73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !206
  %concat75 = call i64 @__vela_string_concat(i64 %concat74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !206
  store i64 %concat75, ptr %entry8, align 8, !dbg !206, !tbaa !9
  %entry76 = load i64, ptr %entry8, align 8, !dbg !207, !tbaa !9
  %istr77 = call i64 @__vela_i64_to_string(i64 %entry76), !dbg !207
  %concat78 = call i64 @__vela_string_concat(i64 %istr77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !207
  %concat79 = call i64 @__vela_string_concat(i64 %concat78, i64 %call), !dbg !207
  %concat80 = call i64 @__vela_string_concat(i64 %concat79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !207
  %concat81 = call i64 @__vela_string_concat(i64 %concat80, i64 %call), !dbg !207
  %concat82 = call i64 @__vela_string_concat(i64 %concat81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !207
  %s.ptr83 = inttoptr i64 %tget to ptr, !dbg !207
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !207
  %severity = load i64, ptr %field84, align 8, !dbg !207
  %istr85 = call i64 @__vela_i64_to_string(i64 %severity), !dbg !207
  %concat86 = call i64 @__vela_string_concat(i64 %concat82, i64 %istr85), !dbg !207
  store i64 %concat86, ptr %entry8, align 8, !dbg !207, !tbaa !9
  %entry87 = load i64, ptr %entry8, align 8, !dbg !208, !tbaa !9
  %istr88 = call i64 @__vela_i64_to_string(i64 %entry87), !dbg !208
  %concat89 = call i64 @__vela_string_concat(i64 %istr88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !208
  %concat90 = call i64 @__vela_string_concat(i64 %concat89, i64 %call), !dbg !208
  %concat91 = call i64 @__vela_string_concat(i64 %concat90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !208
  %concat92 = call i64 @__vela_string_concat(i64 %concat91, i64 %call), !dbg !208
  %concat93 = call i64 @__vela_string_concat(i64 %concat92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !208
  %concat94 = call i64 @__vela_string_concat(i64 %concat93, i64 %call), !dbg !208
  %s.ptr95 = inttoptr i64 %tget to ptr, !dbg !208
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 2, !dbg !208
  %message = load i64, ptr %field96, align 8, !dbg !208
  %concat97 = call i64 @__vela_string_concat(i64 %concat94, i64 %message), !dbg !208
  %concat98 = call i64 @__vela_string_concat(i64 %concat97, i64 %call), !dbg !208
  store i64 %concat98, ptr %entry8, align 8, !dbg !208, !tbaa !9
  %entry99 = load i64, ptr %entry8, align 8, !dbg !209, !tbaa !9
  %istr100 = call i64 @__vela_i64_to_string(i64 %entry99), !dbg !209
  %concat101 = call i64 @__vela_string_concat(i64 %istr100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !209
  %concat102 = call i64 @__vela_string_concat(i64 %concat101, i64 %call), !dbg !209
  %concat103 = call i64 @__vela_string_concat(i64 %concat102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !209
  %concat104 = call i64 @__vela_string_concat(i64 %concat103, i64 %call), !dbg !209
  %concat105 = call i64 @__vela_string_concat(i64 %concat104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !209
  %concat106 = call i64 @__vela_string_concat(i64 %concat105, i64 %call), !dbg !209
  %s.ptr107 = inttoptr i64 %tget to ptr, !dbg !209
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 3, !dbg !209
  %source = load i64, ptr %field108, align 8, !dbg !209
  %concat109 = call i64 @__vela_string_concat(i64 %concat106, i64 %source), !dbg !209
  %concat110 = call i64 @__vela_string_concat(i64 %concat109, i64 %call), !dbg !209
  %concat111 = call i64 @__vela_string_concat(i64 %concat110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !209
  store i64 %concat111, ptr %entry8, align 8, !dbg !209, !tbaa !9
  %items112 = load i64, ptr %items, align 8, !dbg !210, !tbaa !9
  %entry113 = load i64, ptr %entry8, align 8, !dbg !210, !tbaa !9
  %istr114 = call i64 @__vela_i64_to_string(i64 %entry113), !dbg !210
  %concat115 = call i64 @__vela_string_concat(i64 %items112, i64 %istr114), !dbg !210
  store i64 %concat115, ptr %items, align 8, !dbg !210, !tbaa !9
  %i116 = load i64, ptr %i, align 8, !dbg !211, !tbaa !9
  %add = add i64 %i116, 1, !dbg !211
  store i64 %add, ptr %i, align 8, !dbg !211, !tbaa !9
  br label %while.cond, !dbg !211
}

declare i64 @__typed_list_len(i64)

define i64 @parse_message_method(i64 %0) !dbg !212 {
entry:
  %raw = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %raw, align 8, !dbg !200
  %tag = alloca i64, align 8, !dbg !223
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64), ptr %tag, align 8, !dbg !223
    #dbg_declare(ptr %tag, !214, !DIExpression(), !224)
  %tlen = alloca i64, align 8, !dbg !225
  store i64 6, ptr %tlen, align 8, !dbg !225
    #dbg_declare(ptr %tlen, !215, !DIExpression(), !226)
  %raw1 = load i64, ptr %raw, align 8, !dbg !225, !tbaa !9
  %call = call i64 @len(i64 %raw1), !dbg !225
  %lt = icmp slt i64 %call, 12, !dbg !225
  %lt.i64 = zext i1 %lt to i64, !dbg !225
  %cond = trunc i64 %lt.i64 to i1, !dbg !225
  br i1 %cond, label %then, label %else, !dbg !225

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64), !dbg !227

else:                                             ; preds = %entry
  br label %merge, !dbg !227

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !228
  store i64 0, ptr %i, align 8, !dbg !228, !tbaa !9
    #dbg_declare(ptr %i, !216, !DIExpression(), !229)
  %found = alloca i64, align 8, !dbg !230
  store i64 -1, ptr %found, align 8, !dbg !230, !tbaa !9
    #dbg_declare(ptr %found, !217, !DIExpression(), !231)
  %raw2 = load i64, ptr %raw, align 8, !dbg !232, !tbaa !9
  %call3 = call i64 @len(i64 %raw2), !dbg !232
  %sub = sub i64 %call3, 6, !dbg !232
  %search_limit = alloca i64, align 8, !dbg !232
  store i64 %sub, ptr %search_limit, align 8, !dbg !232
    #dbg_declare(ptr %search_limit, !218, !DIExpression(), !233)
  br label %while.cond, !dbg !234

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !234, !tbaa !9
  %lt5 = icmp slt i64 %i4, %sub, !dbg !234
  %lt.i646 = zext i1 %lt5 to i64, !dbg !234
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !234
  br i1 %cond7, label %while.body, label %while.end, !dbg !234

while.body:                                       ; preds = %while.cond
  %raw8 = load i64, ptr %raw, align 8, !dbg !234, !tbaa !9
  %i9 = load i64, ptr %i, align 8, !dbg !234, !tbaa !9
  %i10 = load i64, ptr %i, align 8, !dbg !234, !tbaa !9
  %add = add i64 %i10, 6, !dbg !234
  %call11 = call i64 @slice(i64 %raw8, i64 %i9, i64 %add), !dbg !234
  %streq = call i64 @str_eq(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64)), !dbg !234
  %cond12 = trunc i64 %streq to i1, !dbg !234
  br i1 %cond12, label %then13, label %else14, !dbg !234

while.end:                                        ; preds = %while.cond
  %found19 = load i64, ptr %found, align 8, !dbg !235, !tbaa !9
  %lt20 = icmp slt i64 %found19, 0, !dbg !235
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !235
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !235
  br i1 %cond22, label %then23, label %else24, !dbg !235

then13:                                           ; preds = %while.body
  %i16 = load i64, ptr %i, align 8, !dbg !236, !tbaa !9
  store i64 %i16, ptr %found, align 8, !dbg !236, !tbaa !9
  store i64 %sub, ptr %i, align 8, !dbg !237, !tbaa !9
  br label %merge15, !dbg !237

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !237

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %sub, %then13 ], [ 0, %else14 ], !dbg !237
  %i17 = load i64, ptr %i, align 8, !dbg !235, !tbaa !9
  %add18 = add i64 %i17, 1, !dbg !235
  store i64 %add18, ptr %i, align 8, !dbg !235, !tbaa !9
  br label %while.cond, !dbg !235

then23:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64), !dbg !238

else24:                                           ; preds = %while.end
  br label %merge25, !dbg !238

merge25:                                          ; preds = %else24
  %j = alloca i64, align 8, !dbg !239
  %found26 = load i64, ptr %found, align 8, !dbg !239, !tbaa !9
  %add27 = add i64 %found26, 6, !dbg !239
  store i64 %add27, ptr %j, align 8, !dbg !239, !tbaa !9
    #dbg_declare(ptr %j, !219, !DIExpression(), !240)
  %found_colon = alloca i64, align 8, !dbg !241
  store i64 0, ptr %found_colon, align 8, !dbg !241, !tbaa !9
    #dbg_declare(ptr %found_colon, !220, !DIExpression(), !242)
  br label %while.cond28, !dbg !243

while.cond28:                                     ; preds = %merge48, %merge25
  %j31 = load i64, ptr %j, align 8, !dbg !243, !tbaa !9
  %raw32 = load i64, ptr %raw, align 8, !dbg !243, !tbaa !9
  %call33 = call i64 @len(i64 %raw32), !dbg !243
  %lt34 = icmp slt i64 %j31, %call33, !dbg !243
  %lt.i6435 = zext i1 %lt34 to i64, !dbg !243
  %cond36 = trunc i64 %lt.i6435 to i1, !dbg !243
  br i1 %cond36, label %while.body29, label %while.end30, !dbg !243

while.body29:                                     ; preds = %while.cond28
  %raw37 = load i64, ptr %raw, align 8, !dbg !243, !tbaa !9
  %j38 = load i64, ptr %j, align 8, !dbg !243, !tbaa !9
  %chr = call i64 @byte_at(i64 %raw37, i64 %j38), !dbg !243
  %eq = icmp eq i64 %chr, 58, !dbg !243
  %eq.i64 = zext i1 %eq to i64, !dbg !243
  %cond39 = trunc i64 %eq.i64 to i1, !dbg !243
  br i1 %cond39, label %then40, label %else41, !dbg !243

while.end30:                                      ; preds = %while.cond28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64), !dbg !244

then40:                                           ; preds = %while.body29
  store i64 1, ptr %found_colon, align 8, !dbg !245, !tbaa !9
  br label %merge42, !dbg !245

else41:                                           ; preds = %while.body29
  br label %merge42, !dbg !245

merge42:                                          ; preds = %else41, %then40
  %ifval43 = phi i64 [ 1, %then40 ], [ 0, %else41 ], !dbg !245
  %found_colon44 = load i64, ptr %found_colon, align 8, !dbg !245, !tbaa !9
  %cond45 = trunc i64 %found_colon44 to i1, !dbg !245
  br i1 %cond45, label %then46, label %else47, !dbg !245

then46:                                           ; preds = %merge42
  %raw49 = load i64, ptr %raw, align 8, !dbg !245, !tbaa !9
  %j50 = load i64, ptr %j, align 8, !dbg !245, !tbaa !9
  %chr51 = call i64 @byte_at(i64 %raw49, i64 %j50), !dbg !245
  %eq52 = icmp eq i64 %chr51, 34, !dbg !245
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !245
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !245
  br i1 %cond54, label %then55, label %else56, !dbg !245

else47:                                           ; preds = %merge42
  br label %merge48, !dbg !246

merge48:                                          ; preds = %else47, %merge57
  %ifval83 = phi i64 [ 0, %merge57 ], [ 0, %else47 ], !dbg !246
  %j84 = load i64, ptr %j, align 8, !dbg !247, !tbaa !9
  %add85 = add i64 %j84, 1, !dbg !247
  store i64 %add85, ptr %j, align 8, !dbg !247, !tbaa !9
  br label %while.cond28, !dbg !247

then55:                                           ; preds = %then46
  %j58 = load i64, ptr %j, align 8, !dbg !248, !tbaa !9
  %add59 = add i64 %j58, 1, !dbg !248
  %val_start = alloca i64, align 8, !dbg !248
  store i64 %add59, ptr %val_start, align 8, !dbg !248
    #dbg_declare(ptr %val_start, !221, !DIExpression(), !249)
  %k = alloca i64, align 8, !dbg !250
  store i64 %add59, ptr %k, align 8, !dbg !250, !tbaa !9
    #dbg_declare(ptr %k, !222, !DIExpression(), !251)
  br label %while.cond60, !dbg !252

else56:                                           ; preds = %then46
  br label %merge57, !dbg !246

merge57:                                          ; preds = %else56
  br label %merge48, !dbg !246

while.cond60:                                     ; preds = %merge77, %then55
  %k63 = load i64, ptr %k, align 8, !dbg !252, !tbaa !9
  %raw64 = load i64, ptr %raw, align 8, !dbg !252, !tbaa !9
  %call65 = call i64 @len(i64 %raw64), !dbg !252
  %lt66 = icmp slt i64 %k63, %call65, !dbg !252
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !252
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !252
  br i1 %cond68, label %while.body61, label %while.end62, !dbg !252

while.body61:                                     ; preds = %while.cond60
  %raw69 = load i64, ptr %raw, align 8, !dbg !252, !tbaa !9
  %k70 = load i64, ptr %k, align 8, !dbg !252, !tbaa !9
  %chr71 = call i64 @byte_at(i64 %raw69, i64 %k70), !dbg !252
  %eq72 = icmp eq i64 %chr71, 34, !dbg !252
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !252
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !252
  br i1 %cond74, label %then75, label %else76, !dbg !252

while.end62:                                      ; preds = %while.cond60
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64), !dbg !246

then75:                                           ; preds = %while.body61
  %raw78 = load i64, ptr %raw, align 8, !dbg !253, !tbaa !9
  %k79 = load i64, ptr %k, align 8, !dbg !253, !tbaa !9
  %call80 = call i64 @slice(i64 %raw78, i64 %add59, i64 %k79), !dbg !253
  ret i64 %call80, !dbg !253

else76:                                           ; preds = %while.body61
  br label %merge77, !dbg !253

merge77:                                          ; preds = %else76
  %k81 = load i64, ptr %k, align 8, !dbg !254, !tbaa !9
  %add82 = add i64 %k81, 1, !dbg !254
  store i64 %add82, ptr %k, align 8, !dbg !254, !tbaa !9
  br label %while.cond60, !dbg !254
}

declare i64 @byte_at(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/lsp/server.vl", directory: ".")
!2 = distinct !DISubprogram(name: "contains_substr", linkageName: "contains_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "limit", scope: !2, file: !1, line: 69, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 70, type: !7)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 67, column: 28, scope: !2)
!14 = !DILocation(line: 68, column: 40, scope: !2)
!15 = !DILocation(line: 69, column: 5, scope: !2)
!16 = !DILocation(line: 69, scope: !2)
!17 = !DILocation(line: 70, column: 5, scope: !2)
!18 = !DILocation(line: 70, scope: !2)
!19 = !DILocation(line: 71, column: 5, scope: !2)
!20 = !DILocation(line: 77, column: 5, scope: !2)
!21 = !DILocation(line: 73, column: 13, scope: !2)
!22 = !DILocation(line: 75, column: 11, scope: !2)
!23 = distinct !DISubprogram(name: "find_doc_index", linkageName: "find_doc_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25}
!25 = !DILocalVariable(name: "i", scope: !23, file: !1, line: 81, type: !7)
!26 = !DILocation(line: 81, column: 5, scope: !23)
!27 = !DILocation(line: 81, scope: !23)
!28 = !DILocation(line: 82, column: 5, scope: !23)
!29 = !DILocation(line: 86, column: 5, scope: !23)
!30 = !DILocation(line: 83, column: 50, scope: !23)
!31 = !DILocation(line: 84, column: 11, scope: !23)
!32 = distinct !DISubprogram(name: "make_completion", linkageName: "make_completion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 90, column: 5, scope: !32)
!34 = distinct !DISubprogram(name: "create_lsp_state", linkageName: "create_lsp_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 101, column: 5, scope: !34)
!36 = distinct !DISubprogram(name: "handle_initialize", linkageName: "handle_initialize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41}
!38 = !DILocalVariable(name: "lb", scope: !36, file: !1, line: 112, type: !7)
!39 = !DILocalVariable(name: "rb", scope: !36, file: !1, line: 113, type: !7)
!40 = !DILocalVariable(name: "q", scope: !36, file: !1, line: 114, type: !7)
!41 = !DILocalVariable(name: "caps", scope: !36, file: !1, line: 116, type: !7)
!42 = !DILocation(line: 112, column: 5, scope: !36)
!43 = !DILocation(line: 112, scope: !36)
!44 = !DILocation(line: 113, column: 5, scope: !36)
!45 = !DILocation(line: 113, scope: !36)
!46 = !DILocation(line: 114, column: 5, scope: !36)
!47 = !DILocation(line: 114, scope: !36)
!48 = !DILocation(line: 115, column: 23, scope: !36)
!49 = !DILocation(line: 116, column: 5, scope: !36)
!50 = !DILocation(line: 116, scope: !36)
!51 = !DILocation(line: 117, column: 10, scope: !36)
!52 = !DILocation(line: 118, column: 24, scope: !36)
!53 = !DILocation(line: 119, column: 5, scope: !36)
!54 = distinct !DISubprogram(name: "handle_shutdown", linkageName: "handle_shutdown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 123, column: 20, scope: !54)
!56 = !DILocation(line: 124, column: 23, scope: !54)
!57 = !DILocation(line: 125, column: 5, scope: !54)
!58 = distinct !DISubprogram(name: "handle_did_open", linkageName: "handle_did_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = distinct !DISubprogram(name: "handle_did_change", linkageName: "handle_did_change", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62, !63, !64}
!61 = !DILocalVariable(name: "new_uris", scope: !59, file: !1, line: 137, type: !7)
!62 = !DILocalVariable(name: "new_contents", scope: !59, file: !1, line: 138, type: !7)
!63 = !DILocalVariable(name: "new_versions", scope: !59, file: !1, line: 139, type: !7)
!64 = !DILocalVariable(name: "i", scope: !59, file: !1, line: 140, type: !7)
!65 = !DILocation(line: 137, column: 5, scope: !59)
!66 = !DILocation(line: 137, scope: !59)
!67 = !DILocation(line: 138, column: 5, scope: !59)
!68 = !DILocation(line: 138, scope: !59)
!69 = !DILocation(line: 139, column: 5, scope: !59)
!70 = !DILocation(line: 139, scope: !59)
!71 = !DILocation(line: 140, column: 5, scope: !59)
!72 = !DILocation(line: 140, scope: !59)
!73 = !DILocation(line: 141, column: 5, scope: !59)
!74 = !DILocation(line: 153, column: 20, scope: !59)
!75 = !DILocation(line: 154, column: 24, scope: !59)
!76 = !DILocation(line: 155, column: 24, scope: !59)
!77 = !DILocation(line: 151, column: 11, scope: !59)
!78 = distinct !DISubprogram(name: "handle_did_close", linkageName: "handle_did_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81, !82, !83}
!80 = !DILocalVariable(name: "new_uris", scope: !78, file: !1, line: 159, type: !7)
!81 = !DILocalVariable(name: "new_contents", scope: !78, file: !1, line: 160, type: !7)
!82 = !DILocalVariable(name: "new_versions", scope: !78, file: !1, line: 161, type: !7)
!83 = !DILocalVariable(name: "i", scope: !78, file: !1, line: 162, type: !7)
!84 = !DILocation(line: 159, column: 5, scope: !78)
!85 = !DILocation(line: 159, scope: !78)
!86 = !DILocation(line: 160, column: 5, scope: !78)
!87 = !DILocation(line: 160, scope: !78)
!88 = !DILocation(line: 161, column: 5, scope: !78)
!89 = !DILocation(line: 161, scope: !78)
!90 = !DILocation(line: 162, column: 5, scope: !78)
!91 = !DILocation(line: 162, scope: !78)
!92 = !DILocation(line: 163, column: 5, scope: !78)
!93 = !DILocation(line: 171, column: 20, scope: !78)
!94 = !DILocation(line: 172, column: 24, scope: !78)
!95 = !DILocation(line: 173, column: 24, scope: !78)
!96 = !DILocation(line: 169, column: 11, scope: !78)
!97 = distinct !DISubprogram(name: "get_vela_keywords", linkageName: "get_vela_keywords", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99}
!99 = !DILocalVariable(name: "items", scope: !97, file: !1, line: 179, type: !7)
!100 = !DILocation(line: 179, column: 5, scope: !97)
!101 = !DILocation(line: 179, scope: !97)
!102 = !DILocation(line: 200, column: 5, scope: !97)
!103 = distinct !DISubprogram(name: "get_builtin_types", linkageName: "get_builtin_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105}
!105 = !DILocalVariable(name: "items", scope: !103, file: !1, line: 204, type: !7)
!106 = !DILocation(line: 204, column: 5, scope: !103)
!107 = !DILocation(line: 204, scope: !103)
!108 = !DILocation(line: 218, column: 5, scope: !103)
!109 = distinct !DISubprogram(name: "handle_completion", linkageName: "handle_completion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113, !114}
!111 = !DILocalVariable(name: "result", scope: !109, file: !1, line: 222, type: !7)
!112 = !DILocalVariable(name: "keywords", scope: !109, file: !1, line: 223, type: !7)
!113 = !DILocalVariable(name: "i", scope: !109, file: !1, line: 224, type: !7)
!114 = !DILocalVariable(name: "types", scope: !109, file: !1, line: 229, type: !7)
!115 = !DILocation(line: 222, column: 5, scope: !109)
!116 = !DILocation(line: 222, scope: !109)
!117 = !DILocation(line: 223, column: 5, scope: !109)
!118 = !DILocation(line: 223, scope: !109)
!119 = !DILocation(line: 224, column: 5, scope: !109)
!120 = !DILocation(line: 224, scope: !109)
!121 = !DILocation(line: 225, column: 5, scope: !109)
!122 = !DILocation(line: 227, column: 11, scope: !109)
!123 = !DILocation(line: 229, column: 5, scope: !109)
!124 = !DILocation(line: 229, scope: !109)
!125 = !DILocation(line: 230, column: 7, scope: !109)
!126 = !DILocation(line: 231, column: 5, scope: !109)
!127 = !DILocation(line: 233, column: 11, scope: !109)
!128 = !DILocation(line: 235, column: 5, scope: !109)
!129 = distinct !DISubprogram(name: "handle_hover", linkageName: "handle_hover", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131}
!131 = !DILocalVariable(name: "idx", scope: !129, file: !1, line: 241, type: !7)
!132 = !DILocation(line: 241, column: 5, scope: !129)
!133 = !DILocation(line: 241, scope: !129)
!134 = !DILocation(line: 242, column: 18, scope: !129)
!135 = !DILocation(line: 243, column: 45, scope: !129)
!136 = !DILocation(line: 244, column: 5, scope: !129)
!137 = distinct !DISubprogram(name: "handle_goto_definition", linkageName: "handle_goto_definition", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140, !141, !142, !143}
!139 = !DILocalVariable(name: "idx", scope: !137, file: !1, line: 250, type: !7)
!140 = !DILocalVariable(name: "content", scope: !137, file: !1, line: 252, type: !7)
!141 = !DILocalVariable(name: "word", scope: !137, file: !1, line: 254, type: !7)
!142 = !DILocalVariable(name: "local", scope: !137, file: !1, line: 257, type: !7)
!143 = !DILocalVariable(name: "use_result", scope: !137, file: !1, line: 260, type: !7)
!144 = !DILocation(line: 250, column: 5, scope: !137)
!145 = !DILocation(line: 250, scope: !137)
!146 = !DILocation(line: 251, column: 18, scope: !137)
!147 = !DILocation(line: 252, column: 5, scope: !137)
!148 = !DILocation(line: 252, scope: !137)
!149 = !DILocation(line: 253, column: 29, scope: !137)
!150 = !DILocation(line: 254, column: 5, scope: !137)
!151 = !DILocation(line: 254, scope: !137)
!152 = !DILocation(line: 255, column: 26, scope: !137)
!153 = !DILocation(line: 257, column: 5, scope: !137)
!154 = !DILocation(line: 257, scope: !137)
!155 = !DILocation(line: 258, column: 26, scope: !137)
!156 = !DILocation(line: 260, column: 5, scope: !137)
!157 = !DILocation(line: 260, scope: !137)
!158 = !DILocation(line: 261, column: 31, scope: !137)
!159 = !DILocation(line: 263, column: 5, scope: !137)
!160 = distinct !DISubprogram(name: "format_json_response", linkageName: "format_json_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164}
!162 = !DILocalVariable(name: "lb", scope: !160, file: !1, line: 269, type: !7)
!163 = !DILocalVariable(name: "rb", scope: !160, file: !1, line: 270, type: !7)
!164 = !DILocalVariable(name: "q", scope: !160, file: !1, line: 271, type: !7)
!165 = !DILocation(line: 269, column: 5, scope: !160)
!166 = !DILocation(line: 269, scope: !160)
!167 = !DILocation(line: 270, column: 5, scope: !160)
!168 = !DILocation(line: 270, scope: !160)
!169 = !DILocation(line: 271, column: 5, scope: !160)
!170 = !DILocation(line: 271, scope: !160)
!171 = !DILocation(line: 272, column: 5, scope: !160)
!172 = distinct !DISubprogram(name: "format_diagnostics", linkageName: "format_diagnostics", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174, !175, !176, !177, !178, !179, !180, !181}
!174 = !DILocalVariable(name: "lb", scope: !172, file: !1, line: 276, type: !7)
!175 = !DILocalVariable(name: "rb", scope: !172, file: !1, line: 277, type: !7)
!176 = !DILocalVariable(name: "q", scope: !172, file: !1, line: 278, type: !7)
!177 = !DILocalVariable(name: "items", scope: !172, file: !1, line: 279, type: !7)
!178 = !DILocalVariable(name: "i", scope: !172, file: !1, line: 280, type: !7)
!179 = !DILocalVariable(name: "d", scope: !172, file: !1, line: 282, type: !7)
!180 = !DILocalVariable(name: "entry", scope: !172, file: !1, line: 284, type: !7)
!181 = !DILocalVariable(name: "out", scope: !172, file: !1, line: 294, type: !7)
!182 = !DILocation(line: 276, column: 5, scope: !172)
!183 = !DILocation(line: 276, scope: !172)
!184 = !DILocation(line: 277, column: 5, scope: !172)
!185 = !DILocation(line: 277, scope: !172)
!186 = !DILocation(line: 278, column: 5, scope: !172)
!187 = !DILocation(line: 278, scope: !172)
!188 = !DILocation(line: 279, column: 5, scope: !172)
!189 = !DILocation(line: 279, scope: !172)
!190 = !DILocation(line: 280, column: 5, scope: !172)
!191 = !DILocation(line: 280, scope: !172)
!192 = !DILocation(line: 281, column: 5, scope: !172)
!193 = !DILocation(line: 282, column: 9, scope: !172)
!194 = !DILocation(line: 282, scope: !172)
!195 = !DILocation(line: 294, column: 5, scope: !172)
!196 = !DILocation(line: 294, scope: !172)
!197 = !DILocation(line: 295, column: 9, scope: !172)
!198 = !DILocation(line: 296, column: 9, scope: !172)
!199 = !DILocation(line: 297, column: 9, scope: !172)
!200 = !DILocation(line: 298, column: 5, scope: !172)
!201 = !DILocation(line: 283, column: 26, scope: !172)
!202 = !DILocation(line: 284, column: 9, scope: !172)
!203 = !DILocation(line: 284, scope: !172)
!204 = !DILocation(line: 285, column: 15, scope: !172)
!205 = !DILocation(line: 286, column: 15, scope: !172)
!206 = !DILocation(line: 287, column: 15, scope: !172)
!207 = !DILocation(line: 288, column: 15, scope: !172)
!208 = !DILocation(line: 289, column: 15, scope: !172)
!209 = !DILocation(line: 290, column: 15, scope: !172)
!210 = !DILocation(line: 291, column: 15, scope: !172)
!211 = !DILocation(line: 292, column: 11, scope: !172)
!212 = distinct !DISubprogram(name: "parse_message_method", linkageName: "parse_message_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214, !215, !216, !217, !218, !219, !220, !221, !222}
!214 = !DILocalVariable(name: "tag", scope: !212, file: !1, line: 304, type: !7)
!215 = !DILocalVariable(name: "tlen", scope: !212, file: !1, line: 305, type: !7)
!216 = !DILocalVariable(name: "i", scope: !212, file: !1, line: 307, type: !7)
!217 = !DILocalVariable(name: "found", scope: !212, file: !1, line: 308, type: !7)
!218 = !DILocalVariable(name: "search_limit", scope: !212, file: !1, line: 309, type: !7)
!219 = !DILocalVariable(name: "j", scope: !212, file: !1, line: 319, type: !7)
!220 = !DILocalVariable(name: "found_colon", scope: !212, file: !1, line: 320, type: !7)
!221 = !DILocalVariable(name: "val_start", scope: !212, file: !1, line: 325, type: !7)
!222 = !DILocalVariable(name: "k", scope: !212, file: !1, line: 326, type: !7)
!223 = !DILocation(line: 304, column: 5, scope: !212)
!224 = !DILocation(line: 304, scope: !212)
!225 = !DILocation(line: 305, column: 5, scope: !212)
!226 = !DILocation(line: 305, scope: !212)
!227 = !DILocation(line: 306, column: 25, scope: !212)
!228 = !DILocation(line: 307, column: 5, scope: !212)
!229 = !DILocation(line: 307, scope: !212)
!230 = !DILocation(line: 308, column: 5, scope: !212)
!231 = !DILocation(line: 308, scope: !212)
!232 = !DILocation(line: 309, column: 5, scope: !212)
!233 = !DILocation(line: 309, scope: !212)
!234 = !DILocation(line: 310, column: 5, scope: !212)
!235 = !DILocation(line: 315, column: 11, scope: !212)
!236 = !DILocation(line: 312, column: 19, scope: !212)
!237 = !DILocation(line: 313, column: 15, scope: !212)
!238 = !DILocation(line: 317, column: 20, scope: !212)
!239 = !DILocation(line: 319, column: 5, scope: !212)
!240 = !DILocation(line: 319, scope: !212)
!241 = !DILocation(line: 320, column: 5, scope: !212)
!242 = !DILocation(line: 320, scope: !212)
!243 = !DILocation(line: 321, column: 5, scope: !212)
!244 = !DILocation(line: 338, column: 5, scope: !212)
!245 = !DILocation(line: 322, column: 39, scope: !212)
!246 = !DILocation(line: 333, column: 17, scope: !212)
!247 = !DILocation(line: 336, column: 11, scope: !212)
!248 = !DILocation(line: 325, column: 17, scope: !212)
!249 = !DILocation(line: 325, scope: !212)
!250 = !DILocation(line: 326, column: 17, scope: !212)
!251 = !DILocation(line: 326, scope: !212)
!252 = !DILocation(line: 327, column: 17, scope: !212)
!253 = !DILocation(line: 329, column: 25, scope: !212)
!254 = !DILocation(line: 331, column: 23, scope: !212)
