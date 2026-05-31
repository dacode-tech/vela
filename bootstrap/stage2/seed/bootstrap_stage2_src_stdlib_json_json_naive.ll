; ModuleID = 'bootstrap/stage2/src/stdlib/json/json_naive.vl'
source_filename = "bootstrap/stage2/src/stdlib/json/json_naive.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@JSON_MAX_DEPTH = constant i64 128
@JSON_MAX_STEPS = constant i64 200000
@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"step limit exceeded\00" }>
@.vstr.7 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.8 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZ\00" }>
@.vstr.9 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"abcdefghijklmnopqrstuvwxyz\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"!\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"#\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"$\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"+\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c";\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"^\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"`\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.42 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"maximum JSON nesting depth exceeded\00" }>
@.vstr.43 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"unexpected end in unicode escape\00" }>
@.vstr.44 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"invalid unicode escape\00" }>
@.vstr.45 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"missing low surrogate\00" }>
@.vstr.46 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"missing low surrogate\00" }>
@.vstr.47 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"invalid low surrogate\00" }>
@.vstr.48 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"invalid low surrogate\00" }>
@.vstr.49 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"unexpected low surrogate\00" }>
@.vstr.50 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"invalid control character\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.52 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"expected string\00" }>
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"unterminated string\00" }>
@.vstr.55 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"unterminated escape\00" }>
@.vstr.56 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"invalid escape sequence\00" }>
@.vstr.57 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"unescaped control character\00" }>
@.vstr.58 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"unexpected end in number\00" }>
@.vstr.59 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"expected digit in number\00" }>
@.vstr.60 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"leading zero in number\00" }>
@.vstr.61 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"integer exceeds i64 range\00" }>
@.vstr.62 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"expected digit after decimal point\00" }>
@.vstr.63 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"expected exponent digits\00" }>
@.vstr.64 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.65 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"invalid literal\00" }>
@.vstr.66 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.67 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"invalid literal\00" }>
@.vstr.68 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.69 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"invalid literal\00" }>
@.vstr.70 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"expected literal\00" }>
@.vstr.71 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected object key\00" }>
@.vstr.72 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected key separator\00" }>
@.vstr.73 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"duplicate key: \00" }>
@.vstr.74 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected object separator\00" }>
@.vstr.75 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"trailing comma in object\00" }>
@.vstr.76 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"expected array separator\00" }>
@.vstr.77 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"trailing comma in array\00" }>
@.vstr.78 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected JSON value\00" }>
@.vstr.79 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"unexpected byte \00" }>
@.vstr.80 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"trailing characters after JSON value\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @fmt_newline_str()

declare i64 @fmt_cr_str()

declare i64 @fmt_tab_str()

declare i64 @fmt_backslash_str()

declare i64 @fmt_fslash_str()

declare i64 @fmt_dquote_str()

declare i64 @fmt_backspace_str()

declare i64 @fmt_formfeed_str()

declare i64 @jv_null()

declare i64 @jv_bool(i64)

declare i64 @jv_int(i64)

declare i64 @jv_float(i64)

declare i64 @jv_string(i64)

declare i64 @jv_array(i64)

declare i64 @jv_object(i64)

declare i64 @json_error_new(i64, i64, i64, i64)

declare i64 @json_object_new()

declare i64 @json_object_set(i64, i64, i64)

declare i64 @json_object_has(i64, i64)

declare i64 @json_array_new()

declare i64 @json_array_push(i64, i64)

define i64 @JsonParseResult.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @JsonParseResult.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParseResult.__field_get_has_error(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %has_error = load i64, ptr %f.ptr, align 8
  ret i64 %has_error
}

define i64 @JsonParseResult.__field_set_has_error(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParseResult.__field_get_error(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error = load i64, ptr %f.ptr, align 8
  ret i64 %error
}

define i64 @JsonParseResult.__field_set_error(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParseResult.__field_get_objects(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %objects = load i64, ptr %f.ptr, align 8
  ret i64 %objects
}

define i64 @JsonParseResult.__field_set_objects(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParseResult.__field_get_arrays(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %arrays = load i64, ptr %f.ptr, align 8
  ret i64 %arrays
}

define i64 @JsonParseResult.__field_set_arrays(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_input(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %input = load i64, ptr %f.ptr, align 8
  ret i64 %input
}

define i64 @JsonParser.__field_set_input(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_input_len(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %input_len = load i64, ptr %f.ptr, align 8
  ret i64 %input_len
}

define i64 @JsonParser.__field_set_input_len(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @JsonParser.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @JsonParser.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_column(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %column = load i64, ptr %f.ptr, align 8
  ret i64 %column
}

define i64 @JsonParser.__field_set_column(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %depth = load i64, ptr %f.ptr, align 8
  ret i64 %depth
}

define i64 @JsonParser.__field_set_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_steps(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %steps = load i64, ptr %f.ptr, align 8
  ret i64 %steps
}

define i64 @JsonParser.__field_set_steps(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_has_error(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %has_error = load i64, ptr %f.ptr, align 8
  ret i64 %has_error
}

define i64 @JsonParser.__field_set_has_error(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_error(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %error = load i64, ptr %f.ptr, align 8
  ret i64 %error
}

define i64 @JsonParser.__field_set_error(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_objects(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %objects = load i64, ptr %f.ptr, align 8
  ret i64 %objects
}

define i64 @JsonParser.__field_set_objects(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_arrays(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %arrays = load i64, ptr %f.ptr, align 8
  ret i64 %arrays
}

define i64 @JsonParser.__field_set_arrays(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedValue.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ParsedValue.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedValue.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @ParsedValue.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedString.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ParsedString.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedString.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @ParsedString.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedInt.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ParsedInt.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedInt.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @ParsedInt.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @json_naive_scat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @json_naive_i64_to_str(i64 %0) !dbg !10 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5, !tbaa !6
  %eq = icmp eq i64 %val1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !19
  %val2 = load i64, ptr %val, align 8, !dbg !19, !tbaa !6
  store i64 %val2, ptr %n, align 8, !dbg !19, !tbaa !6
    #dbg_declare(ptr %n, !12, !DIExpression(), !20)
  %n3 = load i64, ptr %n, align 8, !dbg !19, !tbaa !6
  %lt = icmp slt i64 %n3, 0, !dbg !19
  %lt.i64 = zext i1 %lt to i64, !dbg !19
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !19
  br i1 %cond4, label %then5, label %else6, !dbg !19

then5:                                            ; preds = %merge
  %n8 = load i64, ptr %n, align 8, !dbg !21, !tbaa !6
  %sub = sub i64 0, %n8, !dbg !21
  store i64 %sub, ptr %n, align 8, !dbg !21, !tbaa !6
  br label %merge7, !dbg !21

else6:                                            ; preds = %merge
  br label %merge7, !dbg !21

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !21
  %digits = alloca i64, align 8, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !22
    #dbg_declare(ptr %digits, !14, !DIExpression(), !23)
  %buf = alloca i64, align 8, !dbg !24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !24, !tbaa !6
    #dbg_declare(ptr %buf, !15, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !26, !tbaa !6
  %gt = icmp sgt i64 %n9, 0, !dbg !26
  %gt.i64 = zext i1 %gt to i64, !dbg !26
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !26
  br i1 %cond10, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !27, !tbaa !6
  %rem = srem i64 %n11, 10, !dbg !27
  %d = alloca i64, align 8, !dbg !27
  store i64 %rem, ptr %d, align 8, !dbg !27
    #dbg_declare(ptr %d, !16, !DIExpression(), !28)
  %add = add i64 %rem, 1, !dbg !29
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !29
  %ch = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %ch, align 8, !dbg !29
    #dbg_declare(ptr %ch, !17, !DIExpression(), !30)
  %buf12 = load i64, ptr %buf, align 8, !dbg !31, !tbaa !6
  %call13 = call i64 @json_naive_scat(i64 %call, i64 %buf12), !dbg !31
  store i64 %call13, ptr %buf, align 8, !dbg !31, !tbaa !6
  %n14 = load i64, ptr %n, align 8, !dbg !32, !tbaa !6
  %div = sdiv i64 %n14, 10, !dbg !32
  store i64 %div, ptr %n, align 8, !dbg !32, !tbaa !6
  br label %while.cond, !dbg !32

while.end:                                        ; preds = %while.cond
  %val15 = load i64, ptr %val, align 8, !dbg !32, !tbaa !6
  %lt16 = icmp slt i64 %val15, 0, !dbg !32
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !32
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !32
  br i1 %cond18, label %then19, label %else20, !dbg !32

then19:                                           ; preds = %while.end
  %buf22 = load i64, ptr %buf, align 8, !dbg !33, !tbaa !6
  %call23 = call i64 @json_naive_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %buf22), !dbg !33
  ret i64 %call23, !dbg !33

else20:                                           ; preds = %while.end
  br label %merge21, !dbg !33

merge21:                                          ; preds = %else20
  %buf24 = load i64, ptr %buf, align 8, !dbg !34, !tbaa !6
  ret i64 %buf24, !dbg !34
}

declare i64 @slice(i64, i64, i64)

define internal i64 @json_naive_default_error() !dbg !35 {
entry:
  %call = call i64 @json_error_new(i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 0, i64 0), !dbg !36
  ret i64 %call, !dbg !36
}

define internal i64 @parsed_value_ok(i64 %0) !dbg !37 {
entry:
  %value = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %value, align 8, !dbg !36
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %value1 = load i64, ptr %value, align 8, !dbg !38, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 %value1, ptr %field, align 8, !dbg !38
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 1, ptr %field2, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  ret i64 %struct.i64, !dbg !38
}

declare noalias ptr @malloc(i32)

define internal i64 @parsed_value_err() !dbg !39 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %call = call i64 @jv_null(), !dbg !40
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !40
  store i64 %call, ptr %field, align 8, !dbg !40
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !40
  store i64 0, ptr %field1, align 8, !dbg !40
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !40
  ret i64 %struct.i64, !dbg !40
}

define internal i64 @parsed_string_ok(i64 %0) !dbg !41 {
entry:
  %value = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %value, align 8, !dbg !40
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %value1 = load i64, ptr %value, align 8, !dbg !42, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !42
  store i64 %value1, ptr %field, align 8, !dbg !42
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !42
  store i64 1, ptr %field2, align 8, !dbg !42
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !42
  ret i64 %struct.i64, !dbg !42
}

define internal i64 @parsed_string_err() !dbg !43 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !44
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !44
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !44
  store i64 0, ptr %field1, align 8, !dbg !44
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !44
  ret i64 %struct.i64, !dbg !44
}

define internal i64 @parsed_int_ok(i64 %0) !dbg !45 {
entry:
  %value = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %value, align 8, !dbg !44
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !46
  %value1 = load i64, ptr %value, align 8, !dbg !46, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !46
  store i64 %value1, ptr %field, align 8, !dbg !46
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !46
  store i64 1, ptr %field2, align 8, !dbg !46
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !46
  ret i64 %struct.i64, !dbg !46
}

define internal i64 @parsed_int_err() !dbg !47 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !48
  store i64 0, ptr %field, align 8, !dbg !48
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !48
  store i64 0, ptr %field1, align 8, !dbg !48
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !48
  ret i64 %struct.i64, !dbg !48
}

define internal i64 @parser_new(i64 %0) !dbg !49 {
entry:
  %input = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %input, align 8, !dbg !48
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !50
  %input1 = load i64, ptr %input, align 8, !dbg !50, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !50
  store i64 %input1, ptr %field, align 8, !dbg !50
  %input2 = load i64, ptr %input, align 8, !dbg !50, !tbaa !6
  %call = call i64 @len(i64 %input2), !dbg !50
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !50
  store i64 %call, ptr %field3, align 8, !dbg !50
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !50
  store i64 0, ptr %field4, align 8, !dbg !50
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !50
  store i64 1, ptr %field5, align 8, !dbg !50
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !50
  store i64 1, ptr %field6, align 8, !dbg !50
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !50
  store i64 0, ptr %field7, align 8, !dbg !50
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !50
  store i64 0, ptr %field8, align 8, !dbg !50
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !50
  store i64 0, ptr %field9, align 8, !dbg !50
  %call10 = call i64 @json_naive_default_error(), !dbg !50
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !50
  store i64 %call10, ptr %field11, align 8, !dbg !50
  %call12 = call i64 @List.new(), !dbg !50
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !50
  store i64 %call12, ptr %field13, align 8, !dbg !50
  %call14 = call i64 @List.new(), !dbg !50
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !50
  store i64 %call14, ptr %field15, align 8, !dbg !50
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !50
  ret i64 %struct.i64, !dbg !50
}

declare i64 @len(i64)

declare i64 @List.new()

define internal i64 @parser_result(i64 %0, i64 %1) !dbg !51 {
entry:
  %p = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %p, align 8, !dbg !50
  %value = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %value, align 8, !dbg !50
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %value1 = load i64, ptr %value, align 8, !dbg !52, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 %value1, ptr %field, align 8, !dbg !52
  %p2 = load i64, ptr %p, align 8, !dbg !52, !tbaa !6
  %s.ptr = inttoptr i64 %p2 to ptr, !dbg !52
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !52
  %has_error = load i64, ptr %field3, align 8, !dbg !52
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 %has_error, ptr %field4, align 8, !dbg !52
  %p5 = load i64, ptr %p, align 8, !dbg !52, !tbaa !6
  %s.ptr6 = inttoptr i64 %p5 to ptr, !dbg !52
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 8, !dbg !52
  %error = load i64, ptr %field7, align 8, !dbg !52
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !52
  store i64 %error, ptr %field8, align 8, !dbg !52
  %p9 = load i64, ptr %p, align 8, !dbg !52, !tbaa !6
  %s.ptr10 = inttoptr i64 %p9 to ptr, !dbg !52
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 9, !dbg !52
  %objects = load i64, ptr %field11, align 8, !dbg !52
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !52
  store i64 %objects, ptr %field12, align 8, !dbg !52
  %p13 = load i64, ptr %p, align 8, !dbg !52, !tbaa !6
  %s.ptr14 = inttoptr i64 %p13 to ptr, !dbg !52
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 10, !dbg !52
  %arrays = load i64, ptr %field15, align 8, !dbg !52
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !52
  store i64 %arrays, ptr %field16, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  ret i64 %struct.i64, !dbg !52
}

define internal i64 @parser_fail_at(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !53 {
entry:
  %p = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %p, align 8, !dbg !52
  %kind = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %kind, align 8, !dbg !52
  %message = alloca i64, align 8, !dbg !52
  store i64 %2, ptr %message, align 8, !dbg !52
  %line = alloca i64, align 8, !dbg !52
  store i64 %3, ptr %line, align 8, !dbg !52
  %column = alloca i64, align 8, !dbg !52
  store i64 %4, ptr %column, align 8, !dbg !52
  %p1 = load i64, ptr %p, align 8, !dbg !52, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !52
  %has_error = load i64, ptr %field, align 8, !dbg !52
  %cond = trunc i64 %has_error to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i64 0, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %p2 = load i64, ptr %p, align 8, !dbg !55, !tbaa !6
  %s.ptr3 = inttoptr i64 %p2 to ptr, !dbg !55
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 7, !dbg !55
  store i64 1, ptr %field4, align 8, !dbg !55
  %kind5 = load i64, ptr %kind, align 8, !dbg !56, !tbaa !6
  %message6 = load i64, ptr %message, align 8, !dbg !56, !tbaa !6
  %line7 = load i64, ptr %line, align 8, !dbg !56, !tbaa !6
  %column8 = load i64, ptr %column, align 8, !dbg !56, !tbaa !6
  %call = call i64 @json_error_new(i64 %kind5, i64 %message6, i64 %line7, i64 %column8), !dbg !56
  %p9 = load i64, ptr %p, align 8, !dbg !56, !tbaa !6
  %s.ptr10 = inttoptr i64 %p9 to ptr, !dbg !56
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 8, !dbg !56
  store i64 %call, ptr %field11, align 8, !dbg !56
  ret i64 %call, !dbg !56
}

define internal i64 @parser_fail(i64 %0, i64 %1, i64 %2) !dbg !57 {
entry:
  %p = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %p, align 8, !dbg !56
  %kind = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %kind, align 8, !dbg !56
  %message = alloca i64, align 8, !dbg !56
  store i64 %2, ptr %message, align 8, !dbg !56
  %p1 = load i64, ptr %p, align 8, !dbg !56, !tbaa !6
  %kind2 = load i64, ptr %kind, align 8, !dbg !56, !tbaa !6
  %message3 = load i64, ptr %message, align 8, !dbg !56, !tbaa !6
  %p4 = load i64, ptr %p, align 8, !dbg !56, !tbaa !6
  %s.ptr = inttoptr i64 %p4 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !56
  %line = load i64, ptr %field, align 8, !dbg !56
  %p5 = load i64, ptr %p, align 8, !dbg !56, !tbaa !6
  %s.ptr6 = inttoptr i64 %p5 to ptr, !dbg !56
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !56
  %column = load i64, ptr %field7, align 8, !dbg !56
  %call = call i64 @parser_fail_at(i64 %p1, i64 %kind2, i64 %message3, i64 %line, i64 %column), !dbg !56
  ret i64 %call, !dbg !56
}

define internal i64 @parser_is_whitespace(i64 %0) !dbg !58 {
entry:
  %ch = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %ch, align 8, !dbg !56
  %ch1 = load i64, ptr %ch, align 8, !dbg !56, !tbaa !6
  %eq = icmp eq i64 %ch1, 32, !dbg !56
  %eq.i64 = zext i1 %eq to i64, !dbg !56
  %cond = trunc i64 %eq.i64 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  ret i64 1, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !59, !tbaa !6
  %eq3 = icmp eq i64 %ch2, 9, !dbg !59
  %eq.i644 = zext i1 %eq3 to i64, !dbg !59
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !59
  br i1 %cond5, label %then6, label %else7, !dbg !59

then6:                                            ; preds = %merge
  ret i64 1, !dbg !60

else7:                                            ; preds = %merge
  br label %merge8, !dbg !60

merge8:                                           ; preds = %else7
  %ch9 = load i64, ptr %ch, align 8, !dbg !60, !tbaa !6
  %eq10 = icmp eq i64 %ch9, 10, !dbg !60
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !60
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !60
  br i1 %cond12, label %then13, label %else14, !dbg !60

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !61

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !61

merge15:                                          ; preds = %else14
  %ch16 = load i64, ptr %ch, align 8, !dbg !61, !tbaa !6
  %eq17 = icmp eq i64 %ch16, 13, !dbg !61
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !61
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !61
  br i1 %cond19, label %then20, label %else21, !dbg !61

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !62

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !62

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !63
}

define internal i64 @parser_is_digit(i64 %0) !dbg !64 {
entry:
  %ch = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %ch, align 8, !dbg !63
  %ch1 = load i64, ptr %ch, align 8, !dbg !63, !tbaa !6
  %ge = icmp sge i64 %ch1, 48, !dbg !63
  %ge.i64 = zext i1 %ge to i64, !dbg !63
  %cond = trunc i64 %ge.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !63, !tbaa !6
  %le = icmp sle i64 %ch2, 57, !dbg !63
  %le.i64 = zext i1 %le to i64, !dbg !63
  %cond3 = trunc i64 %le.i64 to i1, !dbg !63
  br i1 %cond3, label %then4, label %else5, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !65
  ret i64 0, !dbg !66

then4:                                            ; preds = %then
  ret i64 1, !dbg !65

else5:                                            ; preds = %then
  br label %merge6, !dbg !65

merge6:                                           ; preds = %else5
  br label %merge, !dbg !65
}

define internal i64 @parser_is_hex_digit(i64 %0) !dbg !67 {
entry:
  %ch = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %ch, align 8, !dbg !66
  %ch1 = load i64, ptr %ch, align 8, !dbg !66, !tbaa !6
  %call = call i64 @parser_is_digit(i64 %ch1), !dbg !66
  %cond = trunc i64 %call to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret i64 1, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !68, !tbaa !6
  %ge = icmp sge i64 %ch2, 65, !dbg !68
  %ge.i64 = zext i1 %ge to i64, !dbg !68
  %cond3 = trunc i64 %ge.i64 to i1, !dbg !68
  br i1 %cond3, label %then4, label %else5, !dbg !68

then4:                                            ; preds = %merge
  %ch7 = load i64, ptr %ch, align 8, !dbg !68, !tbaa !6
  %le = icmp sle i64 %ch7, 70, !dbg !68
  %le.i64 = zext i1 %le to i64, !dbg !68
  %cond8 = trunc i64 %le.i64 to i1, !dbg !68
  br i1 %cond8, label %then9, label %else10, !dbg !68

else5:                                            ; preds = %merge
  br label %merge6, !dbg !69

merge6:                                           ; preds = %else5, %merge11
  %ifval = phi i64 [ 0, %merge11 ], [ 0, %else5 ], !dbg !69
  %ch12 = load i64, ptr %ch, align 8, !dbg !69, !tbaa !6
  %ge13 = icmp sge i64 %ch12, 97, !dbg !69
  %ge.i6414 = zext i1 %ge13 to i64, !dbg !69
  %cond15 = trunc i64 %ge.i6414 to i1, !dbg !69
  br i1 %cond15, label %then16, label %else17, !dbg !69

then9:                                            ; preds = %then4
  ret i64 1, !dbg !69

else10:                                           ; preds = %then4
  br label %merge11, !dbg !69

merge11:                                          ; preds = %else10
  br label %merge6, !dbg !69

then16:                                           ; preds = %merge6
  %ch19 = load i64, ptr %ch, align 8, !dbg !69, !tbaa !6
  %le20 = icmp sle i64 %ch19, 102, !dbg !69
  %le.i6421 = zext i1 %le20 to i64, !dbg !69
  %cond22 = trunc i64 %le.i6421 to i1, !dbg !69
  br i1 %cond22, label %then23, label %else24, !dbg !69

else17:                                           ; preds = %merge6
  br label %merge18, !dbg !70

merge18:                                          ; preds = %else17, %merge25
  %ifval26 = phi i64 [ 0, %merge25 ], [ 0, %else17 ], !dbg !70
  ret i64 0, !dbg !71

then23:                                           ; preds = %then16
  ret i64 1, !dbg !70

else24:                                           ; preds = %then16
  br label %merge25, !dbg !70

merge25:                                          ; preds = %else24
  br label %merge18, !dbg !70
}

define internal i64 @parser_hex_value(i64 %0) !dbg !72 {
entry:
  %ch = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %ch, align 8, !dbg !71
  %ch1 = load i64, ptr %ch, align 8, !dbg !71, !tbaa !6
  %ge = icmp sge i64 %ch1, 48, !dbg !71
  %ge.i64 = zext i1 %ge to i64, !dbg !71
  %cond = trunc i64 %ge.i64 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

then:                                             ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !71, !tbaa !6
  %le = icmp sle i64 %ch2, 57, !dbg !71
  %le.i64 = zext i1 %le to i64, !dbg !71
  %cond3 = trunc i64 %le.i64 to i1, !dbg !71
  br i1 %cond3, label %then4, label %else5, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !73
  %ch8 = load i64, ptr %ch, align 8, !dbg !73, !tbaa !6
  %ge9 = icmp sge i64 %ch8, 65, !dbg !73
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !73
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !73
  br i1 %cond11, label %then12, label %else13, !dbg !73

then4:                                            ; preds = %then
  %ch7 = load i64, ptr %ch, align 8, !dbg !73, !tbaa !6
  %sub = sub i64 %ch7, 48, !dbg !73
  ret i64 %sub, !dbg !73

else5:                                            ; preds = %then
  br label %merge6, !dbg !73

merge6:                                           ; preds = %else5
  br label %merge, !dbg !73

then12:                                           ; preds = %merge
  %ch15 = load i64, ptr %ch, align 8, !dbg !73, !tbaa !6
  %le16 = icmp sle i64 %ch15, 70, !dbg !73
  %le.i6417 = zext i1 %le16 to i64, !dbg !73
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !73
  br i1 %cond18, label %then19, label %else20, !dbg !73

else13:                                           ; preds = %merge
  br label %merge14, !dbg !74

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !74
  %ch25 = load i64, ptr %ch, align 8, !dbg !74, !tbaa !6
  %ge26 = icmp sge i64 %ch25, 97, !dbg !74
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !74
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !74
  br i1 %cond28, label %then29, label %else30, !dbg !74

then19:                                           ; preds = %then12
  %ch22 = load i64, ptr %ch, align 8, !dbg !74, !tbaa !6
  %sub23 = sub i64 %ch22, 65, !dbg !74
  %add = add i64 %sub23, 10, !dbg !74
  ret i64 %add, !dbg !74

else20:                                           ; preds = %then12
  br label %merge21, !dbg !74

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !74

then29:                                           ; preds = %merge14
  %ch32 = load i64, ptr %ch, align 8, !dbg !74, !tbaa !6
  %le33 = icmp sle i64 %ch32, 102, !dbg !74
  %le.i6434 = zext i1 %le33 to i64, !dbg !74
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !74
  br i1 %cond35, label %then36, label %else37, !dbg !74

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !75

merge31:                                          ; preds = %else30, %merge38
  %ifval42 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !75
  ret i64 -1, !dbg !76

then36:                                           ; preds = %then29
  %ch39 = load i64, ptr %ch, align 8, !dbg !75, !tbaa !6
  %sub40 = sub i64 %ch39, 97, !dbg !75
  %add41 = add i64 %sub40, 10, !dbg !75
  ret i64 %add41, !dbg !75

else37:                                           ; preds = %then29
  br label %merge38, !dbg !75

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !75
}

define internal i64 @parser_peek(i64 %0) !dbg !77 {
entry:
  %p = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %p, align 8, !dbg !76
  %p1 = load i64, ptr %p, align 8, !dbg !76, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !76
  %pos = load i64, ptr %field, align 8, !dbg !76
  %p2 = load i64, ptr %p, align 8, !dbg !76, !tbaa !6
  %s.ptr3 = inttoptr i64 %p2 to ptr, !dbg !76
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !76
  %input_len = load i64, ptr %field4, align 8, !dbg !76
  %ge = icmp sge i64 %pos, %input_len, !dbg !76
  %ge.i64 = zext i1 %ge to i64, !dbg !76
  %cond = trunc i64 %ge.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 -1, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %p5 = load i64, ptr %p, align 8, !dbg !79, !tbaa !6
  %s.ptr6 = inttoptr i64 %p5 to ptr, !dbg !79
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !79
  %input = load i64, ptr %field7, align 8, !dbg !79
  %p8 = load i64, ptr %p, align 8, !dbg !79, !tbaa !6
  %s.ptr9 = inttoptr i64 %p8 to ptr, !dbg !79
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !79
  %pos11 = load i64, ptr %field10, align 8, !dbg !79
  %call = call i64 @byte_at(i64 %input, i64 %pos11), !dbg !79
  ret i64 %call, !dbg !79
}

declare i64 @byte_at(i64, i64)

define internal i64 @parser_advance(i64 %0) !dbg !80 {
entry:
  %p = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %p, align 8, !dbg !79
  %p1 = load i64, ptr %p, align 8, !dbg !79, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %pos = load i64, ptr %field, align 8, !dbg !79
  %p2 = load i64, ptr %p, align 8, !dbg !79, !tbaa !6
  %s.ptr3 = inttoptr i64 %p2 to ptr, !dbg !79
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !79
  %input_len = load i64, ptr %field4, align 8, !dbg !79
  %ge = icmp sge i64 %pos, %input_len, !dbg !79
  %ge.i64 = zext i1 %ge to i64, !dbg !79
  %cond = trunc i64 %ge.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret i64 -1, !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %p5 = load i64, ptr %p, align 8, !dbg !84, !tbaa !6
  %s.ptr6 = inttoptr i64 %p5 to ptr, !dbg !84
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !84
  %input = load i64, ptr %field7, align 8, !dbg !84
  %p8 = load i64, ptr %p, align 8, !dbg !84, !tbaa !6
  %s.ptr9 = inttoptr i64 %p8 to ptr, !dbg !84
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !84
  %pos11 = load i64, ptr %field10, align 8, !dbg !84
  %call = call i64 @byte_at(i64 %input, i64 %pos11), !dbg !84
  %ch = alloca i64, align 8, !dbg !84
  store i64 %call, ptr %ch, align 8, !dbg !84
    #dbg_declare(ptr %ch, !82, !DIExpression(), !85)
  %p12 = load i64, ptr %p, align 8, !dbg !86, !tbaa !6
  %s.ptr13 = inttoptr i64 %p12 to ptr, !dbg !86
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !86
  %pos15 = load i64, ptr %field14, align 8, !dbg !86
  %add = add i64 %pos15, 1, !dbg !86
  %p16 = load i64, ptr %p, align 8, !dbg !86, !tbaa !6
  %s.ptr17 = inttoptr i64 %p16 to ptr, !dbg !86
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !86
  store i64 %add, ptr %field18, align 8, !dbg !86
  %p19 = load i64, ptr %p, align 8, !dbg !87, !tbaa !6
  %s.ptr20 = inttoptr i64 %p19 to ptr, !dbg !87
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 6, !dbg !87
  %steps = load i64, ptr %field21, align 8, !dbg !87
  %add22 = add i64 %steps, 1, !dbg !87
  %p23 = load i64, ptr %p, align 8, !dbg !87, !tbaa !6
  %s.ptr24 = inttoptr i64 %p23 to ptr, !dbg !87
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 6, !dbg !87
  store i64 %add22, ptr %field25, align 8, !dbg !87
  %p26 = load i64, ptr %p, align 8, !dbg !87, !tbaa !6
  %s.ptr27 = inttoptr i64 %p26 to ptr, !dbg !87
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 6, !dbg !87
  %steps29 = load i64, ptr %field28, align 8, !dbg !87
  %gt = icmp sgt i64 %steps29, 200000, !dbg !87
  %gt.i64 = zext i1 %gt to i64, !dbg !87
  %cond30 = trunc i64 %gt.i64 to i1, !dbg !87
  br i1 %cond30, label %then31, label %else32, !dbg !87

then31:                                           ; preds = %merge
  %p34 = load i64, ptr %p, align 8, !dbg !87, !tbaa !6
  %call35 = call i64 @parser_fail(i64 %p34, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !87
  ret i64 %call, !dbg !88

else32:                                           ; preds = %merge
  br label %merge33, !dbg !88

merge33:                                          ; preds = %else32
  %eq = icmp eq i64 %call, 10, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond36 = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond36, label %then37, label %else38, !dbg !88

then37:                                           ; preds = %merge33
  %p40 = load i64, ptr %p, align 8, !dbg !89, !tbaa !6
  %s.ptr41 = inttoptr i64 %p40 to ptr, !dbg !89
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !89
  %line = load i64, ptr %field42, align 8, !dbg !89
  %add43 = add i64 %line, 1, !dbg !89
  %p44 = load i64, ptr %p, align 8, !dbg !89, !tbaa !6
  %s.ptr45 = inttoptr i64 %p44 to ptr, !dbg !89
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 3, !dbg !89
  store i64 %add43, ptr %field46, align 8, !dbg !89
  %p47 = load i64, ptr %p, align 8, !dbg !90, !tbaa !6
  %s.ptr48 = inttoptr i64 %p47 to ptr, !dbg !90
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 4, !dbg !90
  store i64 1, ptr %field49, align 8, !dbg !90
  br label %merge39, !dbg !90

else38:                                           ; preds = %merge33
  %p50 = load i64, ptr %p, align 8, !dbg !91, !tbaa !6
  %s.ptr51 = inttoptr i64 %p50 to ptr, !dbg !91
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 4, !dbg !91
  %column = load i64, ptr %field52, align 8, !dbg !91
  %add53 = add i64 %column, 1, !dbg !91
  %p54 = load i64, ptr %p, align 8, !dbg !91, !tbaa !6
  %s.ptr55 = inttoptr i64 %p54 to ptr, !dbg !91
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 4, !dbg !91
  store i64 %add53, ptr %field56, align 8, !dbg !91
  br label %merge39, !dbg !91

merge39:                                          ; preds = %else38, %then37
  %ifval = phi i64 [ 1, %then37 ], [ %add53, %else38 ], !dbg !91
  ret i64 %call, !dbg !92
}

define internal i64 @parser_skip_whitespace(i64 %0) !dbg !93 {
entry:
  %p = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %p, align 8, !dbg !92
  br label %while.cond, !dbg !96

while.cond:                                       ; preds = %merge9, %entry
  br i1 true, label %while.body, label %while.end, !dbg !96

while.body:                                       ; preds = %while.cond
  %p1 = load i64, ptr %p, align 8, !dbg !97, !tbaa !6
  %call = call i64 @parser_peek(i64 %p1), !dbg !97
  %ch = alloca i64, align 8, !dbg !97
  store i64 %call, ptr %ch, align 8, !dbg !97
    #dbg_declare(ptr %ch, !95, !DIExpression(), !98)
  %call2 = call i64 @parser_is_whitespace(i64 %call), !dbg !97
  %eq = icmp eq i64 %call2, 0, !dbg !97
  %eq.i64 = zext i1 %eq to i64, !dbg !97
  %cond = trunc i64 %eq.i64 to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !99

then:                                             ; preds = %while.body
  ret i64 0, !dbg !100

else:                                             ; preds = %while.body
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  %p3 = load i64, ptr %p, align 8, !dbg !100, !tbaa !6
  %call4 = call i64 @parser_advance(i64 %p3), !dbg !100
  %p5 = load i64, ptr %p, align 8, !dbg !100, !tbaa !6
  %s.ptr = inttoptr i64 %p5 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !100
  %has_error = load i64, ptr %field, align 8, !dbg !100
  %cond6 = trunc i64 %has_error to i1, !dbg !100
  br i1 %cond6, label %then7, label %else8, !dbg !100

then7:                                            ; preds = %merge
  ret i64 0, !dbg !99

else8:                                            ; preds = %merge
  br label %merge9, !dbg !99

merge9:                                           ; preds = %else8
  br label %while.cond, !dbg !99
}

define internal i64 @parser_match_text(i64 %0, i64 %1) !dbg !101 {
entry:
  %p = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %p, align 8, !dbg !99
  %text = alloca i64, align 8, !dbg !99
  store i64 %1, ptr %text, align 8, !dbg !99
  %text1 = load i64, ptr %text, align 8, !dbg !105, !tbaa !6
  %call = call i64 @len(i64 %text1), !dbg !105
  %n = alloca i64, align 8, !dbg !105
  store i64 %call, ptr %n, align 8, !dbg !105
    #dbg_declare(ptr %n, !103, !DIExpression(), !106)
  %p2 = load i64, ptr %p, align 8, !dbg !105, !tbaa !6
  %s.ptr = inttoptr i64 %p2 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !105
  %pos = load i64, ptr %field, align 8, !dbg !105
  %add = add i64 %pos, %call, !dbg !105
  %p3 = load i64, ptr %p, align 8, !dbg !105, !tbaa !6
  %s.ptr4 = inttoptr i64 %p3 to ptr, !dbg !105
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !105
  %input_len = load i64, ptr %field5, align 8, !dbg !105
  %gt = icmp sgt i64 %add, %input_len, !dbg !105
  %gt.i64 = zext i1 %gt to i64, !dbg !105
  %cond = trunc i64 %gt.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret i64 0, !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %p6 = load i64, ptr %p, align 8, !dbg !107, !tbaa !6
  %s.ptr7 = inttoptr i64 %p6 to ptr, !dbg !107
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !107
  %input = load i64, ptr %field8, align 8, !dbg !107
  %p9 = load i64, ptr %p, align 8, !dbg !107, !tbaa !6
  %s.ptr10 = inttoptr i64 %p9 to ptr, !dbg !107
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !107
  %pos12 = load i64, ptr %field11, align 8, !dbg !107
  %p13 = load i64, ptr %p, align 8, !dbg !107, !tbaa !6
  %s.ptr14 = inttoptr i64 %p13 to ptr, !dbg !107
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !107
  %pos16 = load i64, ptr %field15, align 8, !dbg !107
  %add17 = add i64 %pos16, %call, !dbg !107
  %call18 = call i64 @slice(i64 %input, i64 %pos12, i64 %add17), !dbg !107
  %text19 = load i64, ptr %text, align 8, !dbg !107, !tbaa !6
  %streq = call i64 @str_eq(i64 %call18, i64 %text19), !dbg !107
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !107
  %strne = zext i1 %strne.cmp to i64, !dbg !107
  %cond20 = trunc i64 %strne to i1, !dbg !107
  br i1 %cond20, label %then21, label %else22, !dbg !107

then21:                                           ; preds = %merge
  ret i64 0, !dbg !108

else22:                                           ; preds = %merge
  br label %merge23, !dbg !108

merge23:                                          ; preds = %else22
  %i = alloca i64, align 8, !dbg !109
  store i64 0, ptr %i, align 8, !dbg !109, !tbaa !6
    #dbg_declare(ptr %i, !104, !DIExpression(), !110)
  br label %while.cond, !dbg !111

while.cond:                                       ; preds = %while.body, %merge23
  %i24 = load i64, ptr %i, align 8, !dbg !111, !tbaa !6
  %lt = icmp slt i64 %i24, %call, !dbg !111
  %lt.i64 = zext i1 %lt to i64, !dbg !111
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !111
  br i1 %cond25, label %while.body, label %while.end, !dbg !111

while.body:                                       ; preds = %while.cond
  %p26 = load i64, ptr %p, align 8, !dbg !111, !tbaa !6
  %call27 = call i64 @parser_advance(i64 %p26), !dbg !111
  %i28 = load i64, ptr %i, align 8, !dbg !112, !tbaa !6
  %add29 = add i64 %i28, 1, !dbg !112
  store i64 %add29, ptr %i, align 8, !dbg !112, !tbaa !6
  br label %while.cond, !dbg !112

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !113
}

declare i64 @str_eq(i64, i64)

define internal i64 @parser_ascii_char(i64 %0) !dbg !114 {
entry:
  %code = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %code, align 8, !dbg !113
  %code1 = load i64, ptr %code, align 8, !dbg !113, !tbaa !6
  %ge = icmp sge i64 %code1, 48, !dbg !113
  %ge.i64 = zext i1 %ge to i64, !dbg !113
  %cond = trunc i64 %ge.i64 to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  %code2 = load i64, ptr %code, align 8, !dbg !113, !tbaa !6
  %le = icmp sle i64 %code2, 57, !dbg !113
  %le.i64 = zext i1 %le to i64, !dbg !113
  %cond3 = trunc i64 %le.i64 to i1, !dbg !113
  br i1 %cond3, label %then4, label %else5, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !119
  %code10 = load i64, ptr %code, align 8, !dbg !119, !tbaa !6
  %ge11 = icmp sge i64 %code10, 65, !dbg !119
  %ge.i6412 = zext i1 %ge11 to i64, !dbg !119
  %cond13 = trunc i64 %ge.i6412 to i1, !dbg !119
  br i1 %cond13, label %then14, label %else15, !dbg !119

then4:                                            ; preds = %then
  %digits = alloca i64, align 8, !dbg !120
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !120
    #dbg_declare(ptr %digits, !116, !DIExpression(), !121)
  %code7 = load i64, ptr %code, align 8, !dbg !119, !tbaa !6
  %sub = sub i64 %code7, 48, !dbg !119
  %code8 = load i64, ptr %code, align 8, !dbg !119, !tbaa !6
  %sub9 = sub i64 %code8, 47, !dbg !119
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %sub, i64 %sub9), !dbg !119
  ret i64 %call, !dbg !119

else5:                                            ; preds = %then
  br label %merge6, !dbg !119

merge6:                                           ; preds = %else5
  br label %merge, !dbg !119

then14:                                           ; preds = %merge
  %code17 = load i64, ptr %code, align 8, !dbg !119, !tbaa !6
  %le18 = icmp sle i64 %code17, 90, !dbg !119
  %le.i6419 = zext i1 %le18 to i64, !dbg !119
  %cond20 = trunc i64 %le.i6419 to i1, !dbg !119
  br i1 %cond20, label %then21, label %else22, !dbg !119

else15:                                           ; preds = %merge
  br label %merge16, !dbg !122

merge16:                                          ; preds = %else15, %merge23
  %ifval29 = phi i64 [ 0, %merge23 ], [ 0, %else15 ], !dbg !122
  %code30 = load i64, ptr %code, align 8, !dbg !122, !tbaa !6
  %ge31 = icmp sge i64 %code30, 97, !dbg !122
  %ge.i6432 = zext i1 %ge31 to i64, !dbg !122
  %cond33 = trunc i64 %ge.i6432 to i1, !dbg !122
  br i1 %cond33, label %then34, label %else35, !dbg !122

then21:                                           ; preds = %then14
  %upper = alloca i64, align 8, !dbg !123
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %upper, align 8, !dbg !123
    #dbg_declare(ptr %upper, !117, !DIExpression(), !124)
  %code24 = load i64, ptr %code, align 8, !dbg !122, !tbaa !6
  %sub25 = sub i64 %code24, 65, !dbg !122
  %code26 = load i64, ptr %code, align 8, !dbg !122, !tbaa !6
  %sub27 = sub i64 %code26, 64, !dbg !122
  %call28 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %sub25, i64 %sub27), !dbg !122
  ret i64 %call28, !dbg !122

else22:                                           ; preds = %then14
  br label %merge23, !dbg !122

merge23:                                          ; preds = %else22
  br label %merge16, !dbg !122

then34:                                           ; preds = %merge16
  %code37 = load i64, ptr %code, align 8, !dbg !122, !tbaa !6
  %le38 = icmp sle i64 %code37, 122, !dbg !122
  %le.i6439 = zext i1 %le38 to i64, !dbg !122
  %cond40 = trunc i64 %le.i6439 to i1, !dbg !122
  br i1 %cond40, label %then41, label %else42, !dbg !122

else35:                                           ; preds = %merge16
  br label %merge36, !dbg !125

merge36:                                          ; preds = %else35, %merge43
  %ifval49 = phi i64 [ 0, %merge43 ], [ 0, %else35 ], !dbg !125
  %code50 = load i64, ptr %code, align 8, !dbg !125, !tbaa !6
  %eq = icmp eq i64 %code50, 32, !dbg !125
  %eq.i64 = zext i1 %eq to i64, !dbg !125
  %cond51 = trunc i64 %eq.i64 to i1, !dbg !125
  br i1 %cond51, label %then52, label %else53, !dbg !125

then41:                                           ; preds = %then34
  %lower = alloca i64, align 8, !dbg !126
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %lower, align 8, !dbg !126
    #dbg_declare(ptr %lower, !118, !DIExpression(), !127)
  %code44 = load i64, ptr %code, align 8, !dbg !125, !tbaa !6
  %sub45 = sub i64 %code44, 97, !dbg !125
  %code46 = load i64, ptr %code, align 8, !dbg !125, !tbaa !6
  %sub47 = sub i64 %code46, 96, !dbg !125
  %call48 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %sub45, i64 %sub47), !dbg !125
  ret i64 %call48, !dbg !125

else42:                                           ; preds = %then34
  br label %merge43, !dbg !125

merge43:                                          ; preds = %else42
  br label %merge36, !dbg !125

then52:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !128

else53:                                           ; preds = %merge36
  br label %merge54, !dbg !128

merge54:                                          ; preds = %else53
  %code55 = load i64, ptr %code, align 8, !dbg !128, !tbaa !6
  %eq56 = icmp eq i64 %code55, 33, !dbg !128
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !128
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !128
  br i1 %cond58, label %then59, label %else60, !dbg !128

then59:                                           ; preds = %merge54
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !129

else60:                                           ; preds = %merge54
  br label %merge61, !dbg !129

merge61:                                          ; preds = %else60
  %code62 = load i64, ptr %code, align 8, !dbg !129, !tbaa !6
  %eq63 = icmp eq i64 %code62, 34, !dbg !129
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !129
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !129
  br i1 %cond65, label %then66, label %else67, !dbg !129

then66:                                           ; preds = %merge61
  %call69 = call i64 @fmt_dquote_str(), !dbg !130
  ret i64 %call69, !dbg !130

else67:                                           ; preds = %merge61
  br label %merge68, !dbg !130

merge68:                                          ; preds = %else67
  %code70 = load i64, ptr %code, align 8, !dbg !130, !tbaa !6
  %eq71 = icmp eq i64 %code70, 35, !dbg !130
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !130
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !130
  br i1 %cond73, label %then74, label %else75, !dbg !130

then74:                                           ; preds = %merge68
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !131

else75:                                           ; preds = %merge68
  br label %merge76, !dbg !131

merge76:                                          ; preds = %else75
  %code77 = load i64, ptr %code, align 8, !dbg !131, !tbaa !6
  %eq78 = icmp eq i64 %code77, 36, !dbg !131
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !131
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !131
  br i1 %cond80, label %then81, label %else82, !dbg !131

then81:                                           ; preds = %merge76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !132

else82:                                           ; preds = %merge76
  br label %merge83, !dbg !132

merge83:                                          ; preds = %else82
  %code84 = load i64, ptr %code, align 8, !dbg !132, !tbaa !6
  %eq85 = icmp eq i64 %code84, 37, !dbg !132
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !132
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !132
  br i1 %cond87, label %then88, label %else89, !dbg !132

then88:                                           ; preds = %merge83
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !133

else89:                                           ; preds = %merge83
  br label %merge90, !dbg !133

merge90:                                          ; preds = %else89
  %code91 = load i64, ptr %code, align 8, !dbg !133, !tbaa !6
  %eq92 = icmp eq i64 %code91, 38, !dbg !133
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !133
  %cond94 = trunc i64 %eq.i6493 to i1, !dbg !133
  br i1 %cond94, label %then95, label %else96, !dbg !133

then95:                                           ; preds = %merge90
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !134

else96:                                           ; preds = %merge90
  br label %merge97, !dbg !134

merge97:                                          ; preds = %else96
  %code98 = load i64, ptr %code, align 8, !dbg !134, !tbaa !6
  %eq99 = icmp eq i64 %code98, 39, !dbg !134
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !134
  %cond101 = trunc i64 %eq.i64100 to i1, !dbg !134
  br i1 %cond101, label %then102, label %else103, !dbg !134

then102:                                          ; preds = %merge97
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !135

else103:                                          ; preds = %merge97
  br label %merge104, !dbg !135

merge104:                                         ; preds = %else103
  %code105 = load i64, ptr %code, align 8, !dbg !135, !tbaa !6
  %eq106 = icmp eq i64 %code105, 40, !dbg !135
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !135
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !135
  br i1 %cond108, label %then109, label %else110, !dbg !135

then109:                                          ; preds = %merge104
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !136

else110:                                          ; preds = %merge104
  br label %merge111, !dbg !136

merge111:                                         ; preds = %else110
  %code112 = load i64, ptr %code, align 8, !dbg !136, !tbaa !6
  %eq113 = icmp eq i64 %code112, 41, !dbg !136
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !136
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !136
  br i1 %cond115, label %then116, label %else117, !dbg !136

then116:                                          ; preds = %merge111
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !137

else117:                                          ; preds = %merge111
  br label %merge118, !dbg !137

merge118:                                         ; preds = %else117
  %code119 = load i64, ptr %code, align 8, !dbg !137, !tbaa !6
  %eq120 = icmp eq i64 %code119, 42, !dbg !137
  %eq.i64121 = zext i1 %eq120 to i64, !dbg !137
  %cond122 = trunc i64 %eq.i64121 to i1, !dbg !137
  br i1 %cond122, label %then123, label %else124, !dbg !137

then123:                                          ; preds = %merge118
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !138

else124:                                          ; preds = %merge118
  br label %merge125, !dbg !138

merge125:                                         ; preds = %else124
  %code126 = load i64, ptr %code, align 8, !dbg !138, !tbaa !6
  %eq127 = icmp eq i64 %code126, 43, !dbg !138
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !138
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !138
  br i1 %cond129, label %then130, label %else131, !dbg !138

then130:                                          ; preds = %merge125
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !139

else131:                                          ; preds = %merge125
  br label %merge132, !dbg !139

merge132:                                         ; preds = %else131
  %code133 = load i64, ptr %code, align 8, !dbg !139, !tbaa !6
  %eq134 = icmp eq i64 %code133, 44, !dbg !139
  %eq.i64135 = zext i1 %eq134 to i64, !dbg !139
  %cond136 = trunc i64 %eq.i64135 to i1, !dbg !139
  br i1 %cond136, label %then137, label %else138, !dbg !139

then137:                                          ; preds = %merge132
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !140

else138:                                          ; preds = %merge132
  br label %merge139, !dbg !140

merge139:                                         ; preds = %else138
  %code140 = load i64, ptr %code, align 8, !dbg !140, !tbaa !6
  %eq141 = icmp eq i64 %code140, 45, !dbg !140
  %eq.i64142 = zext i1 %eq141 to i64, !dbg !140
  %cond143 = trunc i64 %eq.i64142 to i1, !dbg !140
  br i1 %cond143, label %then144, label %else145, !dbg !140

then144:                                          ; preds = %merge139
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !141

else145:                                          ; preds = %merge139
  br label %merge146, !dbg !141

merge146:                                         ; preds = %else145
  %code147 = load i64, ptr %code, align 8, !dbg !141, !tbaa !6
  %eq148 = icmp eq i64 %code147, 46, !dbg !141
  %eq.i64149 = zext i1 %eq148 to i64, !dbg !141
  %cond150 = trunc i64 %eq.i64149 to i1, !dbg !141
  br i1 %cond150, label %then151, label %else152, !dbg !141

then151:                                          ; preds = %merge146
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !142

else152:                                          ; preds = %merge146
  br label %merge153, !dbg !142

merge153:                                         ; preds = %else152
  %code154 = load i64, ptr %code, align 8, !dbg !142, !tbaa !6
  %eq155 = icmp eq i64 %code154, 47, !dbg !142
  %eq.i64156 = zext i1 %eq155 to i64, !dbg !142
  %cond157 = trunc i64 %eq.i64156 to i1, !dbg !142
  br i1 %cond157, label %then158, label %else159, !dbg !142

then158:                                          ; preds = %merge153
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !143

else159:                                          ; preds = %merge153
  br label %merge160, !dbg !143

merge160:                                         ; preds = %else159
  %code161 = load i64, ptr %code, align 8, !dbg !143, !tbaa !6
  %eq162 = icmp eq i64 %code161, 58, !dbg !143
  %eq.i64163 = zext i1 %eq162 to i64, !dbg !143
  %cond164 = trunc i64 %eq.i64163 to i1, !dbg !143
  br i1 %cond164, label %then165, label %else166, !dbg !143

then165:                                          ; preds = %merge160
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !144

else166:                                          ; preds = %merge160
  br label %merge167, !dbg !144

merge167:                                         ; preds = %else166
  %code168 = load i64, ptr %code, align 8, !dbg !144, !tbaa !6
  %eq169 = icmp eq i64 %code168, 59, !dbg !144
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !144
  %cond171 = trunc i64 %eq.i64170 to i1, !dbg !144
  br i1 %cond171, label %then172, label %else173, !dbg !144

then172:                                          ; preds = %merge167
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !145

else173:                                          ; preds = %merge167
  br label %merge174, !dbg !145

merge174:                                         ; preds = %else173
  %code175 = load i64, ptr %code, align 8, !dbg !145, !tbaa !6
  %eq176 = icmp eq i64 %code175, 60, !dbg !145
  %eq.i64177 = zext i1 %eq176 to i64, !dbg !145
  %cond178 = trunc i64 %eq.i64177 to i1, !dbg !145
  br i1 %cond178, label %then179, label %else180, !dbg !145

then179:                                          ; preds = %merge174
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !146

else180:                                          ; preds = %merge174
  br label %merge181, !dbg !146

merge181:                                         ; preds = %else180
  %code182 = load i64, ptr %code, align 8, !dbg !146, !tbaa !6
  %eq183 = icmp eq i64 %code182, 61, !dbg !146
  %eq.i64184 = zext i1 %eq183 to i64, !dbg !146
  %cond185 = trunc i64 %eq.i64184 to i1, !dbg !146
  br i1 %cond185, label %then186, label %else187, !dbg !146

then186:                                          ; preds = %merge181
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !147

else187:                                          ; preds = %merge181
  br label %merge188, !dbg !147

merge188:                                         ; preds = %else187
  %code189 = load i64, ptr %code, align 8, !dbg !147, !tbaa !6
  %eq190 = icmp eq i64 %code189, 62, !dbg !147
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !147
  %cond192 = trunc i64 %eq.i64191 to i1, !dbg !147
  br i1 %cond192, label %then193, label %else194, !dbg !147

then193:                                          ; preds = %merge188
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !148

else194:                                          ; preds = %merge188
  br label %merge195, !dbg !148

merge195:                                         ; preds = %else194
  %code196 = load i64, ptr %code, align 8, !dbg !148, !tbaa !6
  %eq197 = icmp eq i64 %code196, 63, !dbg !148
  %eq.i64198 = zext i1 %eq197 to i64, !dbg !148
  %cond199 = trunc i64 %eq.i64198 to i1, !dbg !148
  br i1 %cond199, label %then200, label %else201, !dbg !148

then200:                                          ; preds = %merge195
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !149

else201:                                          ; preds = %merge195
  br label %merge202, !dbg !149

merge202:                                         ; preds = %else201
  %code203 = load i64, ptr %code, align 8, !dbg !149, !tbaa !6
  %eq204 = icmp eq i64 %code203, 64, !dbg !149
  %eq.i64205 = zext i1 %eq204 to i64, !dbg !149
  %cond206 = trunc i64 %eq.i64205 to i1, !dbg !149
  br i1 %cond206, label %then207, label %else208, !dbg !149

then207:                                          ; preds = %merge202
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !150

else208:                                          ; preds = %merge202
  br label %merge209, !dbg !150

merge209:                                         ; preds = %else208
  %code210 = load i64, ptr %code, align 8, !dbg !150, !tbaa !6
  %eq211 = icmp eq i64 %code210, 91, !dbg !150
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !150
  %cond213 = trunc i64 %eq.i64212 to i1, !dbg !150
  br i1 %cond213, label %then214, label %else215, !dbg !150

then214:                                          ; preds = %merge209
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !151

else215:                                          ; preds = %merge209
  br label %merge216, !dbg !151

merge216:                                         ; preds = %else215
  %code217 = load i64, ptr %code, align 8, !dbg !151, !tbaa !6
  %eq218 = icmp eq i64 %code217, 92, !dbg !151
  %eq.i64219 = zext i1 %eq218 to i64, !dbg !151
  %cond220 = trunc i64 %eq.i64219 to i1, !dbg !151
  br i1 %cond220, label %then221, label %else222, !dbg !151

then221:                                          ; preds = %merge216
  %call224 = call i64 @fmt_backslash_str(), !dbg !152
  ret i64 %call224, !dbg !152

else222:                                          ; preds = %merge216
  br label %merge223, !dbg !152

merge223:                                         ; preds = %else222
  %code225 = load i64, ptr %code, align 8, !dbg !152, !tbaa !6
  %eq226 = icmp eq i64 %code225, 93, !dbg !152
  %eq.i64227 = zext i1 %eq226 to i64, !dbg !152
  %cond228 = trunc i64 %eq.i64227 to i1, !dbg !152
  br i1 %cond228, label %then229, label %else230, !dbg !152

then229:                                          ; preds = %merge223
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !153

else230:                                          ; preds = %merge223
  br label %merge231, !dbg !153

merge231:                                         ; preds = %else230
  %code232 = load i64, ptr %code, align 8, !dbg !153, !tbaa !6
  %eq233 = icmp eq i64 %code232, 94, !dbg !153
  %eq.i64234 = zext i1 %eq233 to i64, !dbg !153
  %cond235 = trunc i64 %eq.i64234 to i1, !dbg !153
  br i1 %cond235, label %then236, label %else237, !dbg !153

then236:                                          ; preds = %merge231
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !154

else237:                                          ; preds = %merge231
  br label %merge238, !dbg !154

merge238:                                         ; preds = %else237
  %code239 = load i64, ptr %code, align 8, !dbg !154, !tbaa !6
  %eq240 = icmp eq i64 %code239, 95, !dbg !154
  %eq.i64241 = zext i1 %eq240 to i64, !dbg !154
  %cond242 = trunc i64 %eq.i64241 to i1, !dbg !154
  br i1 %cond242, label %then243, label %else244, !dbg !154

then243:                                          ; preds = %merge238
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !155

else244:                                          ; preds = %merge238
  br label %merge245, !dbg !155

merge245:                                         ; preds = %else244
  %code246 = load i64, ptr %code, align 8, !dbg !155, !tbaa !6
  %eq247 = icmp eq i64 %code246, 96, !dbg !155
  %eq.i64248 = zext i1 %eq247 to i64, !dbg !155
  %cond249 = trunc i64 %eq.i64248 to i1, !dbg !155
  br i1 %cond249, label %then250, label %else251, !dbg !155

then250:                                          ; preds = %merge245
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !156

else251:                                          ; preds = %merge245
  br label %merge252, !dbg !156

merge252:                                         ; preds = %else251
  %code253 = load i64, ptr %code, align 8, !dbg !156, !tbaa !6
  %eq254 = icmp eq i64 %code253, 123, !dbg !156
  %eq.i64255 = zext i1 %eq254 to i64, !dbg !156
  %cond256 = trunc i64 %eq.i64255 to i1, !dbg !156
  br i1 %cond256, label %then257, label %else258, !dbg !156

then257:                                          ; preds = %merge252
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !157

else258:                                          ; preds = %merge252
  br label %merge259, !dbg !157

merge259:                                         ; preds = %else258
  %code260 = load i64, ptr %code, align 8, !dbg !157, !tbaa !6
  %eq261 = icmp eq i64 %code260, 124, !dbg !157
  %eq.i64262 = zext i1 %eq261 to i64, !dbg !157
  %cond263 = trunc i64 %eq.i64262 to i1, !dbg !157
  br i1 %cond263, label %then264, label %else265, !dbg !157

then264:                                          ; preds = %merge259
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !158

else265:                                          ; preds = %merge259
  br label %merge266, !dbg !158

merge266:                                         ; preds = %else265
  %code267 = load i64, ptr %code, align 8, !dbg !158, !tbaa !6
  %eq268 = icmp eq i64 %code267, 125, !dbg !158
  %eq.i64269 = zext i1 %eq268 to i64, !dbg !158
  %cond270 = trunc i64 %eq.i64269 to i1, !dbg !158
  br i1 %cond270, label %then271, label %else272, !dbg !158

then271:                                          ; preds = %merge266
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !159

else272:                                          ; preds = %merge266
  br label %merge273, !dbg !159

merge273:                                         ; preds = %else272
  %code274 = load i64, ptr %code, align 8, !dbg !159, !tbaa !6
  %eq275 = icmp eq i64 %code274, 126, !dbg !159
  %eq.i64276 = zext i1 %eq275 to i64, !dbg !159
  %cond277 = trunc i64 %eq.i64276 to i1, !dbg !159
  br i1 %cond277, label %then278, label %else279, !dbg !159

then278:                                          ; preds = %merge273
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !160

else279:                                          ; preds = %merge273
  br label %merge280, !dbg !160

merge280:                                         ; preds = %else279
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !161
}

define internal i64 @parser_enter_depth(i64 %0) !dbg !162 {
entry:
  %p = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %p, align 8, !dbg !161
  %p1 = load i64, ptr %p, align 8, !dbg !161, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !161
  %depth = load i64, ptr %field, align 8, !dbg !161
  %ge = icmp sge i64 %depth, 128, !dbg !161
  %ge.i64 = zext i1 %ge to i64, !dbg !161
  %cond = trunc i64 %ge.i64 to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %entry
  %p2 = load i64, ptr %p, align 8, !dbg !161, !tbaa !6
  %call = call i64 @parser_fail(i64 %p2, i64 6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !161
  ret i64 0, !dbg !163

else:                                             ; preds = %entry
  br label %merge, !dbg !163

merge:                                            ; preds = %else
  %p3 = load i64, ptr %p, align 8, !dbg !164, !tbaa !6
  %s.ptr4 = inttoptr i64 %p3 to ptr, !dbg !164
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !164
  %depth6 = load i64, ptr %field5, align 8, !dbg !164
  %add = add i64 %depth6, 1, !dbg !164
  %p7 = load i64, ptr %p, align 8, !dbg !164, !tbaa !6
  %s.ptr8 = inttoptr i64 %p7 to ptr, !dbg !164
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 5, !dbg !164
  store i64 %add, ptr %field9, align 8, !dbg !164
  ret i64 1, !dbg !165
}

define internal i64 @parser_leave_depth(i64 %0) !dbg !166 {
entry:
  %p = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %p, align 8, !dbg !165
  %p1 = load i64, ptr %p, align 8, !dbg !165, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !165
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !165
  %depth = load i64, ptr %field, align 8, !dbg !165
  %gt = icmp sgt i64 %depth, 0, !dbg !165
  %gt.i64 = zext i1 %gt to i64, !dbg !165
  %cond = trunc i64 %gt.i64 to i1, !dbg !165
  br i1 %cond, label %then, label %else, !dbg !165

then:                                             ; preds = %entry
  %p2 = load i64, ptr %p, align 8, !dbg !167, !tbaa !6
  %s.ptr3 = inttoptr i64 %p2 to ptr, !dbg !167
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 5, !dbg !167
  %depth5 = load i64, ptr %field4, align 8, !dbg !167
  %sub = sub i64 %depth5, 1, !dbg !167
  %p6 = load i64, ptr %p, align 8, !dbg !167, !tbaa !6
  %s.ptr7 = inttoptr i64 %p6 to ptr, !dbg !167
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !167
  store i64 %sub, ptr %field8, align 8, !dbg !167
  br label %merge, !dbg !167

else:                                             ; preds = %entry
  br label %merge, !dbg !167

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !167
  ret i64 %ifval, !dbg !167
}

define internal i64 @parse_hex_quad(i64 %0) !dbg !168 {
entry:
  %p = alloca i64, align 8, !dbg !167
  store i64 %0, ptr %p, align 8, !dbg !167
  %value = alloca i64, align 8, !dbg !173
  store i64 0, ptr %value, align 8, !dbg !173, !tbaa !6
    #dbg_declare(ptr %value, !170, !DIExpression(), !174)
  %i = alloca i64, align 8, !dbg !175
  store i64 0, ptr %i, align 8, !dbg !175, !tbaa !6
    #dbg_declare(ptr %i, !171, !DIExpression(), !176)
  br label %while.cond, !dbg !177

while.cond:                                       ; preds = %merge25, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !177, !tbaa !6
  %lt = icmp slt i64 %i1, 4, !dbg !177
  %lt.i64 = zext i1 %lt to i64, !dbg !177
  %cond = trunc i64 %lt.i64 to i1, !dbg !177
  br i1 %cond, label %while.body, label %while.end, !dbg !177

while.body:                                       ; preds = %while.cond
  %p2 = load i64, ptr %p, align 8, !dbg !178, !tbaa !6
  %call = call i64 @parser_peek(i64 %p2), !dbg !178
  %ch = alloca i64, align 8, !dbg !178
  store i64 %call, ptr %ch, align 8, !dbg !178
    #dbg_declare(ptr %ch, !172, !DIExpression(), !179)
  %lt3 = icmp slt i64 %call, 0, !dbg !178
  %lt.i644 = zext i1 %lt3 to i64, !dbg !178
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !178
  br i1 %cond5, label %then, label %else, !dbg !178

while.end:                                        ; preds = %while.cond
  %value29 = load i64, ptr %value, align 8, !dbg !180, !tbaa !6
  %call30 = call i64 @parsed_int_ok(i64 %value29), !dbg !180
  ret i64 %call30, !dbg !180

then:                                             ; preds = %while.body
  %p6 = load i64, ptr %p, align 8, !dbg !178, !tbaa !6
  %call7 = call i64 @parser_fail(i64 %p6, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !178
  %call8 = call i64 @parsed_int_err(), !dbg !181
  ret i64 %call8, !dbg !181

else:                                             ; preds = %while.body
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %call9 = call i64 @parser_is_hex_digit(i64 %call), !dbg !181
  %eq = icmp eq i64 %call9, 0, !dbg !181
  %eq.i64 = zext i1 %eq to i64, !dbg !181
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !181
  br i1 %cond10, label %then11, label %else12, !dbg !181

then11:                                           ; preds = %merge
  %p14 = load i64, ptr %p, align 8, !dbg !181, !tbaa !6
  %call15 = call i64 @parser_fail(i64 %p14, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !181
  %call16 = call i64 @parsed_int_err(), !dbg !182
  ret i64 %call16, !dbg !182

else12:                                           ; preds = %merge
  br label %merge13, !dbg !182

merge13:                                          ; preds = %else12
  %value17 = load i64, ptr %value, align 8, !dbg !183, !tbaa !6
  %mul = mul i64 %value17, 16, !dbg !183
  %call18 = call i64 @parser_hex_value(i64 %call), !dbg !183
  %add = add i64 %mul, %call18, !dbg !183
  store i64 %add, ptr %value, align 8, !dbg !183, !tbaa !6
  %p19 = load i64, ptr %p, align 8, !dbg !183, !tbaa !6
  %call20 = call i64 @parser_advance(i64 %p19), !dbg !183
  %p21 = load i64, ptr %p, align 8, !dbg !183, !tbaa !6
  %s.ptr = inttoptr i64 %p21 to ptr, !dbg !183
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !183
  %has_error = load i64, ptr %field, align 8, !dbg !183
  %cond22 = trunc i64 %has_error to i1, !dbg !183
  br i1 %cond22, label %then23, label %else24, !dbg !183

then23:                                           ; preds = %merge13
  %call26 = call i64 @parsed_int_err(), !dbg !184
  ret i64 %call26, !dbg !184

else24:                                           ; preds = %merge13
  br label %merge25, !dbg !184

merge25:                                          ; preds = %else24
  %i27 = load i64, ptr %i, align 8, !dbg !185, !tbaa !6
  %add28 = add i64 %i27, 1, !dbg !185
  store i64 %add28, ptr %i, align 8, !dbg !185, !tbaa !6
  br label %while.cond, !dbg !185
}

define internal i64 @parse_unicode_escape(i64 %0) !dbg !186 {
entry:
  %p = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %p, align 8, !dbg !180
  %p1 = load i64, ptr %p, align 8, !dbg !191, !tbaa !6
  %call = call i64 @parse_hex_quad(i64 %p1), !dbg !191
  %first = alloca i64, align 8, !dbg !191
  store i64 %call, ptr %first, align 8, !dbg !191
    #dbg_declare(ptr %first, !188, !DIExpression(), !192)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !191
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !191
  %ok = load i64, ptr %field, align 8, !dbg !191
  %eq = icmp eq i64 %ok, 0, !dbg !191
  %eq.i64 = zext i1 %eq to i64, !dbg !191
  %cond = trunc i64 %eq.i64 to i1, !dbg !191
  br i1 %cond, label %then, label %else, !dbg !191

then:                                             ; preds = %entry
  %call2 = call i64 @parsed_string_err(), !dbg !193
  ret i64 %call2, !dbg !193

else:                                             ; preds = %entry
  br label %merge, !dbg !193

merge:                                            ; preds = %else
  %code = alloca i64, align 8, !dbg !194
  %s.ptr3 = inttoptr i64 %call to ptr, !dbg !194
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !194
  %value = load i64, ptr %field4, align 8, !dbg !194
  store i64 %value, ptr %code, align 8, !dbg !194, !tbaa !6
    #dbg_declare(ptr %code, !189, !DIExpression(), !195)
  %code5 = load i64, ptr %code, align 8, !dbg !194, !tbaa !6
  %ge = icmp sge i64 %code5, 55296, !dbg !194
  %ge.i64 = zext i1 %ge to i64, !dbg !194
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !194
  br i1 %cond6, label %then7, label %else8, !dbg !194

then7:                                            ; preds = %merge
  %code10 = load i64, ptr %code, align 8, !dbg !194, !tbaa !6
  %le = icmp sle i64 %code10, 56319, !dbg !194
  %le.i64 = zext i1 %le to i64, !dbg !194
  %cond11 = trunc i64 %le.i64 to i1, !dbg !194
  br i1 %cond11, label %then12, label %else13, !dbg !194

else8:                                            ; preds = %merge
  br label %merge9, !dbg !196

merge9:                                           ; preds = %else8, %merge14
  %ifval77 = phi i64 [ %ifval, %merge14 ], [ 0, %else8 ], !dbg !196
  %code78 = load i64, ptr %code, align 8, !dbg !196, !tbaa !6
  %ge79 = icmp sge i64 %code78, 56320, !dbg !196
  %ge.i6480 = zext i1 %ge79 to i64, !dbg !196
  %cond81 = trunc i64 %ge.i6480 to i1, !dbg !196
  br i1 %cond81, label %then82, label %else83, !dbg !196

then12:                                           ; preds = %then7
  %p15 = load i64, ptr %p, align 8, !dbg !194, !tbaa !6
  %call16 = call i64 @parser_peek(i64 %p15), !dbg !194
  %ne = icmp ne i64 %call16, 92, !dbg !194
  %ne.i64 = zext i1 %ne to i64, !dbg !194
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !194
  br i1 %cond17, label %then18, label %else19, !dbg !194

else13:                                           ; preds = %then7
  br label %merge14, !dbg !196

merge14:                                          ; preds = %else13, %merge67
  %ifval = phi i64 [ %add76, %merge67 ], [ 0, %else13 ], !dbg !196
  br label %merge9, !dbg !196

then18:                                           ; preds = %then12
  %p21 = load i64, ptr %p, align 8, !dbg !194, !tbaa !6
  %call22 = call i64 @parser_fail(i64 %p21, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !194
  %call23 = call i64 @parsed_string_err(), !dbg !197
  ret i64 %call23, !dbg !197

else19:                                           ; preds = %then12
  br label %merge20, !dbg !197

merge20:                                          ; preds = %else19
  %p24 = load i64, ptr %p, align 8, !dbg !197, !tbaa !6
  %call25 = call i64 @parser_advance(i64 %p24), !dbg !197
  %p26 = load i64, ptr %p, align 8, !dbg !197, !tbaa !6
  %call27 = call i64 @parser_peek(i64 %p26), !dbg !197
  %ne28 = icmp ne i64 %call27, 117, !dbg !197
  %ne.i6429 = zext i1 %ne28 to i64, !dbg !197
  %cond30 = trunc i64 %ne.i6429 to i1, !dbg !197
  br i1 %cond30, label %then31, label %else32, !dbg !197

then31:                                           ; preds = %merge20
  %p34 = load i64, ptr %p, align 8, !dbg !197, !tbaa !6
  %call35 = call i64 @parser_fail(i64 %p34, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !197
  %call36 = call i64 @parsed_string_err(), !dbg !198
  ret i64 %call36, !dbg !198

else32:                                           ; preds = %merge20
  br label %merge33, !dbg !198

merge33:                                          ; preds = %else32
  %p37 = load i64, ptr %p, align 8, !dbg !198, !tbaa !6
  %call38 = call i64 @parser_advance(i64 %p37), !dbg !198
  %p39 = load i64, ptr %p, align 8, !dbg !199, !tbaa !6
  %call40 = call i64 @parse_hex_quad(i64 %p39), !dbg !199
  %second = alloca i64, align 8, !dbg !199
  store i64 %call40, ptr %second, align 8, !dbg !199
    #dbg_declare(ptr %second, !190, !DIExpression(), !200)
  %s.ptr41 = inttoptr i64 %call40 to ptr, !dbg !199
  %field42 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !199
  %ok43 = load i64, ptr %field42, align 8, !dbg !199
  %eq44 = icmp eq i64 %ok43, 0, !dbg !199
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !199
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !199
  br i1 %cond46, label %then47, label %else48, !dbg !199

then47:                                           ; preds = %merge33
  %call50 = call i64 @parsed_string_err(), !dbg !201
  ret i64 %call50, !dbg !201

else48:                                           ; preds = %merge33
  br label %merge49, !dbg !201

merge49:                                          ; preds = %else48
  %s.ptr51 = inttoptr i64 %call40 to ptr, !dbg !201
  %field52 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !201
  %value53 = load i64, ptr %field52, align 8, !dbg !201
  %lt = icmp slt i64 %value53, 56320, !dbg !201
  %lt.i64 = zext i1 %lt to i64, !dbg !201
  %cond54 = trunc i64 %lt.i64 to i1, !dbg !201
  br i1 %cond54, label %then55, label %else56, !dbg !201

then55:                                           ; preds = %merge49
  %p58 = load i64, ptr %p, align 8, !dbg !201, !tbaa !6
  %call59 = call i64 @parser_fail(i64 %p58, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !201
  %call60 = call i64 @parsed_string_err(), !dbg !202
  ret i64 %call60, !dbg !202

else56:                                           ; preds = %merge49
  br label %merge57, !dbg !202

merge57:                                          ; preds = %else56
  %s.ptr61 = inttoptr i64 %call40 to ptr, !dbg !202
  %field62 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !202
  %value63 = load i64, ptr %field62, align 8, !dbg !202
  %gt = icmp sgt i64 %value63, 57343, !dbg !202
  %gt.i64 = zext i1 %gt to i64, !dbg !202
  %cond64 = trunc i64 %gt.i64 to i1, !dbg !202
  br i1 %cond64, label %then65, label %else66, !dbg !202

then65:                                           ; preds = %merge57
  %p68 = load i64, ptr %p, align 8, !dbg !202, !tbaa !6
  %call69 = call i64 @parser_fail(i64 %p68, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !202
  %call70 = call i64 @parsed_string_err(), !dbg !203
  ret i64 %call70, !dbg !203

else66:                                           ; preds = %merge57
  br label %merge67, !dbg !203

merge67:                                          ; preds = %else66
  %code71 = load i64, ptr %code, align 8, !dbg !196, !tbaa !6
  %sub = sub i64 %code71, 55296, !dbg !196
  %mul = mul i64 %sub, 1024, !dbg !196
  %add = add i64 65536, %mul, !dbg !196
  %s.ptr72 = inttoptr i64 %call40 to ptr, !dbg !196
  %field73 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !196
  %value74 = load i64, ptr %field73, align 8, !dbg !196
  %sub75 = sub i64 %value74, 56320, !dbg !196
  %add76 = add i64 %add, %sub75, !dbg !196
  store i64 %add76, ptr %code, align 8, !dbg !196, !tbaa !6
  br label %merge14, !dbg !196

then82:                                           ; preds = %merge9
  %code85 = load i64, ptr %code, align 8, !dbg !196, !tbaa !6
  %le86 = icmp sle i64 %code85, 57343, !dbg !196
  %le.i6487 = zext i1 %le86 to i64, !dbg !196
  %cond88 = trunc i64 %le.i6487 to i1, !dbg !196
  br i1 %cond88, label %then89, label %else90, !dbg !196

else83:                                           ; preds = %merge9
  br label %merge84, !dbg !204

merge84:                                          ; preds = %else83, %merge91
  %ifval95 = phi i64 [ 0, %merge91 ], [ 0, %else83 ], !dbg !204
  %code96 = load i64, ptr %code, align 8, !dbg !204, !tbaa !6
  %eq97 = icmp eq i64 %code96, 8, !dbg !204
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !204
  %cond99 = trunc i64 %eq.i6498 to i1, !dbg !204
  br i1 %cond99, label %then100, label %else101, !dbg !204

then89:                                           ; preds = %then82
  %p92 = load i64, ptr %p, align 8, !dbg !196, !tbaa !6
  %call93 = call i64 @parser_fail(i64 %p92, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !196
  %call94 = call i64 @parsed_string_err(), !dbg !204
  ret i64 %call94, !dbg !204

else90:                                           ; preds = %then82
  br label %merge91, !dbg !204

merge91:                                          ; preds = %else90
  br label %merge84, !dbg !204

then100:                                          ; preds = %merge84
  %call103 = call i64 @fmt_backspace_str(), !dbg !205
  %call104 = call i64 @parsed_string_ok(i64 %call103), !dbg !205
  ret i64 %call104, !dbg !205

else101:                                          ; preds = %merge84
  br label %merge102, !dbg !205

merge102:                                         ; preds = %else101
  %code105 = load i64, ptr %code, align 8, !dbg !205, !tbaa !6
  %eq106 = icmp eq i64 %code105, 9, !dbg !205
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !205
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !205
  br i1 %cond108, label %then109, label %else110, !dbg !205

then109:                                          ; preds = %merge102
  %call112 = call i64 @fmt_tab_str(), !dbg !206
  %call113 = call i64 @parsed_string_ok(i64 %call112), !dbg !206
  ret i64 %call113, !dbg !206

else110:                                          ; preds = %merge102
  br label %merge111, !dbg !206

merge111:                                         ; preds = %else110
  %code114 = load i64, ptr %code, align 8, !dbg !206, !tbaa !6
  %eq115 = icmp eq i64 %code114, 10, !dbg !206
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !206
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !206
  br i1 %cond117, label %then118, label %else119, !dbg !206

then118:                                          ; preds = %merge111
  %call121 = call i64 @fmt_newline_str(), !dbg !207
  %call122 = call i64 @parsed_string_ok(i64 %call121), !dbg !207
  ret i64 %call122, !dbg !207

else119:                                          ; preds = %merge111
  br label %merge120, !dbg !207

merge120:                                         ; preds = %else119
  %code123 = load i64, ptr %code, align 8, !dbg !207, !tbaa !6
  %eq124 = icmp eq i64 %code123, 12, !dbg !207
  %eq.i64125 = zext i1 %eq124 to i64, !dbg !207
  %cond126 = trunc i64 %eq.i64125 to i1, !dbg !207
  br i1 %cond126, label %then127, label %else128, !dbg !207

then127:                                          ; preds = %merge120
  %call130 = call i64 @fmt_formfeed_str(), !dbg !208
  %call131 = call i64 @parsed_string_ok(i64 %call130), !dbg !208
  ret i64 %call131, !dbg !208

else128:                                          ; preds = %merge120
  br label %merge129, !dbg !208

merge129:                                         ; preds = %else128
  %code132 = load i64, ptr %code, align 8, !dbg !208, !tbaa !6
  %eq133 = icmp eq i64 %code132, 13, !dbg !208
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !208
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !208
  br i1 %cond135, label %then136, label %else137, !dbg !208

then136:                                          ; preds = %merge129
  %call139 = call i64 @fmt_cr_str(), !dbg !209
  %call140 = call i64 @parsed_string_ok(i64 %call139), !dbg !209
  ret i64 %call140, !dbg !209

else137:                                          ; preds = %merge129
  br label %merge138, !dbg !209

merge138:                                         ; preds = %else137
  %code141 = load i64, ptr %code, align 8, !dbg !209, !tbaa !6
  %eq142 = icmp eq i64 %code141, 34, !dbg !209
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !209
  %cond144 = trunc i64 %eq.i64143 to i1, !dbg !209
  br i1 %cond144, label %then145, label %else146, !dbg !209

then145:                                          ; preds = %merge138
  %call148 = call i64 @fmt_dquote_str(), !dbg !210
  %call149 = call i64 @parsed_string_ok(i64 %call148), !dbg !210
  ret i64 %call149, !dbg !210

else146:                                          ; preds = %merge138
  br label %merge147, !dbg !210

merge147:                                         ; preds = %else146
  %code150 = load i64, ptr %code, align 8, !dbg !210, !tbaa !6
  %eq151 = icmp eq i64 %code150, 47, !dbg !210
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !210
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !210
  br i1 %cond153, label %then154, label %else155, !dbg !210

then154:                                          ; preds = %merge147
  %call157 = call i64 @fmt_fslash_str(), !dbg !211
  %call158 = call i64 @parsed_string_ok(i64 %call157), !dbg !211
  ret i64 %call158, !dbg !211

else155:                                          ; preds = %merge147
  br label %merge156, !dbg !211

merge156:                                         ; preds = %else155
  %code159 = load i64, ptr %code, align 8, !dbg !211, !tbaa !6
  %eq160 = icmp eq i64 %code159, 92, !dbg !211
  %eq.i64161 = zext i1 %eq160 to i64, !dbg !211
  %cond162 = trunc i64 %eq.i64161 to i1, !dbg !211
  br i1 %cond162, label %then163, label %else164, !dbg !211

then163:                                          ; preds = %merge156
  %call166 = call i64 @fmt_backslash_str(), !dbg !212
  %call167 = call i64 @parsed_string_ok(i64 %call166), !dbg !212
  ret i64 %call167, !dbg !212

else164:                                          ; preds = %merge156
  br label %merge165, !dbg !212

merge165:                                         ; preds = %else164
  %code168 = load i64, ptr %code, align 8, !dbg !212, !tbaa !6
  %lt169 = icmp slt i64 %code168, 32, !dbg !212
  %lt.i64170 = zext i1 %lt169 to i64, !dbg !212
  %cond171 = trunc i64 %lt.i64170 to i1, !dbg !212
  br i1 %cond171, label %then172, label %else173, !dbg !212

then172:                                          ; preds = %merge165
  %p175 = load i64, ptr %p, align 8, !dbg !212, !tbaa !6
  %call176 = call i64 @parser_fail(i64 %p175, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !212
  %call177 = call i64 @parsed_string_err(), !dbg !213
  ret i64 %call177, !dbg !213

else173:                                          ; preds = %merge165
  br label %merge174, !dbg !213

merge174:                                         ; preds = %else173
  %code178 = load i64, ptr %code, align 8, !dbg !213, !tbaa !6
  %le179 = icmp sle i64 %code178, 127, !dbg !213
  %le.i64180 = zext i1 %le179 to i64, !dbg !213
  %cond181 = trunc i64 %le.i64180 to i1, !dbg !213
  br i1 %cond181, label %then182, label %else183, !dbg !213

then182:                                          ; preds = %merge174
  %code185 = load i64, ptr %code, align 8, !dbg !214, !tbaa !6
  %call186 = call i64 @parser_ascii_char(i64 %code185), !dbg !214
  %call187 = call i64 @parsed_string_ok(i64 %call186), !dbg !214
  ret i64 %call187, !dbg !214

else183:                                          ; preds = %merge174
  br label %merge184, !dbg !214

merge184:                                         ; preds = %else183
  %call188 = call i64 @parsed_string_ok(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !215
  ret i64 %call188, !dbg !215
}

define internal i64 @parse_string_raw(i64 %0) !dbg !216 {
entry:
  %p = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %p, align 8, !dbg !215
  %p1 = load i64, ptr %p, align 8, !dbg !215, !tbaa !6
  %call = call i64 @parser_peek(i64 %p1), !dbg !215
  %ne = icmp ne i64 %call, 34, !dbg !215
  %ne.i64 = zext i1 %ne to i64, !dbg !215
  %cond = trunc i64 %ne.i64 to i1, !dbg !215
  br i1 %cond, label %then, label %else, !dbg !215

then:                                             ; preds = %entry
  %p2 = load i64, ptr %p, align 8, !dbg !215, !tbaa !6
  %call3 = call i64 @parser_fail(i64 %p2, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !215
  %call4 = call i64 @parsed_string_err(), !dbg !222
  ret i64 %call4, !dbg !222

else:                                             ; preds = %entry
  br label %merge, !dbg !222

merge:                                            ; preds = %else
  %p5 = load i64, ptr %p, align 8, !dbg !222, !tbaa !6
  %call6 = call i64 @parser_advance(i64 %p5), !dbg !222
  %result = alloca i64, align 8, !dbg !223
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !223, !tbaa !6
    #dbg_declare(ptr %result, !218, !DIExpression(), !224)
  br label %while.cond, !dbg !225

while.cond:                                       ; preds = %merge206, %merge
  br i1 true, label %while.body, label %while.end, !dbg !225

while.body:                                       ; preds = %while.cond
  %p7 = load i64, ptr %p, align 8, !dbg !226, !tbaa !6
  %call8 = call i64 @parser_peek(i64 %p7), !dbg !226
  %ch = alloca i64, align 8, !dbg !226
  store i64 %call8, ptr %ch, align 8, !dbg !226
    #dbg_declare(ptr %ch, !219, !DIExpression(), !227)
  %lt = icmp slt i64 %call8, 0, !dbg !226
  %lt.i64 = zext i1 %lt to i64, !dbg !226
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !226
  br i1 %cond9, label %then10, label %else11, !dbg !226

while.end:                                        ; preds = %while.cond
  %call208 = call i64 @parsed_string_err(), !dbg !228
  ret i64 %call208, !dbg !228

then10:                                           ; preds = %while.body
  %p13 = load i64, ptr %p, align 8, !dbg !226, !tbaa !6
  %call14 = call i64 @parser_fail(i64 %p13, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !226
  %call15 = call i64 @parsed_string_err(), !dbg !229
  ret i64 %call15, !dbg !229

else11:                                           ; preds = %while.body
  br label %merge12, !dbg !229

merge12:                                          ; preds = %else11
  %eq = icmp eq i64 %call8, 34, !dbg !229
  %eq.i64 = zext i1 %eq to i64, !dbg !229
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !229
  br i1 %cond16, label %then17, label %else18, !dbg !229

then17:                                           ; preds = %merge12
  %p20 = load i64, ptr %p, align 8, !dbg !229, !tbaa !6
  %call21 = call i64 @parser_advance(i64 %p20), !dbg !229
  %result22 = load i64, ptr %result, align 8, !dbg !230, !tbaa !6
  %call23 = call i64 @parsed_string_ok(i64 %result22), !dbg !230
  ret i64 %call23, !dbg !230

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !230

merge19:                                          ; preds = %else18
  %eq24 = icmp eq i64 %call8, 92, !dbg !230
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !230
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !230
  br i1 %cond26, label %then27, label %else28, !dbg !230

then27:                                           ; preds = %merge19
  %p30 = load i64, ptr %p, align 8, !dbg !230, !tbaa !6
  %call31 = call i64 @parser_advance(i64 %p30), !dbg !230
  %p32 = load i64, ptr %p, align 8, !dbg !231, !tbaa !6
  %call33 = call i64 @parser_peek(i64 %p32), !dbg !231
  %esc = alloca i64, align 8, !dbg !231
  store i64 %call33, ptr %esc, align 8, !dbg !231
    #dbg_declare(ptr %esc, !220, !DIExpression(), !232)
  %lt34 = icmp slt i64 %call33, 0, !dbg !231
  %lt.i6435 = zext i1 %lt34 to i64, !dbg !231
  %cond36 = trunc i64 %lt.i6435 to i1, !dbg !231
  br i1 %cond36, label %then37, label %else38, !dbg !231

else28:                                           ; preds = %merge19
  %lt172 = icmp slt i64 %call8, 32, !dbg !233
  %lt.i64173 = zext i1 %lt172 to i64, !dbg !233
  %cond174 = trunc i64 %lt.i64173 to i1, !dbg !233
  br i1 %cond174, label %then175, label %else176, !dbg !233

merge29:                                          ; preds = %merge177, %merge48
  %ifval199 = phi i64 [ %ifval171, %merge48 ], [ %call198, %merge177 ], !dbg !234
  %p200 = load i64, ptr %p, align 8, !dbg !234, !tbaa !6
  %s.ptr201 = inttoptr i64 %p200 to ptr, !dbg !234
  %field202 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr201, i32 0, i32 7, !dbg !234
  %has_error = load i64, ptr %field202, align 8, !dbg !234
  %cond203 = trunc i64 %has_error to i1, !dbg !234
  br i1 %cond203, label %then204, label %else205, !dbg !234

then37:                                           ; preds = %then27
  %p40 = load i64, ptr %p, align 8, !dbg !231, !tbaa !6
  %call41 = call i64 @parser_fail(i64 %p40, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !231
  %call42 = call i64 @parsed_string_err(), !dbg !235
  ret i64 %call42, !dbg !235

else38:                                           ; preds = %then27
  br label %merge39, !dbg !235

merge39:                                          ; preds = %else38
  %eq43 = icmp eq i64 %call33, 34, !dbg !235
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !235
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !235
  br i1 %cond45, label %then46, label %else47, !dbg !235

then46:                                           ; preds = %merge39
  %result49 = load i64, ptr %result, align 8, !dbg !236, !tbaa !6
  %p50 = load i64, ptr %p, align 8, !dbg !236, !tbaa !6
  %s.ptr = inttoptr i64 %p50 to ptr, !dbg !236
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !236
  %input = load i64, ptr %field, align 8, !dbg !236
  %p51 = load i64, ptr %p, align 8, !dbg !236, !tbaa !6
  %s.ptr52 = inttoptr i64 %p51 to ptr, !dbg !236
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 2, !dbg !236
  %pos = load i64, ptr %field53, align 8, !dbg !236
  %p54 = load i64, ptr %p, align 8, !dbg !236, !tbaa !6
  %s.ptr55 = inttoptr i64 %p54 to ptr, !dbg !236
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 2, !dbg !236
  %pos57 = load i64, ptr %field56, align 8, !dbg !236
  %add = add i64 %pos57, 1, !dbg !236
  %call58 = call i64 @slice(i64 %input, i64 %pos, i64 %add), !dbg !236
  %call59 = call i64 @json_naive_scat(i64 %result49, i64 %call58), !dbg !236
  store i64 %call59, ptr %result, align 8, !dbg !236, !tbaa !6
  %p60 = load i64, ptr %p, align 8, !dbg !236, !tbaa !6
  %call61 = call i64 @parser_advance(i64 %p60), !dbg !236
  br label %merge48, !dbg !236

else47:                                           ; preds = %merge39
  %eq62 = icmp eq i64 %call33, 92, !dbg !236
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !236
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !236
  br i1 %cond64, label %then65, label %else66, !dbg !236

merge48:                                          ; preds = %merge67, %then46
  %ifval171 = phi i64 [ %call61, %then46 ], [ %ifval170, %merge67 ], !dbg !233
  br label %merge29, !dbg !233

then65:                                           ; preds = %else47
  %result68 = load i64, ptr %result, align 8, !dbg !237, !tbaa !6
  %call69 = call i64 @fmt_backslash_str(), !dbg !237
  %call70 = call i64 @json_naive_scat(i64 %result68, i64 %call69), !dbg !237
  store i64 %call70, ptr %result, align 8, !dbg !237, !tbaa !6
  %p71 = load i64, ptr %p, align 8, !dbg !237, !tbaa !6
  %call72 = call i64 @parser_advance(i64 %p71), !dbg !237
  br label %merge67, !dbg !237

else66:                                           ; preds = %else47
  %eq73 = icmp eq i64 %call33, 47, !dbg !237
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !237
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !237
  br i1 %cond75, label %then76, label %else77, !dbg !237

merge67:                                          ; preds = %merge78, %then65
  %ifval170 = phi i64 [ %call72, %then65 ], [ %ifval169, %merge78 ], !dbg !233
  br label %merge48, !dbg !233

then76:                                           ; preds = %else66
  %result79 = load i64, ptr %result, align 8, !dbg !238, !tbaa !6
  %call80 = call i64 @fmt_fslash_str(), !dbg !238
  %call81 = call i64 @json_naive_scat(i64 %result79, i64 %call80), !dbg !238
  store i64 %call81, ptr %result, align 8, !dbg !238, !tbaa !6
  %p82 = load i64, ptr %p, align 8, !dbg !238, !tbaa !6
  %call83 = call i64 @parser_advance(i64 %p82), !dbg !238
  br label %merge78, !dbg !238

else77:                                           ; preds = %else66
  %eq84 = icmp eq i64 %call33, 98, !dbg !238
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !238
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !238
  br i1 %cond86, label %then87, label %else88, !dbg !238

merge78:                                          ; preds = %merge89, %then76
  %ifval169 = phi i64 [ %call83, %then76 ], [ %ifval168, %merge89 ], !dbg !233
  br label %merge67, !dbg !233

then87:                                           ; preds = %else77
  %result90 = load i64, ptr %result, align 8, !dbg !239, !tbaa !6
  %call91 = call i64 @fmt_backspace_str(), !dbg !239
  %call92 = call i64 @json_naive_scat(i64 %result90, i64 %call91), !dbg !239
  store i64 %call92, ptr %result, align 8, !dbg !239, !tbaa !6
  %p93 = load i64, ptr %p, align 8, !dbg !239, !tbaa !6
  %call94 = call i64 @parser_advance(i64 %p93), !dbg !239
  br label %merge89, !dbg !239

else88:                                           ; preds = %else77
  %eq95 = icmp eq i64 %call33, 102, !dbg !239
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !239
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !239
  br i1 %cond97, label %then98, label %else99, !dbg !239

merge89:                                          ; preds = %merge100, %then87
  %ifval168 = phi i64 [ %call94, %then87 ], [ %ifval167, %merge100 ], !dbg !233
  br label %merge78, !dbg !233

then98:                                           ; preds = %else88
  %result101 = load i64, ptr %result, align 8, !dbg !240, !tbaa !6
  %call102 = call i64 @fmt_formfeed_str(), !dbg !240
  %call103 = call i64 @json_naive_scat(i64 %result101, i64 %call102), !dbg !240
  store i64 %call103, ptr %result, align 8, !dbg !240, !tbaa !6
  %p104 = load i64, ptr %p, align 8, !dbg !240, !tbaa !6
  %call105 = call i64 @parser_advance(i64 %p104), !dbg !240
  br label %merge100, !dbg !240

else99:                                           ; preds = %else88
  %eq106 = icmp eq i64 %call33, 110, !dbg !240
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !240
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !240
  br i1 %cond108, label %then109, label %else110, !dbg !240

merge100:                                         ; preds = %merge111, %then98
  %ifval167 = phi i64 [ %call105, %then98 ], [ %ifval166, %merge111 ], !dbg !233
  br label %merge89, !dbg !233

then109:                                          ; preds = %else99
  %result112 = load i64, ptr %result, align 8, !dbg !241, !tbaa !6
  %call113 = call i64 @fmt_newline_str(), !dbg !241
  %call114 = call i64 @json_naive_scat(i64 %result112, i64 %call113), !dbg !241
  store i64 %call114, ptr %result, align 8, !dbg !241, !tbaa !6
  %p115 = load i64, ptr %p, align 8, !dbg !241, !tbaa !6
  %call116 = call i64 @parser_advance(i64 %p115), !dbg !241
  br label %merge111, !dbg !241

else110:                                          ; preds = %else99
  %eq117 = icmp eq i64 %call33, 114, !dbg !241
  %eq.i64118 = zext i1 %eq117 to i64, !dbg !241
  %cond119 = trunc i64 %eq.i64118 to i1, !dbg !241
  br i1 %cond119, label %then120, label %else121, !dbg !241

merge111:                                         ; preds = %merge122, %then109
  %ifval166 = phi i64 [ %call116, %then109 ], [ %ifval165, %merge122 ], !dbg !233
  br label %merge100, !dbg !233

then120:                                          ; preds = %else110
  %result123 = load i64, ptr %result, align 8, !dbg !242, !tbaa !6
  %call124 = call i64 @fmt_cr_str(), !dbg !242
  %call125 = call i64 @json_naive_scat(i64 %result123, i64 %call124), !dbg !242
  store i64 %call125, ptr %result, align 8, !dbg !242, !tbaa !6
  %p126 = load i64, ptr %p, align 8, !dbg !242, !tbaa !6
  %call127 = call i64 @parser_advance(i64 %p126), !dbg !242
  br label %merge122, !dbg !242

else121:                                          ; preds = %else110
  %eq128 = icmp eq i64 %call33, 116, !dbg !242
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !242
  %cond130 = trunc i64 %eq.i64129 to i1, !dbg !242
  br i1 %cond130, label %then131, label %else132, !dbg !242

merge122:                                         ; preds = %merge133, %then120
  %ifval165 = phi i64 [ %call127, %then120 ], [ %ifval, %merge133 ], !dbg !233
  br label %merge111, !dbg !233

then131:                                          ; preds = %else121
  %result134 = load i64, ptr %result, align 8, !dbg !243, !tbaa !6
  %call135 = call i64 @fmt_tab_str(), !dbg !243
  %call136 = call i64 @json_naive_scat(i64 %result134, i64 %call135), !dbg !243
  store i64 %call136, ptr %result, align 8, !dbg !243, !tbaa !6
  %p137 = load i64, ptr %p, align 8, !dbg !243, !tbaa !6
  %call138 = call i64 @parser_advance(i64 %p137), !dbg !243
  br label %merge133, !dbg !243

else132:                                          ; preds = %else121
  %eq139 = icmp eq i64 %call33, 117, !dbg !243
  %eq.i64140 = zext i1 %eq139 to i64, !dbg !243
  %cond141 = trunc i64 %eq.i64140 to i1, !dbg !243
  br i1 %cond141, label %then142, label %else143, !dbg !243

merge133:                                         ; preds = %merge144, %then131
  %ifval = phi i64 [ %call138, %then131 ], [ %call161, %merge144 ], !dbg !233
  br label %merge122, !dbg !233

then142:                                          ; preds = %else132
  %p145 = load i64, ptr %p, align 8, !dbg !243, !tbaa !6
  %call146 = call i64 @parser_advance(i64 %p145), !dbg !243
  %p147 = load i64, ptr %p, align 8, !dbg !244, !tbaa !6
  %call148 = call i64 @parse_unicode_escape(i64 %p147), !dbg !244
  %decoded = alloca i64, align 8, !dbg !244
  store i64 %call148, ptr %decoded, align 8, !dbg !244
    #dbg_declare(ptr %decoded, !221, !DIExpression(), !245)
  %s.ptr149 = inttoptr i64 %call148 to ptr, !dbg !244
  %field150 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr149, i32 0, i32 1, !dbg !244
  %ok = load i64, ptr %field150, align 8, !dbg !244
  %eq151 = icmp eq i64 %ok, 0, !dbg !244
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !244
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !244
  br i1 %cond153, label %then154, label %else155, !dbg !244

else143:                                          ; preds = %else132
  %p162 = load i64, ptr %p, align 8, !dbg !246, !tbaa !6
  %call163 = call i64 @parser_fail(i64 %p162, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !246
  %call164 = call i64 @parsed_string_err(), !dbg !233
  ret i64 %call164, !dbg !233

merge144:                                         ; preds = %merge156
  br label %merge133, !dbg !233

then154:                                          ; preds = %then142
  %call157 = call i64 @parsed_string_err(), !dbg !247
  ret i64 %call157, !dbg !247

else155:                                          ; preds = %then142
  br label %merge156, !dbg !247

merge156:                                         ; preds = %else155
  %result158 = load i64, ptr %result, align 8, !dbg !246, !tbaa !6
  %s.ptr159 = inttoptr i64 %call148 to ptr, !dbg !246
  %field160 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr159, i32 0, i32 0, !dbg !246
  %value = load i64, ptr %field160, align 8, !dbg !246
  %call161 = call i64 @json_naive_scat(i64 %result158, i64 %value), !dbg !246
  store i64 %call161, ptr %result, align 8, !dbg !246, !tbaa !6
  br label %merge144, !dbg !246

then175:                                          ; preds = %else28
  %p178 = load i64, ptr %p, align 8, !dbg !233, !tbaa !6
  %call179 = call i64 @parser_fail(i64 %p178, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !233
  %call180 = call i64 @parsed_string_err(), !dbg !248
  ret i64 %call180, !dbg !248

else176:                                          ; preds = %else28
  br label %merge177, !dbg !248

merge177:                                         ; preds = %else176
  %result181 = load i64, ptr %result, align 8, !dbg !234, !tbaa !6
  %p182 = load i64, ptr %p, align 8, !dbg !234, !tbaa !6
  %s.ptr183 = inttoptr i64 %p182 to ptr, !dbg !234
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr183, i32 0, i32 0, !dbg !234
  %input185 = load i64, ptr %field184, align 8, !dbg !234
  %p186 = load i64, ptr %p, align 8, !dbg !234, !tbaa !6
  %s.ptr187 = inttoptr i64 %p186 to ptr, !dbg !234
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr187, i32 0, i32 2, !dbg !234
  %pos189 = load i64, ptr %field188, align 8, !dbg !234
  %p190 = load i64, ptr %p, align 8, !dbg !234, !tbaa !6
  %s.ptr191 = inttoptr i64 %p190 to ptr, !dbg !234
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 2, !dbg !234
  %pos193 = load i64, ptr %field192, align 8, !dbg !234
  %add194 = add i64 %pos193, 1, !dbg !234
  %call195 = call i64 @slice(i64 %input185, i64 %pos189, i64 %add194), !dbg !234
  %call196 = call i64 @json_naive_scat(i64 %result181, i64 %call195), !dbg !234
  store i64 %call196, ptr %result, align 8, !dbg !234, !tbaa !6
  %p197 = load i64, ptr %p, align 8, !dbg !234, !tbaa !6
  %call198 = call i64 @parser_advance(i64 %p197), !dbg !234
  br label %merge29, !dbg !234

then204:                                          ; preds = %merge29
  %call207 = call i64 @parsed_string_err(), !dbg !249
  ret i64 %call207, !dbg !249

else205:                                          ; preds = %merge29
  br label %merge206, !dbg !249

merge206:                                         ; preds = %else205
  br label %while.cond, !dbg !249
}

define internal i64 @parse_string(i64 %0) !dbg !250 {
entry:
  %p = alloca i64, align 8, !dbg !228
  store i64 %0, ptr %p, align 8, !dbg !228
  %p1 = load i64, ptr %p, align 8, !dbg !253, !tbaa !6
  %call = call i64 @parse_string_raw(i64 %p1), !dbg !253
  %parsed = alloca i64, align 8, !dbg !253
  store i64 %call, ptr %parsed, align 8, !dbg !253
    #dbg_declare(ptr %parsed, !252, !DIExpression(), !254)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !253
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !253
  %ok = load i64, ptr %field, align 8, !dbg !253
  %eq = icmp eq i64 %ok, 0, !dbg !253
  %eq.i64 = zext i1 %eq to i64, !dbg !253
  %cond = trunc i64 %eq.i64 to i1, !dbg !253
  br i1 %cond, label %then, label %else, !dbg !253

then:                                             ; preds = %entry
  %call2 = call i64 @parsed_value_err(), !dbg !255
  ret i64 %call2, !dbg !255

else:                                             ; preds = %entry
  br label %merge, !dbg !255

merge:                                            ; preds = %else
  %s.ptr3 = inttoptr i64 %call to ptr, !dbg !256
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !256
  %value = load i64, ptr %field4, align 8, !dbg !256
  %call5 = call i64 @jv_string(i64 %value), !dbg !256
  %call6 = call i64 @parsed_value_ok(i64 %call5), !dbg !256
  ret i64 %call6, !dbg !256
}

define internal i64 @parse_number(i64 %0) !dbg !257 {
entry:
  %p = alloca i64, align 8, !dbg !256
  store i64 %0, ptr %p, align 8, !dbg !256
  %negative = alloca i64, align 8, !dbg !276
  store i64 0, ptr %negative, align 8, !dbg !276, !tbaa !6
    #dbg_declare(ptr %negative, !259, !DIExpression(), !277)
  %p1 = load i64, ptr %p, align 8, !dbg !276, !tbaa !6
  %call = call i64 @parser_peek(i64 %p1), !dbg !276
  %eq = icmp eq i64 %call, 45, !dbg !276
  %eq.i64 = zext i1 %eq to i64, !dbg !276
  %cond = trunc i64 %eq.i64 to i1, !dbg !276
  br i1 %cond, label %then, label %else, !dbg !276

then:                                             ; preds = %entry
  store i64 1, ptr %negative, align 8, !dbg !278, !tbaa !6
  %p2 = load i64, ptr %p, align 8, !dbg !278, !tbaa !6
  %call3 = call i64 @parser_advance(i64 %p2), !dbg !278
  br label %merge, !dbg !278

else:                                             ; preds = %entry
  br label %merge, !dbg !278

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !278
  %p4 = load i64, ptr %p, align 8, !dbg !279, !tbaa !6
  %call5 = call i64 @parser_peek(i64 %p4), !dbg !279
  %first = alloca i64, align 8, !dbg !279
  store i64 %call5, ptr %first, align 8, !dbg !279
    #dbg_declare(ptr %first, !260, !DIExpression(), !280)
  %lt = icmp slt i64 %call5, 0, !dbg !279
  %lt.i64 = zext i1 %lt to i64, !dbg !279
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !279
  br i1 %cond6, label %then7, label %else8, !dbg !279

then7:                                            ; preds = %merge
  %p10 = load i64, ptr %p, align 8, !dbg !279, !tbaa !6
  %call11 = call i64 @parser_fail(i64 %p10, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !279
  %call12 = call i64 @parsed_value_err(), !dbg !281
  ret i64 %call12, !dbg !281

else8:                                            ; preds = %merge
  br label %merge9, !dbg !281

merge9:                                           ; preds = %else8
  %call13 = call i64 @parser_is_digit(i64 %call5), !dbg !281
  %eq14 = icmp eq i64 %call13, 0, !dbg !281
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !281
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !281
  br i1 %cond16, label %then17, label %else18, !dbg !281

then17:                                           ; preds = %merge9
  %p20 = load i64, ptr %p, align 8, !dbg !281, !tbaa !6
  %call21 = call i64 @parser_fail(i64 %p20, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !281
  %call22 = call i64 @parsed_value_err(), !dbg !282
  ret i64 %call22, !dbg !282

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !282

merge19:                                          ; preds = %else18
  %int_value = alloca i64, align 8, !dbg !283
  store i64 0, ptr %int_value, align 8, !dbg !283, !tbaa !6
    #dbg_declare(ptr %int_value, !261, !DIExpression(), !284)
  %int_part = alloca i64, align 8, !dbg !285
  store i64 0, ptr %int_part, align 8, !dbg !285, !tbaa !6
    #dbg_declare(ptr %int_part, !262, !DIExpression(), !286)
  %eq23 = icmp eq i64 %call5, 48, !dbg !285
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !285
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !285
  br i1 %cond25, label %then26, label %else27, !dbg !285

then26:                                           ; preds = %merge19
  %p29 = load i64, ptr %p, align 8, !dbg !285, !tbaa !6
  %call30 = call i64 @parser_advance(i64 %p29), !dbg !285
  %p31 = load i64, ptr %p, align 8, !dbg !285, !tbaa !6
  %call32 = call i64 @parser_peek(i64 %p31), !dbg !285
  %call33 = call i64 @parser_is_digit(i64 %call32), !dbg !285
  %cond34 = trunc i64 %call33 to i1, !dbg !285
  br i1 %cond34, label %then35, label %else36, !dbg !285

else27:                                           ; preds = %merge19
  %int_digits = alloca i64, align 8, !dbg !287
  store i64 0, ptr %int_digits, align 8, !dbg !287, !tbaa !6
    #dbg_declare(ptr %int_digits, !263, !DIExpression(), !288)
  br label %while.cond, !dbg !289

merge28:                                          ; preds = %while.end, %merge37
  %ifval69 = phi i64 [ 0, %merge37 ], [ 0, %while.end ], !dbg !290
  %is_float = alloca i64, align 8, !dbg !291
  store i64 0, ptr %is_float, align 8, !dbg !291, !tbaa !6
    #dbg_declare(ptr %is_float, !265, !DIExpression(), !292)
  %frac_part = alloca i64, align 8, !dbg !293
  store i64 0, ptr %frac_part, align 8, !dbg !293, !tbaa !6
    #dbg_declare(ptr %frac_part, !266, !DIExpression(), !294)
  %frac_div = alloca i64, align 8, !dbg !295
  store i64 4621819117588971520, ptr %frac_div, align 8, !dbg !295, !tbaa !6
    #dbg_declare(ptr %frac_div, !267, !DIExpression(), !296)
  %p70 = load i64, ptr %p, align 8, !dbg !295, !tbaa !6
  %call71 = call i64 @parser_peek(i64 %p70), !dbg !295
  %eq72 = icmp eq i64 %call71, 46, !dbg !295
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !295
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !295
  br i1 %cond74, label %then75, label %else76, !dbg !295

then35:                                           ; preds = %then26
  %p38 = load i64, ptr %p, align 8, !dbg !285, !tbaa !6
  %call39 = call i64 @parser_fail(i64 %p38, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !285
  %call40 = call i64 @parsed_value_err(), !dbg !297
  ret i64 %call40, !dbg !297

else36:                                           ; preds = %then26
  br label %merge37, !dbg !297

merge37:                                          ; preds = %else36
  br label %merge28, !dbg !297

while.cond:                                       ; preds = %merge67, %else27
  %p41 = load i64, ptr %p, align 8, !dbg !289, !tbaa !6
  %call42 = call i64 @parser_peek(i64 %p41), !dbg !289
  %call43 = call i64 @parser_is_digit(i64 %call42), !dbg !289
  %cond44 = trunc i64 %call43 to i1, !dbg !289
  br i1 %cond44, label %while.body, label %while.end, !dbg !289

while.body:                                       ; preds = %while.cond
  %int_digits45 = load i64, ptr %int_digits, align 8, !dbg !298, !tbaa !6
  %add = add i64 %int_digits45, 1, !dbg !298
  store i64 %add, ptr %int_digits, align 8, !dbg !298, !tbaa !6
  %int_digits46 = load i64, ptr %int_digits, align 8, !dbg !298, !tbaa !6
  %gt = icmp sgt i64 %int_digits46, 18, !dbg !298
  %gt.i64 = zext i1 %gt to i64, !dbg !298
  %cond47 = trunc i64 %gt.i64 to i1, !dbg !298
  br i1 %cond47, label %then48, label %else49, !dbg !298

while.end:                                        ; preds = %while.cond
  br label %merge28, !dbg !290

then48:                                           ; preds = %while.body
  %p51 = load i64, ptr %p, align 8, !dbg !298, !tbaa !6
  %call52 = call i64 @parser_fail(i64 %p51, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !298
  %call53 = call i64 @parsed_value_err(), !dbg !299
  ret i64 %call53, !dbg !299

else49:                                           ; preds = %while.body
  br label %merge50, !dbg !299

merge50:                                          ; preds = %else49
  %p54 = load i64, ptr %p, align 8, !dbg !300, !tbaa !6
  %call55 = call i64 @parser_peek(i64 %p54), !dbg !300
  %sub = sub i64 %call55, 48, !dbg !300
  %digit = alloca i64, align 8, !dbg !300
  store i64 %sub, ptr %digit, align 8, !dbg !300
    #dbg_declare(ptr %digit, !264, !DIExpression(), !301)
  %int_value56 = load i64, ptr %int_value, align 8, !dbg !302, !tbaa !6
  %mul = mul i64 %int_value56, 10, !dbg !302
  %add57 = add i64 %mul, %sub, !dbg !302
  store i64 %add57, ptr %int_value, align 8, !dbg !302, !tbaa !6
  %int_part58 = load i64, ptr %int_part, align 8, !dbg !303, !tbaa !6
  %fl = bitcast i64 %int_part58 to double, !dbg !303
  %fmul = fmul double %fl, 1.000000e+01, !dbg !303
  %f.i64 = bitcast double %fmul to i64, !dbg !303
  %fl59 = bitcast i64 %f.i64 to double, !dbg !303
  %fr = bitcast i64 %sub to double, !dbg !303
  %fadd = fadd double %fl59, %fr, !dbg !303
  %f.i6460 = bitcast double %fadd to i64, !dbg !303
  store i64 %f.i6460, ptr %int_part, align 8, !dbg !303, !tbaa !6
  %p61 = load i64, ptr %p, align 8, !dbg !303, !tbaa !6
  %call62 = call i64 @parser_advance(i64 %p61), !dbg !303
  %p63 = load i64, ptr %p, align 8, !dbg !303, !tbaa !6
  %s.ptr = inttoptr i64 %p63 to ptr, !dbg !303
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !303
  %has_error = load i64, ptr %field, align 8, !dbg !303
  %cond64 = trunc i64 %has_error to i1, !dbg !303
  br i1 %cond64, label %then65, label %else66, !dbg !303

then65:                                           ; preds = %merge50
  %call68 = call i64 @parsed_value_err(), !dbg !290
  ret i64 %call68, !dbg !290

else66:                                           ; preds = %merge50
  br label %merge67, !dbg !290

merge67:                                          ; preds = %else66
  br label %while.cond, !dbg !290

then75:                                           ; preds = %merge28
  store i64 1, ptr %is_float, align 8, !dbg !304, !tbaa !6
  %p78 = load i64, ptr %p, align 8, !dbg !304, !tbaa !6
  %call79 = call i64 @parser_advance(i64 %p78), !dbg !304
  %p80 = load i64, ptr %p, align 8, !dbg !304, !tbaa !6
  %call81 = call i64 @parser_peek(i64 %p80), !dbg !304
  %call82 = call i64 @parser_is_digit(i64 %call81), !dbg !304
  %eq83 = icmp eq i64 %call82, 0, !dbg !304
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !304
  %cond85 = trunc i64 %eq.i6484 to i1, !dbg !304
  br i1 %cond85, label %then86, label %else87, !dbg !304

else76:                                           ; preds = %merge28
  br label %merge77, !dbg !305

merge77:                                          ; preds = %else76, %while.end94
  %ifval133 = phi i64 [ 0, %while.end94 ], [ 0, %else76 ], !dbg !305
  %exp_negative = alloca i64, align 8, !dbg !306
  store i64 0, ptr %exp_negative, align 8, !dbg !306, !tbaa !6
    #dbg_declare(ptr %exp_negative, !270, !DIExpression(), !307)
  %exp_value = alloca i64, align 8, !dbg !308
  store i64 0, ptr %exp_value, align 8, !dbg !308, !tbaa !6
    #dbg_declare(ptr %exp_value, !271, !DIExpression(), !309)
  %p134 = load i64, ptr %p, align 8, !dbg !310, !tbaa !6
  %call135 = call i64 @parser_peek(i64 %p134), !dbg !310
  %exp_ch = alloca i64, align 8, !dbg !310
  store i64 %call135, ptr %exp_ch, align 8, !dbg !310
    #dbg_declare(ptr %exp_ch, !272, !DIExpression(), !311)
  %eq136 = icmp eq i64 %call135, 101, !dbg !310
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !310
  %or.l = trunc i64 %eq.i64137 to i1, !dbg !310
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !310

then86:                                           ; preds = %then75
  %p89 = load i64, ptr %p, align 8, !dbg !304, !tbaa !6
  %call90 = call i64 @parser_fail(i64 %p89, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !304
  %call91 = call i64 @parsed_value_err(), !dbg !312
  ret i64 %call91, !dbg !312

else87:                                           ; preds = %then75
  br label %merge88, !dbg !312

merge88:                                          ; preds = %else87
  br label %while.cond92, !dbg !313

while.cond92:                                     ; preds = %merge131, %merge88
  %p95 = load i64, ptr %p, align 8, !dbg !313, !tbaa !6
  %call96 = call i64 @parser_peek(i64 %p95), !dbg !313
  %call97 = call i64 @parser_is_digit(i64 %call96), !dbg !313
  %cond98 = trunc i64 %call97 to i1, !dbg !313
  br i1 %cond98, label %while.body93, label %while.end94, !dbg !313

while.body93:                                     ; preds = %while.cond92
  %p99 = load i64, ptr %p, align 8, !dbg !314, !tbaa !6
  %call100 = call i64 @parser_peek(i64 %p99), !dbg !314
  %sub101 = sub i64 %call100, 48, !dbg !314
  %digit102 = alloca i64, align 8, !dbg !314
  store i64 %sub101, ptr %digit102, align 8, !dbg !314
    #dbg_declare(ptr %digit102, !268, !DIExpression(), !315)
  %fdigit = alloca i64, align 8, !dbg !316
  store i64 0, ptr %fdigit, align 8, !dbg !316, !tbaa !6
    #dbg_declare(ptr %fdigit, !269, !DIExpression(), !317)
  %fdigit103 = load i64, ptr %fdigit, align 8, !dbg !318, !tbaa !6
  %fl104 = bitcast i64 %fdigit103 to double, !dbg !318
  %fr105 = bitcast i64 %sub101 to double, !dbg !318
  %fadd106 = fadd double %fl104, %fr105, !dbg !318
  %f.i64107 = bitcast double %fadd106 to i64, !dbg !318
  store i64 %f.i64107, ptr %fdigit, align 8, !dbg !318, !tbaa !6
  %frac_part108 = load i64, ptr %frac_part, align 8, !dbg !319, !tbaa !6
  %fdigit109 = load i64, ptr %fdigit, align 8, !dbg !319, !tbaa !6
  %frac_div110 = load i64, ptr %frac_div, align 8, !dbg !319, !tbaa !6
  %fl111 = bitcast i64 %fdigit109 to double, !dbg !319
  %fr112 = bitcast i64 %frac_div110 to double, !dbg !319
  %fdiv = fdiv double %fl111, %fr112, !dbg !319
  %f.i64113 = bitcast double %fdiv to i64, !dbg !319
  %fl114 = bitcast i64 %frac_part108 to double, !dbg !319
  %fr115 = bitcast i64 %f.i64113 to double, !dbg !319
  %fadd116 = fadd double %fl114, %fr115, !dbg !319
  %f.i64117 = bitcast double %fadd116 to i64, !dbg !319
  store i64 %f.i64117, ptr %frac_part, align 8, !dbg !319, !tbaa !6
  %frac_div118 = load i64, ptr %frac_div, align 8, !dbg !320, !tbaa !6
  %fl119 = bitcast i64 %frac_div118 to double, !dbg !320
  %fmul120 = fmul double %fl119, 1.000000e+01, !dbg !320
  %f.i64121 = bitcast double %fmul120 to i64, !dbg !320
  store i64 %f.i64121, ptr %frac_div, align 8, !dbg !320, !tbaa !6
  %p122 = load i64, ptr %p, align 8, !dbg !320, !tbaa !6
  %call123 = call i64 @parser_advance(i64 %p122), !dbg !320
  %p124 = load i64, ptr %p, align 8, !dbg !320, !tbaa !6
  %s.ptr125 = inttoptr i64 %p124 to ptr, !dbg !320
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 7, !dbg !320
  %has_error127 = load i64, ptr %field126, align 8, !dbg !320
  %cond128 = trunc i64 %has_error127 to i1, !dbg !320
  br i1 %cond128, label %then129, label %else130, !dbg !320

while.end94:                                      ; preds = %while.cond92
  br label %merge77, !dbg !305

then129:                                          ; preds = %while.body93
  %call132 = call i64 @parsed_value_err(), !dbg !305
  ret i64 %call132, !dbg !305

else130:                                          ; preds = %while.body93
  br label %merge131, !dbg !305

merge131:                                         ; preds = %else130
  br label %while.cond92, !dbg !305

or.rhs:                                           ; preds = %merge77
  %eq138 = icmp eq i64 %call135, 69, !dbg !310
  %eq.i64139 = zext i1 %eq138 to i64, !dbg !310
  br label %or.merge, !dbg !310

or.merge:                                         ; preds = %or.rhs, %merge77
  %or = phi i64 [ 1, %merge77 ], [ %eq.i64139, %or.rhs ], !dbg !310
  %cond140 = trunc i64 %or to i1, !dbg !310
  br i1 %cond140, label %then141, label %else142, !dbg !310

then141:                                          ; preds = %or.merge
  store i64 1, ptr %is_float, align 8, !dbg !321, !tbaa !6
  %p144 = load i64, ptr %p, align 8, !dbg !321, !tbaa !6
  %call145 = call i64 @parser_advance(i64 %p144), !dbg !321
  %p146 = load i64, ptr %p, align 8, !dbg !322, !tbaa !6
  %call147 = call i64 @parser_peek(i64 %p146), !dbg !322
  %sign_ch = alloca i64, align 8, !dbg !322
  store i64 %call147, ptr %sign_ch, align 8, !dbg !322
    #dbg_declare(ptr %sign_ch, !273, !DIExpression(), !323)
  %eq148 = icmp eq i64 %call147, 43, !dbg !322
  %eq.i64149 = zext i1 %eq148 to i64, !dbg !322
  %cond150 = trunc i64 %eq.i64149 to i1, !dbg !322
  br i1 %cond150, label %then151, label %else152, !dbg !322

else142:                                          ; preds = %or.merge
  br label %merge143, !dbg !324

merge143:                                         ; preds = %else142, %merge208
  %ifval210 = phi i64 [ %ifval209, %merge208 ], [ 0, %else142 ], !dbg !324
  %is_float211 = load i64, ptr %is_float, align 8, !dbg !324, !tbaa !6
  %cond212 = trunc i64 %is_float211 to i1, !dbg !324
  br i1 %cond212, label %then213, label %else214, !dbg !324

then151:                                          ; preds = %then141
  %p154 = load i64, ptr %p, align 8, !dbg !322, !tbaa !6
  %call155 = call i64 @parser_advance(i64 %p154), !dbg !322
  br label %merge153, !dbg !322

else152:                                          ; preds = %then141
  %eq156 = icmp eq i64 %call147, 45, !dbg !322
  %eq.i64157 = zext i1 %eq156 to i64, !dbg !322
  %cond158 = trunc i64 %eq.i64157 to i1, !dbg !322
  br i1 %cond158, label %then159, label %else160, !dbg !322

merge153:                                         ; preds = %merge161, %then151
  %ifval165 = phi i64 [ %call155, %then151 ], [ %ifval164, %merge161 ], !dbg !325
  %p166 = load i64, ptr %p, align 8, !dbg !325, !tbaa !6
  %call167 = call i64 @parser_peek(i64 %p166), !dbg !325
  %call168 = call i64 @parser_is_digit(i64 %call167), !dbg !325
  %eq169 = icmp eq i64 %call168, 0, !dbg !325
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !325
  %cond171 = trunc i64 %eq.i64170 to i1, !dbg !325
  br i1 %cond171, label %then172, label %else173, !dbg !325

then159:                                          ; preds = %else152
  store i64 1, ptr %exp_negative, align 8, !dbg !325, !tbaa !6
  %p162 = load i64, ptr %p, align 8, !dbg !325, !tbaa !6
  %call163 = call i64 @parser_advance(i64 %p162), !dbg !325
  br label %merge161, !dbg !325

else160:                                          ; preds = %else152
  br label %merge161, !dbg !325

merge161:                                         ; preds = %else160, %then159
  %ifval164 = phi i64 [ %call163, %then159 ], [ 0, %else160 ], !dbg !325
  br label %merge153, !dbg !325

then172:                                          ; preds = %merge153
  %p175 = load i64, ptr %p, align 8, !dbg !325, !tbaa !6
  %call176 = call i64 @parser_fail(i64 %p175, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !325
  %call177 = call i64 @parsed_value_err(), !dbg !326
  ret i64 %call177, !dbg !326

else173:                                          ; preds = %merge153
  br label %merge174, !dbg !326

merge174:                                         ; preds = %else173
  br label %while.cond178, !dbg !327

while.cond178:                                    ; preds = %merge200, %merge174
  %p181 = load i64, ptr %p, align 8, !dbg !327, !tbaa !6
  %call182 = call i64 @parser_peek(i64 %p181), !dbg !327
  %call183 = call i64 @parser_is_digit(i64 %call182), !dbg !327
  %cond184 = trunc i64 %call183 to i1, !dbg !327
  br i1 %cond184, label %while.body179, label %while.end180, !dbg !327

while.body179:                                    ; preds = %while.cond178
  %exp_value185 = load i64, ptr %exp_value, align 8, !dbg !328, !tbaa !6
  %mul186 = mul i64 %exp_value185, 10, !dbg !328
  %p187 = load i64, ptr %p, align 8, !dbg !328, !tbaa !6
  %call188 = call i64 @parser_peek(i64 %p187), !dbg !328
  %sub189 = sub i64 %call188, 48, !dbg !328
  %add190 = add i64 %mul186, %sub189, !dbg !328
  store i64 %add190, ptr %exp_value, align 8, !dbg !328, !tbaa !6
  %p191 = load i64, ptr %p, align 8, !dbg !328, !tbaa !6
  %call192 = call i64 @parser_advance(i64 %p191), !dbg !328
  %p193 = load i64, ptr %p, align 8, !dbg !328, !tbaa !6
  %s.ptr194 = inttoptr i64 %p193 to ptr, !dbg !328
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 7, !dbg !328
  %has_error196 = load i64, ptr %field195, align 8, !dbg !328
  %cond197 = trunc i64 %has_error196 to i1, !dbg !328
  br i1 %cond197, label %then198, label %else199, !dbg !328

while.end180:                                     ; preds = %while.cond178
  %exp_value202 = load i64, ptr %exp_value, align 8, !dbg !329, !tbaa !6
  %gt203 = icmp sgt i64 %exp_value202, 308, !dbg !329
  %gt.i64204 = zext i1 %gt203 to i64, !dbg !329
  %cond205 = trunc i64 %gt.i64204 to i1, !dbg !329
  br i1 %cond205, label %then206, label %else207, !dbg !329

then198:                                          ; preds = %while.body179
  %call201 = call i64 @parsed_value_err(), !dbg !329
  ret i64 %call201, !dbg !329

else199:                                          ; preds = %while.body179
  br label %merge200, !dbg !329

merge200:                                         ; preds = %else199
  br label %while.cond178, !dbg !329

then206:                                          ; preds = %while.end180
  store i64 308, ptr %exp_value, align 8, !dbg !324, !tbaa !6
  br label %merge208, !dbg !324

else207:                                          ; preds = %while.end180
  br label %merge208, !dbg !324

merge208:                                         ; preds = %else207, %then206
  %ifval209 = phi i64 [ 308, %then206 ], [ 0, %else207 ], !dbg !324
  br label %merge143, !dbg !324

then213:                                          ; preds = %merge143
  %value = alloca i64, align 8, !dbg !330
  %int_part216 = load i64, ptr %int_part, align 8, !dbg !330, !tbaa !6
  %frac_part217 = load i64, ptr %frac_part, align 8, !dbg !330, !tbaa !6
  %fl218 = bitcast i64 %int_part216 to double, !dbg !330
  %fr219 = bitcast i64 %frac_part217 to double, !dbg !330
  %fadd220 = fadd double %fl218, %fr219, !dbg !330
  %f.i64221 = bitcast double %fadd220 to i64, !dbg !330
  store i64 %f.i64221, ptr %value, align 8, !dbg !330, !tbaa !6
    #dbg_declare(ptr %value, !274, !DIExpression(), !331)
  %i = alloca i64, align 8, !dbg !332
  store i64 0, ptr %i, align 8, !dbg !332, !tbaa !6
    #dbg_declare(ptr %i, !275, !DIExpression(), !333)
  br label %while.cond222, !dbg !334

else214:                                          ; preds = %merge143
  br label %merge215, !dbg !335

merge215:                                         ; preds = %else214
  %negative258 = load i64, ptr %negative, align 8, !dbg !335, !tbaa !6
  %cond259 = trunc i64 %negative258 to i1, !dbg !335
  br i1 %cond259, label %then260, label %else261, !dbg !335

while.cond222:                                    ; preds = %merge234, %then213
  %i225 = load i64, ptr %i, align 8, !dbg !334, !tbaa !6
  %exp_value226 = load i64, ptr %exp_value, align 8, !dbg !334, !tbaa !6
  %lt227 = icmp slt i64 %i225, %exp_value226, !dbg !334
  %lt.i64228 = zext i1 %lt227 to i64, !dbg !334
  %cond229 = trunc i64 %lt.i64228 to i1, !dbg !334
  br i1 %cond229, label %while.body223, label %while.end224, !dbg !334

while.body223:                                    ; preds = %while.cond222
  %exp_negative230 = load i64, ptr %exp_negative, align 8, !dbg !334, !tbaa !6
  %cond231 = trunc i64 %exp_negative230 to i1, !dbg !334
  br i1 %cond231, label %then232, label %else233, !dbg !334

while.end224:                                     ; preds = %while.cond222
  %negative246 = load i64, ptr %negative, align 8, !dbg !336, !tbaa !6
  %cond247 = trunc i64 %negative246 to i1, !dbg !336
  br i1 %cond247, label %then248, label %else249, !dbg !336

then232:                                          ; preds = %while.body223
  %value235 = load i64, ptr %value, align 8, !dbg !337, !tbaa !6
  %fl236 = bitcast i64 %value235 to double, !dbg !337
  %fdiv237 = fdiv double %fl236, 1.000000e+01, !dbg !337
  %f.i64238 = bitcast double %fdiv237 to i64, !dbg !337
  store i64 %f.i64238, ptr %value, align 8, !dbg !337, !tbaa !6
  br label %merge234, !dbg !337

else233:                                          ; preds = %while.body223
  %value239 = load i64, ptr %value, align 8, !dbg !338, !tbaa !6
  %fl240 = bitcast i64 %value239 to double, !dbg !338
  %fmul241 = fmul double %fl240, 1.000000e+01, !dbg !338
  %f.i64242 = bitcast double %fmul241 to i64, !dbg !338
  store i64 %f.i64242, ptr %value, align 8, !dbg !338, !tbaa !6
  br label %merge234, !dbg !338

merge234:                                         ; preds = %else233, %then232
  %ifval243 = phi i64 [ %f.i64238, %then232 ], [ %f.i64242, %else233 ], !dbg !338
  %i244 = load i64, ptr %i, align 8, !dbg !336, !tbaa !6
  %add245 = add i64 %i244, 1, !dbg !336
  store i64 %add245, ptr %i, align 8, !dbg !336, !tbaa !6
  br label %while.cond222, !dbg !336

then248:                                          ; preds = %while.end224
  %value251 = load i64, ptr %value, align 8, !dbg !339, !tbaa !6
  %fr252 = bitcast i64 %value251 to double, !dbg !339
  %fsub = fsub double 0.000000e+00, %fr252, !dbg !339
  %f.i64253 = bitcast double %fsub to i64, !dbg !339
  store i64 %f.i64253, ptr %value, align 8, !dbg !339, !tbaa !6
  br label %merge250, !dbg !339

else249:                                          ; preds = %while.end224
  br label %merge250, !dbg !339

merge250:                                         ; preds = %else249, %then248
  %ifval254 = phi i64 [ %f.i64253, %then248 ], [ 0, %else249 ], !dbg !339
  %value255 = load i64, ptr %value, align 8, !dbg !335, !tbaa !6
  %call256 = call i64 @jv_float(i64 %value255), !dbg !335
  %call257 = call i64 @parsed_value_ok(i64 %call256), !dbg !335
  ret i64 %call257, !dbg !335

then260:                                          ; preds = %merge215
  %int_value263 = load i64, ptr %int_value, align 8, !dbg !340, !tbaa !6
  %sub264 = sub i64 0, %int_value263, !dbg !340
  store i64 %sub264, ptr %int_value, align 8, !dbg !340, !tbaa !6
  br label %merge262, !dbg !340

else261:                                          ; preds = %merge215
  br label %merge262, !dbg !340

merge262:                                         ; preds = %else261, %then260
  %ifval265 = phi i64 [ %sub264, %then260 ], [ 0, %else261 ], !dbg !340
  %int_value266 = load i64, ptr %int_value, align 8, !dbg !341, !tbaa !6
  %call267 = call i64 @jv_int(i64 %int_value266), !dbg !341
  %call268 = call i64 @parsed_value_ok(i64 %call267), !dbg !341
  ret i64 %call268, !dbg !341
}

define internal i64 @parse_literal(i64 %0) !dbg !342 {
entry:
  %p = alloca i64, align 8, !dbg !341
  store i64 %0, ptr %p, align 8, !dbg !341
  %p1 = load i64, ptr %p, align 8, !dbg !345, !tbaa !6
  %call = call i64 @parser_peek(i64 %p1), !dbg !345
  %ch = alloca i64, align 8, !dbg !345
  store i64 %call, ptr %ch, align 8, !dbg !345
    #dbg_declare(ptr %ch, !344, !DIExpression(), !346)
  %eq = icmp eq i64 %call, 110, !dbg !345
  %eq.i64 = zext i1 %eq to i64, !dbg !345
  %cond = trunc i64 %eq.i64 to i1, !dbg !345
  br i1 %cond, label %then, label %else, !dbg !345

then:                                             ; preds = %entry
  %p2 = load i64, ptr %p, align 8, !dbg !345, !tbaa !6
  %call3 = call i64 @parser_match_text(i64 %p2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !345
  %eq4 = icmp eq i64 %call3, 0, !dbg !345
  %eq.i645 = zext i1 %eq4 to i64, !dbg !345
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !345
  br i1 %cond6, label %then7, label %else8, !dbg !345

else:                                             ; preds = %entry
  br label %merge, !dbg !347

merge:                                            ; preds = %else
  %eq15 = icmp eq i64 %call, 116, !dbg !347
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !347
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !347
  br i1 %cond17, label %then18, label %else19, !dbg !347

then7:                                            ; preds = %then
  %p10 = load i64, ptr %p, align 8, !dbg !345, !tbaa !6
  %call11 = call i64 @parser_fail(i64 %p10, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !345
  %call12 = call i64 @parsed_value_err(), !dbg !348
  ret i64 %call12, !dbg !348

else8:                                            ; preds = %then
  br label %merge9, !dbg !348

merge9:                                           ; preds = %else8
  %call13 = call i64 @jv_null(), !dbg !347
  %call14 = call i64 @parsed_value_ok(i64 %call13), !dbg !347
  ret i64 %call14, !dbg !347

then18:                                           ; preds = %merge
  %p21 = load i64, ptr %p, align 8, !dbg !347, !tbaa !6
  %call22 = call i64 @parser_match_text(i64 %p21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !347
  %eq23 = icmp eq i64 %call22, 0, !dbg !347
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !347
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !347
  br i1 %cond25, label %then26, label %else27, !dbg !347

else19:                                           ; preds = %merge
  br label %merge20, !dbg !349

merge20:                                          ; preds = %else19
  %eq34 = icmp eq i64 %call, 102, !dbg !349
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !349
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !349
  br i1 %cond36, label %then37, label %else38, !dbg !349

then26:                                           ; preds = %then18
  %p29 = load i64, ptr %p, align 8, !dbg !347, !tbaa !6
  %call30 = call i64 @parser_fail(i64 %p29, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !347
  %call31 = call i64 @parsed_value_err(), !dbg !350
  ret i64 %call31, !dbg !350

else27:                                           ; preds = %then18
  br label %merge28, !dbg !350

merge28:                                          ; preds = %else27
  %call32 = call i64 @jv_bool(i64 1), !dbg !349
  %call33 = call i64 @parsed_value_ok(i64 %call32), !dbg !349
  ret i64 %call33, !dbg !349

then37:                                           ; preds = %merge20
  %p40 = load i64, ptr %p, align 8, !dbg !349, !tbaa !6
  %call41 = call i64 @parser_match_text(i64 %p40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !349
  %eq42 = icmp eq i64 %call41, 0, !dbg !349
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !349
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !349
  br i1 %cond44, label %then45, label %else46, !dbg !349

else38:                                           ; preds = %merge20
  br label %merge39, !dbg !351

merge39:                                          ; preds = %else38
  %p53 = load i64, ptr %p, align 8, !dbg !351, !tbaa !6
  %call54 = call i64 @parser_fail(i64 %p53, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !351
  %call55 = call i64 @parsed_value_err(), !dbg !352
  ret i64 %call55, !dbg !352

then45:                                           ; preds = %then37
  %p48 = load i64, ptr %p, align 8, !dbg !349, !tbaa !6
  %call49 = call i64 @parser_fail(i64 %p48, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !349
  %call50 = call i64 @parsed_value_err(), !dbg !353
  ret i64 %call50, !dbg !353

else46:                                           ; preds = %then37
  br label %merge47, !dbg !353

merge47:                                          ; preds = %else46
  %call51 = call i64 @jv_bool(i64 0), !dbg !351
  %call52 = call i64 @parsed_value_ok(i64 %call51), !dbg !351
  ret i64 %call52, !dbg !351
}

define internal i64 @parse_value(i64 %0) !dbg !354 {
entry:
  %p = alloca i64, align 8, !dbg !358
  store i64 %0, ptr %p, align 8, !dbg !358
  %p1 = load i64, ptr %p, align 8, !dbg !358, !tbaa !6
  %call = call i64 @parser_skip_whitespace(i64 %p1), !dbg !358
  %p2 = load i64, ptr %p, align 8, !dbg !366, !tbaa !6
  %call3 = call i64 @parser_peek(i64 %p2), !dbg !366
  %ch = alloca i64, align 8, !dbg !366
  store i64 %call3, ptr %ch, align 8, !dbg !366
    #dbg_declare(ptr %ch, !356, !DIExpression(), !367)
  %lt = icmp slt i64 %call3, 0, !dbg !366
  %lt.i64 = zext i1 %lt to i64, !dbg !366
  %cond = trunc i64 %lt.i64 to i1, !dbg !366
  br i1 %cond, label %then, label %else, !dbg !366

then:                                             ; preds = %entry
  %p4 = load i64, ptr %p, align 8, !dbg !366, !tbaa !6
  %call5 = call i64 @parser_fail(i64 %p4, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !366
  %call6 = call i64 @parsed_value_err(), !dbg !368
  ret i64 %call6, !dbg !368

else:                                             ; preds = %entry
  br label %merge, !dbg !368

merge:                                            ; preds = %else
  %eq = icmp eq i64 %call3, 123, !dbg !368
  %eq.i64 = zext i1 %eq to i64, !dbg !368
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !368
  br i1 %cond7, label %then8, label %else9, !dbg !368

then8:                                            ; preds = %merge
  %p11 = load i64, ptr %p, align 8, !dbg !369, !tbaa !6
  %call12 = call i64 @parse_object(i64 %p11), !dbg !369
  ret i64 %call12, !dbg !369

else9:                                            ; preds = %merge
  br label %merge10, !dbg !369

merge10:                                          ; preds = %else9
  %eq13 = icmp eq i64 %call3, 91, !dbg !369
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !369
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !369
  br i1 %cond15, label %then16, label %else17, !dbg !369

then16:                                           ; preds = %merge10
  %p19 = load i64, ptr %p, align 8, !dbg !370, !tbaa !6
  %call20 = call i64 @parse_array(i64 %p19), !dbg !370
  ret i64 %call20, !dbg !370

else17:                                           ; preds = %merge10
  br label %merge18, !dbg !370

merge18:                                          ; preds = %else17
  %eq21 = icmp eq i64 %call3, 34, !dbg !370
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !370
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !370
  br i1 %cond23, label %then24, label %else25, !dbg !370

then24:                                           ; preds = %merge18
  %p27 = load i64, ptr %p, align 8, !dbg !371, !tbaa !6
  %call28 = call i64 @parse_string(i64 %p27), !dbg !371
  ret i64 %call28, !dbg !371

else25:                                           ; preds = %merge18
  br label %merge26, !dbg !371

merge26:                                          ; preds = %else25
  %eq29 = icmp eq i64 %call3, 110, !dbg !371
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !371
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !371
  br i1 %cond31, label %then32, label %else33, !dbg !371

then32:                                           ; preds = %merge26
  %p35 = load i64, ptr %p, align 8, !dbg !372, !tbaa !6
  %call36 = call i64 @parse_literal(i64 %p35), !dbg !372
  ret i64 %call36, !dbg !372

else33:                                           ; preds = %merge26
  br label %merge34, !dbg !372

merge34:                                          ; preds = %else33
  %eq37 = icmp eq i64 %call3, 116, !dbg !372
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !372
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !372
  br i1 %cond39, label %then40, label %else41, !dbg !372

then40:                                           ; preds = %merge34
  %p43 = load i64, ptr %p, align 8, !dbg !373, !tbaa !6
  %call44 = call i64 @parse_literal(i64 %p43), !dbg !373
  ret i64 %call44, !dbg !373

else41:                                           ; preds = %merge34
  br label %merge42, !dbg !373

merge42:                                          ; preds = %else41
  %eq45 = icmp eq i64 %call3, 102, !dbg !373
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !373
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !373
  br i1 %cond47, label %then48, label %else49, !dbg !373

then48:                                           ; preds = %merge42
  %p51 = load i64, ptr %p, align 8, !dbg !374, !tbaa !6
  %call52 = call i64 @parse_literal(i64 %p51), !dbg !374
  ret i64 %call52, !dbg !374

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !374

merge50:                                          ; preds = %else49
  %eq53 = icmp eq i64 %call3, 45, !dbg !374
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !374
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !374
  br i1 %cond55, label %then56, label %else57, !dbg !374

then56:                                           ; preds = %merge50
  %p59 = load i64, ptr %p, align 8, !dbg !375, !tbaa !6
  %call60 = call i64 @parse_number(i64 %p59), !dbg !375
  ret i64 %call60, !dbg !375

else57:                                           ; preds = %merge50
  br label %merge58, !dbg !375

merge58:                                          ; preds = %else57
  %call61 = call i64 @parser_is_digit(i64 %call3), !dbg !375
  %cond62 = trunc i64 %call61 to i1, !dbg !375
  br i1 %cond62, label %then63, label %else64, !dbg !375

then63:                                           ; preds = %merge58
  %p66 = load i64, ptr %p, align 8, !dbg !376, !tbaa !6
  %call67 = call i64 @parse_number(i64 %p66), !dbg !376
  ret i64 %call67, !dbg !376

else64:                                           ; preds = %merge58
  br label %merge65, !dbg !376

merge65:                                          ; preds = %else64
  %call68 = call i64 @json_naive_i64_to_str(i64 %call3), !dbg !377
  %call69 = call i64 @json_naive_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 %call68), !dbg !377
  %msg = alloca i64, align 8, !dbg !377
  store i64 %call69, ptr %msg, align 8, !dbg !377
    #dbg_declare(ptr %msg, !357, !DIExpression(), !378)
  %p70 = load i64, ptr %p, align 8, !dbg !377, !tbaa !6
  %call71 = call i64 @parser_fail(i64 %p70, i64 0, i64 %call69), !dbg !377
  %call72 = call i64 @parsed_value_err(), !dbg !379
  ret i64 %call72, !dbg !379
}

define internal i64 @parse_object(i64 %0) !dbg !380 {
entry:
  %p = alloca i64, align 8, !dbg !352
  store i64 %0, ptr %p, align 8, !dbg !352
  %p1 = load i64, ptr %p, align 8, !dbg !352, !tbaa !6
  %call = call i64 @parser_enter_depth(i64 %p1), !dbg !352
  %eq = icmp eq i64 %call, 0, !dbg !352
  %eq.i64 = zext i1 %eq to i64, !dbg !352
  %cond = trunc i64 %eq.i64 to i1, !dbg !352
  br i1 %cond, label %then, label %else, !dbg !352

then:                                             ; preds = %entry
  %call2 = call i64 @parsed_value_err(), !dbg !389
  ret i64 %call2, !dbg !389

else:                                             ; preds = %entry
  br label %merge, !dbg !389

merge:                                            ; preds = %else
  %p3 = load i64, ptr %p, align 8, !dbg !389, !tbaa !6
  %call4 = call i64 @parser_advance(i64 %p3), !dbg !389
  %obj = alloca i64, align 8, !dbg !390
  %call5 = call i64 @json_object_new(), !dbg !390
  store i64 %call5, ptr %obj, align 8, !dbg !390, !tbaa !6
    #dbg_declare(ptr %obj, !382, !DIExpression(), !391)
  %p6 = load i64, ptr %p, align 8, !dbg !390, !tbaa !6
  %call7 = call i64 @parser_skip_whitespace(i64 %p6), !dbg !390
  %p8 = load i64, ptr %p, align 8, !dbg !390, !tbaa !6
  %call9 = call i64 @parser_peek(i64 %p8), !dbg !390
  %eq10 = icmp eq i64 %call9, 125, !dbg !390
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !390
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !390
  br i1 %cond12, label %then13, label %else14, !dbg !390

then13:                                           ; preds = %merge
  %p16 = load i64, ptr %p, align 8, !dbg !390, !tbaa !6
  %call17 = call i64 @parser_advance(i64 %p16), !dbg !390
  %p18 = load i64, ptr %p, align 8, !dbg !392, !tbaa !6
  %s.ptr = inttoptr i64 %p18 to ptr, !dbg !392
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !392
  %objects = load i64, ptr %field, align 8, !dbg !392
  %call19 = call i64 @List.len(i64 %objects), !dbg !392
  %id = alloca i64, align 8, !dbg !392
  store i64 %call19, ptr %id, align 8, !dbg !392
    #dbg_declare(ptr %id, !383, !DIExpression(), !393)
  %p20 = load i64, ptr %p, align 8, !dbg !392, !tbaa !6
  %s.ptr21 = inttoptr i64 %p20 to ptr, !dbg !392
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 9, !dbg !392
  %objects23 = load i64, ptr %field22, align 8, !dbg !392
  %obj24 = load i64, ptr %obj, align 8, !dbg !392, !tbaa !6
  %call25 = call i64 @List.push(i64 %objects23, i64 %obj24), !dbg !392
  %p26 = load i64, ptr %p, align 8, !dbg !392, !tbaa !6
  %call27 = call i64 @parser_leave_depth(i64 %p26), !dbg !392
  %call28 = call i64 @jv_object(i64 %call19), !dbg !394
  %call29 = call i64 @parsed_value_ok(i64 %call28), !dbg !394
  ret i64 %call29, !dbg !394

else14:                                           ; preds = %merge
  br label %merge15, !dbg !394

merge15:                                          ; preds = %else14
  br label %while.cond, !dbg !395

while.cond:                                       ; preds = %merge162, %merge15
  br i1 true, label %while.body, label %while.end, !dbg !395

while.body:                                       ; preds = %while.cond
  %p30 = load i64, ptr %p, align 8, !dbg !395, !tbaa !6
  %call31 = call i64 @parser_peek(i64 %p30), !dbg !395
  %ne = icmp ne i64 %call31, 34, !dbg !395
  %ne.i64 = zext i1 %ne to i64, !dbg !395
  %cond32 = trunc i64 %ne.i64 to i1, !dbg !395
  br i1 %cond32, label %then33, label %else34, !dbg !395

while.end:                                        ; preds = %while.cond
  %p168 = load i64, ptr %p, align 8, !dbg !396, !tbaa !6
  %call169 = call i64 @parser_leave_depth(i64 %p168), !dbg !396
  %call170 = call i64 @parsed_value_err(), !dbg !397
  ret i64 %call170, !dbg !397

then33:                                           ; preds = %while.body
  %p36 = load i64, ptr %p, align 8, !dbg !395, !tbaa !6
  %call37 = call i64 @parser_fail(i64 %p36, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !395
  %p38 = load i64, ptr %p, align 8, !dbg !395, !tbaa !6
  %call39 = call i64 @parser_leave_depth(i64 %p38), !dbg !395
  %call40 = call i64 @parsed_value_err(), !dbg !398
  ret i64 %call40, !dbg !398

else34:                                           ; preds = %while.body
  br label %merge35, !dbg !398

merge35:                                          ; preds = %else34
  %p41 = load i64, ptr %p, align 8, !dbg !399, !tbaa !6
  %call42 = call i64 @parse_string_raw(i64 %p41), !dbg !399
  %key = alloca i64, align 8, !dbg !399
  store i64 %call42, ptr %key, align 8, !dbg !399
    #dbg_declare(ptr %key, !384, !DIExpression(), !400)
  %s.ptr43 = inttoptr i64 %call42 to ptr, !dbg !399
  %field44 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !399
  %ok = load i64, ptr %field44, align 8, !dbg !399
  %eq45 = icmp eq i64 %ok, 0, !dbg !399
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !399
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !399
  br i1 %cond47, label %then48, label %else49, !dbg !399

then48:                                           ; preds = %merge35
  %p51 = load i64, ptr %p, align 8, !dbg !399, !tbaa !6
  %call52 = call i64 @parser_leave_depth(i64 %p51), !dbg !399
  %call53 = call i64 @parsed_value_err(), !dbg !401
  ret i64 %call53, !dbg !401

else49:                                           ; preds = %merge35
  br label %merge50, !dbg !401

merge50:                                          ; preds = %else49
  %p54 = load i64, ptr %p, align 8, !dbg !401, !tbaa !6
  %call55 = call i64 @parser_skip_whitespace(i64 %p54), !dbg !401
  %p56 = load i64, ptr %p, align 8, !dbg !401, !tbaa !6
  %call57 = call i64 @parser_peek(i64 %p56), !dbg !401
  %ne58 = icmp ne i64 %call57, 58, !dbg !401
  %ne.i6459 = zext i1 %ne58 to i64, !dbg !401
  %cond60 = trunc i64 %ne.i6459 to i1, !dbg !401
  br i1 %cond60, label %then61, label %else62, !dbg !401

then61:                                           ; preds = %merge50
  %p64 = load i64, ptr %p, align 8, !dbg !401, !tbaa !6
  %call65 = call i64 @parser_fail(i64 %p64, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !401
  %p66 = load i64, ptr %p, align 8, !dbg !401, !tbaa !6
  %call67 = call i64 @parser_leave_depth(i64 %p66), !dbg !401
  %call68 = call i64 @parsed_value_err(), !dbg !402
  ret i64 %call68, !dbg !402

else62:                                           ; preds = %merge50
  br label %merge63, !dbg !402

merge63:                                          ; preds = %else62
  %p69 = load i64, ptr %p, align 8, !dbg !402, !tbaa !6
  %call70 = call i64 @parser_advance(i64 %p69), !dbg !402
  %p71 = load i64, ptr %p, align 8, !dbg !403, !tbaa !6
  %call72 = call i64 @parse_value(i64 %p71), !dbg !403
  %value = alloca i64, align 8, !dbg !403
  store i64 %call72, ptr %value, align 8, !dbg !403
    #dbg_declare(ptr %value, !385, !DIExpression(), !404)
  %s.ptr73 = inttoptr i64 %call72 to ptr, !dbg !403
  %field74 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr73, i32 0, i32 1, !dbg !403
  %ok75 = load i64, ptr %field74, align 8, !dbg !403
  %eq76 = icmp eq i64 %ok75, 0, !dbg !403
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !403
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !403
  br i1 %cond78, label %then79, label %else80, !dbg !403

then79:                                           ; preds = %merge63
  %p82 = load i64, ptr %p, align 8, !dbg !403, !tbaa !6
  %call83 = call i64 @parser_leave_depth(i64 %p82), !dbg !403
  %call84 = call i64 @parsed_value_err(), !dbg !405
  ret i64 %call84, !dbg !405

else80:                                           ; preds = %merge63
  br label %merge81, !dbg !405

merge81:                                          ; preds = %else80
  %obj85 = load i64, ptr %obj, align 8, !dbg !405, !tbaa !6
  %ref = load ptr, ptr %obj, align 8, !dbg !405, !tbaa !406
  %s.ptr86 = inttoptr i64 %call42 to ptr, !dbg !405
  %field87 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr86, i32 0, i32 0, !dbg !405
  %value88 = load i64, ptr %field87, align 8, !dbg !405
  %call89 = call i64 @json_object_has(ptr %ref, i64 %value88), !dbg !405
  %cond90 = trunc i64 %call89 to i1, !dbg !405
  br i1 %cond90, label %then91, label %else92, !dbg !405

then91:                                           ; preds = %merge81
  %s.ptr94 = inttoptr i64 %call42 to ptr, !dbg !408
  %field95 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr94, i32 0, i32 0, !dbg !408
  %value96 = load i64, ptr %field95, align 8, !dbg !408
  %call97 = call i64 @json_naive_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 %value96), !dbg !408
  %msg = alloca i64, align 8, !dbg !408
  store i64 %call97, ptr %msg, align 8, !dbg !408
    #dbg_declare(ptr %msg, !386, !DIExpression(), !409)
  %p98 = load i64, ptr %p, align 8, !dbg !408, !tbaa !6
  %call99 = call i64 @parser_fail(i64 %p98, i64 5, i64 %call97), !dbg !408
  %p100 = load i64, ptr %p, align 8, !dbg !408, !tbaa !6
  %call101 = call i64 @parser_leave_depth(i64 %p100), !dbg !408
  %call102 = call i64 @parsed_value_err(), !dbg !410
  ret i64 %call102, !dbg !410

else92:                                           ; preds = %merge81
  br label %merge93, !dbg !410

merge93:                                          ; preds = %else92
  %obj103 = load i64, ptr %obj, align 8, !dbg !410, !tbaa !6
  %ref104 = load ptr, ptr %obj, align 8, !dbg !410, !tbaa !406
  %s.ptr105 = inttoptr i64 %call42 to ptr, !dbg !410
  %field106 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr105, i32 0, i32 0, !dbg !410
  %value107 = load i64, ptr %field106, align 8, !dbg !410
  %s.ptr108 = inttoptr i64 %call72 to ptr, !dbg !410
  %field109 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr108, i32 0, i32 0, !dbg !410
  %value110 = load i64, ptr %field109, align 8, !dbg !410
  %call111 = call i64 @json_object_set(ptr %ref104, i64 %value107, i64 %value110), !dbg !410
  %p112 = load i64, ptr %p, align 8, !dbg !410, !tbaa !6
  %call113 = call i64 @parser_skip_whitespace(i64 %p112), !dbg !410
  %p114 = load i64, ptr %p, align 8, !dbg !411, !tbaa !6
  %call115 = call i64 @parser_peek(i64 %p114), !dbg !411
  %next = alloca i64, align 8, !dbg !411
  store i64 %call115, ptr %next, align 8, !dbg !411
    #dbg_declare(ptr %next, !387, !DIExpression(), !412)
  %eq116 = icmp eq i64 %call115, 125, !dbg !411
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !411
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !411
  br i1 %cond118, label %then119, label %else120, !dbg !411

then119:                                          ; preds = %merge93
  %p122 = load i64, ptr %p, align 8, !dbg !411, !tbaa !6
  %call123 = call i64 @parser_advance(i64 %p122), !dbg !411
  %p124 = load i64, ptr %p, align 8, !dbg !413, !tbaa !6
  %s.ptr125 = inttoptr i64 %p124 to ptr, !dbg !413
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 9, !dbg !413
  %objects127 = load i64, ptr %field126, align 8, !dbg !413
  %call128 = call i64 @List.len(i64 %objects127), !dbg !413
  %id129 = alloca i64, align 8, !dbg !413
  store i64 %call128, ptr %id129, align 8, !dbg !413
    #dbg_declare(ptr %id129, !388, !DIExpression(), !414)
  %p130 = load i64, ptr %p, align 8, !dbg !413, !tbaa !6
  %s.ptr131 = inttoptr i64 %p130 to ptr, !dbg !413
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 9, !dbg !413
  %objects133 = load i64, ptr %field132, align 8, !dbg !413
  %obj134 = load i64, ptr %obj, align 8, !dbg !413, !tbaa !6
  %call135 = call i64 @List.push(i64 %objects133, i64 %obj134), !dbg !413
  %p136 = load i64, ptr %p, align 8, !dbg !413, !tbaa !6
  %call137 = call i64 @parser_leave_depth(i64 %p136), !dbg !413
  %call138 = call i64 @jv_object(i64 %call128), !dbg !415
  %call139 = call i64 @parsed_value_ok(i64 %call138), !dbg !415
  ret i64 %call139, !dbg !415

else120:                                          ; preds = %merge93
  br label %merge121, !dbg !415

merge121:                                         ; preds = %else120
  %ne140 = icmp ne i64 %call115, 44, !dbg !415
  %ne.i64141 = zext i1 %ne140 to i64, !dbg !415
  %cond142 = trunc i64 %ne.i64141 to i1, !dbg !415
  br i1 %cond142, label %then143, label %else144, !dbg !415

then143:                                          ; preds = %merge121
  %p146 = load i64, ptr %p, align 8, !dbg !415, !tbaa !6
  %call147 = call i64 @parser_fail(i64 %p146, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !415
  %p148 = load i64, ptr %p, align 8, !dbg !415, !tbaa !6
  %call149 = call i64 @parser_leave_depth(i64 %p148), !dbg !415
  %call150 = call i64 @parsed_value_err(), !dbg !416
  ret i64 %call150, !dbg !416

else144:                                          ; preds = %merge121
  br label %merge145, !dbg !416

merge145:                                         ; preds = %else144
  %p151 = load i64, ptr %p, align 8, !dbg !416, !tbaa !6
  %call152 = call i64 @parser_advance(i64 %p151), !dbg !416
  %p153 = load i64, ptr %p, align 8, !dbg !416, !tbaa !6
  %call154 = call i64 @parser_skip_whitespace(i64 %p153), !dbg !416
  %p155 = load i64, ptr %p, align 8, !dbg !416, !tbaa !6
  %call156 = call i64 @parser_peek(i64 %p155), !dbg !416
  %eq157 = icmp eq i64 %call156, 125, !dbg !416
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !416
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !416
  br i1 %cond159, label %then160, label %else161, !dbg !416

then160:                                          ; preds = %merge145
  %p163 = load i64, ptr %p, align 8, !dbg !416, !tbaa !6
  %call164 = call i64 @parser_fail(i64 %p163, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !416
  %p165 = load i64, ptr %p, align 8, !dbg !416, !tbaa !6
  %call166 = call i64 @parser_leave_depth(i64 %p165), !dbg !416
  %call167 = call i64 @parsed_value_err(), !dbg !396
  ret i64 %call167, !dbg !396

else161:                                          ; preds = %merge145
  br label %merge162, !dbg !396

merge162:                                         ; preds = %else161
  br label %while.cond, !dbg !396
}

define internal i64 @parse_array(i64 %0) !dbg !359 {
entry:
  %p = alloca i64, align 8, !dbg !397
  store i64 %0, ptr %p, align 8, !dbg !397
  %p1 = load i64, ptr %p, align 8, !dbg !397, !tbaa !6
  %call = call i64 @parser_enter_depth(i64 %p1), !dbg !397
  %eq = icmp eq i64 %call, 0, !dbg !397
  %eq.i64 = zext i1 %eq to i64, !dbg !397
  %cond = trunc i64 %eq.i64 to i1, !dbg !397
  br i1 %cond, label %then, label %else, !dbg !397

then:                                             ; preds = %entry
  %call2 = call i64 @parsed_value_err(), !dbg !417
  ret i64 %call2, !dbg !417

else:                                             ; preds = %entry
  br label %merge, !dbg !417

merge:                                            ; preds = %else
  %p3 = load i64, ptr %p, align 8, !dbg !417, !tbaa !6
  %call4 = call i64 @parser_advance(i64 %p3), !dbg !417
  %arr = alloca i64, align 8, !dbg !418
  %call5 = call i64 @json_array_new(), !dbg !418
  store i64 %call5, ptr %arr, align 8, !dbg !418, !tbaa !6
    #dbg_declare(ptr %arr, !361, !DIExpression(), !419)
  %p6 = load i64, ptr %p, align 8, !dbg !418, !tbaa !6
  %call7 = call i64 @parser_skip_whitespace(i64 %p6), !dbg !418
  %p8 = load i64, ptr %p, align 8, !dbg !418, !tbaa !6
  %call9 = call i64 @parser_peek(i64 %p8), !dbg !418
  %eq10 = icmp eq i64 %call9, 93, !dbg !418
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !418
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !418
  br i1 %cond12, label %then13, label %else14, !dbg !418

then13:                                           ; preds = %merge
  %p16 = load i64, ptr %p, align 8, !dbg !418, !tbaa !6
  %call17 = call i64 @parser_advance(i64 %p16), !dbg !418
  %p18 = load i64, ptr %p, align 8, !dbg !420, !tbaa !6
  %s.ptr = inttoptr i64 %p18 to ptr, !dbg !420
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !420
  %arrays = load i64, ptr %field, align 8, !dbg !420
  %call19 = call i64 @List.len(i64 %arrays), !dbg !420
  %id = alloca i64, align 8, !dbg !420
  store i64 %call19, ptr %id, align 8, !dbg !420
    #dbg_declare(ptr %id, !362, !DIExpression(), !421)
  %p20 = load i64, ptr %p, align 8, !dbg !420, !tbaa !6
  %s.ptr21 = inttoptr i64 %p20 to ptr, !dbg !420
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 10, !dbg !420
  %arrays23 = load i64, ptr %field22, align 8, !dbg !420
  %arr24 = load i64, ptr %arr, align 8, !dbg !420, !tbaa !6
  %call25 = call i64 @List.push(i64 %arrays23, i64 %arr24), !dbg !420
  %p26 = load i64, ptr %p, align 8, !dbg !420, !tbaa !6
  %call27 = call i64 @parser_leave_depth(i64 %p26), !dbg !420
  %call28 = call i64 @jv_array(i64 %call19), !dbg !422
  %call29 = call i64 @parsed_value_ok(i64 %call28), !dbg !422
  ret i64 %call29, !dbg !422

else14:                                           ; preds = %merge
  br label %merge15, !dbg !422

merge15:                                          ; preds = %else14
  br label %while.cond, !dbg !423

while.cond:                                       ; preds = %merge96, %merge15
  br i1 true, label %while.body, label %while.end, !dbg !423

while.body:                                       ; preds = %while.cond
  %p30 = load i64, ptr %p, align 8, !dbg !424, !tbaa !6
  %call31 = call i64 @parse_value(i64 %p30), !dbg !424
  %value = alloca i64, align 8, !dbg !424
  store i64 %call31, ptr %value, align 8, !dbg !424
    #dbg_declare(ptr %value, !363, !DIExpression(), !425)
  %s.ptr32 = inttoptr i64 %call31 to ptr, !dbg !424
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !424
  %ok = load i64, ptr %field33, align 8, !dbg !424
  %eq34 = icmp eq i64 %ok, 0, !dbg !424
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !424
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !424
  br i1 %cond36, label %then37, label %else38, !dbg !424

while.end:                                        ; preds = %while.cond
  %p102 = load i64, ptr %p, align 8, !dbg !426, !tbaa !6
  %call103 = call i64 @parser_leave_depth(i64 %p102), !dbg !426
  %call104 = call i64 @parsed_value_err(), !dbg !358
  ret i64 %call104, !dbg !358

then37:                                           ; preds = %while.body
  %p40 = load i64, ptr %p, align 8, !dbg !424, !tbaa !6
  %call41 = call i64 @parser_leave_depth(i64 %p40), !dbg !424
  %call42 = call i64 @parsed_value_err(), !dbg !427
  ret i64 %call42, !dbg !427

else38:                                           ; preds = %while.body
  br label %merge39, !dbg !427

merge39:                                          ; preds = %else38
  %arr43 = load i64, ptr %arr, align 8, !dbg !427, !tbaa !6
  %ref = load ptr, ptr %arr, align 8, !dbg !427, !tbaa !406
  %s.ptr44 = inttoptr i64 %call31 to ptr, !dbg !427
  %field45 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !427
  %value46 = load i64, ptr %field45, align 8, !dbg !427
  %call47 = call i64 @json_array_push(ptr %ref, i64 %value46), !dbg !427
  %p48 = load i64, ptr %p, align 8, !dbg !427, !tbaa !6
  %call49 = call i64 @parser_skip_whitespace(i64 %p48), !dbg !427
  %p50 = load i64, ptr %p, align 8, !dbg !428, !tbaa !6
  %call51 = call i64 @parser_peek(i64 %p50), !dbg !428
  %next = alloca i64, align 8, !dbg !428
  store i64 %call51, ptr %next, align 8, !dbg !428
    #dbg_declare(ptr %next, !364, !DIExpression(), !429)
  %eq52 = icmp eq i64 %call51, 93, !dbg !428
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !428
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !428
  br i1 %cond54, label %then55, label %else56, !dbg !428

then55:                                           ; preds = %merge39
  %p58 = load i64, ptr %p, align 8, !dbg !428, !tbaa !6
  %call59 = call i64 @parser_advance(i64 %p58), !dbg !428
  %p60 = load i64, ptr %p, align 8, !dbg !430, !tbaa !6
  %s.ptr61 = inttoptr i64 %p60 to ptr, !dbg !430
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 10, !dbg !430
  %arrays63 = load i64, ptr %field62, align 8, !dbg !430
  %call64 = call i64 @List.len(i64 %arrays63), !dbg !430
  %id65 = alloca i64, align 8, !dbg !430
  store i64 %call64, ptr %id65, align 8, !dbg !430
    #dbg_declare(ptr %id65, !365, !DIExpression(), !431)
  %p66 = load i64, ptr %p, align 8, !dbg !430, !tbaa !6
  %s.ptr67 = inttoptr i64 %p66 to ptr, !dbg !430
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 10, !dbg !430
  %arrays69 = load i64, ptr %field68, align 8, !dbg !430
  %arr70 = load i64, ptr %arr, align 8, !dbg !430, !tbaa !6
  %call71 = call i64 @List.push(i64 %arrays69, i64 %arr70), !dbg !430
  %p72 = load i64, ptr %p, align 8, !dbg !430, !tbaa !6
  %call73 = call i64 @parser_leave_depth(i64 %p72), !dbg !430
  %call74 = call i64 @jv_array(i64 %call64), !dbg !432
  %call75 = call i64 @parsed_value_ok(i64 %call74), !dbg !432
  ret i64 %call75, !dbg !432

else56:                                           ; preds = %merge39
  br label %merge57, !dbg !432

merge57:                                          ; preds = %else56
  %ne = icmp ne i64 %call51, 44, !dbg !432
  %ne.i64 = zext i1 %ne to i64, !dbg !432
  %cond76 = trunc i64 %ne.i64 to i1, !dbg !432
  br i1 %cond76, label %then77, label %else78, !dbg !432

then77:                                           ; preds = %merge57
  %p80 = load i64, ptr %p, align 8, !dbg !432, !tbaa !6
  %call81 = call i64 @parser_fail(i64 %p80, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !432
  %p82 = load i64, ptr %p, align 8, !dbg !432, !tbaa !6
  %call83 = call i64 @parser_leave_depth(i64 %p82), !dbg !432
  %call84 = call i64 @parsed_value_err(), !dbg !433
  ret i64 %call84, !dbg !433

else78:                                           ; preds = %merge57
  br label %merge79, !dbg !433

merge79:                                          ; preds = %else78
  %p85 = load i64, ptr %p, align 8, !dbg !433, !tbaa !6
  %call86 = call i64 @parser_advance(i64 %p85), !dbg !433
  %p87 = load i64, ptr %p, align 8, !dbg !433, !tbaa !6
  %call88 = call i64 @parser_skip_whitespace(i64 %p87), !dbg !433
  %p89 = load i64, ptr %p, align 8, !dbg !433, !tbaa !6
  %call90 = call i64 @parser_peek(i64 %p89), !dbg !433
  %eq91 = icmp eq i64 %call90, 93, !dbg !433
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !433
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !433
  br i1 %cond93, label %then94, label %else95, !dbg !433

then94:                                           ; preds = %merge79
  %p97 = load i64, ptr %p, align 8, !dbg !433, !tbaa !6
  %call98 = call i64 @parser_fail(i64 %p97, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !433
  %p99 = load i64, ptr %p, align 8, !dbg !433, !tbaa !6
  %call100 = call i64 @parser_leave_depth(i64 %p99), !dbg !433
  %call101 = call i64 @parsed_value_err(), !dbg !426
  ret i64 %call101, !dbg !426

else95:                                           ; preds = %merge79
  br label %merge96, !dbg !426

merge96:                                          ; preds = %else95
  br label %while.cond, !dbg !426
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

define i64 @json_parse(i64 %0) !dbg !434 {
entry:
  %input = alloca i64, align 8, !dbg !379
  store i64 %0, ptr %input, align 8, !dbg !379
  %p = alloca i64, align 8, !dbg !438
  %input1 = load i64, ptr %input, align 8, !dbg !438, !tbaa !6
  %call = call i64 @parser_new(i64 %input1), !dbg !438
  store i64 %call, ptr %p, align 8, !dbg !438, !tbaa !6
    #dbg_declare(ptr %p, !436, !DIExpression(), !439)
  %p2 = load i64, ptr %p, align 8, !dbg !440, !tbaa !6
  %ref = load ptr, ptr %p, align 8, !dbg !440, !tbaa !406
  %call3 = call i64 @parse_value(ptr %ref), !dbg !440
  %parsed = alloca i64, align 8, !dbg !440
  store i64 %call3, ptr %parsed, align 8, !dbg !440
    #dbg_declare(ptr %parsed, !437, !DIExpression(), !441)
  %s.ptr = inttoptr i64 %call3 to ptr, !dbg !440
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !440
  %ok = load i64, ptr %field, align 8, !dbg !440
  %eq = icmp eq i64 %ok, 0, !dbg !440
  %eq.i64 = zext i1 %eq to i64, !dbg !440
  %cond = trunc i64 %eq.i64 to i1, !dbg !440
  br i1 %cond, label %then, label %else, !dbg !440

then:                                             ; preds = %entry
  %p4 = load i64, ptr %p, align 8, !dbg !442, !tbaa !6
  %ref5 = load ptr, ptr %p, align 8, !dbg !442, !tbaa !406
  %call6 = call i64 @jv_null(), !dbg !442
  %call7 = call i64 @parser_result(ptr %ref5, i64 %call6), !dbg !442
  ret i64 %call7, !dbg !442

else:                                             ; preds = %entry
  br label %merge, !dbg !442

merge:                                            ; preds = %else
  %p8 = load i64, ptr %p, align 8, !dbg !442, !tbaa !6
  %ref9 = load ptr, ptr %p, align 8, !dbg !442, !tbaa !406
  %call10 = call i64 @parser_skip_whitespace(ptr %ref9), !dbg !442
  %p11 = load i64, ptr %p, align 8, !dbg !442, !tbaa !6
  %s.ptr12 = inttoptr i64 %p11 to ptr, !dbg !442
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 7, !dbg !442
  %has_error = load i64, ptr %field13, align 8, !dbg !442
  %eq14 = icmp eq i64 %has_error, 0, !dbg !442
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !442
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !442
  br i1 %cond16, label %then17, label %else18, !dbg !442

then17:                                           ; preds = %merge
  %p20 = load i64, ptr %p, align 8, !dbg !442, !tbaa !6
  %s.ptr21 = inttoptr i64 %p20 to ptr, !dbg !442
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !442
  %pos = load i64, ptr %field22, align 8, !dbg !442
  %p23 = load i64, ptr %p, align 8, !dbg !442, !tbaa !6
  %s.ptr24 = inttoptr i64 %p23 to ptr, !dbg !442
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !442
  %input_len = load i64, ptr %field25, align 8, !dbg !442
  %ne = icmp ne i64 %pos, %input_len, !dbg !442
  %ne.i64 = zext i1 %ne to i64, !dbg !442
  %cond26 = trunc i64 %ne.i64 to i1, !dbg !442
  br i1 %cond26, label %then27, label %else28, !dbg !442

else18:                                           ; preds = %merge
  br label %merge19, !dbg !442

merge19:                                          ; preds = %else18, %merge29
  %ifval33 = phi i64 [ %ifval, %merge29 ], [ 0, %else18 ], !dbg !442
  %p34 = load i64, ptr %p, align 8, !dbg !443, !tbaa !6
  %ref35 = load ptr, ptr %p, align 8, !dbg !443, !tbaa !406
  %s.ptr36 = inttoptr i64 %call3 to ptr, !dbg !443
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !443
  %value = load i64, ptr %field37, align 8, !dbg !443
  %call38 = call i64 @parser_result(ptr %ref35, i64 %value), !dbg !443
  ret i64 %call38, !dbg !443

then27:                                           ; preds = %then17
  %p30 = load i64, ptr %p, align 8, !dbg !442, !tbaa !6
  %ref31 = load ptr, ptr %p, align 8, !dbg !442, !tbaa !406
  %call32 = call i64 @parser_fail(ptr %ref31, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !442
  br label %merge29, !dbg !442

else28:                                           ; preds = %then17
  br label %merge29, !dbg !442

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %call32, %then27 ], [ 0, %else28 ], !dbg !442
  br label %merge19, !dbg !442
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/json/json_naive.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_naive_scat", linkageName: "json_naive_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 60, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "json_naive_i64_to_str", linkageName: "json_naive_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16, !17}
!12 = !DILocalVariable(name: "n", scope: !10, file: !1, line: 64, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "digits", scope: !10, file: !1, line: 66, type: !13)
!15 = !DILocalVariable(name: "buf", scope: !10, file: !1, line: 67, type: !13)
!16 = !DILocalVariable(name: "d", scope: !10, file: !1, line: 69, type: !13)
!17 = !DILocalVariable(name: "ch", scope: !10, file: !1, line: 70, type: !13)
!18 = !DILocation(line: 63, column: 19, scope: !10)
!19 = !DILocation(line: 64, column: 5, scope: !10)
!20 = !DILocation(line: 64, scope: !10)
!21 = !DILocation(line: 65, column: 18, scope: !10)
!22 = !DILocation(line: 66, column: 5, scope: !10)
!23 = !DILocation(line: 66, scope: !10)
!24 = !DILocation(line: 67, column: 5, scope: !10)
!25 = !DILocation(line: 67, scope: !10)
!26 = !DILocation(line: 68, column: 5, scope: !10)
!27 = !DILocation(line: 69, column: 9, scope: !10)
!28 = !DILocation(line: 69, scope: !10)
!29 = !DILocation(line: 70, column: 9, scope: !10)
!30 = !DILocation(line: 70, scope: !10)
!31 = !DILocation(line: 71, column: 13, scope: !10)
!32 = !DILocation(line: 72, column: 11, scope: !10)
!33 = !DILocation(line: 75, column: 9, scope: !10)
!34 = !DILocation(line: 77, column: 5, scope: !10)
!35 = distinct !DISubprogram(name: "json_naive_default_error", linkageName: "json_naive_default_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 80, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "parsed_value_ok", linkageName: "parsed_value_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 83, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "parsed_value_err", linkageName: "parsed_value_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 86, column: 5, scope: !39)
!41 = distinct !DISubprogram(name: "parsed_string_ok", linkageName: "parsed_string_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 89, column: 5, scope: !41)
!43 = distinct !DISubprogram(name: "parsed_string_err", linkageName: "parsed_string_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 92, column: 5, scope: !43)
!45 = distinct !DISubprogram(name: "parsed_int_ok", linkageName: "parsed_int_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 95, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "parsed_int_err", linkageName: "parsed_int_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 98, column: 5, scope: !47)
!49 = distinct !DISubprogram(name: "parser_new", linkageName: "parser_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 101, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "parser_result", linkageName: "parser_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 116, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "parser_fail_at", linkageName: "parser_fail_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 125, column: 22, scope: !53)
!55 = !DILocation(line: 126, column: 17, scope: !53)
!56 = !DILocation(line: 127, column: 13, scope: !53)
!57 = distinct !DISubprogram(name: "parser_fail", linkageName: "parser_fail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = distinct !DISubprogram(name: "parser_is_whitespace", linkageName: "parser_is_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 133, column: 19, scope: !58)
!60 = !DILocation(line: 134, column: 18, scope: !58)
!61 = !DILocation(line: 135, column: 19, scope: !58)
!62 = !DILocation(line: 136, column: 19, scope: !58)
!63 = !DILocation(line: 137, column: 5, scope: !58)
!64 = distinct !DISubprogram(name: "parser_is_digit", linkageName: "parser_is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 141, column: 23, scope: !64)
!66 = !DILocation(line: 143, column: 5, scope: !64)
!67 = distinct !DISubprogram(name: "parser_is_hex_digit", linkageName: "parser_is_hex_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 146, column: 30, scope: !67)
!69 = !DILocation(line: 148, column: 23, scope: !67)
!70 = !DILocation(line: 151, column: 24, scope: !67)
!71 = !DILocation(line: 153, column: 5, scope: !67)
!72 = distinct !DISubprogram(name: "parser_hex_value", linkageName: "parser_hex_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 157, column: 23, scope: !72)
!74 = !DILocation(line: 160, column: 23, scope: !72)
!75 = !DILocation(line: 163, column: 24, scope: !72)
!76 = !DILocation(line: 165, column: 5, scope: !72)
!77 = distinct !DISubprogram(name: "parser_peek", linkageName: "parser_peek", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 168, column: 31, scope: !77)
!79 = !DILocation(line: 169, column: 5, scope: !77)
!80 = distinct !DISubprogram(name: "parser_advance", linkageName: "parser_advance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82}
!82 = !DILocalVariable(name: "ch", scope: !80, file: !1, line: 173, type: !13)
!83 = !DILocation(line: 172, column: 31, scope: !80)
!84 = !DILocation(line: 173, column: 5, scope: !80)
!85 = !DILocation(line: 173, scope: !80)
!86 = !DILocation(line: 174, column: 11, scope: !80)
!87 = !DILocation(line: 175, column: 13, scope: !80)
!88 = !DILocation(line: 178, column: 9, scope: !80)
!89 = !DILocation(line: 181, column: 16, scope: !80)
!90 = !DILocation(line: 182, column: 18, scope: !80)
!91 = !DILocation(line: 184, column: 18, scope: !80)
!92 = !DILocation(line: 186, column: 5, scope: !80)
!93 = distinct !DISubprogram(name: "parser_skip_whitespace", linkageName: "parser_skip_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95}
!95 = !DILocalVariable(name: "ch", scope: !93, file: !1, line: 190, type: !13)
!96 = !DILocation(line: 189, column: 5, scope: !93)
!97 = !DILocation(line: 190, column: 9, scope: !93)
!98 = !DILocation(line: 190, scope: !93)
!99 = !DILocation(line: 193, column: 26, scope: !93)
!100 = !DILocation(line: 191, column: 48, scope: !93)
!101 = distinct !DISubprogram(name: "parser_match_text", linkageName: "parser_match_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104}
!103 = !DILocalVariable(name: "n", scope: !101, file: !1, line: 197, type: !13)
!104 = !DILocalVariable(name: "i", scope: !101, file: !1, line: 200, type: !13)
!105 = !DILocation(line: 197, column: 5, scope: !101)
!106 = !DILocation(line: 197, scope: !101)
!107 = !DILocation(line: 198, column: 34, scope: !101)
!108 = !DILocation(line: 199, column: 50, scope: !101)
!109 = !DILocation(line: 200, column: 5, scope: !101)
!110 = !DILocation(line: 200, scope: !101)
!111 = !DILocation(line: 201, column: 5, scope: !101)
!112 = !DILocation(line: 203, column: 11, scope: !101)
!113 = !DILocation(line: 205, column: 5, scope: !101)
!114 = distinct !DISubprogram(name: "parser_ascii_char", linkageName: "parser_ascii_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117, !118}
!116 = !DILocalVariable(name: "digits", scope: !114, file: !1, line: 210, type: !13)
!117 = !DILocalVariable(name: "upper", scope: !114, file: !1, line: 216, type: !13)
!118 = !DILocalVariable(name: "lower", scope: !114, file: !1, line: 222, type: !13)
!119 = !DILocation(line: 211, column: 13, scope: !114)
!120 = !DILocation(line: 210, column: 13, scope: !114)
!121 = !DILocation(line: 210, scope: !114)
!122 = !DILocation(line: 217, column: 13, scope: !114)
!123 = !DILocation(line: 216, column: 13, scope: !114)
!124 = !DILocation(line: 216, scope: !114)
!125 = !DILocation(line: 223, column: 13, scope: !114)
!126 = !DILocation(line: 222, column: 13, scope: !114)
!127 = !DILocation(line: 222, scope: !114)
!128 = !DILocation(line: 226, column: 21, scope: !114)
!129 = !DILocation(line: 227, column: 21, scope: !114)
!130 = !DILocation(line: 228, column: 21, scope: !114)
!131 = !DILocation(line: 229, column: 21, scope: !114)
!132 = !DILocation(line: 230, column: 21, scope: !114)
!133 = !DILocation(line: 231, column: 21, scope: !114)
!134 = !DILocation(line: 232, column: 21, scope: !114)
!135 = !DILocation(line: 233, column: 21, scope: !114)
!136 = !DILocation(line: 234, column: 21, scope: !114)
!137 = !DILocation(line: 235, column: 21, scope: !114)
!138 = !DILocation(line: 236, column: 21, scope: !114)
!139 = !DILocation(line: 237, column: 21, scope: !114)
!140 = !DILocation(line: 238, column: 21, scope: !114)
!141 = !DILocation(line: 239, column: 21, scope: !114)
!142 = !DILocation(line: 240, column: 21, scope: !114)
!143 = !DILocation(line: 241, column: 21, scope: !114)
!144 = !DILocation(line: 242, column: 21, scope: !114)
!145 = !DILocation(line: 243, column: 21, scope: !114)
!146 = !DILocation(line: 244, column: 21, scope: !114)
!147 = !DILocation(line: 245, column: 21, scope: !114)
!148 = !DILocation(line: 246, column: 21, scope: !114)
!149 = !DILocation(line: 247, column: 21, scope: !114)
!150 = !DILocation(line: 248, column: 21, scope: !114)
!151 = !DILocation(line: 249, column: 21, scope: !114)
!152 = !DILocation(line: 250, column: 21, scope: !114)
!153 = !DILocation(line: 251, column: 21, scope: !114)
!154 = !DILocation(line: 252, column: 21, scope: !114)
!155 = !DILocation(line: 253, column: 21, scope: !114)
!156 = !DILocation(line: 254, column: 21, scope: !114)
!157 = !DILocation(line: 255, column: 22, scope: !114)
!158 = !DILocation(line: 256, column: 22, scope: !114)
!159 = !DILocation(line: 257, column: 22, scope: !114)
!160 = !DILocation(line: 258, column: 22, scope: !114)
!161 = !DILocation(line: 259, column: 5, scope: !114)
!162 = distinct !DISubprogram(name: "parser_enter_depth", linkageName: "parser_enter_depth", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!163 = !DILocation(line: 264, column: 9, scope: !162)
!164 = !DILocation(line: 266, column: 13, scope: !162)
!165 = !DILocation(line: 267, column: 5, scope: !162)
!166 = distinct !DISubprogram(name: "parser_leave_depth", linkageName: "parser_leave_depth", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!167 = !DILocation(line: 271, column: 17, scope: !166)
!168 = distinct !DISubprogram(name: "parse_hex_quad", linkageName: "parse_hex_quad", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !169)
!169 = !{!170, !171, !172}
!170 = !DILocalVariable(name: "value", scope: !168, file: !1, line: 275, type: !13)
!171 = !DILocalVariable(name: "i", scope: !168, file: !1, line: 276, type: !13)
!172 = !DILocalVariable(name: "ch", scope: !168, file: !1, line: 278, type: !13)
!173 = !DILocation(line: 275, column: 5, scope: !168)
!174 = !DILocation(line: 275, scope: !168)
!175 = !DILocation(line: 276, column: 5, scope: !168)
!176 = !DILocation(line: 276, scope: !168)
!177 = !DILocation(line: 277, column: 5, scope: !168)
!178 = !DILocation(line: 278, column: 9, scope: !168)
!179 = !DILocation(line: 278, scope: !168)
!180 = !DILocation(line: 292, column: 5, scope: !168)
!181 = !DILocation(line: 281, column: 13, scope: !168)
!182 = !DILocation(line: 285, column: 13, scope: !168)
!183 = !DILocation(line: 287, column: 15, scope: !168)
!184 = !DILocation(line: 289, column: 26, scope: !168)
!185 = !DILocation(line: 290, column: 11, scope: !168)
!186 = distinct !DISubprogram(name: "parse_unicode_escape", linkageName: "parse_unicode_escape", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188, !189, !190}
!188 = !DILocalVariable(name: "first", scope: !186, file: !1, line: 295, type: !13)
!189 = !DILocalVariable(name: "code", scope: !186, file: !1, line: 297, type: !13)
!190 = !DILocalVariable(name: "second", scope: !186, file: !1, line: 310, type: !13)
!191 = !DILocation(line: 295, column: 5, scope: !186)
!192 = !DILocation(line: 295, scope: !186)
!193 = !DILocation(line: 296, column: 28, scope: !186)
!194 = !DILocation(line: 297, column: 5, scope: !186)
!195 = !DILocation(line: 297, scope: !186)
!196 = !DILocation(line: 320, column: 18, scope: !186)
!197 = !DILocation(line: 302, column: 17, scope: !186)
!198 = !DILocation(line: 307, column: 17, scope: !186)
!199 = !DILocation(line: 310, column: 13, scope: !186)
!200 = !DILocation(line: 310, scope: !186)
!201 = !DILocation(line: 311, column: 37, scope: !186)
!202 = !DILocation(line: 314, column: 17, scope: !186)
!203 = !DILocation(line: 318, column: 17, scope: !186)
!204 = !DILocation(line: 326, column: 13, scope: !186)
!205 = !DILocation(line: 329, column: 20, scope: !186)
!206 = !DILocation(line: 330, column: 20, scope: !186)
!207 = !DILocation(line: 331, column: 21, scope: !186)
!208 = !DILocation(line: 332, column: 21, scope: !186)
!209 = !DILocation(line: 333, column: 21, scope: !186)
!210 = !DILocation(line: 334, column: 21, scope: !186)
!211 = !DILocation(line: 335, column: 21, scope: !186)
!212 = !DILocation(line: 336, column: 21, scope: !186)
!213 = !DILocation(line: 339, column: 9, scope: !186)
!214 = !DILocation(line: 342, column: 9, scope: !186)
!215 = !DILocation(line: 346, column: 5, scope: !186)
!216 = distinct !DISubprogram(name: "parse_string_raw", linkageName: "parse_string_raw", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218, !219, !220, !221}
!218 = !DILocalVariable(name: "result", scope: !216, file: !1, line: 354, type: !13)
!219 = !DILocalVariable(name: "ch", scope: !216, file: !1, line: 356, type: !13)
!220 = !DILocalVariable(name: "esc", scope: !216, file: !1, line: 367, type: !13)
!221 = !DILocalVariable(name: "decoded", scope: !216, file: !1, line: 398, type: !13)
!222 = !DILocation(line: 351, column: 9, scope: !216)
!223 = !DILocation(line: 354, column: 5, scope: !216)
!224 = !DILocation(line: 354, scope: !216)
!225 = !DILocation(line: 355, column: 5, scope: !216)
!226 = !DILocation(line: 356, column: 9, scope: !216)
!227 = !DILocation(line: 356, scope: !216)
!228 = !DILocation(line: 415, column: 5, scope: !216)
!229 = !DILocation(line: 359, column: 13, scope: !216)
!230 = !DILocation(line: 363, column: 13, scope: !216)
!231 = !DILocation(line: 367, column: 13, scope: !216)
!232 = !DILocation(line: 367, scope: !216)
!233 = !DILocation(line: 403, column: 17, scope: !216)
!234 = !DILocation(line: 410, column: 20, scope: !216)
!235 = !DILocation(line: 370, column: 17, scope: !216)
!236 = !DILocation(line: 373, column: 24, scope: !216)
!237 = !DILocation(line: 376, column: 24, scope: !216)
!238 = !DILocation(line: 379, column: 24, scope: !216)
!239 = !DILocation(line: 382, column: 24, scope: !216)
!240 = !DILocation(line: 385, column: 24, scope: !216)
!241 = !DILocation(line: 388, column: 24, scope: !216)
!242 = !DILocation(line: 391, column: 24, scope: !216)
!243 = !DILocation(line: 394, column: 24, scope: !216)
!244 = !DILocation(line: 398, column: 17, scope: !216)
!245 = !DILocation(line: 398, scope: !216)
!246 = !DILocation(line: 400, column: 24, scope: !216)
!247 = !DILocation(line: 399, column: 42, scope: !216)
!248 = !DILocation(line: 408, column: 17, scope: !216)
!249 = !DILocation(line: 413, column: 26, scope: !216)
!250 = distinct !DISubprogram(name: "parse_string", linkageName: "parse_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252}
!252 = !DILocalVariable(name: "parsed", scope: !250, file: !1, line: 418, type: !13)
!253 = !DILocation(line: 418, column: 5, scope: !250)
!254 = !DILocation(line: 418, scope: !250)
!255 = !DILocation(line: 419, column: 29, scope: !250)
!256 = !DILocation(line: 420, column: 5, scope: !250)
!257 = distinct !DISubprogram(name: "parse_number", linkageName: "parse_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !258)
!258 = !{!259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275}
!259 = !DILocalVariable(name: "negative", scope: !257, file: !1, line: 423, type: !13)
!260 = !DILocalVariable(name: "first", scope: !257, file: !1, line: 429, type: !13)
!261 = !DILocalVariable(name: "int_value", scope: !257, file: !1, line: 439, type: !13)
!262 = !DILocalVariable(name: "int_part", scope: !257, file: !1, line: 440, type: !13)
!263 = !DILocalVariable(name: "int_digits", scope: !257, file: !1, line: 448, type: !13)
!264 = !DILocalVariable(name: "digit", scope: !257, file: !1, line: 458, type: !13)
!265 = !DILocalVariable(name: "is_float", scope: !257, file: !1, line: 466, type: !13)
!266 = !DILocalVariable(name: "frac_part", scope: !257, file: !1, line: 467, type: !13)
!267 = !DILocalVariable(name: "frac_div", scope: !257, file: !1, line: 468, type: !13)
!268 = !DILocalVariable(name: "digit", scope: !257, file: !1, line: 477, type: !13)
!269 = !DILocalVariable(name: "fdigit", scope: !257, file: !1, line: 478, type: !13)
!270 = !DILocalVariable(name: "exp_negative", scope: !257, file: !1, line: 487, type: !13)
!271 = !DILocalVariable(name: "exp_value", scope: !257, file: !1, line: 488, type: !13)
!272 = !DILocalVariable(name: "exp_ch", scope: !257, file: !1, line: 489, type: !13)
!273 = !DILocalVariable(name: "sign_ch", scope: !257, file: !1, line: 493, type: !13)
!274 = !DILocalVariable(name: "value", scope: !257, file: !1, line: 513, type: !13)
!275 = !DILocalVariable(name: "i", scope: !257, file: !1, line: 514, type: !13)
!276 = !DILocation(line: 423, column: 5, scope: !257)
!277 = !DILocation(line: 423, scope: !257)
!278 = !DILocation(line: 425, column: 18, scope: !257)
!279 = !DILocation(line: 429, column: 5, scope: !257)
!280 = !DILocation(line: 429, scope: !257)
!281 = !DILocation(line: 432, column: 9, scope: !257)
!282 = !DILocation(line: 436, column: 9, scope: !257)
!283 = !DILocation(line: 439, column: 5, scope: !257)
!284 = !DILocation(line: 439, scope: !257)
!285 = !DILocation(line: 440, column: 5, scope: !257)
!286 = !DILocation(line: 440, scope: !257)
!287 = !DILocation(line: 448, column: 9, scope: !257)
!288 = !DILocation(line: 448, scope: !257)
!289 = !DILocation(line: 449, column: 9, scope: !257)
!290 = !DILocation(line: 462, column: 30, scope: !257)
!291 = !DILocation(line: 466, column: 5, scope: !257)
!292 = !DILocation(line: 466, scope: !257)
!293 = !DILocation(line: 467, column: 5, scope: !257)
!294 = !DILocation(line: 467, scope: !257)
!295 = !DILocation(line: 468, column: 5, scope: !257)
!296 = !DILocation(line: 468, scope: !257)
!297 = !DILocation(line: 445, column: 13, scope: !257)
!298 = !DILocation(line: 450, column: 24, scope: !257)
!299 = !DILocation(line: 456, column: 17, scope: !257)
!300 = !DILocation(line: 458, column: 13, scope: !257)
!301 = !DILocation(line: 458, scope: !257)
!302 = !DILocation(line: 459, column: 23, scope: !257)
!303 = !DILocation(line: 460, column: 22, scope: !257)
!304 = !DILocation(line: 470, column: 18, scope: !257)
!305 = !DILocation(line: 483, column: 30, scope: !257)
!306 = !DILocation(line: 487, column: 5, scope: !257)
!307 = !DILocation(line: 487, scope: !257)
!308 = !DILocation(line: 488, column: 5, scope: !257)
!309 = !DILocation(line: 488, scope: !257)
!310 = !DILocation(line: 489, column: 5, scope: !257)
!311 = !DILocation(line: 489, scope: !257)
!312 = !DILocation(line: 474, column: 13, scope: !257)
!313 = !DILocation(line: 476, column: 9, scope: !257)
!314 = !DILocation(line: 477, column: 13, scope: !257)
!315 = !DILocation(line: 477, scope: !257)
!316 = !DILocation(line: 478, column: 13, scope: !257)
!317 = !DILocation(line: 478, scope: !257)
!318 = !DILocation(line: 479, column: 20, scope: !257)
!319 = !DILocation(line: 480, column: 23, scope: !257)
!320 = !DILocation(line: 481, column: 22, scope: !257)
!321 = !DILocation(line: 491, column: 18, scope: !257)
!322 = !DILocation(line: 493, column: 9, scope: !257)
!323 = !DILocation(line: 493, scope: !257)
!324 = !DILocation(line: 509, column: 40, scope: !257)
!325 = !DILocation(line: 497, column: 26, scope: !257)
!326 = !DILocation(line: 502, column: 13, scope: !257)
!327 = !DILocation(line: 504, column: 9, scope: !257)
!328 = !DILocation(line: 505, column: 23, scope: !257)
!329 = !DILocation(line: 507, column: 30, scope: !257)
!330 = !DILocation(line: 513, column: 9, scope: !257)
!331 = !DILocation(line: 513, scope: !257)
!332 = !DILocation(line: 514, column: 9, scope: !257)
!333 = !DILocation(line: 514, scope: !257)
!334 = !DILocation(line: 515, column: 9, scope: !257)
!335 = !DILocation(line: 524, column: 9, scope: !257)
!336 = !DILocation(line: 521, column: 15, scope: !257)
!337 = !DILocation(line: 517, column: 23, scope: !257)
!338 = !DILocation(line: 519, column: 23, scope: !257)
!339 = !DILocation(line: 523, column: 29, scope: !257)
!340 = !DILocation(line: 527, column: 29, scope: !257)
!341 = !DILocation(line: 528, column: 5, scope: !257)
!342 = distinct !DISubprogram(name: "parse_literal", linkageName: "parse_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !343)
!343 = !{!344}
!344 = !DILocalVariable(name: "ch", scope: !342, file: !1, line: 531, type: !13)
!345 = !DILocation(line: 531, column: 5, scope: !342)
!346 = !DILocation(line: 531, scope: !342)
!347 = !DILocation(line: 537, column: 9, scope: !342)
!348 = !DILocation(line: 535, column: 13, scope: !342)
!349 = !DILocation(line: 544, column: 9, scope: !342)
!350 = !DILocation(line: 542, column: 13, scope: !342)
!351 = !DILocation(line: 551, column: 9, scope: !342)
!352 = !DILocation(line: 554, column: 5, scope: !342)
!353 = !DILocation(line: 549, column: 13, scope: !342)
!354 = distinct !DISubprogram(name: "parse_value", linkageName: "parse_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !355)
!355 = !{!356, !357}
!356 = !DILocalVariable(name: "ch", scope: !354, file: !1, line: 674, type: !13)
!357 = !DILocalVariable(name: "msg", scope: !354, file: !1, line: 687, type: !13)
!358 = !DILocation(line: 670, column: 5, scope: !359)
!359 = distinct !DISubprogram(name: "parse_array", linkageName: "parse_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !360)
!360 = !{!361, !362, !363, !364, !365}
!361 = !DILocalVariable(name: "arr", scope: !359, file: !1, line: 630, type: !13)
!362 = !DILocalVariable(name: "id", scope: !359, file: !1, line: 634, type: !13)
!363 = !DILocalVariable(name: "value", scope: !359, file: !1, line: 641, type: !13)
!364 = !DILocalVariable(name: "next", scope: !359, file: !1, line: 648, type: !13)
!365 = !DILocalVariable(name: "id", scope: !359, file: !1, line: 651, type: !13)
!366 = !DILocation(line: 674, column: 5, scope: !354)
!367 = !DILocation(line: 674, scope: !354)
!368 = !DILocation(line: 677, column: 9, scope: !354)
!369 = !DILocation(line: 679, column: 20, scope: !354)
!370 = !DILocation(line: 680, column: 19, scope: !354)
!371 = !DILocation(line: 681, column: 19, scope: !354)
!372 = !DILocation(line: 682, column: 20, scope: !354)
!373 = !DILocation(line: 683, column: 20, scope: !354)
!374 = !DILocation(line: 684, column: 20, scope: !354)
!375 = !DILocation(line: 685, column: 19, scope: !354)
!376 = !DILocation(line: 686, column: 30, scope: !354)
!377 = !DILocation(line: 687, column: 5, scope: !354)
!378 = !DILocation(line: 687, scope: !354)
!379 = !DILocation(line: 689, column: 5, scope: !354)
!380 = distinct !DISubprogram(name: "parse_object", linkageName: "parse_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !381)
!381 = !{!382, !383, !384, !385, !386, !387, !388}
!382 = !DILocalVariable(name: "obj", scope: !380, file: !1, line: 562, type: !13)
!383 = !DILocalVariable(name: "id", scope: !380, file: !1, line: 566, type: !13)
!384 = !DILocalVariable(name: "key", scope: !380, file: !1, line: 578, type: !13)
!385 = !DILocalVariable(name: "value", scope: !380, file: !1, line: 590, type: !13)
!386 = !DILocalVariable(name: "msg", scope: !380, file: !1, line: 596, type: !13)
!387 = !DILocalVariable(name: "next", scope: !380, file: !1, line: 603, type: !13)
!388 = !DILocalVariable(name: "id", scope: !380, file: !1, line: 606, type: !13)
!389 = !DILocation(line: 560, column: 41, scope: !380)
!390 = !DILocation(line: 562, column: 5, scope: !380)
!391 = !DILocation(line: 562, scope: !380)
!392 = !DILocation(line: 566, column: 9, scope: !380)
!393 = !DILocation(line: 566, scope: !380)
!394 = !DILocation(line: 569, column: 9, scope: !380)
!395 = !DILocation(line: 572, column: 5, scope: !380)
!396 = !DILocation(line: 621, column: 13, scope: !380)
!397 = !DILocation(line: 625, column: 5, scope: !380)
!398 = !DILocation(line: 576, column: 13, scope: !380)
!399 = !DILocation(line: 578, column: 9, scope: !380)
!400 = !DILocation(line: 578, scope: !380)
!401 = !DILocation(line: 581, column: 13, scope: !380)
!402 = !DILocation(line: 587, column: 13, scope: !380)
!403 = !DILocation(line: 590, column: 9, scope: !380)
!404 = !DILocation(line: 590, scope: !380)
!405 = !DILocation(line: 593, column: 13, scope: !380)
!406 = !{!407, !407, i64 0}
!407 = !{!"vela_ptr", !8, i64 0}
!408 = !DILocation(line: 596, column: 13, scope: !380)
!409 = !DILocation(line: 596, scope: !380)
!410 = !DILocation(line: 599, column: 13, scope: !380)
!411 = !DILocation(line: 603, column: 9, scope: !380)
!412 = !DILocation(line: 603, scope: !380)
!413 = !DILocation(line: 606, column: 13, scope: !380)
!414 = !DILocation(line: 606, scope: !380)
!415 = !DILocation(line: 609, column: 13, scope: !380)
!416 = !DILocation(line: 614, column: 13, scope: !380)
!417 = !DILocation(line: 628, column: 41, scope: !359)
!418 = !DILocation(line: 630, column: 5, scope: !359)
!419 = !DILocation(line: 630, scope: !359)
!420 = !DILocation(line: 634, column: 9, scope: !359)
!421 = !DILocation(line: 634, scope: !359)
!422 = !DILocation(line: 637, column: 9, scope: !359)
!423 = !DILocation(line: 640, column: 5, scope: !359)
!424 = !DILocation(line: 641, column: 9, scope: !359)
!425 = !DILocation(line: 641, scope: !359)
!426 = !DILocation(line: 666, column: 13, scope: !359)
!427 = !DILocation(line: 644, column: 13, scope: !359)
!428 = !DILocation(line: 648, column: 9, scope: !359)
!429 = !DILocation(line: 648, scope: !359)
!430 = !DILocation(line: 651, column: 13, scope: !359)
!431 = !DILocation(line: 651, scope: !359)
!432 = !DILocation(line: 654, column: 13, scope: !359)
!433 = !DILocation(line: 659, column: 13, scope: !359)
!434 = distinct !DISubprogram(name: "json_parse", linkageName: "json_parse", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !435)
!435 = !{!436, !437}
!436 = !DILocalVariable(name: "p", scope: !434, file: !1, line: 693, type: !13)
!437 = !DILocalVariable(name: "parsed", scope: !434, file: !1, line: 694, type: !13)
!438 = !DILocation(line: 693, column: 5, scope: !434)
!439 = !DILocation(line: 693, scope: !434)
!440 = !DILocation(line: 694, column: 5, scope: !434)
!441 = !DILocation(line: 694, scope: !434)
!442 = !DILocation(line: 696, column: 9, scope: !434)
!443 = !DILocation(line: 704, column: 5, scope: !434)
