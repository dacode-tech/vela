; runtime/entry.ll — Minimal process entry trampoline.
; Delegates init/main/shutdown orchestration to Vela runtime code.
;
; On macOS: the C runtime calls _main with (argc, argv, envp).
; On Linux: _start receives argc/argv on the stack — needs different glue.
;
; This file is for: darwin/arm64 and darwin/x86_64 (libc-linked).
; A separate entry_linux.ll handles Linux targets.

; target datalayout removed — LLC infers from host target

; --- External declarations ---

; Vela bootstrap entry (defined in runtime/runtime.vl)
declare i32 @__vela_bootstrap_main(i32 %argc, ptr %argv)

; --- Entry point ---

; @main is called by the macOS C runtime (symbol _main in Mach-O).
; argc = number of arguments, argv = pointer to argument strings
define i32 @main(i32 %argc, ptr %argv) {
entry:
    %rc = call i32 @__vela_bootstrap_main(i32 %argc, ptr %argv)
    ret i32 %rc
}
