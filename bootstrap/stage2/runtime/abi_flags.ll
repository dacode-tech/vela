; abi_flags.ll — Global flags for ABI mode selection
;
; Under the i64 ABI, we cannot add fields to large structs (CodegenCtx)
; without risking cross-module corruption. These flags are stored as
; globals and accessed via helper functions.
;
; Once the typed ABI is fully activated and self-hosting works,
; these globals can be replaced with proper CodegenCtx fields.

@.abi_use_typed = internal global i64 0

; Current function's return type name (ptr to string, set at fn entry).
; Used by codegen_return to know which type conversion to apply.
@.abi_fn_ret_name = internal global ptr null

; Set typed ABI mode (called from main.vl when --typed-abi flag is parsed)
define void @abi_set_typed(i64 %val) {
    store i64 %val, ptr @.abi_use_typed
    ret void
}

; Check if typed ABI is enabled (called from codegen modules)
define i64 @abi_is_typed() {
    %v = load i64, ptr @.abi_use_typed
    ret i64 %v
}

; Set current function's return type name (ptr to Vela string)
define void @abi_set_fn_ret(i64 %name_ptr) {
    %p = inttoptr i64 %name_ptr to ptr
    store ptr %p, ptr @.abi_fn_ret_name
    ret void
}

; Get current function's return type name (returns i64-encoded string ptr)
define i64 @abi_get_fn_ret() {
    %p = load ptr, ptr @.abi_fn_ret_name
    %v = ptrtoint ptr %p to i64
    ret i64 %v
}
