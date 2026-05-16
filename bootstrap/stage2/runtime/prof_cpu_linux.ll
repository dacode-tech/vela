; prof_cpu_linux.ll — Signal-based CPU profiler for Linux (AArch64 + x86-64).
;
; DEC-054 (P1-A). Uses SIGPROF + setitimer(ITIMER_PROF) for timer-based
; CPU sampling. On each SIGPROF, the handler captures a stack trace into
; a pre-allocated ring buffer via __vela_prof_capture_stack (P0-A).
;
; Linux struct layouts (glibc, 64-bit):
;   sigaction (256 bytes, zero-padded):
;     [0..8)     sa_sigaction (ptr)
;     [8..136)   sa_mask (sigset_t = 128 bytes on glibc/musl)
;     [136..140) sa_flags (i32)
;     [140..144) padding
;     [144..152) sa_restorer (ptr, unused)
;
;   timeval (16 bytes on 64-bit):
;     [0..8)   tv_sec (long)
;     [8..16)  tv_usec (long)
;
;   itimerval (32 bytes):
;     [0..16)  it_interval (timeval)
;     [16..32) it_value (timeval)
;
; Constants:
;   SIGPROF     = 27
;   ITIMER_PROF = 2
;   SA_SIGINFO  = 4
;   SA_RESTART  = 0x10000000
;   MAP_PRIVATE = 0x0002
;   MAP_ANONYMOUS = 0x0020
;   PROT_READ   = 0x01
;   PROT_WRITE  = 0x02
;
; Public ABI (same as darwin):
;   void @__vela_prof_cpu_start(i64 %hz)
;   i64  @__vela_prof_cpu_stop()
;   i64  @__vela_prof_cpu_sample_count()
;   i64  @__vela_prof_cpu_read_sample(i64 %idx, i64 %out_buf)

declare i32 @sigaction(i32, ptr, ptr)
declare i32 @setitimer(i32, ptr, ptr)
declare ptr @mmap(ptr, i64, i32, i32, i32, i64)
declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
declare i64 @__vela_prof_capture_stack(i64, i64)

; Ring buffer: 4096 slots × 264 bytes = ~1 MB
; Slot: [depth:i64][addr0..addr31:i64] = 33 * 8 = 264 bytes

@__prof_ring       = internal global ptr null
@__prof_ring_size  = internal global i64 0
@__prof_write_idx  = internal global i64 0
@__prof_sample_cnt = internal global i64 0
@__prof_active     = internal global i64 0

; =====================================================================
; Signal handler — async-signal-safe: no malloc, no locks
; =====================================================================

define internal void @__vela_prof_cpu_handler(i32 %signo, ptr %info, ptr %ucontext) {
entry:
    %active = load atomic i64, ptr @__prof_active acquire, align 8
    %is_active = icmp ne i64 %active, 0
    br i1 %is_active, label %capture, label %ret

capture:
    ; Reserve a slot via atomic increment
    %idx_raw = atomicrmw add ptr @__prof_write_idx, i64 1 acq_rel, align 8
    %ring_size = load i64, ptr @__prof_ring_size
    %idx = urem i64 %idx_raw, %ring_size

    %ring = load ptr, ptr @__prof_ring
    %byte_off = mul i64 %idx, 264
    %slot = getelementptr i8, ptr %ring, i64 %byte_off

    %buf = getelementptr i8, ptr %slot, i64 8
    %buf_i64 = ptrtoint ptr %buf to i64
    %depth = call i64 @__vela_prof_capture_stack(i64 %buf_i64, i64 32)

    store i64 %depth, ptr %slot

    ; Increment sample count (release so readers see slot data)
    %old_cnt = atomicrmw add ptr @__prof_sample_cnt, i64 1 release, align 8
    br label %ret

ret:
    ret void
}

; =====================================================================
; __vela_prof_cpu_start — begin CPU profiling
; =====================================================================

define void @__vela_prof_cpu_start(i64 %hz) {
entry:
    ; Guard: hz must be 1..1000000
    %hz_low = icmp slt i64 %hz, 1
    br i1 %hz_low, label %ret, label %check_high

check_high:
    %hz_high = icmp sgt i64 %hz, 1000000
    br i1 %hz_high, label %ret, label %check_active

check_active:
    ; Prevent double-start (would leak the existing ring buffer)
    %already = load atomic i64, ptr @__prof_active acquire, align 8
    %is_active = icmp ne i64 %already, 0
    br i1 %is_active, label %ret, label %do_start

do_start:
    ; Allocate ring buffer via mmap
    %buf_size = mul i64 4096, 264
    ; mmap flags: PROT_READ|PROT_WRITE=3, MAP_PRIVATE|MAP_ANONYMOUS=0x22
    %ring = call ptr @mmap(ptr null, i64 %buf_size, i32 3, i32 34, i32 -1, i64 0)

    ; Check mmap failure (MAP_FAILED = -1 as ptr)
    %ring_i64 = ptrtoint ptr %ring to i64
    %mmap_fail = icmp eq i64 %ring_i64, -1
    br i1 %mmap_fail, label %ret, label %mmap_ok

mmap_ok:
    call void @llvm.memset.p0.i64(ptr %ring, i8 0, i64 %buf_size, i1 false)

    store ptr %ring, ptr @__prof_ring
    store i64 4096, ptr @__prof_ring_size
    store atomic i64 0, ptr @__prof_write_idx release, align 8
    store atomic i64 0, ptr @__prof_sample_cnt release, align 8
    store atomic i64 1, ptr @__prof_active release, align 8

    ; Install SIGPROF handler via sigaction
    ; Linux glibc sigaction: 256 bytes zero-padded
    %sa = alloca i8, i64 256, align 16
    call void @llvm.memset.p0.i64(ptr %sa, i8 0, i64 256, i1 false)
    ; sa_sigaction at offset 0
    store ptr @__vela_prof_cpu_handler, ptr %sa, align 8
    ; sa_flags at offset 136: SA_SIGINFO(4) | SA_RESTART(0x10000000) = 0x10000004
    %flags_ptr = getelementptr i8, ptr %sa, i64 136
    store i32 268435460, ptr %flags_ptr, align 4

    call i32 @sigaction(i32 27, ptr %sa, ptr null)

    ; Set up itimerval (32 bytes, tv_usec is i64 on Linux)
    %timer = alloca [32 x i8], align 8
    call void @llvm.memset.p0.i64(ptr %timer, i8 0, i64 32, i1 false)

    %usec = udiv i64 1000000, %hz

    ; it_interval.tv_usec at offset 8 (i64 on Linux)
    %ival_usec = getelementptr i8, ptr %timer, i64 8
    store i64 %usec, ptr %ival_usec, align 8

    ; it_value.tv_usec at offset 24 (i64 on Linux)
    %val_usec = getelementptr i8, ptr %timer, i64 24
    store i64 %usec, ptr %val_usec, align 8

    call i32 @setitimer(i32 2, ptr %timer, ptr null)

    br label %ret

ret:
    ret void
}

; =====================================================================
; __vela_prof_cpu_stop — stop profiling, return sample count
; =====================================================================

define i64 @__vela_prof_cpu_stop() {
entry:
    %timer = alloca [32 x i8], align 8
    call void @llvm.memset.p0.i64(ptr %timer, i8 0, i64 32, i1 false)
    call i32 @setitimer(i32 2, ptr %timer, ptr null)

    store atomic i64 0, ptr @__prof_active release, align 8

    %count = load atomic i64, ptr @__prof_sample_cnt acquire, align 8
    ret i64 %count
}

; =====================================================================
; __vela_prof_cpu_sample_count — get current sample count
; =====================================================================

define i64 @__vela_prof_cpu_sample_count() {
entry:
    %count = load atomic i64, ptr @__prof_sample_cnt acquire, align 8
    ret i64 %count
}

; =====================================================================
; __vela_prof_cpu_read_sample — read sample at ring index
;   Ring buffer wraps: absolute idx maps to idx % ring_size.
;   Copies frame addresses into out_buf (must hold 32 i64 values).
;   Returns stack depth (0 if index out of range).
; =====================================================================

define i64 @__vela_prof_cpu_read_sample(i64 %idx, i64 %out_buf_i64) {
entry:
    %out_buf = inttoptr i64 %out_buf_i64 to ptr
    %total = load atomic i64, ptr @__prof_sample_cnt acquire, align 8
    %oob = icmp uge i64 %idx, %total
    br i1 %oob, label %ret_zero, label %read

read:
    %ring = load ptr, ptr @__prof_ring
    %ring_size = load i64, ptr @__prof_ring_size
    %ring_idx = urem i64 %idx, %ring_size
    %byte_off = mul i64 %ring_idx, 264
    %slot = getelementptr i8, ptr %ring, i64 %byte_off

    ; Read depth from slot[0], clamp to 32 for safety
    %depth_raw = load i64, ptr %slot
    %over = icmp ugt i64 %depth_raw, 32
    %depth = select i1 %over, i64 32, i64 %depth_raw

    %src = getelementptr i8, ptr %slot, i64 8
    %copy_size = mul i64 %depth, 8
    call void @llvm.memcpy.p0.p0.i64(ptr %out_buf, ptr %src, i64 %copy_size, i1 false)

    ret i64 %depth

ret_zero:
    ret i64 0
}
