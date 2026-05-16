; prof_cpu_darwin.ll — Signal-based CPU profiler for macOS (AArch64).
;
; DEC-054 (P1-A). Uses SIGPROF + setitimer(ITIMER_PROF) for timer-based
; CPU sampling. On each SIGPROF, the handler captures a stack trace into
; a pre-allocated ring buffer via __vela_prof_capture_stack (P0-A).
;
; macOS struct layouts:
;   sigaction (16 bytes):
;     [0..8)   sa_handler/sa_sigaction (ptr)
;     [8..12)  sa_mask (sigset_t = uint32_t)
;     [12..16) sa_flags (int)
;
;   timeval (16 bytes on 64-bit):
;     [0..8)   tv_sec (long)
;     [8..12)  tv_usec (__darwin_suseconds_t = int32_t)
;     [12..16) padding
;
;   itimerval (32 bytes):
;     [0..16)  it_interval (timeval)
;     [16..32) it_value (timeval)
;
; Constants:
;   SIGPROF     = 27
;   ITIMER_PROF = 2
;   SA_SIGINFO  = 0x40
;   SA_RESTART  = 0x02
;   MAP_PRIVATE = 0x0002
;   MAP_ANON    = 0x1000
;   PROT_READ   = 0x01
;   PROT_WRITE  = 0x02
;
; Public ABI:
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

; Ring buffer parameters: 4096 slots, 32 frames max per sample
; Slot layout: [depth:i64][addr0:i64]...[addr31:i64] = 33 * 8 = 264 bytes
; Total ring: 4096 * 264 = 1,081,344 bytes (~1 MB)

@__prof_ring       = internal global ptr null
@__prof_ring_size  = internal global i64 0
@__prof_write_idx  = internal global i64 0
@__prof_sample_cnt = internal global i64 0
@__prof_active     = internal global i64 0

; =====================================================================
; Signal handler — called by kernel on SIGPROF delivery
; Must be async-signal-safe: no malloc, no locks, only atomic stores.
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

    ; Slot pointer: ring + idx * 264
    %ring = load ptr, ptr @__prof_ring
    %byte_off = mul i64 %idx, 264
    %slot = getelementptr i8, ptr %ring, i64 %byte_off

    ; Capture stack into slot+8 (slot+0 reserved for depth)
    %buf = getelementptr i8, ptr %slot, i64 8
    %buf_i64 = ptrtoint ptr %buf to i64
    %depth = call i64 @__vela_prof_capture_stack(i64 %buf_i64, i64 32)

    ; Store depth at slot[0]
    store i64 %depth, ptr %slot

    ; Increment sample count (release so readers see slot data)
    %old_cnt = atomicrmw add ptr @__prof_sample_cnt, i64 1 release, align 8
    br label %ret

ret:
    ret void
}

; =====================================================================
; __vela_prof_cpu_start — begin CPU profiling at the given frequency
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
    ; Allocate ring buffer via mmap (4096 slots * 264 bytes)
    %buf_size = mul i64 4096, 264
    ; mmap(NULL, size, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANON, -1, 0)
    %ring = call ptr @mmap(ptr null, i64 %buf_size, i32 3, i32 4098, i32 -1, i64 0)
    ; 3 = PROT_READ|PROT_WRITE, 4098 = 0x1002 = MAP_PRIVATE|MAP_ANON (macOS)

    ; Check mmap failure (MAP_FAILED = -1 as ptr)
    %ring_i64 = ptrtoint ptr %ring to i64
    %mmap_fail = icmp eq i64 %ring_i64, -1
    br i1 %mmap_fail, label %ret, label %mmap_ok

mmap_ok:
    ; Initialize ring buffer to zero
    call void @llvm.memset.p0.i64(ptr %ring, i8 0, i64 %buf_size, i1 false)

    ; Store globals
    store ptr %ring, ptr @__prof_ring
    store i64 4096, ptr @__prof_ring_size
    store atomic i64 0, ptr @__prof_write_idx release, align 8
    store atomic i64 0, ptr @__prof_sample_cnt release, align 8
    store atomic i64 1, ptr @__prof_active release, align 8

    ; Install SIGPROF handler via sigaction
    ; macOS sigaction struct: 16 bytes
    %sa = alloca [16 x i8], align 8
    call void @llvm.memset.p0.i64(ptr %sa, i8 0, i64 16, i1 false)
    ; sa_handler at offset 0
    store ptr @__vela_prof_cpu_handler, ptr %sa, align 8
    ; sa_flags at offset 12: SA_SIGINFO(0x40) | SA_RESTART(0x02) = 0x42
    %flags_ptr = getelementptr i8, ptr %sa, i64 12
    store i32 66, ptr %flags_ptr, align 4

    ; sigaction(SIGPROF=27, &sa, NULL)
    call i32 @sigaction(i32 27, ptr %sa, ptr null)

    ; Set up timer: itimerval (32 bytes on macOS)
    ; For hz frequency: interval = 1/hz seconds
    ; tv_sec = 0, tv_usec = 1000000/hz
    %timer = alloca [32 x i8], align 8
    call void @llvm.memset.p0.i64(ptr %timer, i8 0, i64 32, i1 false)

    %usec = udiv i64 1000000, %hz
    %usec_i32 = trunc i64 %usec to i32

    ; it_interval.tv_usec at offset 8 (i32 on macOS)
    %ival_usec = getelementptr i8, ptr %timer, i64 8
    store i32 %usec_i32, ptr %ival_usec, align 4

    ; it_value.tv_usec at offset 24 (i32 on macOS)
    %val_usec = getelementptr i8, ptr %timer, i64 24
    store i32 %usec_i32, ptr %val_usec, align 4

    ; setitimer(ITIMER_PROF=2, &timer, NULL)
    call i32 @setitimer(i32 2, ptr %timer, ptr null)

    br label %ret

ret:
    ret void
}

; =====================================================================
; __vela_prof_cpu_stop — stop CPU profiling, return sample count
; =====================================================================

define i64 @__vela_prof_cpu_stop() {
entry:
    ; Stop timer: setitimer(ITIMER_PROF, {0,0,0,0}, NULL)
    %timer = alloca [32 x i8], align 8
    call void @llvm.memset.p0.i64(ptr %timer, i8 0, i64 32, i1 false)
    call i32 @setitimer(i32 2, ptr %timer, ptr null)

    ; Mark inactive
    store atomic i64 0, ptr @__prof_active release, align 8

    ; Return sample count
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

    ; Copy addresses: slot+8 → out_buf, depth * 8 bytes
    %src = getelementptr i8, ptr %slot, i64 8
    %copy_size = mul i64 %depth, 8
    call void @llvm.memcpy.p0.p0.i64(ptr %out_buf, ptr %src, i64 %copy_size, i1 false)

    ret i64 %depth

ret_zero:
    ret i64 0
}
