; ModuleID = 'bootstrap/stage2/src/runtime/thread/tls.vl'
source_filename = "bootstrap/stage2/src/runtime/thread/tls.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TLS_SLOT_NONE = constant i64 0
@FIRST_TLS_SLOT_ID = constant i64 1
@MAX_TLS_SLOTS = constant i64 256
@TLS_VALUE_UNSET = constant i64 0
@.vstr = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Uninitialized\00" }>
@.vstr.1 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Initialized\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Destroyed\00" }>
@.vstr.3 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"TlsSlot(id=\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", name=\00" }>
@.vstr.5 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", state=\00" }>
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", thread=\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"inactive\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"active\00" }>
@.vstr.10 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"TlsRegistry(thread=\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", slots=\00" }>
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"invalid\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"valid\00" }>
@.vstr.16 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"TlsArena(thread=\00" }>
@.vstr.17 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c", allocated=\00" }>
@.vstr.18 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", resets=\00" }>
@.vstr.19 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @TlsState.Uninitialized() {
entry:
  ret i64 0
}

define i64 @TlsState.Initialized() {
entry:
  ret i64 1
}

define i64 @TlsState.Destroyed() {
entry:
  ret i64 2
}

define i64 @TlsSlot.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @TlsSlot.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsSlot.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @TlsSlot.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsSlot.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @TlsSlot.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsSlot.__field_get_thread_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %thread_id = load i64, ptr %f.ptr, align 8
  ret i64 %thread_id
}

define i64 @TlsSlot.__field_set_thread_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsSlot.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TlsSlot.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsRegistry.__field_get_slots(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %slots = load i64, ptr %f.ptr, align 8
  ret i64 %slots
}

define i64 @TlsRegistry.__field_set_slots(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsRegistry.__field_get_thread_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %thread_id = load i64, ptr %f.ptr, align 8
  ret i64 %thread_id
}

define i64 @TlsRegistry.__field_set_thread_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsRegistry.__field_get_next_slot_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %next_slot_id = load i64, ptr %f.ptr, align 8
  ret i64 %next_slot_id
}

define i64 @TlsRegistry.__field_set_next_slot_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsRegistry.__field_get_is_active(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_active = load i64, ptr %f.ptr, align 8
  ret i64 %is_active
}

define i64 @TlsRegistry.__field_set_is_active(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsArena.__field_get_thread_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %thread_id = load i64, ptr %f.ptr, align 8
  ret i64 %thread_id
}

define i64 @TlsArena.__field_set_thread_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsArena.__field_get_bytes_allocated(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %bytes_allocated = load i64, ptr %f.ptr, align 8
  ret i64 %bytes_allocated
}

define i64 @TlsArena.__field_set_bytes_allocated(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsArena.__field_get_reset_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %reset_count = load i64, ptr %f.ptr, align 8
  ret i64 %reset_count
}

define i64 @TlsArena.__field_set_reset_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsArena.__field_get_is_valid(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_valid = load i64, ptr %f.ptr, align 8
  ret i64 %is_valid
}

define i64 @TlsArena.__field_set_is_valid(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @tls_state_name(i64 %0) !dbg !2 {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 8
  %state1 = load i64, ptr %state, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %state1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define i1 @tls_state_is_accessible(i64 %0) !dbg !8 {
entry:
  %state = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %state, align 8, !dbg !5
  %state1 = load i64, ptr %state, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %state1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 1, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  %r.i1 = trunc i64 %match.val to i1, !dbg !9
  ret i1 %r.i1, !dbg !9

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !10

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !9
}

define ptr @new_tls_slot(i64 %0, i64 %1, ptr %2) !dbg !11 {
entry:
  %id = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %id, align 8, !dbg !9
  %thread_id = alloca i64, align 8, !dbg !9
  store i64 %1, ptr %thread_id, align 8, !dbg !9
  %name = alloca ptr, align 8, !dbg !9
  store ptr %2, ptr %name, align 8, !dbg !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !12
  %id1 = load i64, ptr %id, align 8, !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !12
  store i64 %id1, ptr %field, align 8, !dbg !12
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !12
  store i64 0, ptr %field2, align 8, !dbg !12
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !12
  store i64 0, ptr %field3, align 8, !dbg !12
  %thread_id4 = load i64, ptr %thread_id, align 8, !dbg !12
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !12
  store i64 %thread_id4, ptr %field5, align 8, !dbg !12
  %name6 = load ptr, ptr %name, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %name6 to i64, !dbg !12
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !12
  store i64 %v.i64, ptr %field7, align 8, !dbg !12
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !12
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !12
  ret ptr %ret.ptr, !dbg !12
}

declare noalias ptr @malloc(i32)

define i64 @tls_slot_get(ptr %0) !dbg !13 {
entry:
  %slot = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %slot, align 8, !dbg !12
  %slot1 = load ptr, ptr %slot, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %slot1 to i64, !dbg !12
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !12
  %state = load i64, ptr %field, align 8, !dbg !12
  %a.ptr = inttoptr i64 %state to ptr, !dbg !12
  %call = call i1 @tls_state_is_accessible(ptr %a.ptr), !dbg !12
  %p.nat = zext i1 %call to i64, !dbg !12
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !12
  %not = zext i1 %not.cmp to i64, !dbg !12
  %cond = trunc i64 %not to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret i64 0, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %slot2 = load ptr, ptr %slot, align 8, !dbg !15
  %v.i643 = ptrtoint ptr %slot2 to i64, !dbg !15
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !15
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !15
  %value = load i64, ptr %field5, align 8, !dbg !15
  ret i64 %value, !dbg !15
}

define i1 @tls_slot_set(ptr %0, i64 %1) !dbg !16 {
entry:
  %slot = alloca ptr, align 8, !dbg !15
  store ptr %0, ptr %slot, align 8, !dbg !15
  %value = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %value, align 8, !dbg !15
  %slot1 = load ptr, ptr %slot, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %slot1 to i64, !dbg !15
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %state = load i64, ptr %field, align 8, !dbg !15
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %tag = and i64 %state, 255, !dbg !15
  %match.cmp = icmp eq i64 %tag, 2, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.arm2
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  %value3 = load i64, ptr %value, align 8, !dbg !18
  %slot4 = load ptr, ptr %slot, align 8, !dbg !18
  %v.i645 = ptrtoint ptr %slot4 to i64, !dbg !18
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !18
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !18
  store i64 %value3, ptr %field7, align 8, !dbg !18
  %slot8 = load ptr, ptr %slot, align 8, !dbg !19
  %v.i649 = ptrtoint ptr %slot8 to i64, !dbg !19
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !19
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !19
  store i64 1, ptr %field11, align 8, !dbg !19
  ret i1 true, !dbg !20

match.arm:                                        ; preds = %entry
  ret i1 false, !dbg !17

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !17

match.arm2:                                       ; preds = %match.next
  br label %match.end, !dbg !17
}

define i1 @tls_slot_is_initialized(ptr %0) !dbg !21 {
entry:
  %slot = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %slot, align 8, !dbg !20
  %slot1 = load ptr, ptr %slot, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %slot1 to i64, !dbg !22
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !22
  %state = load i64, ptr %field, align 8, !dbg !22
  %a.ptr = inttoptr i64 %state to ptr, !dbg !22
  %call = call i1 @tls_state_is_accessible(ptr %a.ptr), !dbg !22
  %p.nat = zext i1 %call to i64, !dbg !22
  %r.i1 = trunc i64 %p.nat to i1, !dbg !22
  ret i1 %r.i1, !dbg !22
}

define void @tls_slot_destroy(ptr %0) !dbg !23 {
entry:
  %slot = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %slot, align 8, !dbg !22
  %slot1 = load ptr, ptr %slot, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %slot1 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !24
  store i64 0, ptr %field, align 8, !dbg !24
  %slot2 = load ptr, ptr %slot, align 8, !dbg !25
  %v.i643 = ptrtoint ptr %slot2 to i64, !dbg !25
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !25
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !25
  store i64 2, ptr %field5, align 8, !dbg !25
  ret void, !dbg !25
}

define ptr @tls_slot_summary(ptr %0) !dbg !26 {
entry:
  %slot = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %slot, align 8, !dbg !25
  %slot1 = load ptr, ptr %slot, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %slot1 to i64, !dbg !30
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  %state = load i64, ptr %field, align 8, !dbg !30
  %a.ptr = inttoptr i64 %state to ptr, !dbg !30
  %call = call ptr @tls_state_name(ptr %a.ptr), !dbg !30
  %r.nat = ptrtoint ptr %call to i64, !dbg !30
  %sname = alloca i64, align 8, !dbg !30
  store i64 %r.nat, ptr %sname, align 8, !dbg !30
    #dbg_declare(ptr %sname, !28, !DIExpression(), !31)
  %slot2 = load ptr, ptr %slot, align 8, !dbg !32
  %field3 = call i64 @TlsSlot.__field_get_id(ptr %slot2), !dbg !32
  %istr = call ptr @__vela_i64_to_string(i64 %field3), !dbg !32
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !32
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !32
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !32
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !32
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !32
  %slot6 = load ptr, ptr %slot, align 8, !dbg !32
  %field7 = call i64 @TlsSlot.__field_get_name(ptr %slot6), !dbg !32
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i645, i64 %field7), !dbg !32
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !32
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !32
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !32
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %r.nat), !dbg !32
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !32
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !32
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !32
  %slot16 = load ptr, ptr %slot, align 8, !dbg !32
  %field17 = call i64 @TlsSlot.__field_get_thread_id(ptr %slot16), !dbg !32
  %istr18 = call ptr @__vela_i64_to_string(i64 %field17), !dbg !32
  %istr.i6419 = ptrtoint ptr %istr18 to i64, !dbg !32
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 %istr.i6419), !dbg !32
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !32
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !32
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !32
  %ret.ptr = inttoptr i64 %concat.i6423 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @new_tls_registry(i64 %0) !dbg !33 {
entry:
  %thread_id = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %thread_id, align 8, !dbg !32
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %call = call i64 @List.new(), !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 %call, ptr %field, align 8, !dbg !34
  %thread_id1 = load i64, ptr %thread_id, align 8, !dbg !34
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 %thread_id1, ptr %field2, align 8, !dbg !34
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 1, ptr %field3, align 8, !dbg !34
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !34
  store i64 1, ptr %field4, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !34
  ret ptr %ret.ptr, !dbg !34
}

declare i64 @List.new()

define i64 @tls_find_slot_index(ptr %0, i64 %1) !dbg !35 {
entry:
  %reg = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %reg, align 8, !dbg !34
  %slot_id = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %slot_id, align 8, !dbg !34
  %i = alloca i64, align 8, !dbg !39
  store i64 0, ptr %i, align 8, !dbg !39
    #dbg_declare(ptr %i, !37, !DIExpression(), !40)
  %reg1 = load ptr, ptr %reg, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !41
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !41
  %slots = load i64, ptr %field, align 8, !dbg !41
  %call = call i64 @List.len(i64 %slots), !dbg !41
  %len = alloca i64, align 8, !dbg !41
  store i64 %call, ptr %len, align 8, !dbg !41
    #dbg_declare(ptr %len, !38, !DIExpression(), !42)
  br label %while.cond, !dbg !43

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !43
  %lt = icmp slt i64 %i2, %call, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %while.body, label %while.end, !dbg !43

while.body:                                       ; preds = %while.cond
  %reg3 = load ptr, ptr %reg, align 8, !dbg !43
  %v.i644 = ptrtoint ptr %reg3 to i64, !dbg !43
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !43
  %slots7 = load i64, ptr %field6, align 8, !dbg !43
  %i8 = load i64, ptr %i, align 8, !dbg !43
  %idx = call i64 @List.__index(i64 %slots7, i64 %i8), !dbg !43
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !43
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !43
  %id = load i64, ptr %field10, align 8, !dbg !43
  %slot_id11 = load i64, ptr %slot_id, align 8, !dbg !43
  %eq = icmp eq i64 %id, %slot_id11, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond12, label %then, label %else, !dbg !43

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !44

then:                                             ; preds = %while.body
  %i13 = load i64, ptr %i, align 8, !dbg !45
  ret i64 %i13, !dbg !45

else:                                             ; preds = %while.body
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %i14 = load i64, ptr %i, align 8, !dbg !46
  %add = add i64 %i14, 1, !dbg !46
  store i64 %add, ptr %i, align 8, !dbg !46
  br label %while.cond, !dbg !46
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @tls_registry_create_slot(ptr %0, ptr %1) !dbg !47 {
entry:
  %reg = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %reg, align 8, !dbg !44
  %name = alloca ptr, align 8, !dbg !44
  store ptr %1, ptr %name, align 8, !dbg !44
  %reg1 = load ptr, ptr %reg, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !44
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !44
  %is_active = load i64, ptr %field, align 8, !dbg !44
  %not.cmp = icmp eq i64 %is_active, 0, !dbg !44
  %not = zext i1 %not.cmp to i64, !dbg !44
  %cond = trunc i64 %not to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  ret i64 0, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %count = alloca i64, align 8, !dbg !55
  store i64 0, ptr %count, align 8, !dbg !55
    #dbg_declare(ptr %count, !49, !DIExpression(), !56)
  %ci = alloca i64, align 8, !dbg !57
  store i64 0, ptr %ci, align 8, !dbg !57
    #dbg_declare(ptr %ci, !50, !DIExpression(), !58)
  %reg2 = load ptr, ptr %reg, align 8, !dbg !59
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !59
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !59
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !59
  %slots = load i64, ptr %field5, align 8, !dbg !59
  %call = call i64 @List.len(i64 %slots), !dbg !59
  %len = alloca i64, align 8, !dbg !59
  store i64 %call, ptr %len, align 8, !dbg !59
    #dbg_declare(ptr %len, !51, !DIExpression(), !60)
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %while.body, %merge
  %ci6 = load i64, ptr %ci, align 8, !dbg !61
  %lt = icmp slt i64 %ci6, %call, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond7, label %while.body, label %while.end, !dbg !61

while.body:                                       ; preds = %while.cond
  %count8 = load i64, ptr %count, align 8, !dbg !62
  %add = add i64 %count8, 1, !dbg !62
  store i64 %add, ptr %count, align 8, !dbg !62
  %ci9 = load i64, ptr %ci, align 8, !dbg !63
  %add10 = add i64 %ci9, 1, !dbg !63
  store i64 %add10, ptr %ci, align 8, !dbg !63
  br label %while.cond, !dbg !63

while.end:                                        ; preds = %while.cond
  %count11 = load i64, ptr %count, align 8, !dbg !63
  %ge = icmp sge i64 %count11, 256, !dbg !63
  %ge.i64 = zext i1 %ge to i64, !dbg !63
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !63
  br i1 %cond12, label %then13, label %else14, !dbg !63

then13:                                           ; preds = %while.end
  ret i64 0, !dbg !64

else14:                                           ; preds = %while.end
  br label %merge15, !dbg !64

merge15:                                          ; preds = %else14
  %reg16 = load ptr, ptr %reg, align 8, !dbg !65
  %v.i6417 = ptrtoint ptr %reg16 to i64, !dbg !65
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !65
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !65
  %next_slot_id = load i64, ptr %field19, align 8, !dbg !65
  %id = alloca i64, align 8, !dbg !65
  store i64 %next_slot_id, ptr %id, align 8, !dbg !65
    #dbg_declare(ptr %id, !52, !DIExpression(), !66)
  %reg20 = load ptr, ptr %reg, align 8, !dbg !67
  %v.i6421 = ptrtoint ptr %reg20 to i64, !dbg !67
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !67
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !67
  %thread_id = load i64, ptr %field23, align 8, !dbg !67
  %name24 = load ptr, ptr %name, align 8, !dbg !67
  %v.i6425 = ptrtoint ptr %name24 to i64, !dbg !67
  %a.ptr = inttoptr i64 %v.i6425 to ptr, !dbg !67
  %call26 = call ptr @new_tls_slot(i64 %next_slot_id, i64 %thread_id, ptr %a.ptr), !dbg !67
  %r.nat = ptrtoint ptr %call26 to i64, !dbg !67
  %slot = alloca i64, align 8, !dbg !67
  store i64 %r.nat, ptr %slot, align 8, !dbg !67
    #dbg_declare(ptr %slot, !53, !DIExpression(), !68)
  %reg27 = load ptr, ptr %reg, align 8, !dbg !67
  %v.i6428 = ptrtoint ptr %reg27 to i64, !dbg !67
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !67
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !67
  %slots31 = load i64, ptr %field30, align 8, !dbg !67
  %call32 = call i64 @List.push(i64 %slots31, i64 %r.nat), !dbg !67
  %reg33 = load ptr, ptr %reg, align 8, !dbg !69
  %v.i6434 = ptrtoint ptr %reg33 to i64, !dbg !69
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !69
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !69
  %next_slot_id37 = load i64, ptr %field36, align 8, !dbg !69
  %add38 = add i64 %next_slot_id37, 1, !dbg !69
  %reg39 = load ptr, ptr %reg, align 8, !dbg !69
  %v.i6440 = ptrtoint ptr %reg39 to i64, !dbg !69
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !69
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !69
  store i64 %add38, ptr %field42, align 8, !dbg !69
  ret i64 %next_slot_id, !dbg !70
}

declare i64 @List.push(i64, i64)

define i64 @tls_registry_get(ptr %0, i64 %1) !dbg !71 {
entry:
  %reg = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %reg, align 8, !dbg !70
  %slot_id = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %slot_id, align 8, !dbg !70
  %reg1 = load ptr, ptr %reg, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !74
  %slot_id2 = load i64, ptr %slot_id, align 8, !dbg !74
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !74
  %call = call i64 @tls_find_slot_index(ptr %a.ptr, i64 %slot_id2), !dbg !74
  %idx = alloca i64, align 8, !dbg !74
  store i64 %call, ptr %idx, align 8, !dbg !74
    #dbg_declare(ptr %idx, !73, !DIExpression(), !75)
  %lt = icmp slt i64 %call, 0, !dbg !74
  %lt.i64 = zext i1 %lt to i64, !dbg !74
  %cond = trunc i64 %lt.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  ret i64 0, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %reg3 = load ptr, ptr %reg, align 8, !dbg !77
  %v.i644 = ptrtoint ptr %reg3 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  %slots = load i64, ptr %field, align 8, !dbg !77
  %idx5 = call i64 @List.__index(i64 %slots, i64 %call), !dbg !77
  %a.ptr6 = inttoptr i64 %idx5 to ptr, !dbg !77
  %call7 = call i64 @tls_slot_get(ptr %a.ptr6), !dbg !77
  ret i64 %call7, !dbg !77
}

define i1 @tls_registry_set(ptr %0, i64 %1, i64 %2) !dbg !78 {
entry:
  %reg = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %reg, align 8, !dbg !77
  %slot_id = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %slot_id, align 8, !dbg !77
  %value = alloca i64, align 8, !dbg !77
  store i64 %2, ptr %value, align 8, !dbg !77
  %reg1 = load ptr, ptr %reg, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !77
  %is_active = load i64, ptr %field, align 8, !dbg !77
  %not.cmp = icmp eq i64 %is_active, 0, !dbg !77
  %not = zext i1 %not.cmp to i64, !dbg !77
  %cond = trunc i64 %not to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i1 false, !dbg !87

else:                                             ; preds = %entry
  br label %merge, !dbg !87

merge:                                            ; preds = %else
  %reg2 = load ptr, ptr %reg, align 8, !dbg !88
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !88
  %slot_id4 = load i64, ptr %slot_id, align 8, !dbg !88
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !88
  %call = call i64 @tls_find_slot_index(ptr %a.ptr, i64 %slot_id4), !dbg !88
  %idx = alloca i64, align 8, !dbg !88
  store i64 %call, ptr %idx, align 8, !dbg !88
    #dbg_declare(ptr %idx, !80, !DIExpression(), !89)
  %lt = icmp slt i64 %call, 0, !dbg !88
  %lt.i64 = zext i1 %lt to i64, !dbg !88
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !88
  br i1 %cond5, label %then6, label %else7, !dbg !88

then6:                                            ; preds = %merge
  ret i1 false, !dbg !90

else7:                                            ; preds = %merge
  br label %merge8, !dbg !90

merge8:                                           ; preds = %else7
  %reg9 = load ptr, ptr %reg, align 8, !dbg !91
  %v.i6410 = ptrtoint ptr %reg9 to i64, !dbg !91
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !91
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !91
  %slots = load i64, ptr %field12, align 8, !dbg !91
  %idx13 = call i64 @List.__index(i64 %slots, i64 %call), !dbg !91
  %target = alloca i64, align 8, !dbg !91
  store i64 %idx13, ptr %target, align 8, !dbg !91
    #dbg_declare(ptr %target, !81, !DIExpression(), !92)
  %s.ptr14 = inttoptr i64 %idx13 to ptr, !dbg !91
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !91
  %state = load i64, ptr %field15, align 8, !dbg !91
  %match.res = alloca i64, align 8, !dbg !91
  store i64 0, ptr %match.res, align 8, !dbg !91
  %tag = and i64 %state, 255, !dbg !91
  %match.cmp = icmp eq i64 %tag, 2, !dbg !91
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !91

match.end:                                        ; preds = %match.arm16
  %match.val = load i64, ptr %match.res, align 8, !dbg !93
  %new_slots = alloca i64, align 8, !dbg !94
  %call17 = call i64 @List.new(), !dbg !94
  store i64 %call17, ptr %new_slots, align 8, !dbg !94
    #dbg_declare(ptr %new_slots, !82, !DIExpression(), !95)
  %i = alloca i64, align 8, !dbg !96
  store i64 0, ptr %i, align 8, !dbg !96
    #dbg_declare(ptr %i, !83, !DIExpression(), !97)
  %reg18 = load ptr, ptr %reg, align 8, !dbg !98
  %v.i6419 = ptrtoint ptr %reg18 to i64, !dbg !98
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !98
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !98
  %slots22 = load i64, ptr %field21, align 8, !dbg !98
  %call23 = call i64 @List.len(i64 %slots22), !dbg !98
  %len = alloca i64, align 8, !dbg !98
  store i64 %call23, ptr %len, align 8, !dbg !98
    #dbg_declare(ptr %len, !84, !DIExpression(), !99)
  br label %while.cond, !dbg !100

match.arm:                                        ; preds = %merge8
  ret i1 false, !dbg !93

match.next:                                       ; preds = %merge8
  br label %match.arm16, !dbg !93

match.arm16:                                      ; preds = %match.next
  br label %match.end, !dbg !93

while.cond:                                       ; preds = %merge32, %match.end
  %i24 = load i64, ptr %i, align 8, !dbg !100
  %lt25 = icmp slt i64 %i24, %call23, !dbg !100
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !100
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !100
  br i1 %cond27, label %while.body, label %while.end, !dbg !100

while.body:                                       ; preds = %while.cond
  %i28 = load i64, ptr %i, align 8, !dbg !100
  %eq = icmp eq i64 %i28, %call, !dbg !100
  %eq.i64 = zext i1 %eq to i64, !dbg !100
  %cond29 = trunc i64 %eq.i64 to i1, !dbg !100
  br i1 %cond29, label %then30, label %else31, !dbg !100

while.end:                                        ; preds = %while.cond
  %new_slots66 = load i64, ptr %new_slots, align 8, !dbg !101
  %reg67 = load ptr, ptr %reg, align 8, !dbg !101
  %v.i6468 = ptrtoint ptr %reg67 to i64, !dbg !101
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !101
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 0, !dbg !101
  store i64 %new_slots66, ptr %field70, align 8, !dbg !101
  ret i1 true, !dbg !102

then30:                                           ; preds = %while.body
  %reg33 = load ptr, ptr %reg, align 8, !dbg !103
  %v.i6434 = ptrtoint ptr %reg33 to i64, !dbg !103
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !103
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !103
  %slots37 = load i64, ptr %field36, align 8, !dbg !103
  %i38 = load i64, ptr %i, align 8, !dbg !103
  %idx39 = call i64 @List.__index(i64 %slots37, i64 %i38), !dbg !103
  %src = alloca i64, align 8, !dbg !103
  store i64 %idx39, ptr %src, align 8, !dbg !103
    #dbg_declare(ptr %src, !85, !DIExpression(), !104)
  %updated = alloca ptr, align 8, !dbg !105
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %s.ptr40 = inttoptr i64 %idx39 to ptr, !dbg !105
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !105
  %id = load i64, ptr %field41, align 8, !dbg !105
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !105
  store i64 %id, ptr %field42, align 8, !dbg !105
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !105
  store i64 1, ptr %field43, align 8, !dbg !105
  %value44 = load i64, ptr %value, align 8, !dbg !105
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !105
  store i64 %value44, ptr %field45, align 8, !dbg !105
  %s.ptr46 = inttoptr i64 %idx39 to ptr, !dbg !105
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 3, !dbg !105
  %thread_id = load i64, ptr %field47, align 8, !dbg !105
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !105
  store i64 %thread_id, ptr %field48, align 8, !dbg !105
  %s.ptr49 = inttoptr i64 %idx39 to ptr, !dbg !105
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 4, !dbg !105
  %name = load i64, ptr %field50, align 8, !dbg !105
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !105
  store i64 %name, ptr %field51, align 8, !dbg !105
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !105
  store i64 %struct.i64, ptr %updated, align 8, !dbg !105
    #dbg_declare(ptr %updated, !86, !DIExpression(), !106)
  %new_slots52 = load i64, ptr %new_slots, align 8, !dbg !105
  %updated53 = load ptr, ptr %updated, align 8, !dbg !105
  %v.i6454 = ptrtoint ptr %updated53 to i64, !dbg !105
  %call55 = call i64 @List.push(i64 %new_slots52, i64 %v.i6454), !dbg !105
  br label %merge32, !dbg !105

else31:                                           ; preds = %while.body
  %new_slots56 = load i64, ptr %new_slots, align 8, !dbg !105
  %reg57 = load ptr, ptr %reg, align 8, !dbg !105
  %v.i6458 = ptrtoint ptr %reg57 to i64, !dbg !105
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !105
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 0, !dbg !105
  %slots61 = load i64, ptr %field60, align 8, !dbg !105
  %i62 = load i64, ptr %i, align 8, !dbg !105
  %idx63 = call i64 @List.__index(i64 %slots61, i64 %i62), !dbg !105
  %call64 = call i64 @List.push(i64 %new_slots56, i64 %idx63), !dbg !105
  br label %merge32, !dbg !105

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %call55, %then30 ], [ %call64, %else31 ], !dbg !105
  %i65 = load i64, ptr %i, align 8, !dbg !107
  %add = add i64 %i65, 1, !dbg !107
  store i64 %add, ptr %i, align 8, !dbg !107
  br label %while.cond, !dbg !107
}

define i1 @tls_registry_destroy_slot(ptr %0, i64 %1) !dbg !108 {
entry:
  %reg = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %reg, align 8, !dbg !102
  %slot_id = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %slot_id, align 8, !dbg !102
  %reg1 = load ptr, ptr %reg, align 8, !dbg !102
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !102
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !102
  %is_active = load i64, ptr %field, align 8, !dbg !102
  %not.cmp = icmp eq i64 %is_active, 0, !dbg !102
  %not = zext i1 %not.cmp to i64, !dbg !102
  %cond = trunc i64 %not to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  ret i1 false, !dbg !116

else:                                             ; preds = %entry
  br label %merge, !dbg !116

merge:                                            ; preds = %else
  %reg2 = load ptr, ptr %reg, align 8, !dbg !117
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !117
  %slot_id4 = load i64, ptr %slot_id, align 8, !dbg !117
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !117
  %call = call i64 @tls_find_slot_index(ptr %a.ptr, i64 %slot_id4), !dbg !117
  %idx = alloca i64, align 8, !dbg !117
  store i64 %call, ptr %idx, align 8, !dbg !117
    #dbg_declare(ptr %idx, !110, !DIExpression(), !118)
  %lt = icmp slt i64 %call, 0, !dbg !117
  %lt.i64 = zext i1 %lt to i64, !dbg !117
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !117
  br i1 %cond5, label %then6, label %else7, !dbg !117

then6:                                            ; preds = %merge
  ret i1 false, !dbg !119

else7:                                            ; preds = %merge
  br label %merge8, !dbg !119

merge8:                                           ; preds = %else7
  %new_slots = alloca i64, align 8, !dbg !120
  %call9 = call i64 @List.new(), !dbg !120
  store i64 %call9, ptr %new_slots, align 8, !dbg !120
    #dbg_declare(ptr %new_slots, !111, !DIExpression(), !121)
  %i = alloca i64, align 8, !dbg !122
  store i64 0, ptr %i, align 8, !dbg !122
    #dbg_declare(ptr %i, !112, !DIExpression(), !123)
  %reg10 = load ptr, ptr %reg, align 8, !dbg !124
  %v.i6411 = ptrtoint ptr %reg10 to i64, !dbg !124
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !124
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !124
  %slots = load i64, ptr %field13, align 8, !dbg !124
  %call14 = call i64 @List.len(i64 %slots), !dbg !124
  %len = alloca i64, align 8, !dbg !124
  store i64 %call14, ptr %len, align 8, !dbg !124
    #dbg_declare(ptr %len, !113, !DIExpression(), !125)
  br label %while.cond, !dbg !126

while.cond:                                       ; preds = %merge23, %merge8
  %i15 = load i64, ptr %i, align 8, !dbg !126
  %lt16 = icmp slt i64 %i15, %call14, !dbg !126
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !126
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !126
  br i1 %cond18, label %while.body, label %while.end, !dbg !126

while.body:                                       ; preds = %while.cond
  %i19 = load i64, ptr %i, align 8, !dbg !126
  %eq = icmp eq i64 %i19, %call, !dbg !126
  %eq.i64 = zext i1 %eq to i64, !dbg !126
  %cond20 = trunc i64 %eq.i64 to i1, !dbg !126
  br i1 %cond20, label %then21, label %else22, !dbg !126

while.end:                                        ; preds = %while.cond
  %new_slots56 = load i64, ptr %new_slots, align 8, !dbg !127
  %reg57 = load ptr, ptr %reg, align 8, !dbg !127
  %v.i6458 = ptrtoint ptr %reg57 to i64, !dbg !127
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !127
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 0, !dbg !127
  store i64 %new_slots56, ptr %field60, align 8, !dbg !127
  ret i1 true, !dbg !128

then21:                                           ; preds = %while.body
  %reg24 = load ptr, ptr %reg, align 8, !dbg !129
  %v.i6425 = ptrtoint ptr %reg24 to i64, !dbg !129
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !129
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !129
  %slots28 = load i64, ptr %field27, align 8, !dbg !129
  %i29 = load i64, ptr %i, align 8, !dbg !129
  %idx30 = call i64 @List.__index(i64 %slots28, i64 %i29), !dbg !129
  %src = alloca i64, align 8, !dbg !129
  store i64 %idx30, ptr %src, align 8, !dbg !129
    #dbg_declare(ptr %src, !114, !DIExpression(), !130)
  %destroyed = alloca ptr, align 8, !dbg !131
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !131
  %s.ptr31 = inttoptr i64 %idx30 to ptr, !dbg !131
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !131
  %id = load i64, ptr %field32, align 8, !dbg !131
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !131
  store i64 %id, ptr %field33, align 8, !dbg !131
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !131
  store i64 2, ptr %field34, align 8, !dbg !131
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !131
  store i64 0, ptr %field35, align 8, !dbg !131
  %s.ptr36 = inttoptr i64 %idx30 to ptr, !dbg !131
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 3, !dbg !131
  %thread_id = load i64, ptr %field37, align 8, !dbg !131
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !131
  store i64 %thread_id, ptr %field38, align 8, !dbg !131
  %s.ptr39 = inttoptr i64 %idx30 to ptr, !dbg !131
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 4, !dbg !131
  %name = load i64, ptr %field40, align 8, !dbg !131
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !131
  store i64 %name, ptr %field41, align 8, !dbg !131
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !131
  store i64 %struct.i64, ptr %destroyed, align 8, !dbg !131
    #dbg_declare(ptr %destroyed, !115, !DIExpression(), !132)
  %new_slots42 = load i64, ptr %new_slots, align 8, !dbg !131
  %destroyed43 = load ptr, ptr %destroyed, align 8, !dbg !131
  %v.i6444 = ptrtoint ptr %destroyed43 to i64, !dbg !131
  %call45 = call i64 @List.push(i64 %new_slots42, i64 %v.i6444), !dbg !131
  br label %merge23, !dbg !131

else22:                                           ; preds = %while.body
  %new_slots46 = load i64, ptr %new_slots, align 8, !dbg !131
  %reg47 = load ptr, ptr %reg, align 8, !dbg !131
  %v.i6448 = ptrtoint ptr %reg47 to i64, !dbg !131
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !131
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !131
  %slots51 = load i64, ptr %field50, align 8, !dbg !131
  %i52 = load i64, ptr %i, align 8, !dbg !131
  %idx53 = call i64 @List.__index(i64 %slots51, i64 %i52), !dbg !131
  %call54 = call i64 @List.push(i64 %new_slots46, i64 %idx53), !dbg !131
  br label %merge23, !dbg !131

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %call45, %then21 ], [ %call54, %else22 ], !dbg !131
  %i55 = load i64, ptr %i, align 8, !dbg !133
  %add = add i64 %i55, 1, !dbg !133
  store i64 %add, ptr %i, align 8, !dbg !133
  br label %while.cond, !dbg !133
}

define void @tls_registry_cleanup(ptr %0) !dbg !134 {
entry:
  %reg = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %reg, align 8, !dbg !128
  %reg1 = load ptr, ptr %reg, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !141
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !141
  %slots = load i64, ptr %field, align 8, !dbg !141
  %call = call i64 @List.len(i64 %slots), !dbg !141
  %len = alloca i64, align 8, !dbg !141
  store i64 %call, ptr %len, align 8, !dbg !141
    #dbg_declare(ptr %len, !136, !DIExpression(), !142)
  %new_slots = alloca i64, align 8, !dbg !143
  %call2 = call i64 @List.new(), !dbg !143
  store i64 %call2, ptr %new_slots, align 8, !dbg !143
    #dbg_declare(ptr %new_slots, !137, !DIExpression(), !144)
  %ri = alloca i64, align 8, !dbg !145
  %sub = sub i64 %call, 1, !dbg !145
  store i64 %sub, ptr %ri, align 8, !dbg !145
    #dbg_declare(ptr %ri, !138, !DIExpression(), !146)
  br label %while.cond, !dbg !147

while.cond:                                       ; preds = %while.body, %entry
  %ri3 = load i64, ptr %ri, align 8, !dbg !147
  %ge = icmp sge i64 %ri3, 0, !dbg !147
  %ge.i64 = zext i1 %ge to i64, !dbg !147
  %cond = trunc i64 %ge.i64 to i1, !dbg !147
  br i1 %cond, label %while.body, label %while.end, !dbg !147

while.body:                                       ; preds = %while.cond
  %reg4 = load ptr, ptr %reg, align 8, !dbg !148
  %v.i645 = ptrtoint ptr %reg4 to i64, !dbg !148
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !148
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !148
  %slots8 = load i64, ptr %field7, align 8, !dbg !148
  %ri9 = load i64, ptr %ri, align 8, !dbg !148
  %idx = call i64 @List.__index(i64 %slots8, i64 %ri9), !dbg !148
  %src = alloca i64, align 8, !dbg !148
  store i64 %idx, ptr %src, align 8, !dbg !148
    #dbg_declare(ptr %src, !139, !DIExpression(), !149)
  %destroyed = alloca ptr, align 8, !dbg !150
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !150
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !150
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !150
  %id = load i64, ptr %field11, align 8, !dbg !150
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !150
  store i64 %id, ptr %field12, align 8, !dbg !150
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !150
  store i64 2, ptr %field13, align 8, !dbg !150
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !150
  store i64 0, ptr %field14, align 8, !dbg !150
  %s.ptr15 = inttoptr i64 %idx to ptr, !dbg !150
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !150
  %thread_id = load i64, ptr %field16, align 8, !dbg !150
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !150
  store i64 %thread_id, ptr %field17, align 8, !dbg !150
  %s.ptr18 = inttoptr i64 %idx to ptr, !dbg !150
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !150
  %name = load i64, ptr %field19, align 8, !dbg !150
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !150
  store i64 %name, ptr %field20, align 8, !dbg !150
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !150
  store i64 %struct.i64, ptr %destroyed, align 8, !dbg !150
    #dbg_declare(ptr %destroyed, !140, !DIExpression(), !151)
  %new_slots21 = load i64, ptr %new_slots, align 8, !dbg !150
  %destroyed22 = load ptr, ptr %destroyed, align 8, !dbg !150
  %v.i6423 = ptrtoint ptr %destroyed22 to i64, !dbg !150
  %call24 = call i64 @List.push(i64 %new_slots21, i64 %v.i6423), !dbg !150
  %ri25 = load i64, ptr %ri, align 8, !dbg !152
  %sub26 = sub i64 %ri25, 1, !dbg !152
  store i64 %sub26, ptr %ri, align 8, !dbg !152
  br label %while.cond, !dbg !152

while.end:                                        ; preds = %while.cond
  %new_slots27 = load i64, ptr %new_slots, align 8, !dbg !153
  %reg28 = load ptr, ptr %reg, align 8, !dbg !153
  %v.i6429 = ptrtoint ptr %reg28 to i64, !dbg !153
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !153
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !153
  store i64 %new_slots27, ptr %field31, align 8, !dbg !153
  %reg32 = load ptr, ptr %reg, align 8, !dbg !154
  %v.i6433 = ptrtoint ptr %reg32 to i64, !dbg !154
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !154
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !154
  store i64 0, ptr %field35, align 8, !dbg !154
  ret void, !dbg !154
}

define i64 @tls_registry_slot_count(ptr %0) !dbg !155 {
entry:
  %reg = alloca ptr, align 8, !dbg !154
  store ptr %0, ptr %reg, align 8, !dbg !154
  %count = alloca i64, align 8, !dbg !160
  store i64 0, ptr %count, align 8, !dbg !160
    #dbg_declare(ptr %count, !157, !DIExpression(), !161)
  %i = alloca i64, align 8, !dbg !162
  store i64 0, ptr %i, align 8, !dbg !162
    #dbg_declare(ptr %i, !158, !DIExpression(), !163)
  %reg1 = load ptr, ptr %reg, align 8, !dbg !164
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !164
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !164
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !164
  %slots = load i64, ptr %field, align 8, !dbg !164
  %call = call i64 @List.len(i64 %slots), !dbg !164
  %len = alloca i64, align 8, !dbg !164
  store i64 %call, ptr %len, align 8, !dbg !164
    #dbg_declare(ptr %len, !159, !DIExpression(), !165)
  br label %while.cond, !dbg !166

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !166
  %lt = icmp slt i64 %i2, %call, !dbg !166
  %lt.i64 = zext i1 %lt to i64, !dbg !166
  %cond = trunc i64 %lt.i64 to i1, !dbg !166
  br i1 %cond, label %while.body, label %while.end, !dbg !166

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !167
  %add = add i64 %count3, 1, !dbg !167
  store i64 %add, ptr %count, align 8, !dbg !167
  %i4 = load i64, ptr %i, align 8, !dbg !168
  %add5 = add i64 %i4, 1, !dbg !168
  store i64 %add5, ptr %i, align 8, !dbg !168
  br label %while.cond, !dbg !168

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !169
  ret i64 %count6, !dbg !169
}

define i1 @tls_registry_is_active(ptr %0) !dbg !170 {
entry:
  %reg = alloca ptr, align 8, !dbg !169
  store ptr %0, ptr %reg, align 8, !dbg !169
  %reg1 = load ptr, ptr %reg, align 8, !dbg !171
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !171
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !171
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !171
  %is_active = load i64, ptr %field, align 8, !dbg !171
  %r.i1 = trunc i64 %is_active to i1, !dbg !171
  ret i1 %r.i1, !dbg !171
}

define ptr @tls_registry_summary(ptr %0) !dbg !172 {
entry:
  %reg = alloca ptr, align 8, !dbg !171
  store ptr %0, ptr %reg, align 8, !dbg !171
  %reg1 = load ptr, ptr %reg, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !176
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %call = call i64 @tls_registry_slot_count(ptr %a.ptr), !dbg !176
  %count = alloca i64, align 8, !dbg !176
  store i64 %call, ptr %count, align 8, !dbg !176
    #dbg_declare(ptr %count, !174, !DIExpression(), !177)
  %active_str = alloca ptr, align 8, !dbg !178
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %active_str, align 8, !dbg !178
    #dbg_declare(ptr %active_str, !175, !DIExpression(), !179)
  %reg2 = load ptr, ptr %reg, align 8, !dbg !178
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !178
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !178
  %is_active = load i64, ptr %field, align 8, !dbg !178
  %cond = trunc i64 %is_active to i1, !dbg !178
  br i1 %cond, label %then, label %else, !dbg !178

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %active_str, align 8, !dbg !180
  br label %merge, !dbg !180

else:                                             ; preds = %entry
  br label %merge, !dbg !180

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !180
  %reg4 = load ptr, ptr %reg, align 8, !dbg !181
  %field5 = call i64 @TlsRegistry.__field_get_thread_id(ptr %reg4), !dbg !181
  %istr = call ptr @__vela_i64_to_string(i64 %field5), !dbg !181
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !181
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !181
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !181
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !181
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !181
  %istr8 = call ptr @__vela_i64_to_string(i64 %call), !dbg !181
  %istr.i649 = ptrtoint ptr %istr8 to i64, !dbg !181
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i647, i64 %istr.i649), !dbg !181
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !181
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !181
  %active_str14 = load ptr, ptr %active_str, align 8, !dbg !181
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6413, ptr %active_str14), !dbg !181
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !181
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !181
  %ret.ptr = inttoptr i64 %concat.i6418 to ptr, !dbg !181
  ret ptr %ret.ptr, !dbg !181
}

define ptr @new_tls_arena(i64 %0) !dbg !182 {
entry:
  %thread_id = alloca i64, align 8, !dbg !181
  store i64 %0, ptr %thread_id, align 8, !dbg !181
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !183
  %thread_id1 = load i64, ptr %thread_id, align 8, !dbg !183
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !183
  store i64 %thread_id1, ptr %field, align 8, !dbg !183
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !183
  store i64 0, ptr %field2, align 8, !dbg !183
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !183
  store i64 0, ptr %field3, align 8, !dbg !183
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !183
  store i64 1, ptr %field4, align 8, !dbg !183
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !183
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !183
  ret ptr %ret.ptr, !dbg !183
}

define void @tls_arena_track_alloc(ptr %0, i64 %1) !dbg !184 {
entry:
  %arena = alloca ptr, align 8, !dbg !183
  store ptr %0, ptr %arena, align 8, !dbg !183
  %bytes = alloca i64, align 8, !dbg !183
  store i64 %1, ptr %bytes, align 8, !dbg !183
  %arena1 = load ptr, ptr %arena, align 8, !dbg !183
  %v.i64 = ptrtoint ptr %arena1 to i64, !dbg !183
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !183
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !183
  %is_valid = load i64, ptr %field, align 8, !dbg !183
  %not.cmp = icmp eq i64 %is_valid, 0, !dbg !183
  %not = zext i1 %not.cmp to i64, !dbg !183
  %cond = trunc i64 %not to i1, !dbg !183
  br i1 %cond, label %then, label %else, !dbg !183

then:                                             ; preds = %entry
  ret void, !dbg !185

else:                                             ; preds = %entry
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  %arena2 = load ptr, ptr %arena, align 8, !dbg !186
  %v.i643 = ptrtoint ptr %arena2 to i64, !dbg !186
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !186
  %bytes_allocated = load i64, ptr %field5, align 8, !dbg !186
  %bytes6 = load i64, ptr %bytes, align 8, !dbg !186
  %add = add i64 %bytes_allocated, %bytes6, !dbg !186
  %arena7 = load ptr, ptr %arena, align 8, !dbg !186
  %v.i648 = ptrtoint ptr %arena7 to i64, !dbg !186
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !186
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !186
  store i64 %add, ptr %field10, align 8, !dbg !186
  ret void, !dbg !186
}

define void @tls_arena_reset(ptr %0) !dbg !187 {
entry:
  %arena = alloca ptr, align 8, !dbg !186
  store ptr %0, ptr %arena, align 8, !dbg !186
  %arena1 = load ptr, ptr %arena, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %arena1 to i64, !dbg !186
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !186
  %is_valid = load i64, ptr %field, align 8, !dbg !186
  %not.cmp = icmp eq i64 %is_valid, 0, !dbg !186
  %not = zext i1 %not.cmp to i64, !dbg !186
  %cond = trunc i64 %not to i1, !dbg !186
  br i1 %cond, label %then, label %else, !dbg !186

then:                                             ; preds = %entry
  ret void, !dbg !188

else:                                             ; preds = %entry
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %arena2 = load ptr, ptr %arena, align 8, !dbg !189
  %v.i643 = ptrtoint ptr %arena2 to i64, !dbg !189
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !189
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !189
  store i64 0, ptr %field5, align 8, !dbg !189
  %arena6 = load ptr, ptr %arena, align 8, !dbg !190
  %v.i647 = ptrtoint ptr %arena6 to i64, !dbg !190
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !190
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !190
  %reset_count = load i64, ptr %field9, align 8, !dbg !190
  %add = add i64 %reset_count, 1, !dbg !190
  %arena10 = load ptr, ptr %arena, align 8, !dbg !190
  %v.i6411 = ptrtoint ptr %arena10 to i64, !dbg !190
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !190
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !190
  store i64 %add, ptr %field13, align 8, !dbg !190
  ret void, !dbg !190
}

define void @tls_arena_invalidate(ptr %0) !dbg !191 {
entry:
  %arena = alloca ptr, align 8, !dbg !190
  store ptr %0, ptr %arena, align 8, !dbg !190
  %arena1 = load ptr, ptr %arena, align 8, !dbg !192
  %v.i64 = ptrtoint ptr %arena1 to i64, !dbg !192
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !192
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !192
  store i64 0, ptr %field, align 8, !dbg !192
  ret void, !dbg !192
}

define i1 @tls_arena_is_valid(ptr %0) !dbg !193 {
entry:
  %arena = alloca ptr, align 8, !dbg !192
  store ptr %0, ptr %arena, align 8, !dbg !192
  %arena1 = load ptr, ptr %arena, align 8, !dbg !194
  %v.i64 = ptrtoint ptr %arena1 to i64, !dbg !194
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !194
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !194
  %is_valid = load i64, ptr %field, align 8, !dbg !194
  %r.i1 = trunc i64 %is_valid to i1, !dbg !194
  ret i1 %r.i1, !dbg !194
}

define ptr @tls_arena_summary(ptr %0) !dbg !195 {
entry:
  %arena = alloca ptr, align 8, !dbg !194
  store ptr %0, ptr %arena, align 8, !dbg !194
  %valid_str = alloca ptr, align 8, !dbg !198
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %valid_str, align 8, !dbg !198
    #dbg_declare(ptr %valid_str, !197, !DIExpression(), !199)
  %arena1 = load ptr, ptr %arena, align 8, !dbg !198
  %v.i64 = ptrtoint ptr %arena1 to i64, !dbg !198
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !198
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !198
  %is_valid = load i64, ptr %field, align 8, !dbg !198
  %cond = trunc i64 %is_valid to i1, !dbg !198
  br i1 %cond, label %then, label %else, !dbg !198

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %valid_str, align 8, !dbg !200
  br label %merge, !dbg !200

else:                                             ; preds = %entry
  br label %merge, !dbg !200

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !200
  %arena2 = load ptr, ptr %arena, align 8, !dbg !201
  %field3 = call i64 @TlsArena.__field_get_thread_id(ptr %arena2), !dbg !201
  %istr = call ptr @__vela_i64_to_string(i64 %field3), !dbg !201
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !201
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !201
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !201
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !201
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !201
  %arena6 = load ptr, ptr %arena, align 8, !dbg !201
  %field7 = call i64 @TlsArena.__field_get_bytes_allocated(ptr %arena6), !dbg !201
  %istr8 = call ptr @__vela_i64_to_string(i64 %field7), !dbg !201
  %istr.i649 = ptrtoint ptr %istr8 to i64, !dbg !201
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i645, i64 %istr.i649), !dbg !201
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !201
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !201
  %arena14 = load ptr, ptr %arena, align 8, !dbg !201
  %field15 = call i64 @TlsArena.__field_get_reset_count(ptr %arena14), !dbg !201
  %istr16 = call ptr @__vela_i64_to_string(i64 %field15), !dbg !201
  %istr.i6417 = ptrtoint ptr %istr16 to i64, !dbg !201
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %istr.i6417), !dbg !201
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !201
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !201
  %valid_str22 = load ptr, ptr %valid_str, align 8, !dbg !201
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6421, ptr %valid_str22), !dbg !201
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !201
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !201
  %ret.ptr = inttoptr i64 %concat.i6426 to ptr, !dbg !201
  ret ptr %ret.ptr, !dbg !201
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/thread/tls.vl", directory: ".")
!2 = distinct !DISubprogram(name: "tls_state_name", linkageName: "tls_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 98, column: 33, scope: !2)
!6 = !DILocation(line: 96, column: 37, scope: !2)
!7 = !DILocation(line: 97, column: 35, scope: !2)
!8 = distinct !DISubprogram(name: "tls_state_is_accessible", linkageName: "tls_state_is_accessible", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 108, column: 16, scope: !8)
!10 = !DILocation(line: 107, column: 35, scope: !8)
!11 = distinct !DISubprogram(name: "new_tls_slot", linkageName: "new_tls_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 118, column: 5, scope: !11)
!13 = distinct !DISubprogram(name: "tls_slot_get", linkageName: "tls_slot_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 131, column: 9, scope: !13)
!15 = !DILocation(line: 133, column: 5, scope: !13)
!16 = distinct !DISubprogram(name: "tls_slot_set", linkageName: "tls_slot_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 141, column: 33, scope: !16)
!18 = !DILocation(line: 144, column: 16, scope: !16)
!19 = !DILocation(line: 145, column: 16, scope: !16)
!20 = !DILocation(line: 146, column: 5, scope: !16)
!21 = distinct !DISubprogram(name: "tls_slot_is_initialized", linkageName: "tls_slot_is_initialized", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 151, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "tls_slot_destroy", linkageName: "tls_slot_destroy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 158, column: 16, scope: !23)
!25 = !DILocation(line: 159, column: 16, scope: !23)
!26 = distinct !DISubprogram(name: "tls_slot_summary", linkageName: "tls_slot_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "sname", scope: !26, file: !1, line: 164, type: !29)
!29 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!30 = !DILocation(line: 164, column: 5, scope: !26)
!31 = !DILocation(line: 164, scope: !26)
!32 = !DILocation(line: 165, column: 5, scope: !26)
!33 = distinct !DISubprogram(name: "new_tls_registry", linkageName: "new_tls_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 176, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "tls_find_slot_index", linkageName: "tls_find_slot_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38}
!37 = !DILocalVariable(name: "i", scope: !35, file: !1, line: 188, type: !29)
!38 = !DILocalVariable(name: "len", scope: !35, file: !1, line: 189, type: !29)
!39 = !DILocation(line: 188, column: 5, scope: !35)
!40 = !DILocation(line: 188, scope: !35)
!41 = !DILocation(line: 189, column: 5, scope: !35)
!42 = !DILocation(line: 189, scope: !35)
!43 = !DILocation(line: 190, column: 5, scope: !35)
!44 = !DILocation(line: 196, column: 5, scope: !35)
!45 = !DILocation(line: 192, column: 13, scope: !35)
!46 = !DILocation(line: 194, column: 11, scope: !35)
!47 = distinct !DISubprogram(name: "tls_registry_create_slot", linkageName: "tls_registry_create_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51, !52, !53}
!49 = !DILocalVariable(name: "count", scope: !47, file: !1, line: 207, type: !29)
!50 = !DILocalVariable(name: "ci", scope: !47, file: !1, line: 208, type: !29)
!51 = !DILocalVariable(name: "len", scope: !47, file: !1, line: 209, type: !29)
!52 = !DILocalVariable(name: "id", scope: !47, file: !1, line: 217, type: !29)
!53 = !DILocalVariable(name: "slot", scope: !47, file: !1, line: 218, type: !29)
!54 = !DILocation(line: 204, column: 9, scope: !47)
!55 = !DILocation(line: 207, column: 5, scope: !47)
!56 = !DILocation(line: 207, scope: !47)
!57 = !DILocation(line: 208, column: 5, scope: !47)
!58 = !DILocation(line: 208, scope: !47)
!59 = !DILocation(line: 209, column: 5, scope: !47)
!60 = !DILocation(line: 209, scope: !47)
!61 = !DILocation(line: 210, column: 5, scope: !47)
!62 = !DILocation(line: 211, column: 15, scope: !47)
!63 = !DILocation(line: 212, column: 12, scope: !47)
!64 = !DILocation(line: 215, column: 9, scope: !47)
!65 = !DILocation(line: 217, column: 5, scope: !47)
!66 = !DILocation(line: 217, scope: !47)
!67 = !DILocation(line: 218, column: 5, scope: !47)
!68 = !DILocation(line: 218, scope: !47)
!69 = !DILocation(line: 220, column: 22, scope: !47)
!70 = !DILocation(line: 221, column: 5, scope: !47)
!71 = distinct !DISubprogram(name: "tls_registry_get", linkageName: "tls_registry_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73}
!73 = !DILocalVariable(name: "idx", scope: !71, file: !1, line: 227, type: !29)
!74 = !DILocation(line: 227, column: 5, scope: !71)
!75 = !DILocation(line: 227, scope: !71)
!76 = !DILocation(line: 229, column: 9, scope: !71)
!77 = !DILocation(line: 231, column: 5, scope: !71)
!78 = distinct !DISubprogram(name: "tls_registry_set", linkageName: "tls_registry_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81, !82, !83, !84, !85, !86}
!80 = !DILocalVariable(name: "idx", scope: !78, file: !1, line: 242, type: !29)
!81 = !DILocalVariable(name: "target", scope: !78, file: !1, line: 247, type: !29)
!82 = !DILocalVariable(name: "new_slots", scope: !78, file: !1, line: 253, type: !29)
!83 = !DILocalVariable(name: "i", scope: !78, file: !1, line: 254, type: !29)
!84 = !DILocalVariable(name: "len", scope: !78, file: !1, line: 255, type: !29)
!85 = !DILocalVariable(name: "src", scope: !78, file: !1, line: 258, type: !29)
!86 = !DILocalVariable(name: "updated", scope: !78, file: !1, line: 259, type: !29)
!87 = !DILocation(line: 240, column: 9, scope: !78)
!88 = !DILocation(line: 242, column: 5, scope: !78)
!89 = !DILocation(line: 242, scope: !78)
!90 = !DILocation(line: 244, column: 9, scope: !78)
!91 = !DILocation(line: 247, column: 5, scope: !78)
!92 = !DILocation(line: 247, scope: !78)
!93 = !DILocation(line: 249, column: 33, scope: !78)
!94 = !DILocation(line: 253, column: 5, scope: !78)
!95 = !DILocation(line: 253, scope: !78)
!96 = !DILocation(line: 254, column: 5, scope: !78)
!97 = !DILocation(line: 254, scope: !78)
!98 = !DILocation(line: 255, column: 5, scope: !78)
!99 = !DILocation(line: 255, scope: !78)
!100 = !DILocation(line: 256, column: 5, scope: !78)
!101 = !DILocation(line: 272, column: 15, scope: !78)
!102 = !DILocation(line: 273, column: 5, scope: !78)
!103 = !DILocation(line: 258, column: 13, scope: !78)
!104 = !DILocation(line: 258, scope: !78)
!105 = !DILocation(line: 259, column: 13, scope: !78)
!106 = !DILocation(line: 259, scope: !78)
!107 = !DILocation(line: 270, column: 11, scope: !78)
!108 = distinct !DISubprogram(name: "tls_registry_destroy_slot", linkageName: "tls_registry_destroy_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111, !112, !113, !114, !115}
!110 = !DILocalVariable(name: "idx", scope: !108, file: !1, line: 283, type: !29)
!111 = !DILocalVariable(name: "new_slots", scope: !108, file: !1, line: 288, type: !29)
!112 = !DILocalVariable(name: "i", scope: !108, file: !1, line: 289, type: !29)
!113 = !DILocalVariable(name: "len", scope: !108, file: !1, line: 290, type: !29)
!114 = !DILocalVariable(name: "src", scope: !108, file: !1, line: 293, type: !29)
!115 = !DILocalVariable(name: "destroyed", scope: !108, file: !1, line: 294, type: !29)
!116 = !DILocation(line: 281, column: 9, scope: !108)
!117 = !DILocation(line: 283, column: 5, scope: !108)
!118 = !DILocation(line: 283, scope: !108)
!119 = !DILocation(line: 285, column: 9, scope: !108)
!120 = !DILocation(line: 288, column: 5, scope: !108)
!121 = !DILocation(line: 288, scope: !108)
!122 = !DILocation(line: 289, column: 5, scope: !108)
!123 = !DILocation(line: 289, scope: !108)
!124 = !DILocation(line: 290, column: 5, scope: !108)
!125 = !DILocation(line: 290, scope: !108)
!126 = !DILocation(line: 291, column: 5, scope: !108)
!127 = !DILocation(line: 307, column: 15, scope: !108)
!128 = !DILocation(line: 308, column: 5, scope: !108)
!129 = !DILocation(line: 293, column: 13, scope: !108)
!130 = !DILocation(line: 293, scope: !108)
!131 = !DILocation(line: 294, column: 13, scope: !108)
!132 = !DILocation(line: 294, scope: !108)
!133 = !DILocation(line: 305, column: 11, scope: !108)
!134 = distinct !DISubprogram(name: "tls_registry_cleanup", linkageName: "tls_registry_cleanup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !135)
!135 = !{!136, !137, !138, !139, !140}
!136 = !DILocalVariable(name: "len", scope: !134, file: !1, line: 316, type: !29)
!137 = !DILocalVariable(name: "new_slots", scope: !134, file: !1, line: 320, type: !29)
!138 = !DILocalVariable(name: "ri", scope: !134, file: !1, line: 321, type: !29)
!139 = !DILocalVariable(name: "src", scope: !134, file: !1, line: 323, type: !29)
!140 = !DILocalVariable(name: "destroyed", scope: !134, file: !1, line: 324, type: !29)
!141 = !DILocation(line: 316, column: 5, scope: !134)
!142 = !DILocation(line: 316, scope: !134)
!143 = !DILocation(line: 320, column: 5, scope: !134)
!144 = !DILocation(line: 320, scope: !134)
!145 = !DILocation(line: 321, column: 5, scope: !134)
!146 = !DILocation(line: 321, scope: !134)
!147 = !DILocation(line: 322, column: 5, scope: !134)
!148 = !DILocation(line: 323, column: 9, scope: !134)
!149 = !DILocation(line: 323, scope: !134)
!150 = !DILocation(line: 324, column: 9, scope: !134)
!151 = !DILocation(line: 324, scope: !134)
!152 = !DILocation(line: 332, column: 12, scope: !134)
!153 = !DILocation(line: 334, column: 15, scope: !134)
!154 = !DILocation(line: 335, column: 19, scope: !134)
!155 = distinct !DISubprogram(name: "tls_registry_slot_count", linkageName: "tls_registry_slot_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158, !159}
!157 = !DILocalVariable(name: "count", scope: !155, file: !1, line: 340, type: !29)
!158 = !DILocalVariable(name: "i", scope: !155, file: !1, line: 341, type: !29)
!159 = !DILocalVariable(name: "len", scope: !155, file: !1, line: 342, type: !29)
!160 = !DILocation(line: 340, column: 5, scope: !155)
!161 = !DILocation(line: 340, scope: !155)
!162 = !DILocation(line: 341, column: 5, scope: !155)
!163 = !DILocation(line: 341, scope: !155)
!164 = !DILocation(line: 342, column: 5, scope: !155)
!165 = !DILocation(line: 342, scope: !155)
!166 = !DILocation(line: 343, column: 5, scope: !155)
!167 = !DILocation(line: 344, column: 15, scope: !155)
!168 = !DILocation(line: 345, column: 11, scope: !155)
!169 = !DILocation(line: 347, column: 5, scope: !155)
!170 = distinct !DISubprogram(name: "tls_registry_is_active", linkageName: "tls_registry_is_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!171 = !DILocation(line: 353, column: 5, scope: !170)
!172 = distinct !DISubprogram(name: "tls_registry_summary", linkageName: "tls_registry_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174, !175}
!174 = !DILocalVariable(name: "count", scope: !172, file: !1, line: 358, type: !29)
!175 = !DILocalVariable(name: "active_str", scope: !172, file: !1, line: 359, type: !29)
!176 = !DILocation(line: 358, column: 5, scope: !172)
!177 = !DILocation(line: 358, scope: !172)
!178 = !DILocation(line: 359, column: 5, scope: !172)
!179 = !DILocation(line: 359, scope: !172)
!180 = !DILocation(line: 361, column: 20, scope: !172)
!181 = !DILocation(line: 363, column: 5, scope: !172)
!182 = distinct !DISubprogram(name: "new_tls_arena", linkageName: "new_tls_arena", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!183 = !DILocation(line: 373, column: 5, scope: !182)
!184 = distinct !DISubprogram(name: "tls_arena_track_alloc", linkageName: "tls_arena_track_alloc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!185 = !DILocation(line: 387, column: 9, scope: !184)
!186 = !DILocation(line: 389, column: 27, scope: !184)
!187 = distinct !DISubprogram(name: "tls_arena_reset", linkageName: "tls_arena_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!188 = !DILocation(line: 397, column: 9, scope: !187)
!189 = !DILocation(line: 399, column: 27, scope: !187)
!190 = !DILocation(line: 400, column: 23, scope: !187)
!191 = distinct !DISubprogram(name: "tls_arena_invalidate", linkageName: "tls_arena_invalidate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!192 = !DILocation(line: 406, column: 20, scope: !191)
!193 = distinct !DISubprogram(name: "tls_arena_is_valid", linkageName: "tls_arena_is_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!194 = !DILocation(line: 412, column: 5, scope: !193)
!195 = distinct !DISubprogram(name: "tls_arena_summary", linkageName: "tls_arena_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197}
!197 = !DILocalVariable(name: "valid_str", scope: !195, file: !1, line: 417, type: !29)
!198 = !DILocation(line: 417, column: 5, scope: !195)
!199 = !DILocation(line: 417, scope: !195)
!200 = !DILocation(line: 419, column: 19, scope: !195)
!201 = !DILocation(line: 421, column: 5, scope: !195)
