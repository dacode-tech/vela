; test_multiarg_provider.ll — cross-module 5+ arg functions for P-LIVE-016 testing
; Simulates functions defined in a separate module with 5, 6, and 7 parameters.
; Under i64 ABI, velac1 would silently drop the 5th+ argument in cross-module calls.
; Typed ABI emits explicit parameter types, preventing the drop.

; 5-arg function: returns the 5th argument to prove it wasn't dropped
define i64 @extern_get5th(i64 %a, i64 %b, i64 %c, i64 %d, i64 %e) {
    ret i64 %e
}

; 6-arg function: returns the 6th argument
define i64 @extern_get6th(i64 %a, i64 %b, i64 %c, i64 %d, i64 %e, i64 %f) {
    ret i64 %f
}

; 7-arg function: returns sum of all 7 arguments
define i64 @extern_sum7(i64 %a, i64 %b, i64 %c, i64 %d, i64 %e, i64 %f, i64 %g) {
    %ab = add i64 %a, %b
    %abc = add i64 %ab, %c
    %abcd = add i64 %abc, %d
    %abcde = add i64 %abcd, %e
    %abcdef = add i64 %abcde, %f
    %result = add i64 %abcdef, %g
    ret i64 %result
}

; 5-arg function with mixed usage: returns a*e + b*d (uses first and last args)
define i64 @extern_cross5(i64 %a, i64 %b, i64 %c, i64 %d, i64 %e) {
    %ae = mul i64 %a, %e
    %bd = mul i64 %b, %d
    %result = add i64 %ae, %bd
    ret i64 %result
}
