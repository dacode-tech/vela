; test_assert.ll — Runtime assert functions for inline test blocks (DEC-006)
;
; Provides: assert_eq (i64 + string), assert_ne, assert, expect
; Test harness state: fail flag, test name, counters
;
; The codegen rewrites assert_eq(a, b) to either:
;   @__vela_test_assert_eq(i64, i64)      — integer/bool comparison
;   @__vela_test_assert_eq_str(i64, i64)  — string content comparison
; based on argument types.

; --- External declarations ------------------------------------------------

declare i32 @puts(ptr)
declare i32 @printf(ptr, ...)
declare i64 @strlen(ptr)
declare i32 @strcmp(ptr, ptr)

; str_eq — compare two Vela strings (i64-encoded pointers) for equality.
; Returns 1 if equal, 0 if not. Uses libc strcmp so we don't depend on
; compiler-emitted str_eq which is only in compiled modules.
define i64 @str_eq(i64 %a, i64 %b) {
entry:
    %pa = inttoptr i64 %a to ptr
    %pb = inttoptr i64 %b to ptr
    %cmp = call i32 @strcmp(ptr %pa, ptr %pb)
    %is_eq = icmp eq i32 %cmp, 0
    %r = zext i1 %is_eq to i64
    ret i64 %r
}

; --- Global state ---------------------------------------------------------

@__test_fail_flag  = global i64 0
@__test_name_ptr   = global ptr null
@__test_pass_count = global i64 0
@__test_fail_count = global i64 0

; --- Format strings -------------------------------------------------------

@.assert_eq_fail = private unnamed_addr constant [47 x i8] c"    FAIL: assert_eq - got %lld, expected %lld\0A\00"
@.assert_ne_fail = private unnamed_addr constant [49 x i8] c"    FAIL: assert_ne - both values equal to %lld\0A\00"
@.assert_fail    = private unnamed_addr constant [31 x i8] c"    FAIL: assertion was false\0A\00"
@.expect_fail    = private unnamed_addr constant [28 x i8] c"    WARN: expect was false\0A\00"
@.assert_eq_str_fail = private unnamed_addr constant [42 x i8] c"    FAIL: assert_eq_str - strings differ\0A\00"
@.assert_ne_str_fail = private unnamed_addr constant [45 x i8] c"    FAIL: assert_ne_str - strings are equal\0A\00"

; --- Test state management ------------------------------------------------
; NOTE: These return i64 (not void) to match velac2's everything-is-i64 ABI.
; The codegen declares them as i64-returning; returning 0 is harmless.

define i64 @__vela_test_reset() {
entry:
    store i64 0, ptr @__test_fail_flag
    ret i64 0
}

define i64 @__vela_test_set_name(ptr %name) {
entry:
    store ptr %name, ptr @__test_name_ptr
    ret i64 0
}

define i64 @__vela_test_did_fail() {
entry:
    %f = load i64, ptr @__test_fail_flag
    ret i64 %f
}

define i64 @__vela_test_get_pass_count() {
entry:
    %c = load i64, ptr @__test_pass_count
    ret i64 %c
}

define i64 @__vela_test_get_fail_count() {
entry:
    %c = load i64, ptr @__test_fail_count
    ret i64 %c
}

define i64 @__vela_test_record_pass() {
entry:
    %c = load i64, ptr @__test_pass_count
    %c1 = add i64 %c, 1
    store i64 %c1, ptr @__test_pass_count
    ret i64 0
}

define i64 @__vela_test_record_fail() {
entry:
    %c = load i64, ptr @__test_fail_count
    %c1 = add i64 %c, 1
    store i64 %c1, ptr @__test_fail_count
    ret i64 0
}

; --- Assert functions (i64) -----------------------------------------------

; assert_eq for i64 values (integers, booleans, enum tags)
define i64 @__vela_test_assert_eq(i64 %a, i64 %b) {
entry:
    %cmp = icmp eq i64 %a, %b
    br i1 %cmp, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_eq_fail, i64 %a, i64 %b)
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; assert_ne for i64 values
define i64 @__vela_test_assert_ne(i64 %a, i64 %b) {
entry:
    %cmp = icmp ne i64 %a, %b
    br i1 %cmp, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_ne_fail, i64 %a)
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; --- Assert functions (string) --------------------------------------------

; assert_eq for string values — uses str_eq runtime function
define i64 @__vela_test_assert_eq_str(i64 %a, i64 %b) {
entry:
    %eq = call i64 @str_eq(i64 %a, i64 %b)
    %is_eq = icmp ne i64 %eq, 0
    br i1 %is_eq, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_eq_str_fail)
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; assert_ne for string values
define i64 @__vela_test_assert_ne_str(i64 %a, i64 %b) {
entry:
    %eq = call i64 @str_eq(i64 %a, i64 %b)
    %is_ne = icmp eq i64 %eq, 0
    br i1 %is_ne, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_ne_str_fail)
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; --- Boolean asserts ------------------------------------------------------

; assert(condition) — fails if condition is 0 (false)
define i64 @__vela_test_assert(i64 %cond) {
entry:
    %is_true = icmp ne i64 %cond, 0
    br i1 %is_true, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_fail)
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; expect(condition) — warns but does NOT fail the test
define i64 @__vela_test_expect(i64 %cond) {
entry:
    %is_true = icmp ne i64 %cond, 0
    br i1 %is_true, label %pass, label %warn
warn:
    call i32 (ptr, ...) @printf(ptr @.expect_fail)
    br label %pass
pass:
    ret i64 0
}
