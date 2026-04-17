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
@.vstr.112 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"d.range.start_line}\00" }>
@.vstr.113 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.114 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.115 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.116 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"d.range.start_character}\00" }>
@.vstr.117 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.118 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"end\00" }>
@.vstr.119 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.120 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.121 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.122 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"d.range.end_line}\00" }>
@.vstr.123 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.124 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.125 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.126 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"d.range.end_character}\00" }>
@.vstr.127 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.128 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"severity\00" }>
@.vstr.129 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.130 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"d.severity}\00" }>
@.vstr.131 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.132 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.133 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.134 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"d.message}\00" }>
@.vstr.135 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.136 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"source\00" }>
@.vstr.137 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.138 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"d.source}\00" }>
@.vstr.139 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"jsonrpc\00" }>
@.vstr.140 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.141 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"2.0\00" }>
@.vstr.142 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.143 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"method\00" }>
@.vstr.144 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.145 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"textDocument/publishDiagnostics\00" }>
@.vstr.146 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.147 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"params\00" }>
@.vstr.148 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.149 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"uri\00" }>
@.vstr.150 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.151 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.152 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"diagnostics\00" }>
@.vstr.153 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c":[\00" }>
@.vstr.154 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.155 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"method\00" }>
@.vstr.156 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.157 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.158 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.159 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

declare i64 @str_eq(ptr, ptr)

declare ptr @json_dq_char()

declare ptr @find_word_at(ptr, i64, i64)

declare ptr @scan_and_find(ptr, ptr, ptr)

declare ptr @cross_file_definition(ptr, ptr, ptr)

declare ptr @use_line_goto(ptr, ptr, i64, ptr)

define i64 @Position.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @Position.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Position.__field_get_character(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %character = load i64, ptr %f.ptr, align 8
  ret i64 %character
}

define i64 @Position.__field_set_character(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_start_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %start_line = load i64, ptr %f.ptr, align 8
  ret i64 %start_line
}

define i64 @Range.__field_set_start_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_start_character(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %start_character = load i64, ptr %f.ptr, align 8
  ret i64 %start_character
}

define i64 @Range.__field_set_start_character(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_end_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %end_line = load i64, ptr %f.ptr, align 8
  ret i64 %end_line
}

define i64 @Range.__field_set_end_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_end_character(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %end_character = load i64, ptr %f.ptr, align 8
  ret i64 %end_character
}

define i64 @Range.__field_set_end_character(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Location.__field_get_uri(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %uri = load i64, ptr %f.ptr, align 8
  ret i64 %uri
}

define i64 @Location.__field_set_uri(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Location.__field_get_range(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %range = load i64, ptr %f.ptr, align 8
  ret i64 %range
}

define i64 @Location.__field_set_range(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TextDocument.__field_get_uri(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %uri = load i64, ptr %f.ptr, align 8
  ret i64 %uri
}

define i64 @TextDocument.__field_set_uri(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TextDocument.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @TextDocument.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TextDocument.__field_get_content(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %content = load i64, ptr %f.ptr, align 8
  ret i64 %content
}

define i64 @TextDocument.__field_set_content(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TextDocument.__field_get_language_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %language_id = load i64, ptr %f.ptr, align 8
  ret i64 %language_id
}

define i64 @TextDocument.__field_set_language_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CompletionItem.__field_get_label(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %label = load i64, ptr %f.ptr, align 8
  ret i64 %label
}

define i64 @CompletionItem.__field_set_label(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CompletionItem.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @CompletionItem.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CompletionItem.__field_get_detail(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %detail = load i64, ptr %f.ptr, align 8
  ret i64 %detail
}

define i64 @CompletionItem.__field_set_detail(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CompletionItem.__field_get_insert_text(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %insert_text = load i64, ptr %f.ptr, align 8
  ret i64 %insert_text
}

define i64 @CompletionItem.__field_set_insert_text(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_range(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %range = load i64, ptr %f.ptr, align 8
  ret i64 %range
}

define i64 @Diagnostic.__field_set_range(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_severity(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %severity = load i64, ptr %f.ptr, align 8
  ret i64 %severity
}

define i64 @Diagnostic.__field_set_severity(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @Diagnostic.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_source(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %source = load i64, ptr %f.ptr, align 8
  ret i64 %source
}

define i64 @Diagnostic.__field_set_source(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspMessage.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @LspMessage.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspMessage.__field_get_method(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %method = load i64, ptr %f.ptr, align 8
  ret i64 %method
}

define i64 @LspMessage.__field_set_method(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspMessage.__field_get_is_notification(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_notification = load i64, ptr %f.ptr, align 8
  ret i64 %is_notification
}

define i64 @LspMessage.__field_set_is_notification(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspResponse.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @LspResponse.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspResponse.__field_get_result(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %result = load i64, ptr %f.ptr, align 8
  ret i64 %result
}

define i64 @LspResponse.__field_set_result(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspResponse.__field_get_error(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %error = load i64, ptr %f.ptr, align 8
  ret i64 %error
}

define i64 @LspResponse.__field_set_error(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_initialized(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %initialized = load i64, ptr %f.ptr, align 8
  ret i64 %initialized
}

define i64 @LspState.__field_set_initialized(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_shutdown(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %shutdown = load i64, ptr %f.ptr, align 8
  ret i64 %shutdown
}

define i64 @LspState.__field_set_shutdown(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_doc_uris(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %doc_uris = load i64, ptr %f.ptr, align 8
  ret i64 %doc_uris
}

define i64 @LspState.__field_set_doc_uris(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_doc_contents(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %doc_contents = load i64, ptr %f.ptr, align 8
  ret i64 %doc_contents
}

define i64 @LspState.__field_set_doc_contents(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_doc_versions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %doc_versions = load i64, ptr %f.ptr, align 8
  ret i64 %doc_versions
}

define i64 @LspState.__field_set_doc_versions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LspState.__field_get_capabilities(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %capabilities = load i64, ptr %f.ptr, align 8
  ret i64 %capabilities
}

define i64 @LspState.__field_set_capabilities(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i1 @contains_substr(ptr %0, ptr %1) !dbg !2 {
entry:
  %haystack = alloca ptr, align 8
  store ptr %0, ptr %haystack, align 8
  %needle = alloca ptr, align 8
  store ptr %1, ptr %needle, align 8
  %needle1 = load ptr, ptr %needle, align 8
  %v.i64 = ptrtoint ptr %needle1 to i64
  %call = call i64 @len(i64 %v.i64)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 true, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %haystack2 = load ptr, ptr %haystack, align 8, !dbg !9
  %v.i643 = ptrtoint ptr %haystack2 to i64, !dbg !9
  %call4 = call i64 @len(i64 %v.i643), !dbg !9
  %needle5 = load ptr, ptr %needle, align 8, !dbg !9
  %v.i646 = ptrtoint ptr %needle5 to i64, !dbg !9
  %call7 = call i64 @len(i64 %v.i646), !dbg !9
  %lt = icmp slt i64 %call4, %call7, !dbg !9
  %lt.i64 = zext i1 %lt to i64, !dbg !9
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !9
  br i1 %cond8, label %then9, label %else10, !dbg !9

then9:                                            ; preds = %merge
  ret i1 false, !dbg !10

else10:                                           ; preds = %merge
  br label %merge11, !dbg !10

merge11:                                          ; preds = %else10
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !11
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !11
  %call14 = call i64 @len(i64 %v.i6413), !dbg !11
  %needle15 = load ptr, ptr %needle, align 8, !dbg !11
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !11
  %call17 = call i64 @len(i64 %v.i6416), !dbg !11
  %sub = sub i64 %call14, %call17, !dbg !11
  %add = add i64 %sub, 1, !dbg !11
  %limit = alloca i64, align 8, !dbg !11
  store i64 %add, ptr %limit, align 8, !dbg !11
    #dbg_declare(ptr %limit, !6, !DIExpression(), !12)
  %i = alloca i64, align 8, !dbg !13
  store i64 0, ptr %i, align 8, !dbg !13
    #dbg_declare(ptr %i, !8, !DIExpression(), !14)
  br label %while.cond, !dbg !15

while.cond:                                       ; preds = %merge36, %merge11
  %i18 = load i64, ptr %i, align 8, !dbg !15
  %lt19 = icmp slt i64 %i18, %add, !dbg !15
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !15
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !15
  br i1 %cond21, label %while.body, label %while.end, !dbg !15

while.body:                                       ; preds = %while.cond
  %haystack22 = load ptr, ptr %haystack, align 8, !dbg !15
  %v.i6423 = ptrtoint ptr %haystack22 to i64, !dbg !15
  %i24 = load i64, ptr %i, align 8, !dbg !15
  %i25 = load i64, ptr %i, align 8, !dbg !15
  %needle26 = load ptr, ptr %needle, align 8, !dbg !15
  %v.i6427 = ptrtoint ptr %needle26 to i64, !dbg !15
  %call28 = call i64 @len(i64 %v.i6427), !dbg !15
  %add29 = add i64 %i25, %call28, !dbg !15
  %call30 = call ptr @slice(i64 %v.i6423, i64 %i24, i64 %add29), !dbg !15
  %r.nat = ptrtoint ptr %call30 to i64, !dbg !15
  %needle31 = load ptr, ptr %needle, align 8, !dbg !15
  %v.i6432 = ptrtoint ptr %needle31 to i64, !dbg !15
  %streq = call i64 @str_eq(i64 %r.nat, i64 %v.i6432), !dbg !15
  %cond33 = trunc i64 %streq to i1, !dbg !15
  br i1 %cond33, label %then34, label %else35, !dbg !15

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !16

then34:                                           ; preds = %while.body
  ret i1 true, !dbg !17

else35:                                           ; preds = %while.body
  br label %merge36, !dbg !17

merge36:                                          ; preds = %else35
  %i37 = load i64, ptr %i, align 8, !dbg !18
  %add38 = add i64 %i37, 1, !dbg !18
  store i64 %add38, ptr %i, align 8, !dbg !18
  br label %while.cond, !dbg !18
}

declare i64 @len(ptr)

declare ptr @slice(ptr, i64, i64)

define internal i64 @find_doc_index(ptr %0, ptr %1) !dbg !19 {
entry:
  %state = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %state, align 8, !dbg !16
  %uri = alloca ptr, align 8, !dbg !16
  store ptr %1, ptr %uri, align 8, !dbg !16
  %i = alloca i64, align 8, !dbg !22
  store i64 0, ptr %i, align 8, !dbg !22
    #dbg_declare(ptr %i, !21, !DIExpression(), !23)
  br label %while.cond, !dbg !24

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !24
  %state2 = load ptr, ptr %state, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %state2 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !24
  %doc_uris = load i64, ptr %field, align 8, !dbg !24
  %call = call i64 @List.len(i64 %doc_uris), !dbg !24
  %lt = icmp slt i64 %i1, %call, !dbg !24
  %lt.i64 = zext i1 %lt to i64, !dbg !24
  %cond = trunc i64 %lt.i64 to i1, !dbg !24
  br i1 %cond, label %while.body, label %while.end, !dbg !24

while.body:                                       ; preds = %while.cond
  %state3 = load ptr, ptr %state, align 8, !dbg !24
  %v.i644 = ptrtoint ptr %state3 to i64, !dbg !24
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !24
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !24
  %doc_uris7 = load i64, ptr %field6, align 8, !dbg !24
  %i8 = load i64, ptr %i, align 8, !dbg !24
  %idx = call i64 @List.__index(i64 %doc_uris7, i64 %i8), !dbg !24
  %uri9 = load ptr, ptr %uri, align 8, !dbg !24
  %v.i6410 = ptrtoint ptr %uri9 to i64, !dbg !24
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !24
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !24
  %call12 = call i64 @str_eq(ptr %a.ptr, ptr %a.ptr11), !dbg !24
  %eq = icmp eq i64 %call12, 1, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !24
  br i1 %cond13, label %then, label %else, !dbg !24

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !25

then:                                             ; preds = %while.body
  %i14 = load i64, ptr %i, align 8, !dbg !26
  ret i64 %i14, !dbg !26

else:                                             ; preds = %while.body
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %i15 = load i64, ptr %i, align 8, !dbg !27
  %add = add i64 %i15, 1, !dbg !27
  store i64 %add, ptr %i, align 8, !dbg !27
  br label %while.cond, !dbg !27
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal ptr @make_completion(ptr %0, i32 %1, ptr %2) !dbg !28 {
entry:
  %label = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %label, align 8, !dbg !25
  %kind = alloca i64, align 8, !dbg !25
  %p.nat = sext i32 %1 to i64, !dbg !25
  store i64 %p.nat, ptr %kind, align 8, !dbg !25
  %detail = alloca ptr, align 8, !dbg !25
  store ptr %2, ptr %detail, align 8, !dbg !25
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %label1 = load ptr, ptr %label, align 8, !dbg !29
  %v.i64 = ptrtoint ptr %label1 to i64, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 %v.i64, ptr %field, align 8, !dbg !29
  %kind2 = load i64, ptr %kind, align 8, !dbg !29
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !29
  store i64 %kind2, ptr %field3, align 8, !dbg !29
  %detail4 = load ptr, ptr %detail, align 8, !dbg !29
  %v.i645 = ptrtoint ptr %detail4 to i64, !dbg !29
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !29
  store i64 %v.i645, ptr %field6, align 8, !dbg !29
  %label7 = load ptr, ptr %label, align 8, !dbg !29
  %v.i648 = ptrtoint ptr %label7 to i64, !dbg !29
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !29
  store i64 %v.i648, ptr %field9, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29
}

declare noalias ptr @malloc(i32)

define ptr @create_lsp_state() !dbg !30 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !31
  store i64 0, ptr %field, align 8, !dbg !31
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !31
  store i64 0, ptr %field1, align 8, !dbg !31
  %call = call i64 @List.new(), !dbg !31
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !31
  store i64 %call, ptr %field2, align 8, !dbg !31
  %call3 = call i64 @List.new(), !dbg !31
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !31
  store i64 %call3, ptr %field4, align 8, !dbg !31
  %call5 = call i64 @List.new(), !dbg !31
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !31
  store i64 %call5, ptr %field6, align 8, !dbg !31
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !31
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !31
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !31
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !31
  ret ptr %ret.ptr, !dbg !31
}

declare i64 @List.new()

define ptr @handle_initialize(ptr %0) !dbg !32 {
entry:
  %state = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %state, align 8, !dbg !31
  %lb = alloca i64, align 8, !dbg !38
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !38
    #dbg_declare(ptr %lb, !34, !DIExpression(), !39)
  %rb = alloca i64, align 8, !dbg !40
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !40
    #dbg_declare(ptr %rb, !35, !DIExpression(), !41)
  %call = call ptr @json_dq_char(), !dbg !42
  %r.nat = ptrtoint ptr %call to i64, !dbg !42
  %q = alloca i64, align 8, !dbg !42
  store i64 %r.nat, ptr %q, align 8, !dbg !42
    #dbg_declare(ptr %q, !36, !DIExpression(), !43)
  %state1 = load ptr, ptr %state, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !44
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !44
  store i64 1, ptr %field, align 8, !dbg !44
  %caps = alloca ptr, align 8, !dbg !45
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %r.nat), !dbg !45
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !45
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !45
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !45
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %r.nat), !dbg !45
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !45
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !45
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !45
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !45
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !45
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %r.nat), !dbg !45
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !45
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !45
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !45
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %r.nat), !dbg !45
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !45
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !45
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !45
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %r.nat), !dbg !45
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !45
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !45
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !45
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 %r.nat), !dbg !45
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !45
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !45
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !45
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !45
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !45
  store i64 %concat.i6427, ptr %caps, align 8, !dbg !45
    #dbg_declare(ptr %caps, !37, !DIExpression(), !46)
  %caps28 = load ptr, ptr %caps, align 8, !dbg !47
  %concat29 = call ptr @__vela_string_concat(ptr %caps28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !47
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 %r.nat), !dbg !47
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !47
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6432, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !47
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 %r.nat), !dbg !47
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !47
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !47
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 %r.nat), !dbg !47
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !47
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !47
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %r.nat), !dbg !47
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !47
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !47
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 %r.nat), !dbg !47
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !47
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !47
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 %r.nat), !dbg !47
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !47
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !47
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !47
  store i64 %concat.i6456, ptr %caps, align 8, !dbg !47
  %caps57 = load ptr, ptr %caps, align 8, !dbg !48
  %v.i6458 = ptrtoint ptr %caps57 to i64, !dbg !48
  %state59 = load ptr, ptr %state, align 8, !dbg !48
  %v.i6460 = ptrtoint ptr %state59 to i64, !dbg !48
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !48
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 5, !dbg !48
  store i64 %v.i6458, ptr %field62, align 8, !dbg !48
  %concat63 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %r.nat), !dbg !49
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !49
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !49
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !49
  %concat67 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 %r.nat), !dbg !49
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !49
  %concat69 = call ptr @__vela_string_concat(i64 %concat.i6468, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !49
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !49
  %caps71 = load ptr, ptr %caps, align 8, !dbg !49
  %concat72 = call ptr @__vela_string_concat(i64 %concat.i6470, ptr %caps71), !dbg !49
  %concat.i6473 = ptrtoint ptr %concat72 to i64, !dbg !49
  %concat74 = call ptr @__vela_string_concat(i64 %concat.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !49
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !49
  %ret.ptr = inttoptr i64 %concat.i6475 to ptr, !dbg !49
  ret ptr %ret.ptr, !dbg !49
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @handle_shutdown(ptr %0) !dbg !50 {
entry:
  %state = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %state, align 8, !dbg !49
  %state1 = load ptr, ptr %state, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !51
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !51
  store i64 1, ptr %field, align 8, !dbg !51
  %state2 = load ptr, ptr %state, align 8, !dbg !52
  %v.i643 = ptrtoint ptr %state2 to i64, !dbg !52
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !52
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !52
  store i64 0, ptr %field5, align 8, !dbg !52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !53
}

define void @handle_did_open(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !54 {
entry:
  %state = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %state, align 8, !dbg !53
  %uri = alloca ptr, align 8, !dbg !53
  store ptr %1, ptr %uri, align 8, !dbg !53
  %text = alloca ptr, align 8, !dbg !53
  store ptr %2, ptr %text, align 8, !dbg !53
  %version = alloca i64, align 8, !dbg !53
  store i64 %3, ptr %version, align 8, !dbg !53
  %state1 = load ptr, ptr %state, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !53
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !53
  %doc_uris = load i64, ptr %field, align 8, !dbg !53
  %uri2 = load ptr, ptr %uri, align 8, !dbg !53
  %v.i643 = ptrtoint ptr %uri2 to i64, !dbg !53
  %call = call i64 @List.push(i64 %doc_uris, i64 %v.i643), !dbg !53
  %state4 = load ptr, ptr %state, align 8, !dbg !53
  %v.i645 = ptrtoint ptr %state4 to i64, !dbg !53
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !53
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !53
  %doc_contents = load i64, ptr %field7, align 8, !dbg !53
  %text8 = load ptr, ptr %text, align 8, !dbg !53
  %v.i649 = ptrtoint ptr %text8 to i64, !dbg !53
  %call10 = call i64 @List.push(i64 %doc_contents, i64 %v.i649), !dbg !53
  %state11 = load ptr, ptr %state, align 8, !dbg !53
  %v.i6412 = ptrtoint ptr %state11 to i64, !dbg !53
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !53
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !53
  %doc_versions = load i64, ptr %field14, align 8, !dbg !53
  %version15 = load i64, ptr %version, align 8, !dbg !53
  %call16 = call i64 @List.push(i64 %doc_versions, i64 %version15), !dbg !53
  ret void, !dbg !53
}

declare i64 @List.push(i64, i64)

define void @handle_did_change(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !55 {
entry:
  %state = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %state, align 8, !dbg !53
  %uri = alloca ptr, align 8, !dbg !53
  store ptr %1, ptr %uri, align 8, !dbg !53
  %text = alloca ptr, align 8, !dbg !53
  store ptr %2, ptr %text, align 8, !dbg !53
  %version = alloca i64, align 8, !dbg !53
  store i64 %3, ptr %version, align 8, !dbg !53
  %new_uris = alloca i64, align 8, !dbg !61
  %call = call i64 @List.new(), !dbg !61
  store i64 %call, ptr %new_uris, align 8, !dbg !61
    #dbg_declare(ptr %new_uris, !57, !DIExpression(), !62)
  %new_contents = alloca i64, align 8, !dbg !63
  %call1 = call i64 @List.new(), !dbg !63
  store i64 %call1, ptr %new_contents, align 8, !dbg !63
    #dbg_declare(ptr %new_contents, !58, !DIExpression(), !64)
  %new_versions = alloca i64, align 8, !dbg !65
  %call2 = call i64 @List.new(), !dbg !65
  store i64 %call2, ptr %new_versions, align 8, !dbg !65
    #dbg_declare(ptr %new_versions, !59, !DIExpression(), !66)
  %i = alloca i64, align 8, !dbg !67
  store i64 0, ptr %i, align 8, !dbg !67
    #dbg_declare(ptr %i, !60, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !69
  %state4 = load ptr, ptr %state, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %state4 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !69
  %doc_uris = load i64, ptr %field, align 8, !dbg !69
  %call5 = call i64 @List.len(i64 %doc_uris), !dbg !69
  %lt = icmp slt i64 %i3, %call5, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %state6 = load ptr, ptr %state, align 8, !dbg !69
  %v.i647 = ptrtoint ptr %state6 to i64, !dbg !69
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !69
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !69
  %doc_uris10 = load i64, ptr %field9, align 8, !dbg !69
  %i11 = load i64, ptr %i, align 8, !dbg !69
  %idx = call i64 @List.__index(i64 %doc_uris10, i64 %i11), !dbg !69
  %uri12 = load ptr, ptr %uri, align 8, !dbg !69
  %v.i6413 = ptrtoint ptr %uri12 to i64, !dbg !69
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !69
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !69
  %call15 = call i64 @str_eq(ptr %a.ptr, ptr %a.ptr14), !dbg !69
  %eq = icmp eq i64 %call15, 1, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond16, label %then, label %else, !dbg !69

while.end:                                        ; preds = %while.cond
  %new_uris54 = load i64, ptr %new_uris, align 8, !dbg !70
  %state55 = load ptr, ptr %state, align 8, !dbg !70
  %v.i6456 = ptrtoint ptr %state55 to i64, !dbg !70
  %s.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !70
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 2, !dbg !70
  store i64 %new_uris54, ptr %field58, align 8, !dbg !70
  %new_contents59 = load i64, ptr %new_contents, align 8, !dbg !71
  %state60 = load ptr, ptr %state, align 8, !dbg !71
  %v.i6461 = ptrtoint ptr %state60 to i64, !dbg !71
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !71
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 3, !dbg !71
  store i64 %new_contents59, ptr %field63, align 8, !dbg !71
  %new_versions64 = load i64, ptr %new_versions, align 8, !dbg !72
  %state65 = load ptr, ptr %state, align 8, !dbg !72
  %v.i6466 = ptrtoint ptr %state65 to i64, !dbg !72
  %s.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !72
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 4, !dbg !72
  store i64 %new_versions64, ptr %field68, align 8, !dbg !72
  ret void, !dbg !72

then:                                             ; preds = %while.body
  %new_uris17 = load i64, ptr %new_uris, align 8, !dbg !69
  %uri18 = load ptr, ptr %uri, align 8, !dbg !69
  %v.i6419 = ptrtoint ptr %uri18 to i64, !dbg !69
  %call20 = call i64 @List.push(i64 %new_uris17, i64 %v.i6419), !dbg !69
  %new_contents21 = load i64, ptr %new_contents, align 8, !dbg !69
  %text22 = load ptr, ptr %text, align 8, !dbg !69
  %v.i6423 = ptrtoint ptr %text22 to i64, !dbg !69
  %call24 = call i64 @List.push(i64 %new_contents21, i64 %v.i6423), !dbg !69
  %new_versions25 = load i64, ptr %new_versions, align 8, !dbg !69
  %version26 = load i64, ptr %version, align 8, !dbg !69
  %call27 = call i64 @List.push(i64 %new_versions25, i64 %version26), !dbg !69
  br label %merge, !dbg !69

else:                                             ; preds = %while.body
  %new_uris28 = load i64, ptr %new_uris, align 8, !dbg !69
  %state29 = load ptr, ptr %state, align 8, !dbg !69
  %v.i6430 = ptrtoint ptr %state29 to i64, !dbg !69
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !69
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !69
  %doc_uris33 = load i64, ptr %field32, align 8, !dbg !69
  %i34 = load i64, ptr %i, align 8, !dbg !69
  %idx35 = call i64 @List.__index(i64 %doc_uris33, i64 %i34), !dbg !69
  %call36 = call i64 @List.push(i64 %new_uris28, i64 %idx35), !dbg !69
  %new_contents37 = load i64, ptr %new_contents, align 8, !dbg !69
  %state38 = load ptr, ptr %state, align 8, !dbg !69
  %v.i6439 = ptrtoint ptr %state38 to i64, !dbg !69
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !69
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 3, !dbg !69
  %doc_contents = load i64, ptr %field41, align 8, !dbg !69
  %i42 = load i64, ptr %i, align 8, !dbg !69
  %idx43 = call i64 @List.__index(i64 %doc_contents, i64 %i42), !dbg !69
  %call44 = call i64 @List.push(i64 %new_contents37, i64 %idx43), !dbg !69
  %new_versions45 = load i64, ptr %new_versions, align 8, !dbg !69
  %state46 = load ptr, ptr %state, align 8, !dbg !69
  %v.i6447 = ptrtoint ptr %state46 to i64, !dbg !69
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !69
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 4, !dbg !69
  %doc_versions = load i64, ptr %field49, align 8, !dbg !69
  %i50 = load i64, ptr %i, align 8, !dbg !69
  %idx51 = call i64 @List.__index(i64 %doc_versions, i64 %i50), !dbg !69
  %call52 = call i64 @List.push(i64 %new_versions45, i64 %idx51), !dbg !69
  br label %merge, !dbg !69

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call27, %then ], [ %call52, %else ], !dbg !69
  %i53 = load i64, ptr %i, align 8, !dbg !73
  %add = add i64 %i53, 1, !dbg !73
  store i64 %add, ptr %i, align 8, !dbg !73
  br label %while.cond, !dbg !73
}

define void @handle_did_close(ptr %0, ptr %1) !dbg !74 {
entry:
  %state = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %state, align 8, !dbg !72
  %uri = alloca ptr, align 8, !dbg !72
  store ptr %1, ptr %uri, align 8, !dbg !72
  %new_uris = alloca i64, align 8, !dbg !80
  %call = call i64 @List.new(), !dbg !80
  store i64 %call, ptr %new_uris, align 8, !dbg !80
    #dbg_declare(ptr %new_uris, !76, !DIExpression(), !81)
  %new_contents = alloca i64, align 8, !dbg !82
  %call1 = call i64 @List.new(), !dbg !82
  store i64 %call1, ptr %new_contents, align 8, !dbg !82
    #dbg_declare(ptr %new_contents, !77, !DIExpression(), !83)
  %new_versions = alloca i64, align 8, !dbg !84
  %call2 = call i64 @List.new(), !dbg !84
  store i64 %call2, ptr %new_versions, align 8, !dbg !84
    #dbg_declare(ptr %new_versions, !78, !DIExpression(), !85)
  %i = alloca i64, align 8, !dbg !86
  store i64 0, ptr %i, align 8, !dbg !86
    #dbg_declare(ptr %i, !79, !DIExpression(), !87)
  br label %while.cond, !dbg !88

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !88
  %state4 = load ptr, ptr %state, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %state4 to i64, !dbg !88
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !88
  %doc_uris = load i64, ptr %field, align 8, !dbg !88
  %call5 = call i64 @List.len(i64 %doc_uris), !dbg !88
  %lt = icmp slt i64 %i3, %call5, !dbg !88
  %lt.i64 = zext i1 %lt to i64, !dbg !88
  %cond = trunc i64 %lt.i64 to i1, !dbg !88
  br i1 %cond, label %while.body, label %while.end, !dbg !88

while.body:                                       ; preds = %while.cond
  %state6 = load ptr, ptr %state, align 8, !dbg !88
  %v.i647 = ptrtoint ptr %state6 to i64, !dbg !88
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !88
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !88
  %doc_uris10 = load i64, ptr %field9, align 8, !dbg !88
  %i11 = load i64, ptr %i, align 8, !dbg !88
  %idx = call i64 @List.__index(i64 %doc_uris10, i64 %i11), !dbg !88
  %uri12 = load ptr, ptr %uri, align 8, !dbg !88
  %v.i6413 = ptrtoint ptr %uri12 to i64, !dbg !88
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !88
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !88
  %call15 = call i64 @str_eq(ptr %a.ptr, ptr %a.ptr14), !dbg !88
  %eq = icmp eq i64 %call15, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond16, label %then, label %else, !dbg !88

while.end:                                        ; preds = %while.cond
  %new_uris43 = load i64, ptr %new_uris, align 8, !dbg !89
  %state44 = load ptr, ptr %state, align 8, !dbg !89
  %v.i6445 = ptrtoint ptr %state44 to i64, !dbg !89
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !89
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !89
  store i64 %new_uris43, ptr %field47, align 8, !dbg !89
  %new_contents48 = load i64, ptr %new_contents, align 8, !dbg !90
  %state49 = load ptr, ptr %state, align 8, !dbg !90
  %v.i6450 = ptrtoint ptr %state49 to i64, !dbg !90
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !90
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !90
  store i64 %new_contents48, ptr %field52, align 8, !dbg !90
  %new_versions53 = load i64, ptr %new_versions, align 8, !dbg !91
  %state54 = load ptr, ptr %state, align 8, !dbg !91
  %v.i6455 = ptrtoint ptr %state54 to i64, !dbg !91
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !91
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 4, !dbg !91
  store i64 %new_versions53, ptr %field57, align 8, !dbg !91
  ret void, !dbg !91

then:                                             ; preds = %while.body
  %new_uris17 = load i64, ptr %new_uris, align 8, !dbg !88
  %state18 = load ptr, ptr %state, align 8, !dbg !88
  %v.i6419 = ptrtoint ptr %state18 to i64, !dbg !88
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !88
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !88
  %doc_uris22 = load i64, ptr %field21, align 8, !dbg !88
  %i23 = load i64, ptr %i, align 8, !dbg !88
  %idx24 = call i64 @List.__index(i64 %doc_uris22, i64 %i23), !dbg !88
  %call25 = call i64 @List.push(i64 %new_uris17, i64 %idx24), !dbg !88
  %new_contents26 = load i64, ptr %new_contents, align 8, !dbg !88
  %state27 = load ptr, ptr %state, align 8, !dbg !88
  %v.i6428 = ptrtoint ptr %state27 to i64, !dbg !88
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !88
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 3, !dbg !88
  %doc_contents = load i64, ptr %field30, align 8, !dbg !88
  %i31 = load i64, ptr %i, align 8, !dbg !88
  %idx32 = call i64 @List.__index(i64 %doc_contents, i64 %i31), !dbg !88
  %call33 = call i64 @List.push(i64 %new_contents26, i64 %idx32), !dbg !88
  %new_versions34 = load i64, ptr %new_versions, align 8, !dbg !88
  %state35 = load ptr, ptr %state, align 8, !dbg !88
  %v.i6436 = ptrtoint ptr %state35 to i64, !dbg !88
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !88
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 4, !dbg !88
  %doc_versions = load i64, ptr %field38, align 8, !dbg !88
  %i39 = load i64, ptr %i, align 8, !dbg !88
  %idx40 = call i64 @List.__index(i64 %doc_versions, i64 %i39), !dbg !88
  %call41 = call i64 @List.push(i64 %new_versions34, i64 %idx40), !dbg !88
  br label %merge, !dbg !88

else:                                             ; preds = %while.body
  br label %merge, !dbg !88

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call41, %then ], [ 0, %else ], !dbg !88
  %i42 = load i64, ptr %i, align 8, !dbg !92
  %add = add i64 %i42, 1, !dbg !92
  store i64 %add, ptr %i, align 8, !dbg !92
  br label %while.cond, !dbg !92
}

define ptr @get_vela_keywords() !dbg !93 {
entry:
  %items = alloca i64, align 8, !dbg !96
  %call = call i64 @List.new(), !dbg !96
  store i64 %call, ptr %items, align 8, !dbg !96
    #dbg_declare(ptr %items, !95, !DIExpression(), !97)
  %items1 = load i64, ptr %items, align 8, !dbg !96
  %call2 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !96
  %call3 = call i64 @List.push(i64 %items1, i64 %r.nat), !dbg !96
  %items4 = load i64, ptr %items, align 8, !dbg !96
  %call5 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !96
  %call7 = call i64 @List.push(i64 %items4, i64 %r.nat6), !dbg !96
  %items8 = load i64, ptr %items, align 8, !dbg !96
  %call9 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !96
  %call11 = call i64 @List.push(i64 %items8, i64 %r.nat10), !dbg !96
  %items12 = load i64, ptr %items, align 8, !dbg !96
  %call13 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !96
  %call15 = call i64 @List.push(i64 %items12, i64 %r.nat14), !dbg !96
  %items16 = load i64, ptr %items, align 8, !dbg !96
  %call17 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !96
  %call19 = call i64 @List.push(i64 %items16, i64 %r.nat18), !dbg !96
  %items20 = load i64, ptr %items, align 8, !dbg !96
  %call21 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !96
  %call23 = call i64 @List.push(i64 %items20, i64 %r.nat22), !dbg !96
  %items24 = load i64, ptr %items, align 8, !dbg !96
  %call25 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !96
  %call27 = call i64 @List.push(i64 %items24, i64 %r.nat26), !dbg !96
  %items28 = load i64, ptr %items, align 8, !dbg !96
  %call29 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !96
  %call31 = call i64 @List.push(i64 %items28, i64 %r.nat30), !dbg !96
  %items32 = load i64, ptr %items, align 8, !dbg !96
  %call33 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !96
  %call35 = call i64 @List.push(i64 %items32, i64 %r.nat34), !dbg !96
  %items36 = load i64, ptr %items, align 8, !dbg !96
  %call37 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !96
  %call39 = call i64 @List.push(i64 %items36, i64 %r.nat38), !dbg !96
  %items40 = load i64, ptr %items, align 8, !dbg !96
  %call41 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !96
  %call43 = call i64 @List.push(i64 %items40, i64 %r.nat42), !dbg !96
  %items44 = load i64, ptr %items, align 8, !dbg !96
  %call45 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !96
  %call47 = call i64 @List.push(i64 %items44, i64 %r.nat46), !dbg !96
  %items48 = load i64, ptr %items, align 8, !dbg !96
  %call49 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !96
  %call51 = call i64 @List.push(i64 %items48, i64 %r.nat50), !dbg !96
  %items52 = load i64, ptr %items, align 8, !dbg !96
  %call53 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat54 = ptrtoint ptr %call53 to i64, !dbg !96
  %call55 = call i64 @List.push(i64 %items52, i64 %r.nat54), !dbg !96
  %items56 = load i64, ptr %items, align 8, !dbg !96
  %call57 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !96
  %call59 = call i64 @List.push(i64 %items56, i64 %r.nat58), !dbg !96
  %items60 = load i64, ptr %items, align 8, !dbg !96
  %call61 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat62 = ptrtoint ptr %call61 to i64, !dbg !96
  %call63 = call i64 @List.push(i64 %items60, i64 %r.nat62), !dbg !96
  %items64 = load i64, ptr %items, align 8, !dbg !96
  %call65 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat66 = ptrtoint ptr %call65 to i64, !dbg !96
  %call67 = call i64 @List.push(i64 %items64, i64 %r.nat66), !dbg !96
  %items68 = load i64, ptr %items, align 8, !dbg !96
  %call69 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat70 = ptrtoint ptr %call69 to i64, !dbg !96
  %call71 = call i64 @List.push(i64 %items68, i64 %r.nat70), !dbg !96
  %items72 = load i64, ptr %items, align 8, !dbg !96
  %call73 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat74 = ptrtoint ptr %call73 to i64, !dbg !96
  %call75 = call i64 @List.push(i64 %items72, i64 %r.nat74), !dbg !96
  %items76 = load i64, ptr %items, align 8, !dbg !96
  %call77 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), i32 14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat78 = ptrtoint ptr %call77 to i64, !dbg !96
  %call79 = call i64 @List.push(i64 %items76, i64 %r.nat78), !dbg !96
  %items80 = load i64, ptr %items, align 8, !dbg !98
  %ret.ptr = inttoptr i64 %items80 to ptr, !dbg !98
  ret ptr %ret.ptr, !dbg !98
}

define ptr @get_builtin_types() !dbg !99 {
entry:
  %items = alloca i64, align 8, !dbg !102
  %call = call i64 @List.new(), !dbg !102
  store i64 %call, ptr %items, align 8, !dbg !102
    #dbg_declare(ptr %items, !101, !DIExpression(), !103)
  %items1 = load i64, ptr %items, align 8, !dbg !102
  %call2 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !102
  %call3 = call i64 @List.push(i64 %items1, i64 %r.nat), !dbg !102
  %items4 = load i64, ptr %items, align 8, !dbg !102
  %call5 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !102
  %call7 = call i64 @List.push(i64 %items4, i64 %r.nat6), !dbg !102
  %items8 = load i64, ptr %items, align 8, !dbg !102
  %call9 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !102
  %call11 = call i64 @List.push(i64 %items8, i64 %r.nat10), !dbg !102
  %items12 = load i64, ptr %items, align 8, !dbg !102
  %call13 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !102
  %call15 = call i64 @List.push(i64 %items12, i64 %r.nat14), !dbg !102
  %items16 = load i64, ptr %items, align 8, !dbg !102
  %call17 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !102
  %call19 = call i64 @List.push(i64 %items16, i64 %r.nat18), !dbg !102
  %items20 = load i64, ptr %items, align 8, !dbg !102
  %call21 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !102
  %call23 = call i64 @List.push(i64 %items20, i64 %r.nat22), !dbg !102
  %items24 = load i64, ptr %items, align 8, !dbg !102
  %call25 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !102
  %call27 = call i64 @List.push(i64 %items24, i64 %r.nat26), !dbg !102
  %items28 = load i64, ptr %items, align 8, !dbg !102
  %call29 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !102
  %call31 = call i64 @List.push(i64 %items28, i64 %r.nat30), !dbg !102
  %items32 = load i64, ptr %items, align 8, !dbg !102
  %call33 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !102
  %call35 = call i64 @List.push(i64 %items32, i64 %r.nat34), !dbg !102
  %items36 = load i64, ptr %items, align 8, !dbg !102
  %call37 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !102
  %call39 = call i64 @List.push(i64 %items36, i64 %r.nat38), !dbg !102
  %items40 = load i64, ptr %items, align 8, !dbg !102
  %call41 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !102
  %call43 = call i64 @List.push(i64 %items40, i64 %r.nat42), !dbg !102
  %items44 = load i64, ptr %items, align 8, !dbg !102
  %call45 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !102
  %call47 = call i64 @List.push(i64 %items44, i64 %r.nat46), !dbg !102
  %items48 = load i64, ptr %items, align 8, !dbg !102
  %call49 = call ptr @make_completion(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), i32 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !102
  %call51 = call i64 @List.push(i64 %items48, i64 %r.nat50), !dbg !102
  %items52 = load i64, ptr %items, align 8, !dbg !104
  %ret.ptr = inttoptr i64 %items52 to ptr, !dbg !104
  ret ptr %ret.ptr, !dbg !104
}

define ptr @handle_completion(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !105 {
entry:
  %state = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %state, align 8, !dbg !104
  %uri = alloca ptr, align 8, !dbg !104
  store ptr %1, ptr %uri, align 8, !dbg !104
  %line = alloca i64, align 8, !dbg !104
  store i64 %2, ptr %line, align 8, !dbg !104
  %col = alloca i64, align 8, !dbg !104
  store i64 %3, ptr %col, align 8, !dbg !104
  %result = alloca i64, align 8, !dbg !111
  %call = call i64 @List.new(), !dbg !111
  store i64 %call, ptr %result, align 8, !dbg !111
    #dbg_declare(ptr %result, !107, !DIExpression(), !112)
  %call1 = call ptr @get_vela_keywords(), !dbg !113
  %r.nat = ptrtoint ptr %call1 to i64, !dbg !113
  %keywords = alloca i64, align 8, !dbg !113
  store i64 %r.nat, ptr %keywords, align 8, !dbg !113
    #dbg_declare(ptr %keywords, !108, !DIExpression(), !114)
  %i = alloca i64, align 8, !dbg !115
  store i64 0, ptr %i, align 8, !dbg !115
    #dbg_declare(ptr %i, !109, !DIExpression(), !116)
  br label %while.cond, !dbg !117

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !117
  %call3 = call i64 @List.len(i64 %r.nat), !dbg !117
  %lt = icmp slt i64 %i2, %call3, !dbg !117
  %lt.i64 = zext i1 %lt to i64, !dbg !117
  %cond = trunc i64 %lt.i64 to i1, !dbg !117
  br i1 %cond, label %while.body, label %while.end, !dbg !117

while.body:                                       ; preds = %while.cond
  %result4 = load i64, ptr %result, align 8, !dbg !117
  %i5 = load i64, ptr %i, align 8, !dbg !117
  %idx = call i64 @List.__index(i64 %r.nat, i64 %i5), !dbg !117
  %call6 = call i64 @List.push(i64 %result4, i64 %idx), !dbg !117
  %i7 = load i64, ptr %i, align 8, !dbg !118
  %add = add i64 %i7, 1, !dbg !118
  store i64 %add, ptr %i, align 8, !dbg !118
  br label %while.cond, !dbg !118

while.end:                                        ; preds = %while.cond
  %call8 = call ptr @get_builtin_types(), !dbg !119
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !119
  %types = alloca i64, align 8, !dbg !119
  store i64 %r.nat9, ptr %types, align 8, !dbg !119
    #dbg_declare(ptr %types, !110, !DIExpression(), !120)
  store i64 0, ptr %i, align 8, !dbg !121
  br label %while.cond10, !dbg !122

while.cond10:                                     ; preds = %while.body11, %while.end
  %i13 = load i64, ptr %i, align 8, !dbg !122
  %call14 = call i64 @List.len(i64 %r.nat9), !dbg !122
  %lt15 = icmp slt i64 %i13, %call14, !dbg !122
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !122
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !122
  br i1 %cond17, label %while.body11, label %while.end12, !dbg !122

while.body11:                                     ; preds = %while.cond10
  %result18 = load i64, ptr %result, align 8, !dbg !122
  %i19 = load i64, ptr %i, align 8, !dbg !122
  %idx20 = call i64 @List.__index(i64 %r.nat9, i64 %i19), !dbg !122
  %call21 = call i64 @List.push(i64 %result18, i64 %idx20), !dbg !122
  %i22 = load i64, ptr %i, align 8, !dbg !123
  %add23 = add i64 %i22, 1, !dbg !123
  store i64 %add23, ptr %i, align 8, !dbg !123
  br label %while.cond10, !dbg !123

while.end12:                                      ; preds = %while.cond10
  %result24 = load i64, ptr %result, align 8, !dbg !124
  %ret.ptr = inttoptr i64 %result24 to ptr, !dbg !124
  ret ptr %ret.ptr, !dbg !124
}

define ptr @handle_hover(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !125 {
entry:
  %state = alloca ptr, align 8, !dbg !124
  store ptr %0, ptr %state, align 8, !dbg !124
  %uri = alloca ptr, align 8, !dbg !124
  store ptr %1, ptr %uri, align 8, !dbg !124
  %line = alloca i64, align 8, !dbg !124
  store i64 %2, ptr %line, align 8, !dbg !124
  %col = alloca i64, align 8, !dbg !124
  store i64 %3, ptr %col, align 8, !dbg !124
  %state1 = load ptr, ptr %state, align 8, !dbg !128
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !128
  %uri2 = load ptr, ptr %uri, align 8, !dbg !128
  %v.i643 = ptrtoint ptr %uri2 to i64, !dbg !128
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !128
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !128
  %call = call i64 @find_doc_index(ptr %a.ptr, ptr %a.ptr4), !dbg !128
  %idx = alloca i64, align 8, !dbg !128
  store i64 %call, ptr %idx, align 8, !dbg !128
    #dbg_declare(ptr %idx, !127, !DIExpression(), !129)
  %lt = icmp slt i64 %call, 0, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %cond = trunc i64 %lt.i64 to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !130

merge:                                            ; preds = %else
  %state5 = load ptr, ptr %state, align 8, !dbg !130
  %v.i646 = ptrtoint ptr %state5 to i64, !dbg !130
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !130
  %doc_contents = load i64, ptr %field, align 8, !dbg !130
  %idx7 = call i64 @List.__index(i64 %doc_contents, i64 %call), !dbg !130
  %call8 = call i64 @List.len(i64 %idx7), !dbg !130
  %eq = icmp eq i64 %call8, 0, !dbg !130
  %eq.i64 = zext i1 %eq to i64, !dbg !130
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !130
  br i1 %cond9, label %then10, label %else11, !dbg !130

then10:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !131

else11:                                           ; preds = %merge
  br label %merge12, !dbg !131

merge12:                                          ; preds = %else11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), !dbg !132
}

define ptr @handle_goto_definition(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !133 {
entry:
  %state = alloca ptr, align 8, !dbg !132
  store ptr %0, ptr %state, align 8, !dbg !132
  %uri = alloca ptr, align 8, !dbg !132
  store ptr %1, ptr %uri, align 8, !dbg !132
  %line = alloca i64, align 8, !dbg !132
  store i64 %2, ptr %line, align 8, !dbg !132
  %col = alloca i64, align 8, !dbg !132
  store i64 %3, ptr %col, align 8, !dbg !132
  %state1 = load ptr, ptr %state, align 8, !dbg !140
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !140
  %uri2 = load ptr, ptr %uri, align 8, !dbg !140
  %v.i643 = ptrtoint ptr %uri2 to i64, !dbg !140
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !140
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !140
  %call = call i64 @find_doc_index(ptr %a.ptr, ptr %a.ptr4), !dbg !140
  %idx = alloca i64, align 8, !dbg !140
  store i64 %call, ptr %idx, align 8, !dbg !140
    #dbg_declare(ptr %idx, !135, !DIExpression(), !141)
  %lt = icmp slt i64 %call, 0, !dbg !140
  %lt.i64 = zext i1 %lt to i64, !dbg !140
  %cond = trunc i64 %lt.i64 to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), !dbg !142

else:                                             ; preds = %entry
  br label %merge, !dbg !142

merge:                                            ; preds = %else
  %state5 = load ptr, ptr %state, align 8, !dbg !143
  %v.i646 = ptrtoint ptr %state5 to i64, !dbg !143
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !143
  %doc_contents = load i64, ptr %field, align 8, !dbg !143
  %idx7 = call i64 @List.__index(i64 %doc_contents, i64 %call), !dbg !143
  %content = alloca i64, align 8, !dbg !143
  store i64 %idx7, ptr %content, align 8, !dbg !143
    #dbg_declare(ptr %content, !136, !DIExpression(), !144)
  %call8 = call i64 @List.len(i64 %idx7), !dbg !143
  %eq = icmp eq i64 %call8, 0, !dbg !143
  %eq.i64 = zext i1 %eq to i64, !dbg !143
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !143
  br i1 %cond9, label %then10, label %else11, !dbg !143

then10:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), !dbg !145

else11:                                           ; preds = %merge
  br label %merge12, !dbg !145

merge12:                                          ; preds = %else11
  %line13 = load i64, ptr %line, align 8, !dbg !146
  %col14 = load i64, ptr %col, align 8, !dbg !146
  %a.ptr15 = inttoptr i64 %idx7 to ptr, !dbg !146
  %call16 = call ptr @find_word_at(ptr %a.ptr15, i64 %line13, i64 %col14), !dbg !146
  %r.nat = ptrtoint ptr %call16 to i64, !dbg !146
  %word = alloca i64, align 8, !dbg !146
  store i64 %r.nat, ptr %word, align 8, !dbg !146
    #dbg_declare(ptr %word, !137, !DIExpression(), !147)
  %call17 = call i64 @len(i64 %r.nat), !dbg !146
  %eq18 = icmp eq i64 %call17, 0, !dbg !146
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !146
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !146
  br i1 %cond20, label %then21, label %else22, !dbg !146

then21:                                           ; preds = %merge12
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), !dbg !148

else22:                                           ; preds = %merge12
  br label %merge23, !dbg !148

merge23:                                          ; preds = %else22
  %uri24 = load ptr, ptr %uri, align 8, !dbg !149
  %v.i6425 = ptrtoint ptr %uri24 to i64, !dbg !149
  %a.ptr26 = inttoptr i64 %idx7 to ptr, !dbg !149
  %a.ptr27 = inttoptr i64 %v.i6425 to ptr, !dbg !149
  %a.ptr28 = inttoptr i64 %r.nat to ptr, !dbg !149
  %call29 = call ptr @scan_and_find(ptr %a.ptr26, ptr %a.ptr27, ptr %a.ptr28), !dbg !149
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !149
  %local = alloca i64, align 8, !dbg !149
  store i64 %r.nat30, ptr %local, align 8, !dbg !149
    #dbg_declare(ptr %local, !138, !DIExpression(), !150)
  %call31 = call i64 @len(i64 %r.nat30), !dbg !149
  %gt = icmp sgt i64 %call31, 0, !dbg !149
  %gt.i64 = zext i1 %gt to i64, !dbg !149
  %cond32 = trunc i64 %gt.i64 to i1, !dbg !149
  br i1 %cond32, label %then33, label %else34, !dbg !149

then33:                                           ; preds = %merge23
  %ret.ptr = inttoptr i64 %r.nat30 to ptr, !dbg !151
  ret ptr %ret.ptr, !dbg !151

else34:                                           ; preds = %merge23
  br label %merge35, !dbg !151

merge35:                                          ; preds = %else34
  %uri36 = load ptr, ptr %uri, align 8, !dbg !152
  %v.i6437 = ptrtoint ptr %uri36 to i64, !dbg !152
  %line38 = load i64, ptr %line, align 8, !dbg !152
  %a.ptr39 = inttoptr i64 %idx7 to ptr, !dbg !152
  %a.ptr40 = inttoptr i64 %v.i6437 to ptr, !dbg !152
  %a.ptr41 = inttoptr i64 %r.nat to ptr, !dbg !152
  %call42 = call ptr @use_line_goto(ptr %a.ptr39, ptr %a.ptr40, i64 %line38, ptr %a.ptr41), !dbg !152
  %r.nat43 = ptrtoint ptr %call42 to i64, !dbg !152
  %use_result = alloca i64, align 8, !dbg !152
  store i64 %r.nat43, ptr %use_result, align 8, !dbg !152
    #dbg_declare(ptr %use_result, !139, !DIExpression(), !153)
  %call44 = call i64 @len(i64 %r.nat43), !dbg !152
  %gt45 = icmp sgt i64 %call44, 0, !dbg !152
  %gt.i6446 = zext i1 %gt45 to i64, !dbg !152
  %cond47 = trunc i64 %gt.i6446 to i1, !dbg !152
  br i1 %cond47, label %then48, label %else49, !dbg !152

then48:                                           ; preds = %merge35
  %ret.ptr51 = inttoptr i64 %r.nat43 to ptr, !dbg !154
  ret ptr %ret.ptr51, !dbg !154

else49:                                           ; preds = %merge35
  br label %merge50, !dbg !154

merge50:                                          ; preds = %else49
  %uri52 = load ptr, ptr %uri, align 8, !dbg !155
  %v.i6453 = ptrtoint ptr %uri52 to i64, !dbg !155
  %a.ptr54 = inttoptr i64 %idx7 to ptr, !dbg !155
  %a.ptr55 = inttoptr i64 %v.i6453 to ptr, !dbg !155
  %a.ptr56 = inttoptr i64 %r.nat to ptr, !dbg !155
  %call57 = call ptr @cross_file_definition(ptr %a.ptr54, ptr %a.ptr55, ptr %a.ptr56), !dbg !155
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !155
  %ret.ptr59 = inttoptr i64 %r.nat58 to ptr, !dbg !155
  ret ptr %ret.ptr59, !dbg !155
}

define ptr @format_json_response(i64 %0, ptr %1) !dbg !156 {
entry:
  %id = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %id, align 8, !dbg !155
  %result = alloca ptr, align 8, !dbg !155
  store ptr %1, ptr %result, align 8, !dbg !155
  %lb = alloca i64, align 8, !dbg !161
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !161
    #dbg_declare(ptr %lb, !158, !DIExpression(), !162)
  %rb = alloca i64, align 8, !dbg !163
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !163
    #dbg_declare(ptr %rb, !159, !DIExpression(), !164)
  %call = call ptr @json_dq_char(), !dbg !165
  %r.nat = ptrtoint ptr %call to i64, !dbg !165
  %q = alloca i64, align 8, !dbg !165
  store i64 %r.nat, ptr %q, align 8, !dbg !165
    #dbg_declare(ptr %q, !160, !DIExpression(), !166)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), i64 %r.nat), !dbg !167
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !167
  %concat1 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !167
  %concat.i642 = ptrtoint ptr %concat1 to i64, !dbg !167
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i642, i64 %r.nat), !dbg !167
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !167
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !167
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !167
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 %r.nat), !dbg !167
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !167
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !167
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !167
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 %r.nat), !dbg !167
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !167
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6412, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !167
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !167
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 %r.nat), !dbg !167
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !167
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !167
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !167
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 %r.nat), !dbg !167
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !167
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !167
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !167
  %id23 = load i64, ptr %id, align 8, !dbg !167
  %istr = call ptr @__vela_i64_to_string(i64 %id23), !dbg !167
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !167
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 %istr.i64), !dbg !167
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !167
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !167
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !167
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %r.nat), !dbg !167
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !167
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !167
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !167
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 %r.nat), !dbg !167
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !167
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !167
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !167
  %result36 = load ptr, ptr %result, align 8, !dbg !167
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6435, ptr %result36), !dbg !167
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !167
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !167
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !167
  %ret.ptr = inttoptr i64 %concat.i6440 to ptr, !dbg !167
  ret ptr %ret.ptr, !dbg !167
}

declare ptr @__vela_i64_to_string(i64)

define ptr @format_diagnostics(ptr %0, ptr %1) !dbg !168 {
entry:
  %uri = alloca ptr, align 8, !dbg !167
  store ptr %0, ptr %uri, align 8, !dbg !167
  %diagnostics = alloca ptr, align 8, !dbg !167
  store ptr %1, ptr %diagnostics, align 8, !dbg !167
  %lb = alloca i64, align 8, !dbg !178
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !178
    #dbg_declare(ptr %lb, !170, !DIExpression(), !179)
  %rb = alloca i64, align 8, !dbg !180
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !180
    #dbg_declare(ptr %rb, !171, !DIExpression(), !181)
  %call = call ptr @json_dq_char(), !dbg !182
  %r.nat = ptrtoint ptr %call to i64, !dbg !182
  %q = alloca i64, align 8, !dbg !182
  store i64 %r.nat, ptr %q, align 8, !dbg !182
    #dbg_declare(ptr %q, !172, !DIExpression(), !183)
  %items = alloca ptr, align 8, !dbg !184
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), ptr %items, align 8, !dbg !184
    #dbg_declare(ptr %items, !173, !DIExpression(), !185)
  %i = alloca i64, align 8, !dbg !186
  store i64 0, ptr %i, align 8, !dbg !186
    #dbg_declare(ptr %i, !174, !DIExpression(), !187)
  br label %while.cond, !dbg !188

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !188
  %diagnostics2 = load i64, ptr %diagnostics, align 8, !dbg !188
  %call3 = call i64 @List.len(i64 %diagnostics2), !dbg !188
  %lt = icmp slt i64 %i1, %call3, !dbg !188
  %lt.i64 = zext i1 %lt to i64, !dbg !188
  %cond = trunc i64 %lt.i64 to i1, !dbg !188
  br i1 %cond, label %while.body, label %while.end, !dbg !188

while.body:                                       ; preds = %while.cond
  %diagnostics4 = load i64, ptr %diagnostics, align 8, !dbg !189
  %i5 = load i64, ptr %i, align 8, !dbg !189
  %idx = call i64 @List.__index(i64 %diagnostics4, i64 %i5), !dbg !189
  %d = alloca i64, align 8, !dbg !189
  store i64 %idx, ptr %d, align 8, !dbg !189
    #dbg_declare(ptr %d, !175, !DIExpression(), !190)
  %i6 = load i64, ptr %i, align 8, !dbg !189
  %gt = icmp sgt i64 %i6, 0, !dbg !189
  %gt.i64 = zext i1 %gt to i64, !dbg !189
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !189
  br i1 %cond7, label %then, label %else, !dbg !189

while.end:                                        ; preds = %while.cond
  %out = alloca ptr, align 8, !dbg !191
  %concat149 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), i64 %r.nat), !dbg !191
  %concat.i64150 = ptrtoint ptr %concat149 to i64, !dbg !191
  %concat151 = call ptr @__vela_string_concat(i64 %concat.i64150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64152 = ptrtoint ptr %concat151 to i64, !dbg !191
  %concat153 = call ptr @__vela_string_concat(i64 %concat.i64152, i64 %r.nat), !dbg !191
  %concat.i64154 = ptrtoint ptr %concat153 to i64, !dbg !191
  %concat155 = call ptr @__vela_string_concat(i64 %concat.i64154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64156 = ptrtoint ptr %concat155 to i64, !dbg !191
  %concat157 = call ptr @__vela_string_concat(i64 %concat.i64156, i64 %r.nat), !dbg !191
  %concat.i64158 = ptrtoint ptr %concat157 to i64, !dbg !191
  %concat159 = call ptr @__vela_string_concat(i64 %concat.i64158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64160 = ptrtoint ptr %concat159 to i64, !dbg !191
  %concat161 = call ptr @__vela_string_concat(i64 %concat.i64160, i64 %r.nat), !dbg !191
  %concat.i64162 = ptrtoint ptr %concat161 to i64, !dbg !191
  store i64 %concat.i64162, ptr %out, align 8, !dbg !191
    #dbg_declare(ptr %out, !177, !DIExpression(), !192)
  %out163 = load ptr, ptr %out, align 8, !dbg !193
  %concat164 = call ptr @__vela_string_concat(ptr %out163, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !193
  %concat.i64165 = ptrtoint ptr %concat164 to i64, !dbg !193
  %concat166 = call ptr @__vela_string_concat(i64 %concat.i64165, i64 %r.nat), !dbg !193
  %concat.i64167 = ptrtoint ptr %concat166 to i64, !dbg !193
  %concat168 = call ptr @__vela_string_concat(i64 %concat.i64167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !193
  %concat.i64169 = ptrtoint ptr %concat168 to i64, !dbg !193
  %concat170 = call ptr @__vela_string_concat(i64 %concat.i64169, i64 %r.nat), !dbg !193
  %concat.i64171 = ptrtoint ptr %concat170 to i64, !dbg !193
  %concat172 = call ptr @__vela_string_concat(i64 %concat.i64171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64)), !dbg !193
  %concat.i64173 = ptrtoint ptr %concat172 to i64, !dbg !193
  %concat174 = call ptr @__vela_string_concat(i64 %concat.i64173, i64 %r.nat), !dbg !193
  %concat.i64175 = ptrtoint ptr %concat174 to i64, !dbg !193
  %concat176 = call ptr @__vela_string_concat(i64 %concat.i64175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !193
  %concat.i64177 = ptrtoint ptr %concat176 to i64, !dbg !193
  %concat178 = call ptr @__vela_string_concat(i64 %concat.i64177, i64 %r.nat), !dbg !193
  %concat.i64179 = ptrtoint ptr %concat178 to i64, !dbg !193
  store i64 %concat.i64179, ptr %out, align 8, !dbg !193
  %out180 = load ptr, ptr %out, align 8, !dbg !194
  %concat181 = call ptr @__vela_string_concat(ptr %out180, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !194
  %concat.i64182 = ptrtoint ptr %concat181 to i64, !dbg !194
  %concat183 = call ptr @__vela_string_concat(i64 %concat.i64182, i64 %r.nat), !dbg !194
  %concat.i64184 = ptrtoint ptr %concat183 to i64, !dbg !194
  %concat185 = call ptr @__vela_string_concat(i64 %concat.i64184, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !194
  %concat.i64186 = ptrtoint ptr %concat185 to i64, !dbg !194
  %concat187 = call ptr @__vela_string_concat(i64 %concat.i64186, i64 %r.nat), !dbg !194
  %concat.i64188 = ptrtoint ptr %concat187 to i64, !dbg !194
  %concat189 = call ptr @__vela_string_concat(i64 %concat.i64188, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64)), !dbg !194
  %concat.i64190 = ptrtoint ptr %concat189 to i64, !dbg !194
  %concat191 = call ptr @__vela_string_concat(i64 %concat.i64190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !194
  %concat.i64192 = ptrtoint ptr %concat191 to i64, !dbg !194
  %concat193 = call ptr @__vela_string_concat(i64 %concat.i64192, i64 %r.nat), !dbg !194
  %concat.i64194 = ptrtoint ptr %concat193 to i64, !dbg !194
  %concat195 = call ptr @__vela_string_concat(i64 %concat.i64194, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64)), !dbg !194
  %concat.i64196 = ptrtoint ptr %concat195 to i64, !dbg !194
  %concat197 = call ptr @__vela_string_concat(i64 %concat.i64196, i64 %r.nat), !dbg !194
  %concat.i64198 = ptrtoint ptr %concat197 to i64, !dbg !194
  %concat199 = call ptr @__vela_string_concat(i64 %concat.i64198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64)), !dbg !194
  %concat.i64200 = ptrtoint ptr %concat199 to i64, !dbg !194
  %concat201 = call ptr @__vela_string_concat(i64 %concat.i64200, i64 %r.nat), !dbg !194
  %concat.i64202 = ptrtoint ptr %concat201 to i64, !dbg !194
  %uri203 = load ptr, ptr %uri, align 8, !dbg !194
  %concat204 = call ptr @__vela_string_concat(i64 %concat.i64202, ptr %uri203), !dbg !194
  %concat.i64205 = ptrtoint ptr %concat204 to i64, !dbg !194
  %concat206 = call ptr @__vela_string_concat(i64 %concat.i64205, i64 %r.nat), !dbg !194
  %concat.i64207 = ptrtoint ptr %concat206 to i64, !dbg !194
  store i64 %concat.i64207, ptr %out, align 8, !dbg !194
  %out208 = load ptr, ptr %out, align 8, !dbg !195
  %concat209 = call ptr @__vela_string_concat(ptr %out208, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64)), !dbg !195
  %concat.i64210 = ptrtoint ptr %concat209 to i64, !dbg !195
  %concat211 = call ptr @__vela_string_concat(i64 %concat.i64210, i64 %r.nat), !dbg !195
  %concat.i64212 = ptrtoint ptr %concat211 to i64, !dbg !195
  %concat213 = call ptr @__vela_string_concat(i64 %concat.i64212, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64)), !dbg !195
  %concat.i64214 = ptrtoint ptr %concat213 to i64, !dbg !195
  %concat215 = call ptr @__vela_string_concat(i64 %concat.i64214, i64 %r.nat), !dbg !195
  %concat.i64216 = ptrtoint ptr %concat215 to i64, !dbg !195
  %concat217 = call ptr @__vela_string_concat(i64 %concat.i64216, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64)), !dbg !195
  %concat.i64218 = ptrtoint ptr %concat217 to i64, !dbg !195
  %items219 = load ptr, ptr %items, align 8, !dbg !195
  %concat220 = call ptr @__vela_string_concat(i64 %concat.i64218, ptr %items219), !dbg !195
  %concat.i64221 = ptrtoint ptr %concat220 to i64, !dbg !195
  %concat222 = call ptr @__vela_string_concat(i64 %concat.i64221, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64)), !dbg !195
  %concat.i64223 = ptrtoint ptr %concat222 to i64, !dbg !195
  %concat224 = call ptr @__vela_string_concat(i64 %concat.i64223, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !195
  %concat.i64225 = ptrtoint ptr %concat224 to i64, !dbg !195
  %concat226 = call ptr @__vela_string_concat(i64 %concat.i64225, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !195
  %concat.i64227 = ptrtoint ptr %concat226 to i64, !dbg !195
  store i64 %concat.i64227, ptr %out, align 8, !dbg !195
  %out228 = load ptr, ptr %out, align 8, !dbg !196
  %v.i64 = ptrtoint ptr %out228 to i64, !dbg !196
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !196
  ret ptr %ret.ptr, !dbg !196

then:                                             ; preds = %while.body
  %items8 = load ptr, ptr %items, align 8, !dbg !197
  %concat = call ptr @__vela_string_concat(ptr %items8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !197
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !197
  store i64 %concat.i64, ptr %items, align 8, !dbg !197
  br label %merge, !dbg !197

else:                                             ; preds = %while.body
  br label %merge, !dbg !197

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ 0, %else ], !dbg !197
  %entry9 = alloca ptr, align 8, !dbg !198
  %concat10 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), i64 %r.nat), !dbg !198
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !198
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !198
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %r.nat), !dbg !198
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !198
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !198
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !198
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %r.nat), !dbg !198
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !198
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !198
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 %r.nat), !dbg !198
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !198
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !198
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !198
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 %r.nat), !dbg !198
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !198
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !198
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %r.nat), !dbg !198
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !198
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !198
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !198
  store i64 %concat.i6439, ptr %entry9, align 8, !dbg !198
    #dbg_declare(ptr %entry9, !176, !DIExpression(), !199)
  %entry40 = load ptr, ptr %entry9, align 8, !dbg !200
  %concat41 = call ptr @__vela_string_concat(ptr %entry40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !200
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %r.nat), !dbg !200
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !200
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !200
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 %r.nat), !dbg !200
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !200
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !200
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !200
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !200
  store i64 %concat.i6454, ptr %entry9, align 8, !dbg !200
  %entry55 = load ptr, ptr %entry9, align 8, !dbg !201
  %concat56 = call ptr @__vela_string_concat(ptr %entry55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !201
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 %r.nat), !dbg !201
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !201
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !201
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 %r.nat), !dbg !201
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !201
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !201
  %concat66 = call ptr @__vela_string_concat(i64 %concat.i6465, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !201
  %concat68 = call ptr @__vela_string_concat(i64 %concat.i6467, i64 %r.nat), !dbg !201
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !201
  %concat70 = call ptr @__vela_string_concat(i64 %concat.i6469, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !201
  %concat72 = call ptr @__vela_string_concat(i64 %concat.i6471, i64 %r.nat), !dbg !201
  %concat.i6473 = ptrtoint ptr %concat72 to i64, !dbg !201
  %concat74 = call ptr @__vela_string_concat(i64 %concat.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !201
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6475, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !201
  store i64 %concat.i6477, ptr %entry9, align 8, !dbg !201
  %entry78 = load ptr, ptr %entry9, align 8, !dbg !202
  %concat79 = call ptr @__vela_string_concat(ptr %entry78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !202
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !202
  %concat81 = call ptr @__vela_string_concat(i64 %concat.i6480, i64 %r.nat), !dbg !202
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !202
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !202
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !202
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6484, i64 %r.nat), !dbg !202
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !202
  %concat87 = call ptr @__vela_string_concat(i64 %concat.i6486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !202
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !202
  %concat89 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !202
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !202
  %concat91 = call ptr @__vela_string_concat(i64 %concat.i6490, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !202
  %concat.i6492 = ptrtoint ptr %concat91 to i64, !dbg !202
  %concat93 = call ptr @__vela_string_concat(i64 %concat.i6492, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !202
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !202
  store i64 %concat.i6494, ptr %entry9, align 8, !dbg !202
  %entry95 = load ptr, ptr %entry9, align 8, !dbg !203
  %concat96 = call ptr @__vela_string_concat(ptr %entry95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !203
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !203
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i6497, i64 %r.nat), !dbg !203
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !203
  %concat100 = call ptr @__vela_string_concat(i64 %concat.i6499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !203
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !203
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64101, i64 %r.nat), !dbg !203
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !203
  %concat104 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !203
  %concat.i64105 = ptrtoint ptr %concat104 to i64, !dbg !203
  %concat106 = call ptr @__vela_string_concat(i64 %concat.i64105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !203
  %concat.i64107 = ptrtoint ptr %concat106 to i64, !dbg !203
  store i64 %concat.i64107, ptr %entry9, align 8, !dbg !203
  %entry108 = load ptr, ptr %entry9, align 8, !dbg !204
  %concat109 = call ptr @__vela_string_concat(ptr %entry108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !204
  %concat.i64110 = ptrtoint ptr %concat109 to i64, !dbg !204
  %concat111 = call ptr @__vela_string_concat(i64 %concat.i64110, i64 %r.nat), !dbg !204
  %concat.i64112 = ptrtoint ptr %concat111 to i64, !dbg !204
  %concat113 = call ptr @__vela_string_concat(i64 %concat.i64112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !204
  %concat.i64114 = ptrtoint ptr %concat113 to i64, !dbg !204
  %concat115 = call ptr @__vela_string_concat(i64 %concat.i64114, i64 %r.nat), !dbg !204
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !204
  %concat117 = call ptr @__vela_string_concat(i64 %concat.i64116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !204
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !204
  %concat119 = call ptr @__vela_string_concat(i64 %concat.i64118, i64 %r.nat), !dbg !204
  %concat.i64120 = ptrtoint ptr %concat119 to i64, !dbg !204
  %concat121 = call ptr @__vela_string_concat(i64 %concat.i64120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !204
  %concat.i64122 = ptrtoint ptr %concat121 to i64, !dbg !204
  %concat123 = call ptr @__vela_string_concat(i64 %concat.i64122, i64 %r.nat), !dbg !204
  %concat.i64124 = ptrtoint ptr %concat123 to i64, !dbg !204
  store i64 %concat.i64124, ptr %entry9, align 8, !dbg !204
  %entry125 = load ptr, ptr %entry9, align 8, !dbg !205
  %concat126 = call ptr @__vela_string_concat(ptr %entry125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !205
  %concat.i64127 = ptrtoint ptr %concat126 to i64, !dbg !205
  %concat128 = call ptr @__vela_string_concat(i64 %concat.i64127, i64 %r.nat), !dbg !205
  %concat.i64129 = ptrtoint ptr %concat128 to i64, !dbg !205
  %concat130 = call ptr @__vela_string_concat(i64 %concat.i64129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64)), !dbg !205
  %concat.i64131 = ptrtoint ptr %concat130 to i64, !dbg !205
  %concat132 = call ptr @__vela_string_concat(i64 %concat.i64131, i64 %r.nat), !dbg !205
  %concat.i64133 = ptrtoint ptr %concat132 to i64, !dbg !205
  %concat134 = call ptr @__vela_string_concat(i64 %concat.i64133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !205
  %concat.i64135 = ptrtoint ptr %concat134 to i64, !dbg !205
  %concat136 = call ptr @__vela_string_concat(i64 %concat.i64135, i64 %r.nat), !dbg !205
  %concat.i64137 = ptrtoint ptr %concat136 to i64, !dbg !205
  %concat138 = call ptr @__vela_string_concat(i64 %concat.i64137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !205
  %concat.i64139 = ptrtoint ptr %concat138 to i64, !dbg !205
  %concat140 = call ptr @__vela_string_concat(i64 %concat.i64139, i64 %r.nat), !dbg !205
  %concat.i64141 = ptrtoint ptr %concat140 to i64, !dbg !205
  %concat142 = call ptr @__vela_string_concat(i64 %concat.i64141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !205
  %concat.i64143 = ptrtoint ptr %concat142 to i64, !dbg !205
  store i64 %concat.i64143, ptr %entry9, align 8, !dbg !205
  %items144 = load ptr, ptr %items, align 8, !dbg !206
  %entry145 = load ptr, ptr %entry9, align 8, !dbg !206
  %concat146 = call ptr @__vela_string_concat(ptr %items144, ptr %entry145), !dbg !206
  %concat.i64147 = ptrtoint ptr %concat146 to i64, !dbg !206
  store i64 %concat.i64147, ptr %items, align 8, !dbg !206
  %i148 = load i64, ptr %i, align 8, !dbg !207
  %add = add i64 %i148, 1, !dbg !207
  store i64 %add, ptr %i, align 8, !dbg !207
  br label %while.cond, !dbg !207
}

define ptr @parse_message_method(ptr %0) !dbg !208 {
entry:
  %raw = alloca ptr, align 8, !dbg !196
  store ptr %0, ptr %raw, align 8, !dbg !196
  %tag = alloca i64, align 8, !dbg !219
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64), ptr %tag, align 8, !dbg !219
    #dbg_declare(ptr %tag, !210, !DIExpression(), !220)
  %tlen = alloca i64, align 8, !dbg !221
  store i64 6, ptr %tlen, align 8, !dbg !221
    #dbg_declare(ptr %tlen, !211, !DIExpression(), !222)
  %raw1 = load ptr, ptr %raw, align 8, !dbg !221
  %v.i64 = ptrtoint ptr %raw1 to i64, !dbg !221
  %call = call i64 @len(i64 %v.i64), !dbg !221
  %lt = icmp slt i64 %call, 12, !dbg !221
  %lt.i64 = zext i1 %lt to i64, !dbg !221
  %cond = trunc i64 %lt.i64 to i1, !dbg !221
  br i1 %cond, label %then, label %else, !dbg !221

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64) to ptr), !dbg !223

else:                                             ; preds = %entry
  br label %merge, !dbg !223

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !224
  store i64 0, ptr %i, align 8, !dbg !224
    #dbg_declare(ptr %i, !212, !DIExpression(), !225)
  %found = alloca i64, align 8, !dbg !226
  store i64 -1, ptr %found, align 8, !dbg !226
    #dbg_declare(ptr %found, !213, !DIExpression(), !227)
  %raw2 = load ptr, ptr %raw, align 8, !dbg !228
  %v.i643 = ptrtoint ptr %raw2 to i64, !dbg !228
  %call4 = call i64 @len(i64 %v.i643), !dbg !228
  %sub = sub i64 %call4, 6, !dbg !228
  %search_limit = alloca i64, align 8, !dbg !228
  store i64 %sub, ptr %search_limit, align 8, !dbg !228
    #dbg_declare(ptr %search_limit, !214, !DIExpression(), !229)
  br label %while.cond, !dbg !230

while.cond:                                       ; preds = %merge17, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !230
  %lt6 = icmp slt i64 %i5, %sub, !dbg !230
  %lt.i647 = zext i1 %lt6 to i64, !dbg !230
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !230
  br i1 %cond8, label %while.body, label %while.end, !dbg !230

while.body:                                       ; preds = %while.cond
  %raw9 = load ptr, ptr %raw, align 8, !dbg !230
  %v.i6410 = ptrtoint ptr %raw9 to i64, !dbg !230
  %i11 = load i64, ptr %i, align 8, !dbg !230
  %i12 = load i64, ptr %i, align 8, !dbg !230
  %add = add i64 %i12, 6, !dbg !230
  %call13 = call ptr @slice(i64 %v.i6410, i64 %i11, i64 %add), !dbg !230
  %r.nat = ptrtoint ptr %call13 to i64, !dbg !230
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64)), !dbg !230
  %cond14 = trunc i64 %streq to i1, !dbg !230
  br i1 %cond14, label %then15, label %else16, !dbg !230

while.end:                                        ; preds = %while.cond
  %found21 = load i64, ptr %found, align 8, !dbg !231
  %lt22 = icmp slt i64 %found21, 0, !dbg !231
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !231
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !231
  br i1 %cond24, label %then25, label %else26, !dbg !231

then15:                                           ; preds = %while.body
  %i18 = load i64, ptr %i, align 8, !dbg !232
  store i64 %i18, ptr %found, align 8, !dbg !232
  store i64 %sub, ptr %i, align 8, !dbg !233
  br label %merge17, !dbg !233

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !233

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %sub, %then15 ], [ 0, %else16 ], !dbg !233
  %i19 = load i64, ptr %i, align 8, !dbg !231
  %add20 = add i64 %i19, 1, !dbg !231
  store i64 %add20, ptr %i, align 8, !dbg !231
  br label %while.cond, !dbg !231

then25:                                           ; preds = %while.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64) to ptr), !dbg !234

else26:                                           ; preds = %while.end
  br label %merge27, !dbg !234

merge27:                                          ; preds = %else26
  %j = alloca i64, align 8, !dbg !235
  %found28 = load i64, ptr %found, align 8, !dbg !235
  %add29 = add i64 %found28, 6, !dbg !235
  store i64 %add29, ptr %j, align 8, !dbg !235
    #dbg_declare(ptr %j, !215, !DIExpression(), !236)
  %found_colon = alloca i64, align 8, !dbg !237
  store i64 0, ptr %found_colon, align 8, !dbg !237
    #dbg_declare(ptr %found_colon, !216, !DIExpression(), !238)
  br label %while.cond30, !dbg !239

while.cond30:                                     ; preds = %merge52, %merge27
  %j33 = load i64, ptr %j, align 8, !dbg !239
  %raw34 = load ptr, ptr %raw, align 8, !dbg !239
  %v.i6435 = ptrtoint ptr %raw34 to i64, !dbg !239
  %call36 = call i64 @len(i64 %v.i6435), !dbg !239
  %lt37 = icmp slt i64 %j33, %call36, !dbg !239
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !239
  %cond39 = trunc i64 %lt.i6438 to i1, !dbg !239
  br i1 %cond39, label %while.body31, label %while.end32, !dbg !239

while.body31:                                     ; preds = %while.cond30
  %raw40 = load ptr, ptr %raw, align 8, !dbg !239
  %v.i6441 = ptrtoint ptr %raw40 to i64, !dbg !239
  %j42 = load i64, ptr %j, align 8, !dbg !239
  %chr = call i64 @byte_at(i64 %v.i6441, i64 %j42), !dbg !239
  %eq = icmp eq i64 %chr, 58, !dbg !239
  %eq.i64 = zext i1 %eq to i64, !dbg !239
  %cond43 = trunc i64 %eq.i64 to i1, !dbg !239
  br i1 %cond43, label %then44, label %else45, !dbg !239

while.end32:                                      ; preds = %while.cond30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64) to ptr), !dbg !240

then44:                                           ; preds = %while.body31
  store i64 1, ptr %found_colon, align 8, !dbg !241
  br label %merge46, !dbg !241

else45:                                           ; preds = %while.body31
  br label %merge46, !dbg !241

merge46:                                          ; preds = %else45, %then44
  %ifval47 = phi i64 [ 1, %then44 ], [ 0, %else45 ], !dbg !241
  %found_colon48 = load i64, ptr %found_colon, align 8, !dbg !241
  %cond49 = trunc i64 %found_colon48 to i1, !dbg !241
  br i1 %cond49, label %then50, label %else51, !dbg !241

then50:                                           ; preds = %merge46
  %raw53 = load ptr, ptr %raw, align 8, !dbg !241
  %v.i6454 = ptrtoint ptr %raw53 to i64, !dbg !241
  %j55 = load i64, ptr %j, align 8, !dbg !241
  %chr56 = call i64 @byte_at(i64 %v.i6454, i64 %j55), !dbg !241
  %eq57 = icmp eq i64 %chr56, 34, !dbg !241
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !241
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !241
  br i1 %cond59, label %then60, label %else61, !dbg !241

else51:                                           ; preds = %merge46
  br label %merge52, !dbg !242

merge52:                                          ; preds = %else51, %merge62
  %ifval92 = phi i64 [ 0, %merge62 ], [ 0, %else51 ], !dbg !242
  %j93 = load i64, ptr %j, align 8, !dbg !243
  %add94 = add i64 %j93, 1, !dbg !243
  store i64 %add94, ptr %j, align 8, !dbg !243
  br label %while.cond30, !dbg !243

then60:                                           ; preds = %then50
  %j63 = load i64, ptr %j, align 8, !dbg !244
  %add64 = add i64 %j63, 1, !dbg !244
  %val_start = alloca i64, align 8, !dbg !244
  store i64 %add64, ptr %val_start, align 8, !dbg !244
    #dbg_declare(ptr %val_start, !217, !DIExpression(), !245)
  %k = alloca i64, align 8, !dbg !246
  store i64 %add64, ptr %k, align 8, !dbg !246
    #dbg_declare(ptr %k, !218, !DIExpression(), !247)
  br label %while.cond65, !dbg !248

else61:                                           ; preds = %then50
  br label %merge62, !dbg !242

merge62:                                          ; preds = %else61
  br label %merge52, !dbg !242

while.cond65:                                     ; preds = %merge84, %then60
  %k68 = load i64, ptr %k, align 8, !dbg !248
  %raw69 = load ptr, ptr %raw, align 8, !dbg !248
  %v.i6470 = ptrtoint ptr %raw69 to i64, !dbg !248
  %call71 = call i64 @len(i64 %v.i6470), !dbg !248
  %lt72 = icmp slt i64 %k68, %call71, !dbg !248
  %lt.i6473 = zext i1 %lt72 to i64, !dbg !248
  %cond74 = trunc i64 %lt.i6473 to i1, !dbg !248
  br i1 %cond74, label %while.body66, label %while.end67, !dbg !248

while.body66:                                     ; preds = %while.cond65
  %raw75 = load ptr, ptr %raw, align 8, !dbg !248
  %v.i6476 = ptrtoint ptr %raw75 to i64, !dbg !248
  %k77 = load i64, ptr %k, align 8, !dbg !248
  %chr78 = call i64 @byte_at(i64 %v.i6476, i64 %k77), !dbg !248
  %eq79 = icmp eq i64 %chr78, 34, !dbg !248
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !248
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !248
  br i1 %cond81, label %then82, label %else83, !dbg !248

while.end67:                                      ; preds = %while.cond65
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64) to ptr), !dbg !242

then82:                                           ; preds = %while.body66
  %raw85 = load ptr, ptr %raw, align 8, !dbg !249
  %v.i6486 = ptrtoint ptr %raw85 to i64, !dbg !249
  %k87 = load i64, ptr %k, align 8, !dbg !249
  %call88 = call ptr @slice(i64 %v.i6486, i64 %add64, i64 %k87), !dbg !249
  %r.nat89 = ptrtoint ptr %call88 to i64, !dbg !249
  %ret.ptr = inttoptr i64 %r.nat89 to ptr, !dbg !249
  ret ptr %ret.ptr, !dbg !249

else83:                                           ; preds = %while.body66
  br label %merge84, !dbg !249

merge84:                                          ; preds = %else83
  %k90 = load i64, ptr %k, align 8, !dbg !250
  %add91 = add i64 %k90, 1, !dbg !250
  store i64 %add91, ptr %k, align 8, !dbg !250
  br label %while.cond65, !dbg !250
}

declare i64 @byte_at(ptr, i64)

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
!9 = !DILocation(line: 67, column: 28, scope: !2)
!10 = !DILocation(line: 68, column: 40, scope: !2)
!11 = !DILocation(line: 69, column: 5, scope: !2)
!12 = !DILocation(line: 69, scope: !2)
!13 = !DILocation(line: 70, column: 5, scope: !2)
!14 = !DILocation(line: 70, scope: !2)
!15 = !DILocation(line: 71, column: 5, scope: !2)
!16 = !DILocation(line: 77, column: 5, scope: !2)
!17 = !DILocation(line: 73, column: 13, scope: !2)
!18 = !DILocation(line: 75, column: 11, scope: !2)
!19 = distinct !DISubprogram(name: "find_doc_index", linkageName: "find_doc_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21}
!21 = !DILocalVariable(name: "i", scope: !19, file: !1, line: 81, type: !7)
!22 = !DILocation(line: 81, column: 5, scope: !19)
!23 = !DILocation(line: 81, scope: !19)
!24 = !DILocation(line: 82, column: 5, scope: !19)
!25 = !DILocation(line: 86, column: 5, scope: !19)
!26 = !DILocation(line: 83, column: 50, scope: !19)
!27 = !DILocation(line: 84, column: 11, scope: !19)
!28 = distinct !DISubprogram(name: "make_completion", linkageName: "make_completion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 90, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "create_lsp_state", linkageName: "create_lsp_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 101, column: 5, scope: !30)
!32 = distinct !DISubprogram(name: "handle_initialize", linkageName: "handle_initialize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35, !36, !37}
!34 = !DILocalVariable(name: "lb", scope: !32, file: !1, line: 112, type: !7)
!35 = !DILocalVariable(name: "rb", scope: !32, file: !1, line: 113, type: !7)
!36 = !DILocalVariable(name: "q", scope: !32, file: !1, line: 114, type: !7)
!37 = !DILocalVariable(name: "caps", scope: !32, file: !1, line: 116, type: !7)
!38 = !DILocation(line: 112, column: 5, scope: !32)
!39 = !DILocation(line: 112, scope: !32)
!40 = !DILocation(line: 113, column: 5, scope: !32)
!41 = !DILocation(line: 113, scope: !32)
!42 = !DILocation(line: 114, column: 5, scope: !32)
!43 = !DILocation(line: 114, scope: !32)
!44 = !DILocation(line: 115, column: 23, scope: !32)
!45 = !DILocation(line: 116, column: 5, scope: !32)
!46 = !DILocation(line: 116, scope: !32)
!47 = !DILocation(line: 117, column: 10, scope: !32)
!48 = !DILocation(line: 118, column: 24, scope: !32)
!49 = !DILocation(line: 119, column: 5, scope: !32)
!50 = distinct !DISubprogram(name: "handle_shutdown", linkageName: "handle_shutdown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 123, column: 20, scope: !50)
!52 = !DILocation(line: 124, column: 23, scope: !50)
!53 = !DILocation(line: 125, column: 5, scope: !50)
!54 = distinct !DISubprogram(name: "handle_did_open", linkageName: "handle_did_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = distinct !DISubprogram(name: "handle_did_change", linkageName: "handle_did_change", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58, !59, !60}
!57 = !DILocalVariable(name: "new_uris", scope: !55, file: !1, line: 137, type: !7)
!58 = !DILocalVariable(name: "new_contents", scope: !55, file: !1, line: 138, type: !7)
!59 = !DILocalVariable(name: "new_versions", scope: !55, file: !1, line: 139, type: !7)
!60 = !DILocalVariable(name: "i", scope: !55, file: !1, line: 140, type: !7)
!61 = !DILocation(line: 137, column: 5, scope: !55)
!62 = !DILocation(line: 137, scope: !55)
!63 = !DILocation(line: 138, column: 5, scope: !55)
!64 = !DILocation(line: 138, scope: !55)
!65 = !DILocation(line: 139, column: 5, scope: !55)
!66 = !DILocation(line: 139, scope: !55)
!67 = !DILocation(line: 140, column: 5, scope: !55)
!68 = !DILocation(line: 140, scope: !55)
!69 = !DILocation(line: 141, column: 5, scope: !55)
!70 = !DILocation(line: 153, column: 20, scope: !55)
!71 = !DILocation(line: 154, column: 24, scope: !55)
!72 = !DILocation(line: 155, column: 24, scope: !55)
!73 = !DILocation(line: 151, column: 11, scope: !55)
!74 = distinct !DISubprogram(name: "handle_did_close", linkageName: "handle_did_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78, !79}
!76 = !DILocalVariable(name: "new_uris", scope: !74, file: !1, line: 159, type: !7)
!77 = !DILocalVariable(name: "new_contents", scope: !74, file: !1, line: 160, type: !7)
!78 = !DILocalVariable(name: "new_versions", scope: !74, file: !1, line: 161, type: !7)
!79 = !DILocalVariable(name: "i", scope: !74, file: !1, line: 162, type: !7)
!80 = !DILocation(line: 159, column: 5, scope: !74)
!81 = !DILocation(line: 159, scope: !74)
!82 = !DILocation(line: 160, column: 5, scope: !74)
!83 = !DILocation(line: 160, scope: !74)
!84 = !DILocation(line: 161, column: 5, scope: !74)
!85 = !DILocation(line: 161, scope: !74)
!86 = !DILocation(line: 162, column: 5, scope: !74)
!87 = !DILocation(line: 162, scope: !74)
!88 = !DILocation(line: 163, column: 5, scope: !74)
!89 = !DILocation(line: 171, column: 20, scope: !74)
!90 = !DILocation(line: 172, column: 24, scope: !74)
!91 = !DILocation(line: 173, column: 24, scope: !74)
!92 = !DILocation(line: 169, column: 11, scope: !74)
!93 = distinct !DISubprogram(name: "get_vela_keywords", linkageName: "get_vela_keywords", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95}
!95 = !DILocalVariable(name: "items", scope: !93, file: !1, line: 179, type: !7)
!96 = !DILocation(line: 179, column: 5, scope: !93)
!97 = !DILocation(line: 179, scope: !93)
!98 = !DILocation(line: 200, column: 5, scope: !93)
!99 = distinct !DISubprogram(name: "get_builtin_types", linkageName: "get_builtin_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101}
!101 = !DILocalVariable(name: "items", scope: !99, file: !1, line: 204, type: !7)
!102 = !DILocation(line: 204, column: 5, scope: !99)
!103 = !DILocation(line: 204, scope: !99)
!104 = !DILocation(line: 218, column: 5, scope: !99)
!105 = distinct !DISubprogram(name: "handle_completion", linkageName: "handle_completion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108, !109, !110}
!107 = !DILocalVariable(name: "result", scope: !105, file: !1, line: 222, type: !7)
!108 = !DILocalVariable(name: "keywords", scope: !105, file: !1, line: 223, type: !7)
!109 = !DILocalVariable(name: "i", scope: !105, file: !1, line: 224, type: !7)
!110 = !DILocalVariable(name: "types", scope: !105, file: !1, line: 229, type: !7)
!111 = !DILocation(line: 222, column: 5, scope: !105)
!112 = !DILocation(line: 222, scope: !105)
!113 = !DILocation(line: 223, column: 5, scope: !105)
!114 = !DILocation(line: 223, scope: !105)
!115 = !DILocation(line: 224, column: 5, scope: !105)
!116 = !DILocation(line: 224, scope: !105)
!117 = !DILocation(line: 225, column: 5, scope: !105)
!118 = !DILocation(line: 227, column: 11, scope: !105)
!119 = !DILocation(line: 229, column: 5, scope: !105)
!120 = !DILocation(line: 229, scope: !105)
!121 = !DILocation(line: 230, column: 7, scope: !105)
!122 = !DILocation(line: 231, column: 5, scope: !105)
!123 = !DILocation(line: 233, column: 11, scope: !105)
!124 = !DILocation(line: 235, column: 5, scope: !105)
!125 = distinct !DISubprogram(name: "handle_hover", linkageName: "handle_hover", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127}
!127 = !DILocalVariable(name: "idx", scope: !125, file: !1, line: 241, type: !7)
!128 = !DILocation(line: 241, column: 5, scope: !125)
!129 = !DILocation(line: 241, scope: !125)
!130 = !DILocation(line: 242, column: 18, scope: !125)
!131 = !DILocation(line: 243, column: 45, scope: !125)
!132 = !DILocation(line: 244, column: 5, scope: !125)
!133 = distinct !DISubprogram(name: "handle_goto_definition", linkageName: "handle_goto_definition", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136, !137, !138, !139}
!135 = !DILocalVariable(name: "idx", scope: !133, file: !1, line: 250, type: !7)
!136 = !DILocalVariable(name: "content", scope: !133, file: !1, line: 252, type: !7)
!137 = !DILocalVariable(name: "word", scope: !133, file: !1, line: 254, type: !7)
!138 = !DILocalVariable(name: "local", scope: !133, file: !1, line: 257, type: !7)
!139 = !DILocalVariable(name: "use_result", scope: !133, file: !1, line: 260, type: !7)
!140 = !DILocation(line: 250, column: 5, scope: !133)
!141 = !DILocation(line: 250, scope: !133)
!142 = !DILocation(line: 251, column: 18, scope: !133)
!143 = !DILocation(line: 252, column: 5, scope: !133)
!144 = !DILocation(line: 252, scope: !133)
!145 = !DILocation(line: 253, column: 29, scope: !133)
!146 = !DILocation(line: 254, column: 5, scope: !133)
!147 = !DILocation(line: 254, scope: !133)
!148 = !DILocation(line: 255, column: 26, scope: !133)
!149 = !DILocation(line: 257, column: 5, scope: !133)
!150 = !DILocation(line: 257, scope: !133)
!151 = !DILocation(line: 258, column: 26, scope: !133)
!152 = !DILocation(line: 260, column: 5, scope: !133)
!153 = !DILocation(line: 260, scope: !133)
!154 = !DILocation(line: 261, column: 31, scope: !133)
!155 = !DILocation(line: 263, column: 5, scope: !133)
!156 = distinct !DISubprogram(name: "format_json_response", linkageName: "format_json_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159, !160}
!158 = !DILocalVariable(name: "lb", scope: !156, file: !1, line: 269, type: !7)
!159 = !DILocalVariable(name: "rb", scope: !156, file: !1, line: 270, type: !7)
!160 = !DILocalVariable(name: "q", scope: !156, file: !1, line: 271, type: !7)
!161 = !DILocation(line: 269, column: 5, scope: !156)
!162 = !DILocation(line: 269, scope: !156)
!163 = !DILocation(line: 270, column: 5, scope: !156)
!164 = !DILocation(line: 270, scope: !156)
!165 = !DILocation(line: 271, column: 5, scope: !156)
!166 = !DILocation(line: 271, scope: !156)
!167 = !DILocation(line: 272, column: 5, scope: !156)
!168 = distinct !DISubprogram(name: "format_diagnostics", linkageName: "format_diagnostics", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !169)
!169 = !{!170, !171, !172, !173, !174, !175, !176, !177}
!170 = !DILocalVariable(name: "lb", scope: !168, file: !1, line: 276, type: !7)
!171 = !DILocalVariable(name: "rb", scope: !168, file: !1, line: 277, type: !7)
!172 = !DILocalVariable(name: "q", scope: !168, file: !1, line: 278, type: !7)
!173 = !DILocalVariable(name: "items", scope: !168, file: !1, line: 279, type: !7)
!174 = !DILocalVariable(name: "i", scope: !168, file: !1, line: 280, type: !7)
!175 = !DILocalVariable(name: "d", scope: !168, file: !1, line: 282, type: !7)
!176 = !DILocalVariable(name: "entry", scope: !168, file: !1, line: 284, type: !7)
!177 = !DILocalVariable(name: "out", scope: !168, file: !1, line: 294, type: !7)
!178 = !DILocation(line: 276, column: 5, scope: !168)
!179 = !DILocation(line: 276, scope: !168)
!180 = !DILocation(line: 277, column: 5, scope: !168)
!181 = !DILocation(line: 277, scope: !168)
!182 = !DILocation(line: 278, column: 5, scope: !168)
!183 = !DILocation(line: 278, scope: !168)
!184 = !DILocation(line: 279, column: 5, scope: !168)
!185 = !DILocation(line: 279, scope: !168)
!186 = !DILocation(line: 280, column: 5, scope: !168)
!187 = !DILocation(line: 280, scope: !168)
!188 = !DILocation(line: 281, column: 5, scope: !168)
!189 = !DILocation(line: 282, column: 9, scope: !168)
!190 = !DILocation(line: 282, scope: !168)
!191 = !DILocation(line: 294, column: 5, scope: !168)
!192 = !DILocation(line: 294, scope: !168)
!193 = !DILocation(line: 295, column: 9, scope: !168)
!194 = !DILocation(line: 296, column: 9, scope: !168)
!195 = !DILocation(line: 297, column: 9, scope: !168)
!196 = !DILocation(line: 298, column: 5, scope: !168)
!197 = !DILocation(line: 283, column: 26, scope: !168)
!198 = !DILocation(line: 284, column: 9, scope: !168)
!199 = !DILocation(line: 284, scope: !168)
!200 = !DILocation(line: 285, column: 15, scope: !168)
!201 = !DILocation(line: 286, column: 15, scope: !168)
!202 = !DILocation(line: 287, column: 15, scope: !168)
!203 = !DILocation(line: 288, column: 15, scope: !168)
!204 = !DILocation(line: 289, column: 15, scope: !168)
!205 = !DILocation(line: 290, column: 15, scope: !168)
!206 = !DILocation(line: 291, column: 15, scope: !168)
!207 = !DILocation(line: 292, column: 11, scope: !168)
!208 = distinct !DISubprogram(name: "parse_message_method", linkageName: "parse_message_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !209)
!209 = !{!210, !211, !212, !213, !214, !215, !216, !217, !218}
!210 = !DILocalVariable(name: "tag", scope: !208, file: !1, line: 304, type: !7)
!211 = !DILocalVariable(name: "tlen", scope: !208, file: !1, line: 305, type: !7)
!212 = !DILocalVariable(name: "i", scope: !208, file: !1, line: 307, type: !7)
!213 = !DILocalVariable(name: "found", scope: !208, file: !1, line: 308, type: !7)
!214 = !DILocalVariable(name: "search_limit", scope: !208, file: !1, line: 309, type: !7)
!215 = !DILocalVariable(name: "j", scope: !208, file: !1, line: 319, type: !7)
!216 = !DILocalVariable(name: "found_colon", scope: !208, file: !1, line: 320, type: !7)
!217 = !DILocalVariable(name: "val_start", scope: !208, file: !1, line: 325, type: !7)
!218 = !DILocalVariable(name: "k", scope: !208, file: !1, line: 326, type: !7)
!219 = !DILocation(line: 304, column: 5, scope: !208)
!220 = !DILocation(line: 304, scope: !208)
!221 = !DILocation(line: 305, column: 5, scope: !208)
!222 = !DILocation(line: 305, scope: !208)
!223 = !DILocation(line: 306, column: 25, scope: !208)
!224 = !DILocation(line: 307, column: 5, scope: !208)
!225 = !DILocation(line: 307, scope: !208)
!226 = !DILocation(line: 308, column: 5, scope: !208)
!227 = !DILocation(line: 308, scope: !208)
!228 = !DILocation(line: 309, column: 5, scope: !208)
!229 = !DILocation(line: 309, scope: !208)
!230 = !DILocation(line: 310, column: 5, scope: !208)
!231 = !DILocation(line: 315, column: 11, scope: !208)
!232 = !DILocation(line: 312, column: 19, scope: !208)
!233 = !DILocation(line: 313, column: 15, scope: !208)
!234 = !DILocation(line: 317, column: 20, scope: !208)
!235 = !DILocation(line: 319, column: 5, scope: !208)
!236 = !DILocation(line: 319, scope: !208)
!237 = !DILocation(line: 320, column: 5, scope: !208)
!238 = !DILocation(line: 320, scope: !208)
!239 = !DILocation(line: 321, column: 5, scope: !208)
!240 = !DILocation(line: 338, column: 5, scope: !208)
!241 = !DILocation(line: 322, column: 39, scope: !208)
!242 = !DILocation(line: 333, column: 17, scope: !208)
!243 = !DILocation(line: 336, column: 11, scope: !208)
!244 = !DILocation(line: 325, column: 17, scope: !208)
!245 = !DILocation(line: 325, scope: !208)
!246 = !DILocation(line: 326, column: 17, scope: !208)
!247 = !DILocation(line: 326, scope: !208)
!248 = !DILocation(line: 327, column: 17, scope: !208)
!249 = !DILocation(line: 329, column: 25, scope: !208)
!250 = !DILocation(line: 331, column: 23, scope: !208)
