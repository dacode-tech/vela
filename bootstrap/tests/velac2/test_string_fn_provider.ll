; test_string_fn_provider.ll — cross-module string-returning functions for P-LIVE-027 testing
; Simulates functions like type_name() that return string values from a different module.
; Uses length-prefixed string format: <{ i64 len, [N x i8] data\00 }>
; String value points to the data portion (offset +8).

@.lps_hello = private unnamed_addr constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"hello\00" }>
@.lps_world = private unnamed_addr constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"world\00" }>
@.lps_i32   = private unnamed_addr constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.lps_empty = private unnamed_addr constant <{ i64, [1 x i8] }> <{ i64 0, [1 x i8] c"\00" }>
@.lps_digit5 = private unnamed_addr constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>

; Simulates type_name(&Type) → "i32"
define i64 @type_name_stub() {
    %p = ptrtoint ptr getelementptr inbounds (<{ i64, [4 x i8] }>, ptr @.lps_i32, i32 0, i32 1) to i64
    ret i64 %p
}

; Returns "hello"
define i64 @string_fn_a() {
    %p = ptrtoint ptr getelementptr inbounds (<{ i64, [6 x i8] }>, ptr @.lps_hello, i32 0, i32 1) to i64
    ret i64 %p
}

; Returns "world"
define i64 @string_fn_b() {
    %p = ptrtoint ptr getelementptr inbounds (<{ i64, [6 x i8] }>, ptr @.lps_world, i32 0, i32 1) to i64
    ret i64 %p
}

; Returns "" (empty string)
define i64 @string_fn_empty() {
    %p = ptrtoint ptr getelementptr inbounds (<{ i64, [1 x i8] }>, ptr @.lps_empty, i32 0, i32 1) to i64
    ret i64 %p
}

; Named exactly "type_name" to exercise the hardcoded name check in expr_is_string.
; When declared as returning i64 (not string), the fn_ret_types registry won't
; mark it as "string", so only the hardcoded name fallback detects it.
define i64 @type_name() {
    %p = ptrtoint ptr getelementptr inbounds (<{ i64, [4 x i8] }>, ptr @.lps_i32, i32 0, i32 1) to i64
    ret i64 %p
}

; Named exactly "digit_str" to exercise the hardcoded name check in expr_is_string.
define i64 @digit_str() {
    %p = ptrtoint ptr getelementptr inbounds (<{ i64, [2 x i8] }>, ptr @.lps_digit5, i32 0, i32 1) to i64
    ret i64 %p
}
