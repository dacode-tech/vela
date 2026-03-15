; abi_flags.ll — Global flags for ABI mode selection
;
; Under the i64 ABI, we cannot add fields to large structs (CodegenCtx)
; without risking cross-module corruption. These flags are stored as
; globals and accessed via helper functions.
;
; Once the typed ABI is fully activated and self-hosting works,
; these globals can be replaced with proper CodegenCtx fields.

@.abi_use_typed = internal global i64 0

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
