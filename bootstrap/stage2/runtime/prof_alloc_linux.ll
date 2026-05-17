; prof_alloc_linux.ll — Allocation profiler runtime for Linux (AArch64 + x86-64).
;
; DEC-054 (P2-A). Records allocation events (size + stack trace) into a
; pre-allocated ring buffer. Uses sampling (1-in-N) to keep overhead low.
;
; Ring buffer layout: same as CPU profiler but slot[0] = alloc_size.
;   Slot (264 bytes): [size:i64][depth:i64][addr0..addr31:i64]
;   Ring: 8192 slots * 264 = 2,162,688 bytes (~2 MB)
;
; Public ABI:
;   void @__vela_prof_alloc_start(i64 %rate)
;   i64  @__vela_prof_alloc_stop()
;   void @__vela_prof_alloc_record(i64 %size)
;   i64  @__vela_prof_alloc_sample_count()
;   i64  @__vela_prof_alloc_read_sample(i64 %idx, i64 %out_buf)
;   i64  @__vela_prof_alloc_total_bytes()

declare ptr @mmap(ptr, i64, i32, i32, i32, i64)
declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
declare i64 @__vela_prof_capture_stack(i64, i64)

@__alloc_ring       = internal global ptr null
@__alloc_ring_size  = internal global i64 0
@__alloc_write_idx  = internal global i64 0
@__alloc_sample_cnt = internal global i64 0
@__alloc_call_cnt   = internal global i64 0
@__alloc_total_bytes = internal global i64 0
@__alloc_active     = internal global i64 0
@__alloc_rate       = internal global i64 1

; =====================================================================
; __vela_prof_alloc_start — begin allocation profiling
;   rate: record every Nth allocation (1 = all, 100 = 1%, etc.)
; =====================================================================

define void @__vela_prof_alloc_start(i64 %rate) {
entry:
    %rate_low = icmp slt i64 %rate, 1
    br i1 %rate_low, label %ret, label %check_active

check_active:
    %already = load atomic i64, ptr @__alloc_active acquire, align 8
    %is_active = icmp ne i64 %already, 0
    br i1 %is_active, label %ret, label %do_start

do_start:
    ; Allocate ring buffer: 8192 slots * 264 bytes
    %buf_size = mul i64 8192, 264
    %ring = call ptr @mmap(ptr null, i64 %buf_size, i32 3, i32 34, i32 -1, i64 0)

    %ring_i64 = ptrtoint ptr %ring to i64
    %mmap_fail = icmp eq i64 %ring_i64, -1
    br i1 %mmap_fail, label %ret, label %mmap_ok

mmap_ok:
    call void @llvm.memset.p0.i64(ptr %ring, i8 0, i64 %buf_size, i1 false)

    store ptr %ring, ptr @__alloc_ring
    store i64 8192, ptr @__alloc_ring_size
    store atomic i64 0, ptr @__alloc_write_idx release, align 8
    store atomic i64 0, ptr @__alloc_sample_cnt release, align 8
    store atomic i64 0, ptr @__alloc_call_cnt release, align 8
    store atomic i64 0, ptr @__alloc_total_bytes release, align 8
    store i64 %rate, ptr @__alloc_rate
    store atomic i64 1, ptr @__alloc_active release, align 8
    br label %ret

ret:
    ret void
}

; =====================================================================
; __vela_prof_alloc_stop — stop profiling, return sample count
; =====================================================================

define i64 @__vela_prof_alloc_stop() {
entry:
    store atomic i64 0, ptr @__alloc_active release, align 8
    %count = load atomic i64, ptr @__alloc_sample_cnt acquire, align 8
    ret i64 %count
}

; =====================================================================
; __vela_prof_alloc_record — record an allocation of `size` bytes
;   Called after __vela_page_alloc or similar. Checks sampling rate
;   and records stack trace + size into ring buffer if sampled.
; =====================================================================

define void @__vela_prof_alloc_record(i64 %size) {
entry:
    %active = load atomic i64, ptr @__alloc_active acquire, align 8
    %not_active = icmp eq i64 %active, 0
    br i1 %not_active, label %ret, label %do_record

do_record:
    ; Increment call counter and total bytes (always, even if not sampled)
    %old_calls = load atomic i64, ptr @__alloc_call_cnt acquire, align 8
    %new_calls = add i64 %old_calls, 1
    store atomic i64 %new_calls, ptr @__alloc_call_cnt release, align 8

    %old_bytes = load atomic i64, ptr @__alloc_total_bytes acquire, align 8
    %new_bytes = add i64 %old_bytes, %size
    store atomic i64 %new_bytes, ptr @__alloc_total_bytes release, align 8

    ; Check sampling: record if (call_count % rate) == 0
    %rate = load i64, ptr @__alloc_rate
    %mod = urem i64 %new_calls, %rate
    %skip = icmp ne i64 %mod, 0
    br i1 %skip, label %ret, label %sample

sample:
    ; Capture stack trace into a temp buffer on the stack
    %stack_buf = alloca [256 x i8], align 8
    %stack_i64 = ptrtoint ptr %stack_buf to i64
    %depth = call i64 @__vela_prof_capture_stack(i64 %stack_i64, i64 32)

    ; Write into ring buffer
    %ring = load ptr, ptr @__alloc_ring
    %ring_null = icmp eq ptr %ring, null
    br i1 %ring_null, label %ret, label %write_ring

write_ring:
    %ring_size = load i64, ptr @__alloc_ring_size
    %widx = load atomic i64, ptr @__alloc_write_idx acquire, align 8
    %ring_idx = urem i64 %widx, %ring_size
    %byte_off = mul i64 %ring_idx, 264

    %slot = getelementptr i8, ptr %ring, i64 %byte_off

    ; slot[0] = alloc size
    store i64 %size, ptr %slot, align 8

    ; slot[8] = stack depth
    %depth_ptr = getelementptr i8, ptr %slot, i64 8
    store i64 %depth, ptr %depth_ptr, align 8

    ; slot[16..] = stack frames (copy depth * 8 bytes)
    %frames_dst = getelementptr i8, ptr %slot, i64 16
    %copy_size = mul i64 %depth, 8
    call void @llvm.memcpy.p0.p0.i64(ptr %frames_dst, ptr %stack_buf, i64 %copy_size, i1 false)

    ; Advance write index and sample count
    %new_widx = add i64 %widx, 1
    store atomic i64 %new_widx, ptr @__alloc_write_idx release, align 8
    %old_cnt = load atomic i64, ptr @__alloc_sample_cnt acquire, align 8
    %new_cnt = add i64 %old_cnt, 1
    store atomic i64 %new_cnt, ptr @__alloc_sample_cnt release, align 8
    br label %ret

ret:
    ret void
}

; =====================================================================
; __vela_prof_alloc_sample_count — get recorded sample count
; =====================================================================

define i64 @__vela_prof_alloc_sample_count() {
entry:
    %count = load atomic i64, ptr @__alloc_sample_cnt acquire, align 8
    ret i64 %count
}

; =====================================================================
; __vela_prof_alloc_total_bytes — get total allocated bytes (all calls)
; =====================================================================

define i64 @__vela_prof_alloc_total_bytes() {
entry:
    %bytes = load atomic i64, ptr @__alloc_total_bytes acquire, align 8
    ret i64 %bytes
}

; =====================================================================
; __vela_prof_alloc_read_sample — read sample at index
;   Copies [size, addr0, addr1, ..., addr31] into out_buf.
;   Returns stack depth (0 if index out of range).
;   Note: out_buf[0] = alloc size, out_buf[1..depth] = addresses.
; =====================================================================

define i64 @__vela_prof_alloc_read_sample(i64 %idx, i64 %out_buf_i64) {
entry:
    %out_buf = inttoptr i64 %out_buf_i64 to ptr
    %total = load atomic i64, ptr @__alloc_sample_cnt acquire, align 8
    %oob = icmp uge i64 %idx, %total
    br i1 %oob, label %ret_zero, label %read

read:
    %ring = load ptr, ptr @__alloc_ring
    %ring_size = load i64, ptr @__alloc_ring_size
    %ring_idx = urem i64 %idx, %ring_size
    %byte_off = mul i64 %ring_idx, 264

    %slot = getelementptr i8, ptr %ring, i64 %byte_off

    ; Read alloc size from slot[0], store in out_buf[0]
    %alloc_size = load i64, ptr %slot, align 8
    store i64 %alloc_size, ptr %out_buf, align 8

    ; Read depth from slot[8], clamp to 32
    %depth_ptr = getelementptr i8, ptr %slot, i64 8
    %depth_raw = load i64, ptr %depth_ptr, align 8
    %over = icmp ugt i64 %depth_raw, 32
    %depth = select i1 %over, i64 32, i64 %depth_raw

    ; Copy addresses: slot[16..] → out_buf[8..], depth * 8 bytes
    %src = getelementptr i8, ptr %slot, i64 16
    %dst = getelementptr i8, ptr %out_buf, i64 8
    %copy_size = mul i64 %depth, 8
    call void @llvm.memcpy.p0.p0.i64(ptr %dst, ptr %src, i64 %copy_size, i1 false)

    ret i64 %depth

ret_zero:
    ret i64 0
}
