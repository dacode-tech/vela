; test_string_fn_provider.ll — cross-module string-returning functions for P-LIVE-027 testing
; Simulates functions like type_name() that return string values from a different module.

@.str_hello = private unnamed_addr constant [6 x i8] c"hello\00"
@.str_world = private unnamed_addr constant [6 x i8] c"world\00"
@.str_i32   = private unnamed_addr constant [4 x i8] c"i32\00"
@.str_empty = private unnamed_addr constant [1 x i8] c"\00"

; Simulates type_name(&Type) → "i32"
define i64 @type_name_stub() {
    %p = ptrtoint ptr @.str_i32 to i64
    ret i64 %p
}

; Returns "hello"
define i64 @string_fn_a() {
    %p = ptrtoint ptr @.str_hello to i64
    ret i64 %p
}

; Returns "world"
define i64 @string_fn_b() {
    %p = ptrtoint ptr @.str_world to i64
    ret i64 %p
}

; Returns "" (empty string)
define i64 @string_fn_empty() {
    %p = ptrtoint ptr @.str_empty to i64
    ret i64 %p
}

; Named exactly "type_name" to exercise the hardcoded name check in expr_is_string.
; When declared as returning i64 (not string), the fn_ret_types registry won't
; mark it as "string", so only the hardcoded name fallback detects it.
define i64 @type_name() {
    %p = ptrtoint ptr @.str_i32 to i64
    ret i64 %p
}

; Named exactly "digit_str" to exercise the hardcoded name check in expr_is_string.
@.str_digit5 = private unnamed_addr constant [2 x i8] c"5\00"
define i64 @digit_str() {
    %p = ptrtoint ptr @.str_digit5 to i64
    ret i64 %p
}
