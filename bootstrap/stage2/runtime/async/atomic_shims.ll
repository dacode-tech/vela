; async/atomic_shims.ll - LLVM atomic operation shims for Vela sync primitives
;
; Provides real LLVM atomic instructions (atomicrmw, cmpxchg, fence) that
; cannot be expressed in Vela source. sync.vl will call these via extern
; declarations once the module FFI bridge is wired up.
;
; All functions use the velac1 i64 ABI: pointers as i64, bools as i64.
; Memory ordering is passed as i64: 0=relaxed, 1=acquire, 2=release,
; 3=acq_rel, 4=seq_cst. Invalid orderings default to seq_cst.

define i64 @__vela_atomic_load_u64(i64 %ptr_raw, i64 %ordering) {
entry:
  %ptr = inttoptr i64 %ptr_raw to ptr
  switch i64 %ordering, label %seqcst [i64 0, label %monotonic i64 1, label %acquire]
monotonic:
  %v0 = load atomic i64, ptr %ptr monotonic, align 8
  ret i64 %v0
acquire:
  %v1 = load atomic i64, ptr %ptr acquire, align 8
  ret i64 %v1
seqcst:
  %v2 = load atomic i64, ptr %ptr seq_cst, align 8
  ret i64 %v2
}

define void @__vela_atomic_store_u64(i64 %ptr_raw, i64 %val, i64 %ordering) {
entry:
  %ptr = inttoptr i64 %ptr_raw to ptr
  switch i64 %ordering, label %seqcst [i64 0, label %monotonic i64 2, label %release]
monotonic:
  store atomic i64 %val, ptr %ptr monotonic, align 8
  ret void
release:
  store atomic i64 %val, ptr %ptr release, align 8
  ret void
seqcst:
  store atomic i64 %val, ptr %ptr seq_cst, align 8
  ret void
}

define i64 @__vela_atomic_fetch_add_u64(i64 %ptr_raw, i64 %val, i64 %ordering) {
entry:
  %ptr = inttoptr i64 %ptr_raw to ptr
  switch i64 %ordering, label %seqcst [i64 0, label %monotonic i64 1, label %acquire i64 2, label %release i64 3, label %acqrel]
monotonic:
  %v0 = atomicrmw add ptr %ptr, i64 %val monotonic, align 8
  ret i64 %v0
acquire:
  %v1 = atomicrmw add ptr %ptr, i64 %val acquire, align 8
  ret i64 %v1
release:
  %v2 = atomicrmw add ptr %ptr, i64 %val release, align 8
  ret i64 %v2
acqrel:
  %v3 = atomicrmw add ptr %ptr, i64 %val acq_rel, align 8
  ret i64 %v3
seqcst:
  %v4 = atomicrmw add ptr %ptr, i64 %val seq_cst, align 8
  ret i64 %v4
}

define i64 @__vela_atomic_fetch_sub_u64(i64 %ptr_raw, i64 %val, i64 %ordering) {
entry:
  %ptr = inttoptr i64 %ptr_raw to ptr
  switch i64 %ordering, label %seqcst [i64 0, label %monotonic i64 1, label %acquire i64 2, label %release i64 3, label %acqrel]
monotonic:
  %v0 = atomicrmw sub ptr %ptr, i64 %val monotonic, align 8
  ret i64 %v0
acquire:
  %v1 = atomicrmw sub ptr %ptr, i64 %val acquire, align 8
  ret i64 %v1
release:
  %v2 = atomicrmw sub ptr %ptr, i64 %val release, align 8
  ret i64 %v2
acqrel:
  %v3 = atomicrmw sub ptr %ptr, i64 %val acq_rel, align 8
  ret i64 %v3
seqcst:
  %v4 = atomicrmw sub ptr %ptr, i64 %val seq_cst, align 8
  ret i64 %v4
}

define i64 @__vela_atomic_cmpxchg_u64(i64 %ptr_raw, i64 %expected, i64 %desired, i64 %success_ord, i64 %fail_ord) {
entry:
  %ptr = inttoptr i64 %ptr_raw to ptr
  switch i64 %success_ord, label %s_seqcst [i64 0, label %s_monotonic i64 1, label %s_acquire i64 2, label %s_release i64 3, label %s_acqrel]
s_monotonic:
  %r0 = cmpxchg ptr %ptr, i64 %expected, i64 %desired monotonic monotonic, align 8
  br label %done0
s_acquire:
  switch i64 %fail_ord, label %sa_acquire [i64 0, label %sa_monotonic]
sa_monotonic:
  %r1 = cmpxchg ptr %ptr, i64 %expected, i64 %desired acquire monotonic, align 8
  br label %done1
sa_acquire:
  %r2 = cmpxchg ptr %ptr, i64 %expected, i64 %desired acquire acquire, align 8
  br label %done1
s_release:
  %r3 = cmpxchg ptr %ptr, i64 %expected, i64 %desired release monotonic, align 8
  br label %done3
s_acqrel:
  switch i64 %fail_ord, label %sar_acquire [i64 0, label %sar_monotonic i64 1, label %sar_acquire]
sar_monotonic:
  %r4 = cmpxchg ptr %ptr, i64 %expected, i64 %desired acq_rel monotonic, align 8
  br label %done4
sar_acquire:
  %r5 = cmpxchg ptr %ptr, i64 %expected, i64 %desired acq_rel acquire, align 8
  br label %done4
s_seqcst:
  switch i64 %fail_ord, label %ss_seqcst [i64 0, label %ss_monotonic i64 1, label %ss_acquire i64 4, label %ss_seqcst]
ss_monotonic:
  %r6 = cmpxchg ptr %ptr, i64 %expected, i64 %desired seq_cst monotonic, align 8
  br label %done6
ss_acquire:
  %r7 = cmpxchg ptr %ptr, i64 %expected, i64 %desired seq_cst acquire, align 8
  br label %done6
ss_seqcst:
  %r8 = cmpxchg ptr %ptr, i64 %expected, i64 %desired seq_cst seq_cst, align 8
  br label %done6
done0:
  %ok0 = extractvalue { i64, i1 } %r0, 1
  %ret0 = zext i1 %ok0 to i64
  ret i64 %ret0
done1:
  %res1 = phi { i64, i1 } [%r1, %sa_monotonic], [%r2, %sa_acquire]
  %ok1 = extractvalue { i64, i1 } %res1, 1
  %ret1 = zext i1 %ok1 to i64
  ret i64 %ret1
done3:
  %ok3 = extractvalue { i64, i1 } %r3, 1
  %ret3 = zext i1 %ok3 to i64
  ret i64 %ret3
done4:
  %res4 = phi { i64, i1 } [%r4, %sar_monotonic], [%r5, %sar_acquire]
  %ok4 = extractvalue { i64, i1 } %res4, 1
  %ret4 = zext i1 %ok4 to i64
  ret i64 %ret4
done6:
  %res6 = phi { i64, i1 } [%r6, %ss_monotonic], [%r7, %ss_acquire], [%r8, %ss_seqcst]
  %ok6 = extractvalue { i64, i1 } %res6, 1
  %ret6 = zext i1 %ok6 to i64
  ret i64 %ret6
}

define i64 @__vela_atomic_load_bool(i64 %ptr_raw, i64 %ordering) {
entry:
  %ptr = inttoptr i64 %ptr_raw to ptr
  switch i64 %ordering, label %seqcst [i64 0, label %monotonic i64 1, label %acquire]
monotonic:
  %v0 = load atomic i8, ptr %ptr monotonic, align 1
  %r0 = zext i8 %v0 to i64
  ret i64 %r0
acquire:
  %v1 = load atomic i8, ptr %ptr acquire, align 1
  %r1 = zext i8 %v1 to i64
  ret i64 %r1
seqcst:
  %v2 = load atomic i8, ptr %ptr seq_cst, align 1
  %r2 = zext i8 %v2 to i64
  ret i64 %r2
}

define void @__vela_atomic_store_bool(i64 %ptr_raw, i64 %val, i64 %ordering) {
entry:
  %ptr = inttoptr i64 %ptr_raw to ptr
  %v8 = trunc i64 %val to i8
  switch i64 %ordering, label %seqcst [i64 0, label %monotonic i64 2, label %release]
monotonic:
  store atomic i8 %v8, ptr %ptr monotonic, align 1
  ret void
release:
  store atomic i8 %v8, ptr %ptr release, align 1
  ret void
seqcst:
  store atomic i8 %v8, ptr %ptr seq_cst, align 1
  ret void
}

define i64 @__vela_atomic_swap_bool(i64 %ptr_raw, i64 %val, i64 %ordering) {
entry:
  %ptr = inttoptr i64 %ptr_raw to ptr
  %v8 = trunc i64 %val to i8
  switch i64 %ordering, label %seqcst [i64 0, label %monotonic i64 1, label %acquire i64 2, label %release i64 3, label %acqrel]
monotonic:
  %o0 = atomicrmw xchg ptr %ptr, i8 %v8 monotonic, align 1
  %r0 = zext i8 %o0 to i64
  ret i64 %r0
acquire:
  %o1 = atomicrmw xchg ptr %ptr, i8 %v8 acquire, align 1
  %r1 = zext i8 %o1 to i64
  ret i64 %r1
release:
  %o2 = atomicrmw xchg ptr %ptr, i8 %v8 release, align 1
  %r2 = zext i8 %o2 to i64
  ret i64 %r2
acqrel:
  %o3 = atomicrmw xchg ptr %ptr, i8 %v8 acq_rel, align 1
  %r3 = zext i8 %o3 to i64
  ret i64 %r3
seqcst:
  %o4 = atomicrmw xchg ptr %ptr, i8 %v8 seq_cst, align 1
  %r4 = zext i8 %o4 to i64
  ret i64 %r4
}

define void @__vela_atomic_fence(i64 %ordering) {
entry:
  switch i64 %ordering, label %seqcst [i64 1, label %acquire i64 2, label %release i64 3, label %acqrel i64 4, label %seqcst]
acquire:
  fence acquire
  ret void
release:
  fence release
  ret void
acqrel:
  fence acq_rel
  ret void
seqcst:
  fence seq_cst
  ret void
}
