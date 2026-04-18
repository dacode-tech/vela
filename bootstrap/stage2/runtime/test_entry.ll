; test_entry.ll — Minimal entry trampoline for velac2 binaries.
; Provides main(argc, argv) → __vela_user_main() dispatch.
;
; velac2 renames fn main() → __vela_user_main() so that the runtime can
; wrap it (e.g. for argument parsing, panic handling, etc.).
;
; DEC-039 pf-4d: before invoking user_main, we hand argc/argv to the
; isolated-dispatch worker hook. If the binary was re-exec'd by the
; spawner with `--worker-mode <mid>`, the hook handles the request,
; signals the parent, and returns 1 with *out_rc set; we exit with that
; rc (NOT into user_main). If the hook returns 0 we proceed normally.
;
; The hook takes i64 for the argv/out_rc pointers because the Vela
; codegen lowers `u64` parameters to i64 (no opaque-ptr ABI). We
; ptrtoint at the boundary.

declare i64 @__vela_user_main()
declare i32 @__vela_isolated_worker_dispatch(i32, i64, i64)

define i32 @main(i32 %argc, ptr %argv) {
entry:
    %rc_addr = alloca i64, align 8
    store i64 0, ptr %rc_addr
    %argv_i = ptrtoint ptr %argv to i64
    %rc_i = ptrtoint ptr %rc_addr to i64
    %handled = call i32 @__vela_isolated_worker_dispatch(i32 %argc, i64 %argv_i, i64 %rc_i)
    %is_worker = icmp ne i32 %handled, 0
    br i1 %is_worker, label %worker_exit, label %user_main

worker_exit:
    %wrc = load i64, ptr %rc_addr
    %wrc32 = trunc i64 %wrc to i32
    ret i32 %wrc32

user_main:
    %r = call i64 @__vela_user_main()
    %r32 = trunc i64 %r to i32
    ret i32 %r32
}
