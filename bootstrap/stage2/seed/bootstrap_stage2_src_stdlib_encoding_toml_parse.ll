; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/toml_parse.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/toml_parse.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"expected integer\00" }>
@.vstr.6 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected digits after sign\00" }>
@.vstr.7 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"non-decimal integers are not supported\00" }>
@.vstr.8 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"invalid integer underscore\00" }>
@.vstr.9 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"invalid integer underscore\00" }>
@.vstr.10 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"float literals are not supported\00" }>
@.vstr.11 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"invalid integer literal\00" }>
@.vstr.12 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"expected integer\00" }>
@.vstr.13 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"invalid trailing underscore in integer\00" }>
@.vstr.14 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"unclosed array\00" }>
@.vstr.15 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"nested arrays are not supported\00" }>
@.vstr.16 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"inline tables in arrays are not supported\00" }>
@.vstr.17 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"unterminated string in array\00" }>
@.vstr.18 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"unterminated literal string in array\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"array element is empty\00" }>
@.vstr.22 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"mixed-type arrays are not supported\00" }>
@.vstr.23 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"unexpected trailing content after string\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"nested arrays or tables are not supported\00" }>
@.vstr.26 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"mixed-type arrays are not supported\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"expected value\00" }>
@.vstr.29 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"unexpected trailing content after string\00" }>
@.vstr.30 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"arrays of tables are not supported\00" }>
@.vstr.31 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"inline table values must be flattened by caller\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.33 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.34 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"unclosed inline table\00" }>
@.vstr.35 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"nested inline tables are not supported\00" }>
@.vstr.36 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"unterminated string in inline table\00" }>
@.vstr.37 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"unterminated literal string in inline table\00" }>
@.vstr.38 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"unclosed array in inline table\00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"inline table entry is empty\00" }>
@.vstr.42 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"malformed inline table entry\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"expected inline table value\00" }>
@.vstr.45 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"nested inline tables are not supported\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.47 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"duplicate key '\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.56 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"unclosed array-of-tables header\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.58 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"unclosed section header\00" }>
@.vstr.59 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"subsections of arrays-of-tables are not supported\00" }>
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.61 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"malformed key/value line; expected '='\00" }>
@.vstr.62 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.63 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"missing key before '='\00" }>
@.vstr.64 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.65 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"missing value after '='\00" }>
@.vstr.66 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.68 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"duplicate key '\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @toml_lex_is_digit(i64)

declare i64 @toml_lex_trim(i64)

declare i64 @toml_lex_first_non_ws(i64)

declare i64 @toml_lex_strip_comment(i64)

declare i64 @toml_lex_find_equals(i64)

declare i64 @toml_lex_join_parts(i64)

declare i64 @toml_lex_parse_quoted(i64, i64, i64, i64)

declare i64 @toml_lex_parse_key_path(i64, i64, i64)

define i64 @TomlValue.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @TomlValue.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlValue.__field_get_str_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %str_val = load i64, ptr %f.ptr, align 8
  ret i64 %str_val
}

define i64 @TomlValue.__field_set_str_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlValue.__field_get_int_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %int_val = load i64, ptr %f.ptr, align 8
  ret i64 %int_val
}

define i64 @TomlValue.__field_set_int_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlValue.__field_get_bool_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %bool_val = load i64, ptr %f.ptr, align 8
  ret i64 %bool_val
}

define i64 @TomlValue.__field_set_bool_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlValue.__field_get_str_arr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %str_arr = load i64, ptr %f.ptr, align 8
  ret i64 %str_arr
}

define i64 @TomlValue.__field_set_str_arr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlDoc.__field_get_keys(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %keys = load i64, ptr %f.ptr, align 8
  ret i64 %keys
}

define i64 @TomlDoc.__field_set_keys(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlDoc.__field_get_vals(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %vals = load i64, ptr %f.ptr, align 8
  ret i64 %vals
}

define i64 @TomlDoc.__field_set_vals(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlDoc.__field_get_aot_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %aot_names = load i64, ptr %f.ptr, align 8
  ret i64 %aot_names
}

define i64 @TomlDoc.__field_set_aot_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlDoc.__field_get_aot_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %aot_counts = load i64, ptr %f.ptr, align 8
  ret i64 %aot_counts
}

define i64 @TomlDoc.__field_set_aot_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlParseError.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @TomlParseError.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlParseError.__field_get_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %col = load i64, ptr %f.ptr, align 8
  ret i64 %col
}

define i64 @TomlParseError.__field_set_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlParseError.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @TomlParseError.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlValueParse.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @TomlValueParse.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlValueParse.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @TomlValueParse.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlValueParse.__field_get_err_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %err_line = load i64, ptr %f.ptr, align 8
  ret i64 %err_line
}

define i64 @TomlValueParse.__field_set_err_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlValueParse.__field_get_err_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %err_col = load i64, ptr %f.ptr, align 8
  ret i64 %err_col
}

define i64 @TomlValueParse.__field_set_err_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlValueParse.__field_get_err_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %err_msg = load i64, ptr %f.ptr, align 8
  ret i64 %err_msg
}

define i64 @TomlValueParse.__field_set_err_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @empty_value() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 %call, ptr %field4, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define internal i64 @v_string(i64 %0) !dbg !6 {
entry:
  %s = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %s, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 0, ptr %field, align 8, !dbg !7
  %s1 = load i64, ptr %s, align 8, !dbg !7, !tbaa !8
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 %s1, ptr %field2, align 8, !dbg !7
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 0, ptr %field3, align 8, !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 0, ptr %field4, align 8, !dbg !7
  %call = call i64 @List.new(), !dbg !7
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 %call, ptr %field5, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  ret i64 %struct.i64, !dbg !7
}

define internal i64 @v_int(i64 %0) !dbg !12 {
entry:
  %n = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %n, align 8, !dbg !7
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 1, ptr %field, align 8, !dbg !13
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !13
  %n2 = load i64, ptr %n, align 8, !dbg !13, !tbaa !8
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 %n2, ptr %field3, align 8, !dbg !13
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 0, ptr %field4, align 8, !dbg !13
  %call = call i64 @List.new(), !dbg !13
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !13
  store i64 %call, ptr %field5, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  ret i64 %struct.i64, !dbg !13
}

define internal i64 @v_bool(i64 %0) !dbg !14 {
entry:
  %b = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %b, align 8, !dbg !13
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 2, ptr %field, align 8, !dbg !15
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !15
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 0, ptr %field2, align 8, !dbg !15
  %b3 = load i64, ptr %b, align 8, !dbg !15, !tbaa !8
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !15
  store i64 %b3, ptr %field4, align 8, !dbg !15
  %call = call i64 @List.new(), !dbg !15
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !15
  store i64 %call, ptr %field5, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

define internal i64 @v_str_arr(i64 %0) !dbg !16 {
entry:
  %items = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %items, align 8, !dbg !15
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 3, ptr %field, align 8, !dbg !17
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !17
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !17
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !17
  store i64 0, ptr %field2, align 8, !dbg !17
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !17
  store i64 0, ptr %field3, align 8, !dbg !17
  %items4 = load i64, ptr %items, align 8, !dbg !17, !tbaa !8
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !17
  store i64 %items4, ptr %field5, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  ret i64 %struct.i64, !dbg !17
}

define internal i64 @value_ok(i64 %0) !dbg !18 {
entry:
  %v = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %v, align 8, !dbg !17
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 1, ptr %field, align 8, !dbg !19
  %v1 = load i64, ptr %v, align 8, !dbg !19, !tbaa !8
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 %v1, ptr %field2, align 8, !dbg !19
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 0, ptr %field3, align 8, !dbg !19
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !19
  store i64 0, ptr %field4, align 8, !dbg !19
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  ret i64 %struct.i64, !dbg !19
}

define internal i64 @value_err(i64 %0, i64 %1, i64 %2) !dbg !20 {
entry:
  %line = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %line, align 8, !dbg !19
  %col = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %col, align 8, !dbg !19
  %msg = alloca i64, align 8, !dbg !19
  store i64 %2, ptr %msg, align 8, !dbg !19
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 0, ptr %field, align 8, !dbg !21
  %call = call i64 @empty_value(), !dbg !21
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !21
  store i64 %call, ptr %field1, align 8, !dbg !21
  %line2 = load i64, ptr %line, align 8, !dbg !21, !tbaa !8
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !21
  store i64 %line2, ptr %field3, align 8, !dbg !21
  %col4 = load i64, ptr %col, align 8, !dbg !21, !tbaa !8
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !21
  store i64 %col4, ptr %field5, align 8, !dbg !21
  %msg6 = load i64, ptr %msg, align 8, !dbg !21, !tbaa !8
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !21
  store i64 %msg6, ptr %field7, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  ret i64 %struct.i64, !dbg !21
}

define internal i64 @scat(i64 %0, i64 %1) !dbg !22 {
entry:
  %a = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %a, align 8, !dbg !21
  %b = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %b, align 8, !dbg !21
  %a1 = load i64, ptr %a, align 8, !dbg !23, !tbaa !8
  %b2 = load i64, ptr %b, align 8, !dbg !23, !tbaa !8
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !23
  ret i64 %call, !dbg !23
}

define internal i64 @parse_int(i64 %0, i64 %1, i64 %2) !dbg !24 {
entry:
  %text = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %text, align 8, !dbg !23
  %line = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %line, align 8, !dbg !23
  %col = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %col, align 8, !dbg !23
  %text1 = load i64, ptr %text, align 8, !dbg !35, !tbaa !8
  %call = call i64 @len(i64 %text1), !dbg !35
  %n = alloca i64, align 8, !dbg !35
  store i64 %call, ptr %n, align 8, !dbg !35
    #dbg_declare(ptr %n, !26, !DIExpression(), !36)
  %eq = icmp eq i64 %call, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %line2 = load i64, ptr %line, align 8, !dbg !37, !tbaa !8
  %col3 = load i64, ptr %col, align 8, !dbg !37, !tbaa !8
  %call4 = call i64 @value_err(i64 %line2, i64 %col3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !37
  ret i64 %call4, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !38
  store i64 0, ptr %i, align 8, !dbg !38, !tbaa !8
    #dbg_declare(ptr %i, !28, !DIExpression(), !39)
  %sign = alloca i64, align 8, !dbg !40
  store i64 1, ptr %sign, align 8, !dbg !40, !tbaa !8
    #dbg_declare(ptr %sign, !29, !DIExpression(), !41)
  %text5 = load i64, ptr %text, align 8, !dbg !40, !tbaa !8
  %chr = call i64 @byte_at(i64 %text5, i64 0), !dbg !40
  %eq6 = icmp eq i64 %chr, 43, !dbg !40
  %eq.i647 = zext i1 %eq6 to i64, !dbg !40
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !40
  br i1 %cond8, label %then9, label %else10, !dbg !40

then9:                                            ; preds = %merge
  store i64 1, ptr %i, align 8, !dbg !42, !tbaa !8
  br label %merge11, !dbg !42

else10:                                           ; preds = %merge
  %text12 = load i64, ptr %text, align 8, !dbg !42, !tbaa !8
  %chr13 = call i64 @byte_at(i64 %text12, i64 0), !dbg !42
  %eq14 = icmp eq i64 %chr13, 45, !dbg !42
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !42
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !42
  br i1 %cond16, label %then17, label %else18, !dbg !42

merge11:                                          ; preds = %merge19, %then9
  %ifval20 = phi i64 [ 1, %then9 ], [ %ifval, %merge19 ], !dbg !43
  %i21 = load i64, ptr %i, align 8, !dbg !43, !tbaa !8
  %ge = icmp sge i64 %i21, %call, !dbg !43
  %ge.i64 = zext i1 %ge to i64, !dbg !43
  %cond22 = trunc i64 %ge.i64 to i1, !dbg !43
  br i1 %cond22, label %then23, label %else24, !dbg !43

then17:                                           ; preds = %else10
  store i64 -1, ptr %sign, align 8, !dbg !44, !tbaa !8
  store i64 1, ptr %i, align 8, !dbg !43, !tbaa !8
  br label %merge19, !dbg !43

else18:                                           ; preds = %else10
  br label %merge19, !dbg !43

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 1, %then17 ], [ 0, %else18 ], !dbg !43
  br label %merge11, !dbg !43

then23:                                           ; preds = %merge11
  %line26 = load i64, ptr %line, align 8, !dbg !45, !tbaa !8
  %col27 = load i64, ptr %col, align 8, !dbg !45, !tbaa !8
  %call28 = call i64 @value_err(i64 %line26, i64 %col27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !45
  ret i64 %call28, !dbg !45

else24:                                           ; preds = %merge11
  br label %merge25, !dbg !45

merge25:                                          ; preds = %else24
  %text29 = load i64, ptr %text, align 8, !dbg !45, !tbaa !8
  %i30 = load i64, ptr %i, align 8, !dbg !45, !tbaa !8
  %chr31 = call i64 @byte_at(i64 %text29, i64 %i30), !dbg !45
  %eq32 = icmp eq i64 %chr31, 48, !dbg !45
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !45
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !45
  br i1 %cond34, label %then35, label %else36, !dbg !45

then35:                                           ; preds = %merge25
  %i38 = load i64, ptr %i, align 8, !dbg !45, !tbaa !8
  %add = add i64 %i38, 1, !dbg !45
  %lt = icmp slt i64 %add, %call, !dbg !45
  %lt.i64 = zext i1 %lt to i64, !dbg !45
  %cond39 = trunc i64 %lt.i64 to i1, !dbg !45
  br i1 %cond39, label %then40, label %else41, !dbg !45

else36:                                           ; preds = %merge25
  br label %merge37, !dbg !46

merge37:                                          ; preds = %else36, %merge42
  %ifval65 = phi i64 [ %ifval64, %merge42 ], [ 0, %else36 ], !dbg !46
  %value = alloca i64, align 8, !dbg !47
  store i64 0, ptr %value, align 8, !dbg !47, !tbaa !8
    #dbg_declare(ptr %value, !31, !DIExpression(), !48)
  %digits = alloca i64, align 8, !dbg !49
  store i64 0, ptr %digits, align 8, !dbg !49, !tbaa !8
    #dbg_declare(ptr %digits, !32, !DIExpression(), !50)
  %prev_us = alloca i64, align 8, !dbg !51
  store i64 0, ptr %prev_us, align 8, !dbg !51, !tbaa !8
    #dbg_declare(ptr %prev_us, !33, !DIExpression(), !52)
  br label %while.cond, !dbg !53

then40:                                           ; preds = %then35
  %text43 = load i64, ptr %text, align 8, !dbg !54, !tbaa !8
  %i44 = load i64, ptr %i, align 8, !dbg !54, !tbaa !8
  %add45 = add i64 %i44, 1, !dbg !54
  %chr46 = call i64 @byte_at(i64 %text43, i64 %add45), !dbg !54
  %nxt = alloca i64, align 8, !dbg !54
  store i64 %chr46, ptr %nxt, align 8, !dbg !54
    #dbg_declare(ptr %nxt, !30, !DIExpression(), !55)
  %eq47 = icmp eq i64 %chr46, 120, !dbg !54
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !54
  %or.l = trunc i64 %eq.i6448 to i1, !dbg !54
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !54

else41:                                           ; preds = %then35
  br label %merge42, !dbg !46

merge42:                                          ; preds = %else41, %merge60
  %ifval64 = phi i64 [ 0, %merge60 ], [ 0, %else41 ], !dbg !46
  br label %merge37, !dbg !46

or.rhs:                                           ; preds = %then40
  %eq49 = icmp eq i64 %chr46, 111, !dbg !54
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !54
  br label %or.merge, !dbg !54

or.merge:                                         ; preds = %or.rhs, %then40
  %or = phi i64 [ 1, %then40 ], [ %eq.i6450, %or.rhs ], !dbg !54
  %or.l51 = trunc i64 %or to i1, !dbg !54
  br i1 %or.l51, label %or.merge53, label %or.rhs52, !dbg !54

or.rhs52:                                         ; preds = %or.merge
  %eq54 = icmp eq i64 %chr46, 98, !dbg !54
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !54
  br label %or.merge53, !dbg !54

or.merge53:                                       ; preds = %or.rhs52, %or.merge
  %or56 = phi i64 [ 1, %or.merge ], [ %eq.i6455, %or.rhs52 ], !dbg !54
  %cond57 = trunc i64 %or56 to i1, !dbg !54
  br i1 %cond57, label %then58, label %else59, !dbg !54

then58:                                           ; preds = %or.merge53
  %line61 = load i64, ptr %line, align 8, !dbg !46, !tbaa !8
  %col62 = load i64, ptr %col, align 8, !dbg !46, !tbaa !8
  %call63 = call i64 @value_err(i64 %line61, i64 %col62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !46
  ret i64 %call63, !dbg !46

else59:                                           ; preds = %or.merge53
  br label %merge60, !dbg !46

merge60:                                          ; preds = %else59
  br label %merge42, !dbg !46

while.cond:                                       ; preds = %merge77, %merge37
  %i66 = load i64, ptr %i, align 8, !dbg !53, !tbaa !8
  %lt67 = icmp slt i64 %i66, %call, !dbg !53
  %lt.i6468 = zext i1 %lt67 to i64, !dbg !53
  %cond69 = trunc i64 %lt.i6468 to i1, !dbg !53
  br i1 %cond69, label %while.body, label %while.end, !dbg !53

while.body:                                       ; preds = %while.cond
  %text70 = load i64, ptr %text, align 8, !dbg !56, !tbaa !8
  %i71 = load i64, ptr %i, align 8, !dbg !56, !tbaa !8
  %chr72 = call i64 @byte_at(i64 %text70, i64 %i71), !dbg !56
  %ch = alloca i64, align 8, !dbg !56
  store i64 %chr72, ptr %ch, align 8, !dbg !56
    #dbg_declare(ptr %ch, !34, !DIExpression(), !57)
  %call73 = call i64 @toml_lex_is_digit(i64 %chr72), !dbg !56
  %cond74 = trunc i64 %call73 to i1, !dbg !56
  br i1 %cond74, label %then75, label %else76, !dbg !56

while.end:                                        ; preds = %while.cond
  %digits159 = load i64, ptr %digits, align 8, !dbg !58, !tbaa !8
  %eq160 = icmp eq i64 %digits159, 0, !dbg !58
  %eq.i64161 = zext i1 %eq160 to i64, !dbg !58
  %cond162 = trunc i64 %eq.i64161 to i1, !dbg !58
  br i1 %cond162, label %then163, label %else164, !dbg !58

then75:                                           ; preds = %while.body
  %value78 = load i64, ptr %value, align 8, !dbg !59, !tbaa !8
  %mul = mul i64 %value78, 10, !dbg !59
  %sub = sub i64 %chr72, 48, !dbg !59
  %add79 = add i64 %mul, %sub, !dbg !59
  store i64 %add79, ptr %value, align 8, !dbg !59, !tbaa !8
  %digits80 = load i64, ptr %digits, align 8, !dbg !60, !tbaa !8
  %add81 = add i64 %digits80, 1, !dbg !60
  store i64 %add81, ptr %digits, align 8, !dbg !60, !tbaa !8
  store i64 0, ptr %prev_us, align 8, !dbg !61, !tbaa !8
  br label %merge77, !dbg !61

else76:                                           ; preds = %while.body
  %eq82 = icmp eq i64 %chr72, 95, !dbg !61
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !61
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !61
  br i1 %cond84, label %then85, label %else86, !dbg !61

merge77:                                          ; preds = %merge87, %then75
  %ifval156 = phi i64 [ 0, %then75 ], [ %ifval155, %merge87 ], !dbg !62
  %i157 = load i64, ptr %i, align 8, !dbg !58, !tbaa !8
  %add158 = add i64 %i157, 1, !dbg !58
  store i64 %add158, ptr %i, align 8, !dbg !58, !tbaa !8
  br label %while.cond, !dbg !58

then85:                                           ; preds = %else76
  %digits88 = load i64, ptr %digits, align 8, !dbg !61, !tbaa !8
  %eq89 = icmp eq i64 %digits88, 0, !dbg !61
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !61
  %or.l91 = trunc i64 %eq.i6490 to i1, !dbg !61
  br i1 %or.l91, label %or.merge93, label %or.rhs92, !dbg !61

else86:                                           ; preds = %else76
  %eq127 = icmp eq i64 %chr72, 46, !dbg !63
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !63
  %or.l129 = trunc i64 %eq.i64128 to i1, !dbg !63
  br i1 %or.l129, label %or.merge131, label %or.rhs130, !dbg !63

merge87:                                          ; preds = %merge144, %merge121
  %ifval155 = phi i64 [ 1, %merge121 ], [ 0, %merge144 ], !dbg !62
  br label %merge77, !dbg !62

or.rhs92:                                         ; preds = %then85
  %prev_us94 = load i64, ptr %prev_us, align 8, !dbg !61, !tbaa !8
  br label %or.merge93, !dbg !61

or.merge93:                                       ; preds = %or.rhs92, %then85
  %or95 = phi i64 [ 1, %then85 ], [ %prev_us94, %or.rhs92 ], !dbg !61
  %cond96 = trunc i64 %or95 to i1, !dbg !61
  br i1 %cond96, label %then97, label %else98, !dbg !61

then97:                                           ; preds = %or.merge93
  %line100 = load i64, ptr %line, align 8, !dbg !64, !tbaa !8
  %col101 = load i64, ptr %col, align 8, !dbg !64, !tbaa !8
  %i102 = load i64, ptr %i, align 8, !dbg !64, !tbaa !8
  %add103 = add i64 %col101, %i102, !dbg !64
  %call104 = call i64 @value_err(i64 %line100, i64 %add103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !64
  ret i64 %call104, !dbg !64

else98:                                           ; preds = %or.merge93
  br label %merge99, !dbg !64

merge99:                                          ; preds = %else98
  %i105 = load i64, ptr %i, align 8, !dbg !64, !tbaa !8
  %add106 = add i64 %i105, 1, !dbg !64
  %ge107 = icmp sge i64 %add106, %call, !dbg !64
  %ge.i64108 = zext i1 %ge107 to i64, !dbg !64
  %or.l109 = trunc i64 %ge.i64108 to i1, !dbg !64
  br i1 %or.l109, label %or.merge111, label %or.rhs110, !dbg !64

or.rhs110:                                        ; preds = %merge99
  %text112 = load i64, ptr %text, align 8, !dbg !64, !tbaa !8
  %i113 = load i64, ptr %i, align 8, !dbg !64, !tbaa !8
  %add114 = add i64 %i113, 1, !dbg !64
  %chr115 = call i64 @byte_at(i64 %text112, i64 %add114), !dbg !64
  %call116 = call i64 @toml_lex_is_digit(i64 %chr115), !dbg !64
  %not.cmp = icmp eq i64 %call116, 0, !dbg !64
  %not = zext i1 %not.cmp to i64, !dbg !64
  br label %or.merge111, !dbg !64

or.merge111:                                      ; preds = %or.rhs110, %merge99
  %or117 = phi i64 [ 1, %merge99 ], [ %not, %or.rhs110 ], !dbg !64
  %cond118 = trunc i64 %or117 to i1, !dbg !64
  br i1 %cond118, label %then119, label %else120, !dbg !64

then119:                                          ; preds = %or.merge111
  %line122 = load i64, ptr %line, align 8, !dbg !65, !tbaa !8
  %col123 = load i64, ptr %col, align 8, !dbg !65, !tbaa !8
  %i124 = load i64, ptr %i, align 8, !dbg !65, !tbaa !8
  %add125 = add i64 %col123, %i124, !dbg !65
  %call126 = call i64 @value_err(i64 %line122, i64 %add125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !65
  ret i64 %call126, !dbg !65

else120:                                          ; preds = %or.merge111
  br label %merge121, !dbg !65

merge121:                                         ; preds = %else120
  store i64 1, ptr %prev_us, align 8, !dbg !63, !tbaa !8
  br label %merge87, !dbg !63

or.rhs130:                                        ; preds = %else86
  %eq132 = icmp eq i64 %chr72, 101, !dbg !63
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !63
  br label %or.merge131, !dbg !63

or.merge131:                                      ; preds = %or.rhs130, %else86
  %or134 = phi i64 [ 1, %else86 ], [ %eq.i64133, %or.rhs130 ], !dbg !63
  %or.l135 = trunc i64 %or134 to i1, !dbg !63
  br i1 %or.l135, label %or.merge137, label %or.rhs136, !dbg !63

or.rhs136:                                        ; preds = %or.merge131
  %eq138 = icmp eq i64 %chr72, 69, !dbg !63
  %eq.i64139 = zext i1 %eq138 to i64, !dbg !63
  br label %or.merge137, !dbg !63

or.merge137:                                      ; preds = %or.rhs136, %or.merge131
  %or140 = phi i64 [ 1, %or.merge131 ], [ %eq.i64139, %or.rhs136 ], !dbg !63
  %cond141 = trunc i64 %or140 to i1, !dbg !63
  br i1 %cond141, label %then142, label %else143, !dbg !63

then142:                                          ; preds = %or.merge137
  %line145 = load i64, ptr %line, align 8, !dbg !66, !tbaa !8
  %col146 = load i64, ptr %col, align 8, !dbg !66, !tbaa !8
  %i147 = load i64, ptr %i, align 8, !dbg !66, !tbaa !8
  %add148 = add i64 %col146, %i147, !dbg !66
  %call149 = call i64 @value_err(i64 %line145, i64 %add148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !66
  ret i64 %call149, !dbg !66

else143:                                          ; preds = %or.merge137
  %line150 = load i64, ptr %line, align 8, !dbg !62, !tbaa !8
  %col151 = load i64, ptr %col, align 8, !dbg !62, !tbaa !8
  %i152 = load i64, ptr %i, align 8, !dbg !62, !tbaa !8
  %add153 = add i64 %col151, %i152, !dbg !62
  %call154 = call i64 @value_err(i64 %line150, i64 %add153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !62
  ret i64 %call154, !dbg !62

merge144:                                         ; No predecessors!
  br label %merge87, !dbg !62

then163:                                          ; preds = %while.end
  %line166 = load i64, ptr %line, align 8, !dbg !67, !tbaa !8
  %col167 = load i64, ptr %col, align 8, !dbg !67, !tbaa !8
  %call168 = call i64 @value_err(i64 %line166, i64 %col167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !67
  ret i64 %call168, !dbg !67

else164:                                          ; preds = %while.end
  br label %merge165, !dbg !67

merge165:                                         ; preds = %else164
  %prev_us169 = load i64, ptr %prev_us, align 8, !dbg !67, !tbaa !8
  %cond170 = trunc i64 %prev_us169 to i1, !dbg !67
  br i1 %cond170, label %then171, label %else172, !dbg !67

then171:                                          ; preds = %merge165
  %line174 = load i64, ptr %line, align 8, !dbg !68, !tbaa !8
  %col175 = load i64, ptr %col, align 8, !dbg !68, !tbaa !8
  %add176 = add i64 %col175, %call, !dbg !68
  %sub177 = sub i64 %add176, 1, !dbg !68
  %call178 = call i64 @value_err(i64 %line174, i64 %sub177, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !68
  ret i64 %call178, !dbg !68

else172:                                          ; preds = %merge165
  br label %merge173, !dbg !68

merge173:                                         ; preds = %else172
  %sign179 = load i64, ptr %sign, align 8, !dbg !68, !tbaa !8
  %lt180 = icmp slt i64 %sign179, 0, !dbg !68
  %lt.i64181 = zext i1 %lt180 to i64, !dbg !68
  %cond182 = trunc i64 %lt.i64181 to i1, !dbg !68
  br i1 %cond182, label %then183, label %else184, !dbg !68

then183:                                          ; preds = %merge173
  %value186 = load i64, ptr %value, align 8, !dbg !69, !tbaa !8
  %sub187 = sub i64 0, %value186, !dbg !69
  store i64 %sub187, ptr %value, align 8, !dbg !69, !tbaa !8
  br label %merge185, !dbg !69

else184:                                          ; preds = %merge173
  br label %merge185, !dbg !69

merge185:                                         ; preds = %else184, %then183
  %ifval188 = phi i64 [ %sub187, %then183 ], [ 0, %else184 ], !dbg !69
  %value189 = load i64, ptr %value, align 8, !dbg !70, !tbaa !8
  %call190 = call i64 @v_int(i64 %value189), !dbg !70
  %call191 = call i64 @value_ok(i64 %call190), !dbg !70
  ret i64 %call191, !dbg !70
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @parse_array(i64 %0, i64 %1, i64 %2) !dbg !71 {
entry:
  %text = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %text, align 8, !dbg !70
  %line = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %line, align 8, !dbg !70
  %col = alloca i64, align 8, !dbg !70
  store i64 %2, ptr %col, align 8, !dbg !70
  %text1 = load i64, ptr %text, align 8, !dbg !85, !tbaa !8
  %call = call i64 @len(i64 %text1), !dbg !85
  %n = alloca i64, align 8, !dbg !85
  store i64 %call, ptr %n, align 8, !dbg !85
    #dbg_declare(ptr %n, !73, !DIExpression(), !86)
  %lt = icmp slt i64 %call, 2, !dbg !85
  %lt.i64 = zext i1 %lt to i64, !dbg !85
  %or.l = trunc i64 %lt.i64 to i1, !dbg !85
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !85

or.rhs:                                           ; preds = %entry
  %text2 = load i64, ptr %text, align 8, !dbg !85, !tbaa !8
  %sub = sub i64 %call, 1, !dbg !85
  %chr = call i64 @byte_at(i64 %text2, i64 %sub), !dbg !85
  %ne = icmp ne i64 %chr, 93, !dbg !85
  %ne.i64 = zext i1 %ne to i64, !dbg !85
  br label %or.merge, !dbg !85

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !85
  %cond = trunc i64 %or to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

then:                                             ; preds = %or.merge
  %line3 = load i64, ptr %line, align 8, !dbg !87, !tbaa !8
  %col4 = load i64, ptr %col, align 8, !dbg !87, !tbaa !8
  %call5 = call i64 @value_err(i64 %line3, i64 %col4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !87
  ret i64 %call5, !dbg !87

else:                                             ; preds = %or.merge
  br label %merge, !dbg !87

merge:                                            ; preds = %else
  %items = alloca i64, align 8, !dbg !88
  %call6 = call i64 @List.new(), !dbg !88
  store i64 %call6, ptr %items, align 8, !dbg !88, !tbaa !8
    #dbg_declare(ptr %items, !74, !DIExpression(), !89)
  %item_start = alloca i64, align 8, !dbg !90
  store i64 1, ptr %item_start, align 8, !dbg !90, !tbaa !8
    #dbg_declare(ptr %item_start, !75, !DIExpression(), !91)
  %array_kind = alloca i64, align 8, !dbg !92
  store i64 -1, ptr %array_kind, align 8, !dbg !92, !tbaa !8
    #dbg_declare(ptr %array_kind, !76, !DIExpression(), !93)
  %in_basic = alloca i64, align 8, !dbg !94
  store i64 0, ptr %in_basic, align 8, !dbg !94, !tbaa !8
    #dbg_declare(ptr %in_basic, !77, !DIExpression(), !95)
  %in_literal = alloca i64, align 8, !dbg !96
  store i64 0, ptr %in_literal, align 8, !dbg !96, !tbaa !8
    #dbg_declare(ptr %in_literal, !78, !DIExpression(), !97)
  %escape = alloca i64, align 8, !dbg !98
  store i64 0, ptr %escape, align 8, !dbg !98, !tbaa !8
    #dbg_declare(ptr %escape, !79, !DIExpression(), !99)
  %i = alloca i64, align 8, !dbg !100
  store i64 1, ptr %i, align 8, !dbg !100, !tbaa !8
    #dbg_declare(ptr %i, !80, !DIExpression(), !101)
  br label %while.cond, !dbg !102

while.cond:                                       ; preds = %merge19, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !102, !tbaa !8
  %sub8 = sub i64 %call, 1, !dbg !102
  %lt9 = icmp slt i64 %i7, %sub8, !dbg !102
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !102
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !102
  br i1 %cond11, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %text12 = load i64, ptr %text, align 8, !dbg !103, !tbaa !8
  %i13 = load i64, ptr %i, align 8, !dbg !103, !tbaa !8
  %chr14 = call i64 @byte_at(i64 %text12, i64 %i13), !dbg !103
  %ch = alloca i64, align 8, !dbg !103
  store i64 %chr14, ptr %ch, align 8, !dbg !103
    #dbg_declare(ptr %ch, !81, !DIExpression(), !104)
  %in_basic15 = load i64, ptr %in_basic, align 8, !dbg !103, !tbaa !8
  %cond16 = trunc i64 %in_basic15 to i1, !dbg !103
  br i1 %cond16, label %then17, label %else18, !dbg !103

while.end:                                        ; preds = %while.cond
  %in_basic113 = load i64, ptr %in_basic, align 8, !dbg !105, !tbaa !8
  %cond114 = trunc i64 %in_basic113 to i1, !dbg !105
  br i1 %cond114, label %then115, label %else116, !dbg !105

then17:                                           ; preds = %while.body
  %escape20 = load i64, ptr %escape, align 8, !dbg !103, !tbaa !8
  %cond21 = trunc i64 %escape20 to i1, !dbg !103
  br i1 %cond21, label %then22, label %else23, !dbg !103

else18:                                           ; preds = %while.body
  %in_literal37 = load i64, ptr %in_literal, align 8, !dbg !106, !tbaa !8
  %cond38 = trunc i64 %in_literal37 to i1, !dbg !106
  br i1 %cond38, label %then39, label %else40, !dbg !106

merge19:                                          ; preds = %merge41, %merge24
  %ifval110 = phi i64 [ %ifval36, %merge24 ], [ %ifval109, %merge41 ], !dbg !107
  %i111 = load i64, ptr %i, align 8, !dbg !105, !tbaa !8
  %add112 = add i64 %i111, 1, !dbg !105
  store i64 %add112, ptr %i, align 8, !dbg !105, !tbaa !8
  br label %while.cond, !dbg !105

then22:                                           ; preds = %then17
  store i64 0, ptr %escape, align 8, !dbg !108, !tbaa !8
  br label %merge24, !dbg !108

else23:                                           ; preds = %then17
  %eq = icmp eq i64 %chr14, 92, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond25 = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond25, label %then26, label %else27, !dbg !108

merge24:                                          ; preds = %merge28, %then22
  %ifval36 = phi i64 [ 0, %then22 ], [ %ifval35, %merge28 ], !dbg !106
  br label %merge19, !dbg !106

then26:                                           ; preds = %else23
  store i64 1, ptr %escape, align 8, !dbg !109, !tbaa !8
  br label %merge28, !dbg !109

else27:                                           ; preds = %else23
  %eq29 = icmp eq i64 %chr14, 34, !dbg !109
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !109
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !109
  br i1 %cond31, label %then32, label %else33, !dbg !109

merge28:                                          ; preds = %merge34, %then26
  %ifval35 = phi i64 [ 1, %then26 ], [ %ifval, %merge34 ], !dbg !106
  br label %merge24, !dbg !106

then32:                                           ; preds = %else27
  store i64 0, ptr %in_basic, align 8, !dbg !106, !tbaa !8
  br label %merge34, !dbg !106

else33:                                           ; preds = %else27
  br label %merge34, !dbg !106

merge34:                                          ; preds = %else33, %then32
  %ifval = phi i64 [ 0, %then32 ], [ 0, %else33 ], !dbg !106
  br label %merge28, !dbg !106

then39:                                           ; preds = %else18
  %eq42 = icmp eq i64 %chr14, 39, !dbg !106
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !106
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !106
  br i1 %cond44, label %then45, label %else46, !dbg !106

else40:                                           ; preds = %else18
  %eq49 = icmp eq i64 %chr14, 34, !dbg !110
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !110
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !110
  br i1 %cond51, label %then52, label %else53, !dbg !110

merge41:                                          ; preds = %merge54, %merge47
  %ifval109 = phi i64 [ %ifval48, %merge47 ], [ %ifval108, %merge54 ], !dbg !107
  br label %merge19, !dbg !107

then45:                                           ; preds = %then39
  store i64 0, ptr %in_literal, align 8, !dbg !110, !tbaa !8
  br label %merge47, !dbg !110

else46:                                           ; preds = %then39
  br label %merge47, !dbg !110

merge47:                                          ; preds = %else46, %then45
  %ifval48 = phi i64 [ 0, %then45 ], [ 0, %else46 ], !dbg !110
  br label %merge41, !dbg !110

then52:                                           ; preds = %else40
  store i64 1, ptr %in_basic, align 8, !dbg !111, !tbaa !8
  br label %merge54, !dbg !111

else53:                                           ; preds = %else40
  %eq55 = icmp eq i64 %chr14, 39, !dbg !111
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !111
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !111
  br i1 %cond57, label %then58, label %else59, !dbg !111

merge54:                                          ; preds = %merge60, %then52
  %ifval108 = phi i64 [ 1, %then52 ], [ %ifval107, %merge60 ], !dbg !107
  br label %merge41, !dbg !107

then58:                                           ; preds = %else53
  store i64 1, ptr %in_literal, align 8, !dbg !112, !tbaa !8
  br label %merge60, !dbg !112

else59:                                           ; preds = %else53
  %eq61 = icmp eq i64 %chr14, 91, !dbg !112
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !112
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !112
  br i1 %cond63, label %then64, label %else65, !dbg !112

merge60:                                          ; preds = %merge66, %then58
  %ifval107 = phi i64 [ 1, %then58 ], [ %ifval106, %merge66 ], !dbg !107
  br label %merge54, !dbg !107

then64:                                           ; preds = %else59
  %line67 = load i64, ptr %line, align 8, !dbg !113, !tbaa !8
  %col68 = load i64, ptr %col, align 8, !dbg !113, !tbaa !8
  %i69 = load i64, ptr %i, align 8, !dbg !113, !tbaa !8
  %add = add i64 %col68, %i69, !dbg !113
  %call70 = call i64 @value_err(i64 %line67, i64 %add, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !113
  ret i64 %call70, !dbg !113

else65:                                           ; preds = %else59
  %eq71 = icmp eq i64 %chr14, 123, !dbg !113
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !113
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !113
  br i1 %cond73, label %then74, label %else75, !dbg !113

merge66:                                          ; preds = %merge76
  br label %merge60, !dbg !107

then74:                                           ; preds = %else65
  %line77 = load i64, ptr %line, align 8, !dbg !114, !tbaa !8
  %col78 = load i64, ptr %col, align 8, !dbg !114, !tbaa !8
  %i79 = load i64, ptr %i, align 8, !dbg !114, !tbaa !8
  %add80 = add i64 %col78, %i79, !dbg !114
  %call81 = call i64 @value_err(i64 %line77, i64 %add80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !114
  ret i64 %call81, !dbg !114

else75:                                           ; preds = %else65
  %eq82 = icmp eq i64 %chr14, 44, !dbg !114
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !114
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !114
  br i1 %cond84, label %then85, label %else86, !dbg !114

merge76:                                          ; preds = %merge87
  br label %merge66, !dbg !107

then85:                                           ; preds = %else75
  %text88 = load i64, ptr %text, align 8, !dbg !115, !tbaa !8
  %item_start89 = load i64, ptr %item_start, align 8, !dbg !115, !tbaa !8
  %i90 = load i64, ptr %i, align 8, !dbg !115, !tbaa !8
  %line91 = load i64, ptr %line, align 8, !dbg !115, !tbaa !8
  %col92 = load i64, ptr %col, align 8, !dbg !115, !tbaa !8
  %items93 = load i64, ptr %items, align 8, !dbg !115, !tbaa !8
  %ref = load ptr, ptr %items, align 8, !dbg !115, !tbaa !116
  %array_kind94 = load i64, ptr %array_kind, align 8, !dbg !115, !tbaa !8
  %call95 = call i64 @array_take_item(i64 %text88, i64 %item_start89, i64 %i90, i64 %line91, i64 %col92, ptr %ref, i64 %array_kind94), !dbg !115
  %vp = alloca i64, align 8, !dbg !115
  store i64 %call95, ptr %vp, align 8, !dbg !115
    #dbg_declare(ptr %vp, !82, !DIExpression(), !118)
  %s.ptr = inttoptr i64 %call95 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !115
  %ok = load i64, ptr %field, align 8, !dbg !115
  %not.cmp = icmp eq i64 %ok, 0, !dbg !115
  %not = zext i1 %not.cmp to i64, !dbg !115
  %cond96 = trunc i64 %not to i1, !dbg !115
  br i1 %cond96, label %then97, label %else98, !dbg !115

else86:                                           ; preds = %else75
  br label %merge87, !dbg !107

merge87:                                          ; preds = %else86, %merge99
  %ifval106 = phi i64 [ %add105, %merge99 ], [ 0, %else86 ], !dbg !107
  br label %merge76, !dbg !107

then97:                                           ; preds = %then85
  ret i64 %call95, !dbg !119

else98:                                           ; preds = %then85
  br label %merge99, !dbg !119

merge99:                                          ; preds = %else98
  %s.ptr100 = inttoptr i64 %call95 to ptr, !dbg !120
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 1, !dbg !120
  %value = load i64, ptr %field101, align 8, !dbg !120
  %s.ptr102 = inttoptr i64 %value to ptr, !dbg !120
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 0, !dbg !120
  %kind = load i64, ptr %field103, align 8, !dbg !120
  store i64 %kind, ptr %array_kind, align 8, !dbg !120, !tbaa !8
  %i104 = load i64, ptr %i, align 8, !dbg !107, !tbaa !8
  %add105 = add i64 %i104, 1, !dbg !107
  store i64 %add105, ptr %item_start, align 8, !dbg !107, !tbaa !8
  br label %merge87, !dbg !107

then115:                                          ; preds = %while.end
  %line118 = load i64, ptr %line, align 8, !dbg !121, !tbaa !8
  %col119 = load i64, ptr %col, align 8, !dbg !121, !tbaa !8
  %call120 = call i64 @value_err(i64 %line118, i64 %col119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !121
  ret i64 %call120, !dbg !121

else116:                                          ; preds = %while.end
  br label %merge117, !dbg !121

merge117:                                         ; preds = %else116
  %in_literal121 = load i64, ptr %in_literal, align 8, !dbg !121, !tbaa !8
  %cond122 = trunc i64 %in_literal121 to i1, !dbg !121
  br i1 %cond122, label %then123, label %else124, !dbg !121

then123:                                          ; preds = %merge117
  %line126 = load i64, ptr %line, align 8, !dbg !122, !tbaa !8
  %col127 = load i64, ptr %col, align 8, !dbg !122, !tbaa !8
  %call128 = call i64 @value_err(i64 %line126, i64 %col127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !122
  ret i64 %call128, !dbg !122

else124:                                          ; preds = %merge117
  br label %merge125, !dbg !122

merge125:                                         ; preds = %else124
  %text129 = load i64, ptr %text, align 8, !dbg !123, !tbaa !8
  %item_start130 = load i64, ptr %item_start, align 8, !dbg !123, !tbaa !8
  %sub131 = sub i64 %call, 1, !dbg !123
  %call132 = call i64 @slice(i64 %text129, i64 %item_start130, i64 %sub131), !dbg !123
  %call133 = call i64 @toml_lex_trim(i64 %call132), !dbg !123
  %last_raw = alloca i64, align 8, !dbg !123
  store i64 %call133, ptr %last_raw, align 8, !dbg !123
    #dbg_declare(ptr %last_raw, !83, !DIExpression(), !124)
  %streq = call i64 @str_eq(i64 %call133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !123
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !123
  %strne = zext i1 %strne.cmp to i64, !dbg !123
  %cond134 = trunc i64 %strne to i1, !dbg !123
  br i1 %cond134, label %then135, label %else136, !dbg !123

then135:                                          ; preds = %merge125
  %text138 = load i64, ptr %text, align 8, !dbg !125, !tbaa !8
  %item_start139 = load i64, ptr %item_start, align 8, !dbg !125, !tbaa !8
  %sub140 = sub i64 %call, 1, !dbg !125
  %line141 = load i64, ptr %line, align 8, !dbg !125, !tbaa !8
  %col142 = load i64, ptr %col, align 8, !dbg !125, !tbaa !8
  %items143 = load i64, ptr %items, align 8, !dbg !125, !tbaa !8
  %ref144 = load ptr, ptr %items, align 8, !dbg !125, !tbaa !116
  %array_kind145 = load i64, ptr %array_kind, align 8, !dbg !125, !tbaa !8
  %call146 = call i64 @array_take_item(i64 %text138, i64 %item_start139, i64 %sub140, i64 %line141, i64 %col142, ptr %ref144, i64 %array_kind145), !dbg !125
  %vp147 = alloca i64, align 8, !dbg !125
  store i64 %call146, ptr %vp147, align 8, !dbg !125
    #dbg_declare(ptr %vp147, !84, !DIExpression(), !126)
  %s.ptr148 = inttoptr i64 %call146 to ptr, !dbg !125
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 0, !dbg !125
  %ok150 = load i64, ptr %field149, align 8, !dbg !125
  %not.cmp151 = icmp eq i64 %ok150, 0, !dbg !125
  %not152 = zext i1 %not.cmp151 to i64, !dbg !125
  %cond153 = trunc i64 %not152 to i1, !dbg !125
  br i1 %cond153, label %then154, label %else155, !dbg !125

else136:                                          ; preds = %merge125
  br label %merge137, !dbg !127

merge137:                                         ; preds = %else136, %merge156
  %ifval163 = phi i64 [ %kind162, %merge156 ], [ 0, %else136 ], !dbg !127
  %items164 = load i64, ptr %items, align 8, !dbg !128, !tbaa !8
  %call165 = call i64 @v_str_arr(i64 %items164), !dbg !128
  %call166 = call i64 @value_ok(i64 %call165), !dbg !128
  ret i64 %call166, !dbg !128

then154:                                          ; preds = %then135
  ret i64 %call146, !dbg !129

else155:                                          ; preds = %then135
  br label %merge156, !dbg !129

merge156:                                         ; preds = %else155
  %s.ptr157 = inttoptr i64 %call146 to ptr, !dbg !127
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 1, !dbg !127
  %value159 = load i64, ptr %field158, align 8, !dbg !127
  %s.ptr160 = inttoptr i64 %value159 to ptr, !dbg !127
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 0, !dbg !127
  %kind162 = load i64, ptr %field161, align 8, !dbg !127
  store i64 %kind162, ptr %array_kind, align 8, !dbg !127, !tbaa !8
  br label %merge137, !dbg !127
}

define internal i64 @array_take_item(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !130 {
entry:
  %text = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %text, align 8, !dbg !128
  %item_start = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %item_start, align 8, !dbg !128
  %item_end = alloca i64, align 8, !dbg !128
  store i64 %2, ptr %item_end, align 8, !dbg !128
  %line = alloca i64, align 8, !dbg !128
  store i64 %3, ptr %line, align 8, !dbg !128
  %col = alloca i64, align 8, !dbg !128
  store i64 %4, ptr %col, align 8, !dbg !128
  %items = alloca i64, align 8, !dbg !128
  store i64 %5, ptr %items, align 8, !dbg !128
  %array_kind = alloca i64, align 8, !dbg !128
  store i64 %6, ptr %array_kind, align 8, !dbg !128
  %text1 = load i64, ptr %text, align 8, !dbg !136, !tbaa !8
  %item_start2 = load i64, ptr %item_start, align 8, !dbg !136, !tbaa !8
  %item_end3 = load i64, ptr %item_end, align 8, !dbg !136, !tbaa !8
  %call = call i64 @slice(i64 %text1, i64 %item_start2, i64 %item_end3), !dbg !136
  %call4 = call i64 @toml_lex_trim(i64 %call), !dbg !136
  %raw = alloca i64, align 8, !dbg !136
  store i64 %call4, ptr %raw, align 8, !dbg !136
    #dbg_declare(ptr %raw, !132, !DIExpression(), !137)
  %streq = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !136
  %cond = trunc i64 %streq to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  %line5 = load i64, ptr %line, align 8, !dbg !138, !tbaa !8
  %col6 = load i64, ptr %col, align 8, !dbg !138, !tbaa !8
  %item_start7 = load i64, ptr %item_start, align 8, !dbg !138, !tbaa !8
  %add = add i64 %col6, %item_start7, !dbg !138
  %call8 = call i64 @value_err(i64 %line5, i64 %add, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !138
  ret i64 %call8, !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %col9 = load i64, ptr %col, align 8, !dbg !139, !tbaa !8
  %item_start10 = load i64, ptr %item_start, align 8, !dbg !139, !tbaa !8
  %add11 = add i64 %col9, %item_start10, !dbg !139
  %item_col = alloca i64, align 8, !dbg !139
  store i64 %add11, ptr %item_col, align 8, !dbg !139
    #dbg_declare(ptr %item_col, !133, !DIExpression(), !140)
  %chr = call i64 @byte_at(i64 %call4, i64 0), !dbg !141
  %first_ch = alloca i64, align 8, !dbg !141
  store i64 %chr, ptr %first_ch, align 8, !dbg !141
    #dbg_declare(ptr %first_ch, !134, !DIExpression(), !142)
  %eq = icmp eq i64 %chr, 34, !dbg !141
  %eq.i64 = zext i1 %eq to i64, !dbg !141
  %or.l = trunc i64 %eq.i64 to i1, !dbg !141
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !141

or.rhs:                                           ; preds = %merge
  %eq12 = icmp eq i64 %chr, 39, !dbg !141
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !141
  br label %or.merge, !dbg !141

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i6413, %or.rhs ], !dbg !141
  %cond14 = trunc i64 %or to i1, !dbg !141
  br i1 %cond14, label %then15, label %else16, !dbg !141

then15:                                           ; preds = %or.merge
  %array_kind18 = load i64, ptr %array_kind, align 8, !dbg !141, !tbaa !8
  %ge = icmp sge i64 %array_kind18, 0, !dbg !141
  %ge.i64 = zext i1 %ge to i64, !dbg !141
  %and.l = trunc i64 %ge.i64 to i1, !dbg !141
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !141

else16:                                           ; preds = %or.merge
  br label %merge17, !dbg !143

merge17:                                          ; preds = %else16
  %eq57 = icmp eq i64 %chr, 91, !dbg !143
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !143
  %or.l59 = trunc i64 %eq.i6458 to i1, !dbg !143
  br i1 %or.l59, label %or.merge61, label %or.rhs60, !dbg !143

and.rhs:                                          ; preds = %then15
  %array_kind19 = load i64, ptr %array_kind, align 8, !dbg !141, !tbaa !8
  %ne = icmp ne i64 %array_kind19, 3, !dbg !141
  %ne.i64 = zext i1 %ne to i64, !dbg !141
  %and.r = trunc i64 %ne.i64 to i1, !dbg !141
  br label %and.merge, !dbg !141

and.merge:                                        ; preds = %and.rhs, %then15
  %and = phi i64 [ 0, %then15 ], [ %ne.i64, %and.rhs ], !dbg !141
  %cond20 = trunc i64 %and to i1, !dbg !141
  br i1 %cond20, label %then21, label %else22, !dbg !141

then21:                                           ; preds = %and.merge
  %line24 = load i64, ptr %line, align 8, !dbg !144, !tbaa !8
  %call25 = call i64 @value_err(i64 %line24, i64 %add11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !144
  ret i64 %call25, !dbg !144

else22:                                           ; preds = %and.merge
  br label %merge23, !dbg !144

merge23:                                          ; preds = %else22
  %line26 = load i64, ptr %line, align 8, !dbg !145, !tbaa !8
  %call27 = call i64 @toml_lex_parse_quoted(i64 %call4, i64 0, i64 %line26, i64 %add11), !dbg !145
  %tp = alloca i64, align 8, !dbg !145
  store i64 %call27, ptr %tp, align 8, !dbg !145
    #dbg_declare(ptr %tp, !135, !DIExpression(), !146)
  %call28 = call i64 @TomlTextParse.__field_get_ok(i64 %call27), !dbg !145
  %not.cmp = icmp eq i64 %call28, 0, !dbg !145
  %not = zext i1 %not.cmp to i64, !dbg !145
  %cond29 = trunc i64 %not to i1, !dbg !145
  br i1 %cond29, label %then30, label %else31, !dbg !145

then30:                                           ; preds = %merge23
  %call33 = call i64 @TomlTextParse.__field_get_err_line(i64 %call27), !dbg !147
  %call34 = call i64 @TomlTextParse.__field_get_err_col(i64 %call27), !dbg !147
  %call35 = call i64 @TomlTextParse.__field_get_err_msg(i64 %call27), !dbg !147
  %call36 = call i64 @value_err(i64 %call33, i64 %call34, i64 %call35), !dbg !147
  ret i64 %call36, !dbg !147

else31:                                           ; preds = %merge23
  br label %merge32, !dbg !147

merge32:                                          ; preds = %else31
  %call37 = call i64 @TomlTextParse.__field_get_end(i64 %call27), !dbg !147
  %call38 = call i64 @len(i64 %call4), !dbg !147
  %ne39 = icmp ne i64 %call37, %call38, !dbg !147
  %ne.i6440 = zext i1 %ne39 to i64, !dbg !147
  %cond41 = trunc i64 %ne.i6440 to i1, !dbg !147
  br i1 %cond41, label %then42, label %else43, !dbg !147

then42:                                           ; preds = %merge32
  %line45 = load i64, ptr %line, align 8, !dbg !148, !tbaa !8
  %call46 = call i64 @TomlTextParse.__field_get_end(i64 %call27), !dbg !148
  %add47 = add i64 %add11, %call46, !dbg !148
  %call48 = call i64 @value_err(i64 %line45, i64 %add47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !148
  ret i64 %call48, !dbg !148

else43:                                           ; preds = %merge32
  br label %merge44, !dbg !148

merge44:                                          ; preds = %else43
  %items49 = load i64, ptr %items, align 8, !dbg !148, !tbaa !8
  %call50 = call i64 @TomlTextParse.__field_get_value(i64 %call27), !dbg !148
  %7 = call i64 @__typed_list_push_8(i64 %items49, i64 %call50), !dbg !148
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !143
  store i64 3, ptr %field, align 8, !dbg !143
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !143
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field51, align 8, !dbg !143
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !143
  store i64 0, ptr %field52, align 8, !dbg !143
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !143
  store i64 0, ptr %field53, align 8, !dbg !143
  %call54 = call i64 @List.new(), !dbg !143
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !143
  store i64 %call54, ptr %field55, align 8, !dbg !143
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !143
  %call56 = call i64 @value_ok(i64 %struct.i64), !dbg !143
  ret i64 %call56, !dbg !143

or.rhs60:                                         ; preds = %merge17
  %eq62 = icmp eq i64 %chr, 123, !dbg !143
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !143
  br label %or.merge61, !dbg !143

or.merge61:                                       ; preds = %or.rhs60, %merge17
  %or64 = phi i64 [ 1, %merge17 ], [ %eq.i6463, %or.rhs60 ], !dbg !143
  %cond65 = trunc i64 %or64 to i1, !dbg !143
  br i1 %cond65, label %then66, label %else67, !dbg !143

then66:                                           ; preds = %or.merge61
  %line69 = load i64, ptr %line, align 8, !dbg !149, !tbaa !8
  %call70 = call i64 @value_err(i64 %line69, i64 %add11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !149
  ret i64 %call70, !dbg !149

else67:                                           ; preds = %or.merge61
  br label %merge68, !dbg !149

merge68:                                          ; preds = %else67
  %line71 = load i64, ptr %line, align 8, !dbg !150, !tbaa !8
  %call72 = call i64 @value_err(i64 %line71, i64 %add11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !150
  ret i64 %call72, !dbg !150
}

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @TomlTextParse.__field_get_ok(i64)

declare i64 @TomlTextParse.__field_get_err_line(i64)

declare i64 @TomlTextParse.__field_get_err_col(i64)

declare i64 @TomlTextParse.__field_get_err_msg(i64)

declare i64 @TomlTextParse.__field_get_end(i64)

declare i64 @TomlTextParse.__field_get_value(i64)

declare i64 @__typed_list_push_8(i64, i64)

define internal i64 @parse_value(i64 %0, i64 %1, i64 %2) !dbg !151 {
entry:
  %text = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %text, align 8, !dbg !150
  %line = alloca i64, align 8, !dbg !150
  store i64 %1, ptr %line, align 8, !dbg !150
  %col = alloca i64, align 8, !dbg !150
  store i64 %2, ptr %col, align 8, !dbg !150
  %text1 = load i64, ptr %text, align 8, !dbg !156, !tbaa !8
  %call = call i64 @toml_lex_trim(i64 %text1), !dbg !156
  %t = alloca i64, align 8, !dbg !156
  store i64 %call, ptr %t, align 8, !dbg !156
    #dbg_declare(ptr %t, !153, !DIExpression(), !157)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !156
  %cond = trunc i64 %streq to i1, !dbg !156
  br i1 %cond, label %then, label %else, !dbg !156

then:                                             ; preds = %entry
  %line2 = load i64, ptr %line, align 8, !dbg !158, !tbaa !8
  %col3 = load i64, ptr %col, align 8, !dbg !158, !tbaa !8
  %call4 = call i64 @value_err(i64 %line2, i64 %col3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !158
  ret i64 %call4, !dbg !158

else:                                             ; preds = %entry
  br label %merge, !dbg !158

merge:                                            ; preds = %else
  %chr = call i64 @byte_at(i64 %call, i64 0), !dbg !159
  %first = alloca i64, align 8, !dbg !159
  store i64 %chr, ptr %first, align 8, !dbg !159
    #dbg_declare(ptr %first, !154, !DIExpression(), !160)
  %eq = icmp eq i64 %chr, 34, !dbg !159
  %eq.i64 = zext i1 %eq to i64, !dbg !159
  %or.l = trunc i64 %eq.i64 to i1, !dbg !159
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !159

or.rhs:                                           ; preds = %merge
  %eq5 = icmp eq i64 %chr, 39, !dbg !159
  %eq.i646 = zext i1 %eq5 to i64, !dbg !159
  br label %or.merge, !dbg !159

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i646, %or.rhs ], !dbg !159
  %cond7 = trunc i64 %or to i1, !dbg !159
  br i1 %cond7, label %then8, label %else9, !dbg !159

then8:                                            ; preds = %or.merge
  %line11 = load i64, ptr %line, align 8, !dbg !161, !tbaa !8
  %col12 = load i64, ptr %col, align 8, !dbg !161, !tbaa !8
  %call13 = call i64 @toml_lex_parse_quoted(i64 %call, i64 0, i64 %line11, i64 %col12), !dbg !161
  %tp = alloca i64, align 8, !dbg !161
  store i64 %call13, ptr %tp, align 8, !dbg !161
    #dbg_declare(ptr %tp, !155, !DIExpression(), !162)
  %call14 = call i64 @TomlTextParse.__field_get_ok(i64 %call13), !dbg !161
  %not.cmp = icmp eq i64 %call14, 0, !dbg !161
  %not = zext i1 %not.cmp to i64, !dbg !161
  %cond15 = trunc i64 %not to i1, !dbg !161
  br i1 %cond15, label %then16, label %else17, !dbg !161

else9:                                            ; preds = %or.merge
  br label %merge10, !dbg !163

merge10:                                          ; preds = %else9
  %eq36 = icmp eq i64 %chr, 91, !dbg !163
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !163
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !163
  br i1 %cond38, label %then39, label %else40, !dbg !163

then16:                                           ; preds = %then8
  %call19 = call i64 @TomlTextParse.__field_get_err_line(i64 %call13), !dbg !164
  %call20 = call i64 @TomlTextParse.__field_get_err_col(i64 %call13), !dbg !164
  %call21 = call i64 @TomlTextParse.__field_get_err_msg(i64 %call13), !dbg !164
  %call22 = call i64 @value_err(i64 %call19, i64 %call20, i64 %call21), !dbg !164
  ret i64 %call22, !dbg !164

else17:                                           ; preds = %then8
  br label %merge18, !dbg !164

merge18:                                          ; preds = %else17
  %call23 = call i64 @TomlTextParse.__field_get_end(i64 %call13), !dbg !164
  %call24 = call i64 @len(i64 %call), !dbg !164
  %ne = icmp ne i64 %call23, %call24, !dbg !164
  %ne.i64 = zext i1 %ne to i64, !dbg !164
  %cond25 = trunc i64 %ne.i64 to i1, !dbg !164
  br i1 %cond25, label %then26, label %else27, !dbg !164

then26:                                           ; preds = %merge18
  %line29 = load i64, ptr %line, align 8, !dbg !165, !tbaa !8
  %col30 = load i64, ptr %col, align 8, !dbg !165, !tbaa !8
  %call31 = call i64 @TomlTextParse.__field_get_end(i64 %call13), !dbg !165
  %add = add i64 %col30, %call31, !dbg !165
  %call32 = call i64 @value_err(i64 %line29, i64 %add, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !165
  ret i64 %call32, !dbg !165

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !165

merge28:                                          ; preds = %else27
  %call33 = call i64 @TomlTextParse.__field_get_value(i64 %call13), !dbg !163
  %call34 = call i64 @v_string(i64 %call33), !dbg !163
  %call35 = call i64 @value_ok(i64 %call34), !dbg !163
  ret i64 %call35, !dbg !163

then39:                                           ; preds = %merge10
  %call42 = call i64 @len(i64 %call), !dbg !163
  %ge = icmp sge i64 %call42, 2, !dbg !163
  %ge.i64 = zext i1 %ge to i64, !dbg !163
  %cond43 = trunc i64 %ge.i64 to i1, !dbg !163
  br i1 %cond43, label %then44, label %else45, !dbg !163

else40:                                           ; preds = %merge10
  br label %merge41, !dbg !166

merge41:                                          ; preds = %else40
  %eq60 = icmp eq i64 %chr, 123, !dbg !166
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !166
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !166
  br i1 %cond62, label %then63, label %else64, !dbg !166

then44:                                           ; preds = %then39
  %chr47 = call i64 @byte_at(i64 %call, i64 1), !dbg !163
  %eq48 = icmp eq i64 %chr47, 91, !dbg !163
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !163
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !163
  br i1 %cond50, label %then51, label %else52, !dbg !163

else45:                                           ; preds = %then39
  br label %merge46, !dbg !167

merge46:                                          ; preds = %else45, %merge53
  %ifval = phi i64 [ 0, %merge53 ], [ 0, %else45 ], !dbg !167
  %line57 = load i64, ptr %line, align 8, !dbg !166, !tbaa !8
  %col58 = load i64, ptr %col, align 8, !dbg !166, !tbaa !8
  %call59 = call i64 @parse_array(i64 %call, i64 %line57, i64 %col58), !dbg !166
  ret i64 %call59, !dbg !166

then51:                                           ; preds = %then44
  %line54 = load i64, ptr %line, align 8, !dbg !167, !tbaa !8
  %col55 = load i64, ptr %col, align 8, !dbg !167, !tbaa !8
  %call56 = call i64 @value_err(i64 %line54, i64 %col55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !167
  ret i64 %call56, !dbg !167

else52:                                           ; preds = %then44
  br label %merge53, !dbg !167

merge53:                                          ; preds = %else52
  br label %merge46, !dbg !167

then63:                                           ; preds = %merge41
  %line66 = load i64, ptr %line, align 8, !dbg !168, !tbaa !8
  %col67 = load i64, ptr %col, align 8, !dbg !168, !tbaa !8
  %call68 = call i64 @value_err(i64 %line66, i64 %col67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !168
  ret i64 %call68, !dbg !168

else64:                                           ; preds = %merge41
  br label %merge65, !dbg !168

merge65:                                          ; preds = %else64
  %streq69 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !168
  %cond70 = trunc i64 %streq69 to i1, !dbg !168
  br i1 %cond70, label %then71, label %else72, !dbg !168

then71:                                           ; preds = %merge65
  %call74 = call i64 @v_bool(i64 1), !dbg !169
  %call75 = call i64 @value_ok(i64 %call74), !dbg !169
  ret i64 %call75, !dbg !169

else72:                                           ; preds = %merge65
  br label %merge73, !dbg !169

merge73:                                          ; preds = %else72
  %streq76 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !169
  %cond77 = trunc i64 %streq76 to i1, !dbg !169
  br i1 %cond77, label %then78, label %else79, !dbg !169

then78:                                           ; preds = %merge73
  %call81 = call i64 @v_bool(i64 0), !dbg !170
  %call82 = call i64 @value_ok(i64 %call81), !dbg !170
  ret i64 %call82, !dbg !170

else79:                                           ; preds = %merge73
  br label %merge80, !dbg !170

merge80:                                          ; preds = %else79
  %line83 = load i64, ptr %line, align 8, !dbg !171, !tbaa !8
  %col84 = load i64, ptr %col, align 8, !dbg !171, !tbaa !8
  %call85 = call i64 @parse_int(i64 %call, i64 %line83, i64 %col84), !dbg !171
  ret i64 %call85, !dbg !171
}

define internal i64 @doc_find_index(i64 %0, i64 %1) !dbg !172 {
entry:
  %doc = alloca i64, align 8, !dbg !171
  store i64 %0, ptr %doc, align 8, !dbg !171
  %key = alloca i64, align 8, !dbg !171
  store i64 %1, ptr %key, align 8, !dbg !171
  %doc1 = load i64, ptr %doc, align 8, !dbg !178, !tbaa !8
  %s.ptr = inttoptr i64 %doc1 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !178
  %keys = load i64, ptr %field, align 8, !dbg !178
  %keys2 = alloca i64, align 8, !dbg !178
  store i64 %keys, ptr %keys2, align 8, !dbg !178
    #dbg_declare(ptr %keys2, !174, !DIExpression(), !179)
  %call = call i64 @List.len(i64 %keys), !dbg !180
  %n = alloca i64, align 8, !dbg !180
  store i64 %call, ptr %n, align 8, !dbg !180
    #dbg_declare(ptr %n, !175, !DIExpression(), !181)
  %i = alloca i64, align 8, !dbg !182
  store i64 0, ptr %i, align 8, !dbg !182, !tbaa !8
    #dbg_declare(ptr %i, !176, !DIExpression(), !183)
  br label %while.cond, !dbg !184

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !184, !tbaa !8
  %lt = icmp slt i64 %i3, %call, !dbg !184
  %lt.i64 = zext i1 %lt to i64, !dbg !184
  %cond = trunc i64 %lt.i64 to i1, !dbg !184
  br i1 %cond, label %while.body, label %while.end, !dbg !184

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !185, !tbaa !8
  %idx = call i64 @List.__index(i64 %keys, i64 %i4), !dbg !185
  %k = alloca i64, align 8, !dbg !185
  store i64 %idx, ptr %k, align 8, !dbg !185
    #dbg_declare(ptr %k, !177, !DIExpression(), !186)
  %key5 = load i64, ptr %key, align 8, !dbg !185, !tbaa !8
  %streq = call i64 @str_eq(i64 %idx, i64 %key5), !dbg !185
  %cond6 = trunc i64 %streq to i1, !dbg !185
  br i1 %cond6, label %then, label %else, !dbg !185

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !187

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !188, !tbaa !8
  ret i64 %i7, !dbg !188

else:                                             ; preds = %while.body
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !189, !tbaa !8
  %add = add i64 %i8, 1, !dbg !189
  store i64 %add, ptr %i, align 8, !dbg !189, !tbaa !8
  br label %while.cond, !dbg !189
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @doc_add(i64 %0, i64 %1, i64 %2) !dbg !190 {
entry:
  %doc = alloca i64, align 8, !dbg !187
  store i64 %0, ptr %doc, align 8, !dbg !187
  %key = alloca i64, align 8, !dbg !187
  store i64 %1, ptr %key, align 8, !dbg !187
  %val = alloca i64, align 8, !dbg !187
  store i64 %2, ptr %val, align 8, !dbg !187
  %doc1 = load i64, ptr %doc, align 8, !dbg !187, !tbaa !8
  %key2 = load i64, ptr %key, align 8, !dbg !187, !tbaa !8
  %call = call i64 @doc_find_index(i64 %doc1, i64 %key2), !dbg !187
  %ge = icmp sge i64 %call, 0, !dbg !187
  %ge.i64 = zext i1 %ge to i64, !dbg !187
  %cond = trunc i64 %ge.i64 to i1, !dbg !187
  br i1 %cond, label %then, label %else, !dbg !187

then:                                             ; preds = %entry
  ret i64 0, !dbg !191

else:                                             ; preds = %entry
  br label %merge, !dbg !191

merge:                                            ; preds = %else
  %doc3 = load i64, ptr %doc, align 8, !dbg !191, !tbaa !8
  %s.ptr = inttoptr i64 %doc3 to ptr, !dbg !191
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !191
  %keys = load i64, ptr %field, align 8, !dbg !191
  %key4 = load i64, ptr %key, align 8, !dbg !191, !tbaa !8
  %call5 = call i64 @List.push(i64 %keys, i64 %key4), !dbg !191
  %doc6 = load i64, ptr %doc, align 8, !dbg !191, !tbaa !8
  %s.ptr7 = inttoptr i64 %doc6 to ptr, !dbg !191
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !191
  %vals = load i64, ptr %field8, align 8, !dbg !191
  %val9 = load i64, ptr %val, align 8, !dbg !191, !tbaa !8
  %call10 = call i64 @List.push(i64 %vals, i64 %val9), !dbg !191
  ret i64 1, !dbg !192
}

declare i64 @List.push(i64, i64)

define internal i64 @set_err(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !193 {
entry:
  %err = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %err, align 8, !dbg !192
  %line = alloca i64, align 8, !dbg !192
  store i64 %1, ptr %line, align 8, !dbg !192
  %col = alloca i64, align 8, !dbg !192
  store i64 %2, ptr %col, align 8, !dbg !192
  %msg = alloca i64, align 8, !dbg !192
  store i64 %3, ptr %msg, align 8, !dbg !192
  %line1 = load i64, ptr %line, align 8, !dbg !194, !tbaa !8
  %err2 = load i64, ptr %err, align 8, !dbg !194, !tbaa !8
  %s.ptr = inttoptr i64 %err2 to ptr, !dbg !194
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !194
  store i64 %line1, ptr %field, align 8, !dbg !194
  %col3 = load i64, ptr %col, align 8, !dbg !195, !tbaa !8
  %err4 = load i64, ptr %err, align 8, !dbg !195, !tbaa !8
  %s.ptr5 = inttoptr i64 %err4 to ptr, !dbg !195
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !195
  store i64 %col3, ptr %field6, align 8, !dbg !195
  %msg7 = load i64, ptr %msg, align 8, !dbg !196, !tbaa !8
  %err8 = load i64, ptr %err, align 8, !dbg !196, !tbaa !8
  %s.ptr9 = inttoptr i64 %err8 to ptr, !dbg !196
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !196
  store i64 %msg7, ptr %field10, align 8, !dbg !196
  ret i64 0, !dbg !197
}

define internal i64 @parse_inline_table(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !198 {
entry:
  %doc = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %doc, align 8, !dbg !197
  %prefix = alloca i64, align 8, !dbg !197
  store i64 %1, ptr %prefix, align 8, !dbg !197
  %text = alloca i64, align 8, !dbg !197
  store i64 %2, ptr %text, align 8, !dbg !197
  %line = alloca i64, align 8, !dbg !197
  store i64 %3, ptr %line, align 8, !dbg !197
  %col = alloca i64, align 8, !dbg !197
  store i64 %4, ptr %col, align 8, !dbg !197
  %err = alloca i64, align 8, !dbg !197
  store i64 %5, ptr %err, align 8, !dbg !197
  %text1 = load i64, ptr %text, align 8, !dbg !209, !tbaa !8
  %call = call i64 @len(i64 %text1), !dbg !209
  %n = alloca i64, align 8, !dbg !209
  store i64 %call, ptr %n, align 8, !dbg !209
    #dbg_declare(ptr %n, !200, !DIExpression(), !210)
  %lt = icmp slt i64 %call, 2, !dbg !209
  %lt.i64 = zext i1 %lt to i64, !dbg !209
  %or.l = trunc i64 %lt.i64 to i1, !dbg !209
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !209

or.rhs:                                           ; preds = %entry
  %text2 = load i64, ptr %text, align 8, !dbg !209, !tbaa !8
  %sub = sub i64 %call, 1, !dbg !209
  %chr = call i64 @byte_at(i64 %text2, i64 %sub), !dbg !209
  %ne = icmp ne i64 %chr, 125, !dbg !209
  %ne.i64 = zext i1 %ne to i64, !dbg !209
  br label %or.merge, !dbg !209

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !209
  %cond = trunc i64 %or to i1, !dbg !209
  br i1 %cond, label %then, label %else, !dbg !209

then:                                             ; preds = %or.merge
  %err3 = load i64, ptr %err, align 8, !dbg !211, !tbaa !8
  %line4 = load i64, ptr %line, align 8, !dbg !211, !tbaa !8
  %col5 = load i64, ptr %col, align 8, !dbg !211, !tbaa !8
  %call6 = call i64 @set_err(i64 %err3, i64 %line4, i64 %col5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !211
  ret i64 %call6, !dbg !211

else:                                             ; preds = %or.merge
  br label %merge, !dbg !211

merge:                                            ; preds = %else
  %in_basic = alloca i64, align 8, !dbg !212
  store i64 0, ptr %in_basic, align 8, !dbg !212, !tbaa !8
    #dbg_declare(ptr %in_basic, !201, !DIExpression(), !213)
  %in_literal = alloca i64, align 8, !dbg !214
  store i64 0, ptr %in_literal, align 8, !dbg !214, !tbaa !8
    #dbg_declare(ptr %in_literal, !202, !DIExpression(), !215)
  %escape = alloca i64, align 8, !dbg !216
  store i64 0, ptr %escape, align 8, !dbg !216, !tbaa !8
    #dbg_declare(ptr %escape, !203, !DIExpression(), !217)
  %array_depth = alloca i64, align 8, !dbg !218
  store i64 0, ptr %array_depth, align 8, !dbg !218, !tbaa !8
    #dbg_declare(ptr %array_depth, !204, !DIExpression(), !219)
  %entry_start = alloca i64, align 8, !dbg !220
  store i64 1, ptr %entry_start, align 8, !dbg !220, !tbaa !8
    #dbg_declare(ptr %entry_start, !205, !DIExpression(), !221)
  %i = alloca i64, align 8, !dbg !222
  store i64 1, ptr %i, align 8, !dbg !222, !tbaa !8
    #dbg_declare(ptr %i, !206, !DIExpression(), !223)
  br label %while.cond, !dbg !224

while.cond:                                       ; preds = %merge19, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !224, !tbaa !8
  %sub8 = sub i64 %call, 1, !dbg !224
  %lt9 = icmp slt i64 %i7, %sub8, !dbg !224
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !224
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !224
  br i1 %cond11, label %while.body, label %while.end, !dbg !224

while.body:                                       ; preds = %while.cond
  %text12 = load i64, ptr %text, align 8, !dbg !225, !tbaa !8
  %i13 = load i64, ptr %i, align 8, !dbg !225, !tbaa !8
  %chr14 = call i64 @byte_at(i64 %text12, i64 %i13), !dbg !225
  %ch = alloca i64, align 8, !dbg !225
  store i64 %chr14, ptr %ch, align 8, !dbg !225
    #dbg_declare(ptr %ch, !207, !DIExpression(), !226)
  %in_basic15 = load i64, ptr %in_basic, align 8, !dbg !225, !tbaa !8
  %cond16 = trunc i64 %in_basic15 to i1, !dbg !225
  br i1 %cond16, label %then17, label %else18, !dbg !225

while.end:                                        ; preds = %while.cond
  %in_basic132 = load i64, ptr %in_basic, align 8, !dbg !227, !tbaa !8
  %cond133 = trunc i64 %in_basic132 to i1, !dbg !227
  br i1 %cond133, label %then134, label %else135, !dbg !227

then17:                                           ; preds = %while.body
  %escape20 = load i64, ptr %escape, align 8, !dbg !225, !tbaa !8
  %cond21 = trunc i64 %escape20 to i1, !dbg !225
  br i1 %cond21, label %then22, label %else23, !dbg !225

else18:                                           ; preds = %while.body
  %in_literal37 = load i64, ptr %in_literal, align 8, !dbg !228, !tbaa !8
  %cond38 = trunc i64 %in_literal37 to i1, !dbg !228
  br i1 %cond38, label %then39, label %else40, !dbg !228

merge19:                                          ; preds = %merge41, %merge24
  %ifval129 = phi i64 [ %ifval36, %merge24 ], [ %ifval128, %merge41 ], !dbg !229
  %i130 = load i64, ptr %i, align 8, !dbg !227, !tbaa !8
  %add131 = add i64 %i130, 1, !dbg !227
  store i64 %add131, ptr %i, align 8, !dbg !227, !tbaa !8
  br label %while.cond, !dbg !227

then22:                                           ; preds = %then17
  store i64 0, ptr %escape, align 8, !dbg !230, !tbaa !8
  br label %merge24, !dbg !230

else23:                                           ; preds = %then17
  %eq = icmp eq i64 %chr14, 92, !dbg !230
  %eq.i64 = zext i1 %eq to i64, !dbg !230
  %cond25 = trunc i64 %eq.i64 to i1, !dbg !230
  br i1 %cond25, label %then26, label %else27, !dbg !230

merge24:                                          ; preds = %merge28, %then22
  %ifval36 = phi i64 [ 0, %then22 ], [ %ifval35, %merge28 ], !dbg !228
  br label %merge19, !dbg !228

then26:                                           ; preds = %else23
  store i64 1, ptr %escape, align 8, !dbg !231, !tbaa !8
  br label %merge28, !dbg !231

else27:                                           ; preds = %else23
  %eq29 = icmp eq i64 %chr14, 34, !dbg !231
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !231
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !231
  br i1 %cond31, label %then32, label %else33, !dbg !231

merge28:                                          ; preds = %merge34, %then26
  %ifval35 = phi i64 [ 1, %then26 ], [ %ifval, %merge34 ], !dbg !228
  br label %merge24, !dbg !228

then32:                                           ; preds = %else27
  store i64 0, ptr %in_basic, align 8, !dbg !228, !tbaa !8
  br label %merge34, !dbg !228

else33:                                           ; preds = %else27
  br label %merge34, !dbg !228

merge34:                                          ; preds = %else33, %then32
  %ifval = phi i64 [ 0, %then32 ], [ 0, %else33 ], !dbg !228
  br label %merge28, !dbg !228

then39:                                           ; preds = %else18
  %eq42 = icmp eq i64 %chr14, 39, !dbg !228
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !228
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !228
  br i1 %cond44, label %then45, label %else46, !dbg !228

else40:                                           ; preds = %else18
  %eq49 = icmp eq i64 %chr14, 34, !dbg !232
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !232
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !232
  br i1 %cond51, label %then52, label %else53, !dbg !232

merge41:                                          ; preds = %merge54, %merge47
  %ifval128 = phi i64 [ %ifval48, %merge47 ], [ %ifval127, %merge54 ], !dbg !229
  br label %merge19, !dbg !229

then45:                                           ; preds = %then39
  store i64 0, ptr %in_literal, align 8, !dbg !232, !tbaa !8
  br label %merge47, !dbg !232

else46:                                           ; preds = %then39
  br label %merge47, !dbg !232

merge47:                                          ; preds = %else46, %then45
  %ifval48 = phi i64 [ 0, %then45 ], [ 0, %else46 ], !dbg !232
  br label %merge41, !dbg !232

then52:                                           ; preds = %else40
  store i64 1, ptr %in_basic, align 8, !dbg !233, !tbaa !8
  br label %merge54, !dbg !233

else53:                                           ; preds = %else40
  %eq55 = icmp eq i64 %chr14, 39, !dbg !233
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !233
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !233
  br i1 %cond57, label %then58, label %else59, !dbg !233

merge54:                                          ; preds = %merge60, %then52
  %ifval127 = phi i64 [ 1, %then52 ], [ %ifval126, %merge60 ], !dbg !229
  br label %merge41, !dbg !229

then58:                                           ; preds = %else53
  store i64 1, ptr %in_literal, align 8, !dbg !234, !tbaa !8
  br label %merge60, !dbg !234

else59:                                           ; preds = %else53
  %eq61 = icmp eq i64 %chr14, 91, !dbg !234
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !234
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !234
  br i1 %cond63, label %then64, label %else65, !dbg !234

merge60:                                          ; preds = %merge66, %then58
  %ifval126 = phi i64 [ 1, %then58 ], [ %ifval125, %merge66 ], !dbg !229
  br label %merge54, !dbg !229

then64:                                           ; preds = %else59
  %array_depth67 = load i64, ptr %array_depth, align 8, !dbg !235, !tbaa !8
  %add = add i64 %array_depth67, 1, !dbg !235
  store i64 %add, ptr %array_depth, align 8, !dbg !235, !tbaa !8
  br label %merge66, !dbg !235

else65:                                           ; preds = %else59
  %eq68 = icmp eq i64 %chr14, 93, !dbg !235
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !235
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !235
  br i1 %cond70, label %then71, label %else72, !dbg !235

merge66:                                          ; preds = %merge73, %then64
  %ifval125 = phi i64 [ %add, %then64 ], [ %ifval124, %merge73 ], !dbg !229
  br label %merge60, !dbg !229

then71:                                           ; preds = %else65
  %array_depth74 = load i64, ptr %array_depth, align 8, !dbg !235, !tbaa !8
  %gt = icmp sgt i64 %array_depth74, 0, !dbg !235
  %gt.i64 = zext i1 %gt to i64, !dbg !235
  %cond75 = trunc i64 %gt.i64 to i1, !dbg !235
  br i1 %cond75, label %then76, label %else77, !dbg !235

else72:                                           ; preds = %else65
  %eq82 = icmp eq i64 %chr14, 123, !dbg !236
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !236
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !236
  br i1 %cond84, label %then85, label %else86, !dbg !236

merge73:                                          ; preds = %merge87, %merge78
  %ifval124 = phi i64 [ %ifval81, %merge78 ], [ %ifval123, %merge87 ], !dbg !229
  br label %merge66, !dbg !229

then76:                                           ; preds = %then71
  %array_depth79 = load i64, ptr %array_depth, align 8, !dbg !236, !tbaa !8
  %sub80 = sub i64 %array_depth79, 1, !dbg !236
  store i64 %sub80, ptr %array_depth, align 8, !dbg !236, !tbaa !8
  br label %merge78, !dbg !236

else77:                                           ; preds = %then71
  br label %merge78, !dbg !236

merge78:                                          ; preds = %else77, %then76
  %ifval81 = phi i64 [ %sub80, %then76 ], [ 0, %else77 ], !dbg !236
  br label %merge73, !dbg !236

then85:                                           ; preds = %else72
  %err88 = load i64, ptr %err, align 8, !dbg !237, !tbaa !8
  %line89 = load i64, ptr %line, align 8, !dbg !237, !tbaa !8
  %col90 = load i64, ptr %col, align 8, !dbg !237, !tbaa !8
  %i91 = load i64, ptr %i, align 8, !dbg !237, !tbaa !8
  %add92 = add i64 %col90, %i91, !dbg !237
  %call93 = call i64 @set_err(i64 %err88, i64 %line89, i64 %add92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !237
  ret i64 %call93, !dbg !237

else86:                                           ; preds = %else72
  %eq94 = icmp eq i64 %chr14, 44, !dbg !237
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !237
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !237
  br i1 %cond96, label %then97, label %else98, !dbg !237

merge87:                                          ; preds = %merge99
  br label %merge73, !dbg !229

then97:                                           ; preds = %else86
  %array_depth100 = load i64, ptr %array_depth, align 8, !dbg !237, !tbaa !8
  %eq101 = icmp eq i64 %array_depth100, 0, !dbg !237
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !237
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !237
  br i1 %cond103, label %then104, label %else105, !dbg !237

else98:                                           ; preds = %else86
  br label %merge99, !dbg !229

merge99:                                          ; preds = %else98, %merge106
  %ifval123 = phi i64 [ %ifval122, %merge106 ], [ 0, %else98 ], !dbg !229
  br label %merge87, !dbg !229

then104:                                          ; preds = %then97
  %doc107 = load i64, ptr %doc, align 8, !dbg !237, !tbaa !8
  %prefix108 = load i64, ptr %prefix, align 8, !dbg !237, !tbaa !8
  %text109 = load i64, ptr %text, align 8, !dbg !237, !tbaa !8
  %entry_start110 = load i64, ptr %entry_start, align 8, !dbg !237, !tbaa !8
  %i111 = load i64, ptr %i, align 8, !dbg !237, !tbaa !8
  %line112 = load i64, ptr %line, align 8, !dbg !237, !tbaa !8
  %col113 = load i64, ptr %col, align 8, !dbg !237, !tbaa !8
  %err114 = load i64, ptr %err, align 8, !dbg !237, !tbaa !8
  %call115 = call i64 @inline_entry(i64 %doc107, i64 %prefix108, i64 %text109, i64 %entry_start110, i64 %i111, i64 %line112, i64 %col113, i64 %err114), !dbg !237
  %not.cmp = icmp eq i64 %call115, 0, !dbg !237
  %not = zext i1 %not.cmp to i64, !dbg !237
  %cond116 = trunc i64 %not to i1, !dbg !237
  br i1 %cond116, label %then117, label %else118, !dbg !237

else105:                                          ; preds = %then97
  br label %merge106, !dbg !229

merge106:                                         ; preds = %else105, %merge119
  %ifval122 = phi i64 [ %add121, %merge119 ], [ 0, %else105 ], !dbg !229
  br label %merge99, !dbg !229

then117:                                          ; preds = %then104
  ret i64 0, !dbg !238

else118:                                          ; preds = %then104
  br label %merge119, !dbg !238

merge119:                                         ; preds = %else118
  %i120 = load i64, ptr %i, align 8, !dbg !229, !tbaa !8
  %add121 = add i64 %i120, 1, !dbg !229
  store i64 %add121, ptr %entry_start, align 8, !dbg !229, !tbaa !8
  br label %merge106, !dbg !229

then134:                                          ; preds = %while.end
  %err137 = load i64, ptr %err, align 8, !dbg !239, !tbaa !8
  %line138 = load i64, ptr %line, align 8, !dbg !239, !tbaa !8
  %col139 = load i64, ptr %col, align 8, !dbg !239, !tbaa !8
  %call140 = call i64 @set_err(i64 %err137, i64 %line138, i64 %col139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !239
  ret i64 %call140, !dbg !239

else135:                                          ; preds = %while.end
  br label %merge136, !dbg !239

merge136:                                         ; preds = %else135
  %in_literal141 = load i64, ptr %in_literal, align 8, !dbg !239, !tbaa !8
  %cond142 = trunc i64 %in_literal141 to i1, !dbg !239
  br i1 %cond142, label %then143, label %else144, !dbg !239

then143:                                          ; preds = %merge136
  %err146 = load i64, ptr %err, align 8, !dbg !240, !tbaa !8
  %line147 = load i64, ptr %line, align 8, !dbg !240, !tbaa !8
  %col148 = load i64, ptr %col, align 8, !dbg !240, !tbaa !8
  %call149 = call i64 @set_err(i64 %err146, i64 %line147, i64 %col148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !240
  ret i64 %call149, !dbg !240

else144:                                          ; preds = %merge136
  br label %merge145, !dbg !240

merge145:                                         ; preds = %else144
  %array_depth150 = load i64, ptr %array_depth, align 8, !dbg !240, !tbaa !8
  %ne151 = icmp ne i64 %array_depth150, 0, !dbg !240
  %ne.i64152 = zext i1 %ne151 to i64, !dbg !240
  %cond153 = trunc i64 %ne.i64152 to i1, !dbg !240
  br i1 %cond153, label %then154, label %else155, !dbg !240

then154:                                          ; preds = %merge145
  %err157 = load i64, ptr %err, align 8, !dbg !241, !tbaa !8
  %line158 = load i64, ptr %line, align 8, !dbg !241, !tbaa !8
  %col159 = load i64, ptr %col, align 8, !dbg !241, !tbaa !8
  %call160 = call i64 @set_err(i64 %err157, i64 %line158, i64 %col159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !241
  ret i64 %call160, !dbg !241

else155:                                          ; preds = %merge145
  br label %merge156, !dbg !241

merge156:                                         ; preds = %else155
  %text161 = load i64, ptr %text, align 8, !dbg !242, !tbaa !8
  %entry_start162 = load i64, ptr %entry_start, align 8, !dbg !242, !tbaa !8
  %sub163 = sub i64 %call, 1, !dbg !242
  %call164 = call i64 @slice(i64 %text161, i64 %entry_start162, i64 %sub163), !dbg !242
  %call165 = call i64 @toml_lex_trim(i64 %call164), !dbg !242
  %last = alloca i64, align 8, !dbg !242
  store i64 %call165, ptr %last, align 8, !dbg !242
    #dbg_declare(ptr %last, !208, !DIExpression(), !243)
  %streq = call i64 @str_eq(i64 %call165, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !242
  %cond166 = trunc i64 %streq to i1, !dbg !242
  br i1 %cond166, label %then167, label %else168, !dbg !242

then167:                                          ; preds = %merge156
  ret i64 1, !dbg !244

else168:                                          ; preds = %merge156
  br label %merge169, !dbg !244

merge169:                                         ; preds = %else168
  %doc170 = load i64, ptr %doc, align 8, !dbg !245, !tbaa !8
  %prefix171 = load i64, ptr %prefix, align 8, !dbg !245, !tbaa !8
  %text172 = load i64, ptr %text, align 8, !dbg !245, !tbaa !8
  %entry_start173 = load i64, ptr %entry_start, align 8, !dbg !245, !tbaa !8
  %sub174 = sub i64 %call, 1, !dbg !245
  %line175 = load i64, ptr %line, align 8, !dbg !245, !tbaa !8
  %col176 = load i64, ptr %col, align 8, !dbg !245, !tbaa !8
  %err177 = load i64, ptr %err, align 8, !dbg !245, !tbaa !8
  %call178 = call i64 @inline_entry(i64 %doc170, i64 %prefix171, i64 %text172, i64 %entry_start173, i64 %sub174, i64 %line175, i64 %col176, i64 %err177), !dbg !245
  ret i64 %call178, !dbg !245
}

define internal i64 @inline_entry(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7) !dbg !246 {
entry:
  %doc = alloca i64, align 8, !dbg !245
  store i64 %0, ptr %doc, align 8, !dbg !245
  %prefix = alloca i64, align 8, !dbg !245
  store i64 %1, ptr %prefix, align 8, !dbg !245
  %text = alloca i64, align 8, !dbg !245
  store i64 %2, ptr %text, align 8, !dbg !245
  %entry_start = alloca i64, align 8, !dbg !245
  store i64 %3, ptr %entry_start, align 8, !dbg !245
  %entry_end = alloca i64, align 8, !dbg !245
  store i64 %4, ptr %entry_end, align 8, !dbg !245
  %line = alloca i64, align 8, !dbg !245
  store i64 %5, ptr %line, align 8, !dbg !245
  %col = alloca i64, align 8, !dbg !245
  store i64 %6, ptr %col, align 8, !dbg !245
  %err = alloca i64, align 8, !dbg !245
  store i64 %7, ptr %err, align 8, !dbg !245
  %text1 = load i64, ptr %text, align 8, !dbg !256, !tbaa !8
  %entry_start2 = load i64, ptr %entry_start, align 8, !dbg !256, !tbaa !8
  %entry_end3 = load i64, ptr %entry_end, align 8, !dbg !256, !tbaa !8
  %call = call i64 @slice(i64 %text1, i64 %entry_start2, i64 %entry_end3), !dbg !256
  %call4 = call i64 @toml_lex_trim(i64 %call), !dbg !256
  %entry5 = alloca i64, align 8, !dbg !256
  store i64 %call4, ptr %entry5, align 8, !dbg !256
    #dbg_declare(ptr %entry5, !248, !DIExpression(), !257)
  %streq = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !256
  %cond = trunc i64 %streq to i1, !dbg !256
  br i1 %cond, label %then, label %else, !dbg !256

then:                                             ; preds = %entry
  %err6 = load i64, ptr %err, align 8, !dbg !258, !tbaa !8
  %line7 = load i64, ptr %line, align 8, !dbg !258, !tbaa !8
  %col8 = load i64, ptr %col, align 8, !dbg !258, !tbaa !8
  %entry_start9 = load i64, ptr %entry_start, align 8, !dbg !258, !tbaa !8
  %add = add i64 %col8, %entry_start9, !dbg !258
  %call10 = call i64 @set_err(i64 %err6, i64 %line7, i64 %add, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !258
  ret i64 %call10, !dbg !258

else:                                             ; preds = %entry
  br label %merge, !dbg !258

merge:                                            ; preds = %else
  %call11 = call i64 @toml_lex_find_equals(i64 %call4), !dbg !259
  %eq_pos = alloca i64, align 8, !dbg !259
  store i64 %call11, ptr %eq_pos, align 8, !dbg !259
    #dbg_declare(ptr %eq_pos, !249, !DIExpression(), !260)
  %lt = icmp slt i64 %call11, 0, !dbg !259
  %lt.i64 = zext i1 %lt to i64, !dbg !259
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !259
  br i1 %cond12, label %then13, label %else14, !dbg !259

then13:                                           ; preds = %merge
  %err16 = load i64, ptr %err, align 8, !dbg !261, !tbaa !8
  %line17 = load i64, ptr %line, align 8, !dbg !261, !tbaa !8
  %col18 = load i64, ptr %col, align 8, !dbg !261, !tbaa !8
  %entry_start19 = load i64, ptr %entry_start, align 8, !dbg !261, !tbaa !8
  %add20 = add i64 %col18, %entry_start19, !dbg !261
  %call21 = call i64 @set_err(i64 %err16, i64 %line17, i64 %add20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !261
  ret i64 %call21, !dbg !261

else14:                                           ; preds = %merge
  br label %merge15, !dbg !261

merge15:                                          ; preds = %else14
  %call22 = call i64 @slice(i64 %call4, i64 0, i64 %call11), !dbg !262
  %call23 = call i64 @toml_lex_trim(i64 %call22), !dbg !262
  %key_text = alloca i64, align 8, !dbg !262
  store i64 %call23, ptr %key_text, align 8, !dbg !262
    #dbg_declare(ptr %key_text, !250, !DIExpression(), !263)
  %add24 = add i64 %call11, 1, !dbg !264
  %call25 = call i64 @len(i64 %call4), !dbg !264
  %call26 = call i64 @slice(i64 %call4, i64 %add24, i64 %call25), !dbg !264
  %call27 = call i64 @toml_lex_trim(i64 %call26), !dbg !264
  %value_text = alloca i64, align 8, !dbg !264
  store i64 %call27, ptr %value_text, align 8, !dbg !264
    #dbg_declare(ptr %value_text, !251, !DIExpression(), !265)
  %streq28 = call i64 @str_eq(i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !264
  %cond29 = trunc i64 %streq28 to i1, !dbg !264
  br i1 %cond29, label %then30, label %else31, !dbg !264

then30:                                           ; preds = %merge15
  %err33 = load i64, ptr %err, align 8, !dbg !266, !tbaa !8
  %line34 = load i64, ptr %line, align 8, !dbg !266, !tbaa !8
  %col35 = load i64, ptr %col, align 8, !dbg !266, !tbaa !8
  %entry_start36 = load i64, ptr %entry_start, align 8, !dbg !266, !tbaa !8
  %add37 = add i64 %col35, %entry_start36, !dbg !266
  %add38 = add i64 %add37, %call11, !dbg !266
  %add39 = add i64 %add38, 1, !dbg !266
  %call40 = call i64 @set_err(i64 %err33, i64 %line34, i64 %add39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !266
  ret i64 %call40, !dbg !266

else31:                                           ; preds = %merge15
  br label %merge32, !dbg !266

merge32:                                          ; preds = %else31
  %chr = call i64 @byte_at(i64 %call27, i64 0), !dbg !266
  %eq = icmp eq i64 %chr, 123, !dbg !266
  %eq.i64 = zext i1 %eq to i64, !dbg !266
  %cond41 = trunc i64 %eq.i64 to i1, !dbg !266
  br i1 %cond41, label %then42, label %else43, !dbg !266

then42:                                           ; preds = %merge32
  %err45 = load i64, ptr %err, align 8, !dbg !267, !tbaa !8
  %line46 = load i64, ptr %line, align 8, !dbg !267, !tbaa !8
  %col47 = load i64, ptr %col, align 8, !dbg !267, !tbaa !8
  %entry_start48 = load i64, ptr %entry_start, align 8, !dbg !267, !tbaa !8
  %add49 = add i64 %col47, %entry_start48, !dbg !267
  %add50 = add i64 %add49, %call11, !dbg !267
  %add51 = add i64 %add50, 1, !dbg !267
  %call52 = call i64 @set_err(i64 %err45, i64 %line46, i64 %add51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !267
  ret i64 %call52, !dbg !267

else43:                                           ; preds = %merge32
  br label %merge44, !dbg !267

merge44:                                          ; preds = %else43
  %line53 = load i64, ptr %line, align 8, !dbg !268, !tbaa !8
  %col54 = load i64, ptr %col, align 8, !dbg !268, !tbaa !8
  %entry_start55 = load i64, ptr %entry_start, align 8, !dbg !268, !tbaa !8
  %add56 = add i64 %col54, %entry_start55, !dbg !268
  %call57 = call i64 @toml_lex_parse_key_path(i64 %call23, i64 %line53, i64 %add56), !dbg !268
  %kp = alloca i64, align 8, !dbg !268
  store i64 %call57, ptr %kp, align 8, !dbg !268
    #dbg_declare(ptr %kp, !252, !DIExpression(), !269)
  %call58 = call i64 @TomlPartsParse.__field_get_ok(i64 %call57), !dbg !268
  %not.cmp = icmp eq i64 %call58, 0, !dbg !268
  %not = zext i1 %not.cmp to i64, !dbg !268
  %cond59 = trunc i64 %not to i1, !dbg !268
  br i1 %cond59, label %then60, label %else61, !dbg !268

then60:                                           ; preds = %merge44
  %err63 = load i64, ptr %err, align 8, !dbg !270, !tbaa !8
  %call64 = call i64 @TomlPartsParse.__field_get_err_line(i64 %call57), !dbg !270
  %call65 = call i64 @TomlPartsParse.__field_get_err_col(i64 %call57), !dbg !270
  %call66 = call i64 @TomlPartsParse.__field_get_err_msg(i64 %call57), !dbg !270
  %call67 = call i64 @set_err(i64 %err63, i64 %call64, i64 %call65, i64 %call66), !dbg !270
  ret i64 %call67, !dbg !270

else61:                                           ; preds = %merge44
  br label %merge62, !dbg !270

merge62:                                          ; preds = %else61
  %call68 = call i64 @TomlPartsParse.__field_get_parts(i64 %call57), !dbg !271
  %kp_parts = alloca i64, align 8, !dbg !271
  store i64 %call68, ptr %kp_parts, align 8, !dbg !271
    #dbg_declare(ptr %kp_parts, !253, !DIExpression(), !272)
  %prefix69 = load i64, ptr %prefix, align 8, !dbg !273, !tbaa !8
  %call70 = call i64 @scat(i64 %prefix69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !273
  %call71 = call i64 @toml_lex_join_parts(i64 %call68), !dbg !273
  %call72 = call i64 @scat(i64 %call70, i64 %call71), !dbg !273
  %full_key = alloca i64, align 8, !dbg !273
  store i64 %call72, ptr %full_key, align 8, !dbg !273
    #dbg_declare(ptr %full_key, !254, !DIExpression(), !274)
  %line73 = load i64, ptr %line, align 8, !dbg !275, !tbaa !8
  %col74 = load i64, ptr %col, align 8, !dbg !275, !tbaa !8
  %entry_start75 = load i64, ptr %entry_start, align 8, !dbg !275, !tbaa !8
  %add76 = add i64 %col74, %entry_start75, !dbg !275
  %add77 = add i64 %add76, %call11, !dbg !275
  %add78 = add i64 %add77, 1, !dbg !275
  %call79 = call i64 @parse_value(i64 %call27, i64 %line73, i64 %add78), !dbg !275
  %vp = alloca i64, align 8, !dbg !275
  store i64 %call79, ptr %vp, align 8, !dbg !275
    #dbg_declare(ptr %vp, !255, !DIExpression(), !276)
  %s.ptr = inttoptr i64 %call79 to ptr, !dbg !275
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !275
  %ok = load i64, ptr %field, align 8, !dbg !275
  %not.cmp80 = icmp eq i64 %ok, 0, !dbg !275
  %not81 = zext i1 %not.cmp80 to i64, !dbg !275
  %cond82 = trunc i64 %not81 to i1, !dbg !275
  br i1 %cond82, label %then83, label %else84, !dbg !275

then83:                                           ; preds = %merge62
  %err86 = load i64, ptr %err, align 8, !dbg !277, !tbaa !8
  %s.ptr87 = inttoptr i64 %call79 to ptr, !dbg !277
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 2, !dbg !277
  %err_line = load i64, ptr %field88, align 8, !dbg !277
  %s.ptr89 = inttoptr i64 %call79 to ptr, !dbg !277
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 3, !dbg !277
  %err_col = load i64, ptr %field90, align 8, !dbg !277
  %s.ptr91 = inttoptr i64 %call79 to ptr, !dbg !277
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 4, !dbg !277
  %err_msg = load i64, ptr %field92, align 8, !dbg !277
  %call93 = call i64 @set_err(i64 %err86, i64 %err_line, i64 %err_col, i64 %err_msg), !dbg !277
  ret i64 %call93, !dbg !277

else84:                                           ; preds = %merge62
  br label %merge85, !dbg !277

merge85:                                          ; preds = %else84
  %doc94 = load i64, ptr %doc, align 8, !dbg !277, !tbaa !8
  %s.ptr95 = inttoptr i64 %call79 to ptr, !dbg !277
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 1, !dbg !277
  %value = load i64, ptr %field96, align 8, !dbg !277
  %call97 = call i64 @doc_add(i64 %doc94, i64 %call72, i64 %value), !dbg !277
  %not.cmp98 = icmp eq i64 %call97, 0, !dbg !277
  %not99 = zext i1 %not.cmp98 to i64, !dbg !277
  %cond100 = trunc i64 %not99 to i1, !dbg !277
  br i1 %cond100, label %then101, label %else102, !dbg !277

then101:                                          ; preds = %merge85
  %err104 = load i64, ptr %err, align 8, !dbg !278, !tbaa !8
  %line105 = load i64, ptr %line, align 8, !dbg !278, !tbaa !8
  %col106 = load i64, ptr %col, align 8, !dbg !278, !tbaa !8
  %entry_start107 = load i64, ptr %entry_start, align 8, !dbg !278, !tbaa !8
  %add108 = add i64 %col106, %entry_start107, !dbg !278
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %call72), !dbg !278
  %concat109 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !278
  %call110 = call i64 @set_err(i64 %err104, i64 %line105, i64 %add108, i64 %concat109), !dbg !278
  ret i64 %call110, !dbg !278

else102:                                          ; preds = %merge85
  br label %merge103, !dbg !278

merge103:                                         ; preds = %else102
  ret i64 1, !dbg !279
}

declare i64 @TomlPartsParse.__field_get_ok(i64)

declare i64 @TomlPartsParse.__field_get_err_line(i64)

declare i64 @TomlPartsParse.__field_get_err_col(i64)

declare i64 @TomlPartsParse.__field_get_err_msg(i64)

declare i64 @TomlPartsParse.__field_get_parts(i64)

define i64 @LineResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !279
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !279
  %ok = load i64, ptr %f.ptr, align 8, !dbg !279
  ret i64 %ok, !dbg !279
}

define i64 @LineResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !279
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !279
  store i64 %1, ptr %f.ptr, align 8, !dbg !279
  ret i64 0, !dbg !279
}

define i64 @LineResult.__field_get_section(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !279
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !279
  %section = load i64, ptr %f.ptr, align 8, !dbg !279
  ret i64 %section, !dbg !279
}

define i64 @LineResult.__field_set_section(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !279
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !279
  store i64 %1, ptr %f.ptr, align 8, !dbg !279
  ret i64 0, !dbg !279
}

define i64 @LineResult.__field_get_aot_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !279
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !279
  %aot_name = load i64, ptr %f.ptr, align 8, !dbg !279
  ret i64 %aot_name, !dbg !279
}

define i64 @LineResult.__field_set_aot_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !279
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !279
  store i64 %1, ptr %f.ptr, align 8, !dbg !279
  ret i64 0, !dbg !279
}

define internal i64 @line_ok(i64 %0, i64 %1) !dbg !280 {
entry:
  %section = alloca i64, align 8, !dbg !279
  store i64 %0, ptr %section, align 8, !dbg !279
  %aot_name = alloca i64, align 8, !dbg !279
  store i64 %1, ptr %aot_name, align 8, !dbg !279
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !281
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !281
  store i64 1, ptr %field, align 8, !dbg !281
  %section1 = load i64, ptr %section, align 8, !dbg !281, !tbaa !8
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !281
  store i64 %section1, ptr %field2, align 8, !dbg !281
  %aot_name3 = load i64, ptr %aot_name, align 8, !dbg !281, !tbaa !8
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !281
  store i64 %aot_name3, ptr %field4, align 8, !dbg !281
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !281
  ret i64 %struct.i64, !dbg !281
}

define internal i64 @line_err() !dbg !282 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !283
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !283
  store i64 0, ptr %field, align 8, !dbg !283
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !283
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !283
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !283
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !283
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !283
  ret i64 %struct.i64, !dbg !283
}

define internal i64 @doc_init(i64 %0) !dbg !284 {
entry:
  %doc = alloca i64, align 8, !dbg !283
  store i64 %0, ptr %doc, align 8, !dbg !283
  %call = call i64 @List.new(), !dbg !285
  %doc1 = load i64, ptr %doc, align 8, !dbg !285, !tbaa !8
  %s.ptr = inttoptr i64 %doc1 to ptr, !dbg !285
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !285
  store i64 %call, ptr %field, align 8, !dbg !285
  %call2 = call i64 @List.new(), !dbg !286
  %doc3 = load i64, ptr %doc, align 8, !dbg !286, !tbaa !8
  %s.ptr4 = inttoptr i64 %doc3 to ptr, !dbg !286
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !286
  store i64 %call2, ptr %field5, align 8, !dbg !286
  %call6 = call i64 @List.new(), !dbg !287
  %doc7 = load i64, ptr %doc, align 8, !dbg !287, !tbaa !8
  %s.ptr8 = inttoptr i64 %doc7 to ptr, !dbg !287
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !287
  store i64 %call6, ptr %field9, align 8, !dbg !287
  %call10 = call i64 @List.new(), !dbg !288
  %doc11 = load i64, ptr %doc, align 8, !dbg !288, !tbaa !8
  %s.ptr12 = inttoptr i64 %doc11 to ptr, !dbg !288
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !288
  store i64 %call10, ptr %field13, align 8, !dbg !288
  ret i64 %call10, !dbg !288
}

define internal i64 @aot_seen_count(i64 %0, i64 %1) !dbg !289 {
entry:
  %names = alloca i64, align 8, !dbg !288
  store i64 %0, ptr %names, align 8, !dbg !288
  %name = alloca i64, align 8, !dbg !288
  store i64 %1, ptr %name, align 8, !dbg !288
  %count = alloca i64, align 8, !dbg !294
  store i64 0, ptr %count, align 8, !dbg !294, !tbaa !8
    #dbg_declare(ptr %count, !291, !DIExpression(), !295)
  %i = alloca i64, align 8, !dbg !296
  store i64 0, ptr %i, align 8, !dbg !296, !tbaa !8
    #dbg_declare(ptr %i, !292, !DIExpression(), !297)
  br label %while.cond, !dbg !298

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !298, !tbaa !8
  %names2 = load i64, ptr %names, align 8, !dbg !298, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %names2), !dbg !298
  %lt = icmp slt i64 %i1, %tlen, !dbg !298
  %lt.i64 = zext i1 %lt to i64, !dbg !298
  %cond = trunc i64 %lt.i64 to i1, !dbg !298
  br i1 %cond, label %while.body, label %while.end, !dbg !298

while.body:                                       ; preds = %while.cond
  %names3 = load i64, ptr %names, align 8, !dbg !299, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !299, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %names3, i64 %i4), !dbg !299
  %existing = alloca i64, align 8, !dbg !299
  store i64 %tget, ptr %existing, align 8, !dbg !299
    #dbg_declare(ptr %existing, !293, !DIExpression(), !300)
  %name5 = load i64, ptr %name, align 8, !dbg !299, !tbaa !8
  %streq = call i64 @str_eq(i64 %tget, i64 %name5), !dbg !299
  %cond6 = trunc i64 %streq to i1, !dbg !299
  br i1 %cond6, label %then, label %else, !dbg !299

while.end:                                        ; preds = %while.cond
  %count10 = load i64, ptr %count, align 8, !dbg !301, !tbaa !8
  ret i64 %count10, !dbg !301

then:                                             ; preds = %while.body
  %count7 = load i64, ptr %count, align 8, !dbg !302, !tbaa !8
  %add = add i64 %count7, 1, !dbg !302
  store i64 %add, ptr %count, align 8, !dbg !302, !tbaa !8
  br label %merge, !dbg !302

else:                                             ; preds = %while.body
  br label %merge, !dbg !302

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !302
  %i8 = load i64, ptr %i, align 8, !dbg !303, !tbaa !8
  %add9 = add i64 %i8, 1, !dbg !303
  store i64 %add9, ptr %i, align 8, !dbg !303, !tbaa !8
  br label %while.cond, !dbg !303
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @aot_next_index(i64 %0, i64 %1) !dbg !304 {
entry:
  %doc = alloca i64, align 8, !dbg !301
  store i64 %0, ptr %doc, align 8, !dbg !301
  %name = alloca i64, align 8, !dbg !301
  store i64 %1, ptr %name, align 8, !dbg !301
  %doc1 = load i64, ptr %doc, align 8, !dbg !307, !tbaa !8
  %s.ptr = inttoptr i64 %doc1 to ptr, !dbg !307
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !307
  %aot_names = load i64, ptr %field, align 8, !dbg !307
  %name2 = load i64, ptr %name, align 8, !dbg !307, !tbaa !8
  %call = call i64 @aot_seen_count(i64 %aot_names, i64 %name2), !dbg !307
  %next = alloca i64, align 8, !dbg !307
  store i64 %call, ptr %next, align 8, !dbg !307
    #dbg_declare(ptr %next, !306, !DIExpression(), !308)
  %doc3 = load i64, ptr %doc, align 8, !dbg !307, !tbaa !8
  %s.ptr4 = inttoptr i64 %doc3 to ptr, !dbg !307
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !307
  %aot_names6 = load i64, ptr %field5, align 8, !dbg !307
  %name7 = load i64, ptr %name, align 8, !dbg !307, !tbaa !8
  %call8 = call i64 @List.push(i64 %aot_names6, i64 %name7), !dbg !307
  %doc9 = load i64, ptr %doc, align 8, !dbg !307, !tbaa !8
  %s.ptr10 = inttoptr i64 %doc9 to ptr, !dbg !307
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !307
  %aot_counts = load i64, ptr %field11, align 8, !dbg !307
  %add = add i64 %call, 1, !dbg !307
  %call12 = call i64 @List.push(i64 %aot_counts, i64 %add), !dbg !307
  ret i64 %call, !dbg !309
}

define internal i64 @starts_with_prefix(i64 %0, i64 %1) !dbg !310 {
entry:
  %text = alloca i64, align 8, !dbg !309
  store i64 %0, ptr %text, align 8, !dbg !309
  %prefix = alloca i64, align 8, !dbg !309
  store i64 %1, ptr %prefix, align 8, !dbg !309
  %text1 = load i64, ptr %text, align 8, !dbg !309, !tbaa !8
  %call = call i64 @len(i64 %text1), !dbg !309
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !309, !tbaa !8
  %call3 = call i64 @len(i64 %prefix2), !dbg !309
  %lt = icmp slt i64 %call, %call3, !dbg !309
  %lt.i64 = zext i1 %lt to i64, !dbg !309
  %cond = trunc i64 %lt.i64 to i1, !dbg !309
  br i1 %cond, label %then, label %else, !dbg !309

then:                                             ; preds = %entry
  ret i64 0, !dbg !313

else:                                             ; preds = %entry
  br label %merge, !dbg !313

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !314
  store i64 0, ptr %i, align 8, !dbg !314, !tbaa !8
    #dbg_declare(ptr %i, !312, !DIExpression(), !315)
  br label %while.cond, !dbg !316

while.cond:                                       ; preds = %merge18, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !316, !tbaa !8
  %prefix5 = load i64, ptr %prefix, align 8, !dbg !316, !tbaa !8
  %call6 = call i64 @len(i64 %prefix5), !dbg !316
  %lt7 = icmp slt i64 %i4, %call6, !dbg !316
  %lt.i648 = zext i1 %lt7 to i64, !dbg !316
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !316
  br i1 %cond9, label %while.body, label %while.end, !dbg !316

while.body:                                       ; preds = %while.cond
  %text10 = load i64, ptr %text, align 8, !dbg !316, !tbaa !8
  %i11 = load i64, ptr %i, align 8, !dbg !316, !tbaa !8
  %chr = call i64 @byte_at(i64 %text10, i64 %i11), !dbg !316
  %prefix12 = load i64, ptr %prefix, align 8, !dbg !316, !tbaa !8
  %i13 = load i64, ptr %i, align 8, !dbg !316, !tbaa !8
  %chr14 = call i64 @byte_at(i64 %prefix12, i64 %i13), !dbg !316
  %ne = icmp ne i64 %chr, %chr14, !dbg !316
  %ne.i64 = zext i1 %ne to i64, !dbg !316
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !316
  br i1 %cond15, label %then16, label %else17, !dbg !316

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !317

then16:                                           ; preds = %while.body
  ret i64 0, !dbg !318

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !318

merge18:                                          ; preds = %else17
  %i19 = load i64, ptr %i, align 8, !dbg !319, !tbaa !8
  %add = add i64 %i19, 1, !dbg !319
  store i64 %add, ptr %i, align 8, !dbg !319, !tbaa !8
  br label %while.cond, !dbg !319
}

define internal i64 @is_aot_subsection(i64 %0, i64 %1) !dbg !320 {
entry:
  %section = alloca i64, align 8, !dbg !317
  store i64 %0, ptr %section, align 8, !dbg !317
  %aot_name = alloca i64, align 8, !dbg !317
  store i64 %1, ptr %aot_name, align 8, !dbg !317
  %aot_name1 = load i64, ptr %aot_name, align 8, !dbg !317, !tbaa !8
  %streq = call i64 @str_eq(i64 %aot_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !317
  %cond = trunc i64 %streq to i1, !dbg !317
  br i1 %cond, label %then, label %else, !dbg !317

then:                                             ; preds = %entry
  ret i64 0, !dbg !321

else:                                             ; preds = %entry
  br label %merge, !dbg !321

merge:                                            ; preds = %else
  %section2 = load i64, ptr %section, align 8, !dbg !321, !tbaa !8
  %aot_name3 = load i64, ptr %aot_name, align 8, !dbg !321, !tbaa !8
  %call = call i64 @starts_with_prefix(i64 %section2, i64 %aot_name3), !dbg !321
  %not.cmp = icmp eq i64 %call, 0, !dbg !321
  %not = zext i1 %not.cmp to i64, !dbg !321
  %cond4 = trunc i64 %not to i1, !dbg !321
  br i1 %cond4, label %then5, label %else6, !dbg !321

then5:                                            ; preds = %merge
  ret i64 0, !dbg !322

else6:                                            ; preds = %merge
  br label %merge7, !dbg !322

merge7:                                           ; preds = %else6
  %section8 = load i64, ptr %section, align 8, !dbg !322, !tbaa !8
  %call9 = call i64 @len(i64 %section8), !dbg !322
  %aot_name10 = load i64, ptr %aot_name, align 8, !dbg !322, !tbaa !8
  %call11 = call i64 @len(i64 %aot_name10), !dbg !322
  %le = icmp sle i64 %call9, %call11, !dbg !322
  %le.i64 = zext i1 %le to i64, !dbg !322
  %cond12 = trunc i64 %le.i64 to i1, !dbg !322
  br i1 %cond12, label %then13, label %else14, !dbg !322

then13:                                           ; preds = %merge7
  ret i64 0, !dbg !323

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !323

merge15:                                          ; preds = %else14
  %section16 = load i64, ptr %section, align 8, !dbg !324, !tbaa !8
  %aot_name17 = load i64, ptr %aot_name, align 8, !dbg !324, !tbaa !8
  %call18 = call i64 @len(i64 %aot_name17), !dbg !324
  %chr = call i64 @byte_at(i64 %section16, i64 %call18), !dbg !324
  %eq = icmp eq i64 %chr, 46, !dbg !324
  %eq.i64 = zext i1 %eq to i64, !dbg !324
  ret i64 %eq.i64, !dbg !324
}

define i64 @toml_parse_into(i64 %0, i64 %1, i64 %2) !dbg !325 {
entry:
  %source = alloca i64, align 8, !dbg !324
  store i64 %0, ptr %source, align 8, !dbg !324
  %doc = alloca i64, align 8, !dbg !324
  store i64 %1, ptr %doc, align 8, !dbg !324
  %err = alloca i64, align 8, !dbg !324
  store i64 %2, ptr %err, align 8, !dbg !324
  %doc1 = load i64, ptr %doc, align 8, !dbg !324, !tbaa !8
  %call = call i64 @doc_init(i64 %doc1), !dbg !324
  %current_section = alloca i64, align 8, !dbg !337
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %current_section, align 8, !dbg !337, !tbaa !8
    #dbg_declare(ptr %current_section, !327, !DIExpression(), !338)
  %current_aot_name = alloca i64, align 8, !dbg !339
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %current_aot_name, align 8, !dbg !339, !tbaa !8
    #dbg_declare(ptr %current_aot_name, !328, !DIExpression(), !340)
  %line_no = alloca i64, align 8, !dbg !341
  store i64 1, ptr %line_no, align 8, !dbg !341, !tbaa !8
    #dbg_declare(ptr %line_no, !329, !DIExpression(), !342)
  %line_start = alloca i64, align 8, !dbg !343
  store i64 0, ptr %line_start, align 8, !dbg !343, !tbaa !8
    #dbg_declare(ptr %line_start, !330, !DIExpression(), !344)
  %pos = alloca i64, align 8, !dbg !345
  store i64 0, ptr %pos, align 8, !dbg !345, !tbaa !8
    #dbg_declare(ptr %pos, !331, !DIExpression(), !346)
  %source2 = load i64, ptr %source, align 8, !dbg !347, !tbaa !8
  %call3 = call i64 @len(i64 %source2), !dbg !347
  %n = alloca i64, align 8, !dbg !347
  store i64 %call3, ptr %n, align 8, !dbg !347
    #dbg_declare(ptr %n, !332, !DIExpression(), !348)
  br label %while.cond, !dbg !349

while.cond:                                       ; preds = %merge20, %entry
  %pos4 = load i64, ptr %pos, align 8, !dbg !349, !tbaa !8
  %le = icmp sle i64 %pos4, %call3, !dbg !349
  %le.i64 = zext i1 %le to i64, !dbg !349
  %cond = trunc i64 %le.i64 to i1, !dbg !349
  br i1 %cond, label %while.body, label %while.end, !dbg !349

while.body:                                       ; preds = %while.cond
  %at_eol = alloca i64, align 8, !dbg !350
  store i64 0, ptr %at_eol, align 8, !dbg !350, !tbaa !8
    #dbg_declare(ptr %at_eol, !333, !DIExpression(), !351)
  %pos5 = load i64, ptr %pos, align 8, !dbg !350, !tbaa !8
  %eq = icmp eq i64 %pos5, %call3, !dbg !350
  %eq.i64 = zext i1 %eq to i64, !dbg !350
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !350
  br i1 %cond6, label %then, label %else, !dbg !350

while.end:                                        ; preds = %while.cond
  %err51 = load i64, ptr %err, align 8, !dbg !352, !tbaa !8
  %s.ptr52 = inttoptr i64 %err51 to ptr, !dbg !352
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !352
  store i64 0, ptr %field53, align 8, !dbg !352
  %err54 = load i64, ptr %err, align 8, !dbg !353, !tbaa !8
  %s.ptr55 = inttoptr i64 %err54 to ptr, !dbg !353
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 1, !dbg !353
  store i64 0, ptr %field56, align 8, !dbg !353
  %err57 = load i64, ptr %err, align 8, !dbg !354, !tbaa !8
  %s.ptr58 = inttoptr i64 %err57 to ptr, !dbg !354
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !354
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %field59, align 8, !dbg !354
  ret i64 1, !dbg !355

then:                                             ; preds = %while.body
  store i64 1, ptr %at_eol, align 8, !dbg !356, !tbaa !8
  br label %merge, !dbg !356

else:                                             ; preds = %while.body
  %source7 = load i64, ptr %source, align 8, !dbg !356, !tbaa !8
  %pos8 = load i64, ptr %pos, align 8, !dbg !356, !tbaa !8
  %chr = call i64 @byte_at(i64 %source7, i64 %pos8), !dbg !356
  %eq9 = icmp eq i64 %chr, 10, !dbg !356
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !356
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !356
  br i1 %cond11, label %then12, label %else13, !dbg !356

merge:                                            ; preds = %merge14, %then
  %ifval15 = phi i64 [ 1, %then ], [ %ifval, %merge14 ], !dbg !357
  %at_eol16 = load i64, ptr %at_eol, align 8, !dbg !357, !tbaa !8
  %cond17 = trunc i64 %at_eol16 to i1, !dbg !357
  br i1 %cond17, label %then18, label %else19, !dbg !357

then12:                                           ; preds = %else
  store i64 1, ptr %at_eol, align 8, !dbg !357, !tbaa !8
  br label %merge14, !dbg !357

else13:                                           ; preds = %else
  br label %merge14, !dbg !357

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ 1, %then12 ], [ 0, %else13 ], !dbg !357
  br label %merge, !dbg !357

then18:                                           ; preds = %merge
  %source21 = load i64, ptr %source, align 8, !dbg !358, !tbaa !8
  %line_start22 = load i64, ptr %line_start, align 8, !dbg !358, !tbaa !8
  %pos23 = load i64, ptr %pos, align 8, !dbg !358, !tbaa !8
  %call24 = call i64 @slice(i64 %source21, i64 %line_start22, i64 %pos23), !dbg !358
  %raw_line = alloca i64, align 8, !dbg !358
  store i64 %call24, ptr %raw_line, align 8, !dbg !358
    #dbg_declare(ptr %raw_line, !334, !DIExpression(), !359)
  %call25 = call i64 @toml_lex_strip_comment(i64 %call24), !dbg !360
  %stripped = alloca i64, align 8, !dbg !360
  store i64 %call25, ptr %stripped, align 8, !dbg !360
    #dbg_declare(ptr %stripped, !335, !DIExpression(), !361)
  %streq = call i64 @str_eq(i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !360
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !360
  %strne = zext i1 %strne.cmp to i64, !dbg !360
  %cond26 = trunc i64 %strne to i1, !dbg !360
  br i1 %cond26, label %then27, label %else28, !dbg !360

else19:                                           ; preds = %merge
  br label %merge20, !dbg !362

merge20:                                          ; preds = %else19, %merge29
  %ifval48 = phi i64 [ %add47, %merge29 ], [ 0, %else19 ], !dbg !362
  %pos49 = load i64, ptr %pos, align 8, !dbg !363, !tbaa !8
  %add50 = add i64 %pos49, 1, !dbg !363
  store i64 %add50, ptr %pos, align 8, !dbg !363, !tbaa !8
  br label %while.cond, !dbg !363

then27:                                           ; preds = %then18
  %doc30 = load i64, ptr %doc, align 8, !dbg !364, !tbaa !8
  %line_no31 = load i64, ptr %line_no, align 8, !dbg !364, !tbaa !8
  %current_section32 = load i64, ptr %current_section, align 8, !dbg !364, !tbaa !8
  %current_aot_name33 = load i64, ptr %current_aot_name, align 8, !dbg !364, !tbaa !8
  %err34 = load i64, ptr %err, align 8, !dbg !364, !tbaa !8
  %call35 = call i64 @parse_line(i64 %doc30, i64 %call25, i64 %call24, i64 %line_no31, i64 %current_section32, i64 %current_aot_name33, i64 %err34), !dbg !364
  %lr = alloca i64, align 8, !dbg !364
  store i64 %call35, ptr %lr, align 8, !dbg !364
    #dbg_declare(ptr %lr, !336, !DIExpression(), !365)
  %s.ptr = inttoptr i64 %call35 to ptr, !dbg !364
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !364
  %ok = load i64, ptr %field, align 8, !dbg !364
  %not.cmp = icmp eq i64 %ok, 0, !dbg !364
  %not = zext i1 %not.cmp to i64, !dbg !364
  %cond36 = trunc i64 %not to i1, !dbg !364
  br i1 %cond36, label %then37, label %else38, !dbg !364

else28:                                           ; preds = %then18
  br label %merge29, !dbg !366

merge29:                                          ; preds = %else28, %merge39
  %ifval44 = phi i64 [ %aot_name, %merge39 ], [ 0, %else28 ], !dbg !366
  %pos45 = load i64, ptr %pos, align 8, !dbg !367, !tbaa !8
  %add = add i64 %pos45, 1, !dbg !367
  store i64 %add, ptr %line_start, align 8, !dbg !367, !tbaa !8
  %line_no46 = load i64, ptr %line_no, align 8, !dbg !362, !tbaa !8
  %add47 = add i64 %line_no46, 1, !dbg !362
  store i64 %add47, ptr %line_no, align 8, !dbg !362, !tbaa !8
  br label %merge20, !dbg !362

then37:                                           ; preds = %then27
  ret i64 0, !dbg !368

else38:                                           ; preds = %then27
  br label %merge39, !dbg !368

merge39:                                          ; preds = %else38
  %s.ptr40 = inttoptr i64 %call35 to ptr, !dbg !369
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !369
  %section = load i64, ptr %field41, align 8, !dbg !369
  store i64 %section, ptr %current_section, align 8, !dbg !369, !tbaa !8
  %s.ptr42 = inttoptr i64 %call35 to ptr, !dbg !366
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !366
  %aot_name = load i64, ptr %field43, align 8, !dbg !366
  store i64 %aot_name, ptr %current_aot_name, align 8, !dbg !366, !tbaa !8
  br label %merge29, !dbg !366
}

define internal i64 @parse_line(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !370 {
entry:
  %doc = alloca i64, align 8, !dbg !355
  store i64 %0, ptr %doc, align 8, !dbg !355
  %stripped = alloca i64, align 8, !dbg !355
  store i64 %1, ptr %stripped, align 8, !dbg !355
  %raw_line = alloca i64, align 8, !dbg !355
  store i64 %2, ptr %raw_line, align 8, !dbg !355
  %line_no = alloca i64, align 8, !dbg !355
  store i64 %3, ptr %line_no, align 8, !dbg !355
  %current_section = alloca i64, align 8, !dbg !355
  store i64 %4, ptr %current_section, align 8, !dbg !355
  %current_aot_name = alloca i64, align 8, !dbg !355
  store i64 %5, ptr %current_aot_name, align 8, !dbg !355
  %err = alloca i64, align 8, !dbg !355
  store i64 %6, ptr %err, align 8, !dbg !355
  %raw_line1 = load i64, ptr %raw_line, align 8, !dbg !389, !tbaa !8
  %call = call i64 @toml_lex_first_non_ws(i64 %raw_line1), !dbg !389
  %fnw = alloca i64, align 8, !dbg !389
  store i64 %call, ptr %fnw, align 8, !dbg !389
    #dbg_declare(ptr %fnw, !372, !DIExpression(), !390)
  %stripped2 = load i64, ptr %stripped, align 8, !dbg !389, !tbaa !8
  %chr = call i64 @byte_at(i64 %stripped2, i64 0), !dbg !389
  %eq = icmp eq i64 %chr, 91, !dbg !389
  %eq.i64 = zext i1 %eq to i64, !dbg !389
  %cond = trunc i64 %eq.i64 to i1, !dbg !389
  br i1 %cond, label %then, label %else, !dbg !389

then:                                             ; preds = %entry
  %stripped3 = load i64, ptr %stripped, align 8, !dbg !389, !tbaa !8
  %call4 = call i64 @len(i64 %stripped3), !dbg !389
  %ge = icmp sge i64 %call4, 2, !dbg !389
  %ge.i64 = zext i1 %ge to i64, !dbg !389
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !389
  br i1 %cond5, label %then6, label %else7, !dbg !389

else:                                             ; preds = %entry
  br label %merge, !dbg !391

merge:                                            ; preds = %else
  %stripped120 = load i64, ptr %stripped, align 8, !dbg !392, !tbaa !8
  %call121 = call i64 @toml_lex_find_equals(i64 %stripped120), !dbg !392
  %eq_pos = alloca i64, align 8, !dbg !392
  store i64 %call121, ptr %eq_pos, align 8, !dbg !392
    #dbg_declare(ptr %eq_pos, !382, !DIExpression(), !393)
  %lt122 = icmp slt i64 %call121, 0, !dbg !392
  %lt.i64123 = zext i1 %lt122 to i64, !dbg !392
  %cond124 = trunc i64 %lt.i64123 to i1, !dbg !392
  br i1 %cond124, label %then125, label %else126, !dbg !392

then6:                                            ; preds = %then
  %stripped9 = load i64, ptr %stripped, align 8, !dbg !389, !tbaa !8
  %chr10 = call i64 @byte_at(i64 %stripped9, i64 1), !dbg !389
  %eq11 = icmp eq i64 %chr10, 91, !dbg !389
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !389
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !389
  br i1 %cond13, label %then14, label %else15, !dbg !389

else7:                                            ; preds = %then
  br label %merge8, !dbg !394

merge8:                                           ; preds = %else7, %merge16
  %ifval = phi i64 [ 0, %merge16 ], [ 0, %else7 ], !dbg !394
  %stripped68 = load i64, ptr %stripped, align 8, !dbg !394, !tbaa !8
  %stripped69 = load i64, ptr %stripped, align 8, !dbg !394, !tbaa !8
  %call70 = call i64 @len(i64 %stripped69), !dbg !394
  %sub71 = sub i64 %call70, 1, !dbg !394
  %chr72 = call i64 @byte_at(i64 %stripped68, i64 %sub71), !dbg !394
  %ne73 = icmp ne i64 %chr72, 93, !dbg !394
  %ne.i6474 = zext i1 %ne73 to i64, !dbg !394
  %cond75 = trunc i64 %ne.i6474 to i1, !dbg !394
  br i1 %cond75, label %then76, label %else77, !dbg !394

then14:                                           ; preds = %then6
  %stripped17 = load i64, ptr %stripped, align 8, !dbg !389, !tbaa !8
  %call18 = call i64 @len(i64 %stripped17), !dbg !389
  %lt = icmp slt i64 %call18, 4, !dbg !389
  %lt.i64 = zext i1 %lt to i64, !dbg !389
  %or.l = trunc i64 %lt.i64 to i1, !dbg !389
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !389

else15:                                           ; preds = %then6
  br label %merge16, !dbg !394

merge16:                                          ; preds = %else15
  br label %merge8, !dbg !394

or.rhs:                                           ; preds = %then14
  %stripped19 = load i64, ptr %stripped, align 8, !dbg !389, !tbaa !8
  %stripped20 = load i64, ptr %stripped, align 8, !dbg !389, !tbaa !8
  %call21 = call i64 @len(i64 %stripped20), !dbg !389
  %sub = sub i64 %call21, 1, !dbg !389
  %chr22 = call i64 @byte_at(i64 %stripped19, i64 %sub), !dbg !389
  %ne = icmp ne i64 %chr22, 93, !dbg !389
  %ne.i64 = zext i1 %ne to i64, !dbg !389
  br label %or.merge, !dbg !389

or.merge:                                         ; preds = %or.rhs, %then14
  %or = phi i64 [ 1, %then14 ], [ %ne.i64, %or.rhs ], !dbg !389
  %or.l23 = trunc i64 %or to i1, !dbg !389
  br i1 %or.l23, label %or.merge25, label %or.rhs24, !dbg !389

or.rhs24:                                         ; preds = %or.merge
  %stripped26 = load i64, ptr %stripped, align 8, !dbg !389, !tbaa !8
  %stripped27 = load i64, ptr %stripped, align 8, !dbg !389, !tbaa !8
  %call28 = call i64 @len(i64 %stripped27), !dbg !389
  %sub29 = sub i64 %call28, 2, !dbg !389
  %chr30 = call i64 @byte_at(i64 %stripped26, i64 %sub29), !dbg !389
  %ne31 = icmp ne i64 %chr30, 93, !dbg !389
  %ne.i6432 = zext i1 %ne31 to i64, !dbg !389
  br label %or.merge25, !dbg !389

or.merge25:                                       ; preds = %or.rhs24, %or.merge
  %or33 = phi i64 [ 1, %or.merge ], [ %ne.i6432, %or.rhs24 ], !dbg !389
  %cond34 = trunc i64 %or33 to i1, !dbg !389
  br i1 %cond34, label %then35, label %else36, !dbg !389

then35:                                           ; preds = %or.merge25
  %err38 = load i64, ptr %err, align 8, !dbg !389, !tbaa !8
  %line_no39 = load i64, ptr %line_no, align 8, !dbg !389, !tbaa !8
  %add = add i64 %call, 1, !dbg !389
  %call40 = call i64 @set_err(i64 %err38, i64 %line_no39, i64 %add, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !389
  %call41 = call i64 @line_err(), !dbg !395
  ret i64 %call41, !dbg !395

else36:                                           ; preds = %or.merge25
  br label %merge37, !dbg !395

merge37:                                          ; preds = %else36
  %stripped42 = load i64, ptr %stripped, align 8, !dbg !396, !tbaa !8
  %stripped43 = load i64, ptr %stripped, align 8, !dbg !396, !tbaa !8
  %call44 = call i64 @len(i64 %stripped43), !dbg !396
  %sub45 = sub i64 %call44, 2, !dbg !396
  %call46 = call i64 @slice(i64 %stripped42, i64 2, i64 %sub45), !dbg !396
  %call47 = call i64 @toml_lex_trim(i64 %call46), !dbg !396
  %inner_aot = alloca i64, align 8, !dbg !396
  store i64 %call47, ptr %inner_aot, align 8, !dbg !396
    #dbg_declare(ptr %inner_aot, !373, !DIExpression(), !397)
  %line_no48 = load i64, ptr %line_no, align 8, !dbg !398, !tbaa !8
  %add49 = add i64 %call, 3, !dbg !398
  %call50 = call i64 @toml_lex_parse_key_path(i64 %call47, i64 %line_no48, i64 %add49), !dbg !398
  %kp_aot = alloca i64, align 8, !dbg !398
  store i64 %call50, ptr %kp_aot, align 8, !dbg !398
    #dbg_declare(ptr %kp_aot, !374, !DIExpression(), !399)
  %call51 = call i64 @TomlPartsParse.__field_get_ok(i64 %call50), !dbg !398
  %not.cmp = icmp eq i64 %call51, 0, !dbg !398
  %not = zext i1 %not.cmp to i64, !dbg !398
  %cond52 = trunc i64 %not to i1, !dbg !398
  br i1 %cond52, label %then53, label %else54, !dbg !398

then53:                                           ; preds = %merge37
  %err56 = load i64, ptr %err, align 8, !dbg !398, !tbaa !8
  %call57 = call i64 @TomlPartsParse.__field_get_err_line(i64 %call50), !dbg !398
  %call58 = call i64 @TomlPartsParse.__field_get_err_col(i64 %call50), !dbg !398
  %call59 = call i64 @TomlPartsParse.__field_get_err_msg(i64 %call50), !dbg !398
  %call60 = call i64 @set_err(i64 %err56, i64 %call57, i64 %call58, i64 %call59), !dbg !398
  %call61 = call i64 @line_err(), !dbg !400
  ret i64 %call61, !dbg !400

else54:                                           ; preds = %merge37
  br label %merge55, !dbg !400

merge55:                                          ; preds = %else54
  %call62 = call i64 @TomlPartsParse.__field_get_parts(i64 %call50), !dbg !401
  %kp_aot_parts = alloca i64, align 8, !dbg !401
  store i64 %call62, ptr %kp_aot_parts, align 8, !dbg !401
    #dbg_declare(ptr %kp_aot_parts, !375, !DIExpression(), !402)
  %call63 = call i64 @toml_lex_join_parts(i64 %call62), !dbg !403
  %aot_name = alloca i64, align 8, !dbg !403
  store i64 %call63, ptr %aot_name, align 8, !dbg !403
    #dbg_declare(ptr %aot_name, !376, !DIExpression(), !404)
  %doc64 = load i64, ptr %doc, align 8, !dbg !405, !tbaa !8
  %call65 = call i64 @aot_next_index(i64 %doc64, i64 %call63), !dbg !405
  %aot_index = alloca i64, align 8, !dbg !405
  store i64 %call65, ptr %aot_index, align 8, !dbg !405
    #dbg_declare(ptr %aot_index, !377, !DIExpression(), !406)
  %concat = call i64 @__vela_string_concat(i64 %call63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !394
  %istr = call i64 @__vela_i64_to_string(i64 %call65), !dbg !394
  %concat66 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !394
  %call67 = call i64 @line_ok(i64 %concat66, i64 %call63), !dbg !394
  ret i64 %call67, !dbg !394

then76:                                           ; preds = %merge8
  %err79 = load i64, ptr %err, align 8, !dbg !394, !tbaa !8
  %line_no80 = load i64, ptr %line_no, align 8, !dbg !394, !tbaa !8
  %add81 = add i64 %call, 1, !dbg !394
  %call82 = call i64 @set_err(i64 %err79, i64 %line_no80, i64 %add81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !394
  %call83 = call i64 @line_err(), !dbg !407
  ret i64 %call83, !dbg !407

else77:                                           ; preds = %merge8
  br label %merge78, !dbg !407

merge78:                                          ; preds = %else77
  %stripped84 = load i64, ptr %stripped, align 8, !dbg !408, !tbaa !8
  %stripped85 = load i64, ptr %stripped, align 8, !dbg !408, !tbaa !8
  %call86 = call i64 @len(i64 %stripped85), !dbg !408
  %sub87 = sub i64 %call86, 1, !dbg !408
  %call88 = call i64 @slice(i64 %stripped84, i64 1, i64 %sub87), !dbg !408
  %call89 = call i64 @toml_lex_trim(i64 %call88), !dbg !408
  %inner = alloca i64, align 8, !dbg !408
  store i64 %call89, ptr %inner, align 8, !dbg !408
    #dbg_declare(ptr %inner, !378, !DIExpression(), !409)
  %line_no90 = load i64, ptr %line_no, align 8, !dbg !410, !tbaa !8
  %add91 = add i64 %call, 2, !dbg !410
  %call92 = call i64 @toml_lex_parse_key_path(i64 %call89, i64 %line_no90, i64 %add91), !dbg !410
  %kp = alloca i64, align 8, !dbg !410
  store i64 %call92, ptr %kp, align 8, !dbg !410
    #dbg_declare(ptr %kp, !379, !DIExpression(), !411)
  %call93 = call i64 @TomlPartsParse.__field_get_ok(i64 %call92), !dbg !410
  %not.cmp94 = icmp eq i64 %call93, 0, !dbg !410
  %not95 = zext i1 %not.cmp94 to i64, !dbg !410
  %cond96 = trunc i64 %not95 to i1, !dbg !410
  br i1 %cond96, label %then97, label %else98, !dbg !410

then97:                                           ; preds = %merge78
  %err100 = load i64, ptr %err, align 8, !dbg !410, !tbaa !8
  %call101 = call i64 @TomlPartsParse.__field_get_err_line(i64 %call92), !dbg !410
  %call102 = call i64 @TomlPartsParse.__field_get_err_col(i64 %call92), !dbg !410
  %call103 = call i64 @TomlPartsParse.__field_get_err_msg(i64 %call92), !dbg !410
  %call104 = call i64 @set_err(i64 %err100, i64 %call101, i64 %call102, i64 %call103), !dbg !410
  %call105 = call i64 @line_err(), !dbg !412
  ret i64 %call105, !dbg !412

else98:                                           ; preds = %merge78
  br label %merge99, !dbg !412

merge99:                                          ; preds = %else98
  %call106 = call i64 @TomlPartsParse.__field_get_parts(i64 %call92), !dbg !413
  %kp_parts = alloca i64, align 8, !dbg !413
  store i64 %call106, ptr %kp_parts, align 8, !dbg !413
    #dbg_declare(ptr %kp_parts, !380, !DIExpression(), !414)
  %call107 = call i64 @toml_lex_join_parts(i64 %call106), !dbg !415
  %next_section = alloca i64, align 8, !dbg !415
  store i64 %call107, ptr %next_section, align 8, !dbg !415
    #dbg_declare(ptr %next_section, !381, !DIExpression(), !416)
  %current_aot_name108 = load i64, ptr %current_aot_name, align 8, !dbg !415, !tbaa !8
  %call109 = call i64 @is_aot_subsection(i64 %call107, i64 %current_aot_name108), !dbg !415
  %cond110 = trunc i64 %call109 to i1, !dbg !415
  br i1 %cond110, label %then111, label %else112, !dbg !415

then111:                                          ; preds = %merge99
  %err114 = load i64, ptr %err, align 8, !dbg !415, !tbaa !8
  %line_no115 = load i64, ptr %line_no, align 8, !dbg !415, !tbaa !8
  %add116 = add i64 %call, 1, !dbg !415
  %call117 = call i64 @set_err(i64 %err114, i64 %line_no115, i64 %add116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !415
  %call118 = call i64 @line_err(), !dbg !417
  ret i64 %call118, !dbg !417

else112:                                          ; preds = %merge99
  br label %merge113, !dbg !417

merge113:                                         ; preds = %else112
  %call119 = call i64 @line_ok(i64 %call107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !391
  ret i64 %call119, !dbg !391

then125:                                          ; preds = %merge
  %err128 = load i64, ptr %err, align 8, !dbg !392, !tbaa !8
  %line_no129 = load i64, ptr %line_no, align 8, !dbg !392, !tbaa !8
  %add130 = add i64 %call, 1, !dbg !392
  %call131 = call i64 @set_err(i64 %err128, i64 %line_no129, i64 %add130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !392
  %call132 = call i64 @line_err(), !dbg !418
  ret i64 %call132, !dbg !418

else126:                                          ; preds = %merge
  br label %merge127, !dbg !418

merge127:                                         ; preds = %else126
  %stripped133 = load i64, ptr %stripped, align 8, !dbg !419, !tbaa !8
  %call134 = call i64 @slice(i64 %stripped133, i64 0, i64 %call121), !dbg !419
  %call135 = call i64 @toml_lex_trim(i64 %call134), !dbg !419
  %lhs = alloca i64, align 8, !dbg !419
  store i64 %call135, ptr %lhs, align 8, !dbg !419
    #dbg_declare(ptr %lhs, !383, !DIExpression(), !420)
  %stripped136 = load i64, ptr %stripped, align 8, !dbg !421, !tbaa !8
  %add137 = add i64 %call121, 1, !dbg !421
  %stripped138 = load i64, ptr %stripped, align 8, !dbg !421, !tbaa !8
  %call139 = call i64 @len(i64 %stripped138), !dbg !421
  %call140 = call i64 @slice(i64 %stripped136, i64 %add137, i64 %call139), !dbg !421
  %call141 = call i64 @toml_lex_trim(i64 %call140), !dbg !421
  %rhs = alloca i64, align 8, !dbg !421
  store i64 %call141, ptr %rhs, align 8, !dbg !421
    #dbg_declare(ptr %rhs, !384, !DIExpression(), !422)
  %streq = call i64 @str_eq(i64 %call135, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !421
  %cond142 = trunc i64 %streq to i1, !dbg !421
  br i1 %cond142, label %then143, label %else144, !dbg !421

then143:                                          ; preds = %merge127
  %err146 = load i64, ptr %err, align 8, !dbg !421, !tbaa !8
  %line_no147 = load i64, ptr %line_no, align 8, !dbg !421, !tbaa !8
  %add148 = add i64 %call, 1, !dbg !421
  %call149 = call i64 @set_err(i64 %err146, i64 %line_no147, i64 %add148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !421
  %call150 = call i64 @line_err(), !dbg !423
  ret i64 %call150, !dbg !423

else144:                                          ; preds = %merge127
  br label %merge145, !dbg !423

merge145:                                         ; preds = %else144
  %streq151 = call i64 @str_eq(i64 %call141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !423
  %cond152 = trunc i64 %streq151 to i1, !dbg !423
  br i1 %cond152, label %then153, label %else154, !dbg !423

then153:                                          ; preds = %merge145
  %err156 = load i64, ptr %err, align 8, !dbg !423, !tbaa !8
  %line_no157 = load i64, ptr %line_no, align 8, !dbg !423, !tbaa !8
  %add158 = add i64 %call, %call121, !dbg !423
  %add159 = add i64 %add158, 2, !dbg !423
  %call160 = call i64 @set_err(i64 %err156, i64 %line_no157, i64 %add159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !423
  %call161 = call i64 @line_err(), !dbg !424
  ret i64 %call161, !dbg !424

else154:                                          ; preds = %merge145
  br label %merge155, !dbg !424

merge155:                                         ; preds = %else154
  %line_no162 = load i64, ptr %line_no, align 8, !dbg !425, !tbaa !8
  %add163 = add i64 %call, 1, !dbg !425
  %call164 = call i64 @toml_lex_parse_key_path(i64 %call135, i64 %line_no162, i64 %add163), !dbg !425
  %kp165 = alloca i64, align 8, !dbg !425
  store i64 %call164, ptr %kp165, align 8, !dbg !425
    #dbg_declare(ptr %kp165, !385, !DIExpression(), !426)
  %call166 = call i64 @TomlPartsParse.__field_get_ok(i64 %call164), !dbg !425
  %not.cmp167 = icmp eq i64 %call166, 0, !dbg !425
  %not168 = zext i1 %not.cmp167 to i64, !dbg !425
  %cond169 = trunc i64 %not168 to i1, !dbg !425
  br i1 %cond169, label %then170, label %else171, !dbg !425

then170:                                          ; preds = %merge155
  %err173 = load i64, ptr %err, align 8, !dbg !425, !tbaa !8
  %call174 = call i64 @TomlPartsParse.__field_get_err_line(i64 %call164), !dbg !425
  %call175 = call i64 @TomlPartsParse.__field_get_err_col(i64 %call164), !dbg !425
  %call176 = call i64 @TomlPartsParse.__field_get_err_msg(i64 %call164), !dbg !425
  %call177 = call i64 @set_err(i64 %err173, i64 %call174, i64 %call175, i64 %call176), !dbg !425
  %call178 = call i64 @line_err(), !dbg !427
  ret i64 %call178, !dbg !427

else171:                                          ; preds = %merge155
  br label %merge172, !dbg !427

merge172:                                         ; preds = %else171
  %call179 = call i64 @TomlPartsParse.__field_get_parts(i64 %call164), !dbg !428
  %kp_parts180 = alloca i64, align 8, !dbg !428
  store i64 %call179, ptr %kp_parts180, align 8, !dbg !428
    #dbg_declare(ptr %kp_parts180, !386, !DIExpression(), !429)
  %full_key = alloca i64, align 8, !dbg !430
  %call181 = call i64 @toml_lex_join_parts(i64 %call179), !dbg !430
  store i64 %call181, ptr %full_key, align 8, !dbg !430, !tbaa !8
    #dbg_declare(ptr %full_key, !387, !DIExpression(), !431)
  %current_section182 = load i64, ptr %current_section, align 8, !dbg !430, !tbaa !8
  %streq183 = call i64 @str_eq(i64 %current_section182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !430
  %strne.cmp = icmp eq i64 %streq183, 0, !dbg !430
  %strne = zext i1 %strne.cmp to i64, !dbg !430
  %cond184 = trunc i64 %strne to i1, !dbg !430
  br i1 %cond184, label %then185, label %else186, !dbg !430

then185:                                          ; preds = %merge172
  %current_section188 = load i64, ptr %current_section, align 8, !dbg !432, !tbaa !8
  %call189 = call i64 @scat(i64 %current_section188, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !432
  %full_key190 = load i64, ptr %full_key, align 8, !dbg !432, !tbaa !8
  %call191 = call i64 @scat(i64 %call189, i64 %full_key190), !dbg !432
  store i64 %call191, ptr %full_key, align 8, !dbg !432, !tbaa !8
  br label %merge187, !dbg !432

else186:                                          ; preds = %merge172
  br label %merge187, !dbg !432

merge187:                                         ; preds = %else186, %then185
  %ifval192 = phi i64 [ %call191, %then185 ], [ 0, %else186 ], !dbg !432
  %chr193 = call i64 @byte_at(i64 %call141, i64 0), !dbg !432
  %eq194 = icmp eq i64 %chr193, 123, !dbg !432
  %eq.i64195 = zext i1 %eq194 to i64, !dbg !432
  %cond196 = trunc i64 %eq.i64195 to i1, !dbg !432
  br i1 %cond196, label %then197, label %else198, !dbg !432

then197:                                          ; preds = %merge187
  %doc200 = load i64, ptr %doc, align 8, !dbg !432, !tbaa !8
  %full_key201 = load i64, ptr %full_key, align 8, !dbg !432, !tbaa !8
  %line_no202 = load i64, ptr %line_no, align 8, !dbg !432, !tbaa !8
  %add203 = add i64 %call, %call121, !dbg !432
  %add204 = add i64 %add203, 2, !dbg !432
  %err205 = load i64, ptr %err, align 8, !dbg !432, !tbaa !8
  %call206 = call i64 @parse_inline_table(i64 %doc200, i64 %full_key201, i64 %call141, i64 %line_no202, i64 %add204, i64 %err205), !dbg !432
  %not.cmp207 = icmp eq i64 %call206, 0, !dbg !432
  %not208 = zext i1 %not.cmp207 to i64, !dbg !432
  %cond209 = trunc i64 %not208 to i1, !dbg !432
  br i1 %cond209, label %then210, label %else211, !dbg !432

else198:                                          ; preds = %merge187
  br label %merge199, !dbg !433

merge199:                                         ; preds = %else198
  %line_no217 = load i64, ptr %line_no, align 8, !dbg !434, !tbaa !8
  %add218 = add i64 %call, %call121, !dbg !434
  %add219 = add i64 %add218, 2, !dbg !434
  %call220 = call i64 @parse_value(i64 %call141, i64 %line_no217, i64 %add219), !dbg !434
  %vp = alloca i64, align 8, !dbg !434
  store i64 %call220, ptr %vp, align 8, !dbg !434
    #dbg_declare(ptr %vp, !388, !DIExpression(), !435)
  %s.ptr = inttoptr i64 %call220 to ptr, !dbg !434
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !434
  %ok = load i64, ptr %field, align 8, !dbg !434
  %not.cmp221 = icmp eq i64 %ok, 0, !dbg !434
  %not222 = zext i1 %not.cmp221 to i64, !dbg !434
  %cond223 = trunc i64 %not222 to i1, !dbg !434
  br i1 %cond223, label %then224, label %else225, !dbg !434

then210:                                          ; preds = %then197
  %call213 = call i64 @line_err(), !dbg !436
  ret i64 %call213, !dbg !436

else211:                                          ; preds = %then197
  br label %merge212, !dbg !436

merge212:                                         ; preds = %else211
  %current_section214 = load i64, ptr %current_section, align 8, !dbg !433, !tbaa !8
  %current_aot_name215 = load i64, ptr %current_aot_name, align 8, !dbg !433, !tbaa !8
  %call216 = call i64 @line_ok(i64 %current_section214, i64 %current_aot_name215), !dbg !433
  ret i64 %call216, !dbg !433

then224:                                          ; preds = %merge199
  %err227 = load i64, ptr %err, align 8, !dbg !434, !tbaa !8
  %s.ptr228 = inttoptr i64 %call220 to ptr, !dbg !434
  %field229 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr228, i32 0, i32 2, !dbg !434
  %err_line = load i64, ptr %field229, align 8, !dbg !434
  %s.ptr230 = inttoptr i64 %call220 to ptr, !dbg !434
  %field231 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr230, i32 0, i32 3, !dbg !434
  %err_col = load i64, ptr %field231, align 8, !dbg !434
  %s.ptr232 = inttoptr i64 %call220 to ptr, !dbg !434
  %field233 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr232, i32 0, i32 4, !dbg !434
  %err_msg = load i64, ptr %field233, align 8, !dbg !434
  %call234 = call i64 @set_err(i64 %err227, i64 %err_line, i64 %err_col, i64 %err_msg), !dbg !434
  %call235 = call i64 @line_err(), !dbg !437
  ret i64 %call235, !dbg !437

else225:                                          ; preds = %merge199
  br label %merge226, !dbg !437

merge226:                                         ; preds = %else225
  %doc236 = load i64, ptr %doc, align 8, !dbg !437, !tbaa !8
  %full_key237 = load i64, ptr %full_key, align 8, !dbg !437, !tbaa !8
  %s.ptr238 = inttoptr i64 %call220 to ptr, !dbg !437
  %field239 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr238, i32 0, i32 1, !dbg !437
  %value = load i64, ptr %field239, align 8, !dbg !437
  %call240 = call i64 @doc_add(i64 %doc236, i64 %full_key237, i64 %value), !dbg !437
  %not.cmp241 = icmp eq i64 %call240, 0, !dbg !437
  %not242 = zext i1 %not.cmp241 to i64, !dbg !437
  %cond243 = trunc i64 %not242 to i1, !dbg !437
  br i1 %cond243, label %then244, label %else245, !dbg !437

then244:                                          ; preds = %merge226
  %err247 = load i64, ptr %err, align 8, !dbg !437, !tbaa !8
  %line_no248 = load i64, ptr %line_no, align 8, !dbg !437, !tbaa !8
  %add249 = add i64 %call, 1, !dbg !437
  %full_key250 = load i64, ptr %full_key, align 8, !dbg !437, !tbaa !8
  %concat251 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 %full_key250), !dbg !437
  %concat252 = call i64 @__vela_string_concat(i64 %concat251, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !437
  %call253 = call i64 @set_err(i64 %err247, i64 %line_no248, i64 %add249, i64 %concat252), !dbg !437
  %call254 = call i64 @line_err(), !dbg !438
  ret i64 %call254, !dbg !438

else245:                                          ; preds = %merge226
  br label %merge246, !dbg !438

merge246:                                         ; preds = %else245
  %current_section255 = load i64, ptr %current_section, align 8, !dbg !439, !tbaa !8
  %current_aot_name256 = load i64, ptr %current_aot_name, align 8, !dbg !439, !tbaa !8
  %call257 = call i64 @line_ok(i64 %current_section255, i64 %current_aot_name256), !dbg !439
  ret i64 %call257, !dbg !439
}

declare i64 @__vela_i64_to_string(i64)

define i64 @toml_doc_has_key(i64 %0, i64 %1) !dbg !440 {
entry:
  %doc = alloca i64, align 8, !dbg !439
  store i64 %0, ptr %doc, align 8, !dbg !439
  %key = alloca i64, align 8, !dbg !439
  store i64 %1, ptr %key, align 8, !dbg !439
  %doc1 = load i64, ptr %doc, align 8, !dbg !441, !tbaa !8
  %key2 = load i64, ptr %key, align 8, !dbg !441, !tbaa !8
  %call = call i64 @doc_find_index(i64 %doc1, i64 %key2), !dbg !441
  %ge = icmp sge i64 %call, 0, !dbg !441
  %ge.i64 = zext i1 %ge to i64, !dbg !441
  ret i64 %ge.i64, !dbg !441
}

define i64 @toml_doc_get_string(i64 %0, i64 %1) !dbg !442 {
entry:
  %doc = alloca i64, align 8, !dbg !441
  store i64 %0, ptr %doc, align 8, !dbg !441
  %key = alloca i64, align 8, !dbg !441
  store i64 %1, ptr %key, align 8, !dbg !441
  %doc1 = load i64, ptr %doc, align 8, !dbg !447, !tbaa !8
  %key2 = load i64, ptr %key, align 8, !dbg !447, !tbaa !8
  %call = call i64 @doc_find_index(i64 %doc1, i64 %key2), !dbg !447
  %idx = alloca i64, align 8, !dbg !447
  store i64 %call, ptr %idx, align 8, !dbg !447
    #dbg_declare(ptr %idx, !444, !DIExpression(), !448)
  %lt = icmp slt i64 %call, 0, !dbg !447
  %lt.i64 = zext i1 %lt to i64, !dbg !447
  %cond = trunc i64 %lt.i64 to i1, !dbg !447
  br i1 %cond, label %then, label %else, !dbg !447

then:                                             ; preds = %entry
  %etag = call i64 @Option.None(), !dbg !449
  ret i64 %etag, !dbg !449

else:                                             ; preds = %entry
  br label %merge, !dbg !449

merge:                                            ; preds = %else
  %doc3 = load i64, ptr %doc, align 8, !dbg !450, !tbaa !8
  %s.ptr = inttoptr i64 %doc3 to ptr, !dbg !450
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !450
  %vals = load i64, ptr %field, align 8, !dbg !450
  %vals4 = alloca i64, align 8, !dbg !450
  store i64 %vals, ptr %vals4, align 8, !dbg !450
    #dbg_declare(ptr %vals4, !445, !DIExpression(), !451)
  %idx5 = call i64 @List.__index(i64 %vals, i64 %call), !dbg !452
  %v = alloca i64, align 8, !dbg !452
  store i64 %idx5, ptr %v, align 8, !dbg !452
    #dbg_declare(ptr %v, !446, !DIExpression(), !453)
  %s.ptr6 = inttoptr i64 %idx5 to ptr, !dbg !452
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !452
  %kind = load i64, ptr %field7, align 8, !dbg !452
  %ne = icmp ne i64 %kind, 0, !dbg !452
  %ne.i64 = zext i1 %ne to i64, !dbg !452
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !452
  br i1 %cond8, label %then9, label %else10, !dbg !452

then9:                                            ; preds = %merge
  %etag12 = call i64 @Option.None(), !dbg !454
  ret i64 %etag12, !dbg !454

else10:                                           ; preds = %merge
  br label %merge11, !dbg !454

merge11:                                          ; preds = %else10
  %tag = call i64 @Option.Some(), !dbg !455
  %s.ptr13 = inttoptr i64 %idx5 to ptr, !dbg !455
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !455
  %str_val = load i64, ptr %field14, align 8, !dbg !455
  %shl = shl i64 %str_val, 8, !dbg !455
  %enum = or i64 %shl, %tag, !dbg !455
  ret i64 %enum, !dbg !455
}

declare i64 @Option.None()

declare i64 @Option.Some()

define i64 @toml_doc_get_int(i64 %0, i64 %1) !dbg !456 {
entry:
  %doc = alloca i64, align 8, !dbg !455
  store i64 %0, ptr %doc, align 8, !dbg !455
  %key = alloca i64, align 8, !dbg !455
  store i64 %1, ptr %key, align 8, !dbg !455
  %doc1 = load i64, ptr %doc, align 8, !dbg !461, !tbaa !8
  %key2 = load i64, ptr %key, align 8, !dbg !461, !tbaa !8
  %call = call i64 @doc_find_index(i64 %doc1, i64 %key2), !dbg !461
  %idx = alloca i64, align 8, !dbg !461
  store i64 %call, ptr %idx, align 8, !dbg !461
    #dbg_declare(ptr %idx, !458, !DIExpression(), !462)
  %lt = icmp slt i64 %call, 0, !dbg !461
  %lt.i64 = zext i1 %lt to i64, !dbg !461
  %cond = trunc i64 %lt.i64 to i1, !dbg !461
  br i1 %cond, label %then, label %else, !dbg !461

then:                                             ; preds = %entry
  %etag = call i64 @Option.None(), !dbg !463
  ret i64 %etag, !dbg !463

else:                                             ; preds = %entry
  br label %merge, !dbg !463

merge:                                            ; preds = %else
  %doc3 = load i64, ptr %doc, align 8, !dbg !464, !tbaa !8
  %s.ptr = inttoptr i64 %doc3 to ptr, !dbg !464
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !464
  %vals = load i64, ptr %field, align 8, !dbg !464
  %vals4 = alloca i64, align 8, !dbg !464
  store i64 %vals, ptr %vals4, align 8, !dbg !464
    #dbg_declare(ptr %vals4, !459, !DIExpression(), !465)
  %idx5 = call i64 @List.__index(i64 %vals, i64 %call), !dbg !466
  %v = alloca i64, align 8, !dbg !466
  store i64 %idx5, ptr %v, align 8, !dbg !466
    #dbg_declare(ptr %v, !460, !DIExpression(), !467)
  %s.ptr6 = inttoptr i64 %idx5 to ptr, !dbg !466
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !466
  %kind = load i64, ptr %field7, align 8, !dbg !466
  %ne = icmp ne i64 %kind, 1, !dbg !466
  %ne.i64 = zext i1 %ne to i64, !dbg !466
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !466
  br i1 %cond8, label %then9, label %else10, !dbg !466

then9:                                            ; preds = %merge
  %etag12 = call i64 @Option.None(), !dbg !468
  ret i64 %etag12, !dbg !468

else10:                                           ; preds = %merge
  br label %merge11, !dbg !468

merge11:                                          ; preds = %else10
  %tag = call i64 @Option.Some(), !dbg !469
  %s.ptr13 = inttoptr i64 %idx5 to ptr, !dbg !469
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !469
  %int_val = load i64, ptr %field14, align 8, !dbg !469
  %shl = shl i64 %int_val, 8, !dbg !469
  %enum = or i64 %shl, %tag, !dbg !469
  ret i64 %enum, !dbg !469
}

define i64 @toml_doc_get_bool(i64 %0, i64 %1) !dbg !470 {
entry:
  %doc = alloca i64, align 8, !dbg !469
  store i64 %0, ptr %doc, align 8, !dbg !469
  %key = alloca i64, align 8, !dbg !469
  store i64 %1, ptr %key, align 8, !dbg !469
  %doc1 = load i64, ptr %doc, align 8, !dbg !475, !tbaa !8
  %key2 = load i64, ptr %key, align 8, !dbg !475, !tbaa !8
  %call = call i64 @doc_find_index(i64 %doc1, i64 %key2), !dbg !475
  %idx = alloca i64, align 8, !dbg !475
  store i64 %call, ptr %idx, align 8, !dbg !475
    #dbg_declare(ptr %idx, !472, !DIExpression(), !476)
  %lt = icmp slt i64 %call, 0, !dbg !475
  %lt.i64 = zext i1 %lt to i64, !dbg !475
  %cond = trunc i64 %lt.i64 to i1, !dbg !475
  br i1 %cond, label %then, label %else, !dbg !475

then:                                             ; preds = %entry
  %etag = call i64 @Option.None(), !dbg !477
  ret i64 %etag, !dbg !477

else:                                             ; preds = %entry
  br label %merge, !dbg !477

merge:                                            ; preds = %else
  %doc3 = load i64, ptr %doc, align 8, !dbg !478, !tbaa !8
  %s.ptr = inttoptr i64 %doc3 to ptr, !dbg !478
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !478
  %vals = load i64, ptr %field, align 8, !dbg !478
  %vals4 = alloca i64, align 8, !dbg !478
  store i64 %vals, ptr %vals4, align 8, !dbg !478
    #dbg_declare(ptr %vals4, !473, !DIExpression(), !479)
  %idx5 = call i64 @List.__index(i64 %vals, i64 %call), !dbg !480
  %v = alloca i64, align 8, !dbg !480
  store i64 %idx5, ptr %v, align 8, !dbg !480
    #dbg_declare(ptr %v, !474, !DIExpression(), !481)
  %s.ptr6 = inttoptr i64 %idx5 to ptr, !dbg !480
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !480
  %kind = load i64, ptr %field7, align 8, !dbg !480
  %ne = icmp ne i64 %kind, 2, !dbg !480
  %ne.i64 = zext i1 %ne to i64, !dbg !480
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !480
  br i1 %cond8, label %then9, label %else10, !dbg !480

then9:                                            ; preds = %merge
  %etag12 = call i64 @Option.None(), !dbg !482
  ret i64 %etag12, !dbg !482

else10:                                           ; preds = %merge
  br label %merge11, !dbg !482

merge11:                                          ; preds = %else10
  %tag = call i64 @Option.Some(), !dbg !483
  %s.ptr13 = inttoptr i64 %idx5 to ptr, !dbg !483
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !483
  %bool_val = load i64, ptr %field14, align 8, !dbg !483
  %shl = shl i64 %bool_val, 8, !dbg !483
  %enum = or i64 %shl, %tag, !dbg !483
  ret i64 %enum, !dbg !483
}

define i64 @toml_doc_get_string_array(i64 %0, i64 %1) !dbg !484 {
entry:
  %doc = alloca i64, align 8, !dbg !483
  store i64 %0, ptr %doc, align 8, !dbg !483
  %key = alloca i64, align 8, !dbg !483
  store i64 %1, ptr %key, align 8, !dbg !483
  %doc1 = load i64, ptr %doc, align 8, !dbg !489, !tbaa !8
  %key2 = load i64, ptr %key, align 8, !dbg !489, !tbaa !8
  %call = call i64 @doc_find_index(i64 %doc1, i64 %key2), !dbg !489
  %idx = alloca i64, align 8, !dbg !489
  store i64 %call, ptr %idx, align 8, !dbg !489
    #dbg_declare(ptr %idx, !486, !DIExpression(), !490)
  %lt = icmp slt i64 %call, 0, !dbg !489
  %lt.i64 = zext i1 %lt to i64, !dbg !489
  %cond = trunc i64 %lt.i64 to i1, !dbg !489
  br i1 %cond, label %then, label %else, !dbg !489

then:                                             ; preds = %entry
  %etag = call i64 @Option.None(), !dbg !491
  ret i64 %etag, !dbg !491

else:                                             ; preds = %entry
  br label %merge, !dbg !491

merge:                                            ; preds = %else
  %doc3 = load i64, ptr %doc, align 8, !dbg !492, !tbaa !8
  %s.ptr = inttoptr i64 %doc3 to ptr, !dbg !492
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !492
  %vals = load i64, ptr %field, align 8, !dbg !492
  %vals4 = alloca i64, align 8, !dbg !492
  store i64 %vals, ptr %vals4, align 8, !dbg !492
    #dbg_declare(ptr %vals4, !487, !DIExpression(), !493)
  %idx5 = call i64 @List.__index(i64 %vals, i64 %call), !dbg !494
  %v = alloca i64, align 8, !dbg !494
  store i64 %idx5, ptr %v, align 8, !dbg !494
    #dbg_declare(ptr %v, !488, !DIExpression(), !495)
  %s.ptr6 = inttoptr i64 %idx5 to ptr, !dbg !494
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !494
  %kind = load i64, ptr %field7, align 8, !dbg !494
  %ne = icmp ne i64 %kind, 3, !dbg !494
  %ne.i64 = zext i1 %ne to i64, !dbg !494
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !494
  br i1 %cond8, label %then9, label %else10, !dbg !494

then9:                                            ; preds = %merge
  %etag12 = call i64 @Option.None(), !dbg !496
  ret i64 %etag12, !dbg !496

else10:                                           ; preds = %merge
  br label %merge11, !dbg !496

merge11:                                          ; preds = %else10
  %tag = call i64 @Option.Some(), !dbg !497
  %s.ptr13 = inttoptr i64 %idx5 to ptr, !dbg !497
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !497
  %str_arr = load i64, ptr %field14, align 8, !dbg !497
  %shl = shl i64 %str_arr, 8, !dbg !497
  %enum = or i64 %shl, %tag, !dbg !497
  ret i64 %enum, !dbg !497
}

define i64 @toml_doc_keys(i64 %0) !dbg !498 {
entry:
  %doc = alloca i64, align 8, !dbg !497
  store i64 %0, ptr %doc, align 8, !dbg !497
  %doc1 = load i64, ptr %doc, align 8, !dbg !499, !tbaa !8
  %s.ptr = inttoptr i64 %doc1 to ptr, !dbg !499
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !499
  %keys = load i64, ptr %field, align 8, !dbg !499
  ret i64 %keys, !dbg !499
}

define i64 @toml_doc_keys_in_section(i64 %0, i64 %1) !dbg !500 {
entry:
  %doc = alloca i64, align 8, !dbg !499
  store i64 %0, ptr %doc, align 8, !dbg !499
  %section = alloca i64, align 8, !dbg !499
  store i64 %1, ptr %section, align 8, !dbg !499
  %out = alloca i64, align 8, !dbg !510
  %call = call i64 @List.new(), !dbg !510
  store i64 %call, ptr %out, align 8, !dbg !510, !tbaa !8
    #dbg_declare(ptr %out, !502, !DIExpression(), !511)
  %doc1 = load i64, ptr %doc, align 8, !dbg !512, !tbaa !8
  %s.ptr = inttoptr i64 %doc1 to ptr, !dbg !512
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !512
  %keys = load i64, ptr %field, align 8, !dbg !512
  %keys2 = alloca i64, align 8, !dbg !512
  store i64 %keys, ptr %keys2, align 8, !dbg !512
    #dbg_declare(ptr %keys2, !503, !DIExpression(), !513)
  %call3 = call i64 @List.len(i64 %keys), !dbg !514
  %n = alloca i64, align 8, !dbg !514
  store i64 %call3, ptr %n, align 8, !dbg !514
    #dbg_declare(ptr %n, !504, !DIExpression(), !515)
  %prefix = alloca i64, align 8, !dbg !516
  %section4 = load i64, ptr %section, align 8, !dbg !516, !tbaa !8
  store i64 %section4, ptr %prefix, align 8, !dbg !516, !tbaa !8
    #dbg_declare(ptr %prefix, !505, !DIExpression(), !517)
  %prefix5 = load i64, ptr %prefix, align 8, !dbg !516, !tbaa !8
  %streq = call i64 @str_eq(i64 %prefix5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !516
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !516
  %strne = zext i1 %strne.cmp to i64, !dbg !516
  %cond = trunc i64 %strne to i1, !dbg !516
  br i1 %cond, label %then, label %else, !dbg !516

then:                                             ; preds = %entry
  %prefix6 = load i64, ptr %prefix, align 8, !dbg !518, !tbaa !8
  %call7 = call i64 @scat(i64 %prefix6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !518
  store i64 %call7, ptr %prefix, align 8, !dbg !518, !tbaa !8
  br label %merge, !dbg !518

else:                                             ; preds = %entry
  br label %merge, !dbg !518

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !518
  %prefix8 = load i64, ptr %prefix, align 8, !dbg !519, !tbaa !8
  %call9 = call i64 @len(i64 %prefix8), !dbg !519
  %plen = alloca i64, align 8, !dbg !519
  store i64 %call9, ptr %plen, align 8, !dbg !519
    #dbg_declare(ptr %plen, !506, !DIExpression(), !520)
  %i = alloca i64, align 8, !dbg !521
  store i64 0, ptr %i, align 8, !dbg !521, !tbaa !8
    #dbg_declare(ptr %i, !507, !DIExpression(), !522)
  br label %while.cond, !dbg !523

while.cond:                                       ; preds = %merge16, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !523, !tbaa !8
  %lt = icmp slt i64 %i10, %call3, !dbg !523
  %lt.i64 = zext i1 %lt to i64, !dbg !523
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !523
  br i1 %cond11, label %while.body, label %while.end, !dbg !523

while.body:                                       ; preds = %while.cond
  %i12 = load i64, ptr %i, align 8, !dbg !524, !tbaa !8
  %idx = call i64 @List.__index(i64 %keys, i64 %i12), !dbg !524
  %k = alloca i64, align 8, !dbg !524
  store i64 %idx, ptr %k, align 8, !dbg !524
    #dbg_declare(ptr %k, !508, !DIExpression(), !525)
  %eq = icmp eq i64 %call9, 0, !dbg !524
  %eq.i64 = zext i1 %eq to i64, !dbg !524
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !524
  br i1 %cond13, label %then14, label %else15, !dbg !524

while.end:                                        ; preds = %while.cond
  %out37 = load i64, ptr %out, align 8, !dbg !526, !tbaa !8
  ret i64 %out37, !dbg !526

then14:                                           ; preds = %while.body
  %out17 = load i64, ptr %out, align 8, !dbg !524, !tbaa !8
  %call18 = call i64 @List.push(i64 %out17, i64 %idx), !dbg !524
  br label %merge16, !dbg !524

else15:                                           ; preds = %while.body
  %call19 = call i64 @len(i64 %idx), !dbg !524
  %ge = icmp sge i64 %call19, %call9, !dbg !524
  %ge.i64 = zext i1 %ge to i64, !dbg !524
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !524
  br i1 %cond20, label %then21, label %else22, !dbg !524

merge16:                                          ; preds = %merge23, %then14
  %ifval35 = phi i64 [ %call18, %then14 ], [ %ifval34, %merge23 ], !dbg !527
  %i36 = load i64, ptr %i, align 8, !dbg !528, !tbaa !8
  %add = add i64 %i36, 1, !dbg !528
  store i64 %add, ptr %i, align 8, !dbg !528, !tbaa !8
  br label %while.cond, !dbg !528

then21:                                           ; preds = %else15
  %call24 = call i64 @slice(i64 %idx, i64 0, i64 %call9), !dbg !527
  %head = alloca i64, align 8, !dbg !527
  store i64 %call24, ptr %head, align 8, !dbg !527
    #dbg_declare(ptr %head, !509, !DIExpression(), !529)
  %prefix25 = load i64, ptr %prefix, align 8, !dbg !527, !tbaa !8
  %streq26 = call i64 @str_eq(i64 %call24, i64 %prefix25), !dbg !527
  %cond27 = trunc i64 %streq26 to i1, !dbg !527
  br i1 %cond27, label %then28, label %else29, !dbg !527

else22:                                           ; preds = %else15
  br label %merge23, !dbg !527

merge23:                                          ; preds = %else22, %merge30
  %ifval34 = phi i64 [ %ifval33, %merge30 ], [ 0, %else22 ], !dbg !527
  br label %merge16, !dbg !527

then28:                                           ; preds = %then21
  %out31 = load i64, ptr %out, align 8, !dbg !527, !tbaa !8
  %call32 = call i64 @List.push(i64 %out31, i64 %idx), !dbg !527
  br label %merge30, !dbg !527

else29:                                           ; preds = %then21
  br label %merge30, !dbg !527

merge30:                                          ; preds = %else29, %then28
  %ifval33 = phi i64 [ %call32, %then28 ], [ 0, %else29 ], !dbg !527
  br label %merge23, !dbg !527
}

define i64 @toml_doc_aot_count(i64 %0, i64 %1) !dbg !530 {
entry:
  %doc = alloca i64, align 8, !dbg !526
  store i64 %0, ptr %doc, align 8, !dbg !526
  %name = alloca i64, align 8, !dbg !526
  store i64 %1, ptr %name, align 8, !dbg !526
  %max_count = alloca i64, align 8, !dbg !536
  store i64 0, ptr %max_count, align 8, !dbg !536, !tbaa !8
    #dbg_declare(ptr %max_count, !532, !DIExpression(), !537)
  %i = alloca i64, align 8, !dbg !538
  store i64 0, ptr %i, align 8, !dbg !538, !tbaa !8
    #dbg_declare(ptr %i, !533, !DIExpression(), !539)
  br label %while.cond, !dbg !540

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !540, !tbaa !8
  %doc2 = load i64, ptr %doc, align 8, !dbg !540, !tbaa !8
  %s.ptr = inttoptr i64 %doc2 to ptr, !dbg !540
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !540
  %aot_names = load i64, ptr %field, align 8, !dbg !540
  %call = call i64 @List.len(i64 %aot_names), !dbg !540
  %lt = icmp slt i64 %i1, %call, !dbg !540
  %lt.i64 = zext i1 %lt to i64, !dbg !540
  %cond = trunc i64 %lt.i64 to i1, !dbg !540
  br i1 %cond, label %while.body, label %while.end, !dbg !540

while.body:                                       ; preds = %while.cond
  %doc3 = load i64, ptr %doc, align 8, !dbg !541, !tbaa !8
  %s.ptr4 = inttoptr i64 %doc3 to ptr, !dbg !541
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !541
  %aot_names6 = load i64, ptr %field5, align 8, !dbg !541
  %i7 = load i64, ptr %i, align 8, !dbg !541, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %aot_names6, i64 %i7), !dbg !541
  %existing = alloca i64, align 8, !dbg !541
  store i64 %tget, ptr %existing, align 8, !dbg !541
    #dbg_declare(ptr %existing, !534, !DIExpression(), !542)
  %name8 = load i64, ptr %name, align 8, !dbg !541, !tbaa !8
  %streq = call i64 @str_eq(i64 %tget, i64 %name8), !dbg !541
  %cond9 = trunc i64 %streq to i1, !dbg !541
  br i1 %cond9, label %then, label %else, !dbg !541

while.end:                                        ; preds = %while.cond
  %max_count22 = load i64, ptr %max_count, align 8, !dbg !543, !tbaa !8
  ret i64 %max_count22, !dbg !543

then:                                             ; preds = %while.body
  %doc10 = load i64, ptr %doc, align 8, !dbg !544, !tbaa !8
  %s.ptr11 = inttoptr i64 %doc10 to ptr, !dbg !544
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !544
  %aot_counts = load i64, ptr %field12, align 8, !dbg !544
  %i13 = load i64, ptr %i, align 8, !dbg !544, !tbaa !8
  %tget14 = call i64 @__typed_list_get_8(i64 %aot_counts, i64 %i13), !dbg !544
  %count = alloca i64, align 8, !dbg !544
  store i64 %tget14, ptr %count, align 8, !dbg !544
    #dbg_declare(ptr %count, !535, !DIExpression(), !545)
  %max_count15 = load i64, ptr %max_count, align 8, !dbg !544, !tbaa !8
  %gt = icmp sgt i64 %tget14, %max_count15, !dbg !544
  %gt.i64 = zext i1 %gt to i64, !dbg !544
  %cond16 = trunc i64 %gt.i64 to i1, !dbg !544
  br i1 %cond16, label %then17, label %else18, !dbg !544

else:                                             ; preds = %while.body
  br label %merge, !dbg !546

merge:                                            ; preds = %else, %merge19
  %ifval20 = phi i64 [ %ifval, %merge19 ], [ 0, %else ], !dbg !546
  %i21 = load i64, ptr %i, align 8, !dbg !547, !tbaa !8
  %add = add i64 %i21, 1, !dbg !547
  store i64 %add, ptr %i, align 8, !dbg !547, !tbaa !8
  br label %while.cond, !dbg !547

then17:                                           ; preds = %then
  store i64 %tget14, ptr %max_count, align 8, !dbg !546, !tbaa !8
  br label %merge19, !dbg !546

else18:                                           ; preds = %then
  br label %merge19, !dbg !546

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %tget14, %then17 ], [ 0, %else18 ], !dbg !546
  br label %merge, !dbg !546
}

define internal i64 @toml_doc_aot_key(i64 %0, i64 %1, i64 %2) !dbg !548 {
entry:
  %name = alloca i64, align 8, !dbg !543
  store i64 %0, ptr %name, align 8, !dbg !543
  %i = alloca i64, align 8, !dbg !543
  store i64 %1, ptr %i, align 8, !dbg !543
  %key = alloca i64, align 8, !dbg !543
  store i64 %2, ptr %key, align 8, !dbg !543
  %name1 = load i64, ptr %name, align 8, !dbg !549, !tbaa !8
  %concat = call i64 @__vela_string_concat(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !549
  %i2 = load i64, ptr %i, align 8, !dbg !549, !tbaa !8
  %istr = call i64 @__vela_i64_to_string(i64 %i2), !dbg !549
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !549
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !549
  %key5 = load i64, ptr %key, align 8, !dbg !549, !tbaa !8
  %concat6 = call i64 @__vela_string_concat(i64 %concat4, i64 %key5), !dbg !549
  ret i64 %concat6, !dbg !549
}

define i64 @toml_doc_aot_get_string(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !550 {
entry:
  %doc = alloca i64, align 8, !dbg !549
  store i64 %0, ptr %doc, align 8, !dbg !549
  %name = alloca i64, align 8, !dbg !549
  store i64 %1, ptr %name, align 8, !dbg !549
  %i = alloca i64, align 8, !dbg !549
  store i64 %2, ptr %i, align 8, !dbg !549
  %key = alloca i64, align 8, !dbg !549
  store i64 %3, ptr %key, align 8, !dbg !549
  %doc1 = load i64, ptr %doc, align 8, !dbg !551, !tbaa !8
  %name2 = load i64, ptr %name, align 8, !dbg !551, !tbaa !8
  %i3 = load i64, ptr %i, align 8, !dbg !551, !tbaa !8
  %key4 = load i64, ptr %key, align 8, !dbg !551, !tbaa !8
  %call = call i64 @toml_doc_aot_key(i64 %name2, i64 %i3, i64 %key4), !dbg !551
  %call5 = call i64 @toml_doc_get_string(i64 %doc1, i64 %call), !dbg !551
  ret i64 %call5, !dbg !551
}

define i64 @toml_doc_aot_get_int(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !552 {
entry:
  %doc = alloca i64, align 8, !dbg !551
  store i64 %0, ptr %doc, align 8, !dbg !551
  %name = alloca i64, align 8, !dbg !551
  store i64 %1, ptr %name, align 8, !dbg !551
  %i = alloca i64, align 8, !dbg !551
  store i64 %2, ptr %i, align 8, !dbg !551
  %key = alloca i64, align 8, !dbg !551
  store i64 %3, ptr %key, align 8, !dbg !551
  %doc1 = load i64, ptr %doc, align 8, !dbg !553, !tbaa !8
  %name2 = load i64, ptr %name, align 8, !dbg !553, !tbaa !8
  %i3 = load i64, ptr %i, align 8, !dbg !553, !tbaa !8
  %key4 = load i64, ptr %key, align 8, !dbg !553, !tbaa !8
  %call = call i64 @toml_doc_aot_key(i64 %name2, i64 %i3, i64 %key4), !dbg !553
  %call5 = call i64 @toml_doc_get_int(i64 %doc1, i64 %call), !dbg !553
  ret i64 %call5, !dbg !553
}

define i64 @toml_doc_aot_get_bool(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !554 {
entry:
  %doc = alloca i64, align 8, !dbg !553
  store i64 %0, ptr %doc, align 8, !dbg !553
  %name = alloca i64, align 8, !dbg !553
  store i64 %1, ptr %name, align 8, !dbg !553
  %i = alloca i64, align 8, !dbg !553
  store i64 %2, ptr %i, align 8, !dbg !553
  %key = alloca i64, align 8, !dbg !553
  store i64 %3, ptr %key, align 8, !dbg !553
  %doc1 = load i64, ptr %doc, align 8, !dbg !555, !tbaa !8
  %name2 = load i64, ptr %name, align 8, !dbg !555, !tbaa !8
  %i3 = load i64, ptr %i, align 8, !dbg !555, !tbaa !8
  %key4 = load i64, ptr %key, align 8, !dbg !555, !tbaa !8
  %call = call i64 @toml_doc_aot_key(i64 %name2, i64 %i3, i64 %key4), !dbg !555
  %call5 = call i64 @toml_doc_get_bool(i64 %doc1, i64 %call), !dbg !555
  ret i64 %call5, !dbg !555
}

define i64 @toml_doc_aot_get_string_array(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !556 {
entry:
  %doc = alloca i64, align 8, !dbg !555
  store i64 %0, ptr %doc, align 8, !dbg !555
  %name = alloca i64, align 8, !dbg !555
  store i64 %1, ptr %name, align 8, !dbg !555
  %i = alloca i64, align 8, !dbg !555
  store i64 %2, ptr %i, align 8, !dbg !555
  %key = alloca i64, align 8, !dbg !555
  store i64 %3, ptr %key, align 8, !dbg !555
  %doc1 = load i64, ptr %doc, align 8, !dbg !557, !tbaa !8
  %name2 = load i64, ptr %name, align 8, !dbg !557, !tbaa !8
  %i3 = load i64, ptr %i, align 8, !dbg !557, !tbaa !8
  %key4 = load i64, ptr %key, align 8, !dbg !557, !tbaa !8
  %call = call i64 @toml_doc_aot_key(i64 %name2, i64 %i3, i64 %key4), !dbg !557
  %call5 = call i64 @toml_doc_get_string_array(i64 %doc1, i64 %call), !dbg !557
  ret i64 %call5, !dbg !557
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/toml_parse.vl", directory: ".")
!2 = distinct !DISubprogram(name: "empty_value", linkageName: "empty_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 77, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "v_string", linkageName: "v_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 87, column: 5, scope: !6)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = distinct !DISubprogram(name: "v_int", linkageName: "v_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 91, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "v_bool", linkageName: "v_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 95, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "v_str_arr", linkageName: "v_str_arr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 99, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "value_ok", linkageName: "value_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 103, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "value_err", linkageName: "value_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 107, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 110, column: 40, scope: !22)
!24 = distinct !DISubprogram(name: "parse_int", linkageName: "parse_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !28, !29, !30, !31, !32, !33, !34}
!26 = !DILocalVariable(name: "n", scope: !24, file: !1, line: 115, type: !27)
!27 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!28 = !DILocalVariable(name: "i", scope: !24, file: !1, line: 117, type: !27)
!29 = !DILocalVariable(name: "sign", scope: !24, file: !1, line: 118, type: !27)
!30 = !DILocalVariable(name: "nxt", scope: !24, file: !1, line: 128, type: !27)
!31 = !DILocalVariable(name: "value", scope: !24, file: !1, line: 134, type: !27)
!32 = !DILocalVariable(name: "digits", scope: !24, file: !1, line: 135, type: !27)
!33 = !DILocalVariable(name: "prev_us", scope: !24, file: !1, line: 136, type: !27)
!34 = !DILocalVariable(name: "ch", scope: !24, file: !1, line: 138, type: !27)
!35 = !DILocation(line: 115, column: 5, scope: !24)
!36 = !DILocation(line: 115, scope: !24)
!37 = !DILocation(line: 116, column: 17, scope: !24)
!38 = !DILocation(line: 117, column: 5, scope: !24)
!39 = !DILocation(line: 117, scope: !24)
!40 = !DILocation(line: 118, column: 5, scope: !24)
!41 = !DILocation(line: 118, scope: !24)
!42 = !DILocation(line: 120, column: 11, scope: !24)
!43 = !DILocation(line: 123, column: 11, scope: !24)
!44 = !DILocation(line: 122, column: 14, scope: !24)
!45 = !DILocation(line: 125, column: 17, scope: !24)
!46 = !DILocation(line: 130, column: 17, scope: !24)
!47 = !DILocation(line: 134, column: 5, scope: !24)
!48 = !DILocation(line: 134, scope: !24)
!49 = !DILocation(line: 135, column: 5, scope: !24)
!50 = !DILocation(line: 135, scope: !24)
!51 = !DILocation(line: 136, column: 5, scope: !24)
!52 = !DILocation(line: 136, scope: !24)
!53 = !DILocation(line: 137, column: 5, scope: !24)
!54 = !DILocation(line: 128, column: 13, scope: !24)
!55 = !DILocation(line: 128, scope: !24)
!56 = !DILocation(line: 138, column: 9, scope: !24)
!57 = !DILocation(line: 138, scope: !24)
!58 = !DILocation(line: 156, column: 11, scope: !24)
!59 = !DILocation(line: 140, column: 19, scope: !24)
!60 = !DILocation(line: 141, column: 20, scope: !24)
!61 = !DILocation(line: 142, column: 21, scope: !24)
!62 = !DILocation(line: 154, column: 13, scope: !24)
!63 = !DILocation(line: 150, column: 21, scope: !24)
!64 = !DILocation(line: 145, column: 17, scope: !24)
!65 = !DILocation(line: 148, column: 17, scope: !24)
!66 = !DILocation(line: 152, column: 13, scope: !24)
!67 = !DILocation(line: 158, column: 22, scope: !24)
!68 = !DILocation(line: 159, column: 18, scope: !24)
!69 = !DILocation(line: 160, column: 25, scope: !24)
!70 = !DILocation(line: 161, column: 5, scope: !24)
!71 = distinct !DISubprogram(name: "parse_array", linkageName: "parse_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84}
!73 = !DILocalVariable(name: "n", scope: !71, file: !1, line: 165, type: !27)
!74 = !DILocalVariable(name: "items", scope: !71, file: !1, line: 167, type: !27)
!75 = !DILocalVariable(name: "item_start", scope: !71, file: !1, line: 168, type: !27)
!76 = !DILocalVariable(name: "array_kind", scope: !71, file: !1, line: 169, type: !27)
!77 = !DILocalVariable(name: "in_basic", scope: !71, file: !1, line: 170, type: !27)
!78 = !DILocalVariable(name: "in_literal", scope: !71, file: !1, line: 171, type: !27)
!79 = !DILocalVariable(name: "escape", scope: !71, file: !1, line: 172, type: !27)
!80 = !DILocalVariable(name: "i", scope: !71, file: !1, line: 173, type: !27)
!81 = !DILocalVariable(name: "ch", scope: !71, file: !1, line: 175, type: !27)
!82 = !DILocalVariable(name: "vp", scope: !71, file: !1, line: 196, type: !27)
!83 = !DILocalVariable(name: "last_raw", scope: !71, file: !1, line: 206, type: !27)
!84 = !DILocalVariable(name: "vp", scope: !71, file: !1, line: 208, type: !27)
!85 = !DILocation(line: 165, column: 5, scope: !71)
!86 = !DILocation(line: 165, scope: !71)
!87 = !DILocation(line: 166, column: 37, scope: !71)
!88 = !DILocation(line: 167, column: 5, scope: !71)
!89 = !DILocation(line: 167, scope: !71)
!90 = !DILocation(line: 168, column: 5, scope: !71)
!91 = !DILocation(line: 168, scope: !71)
!92 = !DILocation(line: 169, column: 5, scope: !71)
!93 = !DILocation(line: 169, scope: !71)
!94 = !DILocation(line: 170, column: 5, scope: !71)
!95 = !DILocation(line: 170, scope: !71)
!96 = !DILocation(line: 171, column: 5, scope: !71)
!97 = !DILocation(line: 171, scope: !71)
!98 = !DILocation(line: 172, column: 5, scope: !71)
!99 = !DILocation(line: 172, scope: !71)
!100 = !DILocation(line: 173, column: 5, scope: !71)
!101 = !DILocation(line: 173, scope: !71)
!102 = !DILocation(line: 174, column: 5, scope: !71)
!103 = !DILocation(line: 175, column: 9, scope: !71)
!104 = !DILocation(line: 175, scope: !71)
!105 = !DILocation(line: 202, column: 11, scope: !71)
!106 = !DILocation(line: 182, column: 26, scope: !71)
!107 = !DILocation(line: 199, column: 28, scope: !71)
!108 = !DILocation(line: 178, column: 24, scope: !71)
!109 = !DILocation(line: 180, column: 24, scope: !71)
!110 = !DILocation(line: 185, column: 38, scope: !71)
!111 = !DILocation(line: 188, column: 26, scope: !71)
!112 = !DILocation(line: 190, column: 28, scope: !71)
!113 = !DILocation(line: 192, column: 17, scope: !71)
!114 = !DILocation(line: 194, column: 17, scope: !71)
!115 = !DILocation(line: 196, column: 17, scope: !71)
!116 = !{!117, !117, i64 0}
!117 = !{!"vela_ptr", !10, i64 0}
!118 = !DILocation(line: 196, scope: !71)
!119 = !DILocation(line: 197, column: 32, scope: !71)
!120 = !DILocation(line: 198, column: 28, scope: !71)
!121 = !DILocation(line: 204, column: 19, scope: !71)
!122 = !DILocation(line: 205, column: 21, scope: !71)
!123 = !DILocation(line: 206, column: 5, scope: !71)
!124 = !DILocation(line: 206, scope: !71)
!125 = !DILocation(line: 208, column: 9, scope: !71)
!126 = !DILocation(line: 208, scope: !71)
!127 = !DILocation(line: 210, column: 20, scope: !71)
!128 = !DILocation(line: 212, column: 5, scope: !71)
!129 = !DILocation(line: 209, column: 24, scope: !71)
!130 = distinct !DISubprogram(name: "array_take_item", linkageName: "array_take_item", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134, !135}
!132 = !DILocalVariable(name: "raw", scope: !130, file: !1, line: 221, type: !27)
!133 = !DILocalVariable(name: "item_col", scope: !130, file: !1, line: 223, type: !27)
!134 = !DILocalVariable(name: "first_ch", scope: !130, file: !1, line: 224, type: !27)
!135 = !DILocalVariable(name: "tp", scope: !130, file: !1, line: 229, type: !27)
!136 = !DILocation(line: 221, column: 5, scope: !130)
!137 = !DILocation(line: 221, scope: !130)
!138 = !DILocation(line: 222, column: 20, scope: !130)
!139 = !DILocation(line: 223, column: 5, scope: !130)
!140 = !DILocation(line: 223, scope: !130)
!141 = !DILocation(line: 224, column: 5, scope: !130)
!142 = !DILocation(line: 224, scope: !130)
!143 = !DILocation(line: 242, column: 9, scope: !130)
!144 = !DILocation(line: 227, column: 13, scope: !130)
!145 = !DILocation(line: 229, column: 9, scope: !130)
!146 = !DILocation(line: 229, scope: !130)
!147 = !DILocation(line: 231, column: 13, scope: !130)
!148 = !DILocation(line: 237, column: 13, scope: !130)
!149 = !DILocation(line: 245, column: 9, scope: !130)
!150 = !DILocation(line: 247, column: 5, scope: !130)
!151 = distinct !DISubprogram(name: "parse_value", linkageName: "parse_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154, !155}
!153 = !DILocalVariable(name: "t", scope: !151, file: !1, line: 251, type: !27)
!154 = !DILocalVariable(name: "first", scope: !151, file: !1, line: 253, type: !27)
!155 = !DILocalVariable(name: "tp", scope: !151, file: !1, line: 255, type: !27)
!156 = !DILocation(line: 251, column: 5, scope: !151)
!157 = !DILocation(line: 251, scope: !151)
!158 = !DILocation(line: 252, column: 18, scope: !151)
!159 = !DILocation(line: 253, column: 5, scope: !151)
!160 = !DILocation(line: 253, scope: !151)
!161 = !DILocation(line: 255, column: 9, scope: !151)
!162 = !DILocation(line: 255, scope: !151)
!163 = !DILocation(line: 266, column: 9, scope: !151)
!164 = !DILocation(line: 257, column: 13, scope: !151)
!165 = !DILocation(line: 263, column: 13, scope: !151)
!166 = !DILocation(line: 272, column: 9, scope: !151)
!167 = !DILocation(line: 270, column: 29, scope: !151)
!168 = !DILocation(line: 275, column: 9, scope: !151)
!169 = !DILocation(line: 277, column: 22, scope: !151)
!170 = !DILocation(line: 278, column: 23, scope: !151)
!171 = !DILocation(line: 279, column: 5, scope: !151)
!172 = distinct !DISubprogram(name: "doc_find_index", linkageName: "doc_find_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174, !175, !176, !177}
!174 = !DILocalVariable(name: "keys", scope: !172, file: !1, line: 285, type: !27)
!175 = !DILocalVariable(name: "n", scope: !172, file: !1, line: 286, type: !27)
!176 = !DILocalVariable(name: "i", scope: !172, file: !1, line: 287, type: !27)
!177 = !DILocalVariable(name: "k", scope: !172, file: !1, line: 289, type: !27)
!178 = !DILocation(line: 285, column: 5, scope: !172)
!179 = !DILocation(line: 285, scope: !172)
!180 = !DILocation(line: 286, column: 5, scope: !172)
!181 = !DILocation(line: 286, scope: !172)
!182 = !DILocation(line: 287, column: 5, scope: !172)
!183 = !DILocation(line: 287, scope: !172)
!184 = !DILocation(line: 288, column: 5, scope: !172)
!185 = !DILocation(line: 289, column: 9, scope: !172)
!186 = !DILocation(line: 289, scope: !172)
!187 = !DILocation(line: 293, column: 5, scope: !172)
!188 = !DILocation(line: 290, column: 23, scope: !172)
!189 = !DILocation(line: 291, column: 11, scope: !172)
!190 = distinct !DISubprogram(name: "doc_add", linkageName: "doc_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!191 = !DILocation(line: 297, column: 40, scope: !190)
!192 = !DILocation(line: 300, column: 5, scope: !190)
!193 = distinct !DISubprogram(name: "set_err", linkageName: "set_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!194 = !DILocation(line: 304, column: 14, scope: !193)
!195 = !DILocation(line: 305, column: 13, scope: !193)
!196 = !DILocation(line: 306, column: 17, scope: !193)
!197 = !DILocation(line: 307, column: 5, scope: !193)
!198 = distinct !DISubprogram(name: "parse_inline_table", linkageName: "parse_inline_table", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202, !203, !204, !205, !206, !207, !208}
!200 = !DILocalVariable(name: "n", scope: !198, file: !1, line: 316, type: !27)
!201 = !DILocalVariable(name: "in_basic", scope: !198, file: !1, line: 318, type: !27)
!202 = !DILocalVariable(name: "in_literal", scope: !198, file: !1, line: 319, type: !27)
!203 = !DILocalVariable(name: "escape", scope: !198, file: !1, line: 320, type: !27)
!204 = !DILocalVariable(name: "array_depth", scope: !198, file: !1, line: 321, type: !27)
!205 = !DILocalVariable(name: "entry_start", scope: !198, file: !1, line: 322, type: !27)
!206 = !DILocalVariable(name: "i", scope: !198, file: !1, line: 323, type: !27)
!207 = !DILocalVariable(name: "ch", scope: !198, file: !1, line: 325, type: !27)
!208 = !DILocalVariable(name: "last", scope: !198, file: !1, line: 361, type: !27)
!209 = !DILocation(line: 316, column: 5, scope: !198)
!210 = !DILocation(line: 316, scope: !198)
!211 = !DILocation(line: 317, column: 38, scope: !198)
!212 = !DILocation(line: 318, column: 5, scope: !198)
!213 = !DILocation(line: 318, scope: !198)
!214 = !DILocation(line: 319, column: 5, scope: !198)
!215 = !DILocation(line: 319, scope: !198)
!216 = !DILocation(line: 320, column: 5, scope: !198)
!217 = !DILocation(line: 320, scope: !198)
!218 = !DILocation(line: 321, column: 5, scope: !198)
!219 = !DILocation(line: 321, scope: !198)
!220 = !DILocation(line: 322, column: 5, scope: !198)
!221 = !DILocation(line: 322, scope: !198)
!222 = !DILocation(line: 323, column: 5, scope: !198)
!223 = !DILocation(line: 323, scope: !198)
!224 = !DILocation(line: 324, column: 5, scope: !198)
!225 = !DILocation(line: 325, column: 9, scope: !198)
!226 = !DILocation(line: 325, scope: !198)
!227 = !DILocation(line: 356, column: 11, scope: !198)
!228 = !DILocation(line: 332, column: 26, scope: !198)
!229 = !DILocation(line: 352, column: 33, scope: !198)
!230 = !DILocation(line: 328, column: 24, scope: !198)
!231 = !DILocation(line: 330, column: 24, scope: !198)
!232 = !DILocation(line: 335, column: 38, scope: !198)
!233 = !DILocation(line: 338, column: 26, scope: !198)
!234 = !DILocation(line: 340, column: 28, scope: !198)
!235 = !DILocation(line: 342, column: 29, scope: !198)
!236 = !DILocation(line: 344, column: 50, scope: !198)
!237 = !DILocation(line: 346, column: 17, scope: !198)
!238 = !DILocation(line: 350, column: 25, scope: !198)
!239 = !DILocation(line: 358, column: 19, scope: !198)
!240 = !DILocation(line: 359, column: 21, scope: !198)
!241 = !DILocation(line: 360, column: 27, scope: !198)
!242 = !DILocation(line: 361, column: 5, scope: !198)
!243 = !DILocation(line: 361, scope: !198)
!244 = !DILocation(line: 362, column: 21, scope: !198)
!245 = !DILocation(line: 363, column: 5, scope: !198)
!246 = distinct !DISubprogram(name: "inline_entry", linkageName: "inline_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !247)
!247 = !{!248, !249, !250, !251, !252, !253, !254, !255}
!248 = !DILocalVariable(name: "entry", scope: !246, file: !1, line: 369, type: !27)
!249 = !DILocalVariable(name: "eq_pos", scope: !246, file: !1, line: 371, type: !27)
!250 = !DILocalVariable(name: "key_text", scope: !246, file: !1, line: 373, type: !27)
!251 = !DILocalVariable(name: "value_text", scope: !246, file: !1, line: 374, type: !27)
!252 = !DILocalVariable(name: "kp", scope: !246, file: !1, line: 381, type: !27)
!253 = !DILocalVariable(name: "kp_parts", scope: !246, file: !1, line: 388, type: !27)
!254 = !DILocalVariable(name: "full_key", scope: !246, file: !1, line: 389, type: !27)
!255 = !DILocalVariable(name: "vp", scope: !246, file: !1, line: 390, type: !27)
!256 = !DILocation(line: 369, column: 5, scope: !246)
!257 = !DILocation(line: 369, scope: !246)
!258 = !DILocation(line: 370, column: 22, scope: !246)
!259 = !DILocation(line: 371, column: 5, scope: !246)
!260 = !DILocation(line: 371, scope: !246)
!261 = !DILocation(line: 372, column: 21, scope: !246)
!262 = !DILocation(line: 373, column: 5, scope: !246)
!263 = !DILocation(line: 373, scope: !246)
!264 = !DILocation(line: 374, column: 5, scope: !246)
!265 = !DILocation(line: 374, scope: !246)
!266 = !DILocation(line: 376, column: 9, scope: !246)
!267 = !DILocation(line: 379, column: 9, scope: !246)
!268 = !DILocation(line: 381, column: 5, scope: !246)
!269 = !DILocation(line: 381, scope: !246)
!270 = !DILocation(line: 383, column: 9, scope: !246)
!271 = !DILocation(line: 388, column: 5, scope: !246)
!272 = !DILocation(line: 388, scope: !246)
!273 = !DILocation(line: 389, column: 5, scope: !246)
!274 = !DILocation(line: 389, scope: !246)
!275 = !DILocation(line: 390, column: 5, scope: !246)
!276 = !DILocation(line: 390, scope: !246)
!277 = !DILocation(line: 391, column: 20, scope: !246)
!278 = !DILocation(line: 393, column: 9, scope: !246)
!279 = !DILocation(line: 395, column: 5, scope: !246)
!280 = distinct !DISubprogram(name: "line_ok", linkageName: "line_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!281 = !DILocation(line: 407, column: 5, scope: !280)
!282 = distinct !DISubprogram(name: "line_err", linkageName: "line_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!283 = !DILocation(line: 409, column: 28, scope: !282)
!284 = distinct !DISubprogram(name: "doc_init", linkageName: "doc_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!285 = !DILocation(line: 412, column: 14, scope: !284)
!286 = !DILocation(line: 413, column: 14, scope: !284)
!287 = !DILocation(line: 414, column: 19, scope: !284)
!288 = !DILocation(line: 415, column: 20, scope: !284)
!289 = distinct !DISubprogram(name: "aot_seen_count", linkageName: "aot_seen_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !290)
!290 = !{!291, !292, !293}
!291 = !DILocalVariable(name: "count", scope: !289, file: !1, line: 419, type: !27)
!292 = !DILocalVariable(name: "i", scope: !289, file: !1, line: 420, type: !27)
!293 = !DILocalVariable(name: "existing", scope: !289, file: !1, line: 422, type: !27)
!294 = !DILocation(line: 419, column: 5, scope: !289)
!295 = !DILocation(line: 419, scope: !289)
!296 = !DILocation(line: 420, column: 5, scope: !289)
!297 = !DILocation(line: 420, scope: !289)
!298 = !DILocation(line: 421, column: 5, scope: !289)
!299 = !DILocation(line: 422, column: 9, scope: !289)
!300 = !DILocation(line: 422, scope: !289)
!301 = !DILocation(line: 426, column: 5, scope: !289)
!302 = !DILocation(line: 423, column: 37, scope: !289)
!303 = !DILocation(line: 424, column: 11, scope: !289)
!304 = distinct !DISubprogram(name: "aot_next_index", linkageName: "aot_next_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !305)
!305 = !{!306}
!306 = !DILocalVariable(name: "next", scope: !304, file: !1, line: 430, type: !27)
!307 = !DILocation(line: 430, column: 5, scope: !304)
!308 = !DILocation(line: 430, scope: !304)
!309 = !DILocation(line: 433, column: 5, scope: !304)
!310 = distinct !DISubprogram(name: "starts_with_prefix", linkageName: "starts_with_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !311)
!311 = !{!312}
!312 = !DILocalVariable(name: "i", scope: !310, file: !1, line: 438, type: !27)
!313 = !DILocation(line: 437, column: 36, scope: !310)
!314 = !DILocation(line: 438, column: 5, scope: !310)
!315 = !DILocation(line: 438, scope: !310)
!316 = !DILocation(line: 439, column: 5, scope: !310)
!317 = !DILocation(line: 443, column: 5, scope: !310)
!318 = !DILocation(line: 440, column: 35, scope: !310)
!319 = !DILocation(line: 441, column: 11, scope: !310)
!320 = distinct !DISubprogram(name: "is_aot_subsection", linkageName: "is_aot_subsection", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!321 = !DILocation(line: 447, column: 25, scope: !320)
!322 = !DILocation(line: 448, column: 52, scope: !320)
!323 = !DILocation(line: 449, column: 42, scope: !320)
!324 = !DILocation(line: 450, column: 5, scope: !320)
!325 = distinct !DISubprogram(name: "toml_parse_into", linkageName: "toml_parse_into", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327, !328, !329, !330, !331, !332, !333, !334, !335, !336}
!327 = !DILocalVariable(name: "current_section", scope: !325, file: !1, line: 455, type: !27)
!328 = !DILocalVariable(name: "current_aot_name", scope: !325, file: !1, line: 456, type: !27)
!329 = !DILocalVariable(name: "line_no", scope: !325, file: !1, line: 457, type: !27)
!330 = !DILocalVariable(name: "line_start", scope: !325, file: !1, line: 458, type: !27)
!331 = !DILocalVariable(name: "pos", scope: !325, file: !1, line: 459, type: !27)
!332 = !DILocalVariable(name: "n", scope: !325, file: !1, line: 460, type: !27)
!333 = !DILocalVariable(name: "at_eol", scope: !325, file: !1, line: 462, type: !27)
!334 = !DILocalVariable(name: "raw_line", scope: !325, file: !1, line: 469, type: !27)
!335 = !DILocalVariable(name: "stripped", scope: !325, file: !1, line: 470, type: !27)
!336 = !DILocalVariable(name: "lr", scope: !325, file: !1, line: 472, type: !27)
!337 = !DILocation(line: 455, column: 5, scope: !325)
!338 = !DILocation(line: 455, scope: !325)
!339 = !DILocation(line: 456, column: 5, scope: !325)
!340 = !DILocation(line: 456, scope: !325)
!341 = !DILocation(line: 457, column: 5, scope: !325)
!342 = !DILocation(line: 457, scope: !325)
!343 = !DILocation(line: 458, column: 5, scope: !325)
!344 = !DILocation(line: 458, scope: !325)
!345 = !DILocation(line: 459, column: 5, scope: !325)
!346 = !DILocation(line: 459, scope: !325)
!347 = !DILocation(line: 460, column: 5, scope: !325)
!348 = !DILocation(line: 460, scope: !325)
!349 = !DILocation(line: 461, column: 5, scope: !325)
!350 = !DILocation(line: 462, column: 9, scope: !325)
!351 = !DILocation(line: 462, scope: !325)
!352 = !DILocation(line: 482, column: 14, scope: !325)
!353 = !DILocation(line: 483, column: 13, scope: !325)
!354 = !DILocation(line: 484, column: 17, scope: !325)
!355 = !DILocation(line: 485, column: 5, scope: !325)
!356 = !DILocation(line: 464, column: 20, scope: !325)
!357 = !DILocation(line: 466, column: 20, scope: !325)
!358 = !DILocation(line: 469, column: 13, scope: !325)
!359 = !DILocation(line: 469, scope: !325)
!360 = !DILocation(line: 470, column: 13, scope: !325)
!361 = !DILocation(line: 470, scope: !325)
!362 = !DILocation(line: 478, column: 21, scope: !325)
!363 = !DILocation(line: 480, column: 13, scope: !325)
!364 = !DILocation(line: 472, column: 17, scope: !325)
!365 = !DILocation(line: 472, scope: !325)
!366 = !DILocation(line: 475, column: 34, scope: !325)
!367 = !DILocation(line: 477, column: 24, scope: !325)
!368 = !DILocation(line: 473, column: 32, scope: !325)
!369 = !DILocation(line: 474, column: 33, scope: !325)
!370 = distinct !DISubprogram(name: "parse_line", linkageName: "parse_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !371)
!371 = !{!372, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386, !387, !388}
!372 = !DILocalVariable(name: "fnw", scope: !370, file: !1, line: 490, type: !27)
!373 = !DILocalVariable(name: "inner_aot", scope: !370, file: !1, line: 498, type: !27)
!374 = !DILocalVariable(name: "kp_aot", scope: !370, file: !1, line: 499, type: !27)
!375 = !DILocalVariable(name: "kp_aot_parts", scope: !370, file: !1, line: 507, type: !27)
!376 = !DILocalVariable(name: "aot_name", scope: !370, file: !1, line: 508, type: !27)
!377 = !DILocalVariable(name: "aot_index", scope: !370, file: !1, line: 509, type: !27)
!378 = !DILocalVariable(name: "inner", scope: !370, file: !1, line: 517, type: !27)
!379 = !DILocalVariable(name: "kp", scope: !370, file: !1, line: 518, type: !27)
!380 = !DILocalVariable(name: "kp_parts", scope: !370, file: !1, line: 526, type: !27)
!381 = !DILocalVariable(name: "next_section", scope: !370, file: !1, line: 527, type: !27)
!382 = !DILocalVariable(name: "eq_pos", scope: !370, file: !1, line: 534, type: !27)
!383 = !DILocalVariable(name: "lhs", scope: !370, file: !1, line: 539, type: !27)
!384 = !DILocalVariable(name: "rhs", scope: !370, file: !1, line: 540, type: !27)
!385 = !DILocalVariable(name: "kp", scope: !370, file: !1, line: 549, type: !27)
!386 = !DILocalVariable(name: "kp_parts", scope: !370, file: !1, line: 557, type: !27)
!387 = !DILocalVariable(name: "full_key", scope: !370, file: !1, line: 558, type: !27)
!388 = !DILocalVariable(name: "vp", scope: !370, file: !1, line: 568, type: !27)
!389 = !DILocation(line: 490, column: 5, scope: !370)
!390 = !DILocation(line: 490, scope: !370)
!391 = !DILocation(line: 532, column: 9, scope: !370)
!392 = !DILocation(line: 534, column: 5, scope: !370)
!393 = !DILocation(line: 534, scope: !370)
!394 = !DILocation(line: 510, column: 17, scope: !370)
!395 = !DILocation(line: 496, column: 21, scope: !370)
!396 = !DILocation(line: 498, column: 17, scope: !370)
!397 = !DILocation(line: 498, scope: !370)
!398 = !DILocation(line: 499, column: 17, scope: !370)
!399 = !DILocation(line: 499, scope: !370)
!400 = !DILocation(line: 505, column: 21, scope: !370)
!401 = !DILocation(line: 507, column: 17, scope: !370)
!402 = !DILocation(line: 507, scope: !370)
!403 = !DILocation(line: 508, column: 17, scope: !370)
!404 = !DILocation(line: 508, scope: !370)
!405 = !DILocation(line: 509, column: 17, scope: !370)
!406 = !DILocation(line: 509, scope: !370)
!407 = !DILocation(line: 515, column: 13, scope: !370)
!408 = !DILocation(line: 517, column: 9, scope: !370)
!409 = !DILocation(line: 517, scope: !370)
!410 = !DILocation(line: 518, column: 9, scope: !370)
!411 = !DILocation(line: 518, scope: !370)
!412 = !DILocation(line: 524, column: 13, scope: !370)
!413 = !DILocation(line: 526, column: 9, scope: !370)
!414 = !DILocation(line: 526, scope: !370)
!415 = !DILocation(line: 527, column: 9, scope: !370)
!416 = !DILocation(line: 527, scope: !370)
!417 = !DILocation(line: 530, column: 13, scope: !370)
!418 = !DILocation(line: 537, column: 9, scope: !370)
!419 = !DILocation(line: 539, column: 5, scope: !370)
!420 = !DILocation(line: 539, scope: !370)
!421 = !DILocation(line: 540, column: 5, scope: !370)
!422 = !DILocation(line: 540, scope: !370)
!423 = !DILocation(line: 543, column: 9, scope: !370)
!424 = !DILocation(line: 547, column: 9, scope: !370)
!425 = !DILocation(line: 549, column: 5, scope: !370)
!426 = !DILocation(line: 549, scope: !370)
!427 = !DILocation(line: 555, column: 9, scope: !370)
!428 = !DILocation(line: 557, column: 5, scope: !370)
!429 = !DILocation(line: 557, scope: !370)
!430 = !DILocation(line: 558, column: 5, scope: !370)
!431 = !DILocation(line: 558, scope: !370)
!432 = !DILocation(line: 560, column: 18, scope: !370)
!433 = !DILocation(line: 566, column: 9, scope: !370)
!434 = !DILocation(line: 568, column: 5, scope: !370)
!435 = !DILocation(line: 568, scope: !370)
!436 = !DILocation(line: 564, column: 13, scope: !370)
!437 = !DILocation(line: 571, column: 9, scope: !370)
!438 = !DILocation(line: 575, column: 9, scope: !370)
!439 = !DILocation(line: 577, column: 5, scope: !370)
!440 = distinct !DISubprogram(name: "toml_doc_has_key", linkageName: "toml_doc_has_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!441 = !DILocation(line: 588, column: 5, scope: !440)
!442 = distinct !DISubprogram(name: "toml_doc_get_string", linkageName: "toml_doc_get_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !443)
!443 = !{!444, !445, !446}
!444 = !DILocalVariable(name: "idx", scope: !442, file: !1, line: 592, type: !27)
!445 = !DILocalVariable(name: "vals", scope: !442, file: !1, line: 594, type: !27)
!446 = !DILocalVariable(name: "v", scope: !442, file: !1, line: 595, type: !27)
!447 = !DILocation(line: 592, column: 5, scope: !442)
!448 = !DILocation(line: 592, scope: !442)
!449 = !DILocation(line: 593, column: 18, scope: !442)
!450 = !DILocation(line: 594, column: 5, scope: !442)
!451 = !DILocation(line: 594, scope: !442)
!452 = !DILocation(line: 595, column: 5, scope: !442)
!453 = !DILocation(line: 595, scope: !442)
!454 = !DILocation(line: 596, column: 22, scope: !442)
!455 = !DILocation(line: 597, column: 5, scope: !442)
!456 = distinct !DISubprogram(name: "toml_doc_get_int", linkageName: "toml_doc_get_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !457)
!457 = !{!458, !459, !460}
!458 = !DILocalVariable(name: "idx", scope: !456, file: !1, line: 601, type: !27)
!459 = !DILocalVariable(name: "vals", scope: !456, file: !1, line: 603, type: !27)
!460 = !DILocalVariable(name: "v", scope: !456, file: !1, line: 604, type: !27)
!461 = !DILocation(line: 601, column: 5, scope: !456)
!462 = !DILocation(line: 601, scope: !456)
!463 = !DILocation(line: 602, column: 18, scope: !456)
!464 = !DILocation(line: 603, column: 5, scope: !456)
!465 = !DILocation(line: 603, scope: !456)
!466 = !DILocation(line: 604, column: 5, scope: !456)
!467 = !DILocation(line: 604, scope: !456)
!468 = !DILocation(line: 605, column: 22, scope: !456)
!469 = !DILocation(line: 606, column: 5, scope: !456)
!470 = distinct !DISubprogram(name: "toml_doc_get_bool", linkageName: "toml_doc_get_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !471)
!471 = !{!472, !473, !474}
!472 = !DILocalVariable(name: "idx", scope: !470, file: !1, line: 610, type: !27)
!473 = !DILocalVariable(name: "vals", scope: !470, file: !1, line: 612, type: !27)
!474 = !DILocalVariable(name: "v", scope: !470, file: !1, line: 613, type: !27)
!475 = !DILocation(line: 610, column: 5, scope: !470)
!476 = !DILocation(line: 610, scope: !470)
!477 = !DILocation(line: 611, column: 18, scope: !470)
!478 = !DILocation(line: 612, column: 5, scope: !470)
!479 = !DILocation(line: 612, scope: !470)
!480 = !DILocation(line: 613, column: 5, scope: !470)
!481 = !DILocation(line: 613, scope: !470)
!482 = !DILocation(line: 614, column: 22, scope: !470)
!483 = !DILocation(line: 615, column: 5, scope: !470)
!484 = distinct !DISubprogram(name: "toml_doc_get_string_array", linkageName: "toml_doc_get_string_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !485)
!485 = !{!486, !487, !488}
!486 = !DILocalVariable(name: "idx", scope: !484, file: !1, line: 619, type: !27)
!487 = !DILocalVariable(name: "vals", scope: !484, file: !1, line: 621, type: !27)
!488 = !DILocalVariable(name: "v", scope: !484, file: !1, line: 622, type: !27)
!489 = !DILocation(line: 619, column: 5, scope: !484)
!490 = !DILocation(line: 619, scope: !484)
!491 = !DILocation(line: 620, column: 18, scope: !484)
!492 = !DILocation(line: 621, column: 5, scope: !484)
!493 = !DILocation(line: 621, scope: !484)
!494 = !DILocation(line: 622, column: 5, scope: !484)
!495 = !DILocation(line: 622, scope: !484)
!496 = !DILocation(line: 623, column: 22, scope: !484)
!497 = !DILocation(line: 624, column: 5, scope: !484)
!498 = distinct !DISubprogram(name: "toml_doc_keys", linkageName: "toml_doc_keys", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!499 = !DILocation(line: 628, column: 5, scope: !498)
!500 = distinct !DISubprogram(name: "toml_doc_keys_in_section", linkageName: "toml_doc_keys_in_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !501)
!501 = !{!502, !503, !504, !505, !506, !507, !508, !509}
!502 = !DILocalVariable(name: "out", scope: !500, file: !1, line: 632, type: !27)
!503 = !DILocalVariable(name: "keys", scope: !500, file: !1, line: 633, type: !27)
!504 = !DILocalVariable(name: "n", scope: !500, file: !1, line: 634, type: !27)
!505 = !DILocalVariable(name: "prefix", scope: !500, file: !1, line: 635, type: !27)
!506 = !DILocalVariable(name: "plen", scope: !500, file: !1, line: 639, type: !27)
!507 = !DILocalVariable(name: "i", scope: !500, file: !1, line: 640, type: !27)
!508 = !DILocalVariable(name: "k", scope: !500, file: !1, line: 642, type: !27)
!509 = !DILocalVariable(name: "head", scope: !500, file: !1, line: 646, type: !27)
!510 = !DILocation(line: 632, column: 5, scope: !500)
!511 = !DILocation(line: 632, scope: !500)
!512 = !DILocation(line: 633, column: 5, scope: !500)
!513 = !DILocation(line: 633, scope: !500)
!514 = !DILocation(line: 634, column: 5, scope: !500)
!515 = !DILocation(line: 634, scope: !500)
!516 = !DILocation(line: 635, column: 5, scope: !500)
!517 = !DILocation(line: 635, scope: !500)
!518 = !DILocation(line: 637, column: 16, scope: !500)
!519 = !DILocation(line: 639, column: 5, scope: !500)
!520 = !DILocation(line: 639, scope: !500)
!521 = !DILocation(line: 640, column: 5, scope: !500)
!522 = !DILocation(line: 640, scope: !500)
!523 = !DILocation(line: 641, column: 5, scope: !500)
!524 = !DILocation(line: 642, column: 9, scope: !500)
!525 = !DILocation(line: 642, scope: !500)
!526 = !DILocation(line: 651, column: 5, scope: !500)
!527 = !DILocation(line: 646, column: 13, scope: !500)
!528 = !DILocation(line: 649, column: 11, scope: !500)
!529 = !DILocation(line: 646, scope: !500)
!530 = distinct !DISubprogram(name: "toml_doc_aot_count", linkageName: "toml_doc_aot_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !531)
!531 = !{!532, !533, !534, !535}
!532 = !DILocalVariable(name: "max_count", scope: !530, file: !1, line: 655, type: !27)
!533 = !DILocalVariable(name: "i", scope: !530, file: !1, line: 656, type: !27)
!534 = !DILocalVariable(name: "existing", scope: !530, file: !1, line: 658, type: !27)
!535 = !DILocalVariable(name: "count", scope: !530, file: !1, line: 660, type: !27)
!536 = !DILocation(line: 655, column: 5, scope: !530)
!537 = !DILocation(line: 655, scope: !530)
!538 = !DILocation(line: 656, column: 5, scope: !530)
!539 = !DILocation(line: 656, scope: !530)
!540 = !DILocation(line: 657, column: 5, scope: !530)
!541 = !DILocation(line: 658, column: 9, scope: !530)
!542 = !DILocation(line: 658, scope: !530)
!543 = !DILocation(line: 665, column: 5, scope: !530)
!544 = !DILocation(line: 660, column: 13, scope: !530)
!545 = !DILocation(line: 660, scope: !530)
!546 = !DILocation(line: 661, column: 46, scope: !530)
!547 = !DILocation(line: 663, column: 11, scope: !530)
!548 = distinct !DISubprogram(name: "toml_doc_aot_key", linkageName: "toml_doc_aot_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!549 = !DILocation(line: 669, column: 5, scope: !548)
!550 = distinct !DISubprogram(name: "toml_doc_aot_get_string", linkageName: "toml_doc_aot_get_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!551 = !DILocation(line: 673, column: 5, scope: !550)
!552 = distinct !DISubprogram(name: "toml_doc_aot_get_int", linkageName: "toml_doc_aot_get_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!553 = !DILocation(line: 677, column: 5, scope: !552)
!554 = distinct !DISubprogram(name: "toml_doc_aot_get_bool", linkageName: "toml_doc_aot_get_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!555 = !DILocation(line: 681, column: 5, scope: !554)
!556 = distinct !DISubprogram(name: "toml_doc_aot_get_string_array", linkageName: "toml_doc_aot_get_string_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!557 = !DILocation(line: 685, column: 5, scope: !556)
