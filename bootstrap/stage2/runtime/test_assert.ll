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
declare ptr @strstr(ptr, ptr)

; str_eq — provided by string_ops.ll runtime (null-safe, strcmp-based).
; Declared here so test_assert functions can call it.
declare i64 @str_eq(ptr, ptr)

; --- Global state ---------------------------------------------------------

@__test_fail_flag  = global i64 0
@__test_name_ptr   = global ptr null
@__test_pass_count = global i64 0
@__test_fail_count = global i64 0
@__test_loc_ptr    = global ptr null

; --- Format strings -------------------------------------------------------

@.assert_eq_fail = private unnamed_addr constant [47 x i8] c"    FAIL: assert_eq - got %lld, expected %lld\0A\00"
@.assert_ne_fail = private unnamed_addr constant [49 x i8] c"    FAIL: assert_ne - both values equal to %lld\0A\00"
@.assert_fail    = private unnamed_addr constant [31 x i8] c"    FAIL: assertion was false\0A\00"
@.expect_fail    = private unnamed_addr constant [28 x i8] c"    WARN: expect was false\0A\00"
@.assert_eq_str_diff = private unnamed_addr constant [63 x i8] c"    FAIL: assert_eq_str\0A      expected: %s\0A      got:      %s\0A\00"
@.assert_ne_str_fail = private unnamed_addr constant [45 x i8] c"    FAIL: assert_ne_str - strings are equal\0A\00"
@.assert_contains_fail = private unnamed_addr constant [52 x i8] c"    FAIL: assert_contains - \22%s\22 not found in \22%s\22\0A\00"
@.assert_gt_fail = private unnamed_addr constant [49 x i8] c"    FAIL: assert_gt - got %lld, expected > %lld\0A\00"
@.assert_lt_fail = private unnamed_addr constant [49 x i8] c"    FAIL: assert_lt - got %lld, expected < %lld\0A\00"
@.assert_ge_fail = private unnamed_addr constant [50 x i8] c"    FAIL: assert_ge - got %lld, expected >= %lld\0A\00"
@.assert_le_fail = private unnamed_addr constant [50 x i8] c"    FAIL: assert_le - got %lld, expected <= %lld\0A\00"
@.fail_msg_fmt   = private unnamed_addr constant [14 x i8] c"    FAIL: %s\0A\00"
@.loc_fmt        = private unnamed_addr constant [13 x i8] c"      at %s\0A\00"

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

; --- Source location tracking -------------------------------------------------

; set_loc stores the current assertion source location (e.g., "file.vl:42").
; Codegen emits a call to this before every assertion.
define i64 @__vela_test_set_loc(ptr %loc) {
entry:
    store ptr %loc, ptr @__test_loc_ptr
    ret i64 0
}

; print_loc prints the stored location if set. Called from assertion fail blocks.
define private i64 @print_loc() {
entry:
    %loc = load ptr, ptr @__test_loc_ptr
    %is_null = icmp eq ptr %loc, null
    br i1 %is_null, label %done, label %print
print:
    call i32 (ptr, ...) @printf(ptr @.loc_fmt, ptr %loc)
    br label %done
done:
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
    call i64 @print_loc()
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
    call i64 @print_loc()
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; --- Assert functions (string) --------------------------------------------

; assert_eq for string values — shows actual vs expected on failure
define i64 @__vela_test_assert_eq_str(ptr %a, ptr %b) {
entry:
    %eq = call i64 @str_eq(ptr %a, ptr %b)
    %is_eq = icmp ne i64 %eq, 0
    br i1 %is_eq, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_eq_str_diff, ptr %b, ptr %a)
    call i64 @print_loc()
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; assert_ne for string values
define i64 @__vela_test_assert_ne_str(ptr %a, ptr %b) {
entry:
    %eq = call i64 @str_eq(ptr %a, ptr %b)
    %is_ne = icmp eq i64 %eq, 0
    br i1 %is_ne, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_ne_str_fail)
    call i64 @print_loc()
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
    call i64 @print_loc()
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
    call i64 @print_loc()
    br label %pass
pass:
    ret i64 0
}

; --- String assertions (extended) -----------------------------------------

; assert_contains(haystack, needle) — fails if needle not found in haystack
define i64 @__vela_test_assert_contains(ptr %haystack, ptr %needle) {
entry:
    %found = call ptr @strstr(ptr %haystack, ptr %needle)
    %is_found = icmp ne ptr %found, null
    br i1 %is_found, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_contains_fail, ptr %needle, ptr %haystack)
    call i64 @print_loc()
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; --- Comparison assertions (i64) ------------------------------------------

; assert_gt(a, b) — fails if a <= b
define i64 @__vela_test_assert_gt(i64 %a, i64 %b) {
entry:
    %cmp = icmp sgt i64 %a, %b
    br i1 %cmp, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_gt_fail, i64 %a, i64 %b)
    call i64 @print_loc()
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; assert_lt(a, b) — fails if a >= b
define i64 @__vela_test_assert_lt(i64 %a, i64 %b) {
entry:
    %cmp = icmp slt i64 %a, %b
    br i1 %cmp, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_lt_fail, i64 %a, i64 %b)
    call i64 @print_loc()
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; assert_ge(a, b) — fails if a < b
define i64 @__vela_test_assert_ge(i64 %a, i64 %b) {
entry:
    %cmp = icmp sge i64 %a, %b
    br i1 %cmp, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_ge_fail, i64 %a, i64 %b)
    call i64 @print_loc()
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; assert_le(a, b) — fails if a > b
define i64 @__vela_test_assert_le(i64 %a, i64 %b) {
entry:
    %cmp = icmp sle i64 %a, %b
    br i1 %cmp, label %pass, label %fail
fail:
    call i32 (ptr, ...) @printf(ptr @.assert_le_fail, i64 %a, i64 %b)
    call i64 @print_loc()
    store i64 1, ptr @__test_fail_flag
    br label %pass
pass:
    ret i64 0
}

; --- Explicit failure -----------------------------------------------------

; fail(msg) — always fails the test with a custom message
define i64 @__vela_test_fail(ptr %msg) {
entry:
    call i32 (ptr, ...) @printf(ptr @.fail_msg_fmt, ptr %msg)
    call i64 @print_loc()
    store i64 1, ptr @__test_fail_flag
    ret i64 0
}
