; json_pool.ll — Structural handle buffer pool for JSON parser.
; Single-threaded pool with 4 slots. Avoids mmap syscall on repeated parses.
; Layout: each slot stores (handle_ptr, capacity) pair.

@json_pool_handles = internal global [4 x i64] zeroinitializer, align 8
@json_pool_caps = internal global [4 x i64] zeroinitializer, align 8
@json_pool_count = internal global i64 0, align 8

; __json_pool_acquire(min_cap) -> handle (or 0 if none available)
; Searches pool for a handle with capacity >= min_cap.
; If found, removes it from pool and returns it (with count reset to 0).
define i64 @__json_pool_acquire(i64 %min_cap) {
entry:
  %n = load i64, ptr @json_pool_count, align 8
  %empty = icmp eq i64 %n, 0
  br i1 %empty, label %miss, label %search

search:
  br label %loop

loop:
  %i = phi i64 [0, %search], [%i_next, %cont]
  %done = icmp sge i64 %i, %n
  br i1 %done, label %miss, label %check

check:
  %cap_ptr = getelementptr [4 x i64], ptr @json_pool_caps, i64 0, i64 %i
  %cap = load i64, ptr %cap_ptr, align 8
  %fits = icmp sge i64 %cap, %min_cap
  br i1 %fits, label %found, label %cont

cont:
  %i_next = add i64 %i, 1
  br label %loop

found:
  ; Get the handle
  %h_ptr = getelementptr [4 x i64], ptr @json_pool_handles, i64 0, i64 %i
  %handle = load i64, ptr %h_ptr, align 8

  ; Remove from pool: swap with last entry, decrement count
  %last_idx = sub i64 %n, 1
  %is_last = icmp eq i64 %i, %last_idx
  br i1 %is_last, label %shrink, label %swap

swap:
  ; Copy last entry into slot i
  %last_h_ptr = getelementptr [4 x i64], ptr @json_pool_handles, i64 0, i64 %last_idx
  %last_c_ptr = getelementptr [4 x i64], ptr @json_pool_caps, i64 0, i64 %last_idx
  %last_h = load i64, ptr %last_h_ptr, align 8
  %last_c = load i64, ptr %last_c_ptr, align 8
  store i64 %last_h, ptr %h_ptr, align 8
  store i64 %last_c, ptr %cap_ptr, align 8
  br label %shrink

shrink:
  store i64 %last_idx, ptr @json_pool_count, align 8

  ; Reset count to 0 in the handle
  %buf = inttoptr i64 %handle to ptr
  store i64 0, ptr %buf, align 8

  ret i64 %handle

miss:
  ret i64 0
}

; __json_pool_release(handle, cap) -> void
; Returns a handle to the pool. If pool is full (4 slots), keeps the largest 4.
; Guards against double-release: if handle is already in pool, no-op.
; Note: evicted/discarded handles are not freed (no munmap available in Vela
; runtime). OS reclaims on process exit. This is acceptable for a fixed-size
; pool where eviction is rare.
define void @__json_pool_release(i64 %handle, i64 %cap) {
entry:
  ; Guard: reject null handle
  %is_null = icmp eq i64 %handle, 0
  br i1 %is_null, label %done_early, label %dedup_start

dedup_start:
  ; Duplicate check: scan existing entries for this handle
  %n = load i64, ptr @json_pool_count, align 8
  br label %dedup_loop

dedup_loop:
  %di = phi i64 [0, %dedup_start], [%di_next, %dedup_cont]
  %di_done = icmp sge i64 %di, %n
  br i1 %di_done, label %no_dup, label %dedup_check

dedup_check:
  %dh_ptr = getelementptr [4 x i64], ptr @json_pool_handles, i64 0, i64 %di
  %dh = load i64, ptr %dh_ptr, align 8
  %is_dup = icmp eq i64 %dh, %handle
  br i1 %is_dup, label %done_early, label %dedup_cont

dedup_cont:
  %di_next = add i64 %di, 1
  br label %dedup_loop

no_dup:
  %full = icmp sge i64 %n, 4
  br i1 %full, label %try_replace, label %store

store:
  ; Pool has room, just append
  %h_ptr = getelementptr [4 x i64], ptr @json_pool_handles, i64 0, i64 %n
  %c_ptr = getelementptr [4 x i64], ptr @json_pool_caps, i64 0, i64 %n
  store i64 %handle, ptr %h_ptr, align 8
  store i64 %cap, ptr %c_ptr, align 8
  %n1 = add i64 %n, 1
  store i64 %n1, ptr @json_pool_count, align 8
  ret void

try_replace:
  ; Pool is full. Find smallest entry; if new cap > smallest, replace it.
  br label %find_min

find_min:
  %min_idx = phi i64 [0, %try_replace], [%new_min_idx, %fm_cont]
  %min_cap = phi i64 [9223372036854775807, %try_replace], [%new_min_cap, %fm_cont]
  %fi = phi i64 [0, %try_replace], [%fi_next, %fm_cont]
  %fi_done = icmp sge i64 %fi, 4
  br i1 %fi_done, label %decide, label %fm_check

fm_check:
  %fc_ptr = getelementptr [4 x i64], ptr @json_pool_caps, i64 0, i64 %fi
  %fc = load i64, ptr %fc_ptr, align 8
  %smaller = icmp slt i64 %fc, %min_cap
  br i1 %smaller, label %fm_update, label %fm_cont

fm_update:
  br label %fm_cont

fm_cont:
  %new_min_idx = phi i64 [%fi, %fm_update], [%min_idx, %fm_check]
  %new_min_cap = phi i64 [%fc, %fm_update], [%min_cap, %fm_check]
  %fi_next = add i64 %fi, 1
  br label %find_min

decide:
  ; Replace smallest if new cap is bigger
  %better = icmp sgt i64 %cap, %min_cap
  br i1 %better, label %replace, label %discard

replace:
  %rh_ptr = getelementptr [4 x i64], ptr @json_pool_handles, i64 0, i64 %min_idx
  %rc_ptr = getelementptr [4 x i64], ptr @json_pool_caps, i64 0, i64 %min_idx
  store i64 %handle, ptr %rh_ptr, align 8
  store i64 %cap, ptr %rc_ptr, align 8
  ret void

discard:
  ; New handle is smaller than all pool entries — not freed (no munmap).
  ; OS reclaims on process exit; acceptable for fixed 4-slot pool.
  ret void

done_early:
  ; Null handle or duplicate — no-op
  ret void
}

; __json_pool_size() -> i64
; Returns current number of pooled handles (for diagnostics).
define i64 @__json_pool_size() {
  %n = load i64, ptr @json_pool_count, align 8
  ret i64 %n
}
