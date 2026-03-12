; runtime/target_helper.ll — C shim for LLVM target resolution
;
; LLVMGetTargetFromTriple requires output pointer parameters (LLVMTargetRef*
; and char**) which are difficult to use from velac2's everything-is-i64 ABI.
; This helper wraps the call into a simple (triple) -> target_ref API.

; LLVM C API imports
declare i32 @LLVMGetTargetFromTriple(ptr, ptr, ptr)
declare void @LLVMDisposeMessage(ptr)
declare i64 @write(i32, ptr, i64)

@.err_no_target = private unnamed_addr constant [50 x i8] c"velac2: error: LLVM cannot resolve target triple\0A\00"

; vela_resolve_target_from_triple(triple_cstr) -> LLVMTargetRef (or 0 on failure)
;
; Takes a C string pointer (as i64), resolves the LLVM target, and returns
; the LLVMTargetRef handle (as i64). Returns 0 on failure.
define i64 @vela_resolve_target_from_triple(i64 %triple_i64) {
entry:
    %triple_ptr = inttoptr i64 %triple_i64 to ptr

    ; Stack-allocate output params
    %target_out = alloca ptr, align 8
    %err_out = alloca ptr, align 8
    store ptr null, ptr %target_out, align 8
    store ptr null, ptr %err_out, align 8

    ; Call LLVM API
    %rc = call i32 @LLVMGetTargetFromTriple(ptr %triple_ptr, ptr %target_out, ptr %err_out)
    %failed = icmp ne i32 %rc, 0
    br i1 %failed, label %fail, label %ok

fail:
    ; Write error to stderr (fd=2), not stdout
    call i64 @write(i32 2, ptr @.err_no_target, i64 49)
    %err_msg = load ptr, ptr %err_out, align 8
    %has_err = icmp ne ptr %err_msg, null
    br i1 %has_err, label %dispose_err, label %ret_fail

dispose_err:
    call void @LLVMDisposeMessage(ptr %err_msg)
    br label %ret_fail

ret_fail:
    ret i64 0

ok:
    %target = load ptr, ptr %target_out, align 8
    %result = ptrtoint ptr %target to i64
    ret i64 %result
}
