; abi_flags.ll — Process-wide compiler flags (ABI mode + optimisation level)
;
; Under the i64 ABI, we cannot add fields to large structs (CodegenCtx)
; without risking cross-module corruption. These flags are stored as
; globals and accessed via helper functions.
;
; Once the typed ABI is fully activated and self-hosting works,
; these globals can be replaced with proper CodegenCtx fields.

@.abi_use_typed = internal global i64 0

; Requested optimisation level (OPT_* constants from src/codegen/opt.vl).
; Set once by main.vl right after CLI parsing, read by CodegenCtx.new (for
; the TargetMachine CodeGenOptLevel), by the post-codegen optimiser call,
; and by the build cache's flags hash. A global is used rather than a
; CodegenCtx field / extra fn parameter because CodegenCtx is a large
; cross-module struct (P-LIVE-039) and because compile_multi already
; carries 20 parameters.
;
; @.opt_level_set distinguishes "no -O flag given" from an explicit "-O0":
; without a flag the backend keeps its historical hard-coded
; CodeGenOptLevel of 2, so default builds are unchanged by the -O work.
@.opt_level = internal global i64 0
@.opt_level_set = internal global i64 0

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

; Set the requested optimisation level (called from main.vl after -O parsing)
define void @vela_opt_set_level(i64 %val) {
    store i64 %val, ptr @.opt_level
    store i64 1, ptr @.opt_level_set
    ret void
}

; Read the requested optimisation level (defaults to 0 = OPT_NONE)
define i64 @vela_opt_get_level() {
    %v = load i64, ptr @.opt_level
    ret i64 %v
}

; 1 if an explicit -O flag was seen on the command line, 0 otherwise.
define i64 @vela_opt_level_is_set() {
    %v = load i64, ptr @.opt_level_set
    ret i64 %v
}
