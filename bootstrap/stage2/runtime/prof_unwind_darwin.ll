; prof_unwind_darwin.ll — Stack unwinding + symbol resolution for macOS (AArch64).
;
; DEC-054 (P0-A, P0-B). Walks the frame pointer chain to capture return
; addresses, and resolves addresses to function names via dladdr().
;
; AArch64 frame layout (Apple ABI):
;   x29 (FP) points to: [saved_FP (8B) | saved_LR (8B)]
;   Walking: FP → *FP (prev frame), *(FP+8) = return address
;
; Public ABI:
;   i64 @__vela_prof_capture_stack(i64 %buf, i64 %max_depth)
;     Writes return addresses into buf[0..max_depth-1] as i64[].
;     Returns actual depth captured (≤ max_depth).
;     Starts from the current frame pointer (caller's frame for leaf functions).
;
;   i64 @__vela_prof_resolve_addr(i64 %addr)
;     Resolves a return address to a function name string.
;     Returns a Vela string (ptr to body, with length prefix at -8).
;     Uses dladdr() to look up symbol info from the dynamic linker.

declare i32 @dladdr(ptr, ptr)
declare ptr @malloc(i64)
declare i64 @strlen(ptr)
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
declare ptr @llvm.frameaddress.p0(i32)

; =====================================================================
; __vela_prof_capture_stack — walk FP chain, store return addresses
; =====================================================================

define i64 @__vela_prof_capture_stack(i64 %buf_i64, i64 %max_depth) {
entry:
    %buf = inttoptr i64 %buf_i64 to ptr
    ; Use LLVM intrinsic for portability — returns this function's FP
    ; (or caller's FP if this is a leaf function with no frame setup).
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
    ; Check for null/invalid FP (end of chain)
    %is_null = icmp eq ptr %cur_fp, null
    br i1 %is_null, label %done, label %check_aligned

check_aligned:
    ; Frame pointers must be 16-byte aligned on AArch64
    %fp_int = ptrtoint ptr %cur_fp to i64
    %align_bits = and i64 %fp_int, 15
    %misaligned = icmp ne i64 %align_bits, 0
    br i1 %misaligned, label %done, label %read_lr

read_lr:
    ; Read return address: *(FP + 8)
    %lr_ptr = getelementptr i8, ptr %cur_fp, i64 8
    %lr = load ptr, ptr %lr_ptr, align 8
    %lr_int = ptrtoint ptr %lr to i64
    ; Skip zero return addresses
    %lr_zero = icmp eq i64 %lr_int, 0
    br i1 %lr_zero, label %done, label %store

store:
    ; Store return address in buffer
    %slot = getelementptr i64, ptr %buf, i64 %depth
    store i64 %lr_int, ptr %slot, align 8
    %next_depth = add i64 %depth, 1
    ; Walk to next frame
    %next_fp = load ptr, ptr %cur_fp, align 8
    ; Safety: ensure we're walking up the stack (FP should increase)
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

; =====================================================================
; __vela_prof_resolve_addr — resolve address to function name via dladdr
; =====================================================================
;
; dladdr fills a Dl_info struct:
;   struct Dl_info {
;       const char *dli_fname;    // offset 0: pathname of shared object
;       void       *dli_fbase;    // offset 8: base address of shared object
;       const char *dli_sname;    // offset 16: name of nearest symbol
;       void       *dli_saddr;    // offset 24: address of nearest symbol
;   };

define ptr @__vela_prof_resolve_addr(i64 %addr) {
entry:
    ; Allocate Dl_info on stack (32 bytes)
    %info = alloca [32 x i8], align 8
    %addr_ptr = inttoptr i64 %addr to ptr
    %rc = call i32 @dladdr(ptr %addr_ptr, ptr %info)
    %failed = icmp eq i32 %rc, 0
    br i1 %failed, label %ret_empty, label %check_name

check_name:
    ; Read dli_sname (offset 16)
    %sname_ptr = getelementptr i8, ptr %info, i64 16
    %sname = load ptr, ptr %sname_ptr, align 8
    %name_null = icmp eq ptr %sname, null
    br i1 %name_null, label %ret_empty, label %make_string

make_string:
    ; Get C string length
    %clen_raw = call i64 @strlen(ptr %sname)
    ; Allocate Vela string: 8 (length) + clen + 1 (null terminator)
    %alloc_size = add i64 %clen_raw, 9
    %raw = call ptr @malloc(i64 %alloc_size)
    %is_oom = icmp eq ptr %raw, null
    br i1 %is_oom, label %ret_empty, label %fill

fill:
    ; Write length prefix
    store i64 %clen_raw, ptr %raw, align 8
    ; Copy string content
    %body = getelementptr i8, ptr %raw, i64 8
    call void @llvm.memcpy.p0.p0.i64(ptr %body, ptr %sname, i64 %clen_raw, i1 false)
    ; Null terminate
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
