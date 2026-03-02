; runtime/entry.ll — Process entry point for Vela programs (macOS ARM64)
; Provides _main that initializes the Vela runtime, calls user main, and exits.
;
; On macOS: the C runtime calls _main with (argc, argv, envp).
; On Linux: _start receives argc/argv on the stack — needs different glue.
;
; This file is for: darwin/arm64 and darwin/x86_64 (libc-linked).
; A separate entry_linux.ll handles Linux targets.

target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"
target triple = "arm64-apple-macosx14.0.0"

; --- External declarations ---

; Vela runtime init/shutdown (defined in runtime.vl compiled output)
declare void @__vela_runtime_init(i32 %argc, ptr %argv)
declare void @__vela_runtime_shutdown()

; Args storage (defined in args.ll)
declare void @__vela_store_args(i32, ptr)

; User's main function (compiled from main.vl as @__vela_user_main)
declare void @__vela_user_main()

; libc
declare void @exit(i32) noreturn

; --- Entry point ---

; @main is called by the macOS C runtime (symbol _main in Mach-O).
; argc = number of arguments, argv = pointer to argument strings
define i32 @main(i32 %argc, ptr %argv) {
entry:
    ; Phase 0: Store args and initialize Vela runtime
    call void @__vela_store_args(i32 %argc, ptr %argv)
    call void @__vela_runtime_init(i32 %argc, ptr %argv)

    ; Phase 1: Call user's main()
    call void @__vela_user_main()

    ; Phase 2: Shutdown runtime (destroy arenas, flush I/O)
    call void @__vela_runtime_shutdown()

    ; Return success
    ret i32 0
}
