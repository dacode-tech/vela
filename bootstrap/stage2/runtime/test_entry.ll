; test_entry.ll — Minimal entry trampoline for velac2 tests.
; Provides main() → __vela_user_main() dispatch.
;
; velac2 renames fn main() → __vela_user_main() so that the runtime can
; wrap it (e.g. for argument parsing, panic handling, etc.).
; Standalone tests link with this file to provide the real main().

declare i64 @__vela_user_main()

define i32 @main() {
entry:
    %r = call i64 @__vela_user_main()
    %r32 = trunc i64 %r to i32
    ret i32 %r32
}
