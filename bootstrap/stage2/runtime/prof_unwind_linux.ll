; prof_unwind_linux.ll — Stack unwinding + symbol resolution for Linux (AArch64 + x86-64).
;
; DEC-054 (P0-A, P0-B). Walks the frame pointer chain to capture return
; addresses, and resolves addresses to function names via dladdr().
;
; AArch64 frame layout:
;   x29 (FP) → [saved_FP (8B) | saved_LR (8B)]
;
; x86-64 frame layout:
;   rbp (FP) → [saved_RBP (8B) | saved_RIP (8B)]
;
; Both have the same [prev_FP, return_addr] layout at the frame pointer.
;
; Public ABI:
;   i64 @__vela_prof_capture_stack(i64 %buf, i64 %max_depth)
;   i64 @__vela_prof_resolve_addr(i64 %addr)

declare i32 @dladdr(ptr, ptr)
declare ptr @malloc(i64)
declare i64 @strlen(ptr)
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

; =====================================================================
; __vela_prof_capture_stack — walk FP chain, store return addresses
; =====================================================================

define i64 @__vela_prof_capture_stack(i64 %buf_i64, i64 %max_depth) {
entry:
    %buf = inttoptr i64 %buf_i64 to ptr
    ; Read current frame pointer via LLVM intrinsic.
    ; For leaf functions, LLVM may return the caller's FP directly.
    ; We start walking from whatever FP we get.
    %fp = call ptr @llvm.frameaddress.p0(i32 0)
    %is_null_fp = icmp eq ptr %fp, null
    br i1 %is_null_fp, label %done_zero, label %begin

begin:
    br label %loop

loop:
    %depth = phi i64 [ 0, %begin ], [ %next_depth, %store ]
    %cur_fp = phi ptr [ %fp, %begin ], [ %next_fp, %store ]
    ; Check bounds
    %at_max = icmp uge i64 %depth, %max_depth
    br i1 %at_max, label %done, label %check_fp

check_fp:
    %is_null = icmp eq ptr %cur_fp, null
    br i1 %is_null, label %done, label %check_aligned

check_aligned:
    ; Frame pointers must be aligned (16B on AArch64, 8B on x86-64).
    ; We use 8-byte check as the common denominator since this file
    ; serves both architectures. AArch64 FPs are always 16B-aligned
    ; in practice, so the weaker check still catches corruption.
    %fp_int = ptrtoint ptr %cur_fp to i64
    %align_bits = and i64 %fp_int, 7
    %misaligned = icmp ne i64 %align_bits, 0
    br i1 %misaligned, label %done, label %read_lr

read_lr:
    ; Return address is at FP+8 on both AArch64 and x86-64
    %lr_ptr = getelementptr i8, ptr %cur_fp, i64 8
    %lr = load ptr, ptr %lr_ptr, align 8
    %lr_int = ptrtoint ptr %lr to i64
    %lr_zero = icmp eq i64 %lr_int, 0
    br i1 %lr_zero, label %done, label %store

store:
    %slot = getelementptr i64, ptr %buf, i64 %depth
    store i64 %lr_int, ptr %slot, align 8
    %next_depth = add i64 %depth, 1
    %next_fp = load ptr, ptr %cur_fp, align 8
    ; Safety: ensure we're walking up the stack (prevent infinite loops)
    %next_int = ptrtoint ptr %next_fp to i64
    %going_up = icmp ugt i64 %next_int, %fp_int
    br i1 %going_up, label %loop, label %done

done:
    %final_depth = phi i64 [ %depth, %loop ], [ %depth, %check_fp ],
                           [ %depth, %check_aligned ], [ %depth, %read_lr ],
                           [ %next_depth, %store ]
    ret i64 %final_depth

done_zero:
    ret i64 0
}

declare ptr @llvm.frameaddress.p0(i32)

; =====================================================================
; __vela_prof_resolve_addr — resolve address to function name via dladdr
; =====================================================================

define ptr @__vela_prof_resolve_addr(i64 %addr) {
entry:
    %info = alloca [32 x i8], align 8
    %addr_ptr = inttoptr i64 %addr to ptr
    %rc = call i32 @dladdr(ptr %addr_ptr, ptr %info)
    %failed = icmp eq i32 %rc, 0
    br i1 %failed, label %ret_empty, label %check_name

check_name:
    %sname_ptr = getelementptr i8, ptr %info, i64 16
    %sname = load ptr, ptr %sname_ptr, align 8
    %name_null = icmp eq ptr %sname, null
    br i1 %name_null, label %ret_empty, label %make_string

make_string:
    %clen_raw = call i64 @strlen(ptr %sname)
    %alloc_size = add i64 %clen_raw, 9
    %raw = call ptr @malloc(i64 %alloc_size)
    %is_oom = icmp eq ptr %raw, null
    br i1 %is_oom, label %ret_empty, label %fill

fill:
    store i64 %clen_raw, ptr %raw, align 8
    %body = getelementptr i8, ptr %raw, i64 8
    call void @llvm.memcpy.p0.p0.i64(ptr %body, ptr %sname, i64 %clen_raw, i1 false)
    %term = getelementptr i8, ptr %body, i64 %clen_raw
    store i8 0, ptr %term
    %result = ptrtoint ptr %body to i64
    %result_ptr = inttoptr i64 %result to ptr
    ret ptr %result_ptr

ret_empty:
    %empty_body = getelementptr i8, ptr @.prof_empty_str, i64 8
    ret ptr %empty_body
}

@.prof_empty_str = private unnamed_addr constant <{ i64, [1 x i8] }> <{ i64 0, [1 x i8] c"\00" }>
