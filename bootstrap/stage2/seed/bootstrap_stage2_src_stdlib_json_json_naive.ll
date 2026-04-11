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
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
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

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @fmt_newline_str()

declare ptr @fmt_cr_str()

declare ptr @fmt_tab_str()

declare ptr @fmt_backslash_str()

declare ptr @fmt_fslash_str()

declare ptr @fmt_dquote_str()

declare ptr @fmt_backspace_str()

declare ptr @fmt_formfeed_str()

declare i64 @jv_null()

declare i64 @jv_bool(i1)

declare i64 @jv_int(i64)

declare i64 @jv_float(double)

declare i64 @jv_string(ptr)

declare i64 @jv_array(i64)

declare i64 @jv_object(i64)

declare i64 @json_error_new(i64, ptr, i64, i64)

declare i64 @json_object_new()

declare void @json_object_set(ptr, ptr, i64)

declare i1 @json_object_has(ptr, ptr)

declare i64 @json_array_new()

declare void @json_array_push(ptr, i64)

define i64 @JsonParseResult.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @JsonParseResult.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParseResult.__field_get_has_error(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %has_error = load i64, ptr %f.ptr, align 8
  ret i64 %has_error
}

define i64 @JsonParseResult.__field_set_has_error(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParseResult.__field_get_error(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %error = load i64, ptr %f.ptr, align 8
  ret i64 %error
}

define i64 @JsonParseResult.__field_set_error(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParseResult.__field_get_objects(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %objects = load i64, ptr %f.ptr, align 8
  ret i64 %objects
}

define i64 @JsonParseResult.__field_set_objects(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParseResult.__field_get_arrays(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %arrays = load i64, ptr %f.ptr, align 8
  ret i64 %arrays
}

define i64 @JsonParseResult.__field_set_arrays(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_input(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %input = load i64, ptr %f.ptr, align 8
  ret i64 %input
}

define i64 @JsonParser.__field_set_input(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_input_len(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %input_len = load i64, ptr %f.ptr, align 8
  ret i64 %input_len
}

define i64 @JsonParser.__field_set_input_len(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @JsonParser.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @JsonParser.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_column(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %column = load i64, ptr %f.ptr, align 8
  ret i64 %column
}

define i64 @JsonParser.__field_set_column(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %depth = load i64, ptr %f.ptr, align 8
  ret i64 %depth
}

define i64 @JsonParser.__field_set_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_steps(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %steps = load i64, ptr %f.ptr, align 8
  ret i64 %steps
}

define i64 @JsonParser.__field_set_steps(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_has_error(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %has_error = load i64, ptr %f.ptr, align 8
  ret i64 %has_error
}

define i64 @JsonParser.__field_set_has_error(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_error(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %error = load i64, ptr %f.ptr, align 8
  ret i64 %error
}

define i64 @JsonParser.__field_set_error(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_objects(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %objects = load i64, ptr %f.ptr, align 8
  ret i64 %objects
}

define i64 @JsonParser.__field_set_objects(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonParser.__field_get_arrays(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %arrays = load i64, ptr %f.ptr, align 8
  ret i64 %arrays
}

define i64 @JsonParser.__field_set_arrays(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedValue.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ParsedValue.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedValue.__field_get_ok(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @ParsedValue.__field_set_ok(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedString.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ParsedString.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedString.__field_get_ok(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @ParsedString.__field_set_ok(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedInt.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ParsedInt.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ParsedInt.__field_get_ok(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @ParsedInt.__field_set_ok(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal ptr @json_naive_scat(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %r.i64 = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal ptr @json_naive_i64_to_str(i64 %0) !dbg !6 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5
  %eq = icmp eq i64 %val1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !15
  %val2 = load i64, ptr %val, align 8, !dbg !15
  store i64 %val2, ptr %n, align 8, !dbg !15
    #dbg_declare(ptr %n, !8, !DIExpression(), !16)
  %n3 = load i64, ptr %n, align 8, !dbg !15
  %lt = icmp slt i64 %n3, 0, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond4, label %then5, label %else6, !dbg !15

then5:                                            ; preds = %merge
  %n8 = load i64, ptr %n, align 8, !dbg !17
  %sub = sub i64 0, %n8, !dbg !17
  store i64 %sub, ptr %n, align 8, !dbg !17
  br label %merge7, !dbg !17

else6:                                            ; preds = %merge
  br label %merge7, !dbg !17

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !17
  %digits = alloca i64, align 8, !dbg !18
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !18
    #dbg_declare(ptr %digits, !10, !DIExpression(), !19)
  %buf = alloca ptr, align 8, !dbg !20
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !20
    #dbg_declare(ptr %buf, !11, !DIExpression(), !21)
  br label %while.cond, !dbg !22

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !22
  %gt = icmp sgt i64 %n9, 0, !dbg !22
  %gt.i64 = zext i1 %gt to i64, !dbg !22
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !22
  br i1 %cond10, label %while.body, label %while.end, !dbg !22

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !23
  %rem = srem i64 %n11, 10, !dbg !23
  %d = alloca i64, align 8, !dbg !23
  store i64 %rem, ptr %d, align 8, !dbg !23
    #dbg_declare(ptr %d, !12, !DIExpression(), !24)
  %add = add i64 %rem, 1, !dbg !25
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !25
  %r.i64 = ptrtoint ptr %call to i64, !dbg !25
  %ch = alloca i64, align 8, !dbg !25
  store i64 %r.i64, ptr %ch, align 8, !dbg !25
    #dbg_declare(ptr %ch, !13, !DIExpression(), !26)
  %buf12 = load ptr, ptr %buf, align 8, !dbg !27
  %v.i64 = ptrtoint ptr %buf12 to i64, !dbg !27
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !27
  %a.ptr13 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %call14 = call ptr @json_naive_scat(ptr %a.ptr, ptr %a.ptr13), !dbg !27
  %r.i6415 = ptrtoint ptr %call14 to i64, !dbg !27
  store i64 %r.i6415, ptr %buf, align 8, !dbg !27
  %n16 = load i64, ptr %n, align 8, !dbg !28
  %div = sdiv i64 %n16, 10, !dbg !28
  store i64 %div, ptr %n, align 8, !dbg !28
  br label %while.cond, !dbg !28

while.end:                                        ; preds = %while.cond
  %val17 = load i64, ptr %val, align 8, !dbg !28
  %lt18 = icmp slt i64 %val17, 0, !dbg !28
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !28
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !28
  br i1 %cond20, label %then21, label %else22, !dbg !28

then21:                                           ; preds = %while.end
  %buf24 = load ptr, ptr %buf, align 8, !dbg !29
  %v.i6425 = ptrtoint ptr %buf24 to i64, !dbg !29
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !29
  %call27 = call ptr @json_naive_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr26), !dbg !29
  %r.i6428 = ptrtoint ptr %call27 to i64, !dbg !29
  %ret.ptr = inttoptr i64 %r.i6428 to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29

else22:                                           ; preds = %while.end
  br label %merge23, !dbg !29

merge23:                                          ; preds = %else22
  %buf29 = load ptr, ptr %buf, align 8, !dbg !30
  %v.i6430 = ptrtoint ptr %buf29 to i64, !dbg !30
  %ret.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !30
  ret ptr %ret.ptr31, !dbg !30
}

declare ptr @slice(ptr, i64, i64)

define internal i64 @json_naive_default_error() !dbg !31 {
entry:
  %etag = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !32
  %a.ptr = inttoptr i64 %etag to ptr, !dbg !32
  %call = call i64 @json_error_new(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), i64 0, i64 0), !dbg !32
  ret i64 %call, !dbg !32
}

declare i64 @JsonErrorKind.UnexpectedToken()

define internal ptr @parsed_value_ok(i64 %0) !dbg !33 {
entry:
  %value = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %value, align 8, !dbg !32
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %value1 = load i64, ptr %value, align 8, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 %value1, ptr %field, align 8, !dbg !34
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 1, ptr %field2, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !34
  ret ptr %ret.ptr, !dbg !34
}

declare noalias ptr @malloc(i32)

define internal ptr @parsed_value_err() !dbg !35 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %call = call i64 @jv_null(), !dbg !36
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 %call, ptr %field, align 8, !dbg !36
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 0, ptr %field1, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !36
  ret ptr %ret.ptr, !dbg !36
}

define internal ptr @parsed_string_ok(ptr %0) !dbg !37 {
entry:
  %value = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %value, align 8, !dbg !36
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %value1 = load ptr, ptr %value, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %value1 to i64, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 %v.i64, ptr %field, align 8, !dbg !38
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 1, ptr %field2, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38
}

define internal ptr @parsed_string_err() !dbg !39 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !40
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !40
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !40
  store i64 0, ptr %field1, align 8, !dbg !40
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !40
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !40
  ret ptr %ret.ptr, !dbg !40
}

define internal ptr @parsed_int_ok(i64 %0) !dbg !41 {
entry:
  %value = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %value, align 8, !dbg !40
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %value1 = load i64, ptr %value, align 8, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !42
  store i64 %value1, ptr %field, align 8, !dbg !42
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !42
  store i64 1, ptr %field2, align 8, !dbg !42
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !42
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !42
  ret ptr %ret.ptr, !dbg !42
}

define internal ptr @parsed_int_err() !dbg !43 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !44
  store i64 0, ptr %field, align 8, !dbg !44
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !44
  store i64 0, ptr %field1, align 8, !dbg !44
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !44
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !44
  ret ptr %ret.ptr, !dbg !44
}

define internal ptr @parser_new(ptr %0) !dbg !45 {
entry:
  %input = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %input, align 8, !dbg !44
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !46
  %input1 = load ptr, ptr %input, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !46
  store i64 %v.i64, ptr %field, align 8, !dbg !46
  %input2 = load ptr, ptr %input, align 8, !dbg !46
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !46
  %call = call i64 @len(i64 %v.i643), !dbg !46
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !46
  store i64 %call, ptr %field4, align 8, !dbg !46
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !46
  store i64 0, ptr %field5, align 8, !dbg !46
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !46
  store i64 1, ptr %field6, align 8, !dbg !46
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !46
  store i64 1, ptr %field7, align 8, !dbg !46
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !46
  store i64 0, ptr %field8, align 8, !dbg !46
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !46
  store i64 0, ptr %field9, align 8, !dbg !46
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !46
  store i64 0, ptr %field10, align 8, !dbg !46
  %call11 = call i64 @json_naive_default_error(), !dbg !46
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !46
  store i64 %call11, ptr %field12, align 8, !dbg !46
  %call13 = call i64 @List.new(), !dbg !46
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !46
  store i64 %call13, ptr %field14, align 8, !dbg !46
  %call15 = call i64 @List.new(), !dbg !46
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !46
  store i64 %call15, ptr %field16, align 8, !dbg !46
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !46
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !46
  ret ptr %ret.ptr, !dbg !46
}

declare i64 @len(ptr)

declare i64 @List.new()

define internal ptr @parser_result(ptr %0, i64 %1) !dbg !47 {
entry:
  %p = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %p, align 8, !dbg !46
  %value = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %value, align 8, !dbg !46
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %value1 = load i64, ptr %value, align 8, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !48
  store i64 %value1, ptr %field, align 8, !dbg !48
  %p2 = load ptr, ptr %p, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %p2 to i64, !dbg !48
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !48
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !48
  %has_error = load i64, ptr %field3, align 8, !dbg !48
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !48
  store i64 %has_error, ptr %field4, align 8, !dbg !48
  %p5 = load ptr, ptr %p, align 8, !dbg !48
  %v.i646 = ptrtoint ptr %p5 to i64, !dbg !48
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !48
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 8, !dbg !48
  %error = load i64, ptr %field8, align 8, !dbg !48
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !48
  store i64 %error, ptr %field9, align 8, !dbg !48
  %p10 = load ptr, ptr %p, align 8, !dbg !48
  %v.i6411 = ptrtoint ptr %p10 to i64, !dbg !48
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !48
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 9, !dbg !48
  %objects = load i64, ptr %field13, align 8, !dbg !48
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !48
  store i64 %objects, ptr %field14, align 8, !dbg !48
  %p15 = load ptr, ptr %p, align 8, !dbg !48
  %v.i6416 = ptrtoint ptr %p15 to i64, !dbg !48
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !48
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 10, !dbg !48
  %arrays = load i64, ptr %field18, align 8, !dbg !48
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !48
  store i64 %arrays, ptr %field19, align 8, !dbg !48
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !48
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !48
  ret ptr %ret.ptr, !dbg !48
}

define internal void @parser_fail_at(ptr %0, i64 %1, ptr %2, i64 %3, i64 %4) !dbg !49 {
entry:
  %p = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %p, align 8, !dbg !48
  %kind = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %kind, align 8, !dbg !48
  %message = alloca ptr, align 8, !dbg !48
  store ptr %2, ptr %message, align 8, !dbg !48
  %line = alloca i64, align 8, !dbg !48
  store i64 %3, ptr %line, align 8, !dbg !48
  %column = alloca i64, align 8, !dbg !48
  store i64 %4, ptr %column, align 8, !dbg !48
  %p1 = load ptr, ptr %p, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !48
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !48
  %has_error = load i64, ptr %field, align 8, !dbg !48
  %cond = trunc i64 %has_error to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  ret void, !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %p2 = load ptr, ptr %p, align 8, !dbg !51
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !51
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !51
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 7, !dbg !51
  store i64 1, ptr %field5, align 8, !dbg !51
  %kind6 = load i64, ptr %kind, align 8, !dbg !52
  %message7 = load ptr, ptr %message, align 8, !dbg !52
  %v.i648 = ptrtoint ptr %message7 to i64, !dbg !52
  %line9 = load i64, ptr %line, align 8, !dbg !52
  %column10 = load i64, ptr %column, align 8, !dbg !52
  %a.ptr = inttoptr i64 %kind6 to ptr, !dbg !52
  %a.ptr11 = inttoptr i64 %v.i648 to ptr, !dbg !52
  %call = call i64 @json_error_new(ptr %a.ptr, ptr %a.ptr11, i64 %line9, i64 %column10), !dbg !52
  %p12 = load ptr, ptr %p, align 8, !dbg !52
  %v.i6413 = ptrtoint ptr %p12 to i64, !dbg !52
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !52
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 8, !dbg !52
  store i64 %call, ptr %field15, align 8, !dbg !52
  ret void, !dbg !52
}

define internal void @parser_fail(ptr %0, i64 %1, ptr %2) !dbg !53 {
entry:
  %p = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %p, align 8, !dbg !52
  %kind = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %kind, align 8, !dbg !52
  %message = alloca ptr, align 8, !dbg !52
  store ptr %2, ptr %message, align 8, !dbg !52
  %p1 = load ptr, ptr %p, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !52
  %kind2 = load i64, ptr %kind, align 8, !dbg !52
  %message3 = load ptr, ptr %message, align 8, !dbg !52
  %v.i644 = ptrtoint ptr %message3 to i64, !dbg !52
  %p5 = load ptr, ptr %p, align 8, !dbg !52
  %v.i646 = ptrtoint ptr %p5 to i64, !dbg !52
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !52
  %line = load i64, ptr %field, align 8, !dbg !52
  %p7 = load ptr, ptr %p, align 8, !dbg !52
  %v.i648 = ptrtoint ptr %p7 to i64, !dbg !52
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !52
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !52
  %column = load i64, ptr %field10, align 8, !dbg !52
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %a.ptr11 = inttoptr i64 %kind2 to ptr, !dbg !52
  %a.ptr12 = inttoptr i64 %v.i644 to ptr, !dbg !52
  call void @parser_fail_at(ptr %a.ptr, ptr %a.ptr11, ptr %a.ptr12, i64 %line, i64 %column), !dbg !52
  ret void, !dbg !52
}

define internal i1 @parser_is_whitespace(i64 %0) !dbg !54 {
entry:
  %ch = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %ch, align 8, !dbg !52
  %ch1 = load i64, ptr %ch, align 8, !dbg !52
  %eq = icmp eq i64 %ch1, 32, !dbg !52
  %eq.i64 = zext i1 %eq to i64, !dbg !52
  %cond = trunc i64 %eq.i64 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i1 true, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !55
  %eq3 = icmp eq i64 %ch2, 9, !dbg !55
  %eq.i644 = zext i1 %eq3 to i64, !dbg !55
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !55
  br i1 %cond5, label %then6, label %else7, !dbg !55

then6:                                            ; preds = %merge
  ret i1 true, !dbg !56

else7:                                            ; preds = %merge
  br label %merge8, !dbg !56

merge8:                                           ; preds = %else7
  %ch9 = load i64, ptr %ch, align 8, !dbg !56
  %eq10 = icmp eq i64 %ch9, 10, !dbg !56
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !56
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !56
  br i1 %cond12, label %then13, label %else14, !dbg !56

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !57

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !57

merge15:                                          ; preds = %else14
  %ch16 = load i64, ptr %ch, align 8, !dbg !57
  %eq17 = icmp eq i64 %ch16, 13, !dbg !57
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !57
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !57
  br i1 %cond19, label %then20, label %else21, !dbg !57

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !58

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !58

merge22:                                          ; preds = %else21
  ret i1 false, !dbg !59
}

define internal i1 @parser_is_digit(i64 %0) !dbg !60 {
entry:
  %ch = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %ch, align 8, !dbg !59
  %ch1 = load i64, ptr %ch, align 8, !dbg !59
  %ge = icmp sge i64 %ch1, 48, !dbg !59
  %ge.i64 = zext i1 %ge to i64, !dbg !59
  %cond = trunc i64 %ge.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !59
  %le = icmp sle i64 %ch2, 57, !dbg !59
  %le.i64 = zext i1 %le to i64, !dbg !59
  %cond3 = trunc i64 %le.i64 to i1, !dbg !59
  br i1 %cond3, label %then4, label %else5, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !61
  ret i1 false, !dbg !62

then4:                                            ; preds = %then
  ret i1 true, !dbg !61

else5:                                            ; preds = %then
  br label %merge6, !dbg !61

merge6:                                           ; preds = %else5
  br label %merge, !dbg !61
}

define internal i1 @parser_is_hex_digit(i64 %0) !dbg !63 {
entry:
  %ch = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %ch, align 8, !dbg !62
  %ch1 = load i64, ptr %ch, align 8, !dbg !62
  %call = call i1 @parser_is_digit(i64 %ch1), !dbg !62
  %p.i64 = zext i1 %call to i64, !dbg !62
  %cond = trunc i64 %p.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret i1 true, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !64
  %ge = icmp sge i64 %ch2, 65, !dbg !64
  %ge.i64 = zext i1 %ge to i64, !dbg !64
  %cond3 = trunc i64 %ge.i64 to i1, !dbg !64
  br i1 %cond3, label %then4, label %else5, !dbg !64

then4:                                            ; preds = %merge
  %ch7 = load i64, ptr %ch, align 8, !dbg !64
  %le = icmp sle i64 %ch7, 70, !dbg !64
  %le.i64 = zext i1 %le to i64, !dbg !64
  %cond8 = trunc i64 %le.i64 to i1, !dbg !64
  br i1 %cond8, label %then9, label %else10, !dbg !64

else5:                                            ; preds = %merge
  br label %merge6, !dbg !65

merge6:                                           ; preds = %else5, %merge11
  %ifval = phi i64 [ 0, %merge11 ], [ 0, %else5 ], !dbg !65
  %ch12 = load i64, ptr %ch, align 8, !dbg !65
  %ge13 = icmp sge i64 %ch12, 97, !dbg !65
  %ge.i6414 = zext i1 %ge13 to i64, !dbg !65
  %cond15 = trunc i64 %ge.i6414 to i1, !dbg !65
  br i1 %cond15, label %then16, label %else17, !dbg !65

then9:                                            ; preds = %then4
  ret i1 true, !dbg !65

else10:                                           ; preds = %then4
  br label %merge11, !dbg !65

merge11:                                          ; preds = %else10
  br label %merge6, !dbg !65

then16:                                           ; preds = %merge6
  %ch19 = load i64, ptr %ch, align 8, !dbg !65
  %le20 = icmp sle i64 %ch19, 102, !dbg !65
  %le.i6421 = zext i1 %le20 to i64, !dbg !65
  %cond22 = trunc i64 %le.i6421 to i1, !dbg !65
  br i1 %cond22, label %then23, label %else24, !dbg !65

else17:                                           ; preds = %merge6
  br label %merge18, !dbg !66

merge18:                                          ; preds = %else17, %merge25
  %ifval26 = phi i64 [ 0, %merge25 ], [ 0, %else17 ], !dbg !66
  ret i1 false, !dbg !67

then23:                                           ; preds = %then16
  ret i1 true, !dbg !66

else24:                                           ; preds = %then16
  br label %merge25, !dbg !66

merge25:                                          ; preds = %else24
  br label %merge18, !dbg !66
}

define internal i64 @parser_hex_value(i64 %0) !dbg !68 {
entry:
  %ch = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %ch, align 8, !dbg !67
  %ch1 = load i64, ptr %ch, align 8, !dbg !67
  %ge = icmp sge i64 %ch1, 48, !dbg !67
  %ge.i64 = zext i1 %ge to i64, !dbg !67
  %cond = trunc i64 %ge.i64 to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !67
  %le = icmp sle i64 %ch2, 57, !dbg !67
  %le.i64 = zext i1 %le to i64, !dbg !67
  %cond3 = trunc i64 %le.i64 to i1, !dbg !67
  br i1 %cond3, label %then4, label %else5, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !69
  %ch8 = load i64, ptr %ch, align 8, !dbg !69
  %ge9 = icmp sge i64 %ch8, 65, !dbg !69
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !69
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !69
  br i1 %cond11, label %then12, label %else13, !dbg !69

then4:                                            ; preds = %then
  %ch7 = load i64, ptr %ch, align 8, !dbg !69
  %sub = sub i64 %ch7, 48, !dbg !69
  ret i64 %sub, !dbg !69

else5:                                            ; preds = %then
  br label %merge6, !dbg !69

merge6:                                           ; preds = %else5
  br label %merge, !dbg !69

then12:                                           ; preds = %merge
  %ch15 = load i64, ptr %ch, align 8, !dbg !69
  %le16 = icmp sle i64 %ch15, 70, !dbg !69
  %le.i6417 = zext i1 %le16 to i64, !dbg !69
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !69
  br i1 %cond18, label %then19, label %else20, !dbg !69

else13:                                           ; preds = %merge
  br label %merge14, !dbg !70

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !70
  %ch25 = load i64, ptr %ch, align 8, !dbg !70
  %ge26 = icmp sge i64 %ch25, 97, !dbg !70
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !70
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !70
  br i1 %cond28, label %then29, label %else30, !dbg !70

then19:                                           ; preds = %then12
  %ch22 = load i64, ptr %ch, align 8, !dbg !70
  %sub23 = sub i64 %ch22, 65, !dbg !70
  %add = add i64 %sub23, 10, !dbg !70
  ret i64 %add, !dbg !70

else20:                                           ; preds = %then12
  br label %merge21, !dbg !70

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !70

then29:                                           ; preds = %merge14
  %ch32 = load i64, ptr %ch, align 8, !dbg !70
  %le33 = icmp sle i64 %ch32, 102, !dbg !70
  %le.i6434 = zext i1 %le33 to i64, !dbg !70
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !70
  br i1 %cond35, label %then36, label %else37, !dbg !70

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !71

merge31:                                          ; preds = %else30, %merge38
  %ifval42 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !71
  ret i64 -1, !dbg !72

then36:                                           ; preds = %then29
  %ch39 = load i64, ptr %ch, align 8, !dbg !71
  %sub40 = sub i64 %ch39, 97, !dbg !71
  %add41 = add i64 %sub40, 10, !dbg !71
  ret i64 %add41, !dbg !71

else37:                                           ; preds = %then29
  br label %merge38, !dbg !71

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !71
}

define internal i64 @parser_peek(ptr %0) !dbg !73 {
entry:
  %p = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %p, align 8, !dbg !72
  %p1 = load ptr, ptr %p, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !72
  %pos = load i64, ptr %field, align 8, !dbg !72
  %p2 = load ptr, ptr %p, align 8, !dbg !72
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !72
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !72
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !72
  %input_len = load i64, ptr %field5, align 8, !dbg !72
  %ge = icmp sge i64 %pos, %input_len, !dbg !72
  %ge.i64 = zext i1 %ge to i64, !dbg !72
  %cond = trunc i64 %ge.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret i64 -1, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %p6 = load ptr, ptr %p, align 8, !dbg !75
  %v.i647 = ptrtoint ptr %p6 to i64, !dbg !75
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !75
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !75
  %input = load i64, ptr %field9, align 8, !dbg !75
  %p10 = load ptr, ptr %p, align 8, !dbg !75
  %v.i6411 = ptrtoint ptr %p10 to i64, !dbg !75
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !75
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !75
  %pos14 = load i64, ptr %field13, align 8, !dbg !75
  %call = call i64 @byte_at(i64 %input, i64 %pos14), !dbg !75
  ret i64 %call, !dbg !75
}

declare i64 @byte_at(ptr, i64)

define internal i64 @parser_advance(ptr %0) !dbg !76 {
entry:
  %p = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %p, align 8, !dbg !75
  %p1 = load ptr, ptr %p, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !75
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !75
  %pos = load i64, ptr %field, align 8, !dbg !75
  %p2 = load ptr, ptr %p, align 8, !dbg !75
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !75
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !75
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !75
  %input_len = load i64, ptr %field5, align 8, !dbg !75
  %ge = icmp sge i64 %pos, %input_len, !dbg !75
  %ge.i64 = zext i1 %ge to i64, !dbg !75
  %cond = trunc i64 %ge.i64 to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  ret i64 -1, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %p6 = load ptr, ptr %p, align 8, !dbg !80
  %v.i647 = ptrtoint ptr %p6 to i64, !dbg !80
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !80
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !80
  %input = load i64, ptr %field9, align 8, !dbg !80
  %p10 = load ptr, ptr %p, align 8, !dbg !80
  %v.i6411 = ptrtoint ptr %p10 to i64, !dbg !80
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !80
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !80
  %pos14 = load i64, ptr %field13, align 8, !dbg !80
  %call = call i64 @byte_at(i64 %input, i64 %pos14), !dbg !80
  %ch = alloca i64, align 8, !dbg !80
  store i64 %call, ptr %ch, align 8, !dbg !80
    #dbg_declare(ptr %ch, !78, !DIExpression(), !81)
  %p15 = load ptr, ptr %p, align 8, !dbg !82
  %v.i6416 = ptrtoint ptr %p15 to i64, !dbg !82
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !82
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !82
  %pos19 = load i64, ptr %field18, align 8, !dbg !82
  %add = add i64 %pos19, 1, !dbg !82
  %p20 = load ptr, ptr %p, align 8, !dbg !82
  %v.i6421 = ptrtoint ptr %p20 to i64, !dbg !82
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !82
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !82
  store i64 %add, ptr %field23, align 8, !dbg !82
  %p24 = load ptr, ptr %p, align 8, !dbg !83
  %v.i6425 = ptrtoint ptr %p24 to i64, !dbg !83
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !83
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 6, !dbg !83
  %steps = load i64, ptr %field27, align 8, !dbg !83
  %add28 = add i64 %steps, 1, !dbg !83
  %p29 = load ptr, ptr %p, align 8, !dbg !83
  %v.i6430 = ptrtoint ptr %p29 to i64, !dbg !83
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !83
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 6, !dbg !83
  store i64 %add28, ptr %field32, align 8, !dbg !83
  %p33 = load ptr, ptr %p, align 8, !dbg !83
  %v.i6434 = ptrtoint ptr %p33 to i64, !dbg !83
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !83
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 6, !dbg !83
  %steps37 = load i64, ptr %field36, align 8, !dbg !83
  %gt = icmp sgt i64 %steps37, 200000, !dbg !83
  %gt.i64 = zext i1 %gt to i64, !dbg !83
  %cond38 = trunc i64 %gt.i64 to i1, !dbg !83
  br i1 %cond38, label %then39, label %else40, !dbg !83

then39:                                           ; preds = %merge
  %p42 = load ptr, ptr %p, align 8, !dbg !83
  %v.i6443 = ptrtoint ptr %p42 to i64, !dbg !83
  %etag = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !83
  %a.ptr = inttoptr i64 %v.i6443 to ptr, !dbg !83
  %a.ptr44 = inttoptr i64 %etag to ptr, !dbg !83
  call void @parser_fail(ptr %a.ptr, ptr %a.ptr44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !83
  ret i64 %call, !dbg !84

else40:                                           ; preds = %merge
  br label %merge41, !dbg !84

merge41:                                          ; preds = %else40
  %eq = icmp eq i64 %call, 10, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond45 = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond45, label %then46, label %else47, !dbg !84

then46:                                           ; preds = %merge41
  %p49 = load ptr, ptr %p, align 8, !dbg !85
  %v.i6450 = ptrtoint ptr %p49 to i64, !dbg !85
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !85
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !85
  %line = load i64, ptr %field52, align 8, !dbg !85
  %add53 = add i64 %line, 1, !dbg !85
  %p54 = load ptr, ptr %p, align 8, !dbg !85
  %v.i6455 = ptrtoint ptr %p54 to i64, !dbg !85
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !85
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 3, !dbg !85
  store i64 %add53, ptr %field57, align 8, !dbg !85
  %p58 = load ptr, ptr %p, align 8, !dbg !86
  %v.i6459 = ptrtoint ptr %p58 to i64, !dbg !86
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !86
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 4, !dbg !86
  store i64 1, ptr %field61, align 8, !dbg !86
  br label %merge48, !dbg !86

else47:                                           ; preds = %merge41
  %p62 = load ptr, ptr %p, align 8, !dbg !87
  %v.i6463 = ptrtoint ptr %p62 to i64, !dbg !87
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !87
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 4, !dbg !87
  %column = load i64, ptr %field65, align 8, !dbg !87
  %add66 = add i64 %column, 1, !dbg !87
  %p67 = load ptr, ptr %p, align 8, !dbg !87
  %v.i6468 = ptrtoint ptr %p67 to i64, !dbg !87
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !87
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 4, !dbg !87
  store i64 %add66, ptr %field70, align 8, !dbg !87
  br label %merge48, !dbg !87

merge48:                                          ; preds = %else47, %then46
  %ifval = phi i64 [ 1, %then46 ], [ %add66, %else47 ], !dbg !87
  ret i64 %call, !dbg !88
}

define internal void @parser_skip_whitespace(ptr %0) !dbg !89 {
entry:
  %p = alloca ptr, align 8, !dbg !88
  store ptr %0, ptr %p, align 8, !dbg !88
  br label %while.cond, !dbg !92

while.cond:                                       ; preds = %merge12, %entry
  br i1 true, label %while.body, label %while.end, !dbg !92

while.body:                                       ; preds = %while.cond
  %p1 = load ptr, ptr %p, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !93
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %call = call i64 @parser_peek(ptr %a.ptr), !dbg !93
  %ch = alloca i64, align 8, !dbg !93
  store i64 %call, ptr %ch, align 8, !dbg !93
    #dbg_declare(ptr %ch, !91, !DIExpression(), !94)
  %call2 = call i1 @parser_is_whitespace(i64 %call), !dbg !93
  %p.i64 = zext i1 %call2 to i64, !dbg !93
  %eq = icmp eq i64 %p.i64, 0, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

while.end:                                        ; preds = %while.cond
  ret void, !dbg !95

then:                                             ; preds = %while.body
  ret void, !dbg !96

else:                                             ; preds = %while.body
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  %p3 = load ptr, ptr %p, align 8, !dbg !96
  %v.i644 = ptrtoint ptr %p3 to i64, !dbg !96
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !96
  %call6 = call i64 @parser_advance(ptr %a.ptr5), !dbg !96
  %p7 = load ptr, ptr %p, align 8, !dbg !96
  %v.i648 = ptrtoint ptr %p7 to i64, !dbg !96
  %s.ptr = inttoptr i64 %v.i648 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !96
  %has_error = load i64, ptr %field, align 8, !dbg !96
  %cond9 = trunc i64 %has_error to i1, !dbg !96
  br i1 %cond9, label %then10, label %else11, !dbg !96

then10:                                           ; preds = %merge
  ret void, !dbg !95

else11:                                           ; preds = %merge
  br label %merge12, !dbg !95

merge12:                                          ; preds = %else11
  br label %while.cond, !dbg !95
}

define internal i1 @parser_match_text(ptr %0, ptr %1) !dbg !97 {
entry:
  %p = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %p, align 8, !dbg !95
  %text = alloca ptr, align 8, !dbg !95
  store ptr %1, ptr %text, align 8, !dbg !95
  %text1 = load ptr, ptr %text, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %text1 to i64, !dbg !101
  %call = call i64 @len(i64 %v.i64), !dbg !101
  %n = alloca i64, align 8, !dbg !101
  store i64 %call, ptr %n, align 8, !dbg !101
    #dbg_declare(ptr %n, !99, !DIExpression(), !102)
  %p2 = load ptr, ptr %p, align 8, !dbg !101
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !101
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !101
  %pos = load i64, ptr %field, align 8, !dbg !101
  %add = add i64 %pos, %call, !dbg !101
  %p4 = load ptr, ptr %p, align 8, !dbg !101
  %v.i645 = ptrtoint ptr %p4 to i64, !dbg !101
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !101
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !101
  %input_len = load i64, ptr %field7, align 8, !dbg !101
  %gt = icmp sgt i64 %add, %input_len, !dbg !101
  %gt.i64 = zext i1 %gt to i64, !dbg !101
  %cond = trunc i64 %gt.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret i1 false, !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %p8 = load ptr, ptr %p, align 8, !dbg !103
  %v.i649 = ptrtoint ptr %p8 to i64, !dbg !103
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !103
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !103
  %input = load i64, ptr %field11, align 8, !dbg !103
  %p12 = load ptr, ptr %p, align 8, !dbg !103
  %v.i6413 = ptrtoint ptr %p12 to i64, !dbg !103
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !103
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !103
  %pos16 = load i64, ptr %field15, align 8, !dbg !103
  %p17 = load ptr, ptr %p, align 8, !dbg !103
  %v.i6418 = ptrtoint ptr %p17 to i64, !dbg !103
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !103
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !103
  %pos21 = load i64, ptr %field20, align 8, !dbg !103
  %add22 = add i64 %pos21, %call, !dbg !103
  %call23 = call ptr @slice(i64 %input, i64 %pos16, i64 %add22), !dbg !103
  %r.i64 = ptrtoint ptr %call23 to i64, !dbg !103
  %text24 = load ptr, ptr %text, align 8, !dbg !103
  %v.i6425 = ptrtoint ptr %text24 to i64, !dbg !103
  %streq = call i64 @str_eq(i64 %r.i64, i64 %v.i6425), !dbg !103
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !103
  %strne = zext i1 %strne.cmp to i64, !dbg !103
  %cond26 = trunc i64 %strne to i1, !dbg !103
  br i1 %cond26, label %then27, label %else28, !dbg !103

then27:                                           ; preds = %merge
  ret i1 false, !dbg !104

else28:                                           ; preds = %merge
  br label %merge29, !dbg !104

merge29:                                          ; preds = %else28
  %i = alloca i64, align 8, !dbg !105
  store i64 0, ptr %i, align 8, !dbg !105
    #dbg_declare(ptr %i, !100, !DIExpression(), !106)
  br label %while.cond, !dbg !107

while.cond:                                       ; preds = %while.body, %merge29
  %i30 = load i64, ptr %i, align 8, !dbg !107
  %lt = icmp slt i64 %i30, %call, !dbg !107
  %lt.i64 = zext i1 %lt to i64, !dbg !107
  %cond31 = trunc i64 %lt.i64 to i1, !dbg !107
  br i1 %cond31, label %while.body, label %while.end, !dbg !107

while.body:                                       ; preds = %while.cond
  %p32 = load ptr, ptr %p, align 8, !dbg !107
  %v.i6433 = ptrtoint ptr %p32 to i64, !dbg !107
  %a.ptr = inttoptr i64 %v.i6433 to ptr, !dbg !107
  %call34 = call i64 @parser_advance(ptr %a.ptr), !dbg !107
  %i35 = load i64, ptr %i, align 8, !dbg !108
  %add36 = add i64 %i35, 1, !dbg !108
  store i64 %add36, ptr %i, align 8, !dbg !108
  br label %while.cond, !dbg !108

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !109
}

declare i64 @str_eq(ptr, ptr)

define internal ptr @parser_ascii_char(i64 %0) !dbg !110 {
entry:
  %code = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %code, align 8, !dbg !109
  %code1 = load i64, ptr %code, align 8, !dbg !109
  %ge = icmp sge i64 %code1, 48, !dbg !109
  %ge.i64 = zext i1 %ge to i64, !dbg !109
  %cond = trunc i64 %ge.i64 to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  %code2 = load i64, ptr %code, align 8, !dbg !109
  %le = icmp sle i64 %code2, 57, !dbg !109
  %le.i64 = zext i1 %le to i64, !dbg !109
  %cond3 = trunc i64 %le.i64 to i1, !dbg !109
  br i1 %cond3, label %then4, label %else5, !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !115
  %code10 = load i64, ptr %code, align 8, !dbg !115
  %ge11 = icmp sge i64 %code10, 65, !dbg !115
  %ge.i6412 = zext i1 %ge11 to i64, !dbg !115
  %cond13 = trunc i64 %ge.i6412 to i1, !dbg !115
  br i1 %cond13, label %then14, label %else15, !dbg !115

then4:                                            ; preds = %then
  %digits = alloca i64, align 8, !dbg !116
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !116
    #dbg_declare(ptr %digits, !112, !DIExpression(), !117)
  %code7 = load i64, ptr %code, align 8, !dbg !115
  %sub = sub i64 %code7, 48, !dbg !115
  %code8 = load i64, ptr %code, align 8, !dbg !115
  %sub9 = sub i64 %code8, 47, !dbg !115
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %sub, i64 %sub9), !dbg !115
  %r.i64 = ptrtoint ptr %call to i64, !dbg !115
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !115
  ret ptr %ret.ptr, !dbg !115

else5:                                            ; preds = %then
  br label %merge6, !dbg !115

merge6:                                           ; preds = %else5
  br label %merge, !dbg !115

then14:                                           ; preds = %merge
  %code17 = load i64, ptr %code, align 8, !dbg !115
  %le18 = icmp sle i64 %code17, 90, !dbg !115
  %le.i6419 = zext i1 %le18 to i64, !dbg !115
  %cond20 = trunc i64 %le.i6419 to i1, !dbg !115
  br i1 %cond20, label %then21, label %else22, !dbg !115

else15:                                           ; preds = %merge
  br label %merge16, !dbg !118

merge16:                                          ; preds = %else15, %merge23
  %ifval31 = phi i64 [ 0, %merge23 ], [ 0, %else15 ], !dbg !118
  %code32 = load i64, ptr %code, align 8, !dbg !118
  %ge33 = icmp sge i64 %code32, 97, !dbg !118
  %ge.i6434 = zext i1 %ge33 to i64, !dbg !118
  %cond35 = trunc i64 %ge.i6434 to i1, !dbg !118
  br i1 %cond35, label %then36, label %else37, !dbg !118

then21:                                           ; preds = %then14
  %upper = alloca i64, align 8, !dbg !119
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %upper, align 8, !dbg !119
    #dbg_declare(ptr %upper, !113, !DIExpression(), !120)
  %code24 = load i64, ptr %code, align 8, !dbg !118
  %sub25 = sub i64 %code24, 65, !dbg !118
  %code26 = load i64, ptr %code, align 8, !dbg !118
  %sub27 = sub i64 %code26, 64, !dbg !118
  %call28 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %sub25, i64 %sub27), !dbg !118
  %r.i6429 = ptrtoint ptr %call28 to i64, !dbg !118
  %ret.ptr30 = inttoptr i64 %r.i6429 to ptr, !dbg !118
  ret ptr %ret.ptr30, !dbg !118

else22:                                           ; preds = %then14
  br label %merge23, !dbg !118

merge23:                                          ; preds = %else22
  br label %merge16, !dbg !118

then36:                                           ; preds = %merge16
  %code39 = load i64, ptr %code, align 8, !dbg !118
  %le40 = icmp sle i64 %code39, 122, !dbg !118
  %le.i6441 = zext i1 %le40 to i64, !dbg !118
  %cond42 = trunc i64 %le.i6441 to i1, !dbg !118
  br i1 %cond42, label %then43, label %else44, !dbg !118

else37:                                           ; preds = %merge16
  br label %merge38, !dbg !121

merge38:                                          ; preds = %else37, %merge45
  %ifval53 = phi i64 [ 0, %merge45 ], [ 0, %else37 ], !dbg !121
  %code54 = load i64, ptr %code, align 8, !dbg !121
  %eq = icmp eq i64 %code54, 32, !dbg !121
  %eq.i64 = zext i1 %eq to i64, !dbg !121
  %cond55 = trunc i64 %eq.i64 to i1, !dbg !121
  br i1 %cond55, label %then56, label %else57, !dbg !121

then43:                                           ; preds = %then36
  %lower = alloca i64, align 8, !dbg !122
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %lower, align 8, !dbg !122
    #dbg_declare(ptr %lower, !114, !DIExpression(), !123)
  %code46 = load i64, ptr %code, align 8, !dbg !121
  %sub47 = sub i64 %code46, 97, !dbg !121
  %code48 = load i64, ptr %code, align 8, !dbg !121
  %sub49 = sub i64 %code48, 96, !dbg !121
  %call50 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %sub47, i64 %sub49), !dbg !121
  %r.i6451 = ptrtoint ptr %call50 to i64, !dbg !121
  %ret.ptr52 = inttoptr i64 %r.i6451 to ptr, !dbg !121
  ret ptr %ret.ptr52, !dbg !121

else44:                                           ; preds = %then36
  br label %merge45, !dbg !121

merge45:                                          ; preds = %else44
  br label %merge38, !dbg !121

then56:                                           ; preds = %merge38
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !124

else57:                                           ; preds = %merge38
  br label %merge58, !dbg !124

merge58:                                          ; preds = %else57
  %code59 = load i64, ptr %code, align 8, !dbg !124
  %eq60 = icmp eq i64 %code59, 33, !dbg !124
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !124
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !124
  br i1 %cond62, label %then63, label %else64, !dbg !124

then63:                                           ; preds = %merge58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !125

else64:                                           ; preds = %merge58
  br label %merge65, !dbg !125

merge65:                                          ; preds = %else64
  %code66 = load i64, ptr %code, align 8, !dbg !125
  %eq67 = icmp eq i64 %code66, 34, !dbg !125
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !125
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !125
  br i1 %cond69, label %then70, label %else71, !dbg !125

then70:                                           ; preds = %merge65
  %call73 = call ptr @fmt_dquote_str(), !dbg !126
  %r.i6474 = ptrtoint ptr %call73 to i64, !dbg !126
  %ret.ptr75 = inttoptr i64 %r.i6474 to ptr, !dbg !126
  ret ptr %ret.ptr75, !dbg !126

else71:                                           ; preds = %merge65
  br label %merge72, !dbg !126

merge72:                                          ; preds = %else71
  %code76 = load i64, ptr %code, align 8, !dbg !126
  %eq77 = icmp eq i64 %code76, 35, !dbg !126
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !126
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !126
  br i1 %cond79, label %then80, label %else81, !dbg !126

then80:                                           ; preds = %merge72
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !127

else81:                                           ; preds = %merge72
  br label %merge82, !dbg !127

merge82:                                          ; preds = %else81
  %code83 = load i64, ptr %code, align 8, !dbg !127
  %eq84 = icmp eq i64 %code83, 36, !dbg !127
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !127
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !127
  br i1 %cond86, label %then87, label %else88, !dbg !127

then87:                                           ; preds = %merge82
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !128

else88:                                           ; preds = %merge82
  br label %merge89, !dbg !128

merge89:                                          ; preds = %else88
  %code90 = load i64, ptr %code, align 8, !dbg !128
  %eq91 = icmp eq i64 %code90, 37, !dbg !128
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !128
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !128
  br i1 %cond93, label %then94, label %else95, !dbg !128

then94:                                           ; preds = %merge89
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !129

else95:                                           ; preds = %merge89
  br label %merge96, !dbg !129

merge96:                                          ; preds = %else95
  %code97 = load i64, ptr %code, align 8, !dbg !129
  %eq98 = icmp eq i64 %code97, 38, !dbg !129
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !129
  %cond100 = trunc i64 %eq.i6499 to i1, !dbg !129
  br i1 %cond100, label %then101, label %else102, !dbg !129

then101:                                          ; preds = %merge96
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !130

else102:                                          ; preds = %merge96
  br label %merge103, !dbg !130

merge103:                                         ; preds = %else102
  %code104 = load i64, ptr %code, align 8, !dbg !130
  %eq105 = icmp eq i64 %code104, 39, !dbg !130
  %eq.i64106 = zext i1 %eq105 to i64, !dbg !130
  %cond107 = trunc i64 %eq.i64106 to i1, !dbg !130
  br i1 %cond107, label %then108, label %else109, !dbg !130

then108:                                          ; preds = %merge103
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !131

else109:                                          ; preds = %merge103
  br label %merge110, !dbg !131

merge110:                                         ; preds = %else109
  %code111 = load i64, ptr %code, align 8, !dbg !131
  %eq112 = icmp eq i64 %code111, 40, !dbg !131
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !131
  %cond114 = trunc i64 %eq.i64113 to i1, !dbg !131
  br i1 %cond114, label %then115, label %else116, !dbg !131

then115:                                          ; preds = %merge110
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !132

else116:                                          ; preds = %merge110
  br label %merge117, !dbg !132

merge117:                                         ; preds = %else116
  %code118 = load i64, ptr %code, align 8, !dbg !132
  %eq119 = icmp eq i64 %code118, 41, !dbg !132
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !132
  %cond121 = trunc i64 %eq.i64120 to i1, !dbg !132
  br i1 %cond121, label %then122, label %else123, !dbg !132

then122:                                          ; preds = %merge117
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !133

else123:                                          ; preds = %merge117
  br label %merge124, !dbg !133

merge124:                                         ; preds = %else123
  %code125 = load i64, ptr %code, align 8, !dbg !133
  %eq126 = icmp eq i64 %code125, 42, !dbg !133
  %eq.i64127 = zext i1 %eq126 to i64, !dbg !133
  %cond128 = trunc i64 %eq.i64127 to i1, !dbg !133
  br i1 %cond128, label %then129, label %else130, !dbg !133

then129:                                          ; preds = %merge124
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !134

else130:                                          ; preds = %merge124
  br label %merge131, !dbg !134

merge131:                                         ; preds = %else130
  %code132 = load i64, ptr %code, align 8, !dbg !134
  %eq133 = icmp eq i64 %code132, 43, !dbg !134
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !134
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !134
  br i1 %cond135, label %then136, label %else137, !dbg !134

then136:                                          ; preds = %merge131
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !135

else137:                                          ; preds = %merge131
  br label %merge138, !dbg !135

merge138:                                         ; preds = %else137
  %code139 = load i64, ptr %code, align 8, !dbg !135
  %eq140 = icmp eq i64 %code139, 44, !dbg !135
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !135
  %cond142 = trunc i64 %eq.i64141 to i1, !dbg !135
  br i1 %cond142, label %then143, label %else144, !dbg !135

then143:                                          ; preds = %merge138
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !136

else144:                                          ; preds = %merge138
  br label %merge145, !dbg !136

merge145:                                         ; preds = %else144
  %code146 = load i64, ptr %code, align 8, !dbg !136
  %eq147 = icmp eq i64 %code146, 45, !dbg !136
  %eq.i64148 = zext i1 %eq147 to i64, !dbg !136
  %cond149 = trunc i64 %eq.i64148 to i1, !dbg !136
  br i1 %cond149, label %then150, label %else151, !dbg !136

then150:                                          ; preds = %merge145
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !137

else151:                                          ; preds = %merge145
  br label %merge152, !dbg !137

merge152:                                         ; preds = %else151
  %code153 = load i64, ptr %code, align 8, !dbg !137
  %eq154 = icmp eq i64 %code153, 46, !dbg !137
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !137
  %cond156 = trunc i64 %eq.i64155 to i1, !dbg !137
  br i1 %cond156, label %then157, label %else158, !dbg !137

then157:                                          ; preds = %merge152
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !138

else158:                                          ; preds = %merge152
  br label %merge159, !dbg !138

merge159:                                         ; preds = %else158
  %code160 = load i64, ptr %code, align 8, !dbg !138
  %eq161 = icmp eq i64 %code160, 47, !dbg !138
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !138
  %cond163 = trunc i64 %eq.i64162 to i1, !dbg !138
  br i1 %cond163, label %then164, label %else165, !dbg !138

then164:                                          ; preds = %merge159
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !139

else165:                                          ; preds = %merge159
  br label %merge166, !dbg !139

merge166:                                         ; preds = %else165
  %code167 = load i64, ptr %code, align 8, !dbg !139
  %eq168 = icmp eq i64 %code167, 58, !dbg !139
  %eq.i64169 = zext i1 %eq168 to i64, !dbg !139
  %cond170 = trunc i64 %eq.i64169 to i1, !dbg !139
  br i1 %cond170, label %then171, label %else172, !dbg !139

then171:                                          ; preds = %merge166
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !140

else172:                                          ; preds = %merge166
  br label %merge173, !dbg !140

merge173:                                         ; preds = %else172
  %code174 = load i64, ptr %code, align 8, !dbg !140
  %eq175 = icmp eq i64 %code174, 59, !dbg !140
  %eq.i64176 = zext i1 %eq175 to i64, !dbg !140
  %cond177 = trunc i64 %eq.i64176 to i1, !dbg !140
  br i1 %cond177, label %then178, label %else179, !dbg !140

then178:                                          ; preds = %merge173
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !141

else179:                                          ; preds = %merge173
  br label %merge180, !dbg !141

merge180:                                         ; preds = %else179
  %code181 = load i64, ptr %code, align 8, !dbg !141
  %eq182 = icmp eq i64 %code181, 60, !dbg !141
  %eq.i64183 = zext i1 %eq182 to i64, !dbg !141
  %cond184 = trunc i64 %eq.i64183 to i1, !dbg !141
  br i1 %cond184, label %then185, label %else186, !dbg !141

then185:                                          ; preds = %merge180
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !142

else186:                                          ; preds = %merge180
  br label %merge187, !dbg !142

merge187:                                         ; preds = %else186
  %code188 = load i64, ptr %code, align 8, !dbg !142
  %eq189 = icmp eq i64 %code188, 61, !dbg !142
  %eq.i64190 = zext i1 %eq189 to i64, !dbg !142
  %cond191 = trunc i64 %eq.i64190 to i1, !dbg !142
  br i1 %cond191, label %then192, label %else193, !dbg !142

then192:                                          ; preds = %merge187
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !143

else193:                                          ; preds = %merge187
  br label %merge194, !dbg !143

merge194:                                         ; preds = %else193
  %code195 = load i64, ptr %code, align 8, !dbg !143
  %eq196 = icmp eq i64 %code195, 62, !dbg !143
  %eq.i64197 = zext i1 %eq196 to i64, !dbg !143
  %cond198 = trunc i64 %eq.i64197 to i1, !dbg !143
  br i1 %cond198, label %then199, label %else200, !dbg !143

then199:                                          ; preds = %merge194
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !144

else200:                                          ; preds = %merge194
  br label %merge201, !dbg !144

merge201:                                         ; preds = %else200
  %code202 = load i64, ptr %code, align 8, !dbg !144
  %eq203 = icmp eq i64 %code202, 63, !dbg !144
  %eq.i64204 = zext i1 %eq203 to i64, !dbg !144
  %cond205 = trunc i64 %eq.i64204 to i1, !dbg !144
  br i1 %cond205, label %then206, label %else207, !dbg !144

then206:                                          ; preds = %merge201
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !145

else207:                                          ; preds = %merge201
  br label %merge208, !dbg !145

merge208:                                         ; preds = %else207
  %code209 = load i64, ptr %code, align 8, !dbg !145
  %eq210 = icmp eq i64 %code209, 64, !dbg !145
  %eq.i64211 = zext i1 %eq210 to i64, !dbg !145
  %cond212 = trunc i64 %eq.i64211 to i1, !dbg !145
  br i1 %cond212, label %then213, label %else214, !dbg !145

then213:                                          ; preds = %merge208
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !146

else214:                                          ; preds = %merge208
  br label %merge215, !dbg !146

merge215:                                         ; preds = %else214
  %code216 = load i64, ptr %code, align 8, !dbg !146
  %eq217 = icmp eq i64 %code216, 91, !dbg !146
  %eq.i64218 = zext i1 %eq217 to i64, !dbg !146
  %cond219 = trunc i64 %eq.i64218 to i1, !dbg !146
  br i1 %cond219, label %then220, label %else221, !dbg !146

then220:                                          ; preds = %merge215
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !147

else221:                                          ; preds = %merge215
  br label %merge222, !dbg !147

merge222:                                         ; preds = %else221
  %code223 = load i64, ptr %code, align 8, !dbg !147
  %eq224 = icmp eq i64 %code223, 92, !dbg !147
  %eq.i64225 = zext i1 %eq224 to i64, !dbg !147
  %cond226 = trunc i64 %eq.i64225 to i1, !dbg !147
  br i1 %cond226, label %then227, label %else228, !dbg !147

then227:                                          ; preds = %merge222
  %call230 = call ptr @fmt_backslash_str(), !dbg !148
  %r.i64231 = ptrtoint ptr %call230 to i64, !dbg !148
  %ret.ptr232 = inttoptr i64 %r.i64231 to ptr, !dbg !148
  ret ptr %ret.ptr232, !dbg !148

else228:                                          ; preds = %merge222
  br label %merge229, !dbg !148

merge229:                                         ; preds = %else228
  %code233 = load i64, ptr %code, align 8, !dbg !148
  %eq234 = icmp eq i64 %code233, 93, !dbg !148
  %eq.i64235 = zext i1 %eq234 to i64, !dbg !148
  %cond236 = trunc i64 %eq.i64235 to i1, !dbg !148
  br i1 %cond236, label %then237, label %else238, !dbg !148

then237:                                          ; preds = %merge229
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !149

else238:                                          ; preds = %merge229
  br label %merge239, !dbg !149

merge239:                                         ; preds = %else238
  %code240 = load i64, ptr %code, align 8, !dbg !149
  %eq241 = icmp eq i64 %code240, 94, !dbg !149
  %eq.i64242 = zext i1 %eq241 to i64, !dbg !149
  %cond243 = trunc i64 %eq.i64242 to i1, !dbg !149
  br i1 %cond243, label %then244, label %else245, !dbg !149

then244:                                          ; preds = %merge239
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !150

else245:                                          ; preds = %merge239
  br label %merge246, !dbg !150

merge246:                                         ; preds = %else245
  %code247 = load i64, ptr %code, align 8, !dbg !150
  %eq248 = icmp eq i64 %code247, 95, !dbg !150
  %eq.i64249 = zext i1 %eq248 to i64, !dbg !150
  %cond250 = trunc i64 %eq.i64249 to i1, !dbg !150
  br i1 %cond250, label %then251, label %else252, !dbg !150

then251:                                          ; preds = %merge246
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !151

else252:                                          ; preds = %merge246
  br label %merge253, !dbg !151

merge253:                                         ; preds = %else252
  %code254 = load i64, ptr %code, align 8, !dbg !151
  %eq255 = icmp eq i64 %code254, 96, !dbg !151
  %eq.i64256 = zext i1 %eq255 to i64, !dbg !151
  %cond257 = trunc i64 %eq.i64256 to i1, !dbg !151
  br i1 %cond257, label %then258, label %else259, !dbg !151

then258:                                          ; preds = %merge253
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !152

else259:                                          ; preds = %merge253
  br label %merge260, !dbg !152

merge260:                                         ; preds = %else259
  %code261 = load i64, ptr %code, align 8, !dbg !152
  %eq262 = icmp eq i64 %code261, 123, !dbg !152
  %eq.i64263 = zext i1 %eq262 to i64, !dbg !152
  %cond264 = trunc i64 %eq.i64263 to i1, !dbg !152
  br i1 %cond264, label %then265, label %else266, !dbg !152

then265:                                          ; preds = %merge260
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !153

else266:                                          ; preds = %merge260
  br label %merge267, !dbg !153

merge267:                                         ; preds = %else266
  %code268 = load i64, ptr %code, align 8, !dbg !153
  %eq269 = icmp eq i64 %code268, 124, !dbg !153
  %eq.i64270 = zext i1 %eq269 to i64, !dbg !153
  %cond271 = trunc i64 %eq.i64270 to i1, !dbg !153
  br i1 %cond271, label %then272, label %else273, !dbg !153

then272:                                          ; preds = %merge267
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !154

else273:                                          ; preds = %merge267
  br label %merge274, !dbg !154

merge274:                                         ; preds = %else273
  %code275 = load i64, ptr %code, align 8, !dbg !154
  %eq276 = icmp eq i64 %code275, 125, !dbg !154
  %eq.i64277 = zext i1 %eq276 to i64, !dbg !154
  %cond278 = trunc i64 %eq.i64277 to i1, !dbg !154
  br i1 %cond278, label %then279, label %else280, !dbg !154

then279:                                          ; preds = %merge274
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !155

else280:                                          ; preds = %merge274
  br label %merge281, !dbg !155

merge281:                                         ; preds = %else280
  %code282 = load i64, ptr %code, align 8, !dbg !155
  %eq283 = icmp eq i64 %code282, 126, !dbg !155
  %eq.i64284 = zext i1 %eq283 to i64, !dbg !155
  %cond285 = trunc i64 %eq.i64284 to i1, !dbg !155
  br i1 %cond285, label %then286, label %else287, !dbg !155

then286:                                          ; preds = %merge281
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !156

else287:                                          ; preds = %merge281
  br label %merge288, !dbg !156

merge288:                                         ; preds = %else287
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !157
}

define internal i1 @parser_enter_depth(ptr %0) !dbg !158 {
entry:
  %p = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %p, align 8, !dbg !157
  %p1 = load ptr, ptr %p, align 8, !dbg !157
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !157
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !157
  %depth = load i64, ptr %field, align 8, !dbg !157
  %ge = icmp sge i64 %depth, 128, !dbg !157
  %ge.i64 = zext i1 %ge to i64, !dbg !157
  %cond = trunc i64 %ge.i64 to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  %p2 = load ptr, ptr %p, align 8, !dbg !157
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !157
  %etag = call i64 @JsonErrorKind.DepthExceeded(), !dbg !157
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !157
  %a.ptr4 = inttoptr i64 %etag to ptr, !dbg !157
  call void @parser_fail(ptr %a.ptr, ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !157
  ret i1 false, !dbg !159

else:                                             ; preds = %entry
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %p5 = load ptr, ptr %p, align 8, !dbg !160
  %v.i646 = ptrtoint ptr %p5 to i64, !dbg !160
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !160
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !160
  %depth9 = load i64, ptr %field8, align 8, !dbg !160
  %add = add i64 %depth9, 1, !dbg !160
  %p10 = load ptr, ptr %p, align 8, !dbg !160
  %v.i6411 = ptrtoint ptr %p10 to i64, !dbg !160
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !160
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 5, !dbg !160
  store i64 %add, ptr %field13, align 8, !dbg !160
  ret i1 true, !dbg !161
}

declare i64 @JsonErrorKind.DepthExceeded()

define internal void @parser_leave_depth(ptr %0) !dbg !162 {
entry:
  %p = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %p, align 8, !dbg !161
  %p1 = load ptr, ptr %p, align 8, !dbg !161
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !161
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !161
  %depth = load i64, ptr %field, align 8, !dbg !161
  %gt = icmp sgt i64 %depth, 0, !dbg !161
  %gt.i64 = zext i1 %gt to i64, !dbg !161
  %cond = trunc i64 %gt.i64 to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %entry
  %p2 = load ptr, ptr %p, align 8, !dbg !163
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !163
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !163
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !163
  %depth6 = load i64, ptr %field5, align 8, !dbg !163
  %sub = sub i64 %depth6, 1, !dbg !163
  %p7 = load ptr, ptr %p, align 8, !dbg !163
  %v.i648 = ptrtoint ptr %p7 to i64, !dbg !163
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !163
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !163
  store i64 %sub, ptr %field10, align 8, !dbg !163
  br label %merge, !dbg !163

else:                                             ; preds = %entry
  br label %merge, !dbg !163

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !163
  ret void, !dbg !163
}

define internal ptr @parse_hex_quad(ptr %0) !dbg !164 {
entry:
  %p = alloca ptr, align 8, !dbg !163
  store ptr %0, ptr %p, align 8, !dbg !163
  %value = alloca i64, align 8, !dbg !169
  store i64 0, ptr %value, align 8, !dbg !169
    #dbg_declare(ptr %value, !166, !DIExpression(), !170)
  %i = alloca i64, align 8, !dbg !171
  store i64 0, ptr %i, align 8, !dbg !171
    #dbg_declare(ptr %i, !167, !DIExpression(), !172)
  br label %while.cond, !dbg !173

while.cond:                                       ; preds = %merge35, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !173
  %lt = icmp slt i64 %i1, 4, !dbg !173
  %lt.i64 = zext i1 %lt to i64, !dbg !173
  %cond = trunc i64 %lt.i64 to i1, !dbg !173
  br i1 %cond, label %while.body, label %while.end, !dbg !173

while.body:                                       ; preds = %while.cond
  %p2 = load ptr, ptr %p, align 8, !dbg !174
  %v.i64 = ptrtoint ptr %p2 to i64, !dbg !174
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !174
  %call = call i64 @parser_peek(ptr %a.ptr), !dbg !174
  %ch = alloca i64, align 8, !dbg !174
  store i64 %call, ptr %ch, align 8, !dbg !174
    #dbg_declare(ptr %ch, !168, !DIExpression(), !175)
  %lt3 = icmp slt i64 %call, 0, !dbg !174
  %lt.i644 = zext i1 %lt3 to i64, !dbg !174
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !174
  br i1 %cond5, label %then, label %else, !dbg !174

while.end:                                        ; preds = %while.cond
  %value41 = load i64, ptr %value, align 8, !dbg !176
  %call42 = call ptr @parsed_int_ok(i64 %value41), !dbg !176
  %r.i6443 = ptrtoint ptr %call42 to i64, !dbg !176
  %ret.ptr44 = inttoptr i64 %r.i6443 to ptr, !dbg !176
  ret ptr %ret.ptr44, !dbg !176

then:                                             ; preds = %while.body
  %p6 = load ptr, ptr %p, align 8, !dbg !174
  %v.i647 = ptrtoint ptr %p6 to i64, !dbg !174
  %etag = call i64 @JsonErrorKind.UnexpectedEOF(), !dbg !174
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !174
  %a.ptr9 = inttoptr i64 %etag to ptr, !dbg !174
  call void @parser_fail(ptr %a.ptr8, ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !174
  %call10 = call ptr @parsed_int_err(), !dbg !177
  %r.i64 = ptrtoint ptr %call10 to i64, !dbg !177
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !177
  ret ptr %ret.ptr, !dbg !177

else:                                             ; preds = %while.body
  br label %merge, !dbg !177

merge:                                            ; preds = %else
  %call11 = call i1 @parser_is_hex_digit(i64 %call), !dbg !177
  %p.i64 = zext i1 %call11 to i64, !dbg !177
  %eq = icmp eq i64 %p.i64, 0, !dbg !177
  %eq.i64 = zext i1 %eq to i64, !dbg !177
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !177
  br i1 %cond12, label %then13, label %else14, !dbg !177

then13:                                           ; preds = %merge
  %p16 = load ptr, ptr %p, align 8, !dbg !177
  %v.i6417 = ptrtoint ptr %p16 to i64, !dbg !177
  %etag18 = call i64 @JsonErrorKind.InvalidEscape(), !dbg !177
  %a.ptr19 = inttoptr i64 %v.i6417 to ptr, !dbg !177
  %a.ptr20 = inttoptr i64 %etag18 to ptr, !dbg !177
  call void @parser_fail(ptr %a.ptr19, ptr %a.ptr20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !177
  %call21 = call ptr @parsed_int_err(), !dbg !178
  %r.i6422 = ptrtoint ptr %call21 to i64, !dbg !178
  %ret.ptr23 = inttoptr i64 %r.i6422 to ptr, !dbg !178
  ret ptr %ret.ptr23, !dbg !178

else14:                                           ; preds = %merge
  br label %merge15, !dbg !178

merge15:                                          ; preds = %else14
  %value24 = load i64, ptr %value, align 8, !dbg !179
  %mul = mul i64 %value24, 16, !dbg !179
  %call25 = call i64 @parser_hex_value(i64 %call), !dbg !179
  %add = add i64 %mul, %call25, !dbg !179
  store i64 %add, ptr %value, align 8, !dbg !179
  %p26 = load ptr, ptr %p, align 8, !dbg !179
  %v.i6427 = ptrtoint ptr %p26 to i64, !dbg !179
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !179
  %call29 = call i64 @parser_advance(ptr %a.ptr28), !dbg !179
  %p30 = load ptr, ptr %p, align 8, !dbg !179
  %v.i6431 = ptrtoint ptr %p30 to i64, !dbg !179
  %s.ptr = inttoptr i64 %v.i6431 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !179
  %has_error = load i64, ptr %field, align 8, !dbg !179
  %cond32 = trunc i64 %has_error to i1, !dbg !179
  br i1 %cond32, label %then33, label %else34, !dbg !179

then33:                                           ; preds = %merge15
  %call36 = call ptr @parsed_int_err(), !dbg !180
  %r.i6437 = ptrtoint ptr %call36 to i64, !dbg !180
  %ret.ptr38 = inttoptr i64 %r.i6437 to ptr, !dbg !180
  ret ptr %ret.ptr38, !dbg !180

else34:                                           ; preds = %merge15
  br label %merge35, !dbg !180

merge35:                                          ; preds = %else34
  %i39 = load i64, ptr %i, align 8, !dbg !181
  %add40 = add i64 %i39, 1, !dbg !181
  store i64 %add40, ptr %i, align 8, !dbg !181
  br label %while.cond, !dbg !181
}

declare i64 @JsonErrorKind.UnexpectedEOF()

declare i64 @JsonErrorKind.InvalidEscape()

define internal ptr @parse_unicode_escape(ptr %0) !dbg !182 {
entry:
  %p = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %p, align 8, !dbg !176
  %p1 = load ptr, ptr %p, align 8, !dbg !187
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !187
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !187
  %call = call ptr @parse_hex_quad(ptr %a.ptr), !dbg !187
  %r.i64 = ptrtoint ptr %call to i64, !dbg !187
  %first = alloca i64, align 8, !dbg !187
  store i64 %r.i64, ptr %first, align 8, !dbg !187
    #dbg_declare(ptr %first, !184, !DIExpression(), !188)
  %s.ptr = inttoptr i64 %r.i64 to ptr, !dbg !187
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !187
  %ok = load i64, ptr %field, align 8, !dbg !187
  %eq = icmp eq i64 %ok, 0, !dbg !187
  %eq.i64 = zext i1 %eq to i64, !dbg !187
  %cond = trunc i64 %eq.i64 to i1, !dbg !187
  br i1 %cond, label %then, label %else, !dbg !187

then:                                             ; preds = %entry
  %call2 = call ptr @parsed_string_err(), !dbg !189
  %r.i643 = ptrtoint ptr %call2 to i64, !dbg !189
  %ret.ptr = inttoptr i64 %r.i643 to ptr, !dbg !189
  ret ptr %ret.ptr, !dbg !189

else:                                             ; preds = %entry
  br label %merge, !dbg !189

merge:                                            ; preds = %else
  %code = alloca i64, align 8, !dbg !190
  %s.ptr4 = inttoptr i64 %r.i64 to ptr, !dbg !190
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !190
  %value = load i64, ptr %field5, align 8, !dbg !190
  store i64 %value, ptr %code, align 8, !dbg !190
    #dbg_declare(ptr %code, !185, !DIExpression(), !191)
  %code6 = load i64, ptr %code, align 8, !dbg !190
  %ge = icmp sge i64 %code6, 55296, !dbg !190
  %ge.i64 = zext i1 %ge to i64, !dbg !190
  %cond7 = trunc i64 %ge.i64 to i1, !dbg !190
  br i1 %cond7, label %then8, label %else9, !dbg !190

then8:                                            ; preds = %merge
  %code11 = load i64, ptr %code, align 8, !dbg !190
  %le = icmp sle i64 %code11, 56319, !dbg !190
  %le.i64 = zext i1 %le to i64, !dbg !190
  %cond12 = trunc i64 %le.i64 to i1, !dbg !190
  br i1 %cond12, label %then13, label %else14, !dbg !190

else9:                                            ; preds = %merge
  br label %merge10, !dbg !192

merge10:                                          ; preds = %else9, %merge15
  %ifval110 = phi i64 [ %ifval, %merge15 ], [ 0, %else9 ], !dbg !192
  %code111 = load i64, ptr %code, align 8, !dbg !192
  %ge112 = icmp sge i64 %code111, 56320, !dbg !192
  %ge.i64113 = zext i1 %ge112 to i64, !dbg !192
  %cond114 = trunc i64 %ge.i64113 to i1, !dbg !192
  br i1 %cond114, label %then115, label %else116, !dbg !192

then13:                                           ; preds = %then8
  %p16 = load ptr, ptr %p, align 8, !dbg !190
  %v.i6417 = ptrtoint ptr %p16 to i64, !dbg !190
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !190
  %call19 = call i64 @parser_peek(ptr %a.ptr18), !dbg !190
  %ne = icmp ne i64 %call19, 92, !dbg !190
  %ne.i64 = zext i1 %ne to i64, !dbg !190
  %cond20 = trunc i64 %ne.i64 to i1, !dbg !190
  br i1 %cond20, label %then21, label %else22, !dbg !190

else14:                                           ; preds = %then8
  br label %merge15, !dbg !192

merge15:                                          ; preds = %else14, %merge95
  %ifval = phi i64 [ %add109, %merge95 ], [ 0, %else14 ], !dbg !192
  br label %merge10, !dbg !192

then21:                                           ; preds = %then13
  %p24 = load ptr, ptr %p, align 8, !dbg !190
  %v.i6425 = ptrtoint ptr %p24 to i64, !dbg !190
  %etag = call i64 @JsonErrorKind.InvalidUtf8(), !dbg !190
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !190
  %a.ptr27 = inttoptr i64 %etag to ptr, !dbg !190
  call void @parser_fail(ptr %a.ptr26, ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !190
  %call28 = call ptr @parsed_string_err(), !dbg !193
  %r.i6429 = ptrtoint ptr %call28 to i64, !dbg !193
  %ret.ptr30 = inttoptr i64 %r.i6429 to ptr, !dbg !193
  ret ptr %ret.ptr30, !dbg !193

else22:                                           ; preds = %then13
  br label %merge23, !dbg !193

merge23:                                          ; preds = %else22
  %p31 = load ptr, ptr %p, align 8, !dbg !193
  %v.i6432 = ptrtoint ptr %p31 to i64, !dbg !193
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !193
  %call34 = call i64 @parser_advance(ptr %a.ptr33), !dbg !193
  %p35 = load ptr, ptr %p, align 8, !dbg !193
  %v.i6436 = ptrtoint ptr %p35 to i64, !dbg !193
  %a.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !193
  %call38 = call i64 @parser_peek(ptr %a.ptr37), !dbg !193
  %ne39 = icmp ne i64 %call38, 117, !dbg !193
  %ne.i6440 = zext i1 %ne39 to i64, !dbg !193
  %cond41 = trunc i64 %ne.i6440 to i1, !dbg !193
  br i1 %cond41, label %then42, label %else43, !dbg !193

then42:                                           ; preds = %merge23
  %p45 = load ptr, ptr %p, align 8, !dbg !193
  %v.i6446 = ptrtoint ptr %p45 to i64, !dbg !193
  %etag47 = call i64 @JsonErrorKind.InvalidUtf8(), !dbg !193
  %a.ptr48 = inttoptr i64 %v.i6446 to ptr, !dbg !193
  %a.ptr49 = inttoptr i64 %etag47 to ptr, !dbg !193
  call void @parser_fail(ptr %a.ptr48, ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %call50 = call ptr @parsed_string_err(), !dbg !194
  %r.i6451 = ptrtoint ptr %call50 to i64, !dbg !194
  %ret.ptr52 = inttoptr i64 %r.i6451 to ptr, !dbg !194
  ret ptr %ret.ptr52, !dbg !194

else43:                                           ; preds = %merge23
  br label %merge44, !dbg !194

merge44:                                          ; preds = %else43
  %p53 = load ptr, ptr %p, align 8, !dbg !194
  %v.i6454 = ptrtoint ptr %p53 to i64, !dbg !194
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !194
  %call56 = call i64 @parser_advance(ptr %a.ptr55), !dbg !194
  %p57 = load ptr, ptr %p, align 8, !dbg !195
  %v.i6458 = ptrtoint ptr %p57 to i64, !dbg !195
  %a.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !195
  %call60 = call ptr @parse_hex_quad(ptr %a.ptr59), !dbg !195
  %r.i6461 = ptrtoint ptr %call60 to i64, !dbg !195
  %second = alloca i64, align 8, !dbg !195
  store i64 %r.i6461, ptr %second, align 8, !dbg !195
    #dbg_declare(ptr %second, !186, !DIExpression(), !196)
  %s.ptr62 = inttoptr i64 %r.i6461 to ptr, !dbg !195
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr62, i32 0, i32 1, !dbg !195
  %ok64 = load i64, ptr %field63, align 8, !dbg !195
  %eq65 = icmp eq i64 %ok64, 0, !dbg !195
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !195
  %cond67 = trunc i64 %eq.i6466 to i1, !dbg !195
  br i1 %cond67, label %then68, label %else69, !dbg !195

then68:                                           ; preds = %merge44
  %call71 = call ptr @parsed_string_err(), !dbg !197
  %r.i6472 = ptrtoint ptr %call71 to i64, !dbg !197
  %ret.ptr73 = inttoptr i64 %r.i6472 to ptr, !dbg !197
  ret ptr %ret.ptr73, !dbg !197

else69:                                           ; preds = %merge44
  br label %merge70, !dbg !197

merge70:                                          ; preds = %else69
  %s.ptr74 = inttoptr i64 %r.i6461 to ptr, !dbg !197
  %field75 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !197
  %value76 = load i64, ptr %field75, align 8, !dbg !197
  %lt = icmp slt i64 %value76, 56320, !dbg !197
  %lt.i64 = zext i1 %lt to i64, !dbg !197
  %cond77 = trunc i64 %lt.i64 to i1, !dbg !197
  br i1 %cond77, label %then78, label %else79, !dbg !197

then78:                                           ; preds = %merge70
  %p81 = load ptr, ptr %p, align 8, !dbg !197
  %v.i6482 = ptrtoint ptr %p81 to i64, !dbg !197
  %etag83 = call i64 @JsonErrorKind.InvalidUtf8(), !dbg !197
  %a.ptr84 = inttoptr i64 %v.i6482 to ptr, !dbg !197
  %a.ptr85 = inttoptr i64 %etag83 to ptr, !dbg !197
  call void @parser_fail(ptr %a.ptr84, ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !197
  %call86 = call ptr @parsed_string_err(), !dbg !198
  %r.i6487 = ptrtoint ptr %call86 to i64, !dbg !198
  %ret.ptr88 = inttoptr i64 %r.i6487 to ptr, !dbg !198
  ret ptr %ret.ptr88, !dbg !198

else79:                                           ; preds = %merge70
  br label %merge80, !dbg !198

merge80:                                          ; preds = %else79
  %s.ptr89 = inttoptr i64 %r.i6461 to ptr, !dbg !198
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr89, i32 0, i32 0, !dbg !198
  %value91 = load i64, ptr %field90, align 8, !dbg !198
  %gt = icmp sgt i64 %value91, 57343, !dbg !198
  %gt.i64 = zext i1 %gt to i64, !dbg !198
  %cond92 = trunc i64 %gt.i64 to i1, !dbg !198
  br i1 %cond92, label %then93, label %else94, !dbg !198

then93:                                           ; preds = %merge80
  %p96 = load ptr, ptr %p, align 8, !dbg !198
  %v.i6497 = ptrtoint ptr %p96 to i64, !dbg !198
  %etag98 = call i64 @JsonErrorKind.InvalidUtf8(), !dbg !198
  %a.ptr99 = inttoptr i64 %v.i6497 to ptr, !dbg !198
  %a.ptr100 = inttoptr i64 %etag98 to ptr, !dbg !198
  call void @parser_fail(ptr %a.ptr99, ptr %a.ptr100, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !198
  %call101 = call ptr @parsed_string_err(), !dbg !199
  %r.i64102 = ptrtoint ptr %call101 to i64, !dbg !199
  %ret.ptr103 = inttoptr i64 %r.i64102 to ptr, !dbg !199
  ret ptr %ret.ptr103, !dbg !199

else94:                                           ; preds = %merge80
  br label %merge95, !dbg !199

merge95:                                          ; preds = %else94
  %code104 = load i64, ptr %code, align 8, !dbg !192
  %sub = sub i64 %code104, 55296, !dbg !192
  %mul = mul i64 %sub, 1024, !dbg !192
  %add = add i64 65536, %mul, !dbg !192
  %s.ptr105 = inttoptr i64 %r.i6461 to ptr, !dbg !192
  %field106 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr105, i32 0, i32 0, !dbg !192
  %value107 = load i64, ptr %field106, align 8, !dbg !192
  %sub108 = sub i64 %value107, 56320, !dbg !192
  %add109 = add i64 %add, %sub108, !dbg !192
  store i64 %add109, ptr %code, align 8, !dbg !192
  br label %merge15, !dbg !192

then115:                                          ; preds = %merge10
  %code118 = load i64, ptr %code, align 8, !dbg !192
  %le119 = icmp sle i64 %code118, 57343, !dbg !192
  %le.i64120 = zext i1 %le119 to i64, !dbg !192
  %cond121 = trunc i64 %le.i64120 to i1, !dbg !192
  br i1 %cond121, label %then122, label %else123, !dbg !192

else116:                                          ; preds = %merge10
  br label %merge117, !dbg !200

merge117:                                         ; preds = %else116, %merge124
  %ifval133 = phi i64 [ 0, %merge124 ], [ 0, %else116 ], !dbg !200
  %code134 = load i64, ptr %code, align 8, !dbg !200
  %eq135 = icmp eq i64 %code134, 8, !dbg !200
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !200
  %cond137 = trunc i64 %eq.i64136 to i1, !dbg !200
  br i1 %cond137, label %then138, label %else139, !dbg !200

then122:                                          ; preds = %then115
  %p125 = load ptr, ptr %p, align 8, !dbg !192
  %v.i64126 = ptrtoint ptr %p125 to i64, !dbg !192
  %etag127 = call i64 @JsonErrorKind.InvalidUtf8(), !dbg !192
  %a.ptr128 = inttoptr i64 %v.i64126 to ptr, !dbg !192
  %a.ptr129 = inttoptr i64 %etag127 to ptr, !dbg !192
  call void @parser_fail(ptr %a.ptr128, ptr %a.ptr129, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !192
  %call130 = call ptr @parsed_string_err(), !dbg !200
  %r.i64131 = ptrtoint ptr %call130 to i64, !dbg !200
  %ret.ptr132 = inttoptr i64 %r.i64131 to ptr, !dbg !200
  ret ptr %ret.ptr132, !dbg !200

else123:                                          ; preds = %then115
  br label %merge124, !dbg !200

merge124:                                         ; preds = %else123
  br label %merge117, !dbg !200

then138:                                          ; preds = %merge117
  %call141 = call ptr @fmt_backspace_str(), !dbg !201
  %r.i64142 = ptrtoint ptr %call141 to i64, !dbg !201
  %a.ptr143 = inttoptr i64 %r.i64142 to ptr, !dbg !201
  %call144 = call ptr @parsed_string_ok(ptr %a.ptr143), !dbg !201
  %r.i64145 = ptrtoint ptr %call144 to i64, !dbg !201
  %ret.ptr146 = inttoptr i64 %r.i64145 to ptr, !dbg !201
  ret ptr %ret.ptr146, !dbg !201

else139:                                          ; preds = %merge117
  br label %merge140, !dbg !201

merge140:                                         ; preds = %else139
  %code147 = load i64, ptr %code, align 8, !dbg !201
  %eq148 = icmp eq i64 %code147, 9, !dbg !201
  %eq.i64149 = zext i1 %eq148 to i64, !dbg !201
  %cond150 = trunc i64 %eq.i64149 to i1, !dbg !201
  br i1 %cond150, label %then151, label %else152, !dbg !201

then151:                                          ; preds = %merge140
  %call154 = call ptr @fmt_tab_str(), !dbg !202
  %r.i64155 = ptrtoint ptr %call154 to i64, !dbg !202
  %a.ptr156 = inttoptr i64 %r.i64155 to ptr, !dbg !202
  %call157 = call ptr @parsed_string_ok(ptr %a.ptr156), !dbg !202
  %r.i64158 = ptrtoint ptr %call157 to i64, !dbg !202
  %ret.ptr159 = inttoptr i64 %r.i64158 to ptr, !dbg !202
  ret ptr %ret.ptr159, !dbg !202

else152:                                          ; preds = %merge140
  br label %merge153, !dbg !202

merge153:                                         ; preds = %else152
  %code160 = load i64, ptr %code, align 8, !dbg !202
  %eq161 = icmp eq i64 %code160, 10, !dbg !202
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !202
  %cond163 = trunc i64 %eq.i64162 to i1, !dbg !202
  br i1 %cond163, label %then164, label %else165, !dbg !202

then164:                                          ; preds = %merge153
  %call167 = call ptr @fmt_newline_str(), !dbg !203
  %r.i64168 = ptrtoint ptr %call167 to i64, !dbg !203
  %a.ptr169 = inttoptr i64 %r.i64168 to ptr, !dbg !203
  %call170 = call ptr @parsed_string_ok(ptr %a.ptr169), !dbg !203
  %r.i64171 = ptrtoint ptr %call170 to i64, !dbg !203
  %ret.ptr172 = inttoptr i64 %r.i64171 to ptr, !dbg !203
  ret ptr %ret.ptr172, !dbg !203

else165:                                          ; preds = %merge153
  br label %merge166, !dbg !203

merge166:                                         ; preds = %else165
  %code173 = load i64, ptr %code, align 8, !dbg !203
  %eq174 = icmp eq i64 %code173, 12, !dbg !203
  %eq.i64175 = zext i1 %eq174 to i64, !dbg !203
  %cond176 = trunc i64 %eq.i64175 to i1, !dbg !203
  br i1 %cond176, label %then177, label %else178, !dbg !203

then177:                                          ; preds = %merge166
  %call180 = call ptr @fmt_formfeed_str(), !dbg !204
  %r.i64181 = ptrtoint ptr %call180 to i64, !dbg !204
  %a.ptr182 = inttoptr i64 %r.i64181 to ptr, !dbg !204
  %call183 = call ptr @parsed_string_ok(ptr %a.ptr182), !dbg !204
  %r.i64184 = ptrtoint ptr %call183 to i64, !dbg !204
  %ret.ptr185 = inttoptr i64 %r.i64184 to ptr, !dbg !204
  ret ptr %ret.ptr185, !dbg !204

else178:                                          ; preds = %merge166
  br label %merge179, !dbg !204

merge179:                                         ; preds = %else178
  %code186 = load i64, ptr %code, align 8, !dbg !204
  %eq187 = icmp eq i64 %code186, 13, !dbg !204
  %eq.i64188 = zext i1 %eq187 to i64, !dbg !204
  %cond189 = trunc i64 %eq.i64188 to i1, !dbg !204
  br i1 %cond189, label %then190, label %else191, !dbg !204

then190:                                          ; preds = %merge179
  %call193 = call ptr @fmt_cr_str(), !dbg !205
  %r.i64194 = ptrtoint ptr %call193 to i64, !dbg !205
  %a.ptr195 = inttoptr i64 %r.i64194 to ptr, !dbg !205
  %call196 = call ptr @parsed_string_ok(ptr %a.ptr195), !dbg !205
  %r.i64197 = ptrtoint ptr %call196 to i64, !dbg !205
  %ret.ptr198 = inttoptr i64 %r.i64197 to ptr, !dbg !205
  ret ptr %ret.ptr198, !dbg !205

else191:                                          ; preds = %merge179
  br label %merge192, !dbg !205

merge192:                                         ; preds = %else191
  %code199 = load i64, ptr %code, align 8, !dbg !205
  %eq200 = icmp eq i64 %code199, 34, !dbg !205
  %eq.i64201 = zext i1 %eq200 to i64, !dbg !205
  %cond202 = trunc i64 %eq.i64201 to i1, !dbg !205
  br i1 %cond202, label %then203, label %else204, !dbg !205

then203:                                          ; preds = %merge192
  %call206 = call ptr @fmt_dquote_str(), !dbg !206
  %r.i64207 = ptrtoint ptr %call206 to i64, !dbg !206
  %a.ptr208 = inttoptr i64 %r.i64207 to ptr, !dbg !206
  %call209 = call ptr @parsed_string_ok(ptr %a.ptr208), !dbg !206
  %r.i64210 = ptrtoint ptr %call209 to i64, !dbg !206
  %ret.ptr211 = inttoptr i64 %r.i64210 to ptr, !dbg !206
  ret ptr %ret.ptr211, !dbg !206

else204:                                          ; preds = %merge192
  br label %merge205, !dbg !206

merge205:                                         ; preds = %else204
  %code212 = load i64, ptr %code, align 8, !dbg !206
  %eq213 = icmp eq i64 %code212, 47, !dbg !206
  %eq.i64214 = zext i1 %eq213 to i64, !dbg !206
  %cond215 = trunc i64 %eq.i64214 to i1, !dbg !206
  br i1 %cond215, label %then216, label %else217, !dbg !206

then216:                                          ; preds = %merge205
  %call219 = call ptr @fmt_fslash_str(), !dbg !207
  %r.i64220 = ptrtoint ptr %call219 to i64, !dbg !207
  %a.ptr221 = inttoptr i64 %r.i64220 to ptr, !dbg !207
  %call222 = call ptr @parsed_string_ok(ptr %a.ptr221), !dbg !207
  %r.i64223 = ptrtoint ptr %call222 to i64, !dbg !207
  %ret.ptr224 = inttoptr i64 %r.i64223 to ptr, !dbg !207
  ret ptr %ret.ptr224, !dbg !207

else217:                                          ; preds = %merge205
  br label %merge218, !dbg !207

merge218:                                         ; preds = %else217
  %code225 = load i64, ptr %code, align 8, !dbg !207
  %eq226 = icmp eq i64 %code225, 92, !dbg !207
  %eq.i64227 = zext i1 %eq226 to i64, !dbg !207
  %cond228 = trunc i64 %eq.i64227 to i1, !dbg !207
  br i1 %cond228, label %then229, label %else230, !dbg !207

then229:                                          ; preds = %merge218
  %call232 = call ptr @fmt_backslash_str(), !dbg !208
  %r.i64233 = ptrtoint ptr %call232 to i64, !dbg !208
  %a.ptr234 = inttoptr i64 %r.i64233 to ptr, !dbg !208
  %call235 = call ptr @parsed_string_ok(ptr %a.ptr234), !dbg !208
  %r.i64236 = ptrtoint ptr %call235 to i64, !dbg !208
  %ret.ptr237 = inttoptr i64 %r.i64236 to ptr, !dbg !208
  ret ptr %ret.ptr237, !dbg !208

else230:                                          ; preds = %merge218
  br label %merge231, !dbg !208

merge231:                                         ; preds = %else230
  %code238 = load i64, ptr %code, align 8, !dbg !208
  %lt239 = icmp slt i64 %code238, 32, !dbg !208
  %lt.i64240 = zext i1 %lt239 to i64, !dbg !208
  %cond241 = trunc i64 %lt.i64240 to i1, !dbg !208
  br i1 %cond241, label %then242, label %else243, !dbg !208

then242:                                          ; preds = %merge231
  %p245 = load ptr, ptr %p, align 8, !dbg !208
  %v.i64246 = ptrtoint ptr %p245 to i64, !dbg !208
  %etag247 = call i64 @JsonErrorKind.InvalidUtf8(), !dbg !208
  %a.ptr248 = inttoptr i64 %v.i64246 to ptr, !dbg !208
  %a.ptr249 = inttoptr i64 %etag247 to ptr, !dbg !208
  call void @parser_fail(ptr %a.ptr248, ptr %a.ptr249, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !208
  %call250 = call ptr @parsed_string_err(), !dbg !209
  %r.i64251 = ptrtoint ptr %call250 to i64, !dbg !209
  %ret.ptr252 = inttoptr i64 %r.i64251 to ptr, !dbg !209
  ret ptr %ret.ptr252, !dbg !209

else243:                                          ; preds = %merge231
  br label %merge244, !dbg !209

merge244:                                         ; preds = %else243
  %code253 = load i64, ptr %code, align 8, !dbg !209
  %le254 = icmp sle i64 %code253, 127, !dbg !209
  %le.i64255 = zext i1 %le254 to i64, !dbg !209
  %cond256 = trunc i64 %le.i64255 to i1, !dbg !209
  br i1 %cond256, label %then257, label %else258, !dbg !209

then257:                                          ; preds = %merge244
  %code260 = load i64, ptr %code, align 8, !dbg !210
  %call261 = call ptr @parser_ascii_char(i64 %code260), !dbg !210
  %r.i64262 = ptrtoint ptr %call261 to i64, !dbg !210
  %a.ptr263 = inttoptr i64 %r.i64262 to ptr, !dbg !210
  %call264 = call ptr @parsed_string_ok(ptr %a.ptr263), !dbg !210
  %r.i64265 = ptrtoint ptr %call264 to i64, !dbg !210
  %ret.ptr266 = inttoptr i64 %r.i64265 to ptr, !dbg !210
  ret ptr %ret.ptr266, !dbg !210

else258:                                          ; preds = %merge244
  br label %merge259, !dbg !210

merge259:                                         ; preds = %else258
  %call267 = call ptr @parsed_string_ok(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !211
  %r.i64268 = ptrtoint ptr %call267 to i64, !dbg !211
  %ret.ptr269 = inttoptr i64 %r.i64268 to ptr, !dbg !211
  ret ptr %ret.ptr269, !dbg !211
}

declare i64 @JsonErrorKind.InvalidUtf8()

define internal ptr @parse_string_raw(ptr %0) !dbg !212 {
entry:
  %p = alloca ptr, align 8, !dbg !211
  store ptr %0, ptr %p, align 8, !dbg !211
  %p1 = load ptr, ptr %p, align 8, !dbg !211
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !211
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !211
  %call = call i64 @parser_peek(ptr %a.ptr), !dbg !211
  %ne = icmp ne i64 %call, 34, !dbg !211
  %ne.i64 = zext i1 %ne to i64, !dbg !211
  %cond = trunc i64 %ne.i64 to i1, !dbg !211
  br i1 %cond, label %then, label %else, !dbg !211

then:                                             ; preds = %entry
  %p2 = load ptr, ptr %p, align 8, !dbg !211
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !211
  %etag = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !211
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !211
  %a.ptr5 = inttoptr i64 %etag to ptr, !dbg !211
  call void @parser_fail(ptr %a.ptr4, ptr %a.ptr5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !211
  %call6 = call ptr @parsed_string_err(), !dbg !218
  %r.i64 = ptrtoint ptr %call6 to i64, !dbg !218
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !218
  ret ptr %ret.ptr, !dbg !218

else:                                             ; preds = %entry
  br label %merge, !dbg !218

merge:                                            ; preds = %else
  %p7 = load ptr, ptr %p, align 8, !dbg !218
  %v.i648 = ptrtoint ptr %p7 to i64, !dbg !218
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !218
  %call10 = call i64 @parser_advance(ptr %a.ptr9), !dbg !218
  %result = alloca ptr, align 8, !dbg !219
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !219
    #dbg_declare(ptr %result, !214, !DIExpression(), !220)
  br label %while.cond, !dbg !221

while.cond:                                       ; preds = %merge323, %merge
  br i1 true, label %while.body, label %while.end, !dbg !221

while.body:                                       ; preds = %while.cond
  %p11 = load ptr, ptr %p, align 8, !dbg !222
  %v.i6412 = ptrtoint ptr %p11 to i64, !dbg !222
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !222
  %call14 = call i64 @parser_peek(ptr %a.ptr13), !dbg !222
  %ch = alloca i64, align 8, !dbg !222
  store i64 %call14, ptr %ch, align 8, !dbg !222
    #dbg_declare(ptr %ch, !215, !DIExpression(), !223)
  %lt = icmp slt i64 %call14, 0, !dbg !222
  %lt.i64 = zext i1 %lt to i64, !dbg !222
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !222
  br i1 %cond15, label %then16, label %else17, !dbg !222

while.end:                                        ; preds = %while.cond
  %call327 = call ptr @parsed_string_err(), !dbg !224
  %r.i64328 = ptrtoint ptr %call327 to i64, !dbg !224
  %ret.ptr329 = inttoptr i64 %r.i64328 to ptr, !dbg !224
  ret ptr %ret.ptr329, !dbg !224

then16:                                           ; preds = %while.body
  %p19 = load ptr, ptr %p, align 8, !dbg !222
  %v.i6420 = ptrtoint ptr %p19 to i64, !dbg !222
  %etag21 = call i64 @JsonErrorKind.UnexpectedEOF(), !dbg !222
  %a.ptr22 = inttoptr i64 %v.i6420 to ptr, !dbg !222
  %a.ptr23 = inttoptr i64 %etag21 to ptr, !dbg !222
  call void @parser_fail(ptr %a.ptr22, ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !222
  %call24 = call ptr @parsed_string_err(), !dbg !225
  %r.i6425 = ptrtoint ptr %call24 to i64, !dbg !225
  %ret.ptr26 = inttoptr i64 %r.i6425 to ptr, !dbg !225
  ret ptr %ret.ptr26, !dbg !225

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !225

merge18:                                          ; preds = %else17
  %eq = icmp eq i64 %call14, 34, !dbg !225
  %eq.i64 = zext i1 %eq to i64, !dbg !225
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !225
  br i1 %cond27, label %then28, label %else29, !dbg !225

then28:                                           ; preds = %merge18
  %p31 = load ptr, ptr %p, align 8, !dbg !225
  %v.i6432 = ptrtoint ptr %p31 to i64, !dbg !225
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !225
  %call34 = call i64 @parser_advance(ptr %a.ptr33), !dbg !225
  %result35 = load ptr, ptr %result, align 8, !dbg !226
  %v.i6436 = ptrtoint ptr %result35 to i64, !dbg !226
  %a.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !226
  %call38 = call ptr @parsed_string_ok(ptr %a.ptr37), !dbg !226
  %r.i6439 = ptrtoint ptr %call38 to i64, !dbg !226
  %ret.ptr40 = inttoptr i64 %r.i6439 to ptr, !dbg !226
  ret ptr %ret.ptr40, !dbg !226

else29:                                           ; preds = %merge18
  br label %merge30, !dbg !226

merge30:                                          ; preds = %else29
  %eq41 = icmp eq i64 %call14, 92, !dbg !226
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !226
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !226
  br i1 %cond43, label %then44, label %else45, !dbg !226

then44:                                           ; preds = %merge30
  %p47 = load ptr, ptr %p, align 8, !dbg !226
  %v.i6448 = ptrtoint ptr %p47 to i64, !dbg !226
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !226
  %call50 = call i64 @parser_advance(ptr %a.ptr49), !dbg !226
  %p51 = load ptr, ptr %p, align 8, !dbg !227
  %v.i6452 = ptrtoint ptr %p51 to i64, !dbg !227
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !227
  %call54 = call i64 @parser_peek(ptr %a.ptr53), !dbg !227
  %esc = alloca i64, align 8, !dbg !227
  store i64 %call54, ptr %esc, align 8, !dbg !227
    #dbg_declare(ptr %esc, !216, !DIExpression(), !228)
  %lt55 = icmp slt i64 %call54, 0, !dbg !227
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !227
  %cond57 = trunc i64 %lt.i6456 to i1, !dbg !227
  br i1 %cond57, label %then58, label %else59, !dbg !227

else45:                                           ; preds = %merge30
  %lt273 = icmp slt i64 %call14, 32, !dbg !229
  %lt.i64274 = zext i1 %lt273 to i64, !dbg !229
  %cond275 = trunc i64 %lt.i64274 to i1, !dbg !229
  br i1 %cond275, label %then276, label %else277, !dbg !229

merge46:                                          ; preds = %merge278, %merge74
  %ifval315 = phi i64 [ %ifval272, %merge74 ], [ %call314, %merge278 ], !dbg !230
  %p316 = load ptr, ptr %p, align 8, !dbg !230
  %v.i64317 = ptrtoint ptr %p316 to i64, !dbg !230
  %s.ptr318 = inttoptr i64 %v.i64317 to ptr, !dbg !230
  %field319 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr318, i32 0, i32 7, !dbg !230
  %has_error = load i64, ptr %field319, align 8, !dbg !230
  %cond320 = trunc i64 %has_error to i1, !dbg !230
  br i1 %cond320, label %then321, label %else322, !dbg !230

then58:                                           ; preds = %then44
  %p61 = load ptr, ptr %p, align 8, !dbg !227
  %v.i6462 = ptrtoint ptr %p61 to i64, !dbg !227
  %etag63 = call i64 @JsonErrorKind.UnexpectedEOF(), !dbg !227
  %a.ptr64 = inttoptr i64 %v.i6462 to ptr, !dbg !227
  %a.ptr65 = inttoptr i64 %etag63 to ptr, !dbg !227
  call void @parser_fail(ptr %a.ptr64, ptr %a.ptr65, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !227
  %call66 = call ptr @parsed_string_err(), !dbg !231
  %r.i6467 = ptrtoint ptr %call66 to i64, !dbg !231
  %ret.ptr68 = inttoptr i64 %r.i6467 to ptr, !dbg !231
  ret ptr %ret.ptr68, !dbg !231

else59:                                           ; preds = %then44
  br label %merge60, !dbg !231

merge60:                                          ; preds = %else59
  %eq69 = icmp eq i64 %call54, 34, !dbg !231
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !231
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !231
  br i1 %cond71, label %then72, label %else73, !dbg !231

then72:                                           ; preds = %merge60
  %result75 = load ptr, ptr %result, align 8, !dbg !232
  %v.i6476 = ptrtoint ptr %result75 to i64, !dbg !232
  %p77 = load ptr, ptr %p, align 8, !dbg !232
  %v.i6478 = ptrtoint ptr %p77 to i64, !dbg !232
  %s.ptr = inttoptr i64 %v.i6478 to ptr, !dbg !232
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !232
  %input = load i64, ptr %field, align 8, !dbg !232
  %p79 = load ptr, ptr %p, align 8, !dbg !232
  %v.i6480 = ptrtoint ptr %p79 to i64, !dbg !232
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !232
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 2, !dbg !232
  %pos = load i64, ptr %field82, align 8, !dbg !232
  %p83 = load ptr, ptr %p, align 8, !dbg !232
  %v.i6484 = ptrtoint ptr %p83 to i64, !dbg !232
  %s.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !232
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 2, !dbg !232
  %pos87 = load i64, ptr %field86, align 8, !dbg !232
  %add = add i64 %pos87, 1, !dbg !232
  %call88 = call ptr @slice(i64 %input, i64 %pos, i64 %add), !dbg !232
  %r.i6489 = ptrtoint ptr %call88 to i64, !dbg !232
  %a.ptr90 = inttoptr i64 %v.i6476 to ptr, !dbg !232
  %a.ptr91 = inttoptr i64 %r.i6489 to ptr, !dbg !232
  %call92 = call ptr @json_naive_scat(ptr %a.ptr90, ptr %a.ptr91), !dbg !232
  %r.i6493 = ptrtoint ptr %call92 to i64, !dbg !232
  store i64 %r.i6493, ptr %result, align 8, !dbg !232
  %p94 = load ptr, ptr %p, align 8, !dbg !232
  %v.i6495 = ptrtoint ptr %p94 to i64, !dbg !232
  %a.ptr96 = inttoptr i64 %v.i6495 to ptr, !dbg !232
  %call97 = call i64 @parser_advance(ptr %a.ptr96), !dbg !232
  br label %merge74, !dbg !232

else73:                                           ; preds = %merge60
  %eq98 = icmp eq i64 %call54, 92, !dbg !232
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !232
  %cond100 = trunc i64 %eq.i6499 to i1, !dbg !232
  br i1 %cond100, label %then101, label %else102, !dbg !232

merge74:                                          ; preds = %merge103, %then72
  %ifval272 = phi i64 [ %call97, %then72 ], [ %ifval271, %merge103 ], !dbg !229
  br label %merge46, !dbg !229

then101:                                          ; preds = %else73
  %result104 = load ptr, ptr %result, align 8, !dbg !233
  %v.i64105 = ptrtoint ptr %result104 to i64, !dbg !233
  %call106 = call ptr @fmt_backslash_str(), !dbg !233
  %r.i64107 = ptrtoint ptr %call106 to i64, !dbg !233
  %a.ptr108 = inttoptr i64 %v.i64105 to ptr, !dbg !233
  %a.ptr109 = inttoptr i64 %r.i64107 to ptr, !dbg !233
  %call110 = call ptr @json_naive_scat(ptr %a.ptr108, ptr %a.ptr109), !dbg !233
  %r.i64111 = ptrtoint ptr %call110 to i64, !dbg !233
  store i64 %r.i64111, ptr %result, align 8, !dbg !233
  %p112 = load ptr, ptr %p, align 8, !dbg !233
  %v.i64113 = ptrtoint ptr %p112 to i64, !dbg !233
  %a.ptr114 = inttoptr i64 %v.i64113 to ptr, !dbg !233
  %call115 = call i64 @parser_advance(ptr %a.ptr114), !dbg !233
  br label %merge103, !dbg !233

else102:                                          ; preds = %else73
  %eq116 = icmp eq i64 %call54, 47, !dbg !233
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !233
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !233
  br i1 %cond118, label %then119, label %else120, !dbg !233

merge103:                                         ; preds = %merge121, %then101
  %ifval271 = phi i64 [ %call115, %then101 ], [ %ifval270, %merge121 ], !dbg !229
  br label %merge74, !dbg !229

then119:                                          ; preds = %else102
  %result122 = load ptr, ptr %result, align 8, !dbg !234
  %v.i64123 = ptrtoint ptr %result122 to i64, !dbg !234
  %call124 = call ptr @fmt_fslash_str(), !dbg !234
  %r.i64125 = ptrtoint ptr %call124 to i64, !dbg !234
  %a.ptr126 = inttoptr i64 %v.i64123 to ptr, !dbg !234
  %a.ptr127 = inttoptr i64 %r.i64125 to ptr, !dbg !234
  %call128 = call ptr @json_naive_scat(ptr %a.ptr126, ptr %a.ptr127), !dbg !234
  %r.i64129 = ptrtoint ptr %call128 to i64, !dbg !234
  store i64 %r.i64129, ptr %result, align 8, !dbg !234
  %p130 = load ptr, ptr %p, align 8, !dbg !234
  %v.i64131 = ptrtoint ptr %p130 to i64, !dbg !234
  %a.ptr132 = inttoptr i64 %v.i64131 to ptr, !dbg !234
  %call133 = call i64 @parser_advance(ptr %a.ptr132), !dbg !234
  br label %merge121, !dbg !234

else120:                                          ; preds = %else102
  %eq134 = icmp eq i64 %call54, 98, !dbg !234
  %eq.i64135 = zext i1 %eq134 to i64, !dbg !234
  %cond136 = trunc i64 %eq.i64135 to i1, !dbg !234
  br i1 %cond136, label %then137, label %else138, !dbg !234

merge121:                                         ; preds = %merge139, %then119
  %ifval270 = phi i64 [ %call133, %then119 ], [ %ifval269, %merge139 ], !dbg !229
  br label %merge103, !dbg !229

then137:                                          ; preds = %else120
  %result140 = load ptr, ptr %result, align 8, !dbg !235
  %v.i64141 = ptrtoint ptr %result140 to i64, !dbg !235
  %call142 = call ptr @fmt_backspace_str(), !dbg !235
  %r.i64143 = ptrtoint ptr %call142 to i64, !dbg !235
  %a.ptr144 = inttoptr i64 %v.i64141 to ptr, !dbg !235
  %a.ptr145 = inttoptr i64 %r.i64143 to ptr, !dbg !235
  %call146 = call ptr @json_naive_scat(ptr %a.ptr144, ptr %a.ptr145), !dbg !235
  %r.i64147 = ptrtoint ptr %call146 to i64, !dbg !235
  store i64 %r.i64147, ptr %result, align 8, !dbg !235
  %p148 = load ptr, ptr %p, align 8, !dbg !235
  %v.i64149 = ptrtoint ptr %p148 to i64, !dbg !235
  %a.ptr150 = inttoptr i64 %v.i64149 to ptr, !dbg !235
  %call151 = call i64 @parser_advance(ptr %a.ptr150), !dbg !235
  br label %merge139, !dbg !235

else138:                                          ; preds = %else120
  %eq152 = icmp eq i64 %call54, 102, !dbg !235
  %eq.i64153 = zext i1 %eq152 to i64, !dbg !235
  %cond154 = trunc i64 %eq.i64153 to i1, !dbg !235
  br i1 %cond154, label %then155, label %else156, !dbg !235

merge139:                                         ; preds = %merge157, %then137
  %ifval269 = phi i64 [ %call151, %then137 ], [ %ifval268, %merge157 ], !dbg !229
  br label %merge121, !dbg !229

then155:                                          ; preds = %else138
  %result158 = load ptr, ptr %result, align 8, !dbg !236
  %v.i64159 = ptrtoint ptr %result158 to i64, !dbg !236
  %call160 = call ptr @fmt_formfeed_str(), !dbg !236
  %r.i64161 = ptrtoint ptr %call160 to i64, !dbg !236
  %a.ptr162 = inttoptr i64 %v.i64159 to ptr, !dbg !236
  %a.ptr163 = inttoptr i64 %r.i64161 to ptr, !dbg !236
  %call164 = call ptr @json_naive_scat(ptr %a.ptr162, ptr %a.ptr163), !dbg !236
  %r.i64165 = ptrtoint ptr %call164 to i64, !dbg !236
  store i64 %r.i64165, ptr %result, align 8, !dbg !236
  %p166 = load ptr, ptr %p, align 8, !dbg !236
  %v.i64167 = ptrtoint ptr %p166 to i64, !dbg !236
  %a.ptr168 = inttoptr i64 %v.i64167 to ptr, !dbg !236
  %call169 = call i64 @parser_advance(ptr %a.ptr168), !dbg !236
  br label %merge157, !dbg !236

else156:                                          ; preds = %else138
  %eq170 = icmp eq i64 %call54, 110, !dbg !236
  %eq.i64171 = zext i1 %eq170 to i64, !dbg !236
  %cond172 = trunc i64 %eq.i64171 to i1, !dbg !236
  br i1 %cond172, label %then173, label %else174, !dbg !236

merge157:                                         ; preds = %merge175, %then155
  %ifval268 = phi i64 [ %call169, %then155 ], [ %ifval267, %merge175 ], !dbg !229
  br label %merge139, !dbg !229

then173:                                          ; preds = %else156
  %result176 = load ptr, ptr %result, align 8, !dbg !237
  %v.i64177 = ptrtoint ptr %result176 to i64, !dbg !237
  %call178 = call ptr @fmt_newline_str(), !dbg !237
  %r.i64179 = ptrtoint ptr %call178 to i64, !dbg !237
  %a.ptr180 = inttoptr i64 %v.i64177 to ptr, !dbg !237
  %a.ptr181 = inttoptr i64 %r.i64179 to ptr, !dbg !237
  %call182 = call ptr @json_naive_scat(ptr %a.ptr180, ptr %a.ptr181), !dbg !237
  %r.i64183 = ptrtoint ptr %call182 to i64, !dbg !237
  store i64 %r.i64183, ptr %result, align 8, !dbg !237
  %p184 = load ptr, ptr %p, align 8, !dbg !237
  %v.i64185 = ptrtoint ptr %p184 to i64, !dbg !237
  %a.ptr186 = inttoptr i64 %v.i64185 to ptr, !dbg !237
  %call187 = call i64 @parser_advance(ptr %a.ptr186), !dbg !237
  br label %merge175, !dbg !237

else174:                                          ; preds = %else156
  %eq188 = icmp eq i64 %call54, 114, !dbg !237
  %eq.i64189 = zext i1 %eq188 to i64, !dbg !237
  %cond190 = trunc i64 %eq.i64189 to i1, !dbg !237
  br i1 %cond190, label %then191, label %else192, !dbg !237

merge175:                                         ; preds = %merge193, %then173
  %ifval267 = phi i64 [ %call187, %then173 ], [ %ifval266, %merge193 ], !dbg !229
  br label %merge157, !dbg !229

then191:                                          ; preds = %else174
  %result194 = load ptr, ptr %result, align 8, !dbg !238
  %v.i64195 = ptrtoint ptr %result194 to i64, !dbg !238
  %call196 = call ptr @fmt_cr_str(), !dbg !238
  %r.i64197 = ptrtoint ptr %call196 to i64, !dbg !238
  %a.ptr198 = inttoptr i64 %v.i64195 to ptr, !dbg !238
  %a.ptr199 = inttoptr i64 %r.i64197 to ptr, !dbg !238
  %call200 = call ptr @json_naive_scat(ptr %a.ptr198, ptr %a.ptr199), !dbg !238
  %r.i64201 = ptrtoint ptr %call200 to i64, !dbg !238
  store i64 %r.i64201, ptr %result, align 8, !dbg !238
  %p202 = load ptr, ptr %p, align 8, !dbg !238
  %v.i64203 = ptrtoint ptr %p202 to i64, !dbg !238
  %a.ptr204 = inttoptr i64 %v.i64203 to ptr, !dbg !238
  %call205 = call i64 @parser_advance(ptr %a.ptr204), !dbg !238
  br label %merge193, !dbg !238

else192:                                          ; preds = %else174
  %eq206 = icmp eq i64 %call54, 116, !dbg !238
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !238
  %cond208 = trunc i64 %eq.i64207 to i1, !dbg !238
  br i1 %cond208, label %then209, label %else210, !dbg !238

merge193:                                         ; preds = %merge211, %then191
  %ifval266 = phi i64 [ %call205, %then191 ], [ %ifval, %merge211 ], !dbg !229
  br label %merge175, !dbg !229

then209:                                          ; preds = %else192
  %result212 = load ptr, ptr %result, align 8, !dbg !239
  %v.i64213 = ptrtoint ptr %result212 to i64, !dbg !239
  %call214 = call ptr @fmt_tab_str(), !dbg !239
  %r.i64215 = ptrtoint ptr %call214 to i64, !dbg !239
  %a.ptr216 = inttoptr i64 %v.i64213 to ptr, !dbg !239
  %a.ptr217 = inttoptr i64 %r.i64215 to ptr, !dbg !239
  %call218 = call ptr @json_naive_scat(ptr %a.ptr216, ptr %a.ptr217), !dbg !239
  %r.i64219 = ptrtoint ptr %call218 to i64, !dbg !239
  store i64 %r.i64219, ptr %result, align 8, !dbg !239
  %p220 = load ptr, ptr %p, align 8, !dbg !239
  %v.i64221 = ptrtoint ptr %p220 to i64, !dbg !239
  %a.ptr222 = inttoptr i64 %v.i64221 to ptr, !dbg !239
  %call223 = call i64 @parser_advance(ptr %a.ptr222), !dbg !239
  br label %merge211, !dbg !239

else210:                                          ; preds = %else192
  %eq224 = icmp eq i64 %call54, 117, !dbg !239
  %eq.i64225 = zext i1 %eq224 to i64, !dbg !239
  %cond226 = trunc i64 %eq.i64225 to i1, !dbg !239
  br i1 %cond226, label %then227, label %else228, !dbg !239

merge211:                                         ; preds = %merge229, %then209
  %ifval = phi i64 [ %call223, %then209 ], [ %r.i64257, %merge229 ], !dbg !229
  br label %merge193, !dbg !229

then227:                                          ; preds = %else210
  %p230 = load ptr, ptr %p, align 8, !dbg !239
  %v.i64231 = ptrtoint ptr %p230 to i64, !dbg !239
  %a.ptr232 = inttoptr i64 %v.i64231 to ptr, !dbg !239
  %call233 = call i64 @parser_advance(ptr %a.ptr232), !dbg !239
  %p234 = load ptr, ptr %p, align 8, !dbg !240
  %v.i64235 = ptrtoint ptr %p234 to i64, !dbg !240
  %a.ptr236 = inttoptr i64 %v.i64235 to ptr, !dbg !240
  %call237 = call ptr @parse_unicode_escape(ptr %a.ptr236), !dbg !240
  %r.i64238 = ptrtoint ptr %call237 to i64, !dbg !240
  %decoded = alloca i64, align 8, !dbg !240
  store i64 %r.i64238, ptr %decoded, align 8, !dbg !240
    #dbg_declare(ptr %decoded, !217, !DIExpression(), !241)
  %s.ptr239 = inttoptr i64 %r.i64238 to ptr, !dbg !240
  %field240 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr239, i32 0, i32 1, !dbg !240
  %ok = load i64, ptr %field240, align 8, !dbg !240
  %eq241 = icmp eq i64 %ok, 0, !dbg !240
  %eq.i64242 = zext i1 %eq241 to i64, !dbg !240
  %cond243 = trunc i64 %eq.i64242 to i1, !dbg !240
  br i1 %cond243, label %then244, label %else245, !dbg !240

else228:                                          ; preds = %else210
  %p258 = load ptr, ptr %p, align 8, !dbg !242
  %v.i64259 = ptrtoint ptr %p258 to i64, !dbg !242
  %etag260 = call i64 @JsonErrorKind.InvalidEscape(), !dbg !242
  %a.ptr261 = inttoptr i64 %v.i64259 to ptr, !dbg !242
  %a.ptr262 = inttoptr i64 %etag260 to ptr, !dbg !242
  call void @parser_fail(ptr %a.ptr261, ptr %a.ptr262, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !242
  %call263 = call ptr @parsed_string_err(), !dbg !229
  %r.i64264 = ptrtoint ptr %call263 to i64, !dbg !229
  %ret.ptr265 = inttoptr i64 %r.i64264 to ptr, !dbg !229
  ret ptr %ret.ptr265, !dbg !229

merge229:                                         ; preds = %merge246
  br label %merge211, !dbg !229

then244:                                          ; preds = %then227
  %call247 = call ptr @parsed_string_err(), !dbg !243
  %r.i64248 = ptrtoint ptr %call247 to i64, !dbg !243
  %ret.ptr249 = inttoptr i64 %r.i64248 to ptr, !dbg !243
  ret ptr %ret.ptr249, !dbg !243

else245:                                          ; preds = %then227
  br label %merge246, !dbg !243

merge246:                                         ; preds = %else245
  %result250 = load ptr, ptr %result, align 8, !dbg !242
  %v.i64251 = ptrtoint ptr %result250 to i64, !dbg !242
  %s.ptr252 = inttoptr i64 %r.i64238 to ptr, !dbg !242
  %field253 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr252, i32 0, i32 0, !dbg !242
  %value = load i64, ptr %field253, align 8, !dbg !242
  %a.ptr254 = inttoptr i64 %v.i64251 to ptr, !dbg !242
  %a.ptr255 = inttoptr i64 %value to ptr, !dbg !242
  %call256 = call ptr @json_naive_scat(ptr %a.ptr254, ptr %a.ptr255), !dbg !242
  %r.i64257 = ptrtoint ptr %call256 to i64, !dbg !242
  store i64 %r.i64257, ptr %result, align 8, !dbg !242
  br label %merge229, !dbg !242

then276:                                          ; preds = %else45
  %p279 = load ptr, ptr %p, align 8, !dbg !229
  %v.i64280 = ptrtoint ptr %p279 to i64, !dbg !229
  %etag281 = call i64 @JsonErrorKind.InvalidEscape(), !dbg !229
  %a.ptr282 = inttoptr i64 %v.i64280 to ptr, !dbg !229
  %a.ptr283 = inttoptr i64 %etag281 to ptr, !dbg !229
  call void @parser_fail(ptr %a.ptr282, ptr %a.ptr283, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !229
  %call284 = call ptr @parsed_string_err(), !dbg !244
  %r.i64285 = ptrtoint ptr %call284 to i64, !dbg !244
  %ret.ptr286 = inttoptr i64 %r.i64285 to ptr, !dbg !244
  ret ptr %ret.ptr286, !dbg !244

else277:                                          ; preds = %else45
  br label %merge278, !dbg !244

merge278:                                         ; preds = %else277
  %result287 = load ptr, ptr %result, align 8, !dbg !230
  %v.i64288 = ptrtoint ptr %result287 to i64, !dbg !230
  %p289 = load ptr, ptr %p, align 8, !dbg !230
  %v.i64290 = ptrtoint ptr %p289 to i64, !dbg !230
  %s.ptr291 = inttoptr i64 %v.i64290 to ptr, !dbg !230
  %field292 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr291, i32 0, i32 0, !dbg !230
  %input293 = load i64, ptr %field292, align 8, !dbg !230
  %p294 = load ptr, ptr %p, align 8, !dbg !230
  %v.i64295 = ptrtoint ptr %p294 to i64, !dbg !230
  %s.ptr296 = inttoptr i64 %v.i64295 to ptr, !dbg !230
  %field297 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr296, i32 0, i32 2, !dbg !230
  %pos298 = load i64, ptr %field297, align 8, !dbg !230
  %p299 = load ptr, ptr %p, align 8, !dbg !230
  %v.i64300 = ptrtoint ptr %p299 to i64, !dbg !230
  %s.ptr301 = inttoptr i64 %v.i64300 to ptr, !dbg !230
  %field302 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr301, i32 0, i32 2, !dbg !230
  %pos303 = load i64, ptr %field302, align 8, !dbg !230
  %add304 = add i64 %pos303, 1, !dbg !230
  %call305 = call ptr @slice(i64 %input293, i64 %pos298, i64 %add304), !dbg !230
  %r.i64306 = ptrtoint ptr %call305 to i64, !dbg !230
  %a.ptr307 = inttoptr i64 %v.i64288 to ptr, !dbg !230
  %a.ptr308 = inttoptr i64 %r.i64306 to ptr, !dbg !230
  %call309 = call ptr @json_naive_scat(ptr %a.ptr307, ptr %a.ptr308), !dbg !230
  %r.i64310 = ptrtoint ptr %call309 to i64, !dbg !230
  store i64 %r.i64310, ptr %result, align 8, !dbg !230
  %p311 = load ptr, ptr %p, align 8, !dbg !230
  %v.i64312 = ptrtoint ptr %p311 to i64, !dbg !230
  %a.ptr313 = inttoptr i64 %v.i64312 to ptr, !dbg !230
  %call314 = call i64 @parser_advance(ptr %a.ptr313), !dbg !230
  br label %merge46, !dbg !230

then321:                                          ; preds = %merge46
  %call324 = call ptr @parsed_string_err(), !dbg !245
  %r.i64325 = ptrtoint ptr %call324 to i64, !dbg !245
  %ret.ptr326 = inttoptr i64 %r.i64325 to ptr, !dbg !245
  ret ptr %ret.ptr326, !dbg !245

else322:                                          ; preds = %merge46
  br label %merge323, !dbg !245

merge323:                                         ; preds = %else322
  br label %while.cond, !dbg !245
}

define internal ptr @parse_string(ptr %0) !dbg !246 {
entry:
  %p = alloca ptr, align 8, !dbg !224
  store ptr %0, ptr %p, align 8, !dbg !224
  %p1 = load ptr, ptr %p, align 8, !dbg !249
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !249
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !249
  %call = call ptr @parse_string_raw(ptr %a.ptr), !dbg !249
  %r.i64 = ptrtoint ptr %call to i64, !dbg !249
  %parsed = alloca i64, align 8, !dbg !249
  store i64 %r.i64, ptr %parsed, align 8, !dbg !249
    #dbg_declare(ptr %parsed, !248, !DIExpression(), !250)
  %s.ptr = inttoptr i64 %r.i64 to ptr, !dbg !249
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !249
  %ok = load i64, ptr %field, align 8, !dbg !249
  %eq = icmp eq i64 %ok, 0, !dbg !249
  %eq.i64 = zext i1 %eq to i64, !dbg !249
  %cond = trunc i64 %eq.i64 to i1, !dbg !249
  br i1 %cond, label %then, label %else, !dbg !249

then:                                             ; preds = %entry
  %call2 = call ptr @parsed_value_err(), !dbg !251
  %r.i643 = ptrtoint ptr %call2 to i64, !dbg !251
  %ret.ptr = inttoptr i64 %r.i643 to ptr, !dbg !251
  ret ptr %ret.ptr, !dbg !251

else:                                             ; preds = %entry
  br label %merge, !dbg !251

merge:                                            ; preds = %else
  %s.ptr4 = inttoptr i64 %r.i64 to ptr, !dbg !252
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !252
  %value = load i64, ptr %field5, align 8, !dbg !252
  %a.ptr6 = inttoptr i64 %value to ptr, !dbg !252
  %call7 = call i64 @jv_string(ptr %a.ptr6), !dbg !252
  %a.ptr8 = inttoptr i64 %call7 to ptr, !dbg !252
  %call9 = call ptr @parsed_value_ok(ptr %a.ptr8), !dbg !252
  %r.i6410 = ptrtoint ptr %call9 to i64, !dbg !252
  %ret.ptr11 = inttoptr i64 %r.i6410 to ptr, !dbg !252
  ret ptr %ret.ptr11, !dbg !252
}

define internal ptr @parse_number(ptr %0) !dbg !253 {
entry:
  %p = alloca ptr, align 8, !dbg !252
  store ptr %0, ptr %p, align 8, !dbg !252
  %negative = alloca i64, align 8, !dbg !272
  store i64 0, ptr %negative, align 8, !dbg !272
    #dbg_declare(ptr %negative, !255, !DIExpression(), !273)
  %p1 = load ptr, ptr %p, align 8, !dbg !272
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !272
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !272
  %call = call i64 @parser_peek(ptr %a.ptr), !dbg !272
  %eq = icmp eq i64 %call, 45, !dbg !272
  %eq.i64 = zext i1 %eq to i64, !dbg !272
  %cond = trunc i64 %eq.i64 to i1, !dbg !272
  br i1 %cond, label %then, label %else, !dbg !272

then:                                             ; preds = %entry
  store i64 1, ptr %negative, align 8, !dbg !274
  %p2 = load ptr, ptr %p, align 8, !dbg !274
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !274
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !274
  %call5 = call i64 @parser_advance(ptr %a.ptr4), !dbg !274
  br label %merge, !dbg !274

else:                                             ; preds = %entry
  br label %merge, !dbg !274

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !274
  %p6 = load ptr, ptr %p, align 8, !dbg !275
  %v.i647 = ptrtoint ptr %p6 to i64, !dbg !275
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !275
  %call9 = call i64 @parser_peek(ptr %a.ptr8), !dbg !275
  %first = alloca i64, align 8, !dbg !275
  store i64 %call9, ptr %first, align 8, !dbg !275
    #dbg_declare(ptr %first, !256, !DIExpression(), !276)
  %lt = icmp slt i64 %call9, 0, !dbg !275
  %lt.i64 = zext i1 %lt to i64, !dbg !275
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !275
  br i1 %cond10, label %then11, label %else12, !dbg !275

then11:                                           ; preds = %merge
  %p14 = load ptr, ptr %p, align 8, !dbg !275
  %v.i6415 = ptrtoint ptr %p14 to i64, !dbg !275
  %etag = call i64 @JsonErrorKind.UnexpectedEOF(), !dbg !275
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !275
  %a.ptr17 = inttoptr i64 %etag to ptr, !dbg !275
  call void @parser_fail(ptr %a.ptr16, ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !275
  %call18 = call ptr @parsed_value_err(), !dbg !277
  %r.i64 = ptrtoint ptr %call18 to i64, !dbg !277
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !277
  ret ptr %ret.ptr, !dbg !277

else12:                                           ; preds = %merge
  br label %merge13, !dbg !277

merge13:                                          ; preds = %else12
  %call19 = call i1 @parser_is_digit(i64 %call9), !dbg !277
  %p.i64 = zext i1 %call19 to i64, !dbg !277
  %eq20 = icmp eq i64 %p.i64, 0, !dbg !277
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !277
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !277
  br i1 %cond22, label %then23, label %else24, !dbg !277

then23:                                           ; preds = %merge13
  %p26 = load ptr, ptr %p, align 8, !dbg !277
  %v.i6427 = ptrtoint ptr %p26 to i64, !dbg !277
  %etag28 = call i64 @JsonErrorKind.InvalidNumber(), !dbg !277
  %a.ptr29 = inttoptr i64 %v.i6427 to ptr, !dbg !277
  %a.ptr30 = inttoptr i64 %etag28 to ptr, !dbg !277
  call void @parser_fail(ptr %a.ptr29, ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !277
  %call31 = call ptr @parsed_value_err(), !dbg !278
  %r.i6432 = ptrtoint ptr %call31 to i64, !dbg !278
  %ret.ptr33 = inttoptr i64 %r.i6432 to ptr, !dbg !278
  ret ptr %ret.ptr33, !dbg !278

else24:                                           ; preds = %merge13
  br label %merge25, !dbg !278

merge25:                                          ; preds = %else24
  %int_value = alloca i64, align 8, !dbg !279
  store i64 0, ptr %int_value, align 8, !dbg !279
    #dbg_declare(ptr %int_value, !257, !DIExpression(), !280)
  %int_part = alloca i64, align 8, !dbg !281
  store i64 0, ptr %int_part, align 8, !dbg !281
    #dbg_declare(ptr %int_part, !258, !DIExpression(), !282)
  %eq34 = icmp eq i64 %call9, 48, !dbg !281
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !281
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !281
  br i1 %cond36, label %then37, label %else38, !dbg !281

then37:                                           ; preds = %merge25
  %p40 = load ptr, ptr %p, align 8, !dbg !281
  %v.i6441 = ptrtoint ptr %p40 to i64, !dbg !281
  %a.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !281
  %call43 = call i64 @parser_advance(ptr %a.ptr42), !dbg !281
  %p44 = load ptr, ptr %p, align 8, !dbg !281
  %v.i6445 = ptrtoint ptr %p44 to i64, !dbg !281
  %a.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !281
  %call47 = call i64 @parser_peek(ptr %a.ptr46), !dbg !281
  %call48 = call i1 @parser_is_digit(i64 %call47), !dbg !281
  %p.i6449 = zext i1 %call48 to i64, !dbg !281
  %cond50 = trunc i64 %p.i6449 to i1, !dbg !281
  br i1 %cond50, label %then51, label %else52, !dbg !281

else38:                                           ; preds = %merge25
  %int_digits = alloca i64, align 8, !dbg !283
  store i64 0, ptr %int_digits, align 8, !dbg !283
    #dbg_declare(ptr %int_digits, !259, !DIExpression(), !284)
  br label %while.cond, !dbg !285

merge39:                                          ; preds = %while.end, %merge53
  %ifval105 = phi i64 [ 0, %merge53 ], [ 0, %while.end ], !dbg !286
  %is_float = alloca i64, align 8, !dbg !287
  store i64 0, ptr %is_float, align 8, !dbg !287
    #dbg_declare(ptr %is_float, !261, !DIExpression(), !288)
  %frac_part = alloca i64, align 8, !dbg !289
  store i64 0, ptr %frac_part, align 8, !dbg !289
    #dbg_declare(ptr %frac_part, !262, !DIExpression(), !290)
  %frac_div = alloca i64, align 8, !dbg !291
  store i64 4621819117588971520, ptr %frac_div, align 8, !dbg !291
    #dbg_declare(ptr %frac_div, !263, !DIExpression(), !292)
  %p106 = load ptr, ptr %p, align 8, !dbg !291
  %v.i64107 = ptrtoint ptr %p106 to i64, !dbg !291
  %a.ptr108 = inttoptr i64 %v.i64107 to ptr, !dbg !291
  %call109 = call i64 @parser_peek(ptr %a.ptr108), !dbg !291
  %eq110 = icmp eq i64 %call109, 46, !dbg !291
  %eq.i64111 = zext i1 %eq110 to i64, !dbg !291
  %cond112 = trunc i64 %eq.i64111 to i1, !dbg !291
  br i1 %cond112, label %then113, label %else114, !dbg !291

then51:                                           ; preds = %then37
  %p54 = load ptr, ptr %p, align 8, !dbg !281
  %v.i6455 = ptrtoint ptr %p54 to i64, !dbg !281
  %etag56 = call i64 @JsonErrorKind.InvalidNumber(), !dbg !281
  %a.ptr57 = inttoptr i64 %v.i6455 to ptr, !dbg !281
  %a.ptr58 = inttoptr i64 %etag56 to ptr, !dbg !281
  call void @parser_fail(ptr %a.ptr57, ptr %a.ptr58, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %call59 = call ptr @parsed_value_err(), !dbg !293
  %r.i6460 = ptrtoint ptr %call59 to i64, !dbg !293
  %ret.ptr61 = inttoptr i64 %r.i6460 to ptr, !dbg !293
  ret ptr %ret.ptr61, !dbg !293

else52:                                           ; preds = %then37
  br label %merge53, !dbg !293

merge53:                                          ; preds = %else52
  br label %merge39, !dbg !293

while.cond:                                       ; preds = %merge101, %else38
  %p62 = load ptr, ptr %p, align 8, !dbg !285
  %v.i6463 = ptrtoint ptr %p62 to i64, !dbg !285
  %a.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !285
  %call65 = call i64 @parser_peek(ptr %a.ptr64), !dbg !285
  %call66 = call i1 @parser_is_digit(i64 %call65), !dbg !285
  %p.i6467 = zext i1 %call66 to i64, !dbg !285
  %cond68 = trunc i64 %p.i6467 to i1, !dbg !285
  br i1 %cond68, label %while.body, label %while.end, !dbg !285

while.body:                                       ; preds = %while.cond
  %int_digits69 = load i64, ptr %int_digits, align 8, !dbg !294
  %add = add i64 %int_digits69, 1, !dbg !294
  store i64 %add, ptr %int_digits, align 8, !dbg !294
  %int_digits70 = load i64, ptr %int_digits, align 8, !dbg !294
  %gt = icmp sgt i64 %int_digits70, 18, !dbg !294
  %gt.i64 = zext i1 %gt to i64, !dbg !294
  %cond71 = trunc i64 %gt.i64 to i1, !dbg !294
  br i1 %cond71, label %then72, label %else73, !dbg !294

while.end:                                        ; preds = %while.cond
  br label %merge39, !dbg !286

then72:                                           ; preds = %while.body
  %p75 = load ptr, ptr %p, align 8, !dbg !294
  %v.i6476 = ptrtoint ptr %p75 to i64, !dbg !294
  %etag77 = call i64 @JsonErrorKind.InvalidNumber(), !dbg !294
  %a.ptr78 = inttoptr i64 %v.i6476 to ptr, !dbg !294
  %a.ptr79 = inttoptr i64 %etag77 to ptr, !dbg !294
  call void @parser_fail(ptr %a.ptr78, ptr %a.ptr79, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !294
  %call80 = call ptr @parsed_value_err(), !dbg !295
  %r.i6481 = ptrtoint ptr %call80 to i64, !dbg !295
  %ret.ptr82 = inttoptr i64 %r.i6481 to ptr, !dbg !295
  ret ptr %ret.ptr82, !dbg !295

else73:                                           ; preds = %while.body
  br label %merge74, !dbg !295

merge74:                                          ; preds = %else73
  %p83 = load ptr, ptr %p, align 8, !dbg !296
  %v.i6484 = ptrtoint ptr %p83 to i64, !dbg !296
  %a.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !296
  %call86 = call i64 @parser_peek(ptr %a.ptr85), !dbg !296
  %sub = sub i64 %call86, 48, !dbg !296
  %digit = alloca i64, align 8, !dbg !296
  store i64 %sub, ptr %digit, align 8, !dbg !296
    #dbg_declare(ptr %digit, !260, !DIExpression(), !297)
  %int_value87 = load i64, ptr %int_value, align 8, !dbg !298
  %mul = mul i64 %int_value87, 10, !dbg !298
  %add88 = add i64 %mul, %sub, !dbg !298
  store i64 %add88, ptr %int_value, align 8, !dbg !298
  %int_part89 = load i64, ptr %int_part, align 8, !dbg !299
  %fl = bitcast i64 %int_part89 to double, !dbg !299
  %fmul = fmul double %fl, 1.000000e+01, !dbg !299
  %f.i64 = bitcast double %fmul to i64, !dbg !299
  %fl90 = bitcast i64 %f.i64 to double, !dbg !299
  %fr = bitcast i64 %sub to double, !dbg !299
  %fadd = fadd double %fl90, %fr, !dbg !299
  %f.i6491 = bitcast double %fadd to i64, !dbg !299
  store i64 %f.i6491, ptr %int_part, align 8, !dbg !299
  %p92 = load ptr, ptr %p, align 8, !dbg !299
  %v.i6493 = ptrtoint ptr %p92 to i64, !dbg !299
  %a.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !299
  %call95 = call i64 @parser_advance(ptr %a.ptr94), !dbg !299
  %p96 = load ptr, ptr %p, align 8, !dbg !299
  %v.i6497 = ptrtoint ptr %p96 to i64, !dbg !299
  %s.ptr = inttoptr i64 %v.i6497 to ptr, !dbg !299
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !299
  %has_error = load i64, ptr %field, align 8, !dbg !299
  %cond98 = trunc i64 %has_error to i1, !dbg !299
  br i1 %cond98, label %then99, label %else100, !dbg !299

then99:                                           ; preds = %merge74
  %call102 = call ptr @parsed_value_err(), !dbg !286
  %r.i64103 = ptrtoint ptr %call102 to i64, !dbg !286
  %ret.ptr104 = inttoptr i64 %r.i64103 to ptr, !dbg !286
  ret ptr %ret.ptr104, !dbg !286

else100:                                          ; preds = %merge74
  br label %merge101, !dbg !286

merge101:                                         ; preds = %else100
  br label %while.cond, !dbg !286

then113:                                          ; preds = %merge39
  store i64 1, ptr %is_float, align 8, !dbg !300
  %p116 = load ptr, ptr %p, align 8, !dbg !300
  %v.i64117 = ptrtoint ptr %p116 to i64, !dbg !300
  %a.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !300
  %call119 = call i64 @parser_advance(ptr %a.ptr118), !dbg !300
  %p120 = load ptr, ptr %p, align 8, !dbg !300
  %v.i64121 = ptrtoint ptr %p120 to i64, !dbg !300
  %a.ptr122 = inttoptr i64 %v.i64121 to ptr, !dbg !300
  %call123 = call i64 @parser_peek(ptr %a.ptr122), !dbg !300
  %call124 = call i1 @parser_is_digit(i64 %call123), !dbg !300
  %p.i64125 = zext i1 %call124 to i64, !dbg !300
  %eq126 = icmp eq i64 %p.i64125, 0, !dbg !300
  %eq.i64127 = zext i1 %eq126 to i64, !dbg !300
  %cond128 = trunc i64 %eq.i64127 to i1, !dbg !300
  br i1 %cond128, label %then129, label %else130, !dbg !300

else114:                                          ; preds = %merge39
  br label %merge115, !dbg !301

merge115:                                         ; preds = %else114, %while.end142
  %ifval191 = phi i64 [ 0, %while.end142 ], [ 0, %else114 ], !dbg !301
  %exp_negative = alloca i64, align 8, !dbg !302
  store i64 0, ptr %exp_negative, align 8, !dbg !302
    #dbg_declare(ptr %exp_negative, !266, !DIExpression(), !303)
  %exp_value = alloca i64, align 8, !dbg !304
  store i64 0, ptr %exp_value, align 8, !dbg !304
    #dbg_declare(ptr %exp_value, !267, !DIExpression(), !305)
  %p192 = load ptr, ptr %p, align 8, !dbg !306
  %v.i64193 = ptrtoint ptr %p192 to i64, !dbg !306
  %a.ptr194 = inttoptr i64 %v.i64193 to ptr, !dbg !306
  %call195 = call i64 @parser_peek(ptr %a.ptr194), !dbg !306
  %exp_ch = alloca i64, align 8, !dbg !306
  store i64 %call195, ptr %exp_ch, align 8, !dbg !306
    #dbg_declare(ptr %exp_ch, !268, !DIExpression(), !307)
  %eq196 = icmp eq i64 %call195, 101, !dbg !306
  %eq.i64197 = zext i1 %eq196 to i64, !dbg !306
  %or.l = trunc i64 %eq.i64197 to i1, !dbg !306
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !306

then129:                                          ; preds = %then113
  %p132 = load ptr, ptr %p, align 8, !dbg !300
  %v.i64133 = ptrtoint ptr %p132 to i64, !dbg !300
  %etag134 = call i64 @JsonErrorKind.InvalidNumber(), !dbg !300
  %a.ptr135 = inttoptr i64 %v.i64133 to ptr, !dbg !300
  %a.ptr136 = inttoptr i64 %etag134 to ptr, !dbg !300
  call void @parser_fail(ptr %a.ptr135, ptr %a.ptr136, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !300
  %call137 = call ptr @parsed_value_err(), !dbg !308
  %r.i64138 = ptrtoint ptr %call137 to i64, !dbg !308
  %ret.ptr139 = inttoptr i64 %r.i64138 to ptr, !dbg !308
  ret ptr %ret.ptr139, !dbg !308

else130:                                          ; preds = %then113
  br label %merge131, !dbg !308

merge131:                                         ; preds = %else130
  br label %while.cond140, !dbg !309

while.cond140:                                    ; preds = %merge187, %merge131
  %p143 = load ptr, ptr %p, align 8, !dbg !309
  %v.i64144 = ptrtoint ptr %p143 to i64, !dbg !309
  %a.ptr145 = inttoptr i64 %v.i64144 to ptr, !dbg !309
  %call146 = call i64 @parser_peek(ptr %a.ptr145), !dbg !309
  %call147 = call i1 @parser_is_digit(i64 %call146), !dbg !309
  %p.i64148 = zext i1 %call147 to i64, !dbg !309
  %cond149 = trunc i64 %p.i64148 to i1, !dbg !309
  br i1 %cond149, label %while.body141, label %while.end142, !dbg !309

while.body141:                                    ; preds = %while.cond140
  %p150 = load ptr, ptr %p, align 8, !dbg !310
  %v.i64151 = ptrtoint ptr %p150 to i64, !dbg !310
  %a.ptr152 = inttoptr i64 %v.i64151 to ptr, !dbg !310
  %call153 = call i64 @parser_peek(ptr %a.ptr152), !dbg !310
  %sub154 = sub i64 %call153, 48, !dbg !310
  %digit155 = alloca i64, align 8, !dbg !310
  store i64 %sub154, ptr %digit155, align 8, !dbg !310
    #dbg_declare(ptr %digit155, !264, !DIExpression(), !311)
  %fdigit = alloca i64, align 8, !dbg !312
  store i64 0, ptr %fdigit, align 8, !dbg !312
    #dbg_declare(ptr %fdigit, !265, !DIExpression(), !313)
  %fdigit156 = load i64, ptr %fdigit, align 8, !dbg !314
  %fl157 = bitcast i64 %fdigit156 to double, !dbg !314
  %fr158 = bitcast i64 %sub154 to double, !dbg !314
  %fadd159 = fadd double %fl157, %fr158, !dbg !314
  %f.i64160 = bitcast double %fadd159 to i64, !dbg !314
  store i64 %f.i64160, ptr %fdigit, align 8, !dbg !314
  %frac_part161 = load i64, ptr %frac_part, align 8, !dbg !315
  %fdigit162 = load i64, ptr %fdigit, align 8, !dbg !315
  %frac_div163 = load i64, ptr %frac_div, align 8, !dbg !315
  %fl164 = bitcast i64 %fdigit162 to double, !dbg !315
  %fr165 = bitcast i64 %frac_div163 to double, !dbg !315
  %fdiv = fdiv double %fl164, %fr165, !dbg !315
  %f.i64166 = bitcast double %fdiv to i64, !dbg !315
  %fl167 = bitcast i64 %frac_part161 to double, !dbg !315
  %fr168 = bitcast i64 %f.i64166 to double, !dbg !315
  %fadd169 = fadd double %fl167, %fr168, !dbg !315
  %f.i64170 = bitcast double %fadd169 to i64, !dbg !315
  store i64 %f.i64170, ptr %frac_part, align 8, !dbg !315
  %frac_div171 = load i64, ptr %frac_div, align 8, !dbg !316
  %fl172 = bitcast i64 %frac_div171 to double, !dbg !316
  %fmul173 = fmul double %fl172, 1.000000e+01, !dbg !316
  %f.i64174 = bitcast double %fmul173 to i64, !dbg !316
  store i64 %f.i64174, ptr %frac_div, align 8, !dbg !316
  %p175 = load ptr, ptr %p, align 8, !dbg !316
  %v.i64176 = ptrtoint ptr %p175 to i64, !dbg !316
  %a.ptr177 = inttoptr i64 %v.i64176 to ptr, !dbg !316
  %call178 = call i64 @parser_advance(ptr %a.ptr177), !dbg !316
  %p179 = load ptr, ptr %p, align 8, !dbg !316
  %v.i64180 = ptrtoint ptr %p179 to i64, !dbg !316
  %s.ptr181 = inttoptr i64 %v.i64180 to ptr, !dbg !316
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr181, i32 0, i32 7, !dbg !316
  %has_error183 = load i64, ptr %field182, align 8, !dbg !316
  %cond184 = trunc i64 %has_error183 to i1, !dbg !316
  br i1 %cond184, label %then185, label %else186, !dbg !316

while.end142:                                     ; preds = %while.cond140
  br label %merge115, !dbg !301

then185:                                          ; preds = %while.body141
  %call188 = call ptr @parsed_value_err(), !dbg !301
  %r.i64189 = ptrtoint ptr %call188 to i64, !dbg !301
  %ret.ptr190 = inttoptr i64 %r.i64189 to ptr, !dbg !301
  ret ptr %ret.ptr190, !dbg !301

else186:                                          ; preds = %while.body141
  br label %merge187, !dbg !301

merge187:                                         ; preds = %else186
  br label %while.cond140, !dbg !301

or.rhs:                                           ; preds = %merge115
  %eq198 = icmp eq i64 %call195, 69, !dbg !306
  %eq.i64199 = zext i1 %eq198 to i64, !dbg !306
  br label %or.merge, !dbg !306

or.merge:                                         ; preds = %or.rhs, %merge115
  %or = phi i64 [ 1, %merge115 ], [ %eq.i64199, %or.rhs ], !dbg !306
  %cond200 = trunc i64 %or to i1, !dbg !306
  br i1 %cond200, label %then201, label %else202, !dbg !306

then201:                                          ; preds = %or.merge
  store i64 1, ptr %is_float, align 8, !dbg !317
  %p204 = load ptr, ptr %p, align 8, !dbg !317
  %v.i64205 = ptrtoint ptr %p204 to i64, !dbg !317
  %a.ptr206 = inttoptr i64 %v.i64205 to ptr, !dbg !317
  %call207 = call i64 @parser_advance(ptr %a.ptr206), !dbg !317
  %p208 = load ptr, ptr %p, align 8, !dbg !318
  %v.i64209 = ptrtoint ptr %p208 to i64, !dbg !318
  %a.ptr210 = inttoptr i64 %v.i64209 to ptr, !dbg !318
  %call211 = call i64 @parser_peek(ptr %a.ptr210), !dbg !318
  %sign_ch = alloca i64, align 8, !dbg !318
  store i64 %call211, ptr %sign_ch, align 8, !dbg !318
    #dbg_declare(ptr %sign_ch, !269, !DIExpression(), !319)
  %eq212 = icmp eq i64 %call211, 43, !dbg !318
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !318
  %cond214 = trunc i64 %eq.i64213 to i1, !dbg !318
  br i1 %cond214, label %then215, label %else216, !dbg !318

else202:                                          ; preds = %or.merge
  br label %merge203, !dbg !320

merge203:                                         ; preds = %else202, %merge294
  %ifval296 = phi i64 [ %ifval295, %merge294 ], [ 0, %else202 ], !dbg !320
  %is_float297 = load i64, ptr %is_float, align 8, !dbg !320
  %cond298 = trunc i64 %is_float297 to i1, !dbg !320
  br i1 %cond298, label %then299, label %else300, !dbg !320

then215:                                          ; preds = %then201
  %p218 = load ptr, ptr %p, align 8, !dbg !318
  %v.i64219 = ptrtoint ptr %p218 to i64, !dbg !318
  %a.ptr220 = inttoptr i64 %v.i64219 to ptr, !dbg !318
  %call221 = call i64 @parser_advance(ptr %a.ptr220), !dbg !318
  br label %merge217, !dbg !318

else216:                                          ; preds = %then201
  %eq222 = icmp eq i64 %call211, 45, !dbg !318
  %eq.i64223 = zext i1 %eq222 to i64, !dbg !318
  %cond224 = trunc i64 %eq.i64223 to i1, !dbg !318
  br i1 %cond224, label %then225, label %else226, !dbg !318

merge217:                                         ; preds = %merge227, %then215
  %ifval233 = phi i64 [ %call221, %then215 ], [ %ifval232, %merge227 ], !dbg !321
  %p234 = load ptr, ptr %p, align 8, !dbg !321
  %v.i64235 = ptrtoint ptr %p234 to i64, !dbg !321
  %a.ptr236 = inttoptr i64 %v.i64235 to ptr, !dbg !321
  %call237 = call i64 @parser_peek(ptr %a.ptr236), !dbg !321
  %call238 = call i1 @parser_is_digit(i64 %call237), !dbg !321
  %p.i64239 = zext i1 %call238 to i64, !dbg !321
  %eq240 = icmp eq i64 %p.i64239, 0, !dbg !321
  %eq.i64241 = zext i1 %eq240 to i64, !dbg !321
  %cond242 = trunc i64 %eq.i64241 to i1, !dbg !321
  br i1 %cond242, label %then243, label %else244, !dbg !321

then225:                                          ; preds = %else216
  store i64 1, ptr %exp_negative, align 8, !dbg !321
  %p228 = load ptr, ptr %p, align 8, !dbg !321
  %v.i64229 = ptrtoint ptr %p228 to i64, !dbg !321
  %a.ptr230 = inttoptr i64 %v.i64229 to ptr, !dbg !321
  %call231 = call i64 @parser_advance(ptr %a.ptr230), !dbg !321
  br label %merge227, !dbg !321

else226:                                          ; preds = %else216
  br label %merge227, !dbg !321

merge227:                                         ; preds = %else226, %then225
  %ifval232 = phi i64 [ %call231, %then225 ], [ 0, %else226 ], !dbg !321
  br label %merge217, !dbg !321

then243:                                          ; preds = %merge217
  %p246 = load ptr, ptr %p, align 8, !dbg !321
  %v.i64247 = ptrtoint ptr %p246 to i64, !dbg !321
  %etag248 = call i64 @JsonErrorKind.InvalidNumber(), !dbg !321
  %a.ptr249 = inttoptr i64 %v.i64247 to ptr, !dbg !321
  %a.ptr250 = inttoptr i64 %etag248 to ptr, !dbg !321
  call void @parser_fail(ptr %a.ptr249, ptr %a.ptr250, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !321
  %call251 = call ptr @parsed_value_err(), !dbg !322
  %r.i64252 = ptrtoint ptr %call251 to i64, !dbg !322
  %ret.ptr253 = inttoptr i64 %r.i64252 to ptr, !dbg !322
  ret ptr %ret.ptr253, !dbg !322

else244:                                          ; preds = %merge217
  br label %merge245, !dbg !322

merge245:                                         ; preds = %else244
  br label %while.cond254, !dbg !323

while.cond254:                                    ; preds = %merge284, %merge245
  %p257 = load ptr, ptr %p, align 8, !dbg !323
  %v.i64258 = ptrtoint ptr %p257 to i64, !dbg !323
  %a.ptr259 = inttoptr i64 %v.i64258 to ptr, !dbg !323
  %call260 = call i64 @parser_peek(ptr %a.ptr259), !dbg !323
  %call261 = call i1 @parser_is_digit(i64 %call260), !dbg !323
  %p.i64262 = zext i1 %call261 to i64, !dbg !323
  %cond263 = trunc i64 %p.i64262 to i1, !dbg !323
  br i1 %cond263, label %while.body255, label %while.end256, !dbg !323

while.body255:                                    ; preds = %while.cond254
  %exp_value264 = load i64, ptr %exp_value, align 8, !dbg !324
  %mul265 = mul i64 %exp_value264, 10, !dbg !324
  %p266 = load ptr, ptr %p, align 8, !dbg !324
  %v.i64267 = ptrtoint ptr %p266 to i64, !dbg !324
  %a.ptr268 = inttoptr i64 %v.i64267 to ptr, !dbg !324
  %call269 = call i64 @parser_peek(ptr %a.ptr268), !dbg !324
  %sub270 = sub i64 %call269, 48, !dbg !324
  %add271 = add i64 %mul265, %sub270, !dbg !324
  store i64 %add271, ptr %exp_value, align 8, !dbg !324
  %p272 = load ptr, ptr %p, align 8, !dbg !324
  %v.i64273 = ptrtoint ptr %p272 to i64, !dbg !324
  %a.ptr274 = inttoptr i64 %v.i64273 to ptr, !dbg !324
  %call275 = call i64 @parser_advance(ptr %a.ptr274), !dbg !324
  %p276 = load ptr, ptr %p, align 8, !dbg !324
  %v.i64277 = ptrtoint ptr %p276 to i64, !dbg !324
  %s.ptr278 = inttoptr i64 %v.i64277 to ptr, !dbg !324
  %field279 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr278, i32 0, i32 7, !dbg !324
  %has_error280 = load i64, ptr %field279, align 8, !dbg !324
  %cond281 = trunc i64 %has_error280 to i1, !dbg !324
  br i1 %cond281, label %then282, label %else283, !dbg !324

while.end256:                                     ; preds = %while.cond254
  %exp_value288 = load i64, ptr %exp_value, align 8, !dbg !325
  %gt289 = icmp sgt i64 %exp_value288, 308, !dbg !325
  %gt.i64290 = zext i1 %gt289 to i64, !dbg !325
  %cond291 = trunc i64 %gt.i64290 to i1, !dbg !325
  br i1 %cond291, label %then292, label %else293, !dbg !325

then282:                                          ; preds = %while.body255
  %call285 = call ptr @parsed_value_err(), !dbg !325
  %r.i64286 = ptrtoint ptr %call285 to i64, !dbg !325
  %ret.ptr287 = inttoptr i64 %r.i64286 to ptr, !dbg !325
  ret ptr %ret.ptr287, !dbg !325

else283:                                          ; preds = %while.body255
  br label %merge284, !dbg !325

merge284:                                         ; preds = %else283
  br label %while.cond254, !dbg !325

then292:                                          ; preds = %while.end256
  store i64 308, ptr %exp_value, align 8, !dbg !320
  br label %merge294, !dbg !320

else293:                                          ; preds = %while.end256
  br label %merge294, !dbg !320

merge294:                                         ; preds = %else293, %then292
  %ifval295 = phi i64 [ 308, %then292 ], [ 0, %else293 ], !dbg !320
  br label %merge203, !dbg !320

then299:                                          ; preds = %merge203
  %value = alloca i64, align 8, !dbg !326
  %int_part302 = load i64, ptr %int_part, align 8, !dbg !326
  %frac_part303 = load i64, ptr %frac_part, align 8, !dbg !326
  %fl304 = bitcast i64 %int_part302 to double, !dbg !326
  %fr305 = bitcast i64 %frac_part303 to double, !dbg !326
  %fadd306 = fadd double %fl304, %fr305, !dbg !326
  %f.i64307 = bitcast double %fadd306 to i64, !dbg !326
  store i64 %f.i64307, ptr %value, align 8, !dbg !326
    #dbg_declare(ptr %value, !270, !DIExpression(), !327)
  %i = alloca i64, align 8, !dbg !328
  store i64 0, ptr %i, align 8, !dbg !328
    #dbg_declare(ptr %i, !271, !DIExpression(), !329)
  br label %while.cond308, !dbg !330

else300:                                          ; preds = %merge203
  br label %merge301, !dbg !331

merge301:                                         ; preds = %else300
  %negative347 = load i64, ptr %negative, align 8, !dbg !331
  %cond348 = trunc i64 %negative347 to i1, !dbg !331
  br i1 %cond348, label %then349, label %else350, !dbg !331

while.cond308:                                    ; preds = %merge320, %then299
  %i311 = load i64, ptr %i, align 8, !dbg !330
  %exp_value312 = load i64, ptr %exp_value, align 8, !dbg !330
  %lt313 = icmp slt i64 %i311, %exp_value312, !dbg !330
  %lt.i64314 = zext i1 %lt313 to i64, !dbg !330
  %cond315 = trunc i64 %lt.i64314 to i1, !dbg !330
  br i1 %cond315, label %while.body309, label %while.end310, !dbg !330

while.body309:                                    ; preds = %while.cond308
  %exp_negative316 = load i64, ptr %exp_negative, align 8, !dbg !330
  %cond317 = trunc i64 %exp_negative316 to i1, !dbg !330
  br i1 %cond317, label %then318, label %else319, !dbg !330

while.end310:                                     ; preds = %while.cond308
  %negative332 = load i64, ptr %negative, align 8, !dbg !332
  %cond333 = trunc i64 %negative332 to i1, !dbg !332
  br i1 %cond333, label %then334, label %else335, !dbg !332

then318:                                          ; preds = %while.body309
  %value321 = load i64, ptr %value, align 8, !dbg !333
  %fl322 = bitcast i64 %value321 to double, !dbg !333
  %fdiv323 = fdiv double %fl322, 1.000000e+01, !dbg !333
  %f.i64324 = bitcast double %fdiv323 to i64, !dbg !333
  store i64 %f.i64324, ptr %value, align 8, !dbg !333
  br label %merge320, !dbg !333

else319:                                          ; preds = %while.body309
  %value325 = load i64, ptr %value, align 8, !dbg !334
  %fl326 = bitcast i64 %value325 to double, !dbg !334
  %fmul327 = fmul double %fl326, 1.000000e+01, !dbg !334
  %f.i64328 = bitcast double %fmul327 to i64, !dbg !334
  store i64 %f.i64328, ptr %value, align 8, !dbg !334
  br label %merge320, !dbg !334

merge320:                                         ; preds = %else319, %then318
  %ifval329 = phi i64 [ %f.i64324, %then318 ], [ %f.i64328, %else319 ], !dbg !334
  %i330 = load i64, ptr %i, align 8, !dbg !332
  %add331 = add i64 %i330, 1, !dbg !332
  store i64 %add331, ptr %i, align 8, !dbg !332
  br label %while.cond308, !dbg !332

then334:                                          ; preds = %while.end310
  %value337 = load i64, ptr %value, align 8, !dbg !335
  %fr338 = bitcast i64 %value337 to double, !dbg !335
  %fsub = fsub double 0.000000e+00, %fr338, !dbg !335
  %f.i64339 = bitcast double %fsub to i64, !dbg !335
  store i64 %f.i64339, ptr %value, align 8, !dbg !335
  br label %merge336, !dbg !335

else335:                                          ; preds = %while.end310
  br label %merge336, !dbg !335

merge336:                                         ; preds = %else335, %then334
  %ifval340 = phi i64 [ %f.i64339, %then334 ], [ 0, %else335 ], !dbg !335
  %value341 = load i64, ptr %value, align 8, !dbg !331
  %a.f64 = bitcast i64 %value341 to double, !dbg !331
  %call342 = call i64 @jv_float(double %a.f64), !dbg !331
  %a.ptr343 = inttoptr i64 %call342 to ptr, !dbg !331
  %call344 = call ptr @parsed_value_ok(ptr %a.ptr343), !dbg !331
  %r.i64345 = ptrtoint ptr %call344 to i64, !dbg !331
  %ret.ptr346 = inttoptr i64 %r.i64345 to ptr, !dbg !331
  ret ptr %ret.ptr346, !dbg !331

then349:                                          ; preds = %merge301
  %int_value352 = load i64, ptr %int_value, align 8, !dbg !336
  %sub353 = sub i64 0, %int_value352, !dbg !336
  store i64 %sub353, ptr %int_value, align 8, !dbg !336
  br label %merge351, !dbg !336

else350:                                          ; preds = %merge301
  br label %merge351, !dbg !336

merge351:                                         ; preds = %else350, %then349
  %ifval354 = phi i64 [ %sub353, %then349 ], [ 0, %else350 ], !dbg !336
  %int_value355 = load i64, ptr %int_value, align 8, !dbg !337
  %call356 = call i64 @jv_int(i64 %int_value355), !dbg !337
  %a.ptr357 = inttoptr i64 %call356 to ptr, !dbg !337
  %call358 = call ptr @parsed_value_ok(ptr %a.ptr357), !dbg !337
  %r.i64359 = ptrtoint ptr %call358 to i64, !dbg !337
  %ret.ptr360 = inttoptr i64 %r.i64359 to ptr, !dbg !337
  ret ptr %ret.ptr360, !dbg !337
}

declare i64 @JsonErrorKind.InvalidNumber()

define internal ptr @parse_literal(ptr %0) !dbg !338 {
entry:
  %p = alloca ptr, align 8, !dbg !337
  store ptr %0, ptr %p, align 8, !dbg !337
  %p1 = load ptr, ptr %p, align 8, !dbg !341
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !341
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !341
  %call = call i64 @parser_peek(ptr %a.ptr), !dbg !341
  %ch = alloca i64, align 8, !dbg !341
  store i64 %call, ptr %ch, align 8, !dbg !341
    #dbg_declare(ptr %ch, !340, !DIExpression(), !342)
  %eq = icmp eq i64 %call, 110, !dbg !341
  %eq.i64 = zext i1 %eq to i64, !dbg !341
  %cond = trunc i64 %eq.i64 to i1, !dbg !341
  br i1 %cond, label %then, label %else, !dbg !341

then:                                             ; preds = %entry
  %p2 = load ptr, ptr %p, align 8, !dbg !341
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !341
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !341
  %call5 = call i1 @parser_match_text(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !341
  %p.i64 = zext i1 %call5 to i64, !dbg !341
  %eq6 = icmp eq i64 %p.i64, 0, !dbg !341
  %eq.i647 = zext i1 %eq6 to i64, !dbg !341
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !341
  br i1 %cond8, label %then9, label %else10, !dbg !341

else:                                             ; preds = %entry
  br label %merge, !dbg !343

merge:                                            ; preds = %else
  %eq22 = icmp eq i64 %call, 116, !dbg !343
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !343
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !343
  br i1 %cond24, label %then25, label %else26, !dbg !343

then9:                                            ; preds = %then
  %p12 = load ptr, ptr %p, align 8, !dbg !341
  %v.i6413 = ptrtoint ptr %p12 to i64, !dbg !341
  %etag = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !341
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !341
  %a.ptr15 = inttoptr i64 %etag to ptr, !dbg !341
  call void @parser_fail(ptr %a.ptr14, ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !341
  %call16 = call ptr @parsed_value_err(), !dbg !344
  %r.i64 = ptrtoint ptr %call16 to i64, !dbg !344
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !344
  ret ptr %ret.ptr, !dbg !344

else10:                                           ; preds = %then
  br label %merge11, !dbg !344

merge11:                                          ; preds = %else10
  %call17 = call i64 @jv_null(), !dbg !343
  %a.ptr18 = inttoptr i64 %call17 to ptr, !dbg !343
  %call19 = call ptr @parsed_value_ok(ptr %a.ptr18), !dbg !343
  %r.i6420 = ptrtoint ptr %call19 to i64, !dbg !343
  %ret.ptr21 = inttoptr i64 %r.i6420 to ptr, !dbg !343
  ret ptr %ret.ptr21, !dbg !343

then25:                                           ; preds = %merge
  %p28 = load ptr, ptr %p, align 8, !dbg !343
  %v.i6429 = ptrtoint ptr %p28 to i64, !dbg !343
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !343
  %call31 = call i1 @parser_match_text(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !343
  %p.i6432 = zext i1 %call31 to i64, !dbg !343
  %eq33 = icmp eq i64 %p.i6432, 0, !dbg !343
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !343
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !343
  br i1 %cond35, label %then36, label %else37, !dbg !343

else26:                                           ; preds = %merge
  br label %merge27, !dbg !345

merge27:                                          ; preds = %else26
  %eq52 = icmp eq i64 %call, 102, !dbg !345
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !345
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !345
  br i1 %cond54, label %then55, label %else56, !dbg !345

then36:                                           ; preds = %then25
  %p39 = load ptr, ptr %p, align 8, !dbg !343
  %v.i6440 = ptrtoint ptr %p39 to i64, !dbg !343
  %etag41 = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !343
  %a.ptr42 = inttoptr i64 %v.i6440 to ptr, !dbg !343
  %a.ptr43 = inttoptr i64 %etag41 to ptr, !dbg !343
  call void @parser_fail(ptr %a.ptr42, ptr %a.ptr43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !343
  %call44 = call ptr @parsed_value_err(), !dbg !346
  %r.i6445 = ptrtoint ptr %call44 to i64, !dbg !346
  %ret.ptr46 = inttoptr i64 %r.i6445 to ptr, !dbg !346
  ret ptr %ret.ptr46, !dbg !346

else37:                                           ; preds = %then25
  br label %merge38, !dbg !346

merge38:                                          ; preds = %else37
  %call47 = call i64 @jv_bool(i1 true), !dbg !345
  %a.ptr48 = inttoptr i64 %call47 to ptr, !dbg !345
  %call49 = call ptr @parsed_value_ok(ptr %a.ptr48), !dbg !345
  %r.i6450 = ptrtoint ptr %call49 to i64, !dbg !345
  %ret.ptr51 = inttoptr i64 %r.i6450 to ptr, !dbg !345
  ret ptr %ret.ptr51, !dbg !345

then55:                                           ; preds = %merge27
  %p58 = load ptr, ptr %p, align 8, !dbg !345
  %v.i6459 = ptrtoint ptr %p58 to i64, !dbg !345
  %a.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !345
  %call61 = call i1 @parser_match_text(ptr %a.ptr60, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !345
  %p.i6462 = zext i1 %call61 to i64, !dbg !345
  %eq63 = icmp eq i64 %p.i6462, 0, !dbg !345
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !345
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !345
  br i1 %cond65, label %then66, label %else67, !dbg !345

else56:                                           ; preds = %merge27
  br label %merge57, !dbg !347

merge57:                                          ; preds = %else56
  %p82 = load ptr, ptr %p, align 8, !dbg !347
  %v.i6483 = ptrtoint ptr %p82 to i64, !dbg !347
  %etag84 = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !347
  %a.ptr85 = inttoptr i64 %v.i6483 to ptr, !dbg !347
  %a.ptr86 = inttoptr i64 %etag84 to ptr, !dbg !347
  call void @parser_fail(ptr %a.ptr85, ptr %a.ptr86, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !347
  %call87 = call ptr @parsed_value_err(), !dbg !348
  %r.i6488 = ptrtoint ptr %call87 to i64, !dbg !348
  %ret.ptr89 = inttoptr i64 %r.i6488 to ptr, !dbg !348
  ret ptr %ret.ptr89, !dbg !348

then66:                                           ; preds = %then55
  %p69 = load ptr, ptr %p, align 8, !dbg !345
  %v.i6470 = ptrtoint ptr %p69 to i64, !dbg !345
  %etag71 = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !345
  %a.ptr72 = inttoptr i64 %v.i6470 to ptr, !dbg !345
  %a.ptr73 = inttoptr i64 %etag71 to ptr, !dbg !345
  call void @parser_fail(ptr %a.ptr72, ptr %a.ptr73, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !345
  %call74 = call ptr @parsed_value_err(), !dbg !349
  %r.i6475 = ptrtoint ptr %call74 to i64, !dbg !349
  %ret.ptr76 = inttoptr i64 %r.i6475 to ptr, !dbg !349
  ret ptr %ret.ptr76, !dbg !349

else67:                                           ; preds = %then55
  br label %merge68, !dbg !349

merge68:                                          ; preds = %else67
  %call77 = call i64 @jv_bool(i1 false), !dbg !347
  %a.ptr78 = inttoptr i64 %call77 to ptr, !dbg !347
  %call79 = call ptr @parsed_value_ok(ptr %a.ptr78), !dbg !347
  %r.i6480 = ptrtoint ptr %call79 to i64, !dbg !347
  %ret.ptr81 = inttoptr i64 %r.i6480 to ptr, !dbg !347
  ret ptr %ret.ptr81, !dbg !347
}

define internal ptr @parse_value(ptr %0) !dbg !350 {
entry:
  %p = alloca ptr, align 8, !dbg !354
  store ptr %0, ptr %p, align 8, !dbg !354
  %p1 = load ptr, ptr %p, align 8, !dbg !354
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !354
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !354
  call void @parser_skip_whitespace(ptr %a.ptr), !dbg !354
  %p2 = load ptr, ptr %p, align 8, !dbg !362
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !362
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !362
  %call = call i64 @parser_peek(ptr %a.ptr4), !dbg !362
  %ch = alloca i64, align 8, !dbg !362
  store i64 %call, ptr %ch, align 8, !dbg !362
    #dbg_declare(ptr %ch, !352, !DIExpression(), !363)
  %lt = icmp slt i64 %call, 0, !dbg !362
  %lt.i64 = zext i1 %lt to i64, !dbg !362
  %cond = trunc i64 %lt.i64 to i1, !dbg !362
  br i1 %cond, label %then, label %else, !dbg !362

then:                                             ; preds = %entry
  %p5 = load ptr, ptr %p, align 8, !dbg !362
  %v.i646 = ptrtoint ptr %p5 to i64, !dbg !362
  %etag = call i64 @JsonErrorKind.UnexpectedEOF(), !dbg !362
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !362
  %a.ptr8 = inttoptr i64 %etag to ptr, !dbg !362
  call void @parser_fail(ptr %a.ptr7, ptr %a.ptr8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !362
  %call9 = call ptr @parsed_value_err(), !dbg !364
  %r.i64 = ptrtoint ptr %call9 to i64, !dbg !364
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !364
  ret ptr %ret.ptr, !dbg !364

else:                                             ; preds = %entry
  br label %merge, !dbg !364

merge:                                            ; preds = %else
  %eq = icmp eq i64 %call, 123, !dbg !364
  %eq.i64 = zext i1 %eq to i64, !dbg !364
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !364
  br i1 %cond10, label %then11, label %else12, !dbg !364

then11:                                           ; preds = %merge
  %p14 = load ptr, ptr %p, align 8, !dbg !365
  %v.i6415 = ptrtoint ptr %p14 to i64, !dbg !365
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !365
  %call17 = call ptr @parse_object(ptr %a.ptr16), !dbg !365
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !365
  %ret.ptr19 = inttoptr i64 %r.i6418 to ptr, !dbg !365
  ret ptr %ret.ptr19, !dbg !365

else12:                                           ; preds = %merge
  br label %merge13, !dbg !365

merge13:                                          ; preds = %else12
  %eq20 = icmp eq i64 %call, 91, !dbg !365
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !365
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !365
  br i1 %cond22, label %then23, label %else24, !dbg !365

then23:                                           ; preds = %merge13
  %p26 = load ptr, ptr %p, align 8, !dbg !366
  %v.i6427 = ptrtoint ptr %p26 to i64, !dbg !366
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !366
  %call29 = call ptr @parse_array(ptr %a.ptr28), !dbg !366
  %r.i6430 = ptrtoint ptr %call29 to i64, !dbg !366
  %ret.ptr31 = inttoptr i64 %r.i6430 to ptr, !dbg !366
  ret ptr %ret.ptr31, !dbg !366

else24:                                           ; preds = %merge13
  br label %merge25, !dbg !366

merge25:                                          ; preds = %else24
  %eq32 = icmp eq i64 %call, 34, !dbg !366
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !366
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !366
  br i1 %cond34, label %then35, label %else36, !dbg !366

then35:                                           ; preds = %merge25
  %p38 = load ptr, ptr %p, align 8, !dbg !367
  %v.i6439 = ptrtoint ptr %p38 to i64, !dbg !367
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !367
  %call41 = call ptr @parse_string(ptr %a.ptr40), !dbg !367
  %r.i6442 = ptrtoint ptr %call41 to i64, !dbg !367
  %ret.ptr43 = inttoptr i64 %r.i6442 to ptr, !dbg !367
  ret ptr %ret.ptr43, !dbg !367

else36:                                           ; preds = %merge25
  br label %merge37, !dbg !367

merge37:                                          ; preds = %else36
  %eq44 = icmp eq i64 %call, 110, !dbg !367
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !367
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !367
  br i1 %cond46, label %then47, label %else48, !dbg !367

then47:                                           ; preds = %merge37
  %p50 = load ptr, ptr %p, align 8, !dbg !368
  %v.i6451 = ptrtoint ptr %p50 to i64, !dbg !368
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !368
  %call53 = call ptr @parse_literal(ptr %a.ptr52), !dbg !368
  %r.i6454 = ptrtoint ptr %call53 to i64, !dbg !368
  %ret.ptr55 = inttoptr i64 %r.i6454 to ptr, !dbg !368
  ret ptr %ret.ptr55, !dbg !368

else48:                                           ; preds = %merge37
  br label %merge49, !dbg !368

merge49:                                          ; preds = %else48
  %eq56 = icmp eq i64 %call, 116, !dbg !368
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !368
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !368
  br i1 %cond58, label %then59, label %else60, !dbg !368

then59:                                           ; preds = %merge49
  %p62 = load ptr, ptr %p, align 8, !dbg !369
  %v.i6463 = ptrtoint ptr %p62 to i64, !dbg !369
  %a.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !369
  %call65 = call ptr @parse_literal(ptr %a.ptr64), !dbg !369
  %r.i6466 = ptrtoint ptr %call65 to i64, !dbg !369
  %ret.ptr67 = inttoptr i64 %r.i6466 to ptr, !dbg !369
  ret ptr %ret.ptr67, !dbg !369

else60:                                           ; preds = %merge49
  br label %merge61, !dbg !369

merge61:                                          ; preds = %else60
  %eq68 = icmp eq i64 %call, 102, !dbg !369
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !369
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !369
  br i1 %cond70, label %then71, label %else72, !dbg !369

then71:                                           ; preds = %merge61
  %p74 = load ptr, ptr %p, align 8, !dbg !370
  %v.i6475 = ptrtoint ptr %p74 to i64, !dbg !370
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !370
  %call77 = call ptr @parse_literal(ptr %a.ptr76), !dbg !370
  %r.i6478 = ptrtoint ptr %call77 to i64, !dbg !370
  %ret.ptr79 = inttoptr i64 %r.i6478 to ptr, !dbg !370
  ret ptr %ret.ptr79, !dbg !370

else72:                                           ; preds = %merge61
  br label %merge73, !dbg !370

merge73:                                          ; preds = %else72
  %eq80 = icmp eq i64 %call, 45, !dbg !370
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !370
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !370
  br i1 %cond82, label %then83, label %else84, !dbg !370

then83:                                           ; preds = %merge73
  %p86 = load ptr, ptr %p, align 8, !dbg !371
  %v.i6487 = ptrtoint ptr %p86 to i64, !dbg !371
  %a.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !371
  %call89 = call ptr @parse_number(ptr %a.ptr88), !dbg !371
  %r.i6490 = ptrtoint ptr %call89 to i64, !dbg !371
  %ret.ptr91 = inttoptr i64 %r.i6490 to ptr, !dbg !371
  ret ptr %ret.ptr91, !dbg !371

else84:                                           ; preds = %merge73
  br label %merge85, !dbg !371

merge85:                                          ; preds = %else84
  %call92 = call i1 @parser_is_digit(i64 %call), !dbg !371
  %p.i64 = zext i1 %call92 to i64, !dbg !371
  %cond93 = trunc i64 %p.i64 to i1, !dbg !371
  br i1 %cond93, label %then94, label %else95, !dbg !371

then94:                                           ; preds = %merge85
  %p97 = load ptr, ptr %p, align 8, !dbg !372
  %v.i6498 = ptrtoint ptr %p97 to i64, !dbg !372
  %a.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !372
  %call100 = call ptr @parse_number(ptr %a.ptr99), !dbg !372
  %r.i64101 = ptrtoint ptr %call100 to i64, !dbg !372
  %ret.ptr102 = inttoptr i64 %r.i64101 to ptr, !dbg !372
  ret ptr %ret.ptr102, !dbg !372

else95:                                           ; preds = %merge85
  br label %merge96, !dbg !372

merge96:                                          ; preds = %else95
  %call103 = call ptr @json_naive_i64_to_str(i64 %call), !dbg !373
  %r.i64104 = ptrtoint ptr %call103 to i64, !dbg !373
  %a.ptr105 = inttoptr i64 %r.i64104 to ptr, !dbg !373
  %call106 = call ptr @json_naive_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), ptr %a.ptr105), !dbg !373
  %r.i64107 = ptrtoint ptr %call106 to i64, !dbg !373
  %msg = alloca i64, align 8, !dbg !373
  store i64 %r.i64107, ptr %msg, align 8, !dbg !373
    #dbg_declare(ptr %msg, !353, !DIExpression(), !374)
  %p108 = load ptr, ptr %p, align 8, !dbg !373
  %v.i64109 = ptrtoint ptr %p108 to i64, !dbg !373
  %etag110 = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !373
  %a.ptr111 = inttoptr i64 %v.i64109 to ptr, !dbg !373
  %a.ptr112 = inttoptr i64 %etag110 to ptr, !dbg !373
  %a.ptr113 = inttoptr i64 %r.i64107 to ptr, !dbg !373
  call void @parser_fail(ptr %a.ptr111, ptr %a.ptr112, ptr %a.ptr113), !dbg !373
  %call114 = call ptr @parsed_value_err(), !dbg !375
  %r.i64115 = ptrtoint ptr %call114 to i64, !dbg !375
  %ret.ptr116 = inttoptr i64 %r.i64115 to ptr, !dbg !375
  ret ptr %ret.ptr116, !dbg !375
}

define internal ptr @parse_object(ptr %0) !dbg !376 {
entry:
  %p = alloca ptr, align 8, !dbg !348
  store ptr %0, ptr %p, align 8, !dbg !348
  %p1 = load ptr, ptr %p, align 8, !dbg !348
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !348
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !348
  %call = call i1 @parser_enter_depth(ptr %a.ptr), !dbg !348
  %p.i64 = zext i1 %call to i64, !dbg !348
  %eq = icmp eq i64 %p.i64, 0, !dbg !348
  %eq.i64 = zext i1 %eq to i64, !dbg !348
  %cond = trunc i64 %eq.i64 to i1, !dbg !348
  br i1 %cond, label %then, label %else, !dbg !348

then:                                             ; preds = %entry
  %call2 = call ptr @parsed_value_err(), !dbg !385
  %r.i64 = ptrtoint ptr %call2 to i64, !dbg !385
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !385
  ret ptr %ret.ptr, !dbg !385

else:                                             ; preds = %entry
  br label %merge, !dbg !385

merge:                                            ; preds = %else
  %p3 = load ptr, ptr %p, align 8, !dbg !385
  %v.i644 = ptrtoint ptr %p3 to i64, !dbg !385
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !385
  %call6 = call i64 @parser_advance(ptr %a.ptr5), !dbg !385
  %obj = alloca i64, align 8, !dbg !386
  %call7 = call i64 @json_object_new(), !dbg !386
  store i64 %call7, ptr %obj, align 8, !dbg !386
    #dbg_declare(ptr %obj, !378, !DIExpression(), !387)
  %p8 = load ptr, ptr %p, align 8, !dbg !386
  %v.i649 = ptrtoint ptr %p8 to i64, !dbg !386
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !386
  call void @parser_skip_whitespace(ptr %a.ptr10), !dbg !386
  %p11 = load ptr, ptr %p, align 8, !dbg !386
  %v.i6412 = ptrtoint ptr %p11 to i64, !dbg !386
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !386
  %call14 = call i64 @parser_peek(ptr %a.ptr13), !dbg !386
  %eq15 = icmp eq i64 %call14, 125, !dbg !386
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !386
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !386
  br i1 %cond17, label %then18, label %else19, !dbg !386

then18:                                           ; preds = %merge
  %p21 = load ptr, ptr %p, align 8, !dbg !386
  %v.i6422 = ptrtoint ptr %p21 to i64, !dbg !386
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !386
  %call24 = call i64 @parser_advance(ptr %a.ptr23), !dbg !386
  %p25 = load ptr, ptr %p, align 8, !dbg !388
  %v.i6426 = ptrtoint ptr %p25 to i64, !dbg !388
  %s.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !388
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !388
  %objects = load i64, ptr %field, align 8, !dbg !388
  %call27 = call i64 @List.len(i64 %objects), !dbg !388
  %id = alloca i64, align 8, !dbg !388
  store i64 %call27, ptr %id, align 8, !dbg !388
    #dbg_declare(ptr %id, !379, !DIExpression(), !389)
  %p28 = load ptr, ptr %p, align 8, !dbg !388
  %v.i6429 = ptrtoint ptr %p28 to i64, !dbg !388
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !388
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 9, !dbg !388
  %objects32 = load i64, ptr %field31, align 8, !dbg !388
  %obj33 = load i64, ptr %obj, align 8, !dbg !388
  %call34 = call i64 @List.push(i64 %objects32, i64 %obj33), !dbg !388
  %p35 = load ptr, ptr %p, align 8, !dbg !388
  %v.i6436 = ptrtoint ptr %p35 to i64, !dbg !388
  %a.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !388
  call void @parser_leave_depth(ptr %a.ptr37), !dbg !388
  %call38 = call i64 @jv_object(i64 %call27), !dbg !390
  %a.ptr39 = inttoptr i64 %call38 to ptr, !dbg !390
  %call40 = call ptr @parsed_value_ok(ptr %a.ptr39), !dbg !390
  %r.i6441 = ptrtoint ptr %call40 to i64, !dbg !390
  %ret.ptr42 = inttoptr i64 %r.i6441 to ptr, !dbg !390
  ret ptr %ret.ptr42, !dbg !390

else19:                                           ; preds = %merge
  br label %merge20, !dbg !390

merge20:                                          ; preds = %else19
  br label %while.cond, !dbg !391

while.cond:                                       ; preds = %merge240, %merge20
  br i1 true, label %while.body, label %while.end, !dbg !391

while.body:                                       ; preds = %while.cond
  %p43 = load ptr, ptr %p, align 8, !dbg !391
  %v.i6444 = ptrtoint ptr %p43 to i64, !dbg !391
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !391
  %call46 = call i64 @parser_peek(ptr %a.ptr45), !dbg !391
  %ne = icmp ne i64 %call46, 34, !dbg !391
  %ne.i64 = zext i1 %ne to i64, !dbg !391
  %cond47 = trunc i64 %ne.i64 to i1, !dbg !391
  br i1 %cond47, label %then48, label %else49, !dbg !391

while.end:                                        ; preds = %while.cond
  %p252 = load ptr, ptr %p, align 8, !dbg !392
  %v.i64253 = ptrtoint ptr %p252 to i64, !dbg !392
  %a.ptr254 = inttoptr i64 %v.i64253 to ptr, !dbg !392
  call void @parser_leave_depth(ptr %a.ptr254), !dbg !392
  %call255 = call ptr @parsed_value_err(), !dbg !393
  %r.i64256 = ptrtoint ptr %call255 to i64, !dbg !393
  %ret.ptr257 = inttoptr i64 %r.i64256 to ptr, !dbg !393
  ret ptr %ret.ptr257, !dbg !393

then48:                                           ; preds = %while.body
  %p51 = load ptr, ptr %p, align 8, !dbg !391
  %v.i6452 = ptrtoint ptr %p51 to i64, !dbg !391
  %etag = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !391
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !391
  %a.ptr54 = inttoptr i64 %etag to ptr, !dbg !391
  call void @parser_fail(ptr %a.ptr53, ptr %a.ptr54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !391
  %p55 = load ptr, ptr %p, align 8, !dbg !391
  %v.i6456 = ptrtoint ptr %p55 to i64, !dbg !391
  %a.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !391
  call void @parser_leave_depth(ptr %a.ptr57), !dbg !391
  %call58 = call ptr @parsed_value_err(), !dbg !394
  %r.i6459 = ptrtoint ptr %call58 to i64, !dbg !394
  %ret.ptr60 = inttoptr i64 %r.i6459 to ptr, !dbg !394
  ret ptr %ret.ptr60, !dbg !394

else49:                                           ; preds = %while.body
  br label %merge50, !dbg !394

merge50:                                          ; preds = %else49
  %p61 = load ptr, ptr %p, align 8, !dbg !395
  %v.i6462 = ptrtoint ptr %p61 to i64, !dbg !395
  %a.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !395
  %call64 = call ptr @parse_string_raw(ptr %a.ptr63), !dbg !395
  %r.i6465 = ptrtoint ptr %call64 to i64, !dbg !395
  %key = alloca i64, align 8, !dbg !395
  store i64 %r.i6465, ptr %key, align 8, !dbg !395
    #dbg_declare(ptr %key, !380, !DIExpression(), !396)
  %s.ptr66 = inttoptr i64 %r.i6465 to ptr, !dbg !395
  %field67 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr66, i32 0, i32 1, !dbg !395
  %ok = load i64, ptr %field67, align 8, !dbg !395
  %eq68 = icmp eq i64 %ok, 0, !dbg !395
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !395
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !395
  br i1 %cond70, label %then71, label %else72, !dbg !395

then71:                                           ; preds = %merge50
  %p74 = load ptr, ptr %p, align 8, !dbg !395
  %v.i6475 = ptrtoint ptr %p74 to i64, !dbg !395
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !395
  call void @parser_leave_depth(ptr %a.ptr76), !dbg !395
  %call77 = call ptr @parsed_value_err(), !dbg !397
  %r.i6478 = ptrtoint ptr %call77 to i64, !dbg !397
  %ret.ptr79 = inttoptr i64 %r.i6478 to ptr, !dbg !397
  ret ptr %ret.ptr79, !dbg !397

else72:                                           ; preds = %merge50
  br label %merge73, !dbg !397

merge73:                                          ; preds = %else72
  %p80 = load ptr, ptr %p, align 8, !dbg !397
  %v.i6481 = ptrtoint ptr %p80 to i64, !dbg !397
  %a.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !397
  call void @parser_skip_whitespace(ptr %a.ptr82), !dbg !397
  %p83 = load ptr, ptr %p, align 8, !dbg !397
  %v.i6484 = ptrtoint ptr %p83 to i64, !dbg !397
  %a.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !397
  %call86 = call i64 @parser_peek(ptr %a.ptr85), !dbg !397
  %ne87 = icmp ne i64 %call86, 58, !dbg !397
  %ne.i6488 = zext i1 %ne87 to i64, !dbg !397
  %cond89 = trunc i64 %ne.i6488 to i1, !dbg !397
  br i1 %cond89, label %then90, label %else91, !dbg !397

then90:                                           ; preds = %merge73
  %p93 = load ptr, ptr %p, align 8, !dbg !397
  %v.i6494 = ptrtoint ptr %p93 to i64, !dbg !397
  %etag95 = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !397
  %a.ptr96 = inttoptr i64 %v.i6494 to ptr, !dbg !397
  %a.ptr97 = inttoptr i64 %etag95 to ptr, !dbg !397
  call void @parser_fail(ptr %a.ptr96, ptr %a.ptr97, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !397
  %p98 = load ptr, ptr %p, align 8, !dbg !397
  %v.i6499 = ptrtoint ptr %p98 to i64, !dbg !397
  %a.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !397
  call void @parser_leave_depth(ptr %a.ptr100), !dbg !397
  %call101 = call ptr @parsed_value_err(), !dbg !398
  %r.i64102 = ptrtoint ptr %call101 to i64, !dbg !398
  %ret.ptr103 = inttoptr i64 %r.i64102 to ptr, !dbg !398
  ret ptr %ret.ptr103, !dbg !398

else91:                                           ; preds = %merge73
  br label %merge92, !dbg !398

merge92:                                          ; preds = %else91
  %p104 = load ptr, ptr %p, align 8, !dbg !398
  %v.i64105 = ptrtoint ptr %p104 to i64, !dbg !398
  %a.ptr106 = inttoptr i64 %v.i64105 to ptr, !dbg !398
  %call107 = call i64 @parser_advance(ptr %a.ptr106), !dbg !398
  %p108 = load ptr, ptr %p, align 8, !dbg !399
  %v.i64109 = ptrtoint ptr %p108 to i64, !dbg !399
  %a.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !399
  %call111 = call ptr @parse_value(ptr %a.ptr110), !dbg !399
  %r.i64112 = ptrtoint ptr %call111 to i64, !dbg !399
  %value = alloca i64, align 8, !dbg !399
  store i64 %r.i64112, ptr %value, align 8, !dbg !399
    #dbg_declare(ptr %value, !381, !DIExpression(), !400)
  %s.ptr113 = inttoptr i64 %r.i64112 to ptr, !dbg !399
  %field114 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr113, i32 0, i32 1, !dbg !399
  %ok115 = load i64, ptr %field114, align 8, !dbg !399
  %eq116 = icmp eq i64 %ok115, 0, !dbg !399
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !399
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !399
  br i1 %cond118, label %then119, label %else120, !dbg !399

then119:                                          ; preds = %merge92
  %p122 = load ptr, ptr %p, align 8, !dbg !399
  %v.i64123 = ptrtoint ptr %p122 to i64, !dbg !399
  %a.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !399
  call void @parser_leave_depth(ptr %a.ptr124), !dbg !399
  %call125 = call ptr @parsed_value_err(), !dbg !401
  %r.i64126 = ptrtoint ptr %call125 to i64, !dbg !401
  %ret.ptr127 = inttoptr i64 %r.i64126 to ptr, !dbg !401
  ret ptr %ret.ptr127, !dbg !401

else120:                                          ; preds = %merge92
  br label %merge121, !dbg !401

merge121:                                         ; preds = %else120
  %obj128 = load i64, ptr %obj, align 8, !dbg !401
  %s.ptr129 = inttoptr i64 %r.i6465 to ptr, !dbg !401
  %field130 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr129, i32 0, i32 0, !dbg !401
  %value131 = load i64, ptr %field130, align 8, !dbg !401
  %a.ptr132 = inttoptr i64 %obj128 to ptr, !dbg !401
  %a.ptr133 = inttoptr i64 %value131 to ptr, !dbg !401
  %call134 = call i1 @json_object_has(ptr %a.ptr132, ptr %a.ptr133), !dbg !401
  %p.i64135 = zext i1 %call134 to i64, !dbg !401
  %cond136 = trunc i64 %p.i64135 to i1, !dbg !401
  br i1 %cond136, label %then137, label %else138, !dbg !401

then137:                                          ; preds = %merge121
  %s.ptr140 = inttoptr i64 %r.i6465 to ptr, !dbg !402
  %field141 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr140, i32 0, i32 0, !dbg !402
  %value142 = load i64, ptr %field141, align 8, !dbg !402
  %a.ptr143 = inttoptr i64 %value142 to ptr, !dbg !402
  %call144 = call ptr @json_naive_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), ptr %a.ptr143), !dbg !402
  %r.i64145 = ptrtoint ptr %call144 to i64, !dbg !402
  %msg = alloca i64, align 8, !dbg !402
  store i64 %r.i64145, ptr %msg, align 8, !dbg !402
    #dbg_declare(ptr %msg, !382, !DIExpression(), !403)
  %p146 = load ptr, ptr %p, align 8, !dbg !402
  %v.i64147 = ptrtoint ptr %p146 to i64, !dbg !402
  %etag148 = call i64 @JsonErrorKind.DuplicateKey(), !dbg !402
  %a.ptr149 = inttoptr i64 %v.i64147 to ptr, !dbg !402
  %a.ptr150 = inttoptr i64 %etag148 to ptr, !dbg !402
  %a.ptr151 = inttoptr i64 %r.i64145 to ptr, !dbg !402
  call void @parser_fail(ptr %a.ptr149, ptr %a.ptr150, ptr %a.ptr151), !dbg !402
  %p152 = load ptr, ptr %p, align 8, !dbg !402
  %v.i64153 = ptrtoint ptr %p152 to i64, !dbg !402
  %a.ptr154 = inttoptr i64 %v.i64153 to ptr, !dbg !402
  call void @parser_leave_depth(ptr %a.ptr154), !dbg !402
  %call155 = call ptr @parsed_value_err(), !dbg !404
  %r.i64156 = ptrtoint ptr %call155 to i64, !dbg !404
  %ret.ptr157 = inttoptr i64 %r.i64156 to ptr, !dbg !404
  ret ptr %ret.ptr157, !dbg !404

else138:                                          ; preds = %merge121
  br label %merge139, !dbg !404

merge139:                                         ; preds = %else138
  %obj158 = load i64, ptr %obj, align 8, !dbg !404
  %s.ptr159 = inttoptr i64 %r.i6465 to ptr, !dbg !404
  %field160 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr159, i32 0, i32 0, !dbg !404
  %value161 = load i64, ptr %field160, align 8, !dbg !404
  %s.ptr162 = inttoptr i64 %r.i64112 to ptr, !dbg !404
  %field163 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr162, i32 0, i32 0, !dbg !404
  %value164 = load i64, ptr %field163, align 8, !dbg !404
  %a.ptr165 = inttoptr i64 %obj158 to ptr, !dbg !404
  %a.ptr166 = inttoptr i64 %value161 to ptr, !dbg !404
  %a.ptr167 = inttoptr i64 %value164 to ptr, !dbg !404
  call void @json_object_set(ptr %a.ptr165, ptr %a.ptr166, ptr %a.ptr167), !dbg !404
  %p168 = load ptr, ptr %p, align 8, !dbg !404
  %v.i64169 = ptrtoint ptr %p168 to i64, !dbg !404
  %a.ptr170 = inttoptr i64 %v.i64169 to ptr, !dbg !404
  call void @parser_skip_whitespace(ptr %a.ptr170), !dbg !404
  %p171 = load ptr, ptr %p, align 8, !dbg !405
  %v.i64172 = ptrtoint ptr %p171 to i64, !dbg !405
  %a.ptr173 = inttoptr i64 %v.i64172 to ptr, !dbg !405
  %call174 = call i64 @parser_peek(ptr %a.ptr173), !dbg !405
  %next = alloca i64, align 8, !dbg !405
  store i64 %call174, ptr %next, align 8, !dbg !405
    #dbg_declare(ptr %next, !383, !DIExpression(), !406)
  %eq175 = icmp eq i64 %call174, 125, !dbg !405
  %eq.i64176 = zext i1 %eq175 to i64, !dbg !405
  %cond177 = trunc i64 %eq.i64176 to i1, !dbg !405
  br i1 %cond177, label %then178, label %else179, !dbg !405

then178:                                          ; preds = %merge139
  %p181 = load ptr, ptr %p, align 8, !dbg !405
  %v.i64182 = ptrtoint ptr %p181 to i64, !dbg !405
  %a.ptr183 = inttoptr i64 %v.i64182 to ptr, !dbg !405
  %call184 = call i64 @parser_advance(ptr %a.ptr183), !dbg !405
  %p185 = load ptr, ptr %p, align 8, !dbg !407
  %v.i64186 = ptrtoint ptr %p185 to i64, !dbg !407
  %s.ptr187 = inttoptr i64 %v.i64186 to ptr, !dbg !407
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr187, i32 0, i32 9, !dbg !407
  %objects189 = load i64, ptr %field188, align 8, !dbg !407
  %call190 = call i64 @List.len(i64 %objects189), !dbg !407
  %id191 = alloca i64, align 8, !dbg !407
  store i64 %call190, ptr %id191, align 8, !dbg !407
    #dbg_declare(ptr %id191, !384, !DIExpression(), !408)
  %p192 = load ptr, ptr %p, align 8, !dbg !407
  %v.i64193 = ptrtoint ptr %p192 to i64, !dbg !407
  %s.ptr194 = inttoptr i64 %v.i64193 to ptr, !dbg !407
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 9, !dbg !407
  %objects196 = load i64, ptr %field195, align 8, !dbg !407
  %obj197 = load i64, ptr %obj, align 8, !dbg !407
  %call198 = call i64 @List.push(i64 %objects196, i64 %obj197), !dbg !407
  %p199 = load ptr, ptr %p, align 8, !dbg !407
  %v.i64200 = ptrtoint ptr %p199 to i64, !dbg !407
  %a.ptr201 = inttoptr i64 %v.i64200 to ptr, !dbg !407
  call void @parser_leave_depth(ptr %a.ptr201), !dbg !407
  %call202 = call i64 @jv_object(i64 %call190), !dbg !409
  %a.ptr203 = inttoptr i64 %call202 to ptr, !dbg !409
  %call204 = call ptr @parsed_value_ok(ptr %a.ptr203), !dbg !409
  %r.i64205 = ptrtoint ptr %call204 to i64, !dbg !409
  %ret.ptr206 = inttoptr i64 %r.i64205 to ptr, !dbg !409
  ret ptr %ret.ptr206, !dbg !409

else179:                                          ; preds = %merge139
  br label %merge180, !dbg !409

merge180:                                         ; preds = %else179
  %ne207 = icmp ne i64 %call174, 44, !dbg !409
  %ne.i64208 = zext i1 %ne207 to i64, !dbg !409
  %cond209 = trunc i64 %ne.i64208 to i1, !dbg !409
  br i1 %cond209, label %then210, label %else211, !dbg !409

then210:                                          ; preds = %merge180
  %p213 = load ptr, ptr %p, align 8, !dbg !409
  %v.i64214 = ptrtoint ptr %p213 to i64, !dbg !409
  %etag215 = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !409
  %a.ptr216 = inttoptr i64 %v.i64214 to ptr, !dbg !409
  %a.ptr217 = inttoptr i64 %etag215 to ptr, !dbg !409
  call void @parser_fail(ptr %a.ptr216, ptr %a.ptr217, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !409
  %p218 = load ptr, ptr %p, align 8, !dbg !409
  %v.i64219 = ptrtoint ptr %p218 to i64, !dbg !409
  %a.ptr220 = inttoptr i64 %v.i64219 to ptr, !dbg !409
  call void @parser_leave_depth(ptr %a.ptr220), !dbg !409
  %call221 = call ptr @parsed_value_err(), !dbg !410
  %r.i64222 = ptrtoint ptr %call221 to i64, !dbg !410
  %ret.ptr223 = inttoptr i64 %r.i64222 to ptr, !dbg !410
  ret ptr %ret.ptr223, !dbg !410

else211:                                          ; preds = %merge180
  br label %merge212, !dbg !410

merge212:                                         ; preds = %else211
  %p224 = load ptr, ptr %p, align 8, !dbg !410
  %v.i64225 = ptrtoint ptr %p224 to i64, !dbg !410
  %a.ptr226 = inttoptr i64 %v.i64225 to ptr, !dbg !410
  %call227 = call i64 @parser_advance(ptr %a.ptr226), !dbg !410
  %p228 = load ptr, ptr %p, align 8, !dbg !410
  %v.i64229 = ptrtoint ptr %p228 to i64, !dbg !410
  %a.ptr230 = inttoptr i64 %v.i64229 to ptr, !dbg !410
  call void @parser_skip_whitespace(ptr %a.ptr230), !dbg !410
  %p231 = load ptr, ptr %p, align 8, !dbg !410
  %v.i64232 = ptrtoint ptr %p231 to i64, !dbg !410
  %a.ptr233 = inttoptr i64 %v.i64232 to ptr, !dbg !410
  %call234 = call i64 @parser_peek(ptr %a.ptr233), !dbg !410
  %eq235 = icmp eq i64 %call234, 125, !dbg !410
  %eq.i64236 = zext i1 %eq235 to i64, !dbg !410
  %cond237 = trunc i64 %eq.i64236 to i1, !dbg !410
  br i1 %cond237, label %then238, label %else239, !dbg !410

then238:                                          ; preds = %merge212
  %p241 = load ptr, ptr %p, align 8, !dbg !410
  %v.i64242 = ptrtoint ptr %p241 to i64, !dbg !410
  %etag243 = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !410
  %a.ptr244 = inttoptr i64 %v.i64242 to ptr, !dbg !410
  %a.ptr245 = inttoptr i64 %etag243 to ptr, !dbg !410
  call void @parser_fail(ptr %a.ptr244, ptr %a.ptr245, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !410
  %p246 = load ptr, ptr %p, align 8, !dbg !410
  %v.i64247 = ptrtoint ptr %p246 to i64, !dbg !410
  %a.ptr248 = inttoptr i64 %v.i64247 to ptr, !dbg !410
  call void @parser_leave_depth(ptr %a.ptr248), !dbg !410
  %call249 = call ptr @parsed_value_err(), !dbg !392
  %r.i64250 = ptrtoint ptr %call249 to i64, !dbg !392
  %ret.ptr251 = inttoptr i64 %r.i64250 to ptr, !dbg !392
  ret ptr %ret.ptr251, !dbg !392

else239:                                          ; preds = %merge212
  br label %merge240, !dbg !392

merge240:                                         ; preds = %else239
  br label %while.cond, !dbg !392
}

define internal ptr @parse_array(ptr %0) !dbg !355 {
entry:
  %p = alloca ptr, align 8, !dbg !393
  store ptr %0, ptr %p, align 8, !dbg !393
  %p1 = load ptr, ptr %p, align 8, !dbg !393
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !393
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !393
  %call = call i1 @parser_enter_depth(ptr %a.ptr), !dbg !393
  %p.i64 = zext i1 %call to i64, !dbg !393
  %eq = icmp eq i64 %p.i64, 0, !dbg !393
  %eq.i64 = zext i1 %eq to i64, !dbg !393
  %cond = trunc i64 %eq.i64 to i1, !dbg !393
  br i1 %cond, label %then, label %else, !dbg !393

then:                                             ; preds = %entry
  %call2 = call ptr @parsed_value_err(), !dbg !411
  %r.i64 = ptrtoint ptr %call2 to i64, !dbg !411
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !411
  ret ptr %ret.ptr, !dbg !411

else:                                             ; preds = %entry
  br label %merge, !dbg !411

merge:                                            ; preds = %else
  %p3 = load ptr, ptr %p, align 8, !dbg !411
  %v.i644 = ptrtoint ptr %p3 to i64, !dbg !411
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !411
  %call6 = call i64 @parser_advance(ptr %a.ptr5), !dbg !411
  %arr = alloca i64, align 8, !dbg !412
  %call7 = call i64 @json_array_new(), !dbg !412
  store i64 %call7, ptr %arr, align 8, !dbg !412
    #dbg_declare(ptr %arr, !357, !DIExpression(), !413)
  %p8 = load ptr, ptr %p, align 8, !dbg !412
  %v.i649 = ptrtoint ptr %p8 to i64, !dbg !412
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !412
  call void @parser_skip_whitespace(ptr %a.ptr10), !dbg !412
  %p11 = load ptr, ptr %p, align 8, !dbg !412
  %v.i6412 = ptrtoint ptr %p11 to i64, !dbg !412
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !412
  %call14 = call i64 @parser_peek(ptr %a.ptr13), !dbg !412
  %eq15 = icmp eq i64 %call14, 93, !dbg !412
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !412
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !412
  br i1 %cond17, label %then18, label %else19, !dbg !412

then18:                                           ; preds = %merge
  %p21 = load ptr, ptr %p, align 8, !dbg !412
  %v.i6422 = ptrtoint ptr %p21 to i64, !dbg !412
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !412
  %call24 = call i64 @parser_advance(ptr %a.ptr23), !dbg !412
  %p25 = load ptr, ptr %p, align 8, !dbg !414
  %v.i6426 = ptrtoint ptr %p25 to i64, !dbg !414
  %s.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !414
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !414
  %arrays = load i64, ptr %field, align 8, !dbg !414
  %call27 = call i64 @List.len(i64 %arrays), !dbg !414
  %id = alloca i64, align 8, !dbg !414
  store i64 %call27, ptr %id, align 8, !dbg !414
    #dbg_declare(ptr %id, !358, !DIExpression(), !415)
  %p28 = load ptr, ptr %p, align 8, !dbg !414
  %v.i6429 = ptrtoint ptr %p28 to i64, !dbg !414
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !414
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 10, !dbg !414
  %arrays32 = load i64, ptr %field31, align 8, !dbg !414
  %arr33 = load i64, ptr %arr, align 8, !dbg !414
  %call34 = call i64 @List.push(i64 %arrays32, i64 %arr33), !dbg !414
  %p35 = load ptr, ptr %p, align 8, !dbg !414
  %v.i6436 = ptrtoint ptr %p35 to i64, !dbg !414
  %a.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !414
  call void @parser_leave_depth(ptr %a.ptr37), !dbg !414
  %call38 = call i64 @jv_array(i64 %call27), !dbg !416
  %a.ptr39 = inttoptr i64 %call38 to ptr, !dbg !416
  %call40 = call ptr @parsed_value_ok(ptr %a.ptr39), !dbg !416
  %r.i6441 = ptrtoint ptr %call40 to i64, !dbg !416
  %ret.ptr42 = inttoptr i64 %r.i6441 to ptr, !dbg !416
  ret ptr %ret.ptr42, !dbg !416

else19:                                           ; preds = %merge
  br label %merge20, !dbg !416

merge20:                                          ; preds = %else19
  br label %while.cond, !dbg !417

while.cond:                                       ; preds = %merge137, %merge20
  br i1 true, label %while.body, label %while.end, !dbg !417

while.body:                                       ; preds = %while.cond
  %p43 = load ptr, ptr %p, align 8, !dbg !418
  %v.i6444 = ptrtoint ptr %p43 to i64, !dbg !418
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !418
  %call46 = call ptr @parse_value(ptr %a.ptr45), !dbg !418
  %r.i6447 = ptrtoint ptr %call46 to i64, !dbg !418
  %value = alloca i64, align 8, !dbg !418
  store i64 %r.i6447, ptr %value, align 8, !dbg !418
    #dbg_declare(ptr %value, !359, !DIExpression(), !419)
  %s.ptr48 = inttoptr i64 %r.i6447 to ptr, !dbg !418
  %field49 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr48, i32 0, i32 1, !dbg !418
  %ok = load i64, ptr %field49, align 8, !dbg !418
  %eq50 = icmp eq i64 %ok, 0, !dbg !418
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !418
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !418
  br i1 %cond52, label %then53, label %else54, !dbg !418

while.end:                                        ; preds = %while.cond
  %p149 = load ptr, ptr %p, align 8, !dbg !420
  %v.i64150 = ptrtoint ptr %p149 to i64, !dbg !420
  %a.ptr151 = inttoptr i64 %v.i64150 to ptr, !dbg !420
  call void @parser_leave_depth(ptr %a.ptr151), !dbg !420
  %call152 = call ptr @parsed_value_err(), !dbg !354
  %r.i64153 = ptrtoint ptr %call152 to i64, !dbg !354
  %ret.ptr154 = inttoptr i64 %r.i64153 to ptr, !dbg !354
  ret ptr %ret.ptr154, !dbg !354

then53:                                           ; preds = %while.body
  %p56 = load ptr, ptr %p, align 8, !dbg !418
  %v.i6457 = ptrtoint ptr %p56 to i64, !dbg !418
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !418
  call void @parser_leave_depth(ptr %a.ptr58), !dbg !418
  %call59 = call ptr @parsed_value_err(), !dbg !421
  %r.i6460 = ptrtoint ptr %call59 to i64, !dbg !421
  %ret.ptr61 = inttoptr i64 %r.i6460 to ptr, !dbg !421
  ret ptr %ret.ptr61, !dbg !421

else54:                                           ; preds = %while.body
  br label %merge55, !dbg !421

merge55:                                          ; preds = %else54
  %arr62 = load i64, ptr %arr, align 8, !dbg !421
  %s.ptr63 = inttoptr i64 %r.i6447 to ptr, !dbg !421
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr63, i32 0, i32 0, !dbg !421
  %value65 = load i64, ptr %field64, align 8, !dbg !421
  %a.ptr66 = inttoptr i64 %arr62 to ptr, !dbg !421
  %a.ptr67 = inttoptr i64 %value65 to ptr, !dbg !421
  call void @json_array_push(ptr %a.ptr66, ptr %a.ptr67), !dbg !421
  %p68 = load ptr, ptr %p, align 8, !dbg !421
  %v.i6469 = ptrtoint ptr %p68 to i64, !dbg !421
  %a.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !421
  call void @parser_skip_whitespace(ptr %a.ptr70), !dbg !421
  %p71 = load ptr, ptr %p, align 8, !dbg !422
  %v.i6472 = ptrtoint ptr %p71 to i64, !dbg !422
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !422
  %call74 = call i64 @parser_peek(ptr %a.ptr73), !dbg !422
  %next = alloca i64, align 8, !dbg !422
  store i64 %call74, ptr %next, align 8, !dbg !422
    #dbg_declare(ptr %next, !360, !DIExpression(), !423)
  %eq75 = icmp eq i64 %call74, 93, !dbg !422
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !422
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !422
  br i1 %cond77, label %then78, label %else79, !dbg !422

then78:                                           ; preds = %merge55
  %p81 = load ptr, ptr %p, align 8, !dbg !422
  %v.i6482 = ptrtoint ptr %p81 to i64, !dbg !422
  %a.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !422
  %call84 = call i64 @parser_advance(ptr %a.ptr83), !dbg !422
  %p85 = load ptr, ptr %p, align 8, !dbg !424
  %v.i6486 = ptrtoint ptr %p85 to i64, !dbg !424
  %s.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !424
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 10, !dbg !424
  %arrays89 = load i64, ptr %field88, align 8, !dbg !424
  %call90 = call i64 @List.len(i64 %arrays89), !dbg !424
  %id91 = alloca i64, align 8, !dbg !424
  store i64 %call90, ptr %id91, align 8, !dbg !424
    #dbg_declare(ptr %id91, !361, !DIExpression(), !425)
  %p92 = load ptr, ptr %p, align 8, !dbg !424
  %v.i6493 = ptrtoint ptr %p92 to i64, !dbg !424
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !424
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 10, !dbg !424
  %arrays96 = load i64, ptr %field95, align 8, !dbg !424
  %arr97 = load i64, ptr %arr, align 8, !dbg !424
  %call98 = call i64 @List.push(i64 %arrays96, i64 %arr97), !dbg !424
  %p99 = load ptr, ptr %p, align 8, !dbg !424
  %v.i64100 = ptrtoint ptr %p99 to i64, !dbg !424
  %a.ptr101 = inttoptr i64 %v.i64100 to ptr, !dbg !424
  call void @parser_leave_depth(ptr %a.ptr101), !dbg !424
  %call102 = call i64 @jv_array(i64 %call90), !dbg !426
  %a.ptr103 = inttoptr i64 %call102 to ptr, !dbg !426
  %call104 = call ptr @parsed_value_ok(ptr %a.ptr103), !dbg !426
  %r.i64105 = ptrtoint ptr %call104 to i64, !dbg !426
  %ret.ptr106 = inttoptr i64 %r.i64105 to ptr, !dbg !426
  ret ptr %ret.ptr106, !dbg !426

else79:                                           ; preds = %merge55
  br label %merge80, !dbg !426

merge80:                                          ; preds = %else79
  %ne = icmp ne i64 %call74, 44, !dbg !426
  %ne.i64 = zext i1 %ne to i64, !dbg !426
  %cond107 = trunc i64 %ne.i64 to i1, !dbg !426
  br i1 %cond107, label %then108, label %else109, !dbg !426

then108:                                          ; preds = %merge80
  %p111 = load ptr, ptr %p, align 8, !dbg !426
  %v.i64112 = ptrtoint ptr %p111 to i64, !dbg !426
  %etag = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !426
  %a.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !426
  %a.ptr114 = inttoptr i64 %etag to ptr, !dbg !426
  call void @parser_fail(ptr %a.ptr113, ptr %a.ptr114, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !426
  %p115 = load ptr, ptr %p, align 8, !dbg !426
  %v.i64116 = ptrtoint ptr %p115 to i64, !dbg !426
  %a.ptr117 = inttoptr i64 %v.i64116 to ptr, !dbg !426
  call void @parser_leave_depth(ptr %a.ptr117), !dbg !426
  %call118 = call ptr @parsed_value_err(), !dbg !427
  %r.i64119 = ptrtoint ptr %call118 to i64, !dbg !427
  %ret.ptr120 = inttoptr i64 %r.i64119 to ptr, !dbg !427
  ret ptr %ret.ptr120, !dbg !427

else109:                                          ; preds = %merge80
  br label %merge110, !dbg !427

merge110:                                         ; preds = %else109
  %p121 = load ptr, ptr %p, align 8, !dbg !427
  %v.i64122 = ptrtoint ptr %p121 to i64, !dbg !427
  %a.ptr123 = inttoptr i64 %v.i64122 to ptr, !dbg !427
  %call124 = call i64 @parser_advance(ptr %a.ptr123), !dbg !427
  %p125 = load ptr, ptr %p, align 8, !dbg !427
  %v.i64126 = ptrtoint ptr %p125 to i64, !dbg !427
  %a.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !427
  call void @parser_skip_whitespace(ptr %a.ptr127), !dbg !427
  %p128 = load ptr, ptr %p, align 8, !dbg !427
  %v.i64129 = ptrtoint ptr %p128 to i64, !dbg !427
  %a.ptr130 = inttoptr i64 %v.i64129 to ptr, !dbg !427
  %call131 = call i64 @parser_peek(ptr %a.ptr130), !dbg !427
  %eq132 = icmp eq i64 %call131, 93, !dbg !427
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !427
  %cond134 = trunc i64 %eq.i64133 to i1, !dbg !427
  br i1 %cond134, label %then135, label %else136, !dbg !427

then135:                                          ; preds = %merge110
  %p138 = load ptr, ptr %p, align 8, !dbg !427
  %v.i64139 = ptrtoint ptr %p138 to i64, !dbg !427
  %etag140 = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !427
  %a.ptr141 = inttoptr i64 %v.i64139 to ptr, !dbg !427
  %a.ptr142 = inttoptr i64 %etag140 to ptr, !dbg !427
  call void @parser_fail(ptr %a.ptr141, ptr %a.ptr142, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !427
  %p143 = load ptr, ptr %p, align 8, !dbg !427
  %v.i64144 = ptrtoint ptr %p143 to i64, !dbg !427
  %a.ptr145 = inttoptr i64 %v.i64144 to ptr, !dbg !427
  call void @parser_leave_depth(ptr %a.ptr145), !dbg !427
  %call146 = call ptr @parsed_value_err(), !dbg !420
  %r.i64147 = ptrtoint ptr %call146 to i64, !dbg !420
  %ret.ptr148 = inttoptr i64 %r.i64147 to ptr, !dbg !420
  ret ptr %ret.ptr148, !dbg !420

else136:                                          ; preds = %merge110
  br label %merge137, !dbg !420

merge137:                                         ; preds = %else136
  br label %while.cond, !dbg !420
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @JsonErrorKind.DuplicateKey()

define ptr @json_parse(ptr %0) !dbg !428 {
entry:
  %input = alloca ptr, align 8, !dbg !375
  store ptr %0, ptr %input, align 8, !dbg !375
  %p = alloca ptr, align 8, !dbg !432
  %input1 = load ptr, ptr %input, align 8, !dbg !432
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !432
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !432
  %call = call ptr @parser_new(ptr %a.ptr), !dbg !432
  %r.i64 = ptrtoint ptr %call to i64, !dbg !432
  store i64 %r.i64, ptr %p, align 8, !dbg !432
    #dbg_declare(ptr %p, !430, !DIExpression(), !433)
  %p2 = load ptr, ptr %p, align 8, !dbg !434
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !434
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !434
  %call5 = call ptr @parse_value(ptr %a.ptr4), !dbg !434
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !434
  %parsed = alloca i64, align 8, !dbg !434
  store i64 %r.i646, ptr %parsed, align 8, !dbg !434
    #dbg_declare(ptr %parsed, !431, !DIExpression(), !435)
  %s.ptr = inttoptr i64 %r.i646 to ptr, !dbg !434
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !434
  %ok = load i64, ptr %field, align 8, !dbg !434
  %eq = icmp eq i64 %ok, 0, !dbg !434
  %eq.i64 = zext i1 %eq to i64, !dbg !434
  %cond = trunc i64 %eq.i64 to i1, !dbg !434
  br i1 %cond, label %then, label %else, !dbg !434

then:                                             ; preds = %entry
  %p7 = load ptr, ptr %p, align 8, !dbg !436
  %v.i648 = ptrtoint ptr %p7 to i64, !dbg !436
  %call9 = call i64 @jv_null(), !dbg !436
  %a.ptr10 = inttoptr i64 %v.i648 to ptr, !dbg !436
  %a.ptr11 = inttoptr i64 %call9 to ptr, !dbg !436
  %call12 = call ptr @parser_result(ptr %a.ptr10, ptr %a.ptr11), !dbg !436
  %r.i6413 = ptrtoint ptr %call12 to i64, !dbg !436
  %ret.ptr = inttoptr i64 %r.i6413 to ptr, !dbg !436
  ret ptr %ret.ptr, !dbg !436

else:                                             ; preds = %entry
  br label %merge, !dbg !436

merge:                                            ; preds = %else
  %p14 = load ptr, ptr %p, align 8, !dbg !436
  %v.i6415 = ptrtoint ptr %p14 to i64, !dbg !436
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !436
  call void @parser_skip_whitespace(ptr %a.ptr16), !dbg !436
  %p17 = load ptr, ptr %p, align 8, !dbg !436
  %v.i6418 = ptrtoint ptr %p17 to i64, !dbg !436
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !436
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 7, !dbg !436
  %has_error = load i64, ptr %field20, align 8, !dbg !436
  %eq21 = icmp eq i64 %has_error, 0, !dbg !436
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !436
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !436
  br i1 %cond23, label %then24, label %else25, !dbg !436

then24:                                           ; preds = %merge
  %p27 = load ptr, ptr %p, align 8, !dbg !436
  %v.i6428 = ptrtoint ptr %p27 to i64, !dbg !436
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !436
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !436
  %pos = load i64, ptr %field30, align 8, !dbg !436
  %p31 = load ptr, ptr %p, align 8, !dbg !436
  %v.i6432 = ptrtoint ptr %p31 to i64, !dbg !436
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !436
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !436
  %input_len = load i64, ptr %field34, align 8, !dbg !436
  %ne = icmp ne i64 %pos, %input_len, !dbg !436
  %ne.i64 = zext i1 %ne to i64, !dbg !436
  %cond35 = trunc i64 %ne.i64 to i1, !dbg !436
  br i1 %cond35, label %then36, label %else37, !dbg !436

else25:                                           ; preds = %merge
  br label %merge26, !dbg !436

merge26:                                          ; preds = %else25, %merge38
  %ifval43 = phi i64 [ %ifval, %merge38 ], [ 0, %else25 ], !dbg !436
  %p44 = load ptr, ptr %p, align 8, !dbg !437
  %v.i6445 = ptrtoint ptr %p44 to i64, !dbg !437
  %s.ptr46 = inttoptr i64 %r.i646 to ptr, !dbg !437
  %field47 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !437
  %value = load i64, ptr %field47, align 8, !dbg !437
  %a.ptr48 = inttoptr i64 %v.i6445 to ptr, !dbg !437
  %a.ptr49 = inttoptr i64 %value to ptr, !dbg !437
  %call50 = call ptr @parser_result(ptr %a.ptr48, ptr %a.ptr49), !dbg !437
  %r.i6451 = ptrtoint ptr %call50 to i64, !dbg !437
  %ret.ptr52 = inttoptr i64 %r.i6451 to ptr, !dbg !437
  ret ptr %ret.ptr52, !dbg !437

then36:                                           ; preds = %then24
  %p39 = load ptr, ptr %p, align 8, !dbg !436
  %v.i6440 = ptrtoint ptr %p39 to i64, !dbg !436
  %etag = call i64 @JsonErrorKind.UnexpectedToken(), !dbg !436
  %a.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !436
  %a.ptr42 = inttoptr i64 %etag to ptr, !dbg !436
  call void @parser_fail(ptr %a.ptr41, ptr %a.ptr42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !436
  br label %merge38, !dbg !436

else37:                                           ; preds = %then24
  br label %merge38, !dbg !436

merge38:                                          ; preds = %else37, %then36
  %ifval = phi i64 [ 0, %then36 ], [ 0, %else37 ], !dbg !436
  br label %merge26, !dbg !436
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/json/json_naive.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_naive_scat", linkageName: "json_naive_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 60, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "json_naive_i64_to_str", linkageName: "json_naive_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13}
!8 = !DILocalVariable(name: "n", scope: !6, file: !1, line: 64, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "digits", scope: !6, file: !1, line: 66, type: !9)
!11 = !DILocalVariable(name: "buf", scope: !6, file: !1, line: 67, type: !9)
!12 = !DILocalVariable(name: "d", scope: !6, file: !1, line: 69, type: !9)
!13 = !DILocalVariable(name: "ch", scope: !6, file: !1, line: 70, type: !9)
!14 = !DILocation(line: 63, column: 19, scope: !6)
!15 = !DILocation(line: 64, column: 5, scope: !6)
!16 = !DILocation(line: 64, scope: !6)
!17 = !DILocation(line: 65, column: 18, scope: !6)
!18 = !DILocation(line: 66, column: 5, scope: !6)
!19 = !DILocation(line: 66, scope: !6)
!20 = !DILocation(line: 67, column: 5, scope: !6)
!21 = !DILocation(line: 67, scope: !6)
!22 = !DILocation(line: 68, column: 5, scope: !6)
!23 = !DILocation(line: 69, column: 9, scope: !6)
!24 = !DILocation(line: 69, scope: !6)
!25 = !DILocation(line: 70, column: 9, scope: !6)
!26 = !DILocation(line: 70, scope: !6)
!27 = !DILocation(line: 71, column: 13, scope: !6)
!28 = !DILocation(line: 72, column: 11, scope: !6)
!29 = !DILocation(line: 75, column: 9, scope: !6)
!30 = !DILocation(line: 77, column: 5, scope: !6)
!31 = distinct !DISubprogram(name: "json_naive_default_error", linkageName: "json_naive_default_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 80, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "parsed_value_ok", linkageName: "parsed_value_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 83, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "parsed_value_err", linkageName: "parsed_value_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 86, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "parsed_string_ok", linkageName: "parsed_string_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 89, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "parsed_string_err", linkageName: "parsed_string_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 92, column: 5, scope: !39)
!41 = distinct !DISubprogram(name: "parsed_int_ok", linkageName: "parsed_int_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 95, column: 5, scope: !41)
!43 = distinct !DISubprogram(name: "parsed_int_err", linkageName: "parsed_int_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 98, column: 5, scope: !43)
!45 = distinct !DISubprogram(name: "parser_new", linkageName: "parser_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 101, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "parser_result", linkageName: "parser_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 116, column: 5, scope: !47)
!49 = distinct !DISubprogram(name: "parser_fail_at", linkageName: "parser_fail_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 125, column: 22, scope: !49)
!51 = !DILocation(line: 126, column: 17, scope: !49)
!52 = !DILocation(line: 127, column: 13, scope: !49)
!53 = distinct !DISubprogram(name: "parser_fail", linkageName: "parser_fail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = distinct !DISubprogram(name: "parser_is_whitespace", linkageName: "parser_is_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 133, column: 19, scope: !54)
!56 = !DILocation(line: 134, column: 18, scope: !54)
!57 = !DILocation(line: 135, column: 19, scope: !54)
!58 = !DILocation(line: 136, column: 19, scope: !54)
!59 = !DILocation(line: 137, column: 5, scope: !54)
!60 = distinct !DISubprogram(name: "parser_is_digit", linkageName: "parser_is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 141, column: 23, scope: !60)
!62 = !DILocation(line: 143, column: 5, scope: !60)
!63 = distinct !DISubprogram(name: "parser_is_hex_digit", linkageName: "parser_is_hex_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 146, column: 30, scope: !63)
!65 = !DILocation(line: 148, column: 23, scope: !63)
!66 = !DILocation(line: 151, column: 24, scope: !63)
!67 = !DILocation(line: 153, column: 5, scope: !63)
!68 = distinct !DISubprogram(name: "parser_hex_value", linkageName: "parser_hex_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 157, column: 23, scope: !68)
!70 = !DILocation(line: 160, column: 23, scope: !68)
!71 = !DILocation(line: 163, column: 24, scope: !68)
!72 = !DILocation(line: 165, column: 5, scope: !68)
!73 = distinct !DISubprogram(name: "parser_peek", linkageName: "parser_peek", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 168, column: 31, scope: !73)
!75 = !DILocation(line: 169, column: 5, scope: !73)
!76 = distinct !DISubprogram(name: "parser_advance", linkageName: "parser_advance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78}
!78 = !DILocalVariable(name: "ch", scope: !76, file: !1, line: 173, type: !9)
!79 = !DILocation(line: 172, column: 31, scope: !76)
!80 = !DILocation(line: 173, column: 5, scope: !76)
!81 = !DILocation(line: 173, scope: !76)
!82 = !DILocation(line: 174, column: 11, scope: !76)
!83 = !DILocation(line: 175, column: 13, scope: !76)
!84 = !DILocation(line: 178, column: 9, scope: !76)
!85 = !DILocation(line: 181, column: 16, scope: !76)
!86 = !DILocation(line: 182, column: 18, scope: !76)
!87 = !DILocation(line: 184, column: 18, scope: !76)
!88 = !DILocation(line: 186, column: 5, scope: !76)
!89 = distinct !DISubprogram(name: "parser_skip_whitespace", linkageName: "parser_skip_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91}
!91 = !DILocalVariable(name: "ch", scope: !89, file: !1, line: 190, type: !9)
!92 = !DILocation(line: 189, column: 5, scope: !89)
!93 = !DILocation(line: 190, column: 9, scope: !89)
!94 = !DILocation(line: 190, scope: !89)
!95 = !DILocation(line: 193, column: 26, scope: !89)
!96 = !DILocation(line: 191, column: 48, scope: !89)
!97 = distinct !DISubprogram(name: "parser_match_text", linkageName: "parser_match_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100}
!99 = !DILocalVariable(name: "n", scope: !97, file: !1, line: 197, type: !9)
!100 = !DILocalVariable(name: "i", scope: !97, file: !1, line: 200, type: !9)
!101 = !DILocation(line: 197, column: 5, scope: !97)
!102 = !DILocation(line: 197, scope: !97)
!103 = !DILocation(line: 198, column: 34, scope: !97)
!104 = !DILocation(line: 199, column: 50, scope: !97)
!105 = !DILocation(line: 200, column: 5, scope: !97)
!106 = !DILocation(line: 200, scope: !97)
!107 = !DILocation(line: 201, column: 5, scope: !97)
!108 = !DILocation(line: 203, column: 11, scope: !97)
!109 = !DILocation(line: 205, column: 5, scope: !97)
!110 = distinct !DISubprogram(name: "parser_ascii_char", linkageName: "parser_ascii_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112, !113, !114}
!112 = !DILocalVariable(name: "digits", scope: !110, file: !1, line: 210, type: !9)
!113 = !DILocalVariable(name: "upper", scope: !110, file: !1, line: 216, type: !9)
!114 = !DILocalVariable(name: "lower", scope: !110, file: !1, line: 222, type: !9)
!115 = !DILocation(line: 211, column: 13, scope: !110)
!116 = !DILocation(line: 210, column: 13, scope: !110)
!117 = !DILocation(line: 210, scope: !110)
!118 = !DILocation(line: 217, column: 13, scope: !110)
!119 = !DILocation(line: 216, column: 13, scope: !110)
!120 = !DILocation(line: 216, scope: !110)
!121 = !DILocation(line: 223, column: 13, scope: !110)
!122 = !DILocation(line: 222, column: 13, scope: !110)
!123 = !DILocation(line: 222, scope: !110)
!124 = !DILocation(line: 226, column: 21, scope: !110)
!125 = !DILocation(line: 227, column: 21, scope: !110)
!126 = !DILocation(line: 228, column: 21, scope: !110)
!127 = !DILocation(line: 229, column: 21, scope: !110)
!128 = !DILocation(line: 230, column: 21, scope: !110)
!129 = !DILocation(line: 231, column: 21, scope: !110)
!130 = !DILocation(line: 232, column: 21, scope: !110)
!131 = !DILocation(line: 233, column: 21, scope: !110)
!132 = !DILocation(line: 234, column: 21, scope: !110)
!133 = !DILocation(line: 235, column: 21, scope: !110)
!134 = !DILocation(line: 236, column: 21, scope: !110)
!135 = !DILocation(line: 237, column: 21, scope: !110)
!136 = !DILocation(line: 238, column: 21, scope: !110)
!137 = !DILocation(line: 239, column: 21, scope: !110)
!138 = !DILocation(line: 240, column: 21, scope: !110)
!139 = !DILocation(line: 241, column: 21, scope: !110)
!140 = !DILocation(line: 242, column: 21, scope: !110)
!141 = !DILocation(line: 243, column: 21, scope: !110)
!142 = !DILocation(line: 244, column: 21, scope: !110)
!143 = !DILocation(line: 245, column: 21, scope: !110)
!144 = !DILocation(line: 246, column: 21, scope: !110)
!145 = !DILocation(line: 247, column: 21, scope: !110)
!146 = !DILocation(line: 248, column: 21, scope: !110)
!147 = !DILocation(line: 249, column: 21, scope: !110)
!148 = !DILocation(line: 250, column: 21, scope: !110)
!149 = !DILocation(line: 251, column: 21, scope: !110)
!150 = !DILocation(line: 252, column: 21, scope: !110)
!151 = !DILocation(line: 253, column: 21, scope: !110)
!152 = !DILocation(line: 254, column: 21, scope: !110)
!153 = !DILocation(line: 255, column: 22, scope: !110)
!154 = !DILocation(line: 256, column: 22, scope: !110)
!155 = !DILocation(line: 257, column: 22, scope: !110)
!156 = !DILocation(line: 258, column: 22, scope: !110)
!157 = !DILocation(line: 259, column: 5, scope: !110)
!158 = distinct !DISubprogram(name: "parser_enter_depth", linkageName: "parser_enter_depth", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 264, column: 9, scope: !158)
!160 = !DILocation(line: 266, column: 13, scope: !158)
!161 = !DILocation(line: 267, column: 5, scope: !158)
!162 = distinct !DISubprogram(name: "parser_leave_depth", linkageName: "parser_leave_depth", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!163 = !DILocation(line: 271, column: 17, scope: !162)
!164 = distinct !DISubprogram(name: "parse_hex_quad", linkageName: "parse_hex_quad", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167, !168}
!166 = !DILocalVariable(name: "value", scope: !164, file: !1, line: 275, type: !9)
!167 = !DILocalVariable(name: "i", scope: !164, file: !1, line: 276, type: !9)
!168 = !DILocalVariable(name: "ch", scope: !164, file: !1, line: 278, type: !9)
!169 = !DILocation(line: 275, column: 5, scope: !164)
!170 = !DILocation(line: 275, scope: !164)
!171 = !DILocation(line: 276, column: 5, scope: !164)
!172 = !DILocation(line: 276, scope: !164)
!173 = !DILocation(line: 277, column: 5, scope: !164)
!174 = !DILocation(line: 278, column: 9, scope: !164)
!175 = !DILocation(line: 278, scope: !164)
!176 = !DILocation(line: 292, column: 5, scope: !164)
!177 = !DILocation(line: 281, column: 13, scope: !164)
!178 = !DILocation(line: 285, column: 13, scope: !164)
!179 = !DILocation(line: 287, column: 15, scope: !164)
!180 = !DILocation(line: 289, column: 26, scope: !164)
!181 = !DILocation(line: 290, column: 11, scope: !164)
!182 = distinct !DISubprogram(name: "parse_unicode_escape", linkageName: "parse_unicode_escape", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !183)
!183 = !{!184, !185, !186}
!184 = !DILocalVariable(name: "first", scope: !182, file: !1, line: 295, type: !9)
!185 = !DILocalVariable(name: "code", scope: !182, file: !1, line: 297, type: !9)
!186 = !DILocalVariable(name: "second", scope: !182, file: !1, line: 310, type: !9)
!187 = !DILocation(line: 295, column: 5, scope: !182)
!188 = !DILocation(line: 295, scope: !182)
!189 = !DILocation(line: 296, column: 28, scope: !182)
!190 = !DILocation(line: 297, column: 5, scope: !182)
!191 = !DILocation(line: 297, scope: !182)
!192 = !DILocation(line: 320, column: 18, scope: !182)
!193 = !DILocation(line: 302, column: 17, scope: !182)
!194 = !DILocation(line: 307, column: 17, scope: !182)
!195 = !DILocation(line: 310, column: 13, scope: !182)
!196 = !DILocation(line: 310, scope: !182)
!197 = !DILocation(line: 311, column: 37, scope: !182)
!198 = !DILocation(line: 314, column: 17, scope: !182)
!199 = !DILocation(line: 318, column: 17, scope: !182)
!200 = !DILocation(line: 326, column: 13, scope: !182)
!201 = !DILocation(line: 329, column: 20, scope: !182)
!202 = !DILocation(line: 330, column: 20, scope: !182)
!203 = !DILocation(line: 331, column: 21, scope: !182)
!204 = !DILocation(line: 332, column: 21, scope: !182)
!205 = !DILocation(line: 333, column: 21, scope: !182)
!206 = !DILocation(line: 334, column: 21, scope: !182)
!207 = !DILocation(line: 335, column: 21, scope: !182)
!208 = !DILocation(line: 336, column: 21, scope: !182)
!209 = !DILocation(line: 339, column: 9, scope: !182)
!210 = !DILocation(line: 342, column: 9, scope: !182)
!211 = !DILocation(line: 346, column: 5, scope: !182)
!212 = distinct !DISubprogram(name: "parse_string_raw", linkageName: "parse_string_raw", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214, !215, !216, !217}
!214 = !DILocalVariable(name: "result", scope: !212, file: !1, line: 354, type: !9)
!215 = !DILocalVariable(name: "ch", scope: !212, file: !1, line: 356, type: !9)
!216 = !DILocalVariable(name: "esc", scope: !212, file: !1, line: 367, type: !9)
!217 = !DILocalVariable(name: "decoded", scope: !212, file: !1, line: 398, type: !9)
!218 = !DILocation(line: 351, column: 9, scope: !212)
!219 = !DILocation(line: 354, column: 5, scope: !212)
!220 = !DILocation(line: 354, scope: !212)
!221 = !DILocation(line: 355, column: 5, scope: !212)
!222 = !DILocation(line: 356, column: 9, scope: !212)
!223 = !DILocation(line: 356, scope: !212)
!224 = !DILocation(line: 415, column: 5, scope: !212)
!225 = !DILocation(line: 359, column: 13, scope: !212)
!226 = !DILocation(line: 363, column: 13, scope: !212)
!227 = !DILocation(line: 367, column: 13, scope: !212)
!228 = !DILocation(line: 367, scope: !212)
!229 = !DILocation(line: 403, column: 17, scope: !212)
!230 = !DILocation(line: 410, column: 20, scope: !212)
!231 = !DILocation(line: 370, column: 17, scope: !212)
!232 = !DILocation(line: 373, column: 24, scope: !212)
!233 = !DILocation(line: 376, column: 24, scope: !212)
!234 = !DILocation(line: 379, column: 24, scope: !212)
!235 = !DILocation(line: 382, column: 24, scope: !212)
!236 = !DILocation(line: 385, column: 24, scope: !212)
!237 = !DILocation(line: 388, column: 24, scope: !212)
!238 = !DILocation(line: 391, column: 24, scope: !212)
!239 = !DILocation(line: 394, column: 24, scope: !212)
!240 = !DILocation(line: 398, column: 17, scope: !212)
!241 = !DILocation(line: 398, scope: !212)
!242 = !DILocation(line: 400, column: 24, scope: !212)
!243 = !DILocation(line: 399, column: 42, scope: !212)
!244 = !DILocation(line: 408, column: 17, scope: !212)
!245 = !DILocation(line: 413, column: 26, scope: !212)
!246 = distinct !DISubprogram(name: "parse_string", linkageName: "parse_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !247)
!247 = !{!248}
!248 = !DILocalVariable(name: "parsed", scope: !246, file: !1, line: 418, type: !9)
!249 = !DILocation(line: 418, column: 5, scope: !246)
!250 = !DILocation(line: 418, scope: !246)
!251 = !DILocation(line: 419, column: 29, scope: !246)
!252 = !DILocation(line: 420, column: 5, scope: !246)
!253 = distinct !DISubprogram(name: "parse_number", linkageName: "parse_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !254)
!254 = !{!255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271}
!255 = !DILocalVariable(name: "negative", scope: !253, file: !1, line: 423, type: !9)
!256 = !DILocalVariable(name: "first", scope: !253, file: !1, line: 429, type: !9)
!257 = !DILocalVariable(name: "int_value", scope: !253, file: !1, line: 439, type: !9)
!258 = !DILocalVariable(name: "int_part", scope: !253, file: !1, line: 440, type: !9)
!259 = !DILocalVariable(name: "int_digits", scope: !253, file: !1, line: 448, type: !9)
!260 = !DILocalVariable(name: "digit", scope: !253, file: !1, line: 458, type: !9)
!261 = !DILocalVariable(name: "is_float", scope: !253, file: !1, line: 466, type: !9)
!262 = !DILocalVariable(name: "frac_part", scope: !253, file: !1, line: 467, type: !9)
!263 = !DILocalVariable(name: "frac_div", scope: !253, file: !1, line: 468, type: !9)
!264 = !DILocalVariable(name: "digit", scope: !253, file: !1, line: 477, type: !9)
!265 = !DILocalVariable(name: "fdigit", scope: !253, file: !1, line: 478, type: !9)
!266 = !DILocalVariable(name: "exp_negative", scope: !253, file: !1, line: 487, type: !9)
!267 = !DILocalVariable(name: "exp_value", scope: !253, file: !1, line: 488, type: !9)
!268 = !DILocalVariable(name: "exp_ch", scope: !253, file: !1, line: 489, type: !9)
!269 = !DILocalVariable(name: "sign_ch", scope: !253, file: !1, line: 493, type: !9)
!270 = !DILocalVariable(name: "value", scope: !253, file: !1, line: 513, type: !9)
!271 = !DILocalVariable(name: "i", scope: !253, file: !1, line: 514, type: !9)
!272 = !DILocation(line: 423, column: 5, scope: !253)
!273 = !DILocation(line: 423, scope: !253)
!274 = !DILocation(line: 425, column: 18, scope: !253)
!275 = !DILocation(line: 429, column: 5, scope: !253)
!276 = !DILocation(line: 429, scope: !253)
!277 = !DILocation(line: 432, column: 9, scope: !253)
!278 = !DILocation(line: 436, column: 9, scope: !253)
!279 = !DILocation(line: 439, column: 5, scope: !253)
!280 = !DILocation(line: 439, scope: !253)
!281 = !DILocation(line: 440, column: 5, scope: !253)
!282 = !DILocation(line: 440, scope: !253)
!283 = !DILocation(line: 448, column: 9, scope: !253)
!284 = !DILocation(line: 448, scope: !253)
!285 = !DILocation(line: 449, column: 9, scope: !253)
!286 = !DILocation(line: 462, column: 30, scope: !253)
!287 = !DILocation(line: 466, column: 5, scope: !253)
!288 = !DILocation(line: 466, scope: !253)
!289 = !DILocation(line: 467, column: 5, scope: !253)
!290 = !DILocation(line: 467, scope: !253)
!291 = !DILocation(line: 468, column: 5, scope: !253)
!292 = !DILocation(line: 468, scope: !253)
!293 = !DILocation(line: 445, column: 13, scope: !253)
!294 = !DILocation(line: 450, column: 24, scope: !253)
!295 = !DILocation(line: 456, column: 17, scope: !253)
!296 = !DILocation(line: 458, column: 13, scope: !253)
!297 = !DILocation(line: 458, scope: !253)
!298 = !DILocation(line: 459, column: 23, scope: !253)
!299 = !DILocation(line: 460, column: 22, scope: !253)
!300 = !DILocation(line: 470, column: 18, scope: !253)
!301 = !DILocation(line: 483, column: 30, scope: !253)
!302 = !DILocation(line: 487, column: 5, scope: !253)
!303 = !DILocation(line: 487, scope: !253)
!304 = !DILocation(line: 488, column: 5, scope: !253)
!305 = !DILocation(line: 488, scope: !253)
!306 = !DILocation(line: 489, column: 5, scope: !253)
!307 = !DILocation(line: 489, scope: !253)
!308 = !DILocation(line: 474, column: 13, scope: !253)
!309 = !DILocation(line: 476, column: 9, scope: !253)
!310 = !DILocation(line: 477, column: 13, scope: !253)
!311 = !DILocation(line: 477, scope: !253)
!312 = !DILocation(line: 478, column: 13, scope: !253)
!313 = !DILocation(line: 478, scope: !253)
!314 = !DILocation(line: 479, column: 20, scope: !253)
!315 = !DILocation(line: 480, column: 23, scope: !253)
!316 = !DILocation(line: 481, column: 22, scope: !253)
!317 = !DILocation(line: 491, column: 18, scope: !253)
!318 = !DILocation(line: 493, column: 9, scope: !253)
!319 = !DILocation(line: 493, scope: !253)
!320 = !DILocation(line: 509, column: 40, scope: !253)
!321 = !DILocation(line: 497, column: 26, scope: !253)
!322 = !DILocation(line: 502, column: 13, scope: !253)
!323 = !DILocation(line: 504, column: 9, scope: !253)
!324 = !DILocation(line: 505, column: 23, scope: !253)
!325 = !DILocation(line: 507, column: 30, scope: !253)
!326 = !DILocation(line: 513, column: 9, scope: !253)
!327 = !DILocation(line: 513, scope: !253)
!328 = !DILocation(line: 514, column: 9, scope: !253)
!329 = !DILocation(line: 514, scope: !253)
!330 = !DILocation(line: 515, column: 9, scope: !253)
!331 = !DILocation(line: 524, column: 9, scope: !253)
!332 = !DILocation(line: 521, column: 15, scope: !253)
!333 = !DILocation(line: 517, column: 23, scope: !253)
!334 = !DILocation(line: 519, column: 23, scope: !253)
!335 = !DILocation(line: 523, column: 29, scope: !253)
!336 = !DILocation(line: 527, column: 29, scope: !253)
!337 = !DILocation(line: 528, column: 5, scope: !253)
!338 = distinct !DISubprogram(name: "parse_literal", linkageName: "parse_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !339)
!339 = !{!340}
!340 = !DILocalVariable(name: "ch", scope: !338, file: !1, line: 531, type: !9)
!341 = !DILocation(line: 531, column: 5, scope: !338)
!342 = !DILocation(line: 531, scope: !338)
!343 = !DILocation(line: 537, column: 9, scope: !338)
!344 = !DILocation(line: 535, column: 13, scope: !338)
!345 = !DILocation(line: 544, column: 9, scope: !338)
!346 = !DILocation(line: 542, column: 13, scope: !338)
!347 = !DILocation(line: 551, column: 9, scope: !338)
!348 = !DILocation(line: 554, column: 5, scope: !338)
!349 = !DILocation(line: 549, column: 13, scope: !338)
!350 = distinct !DISubprogram(name: "parse_value", linkageName: "parse_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !351)
!351 = !{!352, !353}
!352 = !DILocalVariable(name: "ch", scope: !350, file: !1, line: 674, type: !9)
!353 = !DILocalVariable(name: "msg", scope: !350, file: !1, line: 687, type: !9)
!354 = !DILocation(line: 670, column: 5, scope: !355)
!355 = distinct !DISubprogram(name: "parse_array", linkageName: "parse_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !356)
!356 = !{!357, !358, !359, !360, !361}
!357 = !DILocalVariable(name: "arr", scope: !355, file: !1, line: 630, type: !9)
!358 = !DILocalVariable(name: "id", scope: !355, file: !1, line: 634, type: !9)
!359 = !DILocalVariable(name: "value", scope: !355, file: !1, line: 641, type: !9)
!360 = !DILocalVariable(name: "next", scope: !355, file: !1, line: 648, type: !9)
!361 = !DILocalVariable(name: "id", scope: !355, file: !1, line: 651, type: !9)
!362 = !DILocation(line: 674, column: 5, scope: !350)
!363 = !DILocation(line: 674, scope: !350)
!364 = !DILocation(line: 677, column: 9, scope: !350)
!365 = !DILocation(line: 679, column: 20, scope: !350)
!366 = !DILocation(line: 680, column: 19, scope: !350)
!367 = !DILocation(line: 681, column: 19, scope: !350)
!368 = !DILocation(line: 682, column: 20, scope: !350)
!369 = !DILocation(line: 683, column: 20, scope: !350)
!370 = !DILocation(line: 684, column: 20, scope: !350)
!371 = !DILocation(line: 685, column: 19, scope: !350)
!372 = !DILocation(line: 686, column: 30, scope: !350)
!373 = !DILocation(line: 687, column: 5, scope: !350)
!374 = !DILocation(line: 687, scope: !350)
!375 = !DILocation(line: 689, column: 5, scope: !350)
!376 = distinct !DISubprogram(name: "parse_object", linkageName: "parse_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !377)
!377 = !{!378, !379, !380, !381, !382, !383, !384}
!378 = !DILocalVariable(name: "obj", scope: !376, file: !1, line: 562, type: !9)
!379 = !DILocalVariable(name: "id", scope: !376, file: !1, line: 566, type: !9)
!380 = !DILocalVariable(name: "key", scope: !376, file: !1, line: 578, type: !9)
!381 = !DILocalVariable(name: "value", scope: !376, file: !1, line: 590, type: !9)
!382 = !DILocalVariable(name: "msg", scope: !376, file: !1, line: 596, type: !9)
!383 = !DILocalVariable(name: "next", scope: !376, file: !1, line: 603, type: !9)
!384 = !DILocalVariable(name: "id", scope: !376, file: !1, line: 606, type: !9)
!385 = !DILocation(line: 560, column: 41, scope: !376)
!386 = !DILocation(line: 562, column: 5, scope: !376)
!387 = !DILocation(line: 562, scope: !376)
!388 = !DILocation(line: 566, column: 9, scope: !376)
!389 = !DILocation(line: 566, scope: !376)
!390 = !DILocation(line: 569, column: 9, scope: !376)
!391 = !DILocation(line: 572, column: 5, scope: !376)
!392 = !DILocation(line: 621, column: 13, scope: !376)
!393 = !DILocation(line: 625, column: 5, scope: !376)
!394 = !DILocation(line: 576, column: 13, scope: !376)
!395 = !DILocation(line: 578, column: 9, scope: !376)
!396 = !DILocation(line: 578, scope: !376)
!397 = !DILocation(line: 581, column: 13, scope: !376)
!398 = !DILocation(line: 587, column: 13, scope: !376)
!399 = !DILocation(line: 590, column: 9, scope: !376)
!400 = !DILocation(line: 590, scope: !376)
!401 = !DILocation(line: 593, column: 13, scope: !376)
!402 = !DILocation(line: 596, column: 13, scope: !376)
!403 = !DILocation(line: 596, scope: !376)
!404 = !DILocation(line: 599, column: 13, scope: !376)
!405 = !DILocation(line: 603, column: 9, scope: !376)
!406 = !DILocation(line: 603, scope: !376)
!407 = !DILocation(line: 606, column: 13, scope: !376)
!408 = !DILocation(line: 606, scope: !376)
!409 = !DILocation(line: 609, column: 13, scope: !376)
!410 = !DILocation(line: 614, column: 13, scope: !376)
!411 = !DILocation(line: 628, column: 41, scope: !355)
!412 = !DILocation(line: 630, column: 5, scope: !355)
!413 = !DILocation(line: 630, scope: !355)
!414 = !DILocation(line: 634, column: 9, scope: !355)
!415 = !DILocation(line: 634, scope: !355)
!416 = !DILocation(line: 637, column: 9, scope: !355)
!417 = !DILocation(line: 640, column: 5, scope: !355)
!418 = !DILocation(line: 641, column: 9, scope: !355)
!419 = !DILocation(line: 641, scope: !355)
!420 = !DILocation(line: 666, column: 13, scope: !355)
!421 = !DILocation(line: 644, column: 13, scope: !355)
!422 = !DILocation(line: 648, column: 9, scope: !355)
!423 = !DILocation(line: 648, scope: !355)
!424 = !DILocation(line: 651, column: 13, scope: !355)
!425 = !DILocation(line: 651, scope: !355)
!426 = !DILocation(line: 654, column: 13, scope: !355)
!427 = !DILocation(line: 659, column: 13, scope: !355)
!428 = distinct !DISubprogram(name: "json_parse", linkageName: "json_parse", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !429)
!429 = !{!430, !431}
!430 = !DILocalVariable(name: "p", scope: !428, file: !1, line: 693, type: !9)
!431 = !DILocalVariable(name: "parsed", scope: !428, file: !1, line: 694, type: !9)
!432 = !DILocation(line: 693, column: 5, scope: !428)
!433 = !DILocation(line: 693, scope: !428)
!434 = !DILocation(line: 694, column: 5, scope: !428)
!435 = !DILocation(line: 694, scope: !428)
!436 = !DILocation(line: 696, column: 9, scope: !428)
!437 = !DILocation(line: 704, column: 5, scope: !428)
