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

define i64 @TlsSlot.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @TlsSlot.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsSlot.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @TlsSlot.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsSlot.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @TlsSlot.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsSlot.__field_get_thread_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %thread_id = load i64, ptr %f.ptr, align 8
  ret i64 %thread_id
}

define i64 @TlsSlot.__field_set_thread_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsSlot.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TlsSlot.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsRegistry.__field_get_slots(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %slots = load i64, ptr %f.ptr, align 8
  ret i64 %slots
}

define i64 @TlsRegistry.__field_set_slots(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsRegistry.__field_get_thread_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %thread_id = load i64, ptr %f.ptr, align 8
  ret i64 %thread_id
}

define i64 @TlsRegistry.__field_set_thread_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsRegistry.__field_get_next_slot_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %next_slot_id = load i64, ptr %f.ptr, align 8
  ret i64 %next_slot_id
}

define i64 @TlsRegistry.__field_set_next_slot_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsRegistry.__field_get_is_active(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_active = load i64, ptr %f.ptr, align 8
  ret i64 %is_active
}

define i64 @TlsRegistry.__field_set_is_active(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsArena.__field_get_thread_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %thread_id = load i64, ptr %f.ptr, align 8
  ret i64 %thread_id
}

define i64 @TlsArena.__field_set_thread_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsArena.__field_get_bytes_allocated(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %bytes_allocated = load i64, ptr %f.ptr, align 8
  ret i64 %bytes_allocated
}

define i64 @TlsArena.__field_set_bytes_allocated(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsArena.__field_get_reset_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %reset_count = load i64, ptr %f.ptr, align 8
  ret i64 %reset_count
}

define i64 @TlsArena.__field_set_reset_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TlsArena.__field_get_is_valid(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_valid = load i64, ptr %f.ptr, align 8
  ret i64 %is_valid
}

define i64 @TlsArena.__field_set_is_valid(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @tls_state_name(i64 %0) !dbg !2 {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 8
  %state1 = load i64, ptr %state, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %state1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !9
}

define i64 @tls_state_is_accessible(i64 %0) !dbg !12 {
entry:
  %state = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %state, align 8, !dbg !9
  %state1 = load i64, ptr %state, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %state1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 1, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  ret i64 %match.val, !dbg !13

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !14

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !14

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !13
}

define i64 @new_tls_slot(i64 %0, i64 %1, i64 %2) !dbg !15 {
entry:
  %id = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %id, align 8, !dbg !13
  %thread_id = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %thread_id, align 8, !dbg !13
  %name = alloca i64, align 8, !dbg !13
  store i64 %2, ptr %name, align 8, !dbg !13
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !16
  %id1 = load i64, ptr %id, align 8, !dbg !16, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 %id1, ptr %field, align 8, !dbg !16
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 0, ptr %field2, align 8, !dbg !16
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !16
  store i64 0, ptr %field3, align 8, !dbg !16
  %thread_id4 = load i64, ptr %thread_id, align 8, !dbg !16, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !16
  store i64 %thread_id4, ptr %field5, align 8, !dbg !16
  %name6 = load i64, ptr %name, align 8, !dbg !16, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !16
  store i64 %name6, ptr %field7, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  ret i64 %struct.i64, !dbg !16
}

declare noalias ptr @malloc(i32)

define i64 @tls_slot_get(i64 %0) !dbg !17 {
entry:
  %slot = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %slot, align 8, !dbg !16
  %slot1 = load i64, ptr %slot, align 8, !dbg !16, !tbaa !5
  %s.ptr = inttoptr i64 %slot1 to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  %state = load i64, ptr %field, align 8, !dbg !16
  %call = call i64 @tls_state_is_accessible(i64 %state), !dbg !16
  %not.cmp = icmp eq i64 %call, 0, !dbg !16
  %not = zext i1 %not.cmp to i64, !dbg !16
  %cond = trunc i64 %not to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i64 0, !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %slot2 = load i64, ptr %slot, align 8, !dbg !19, !tbaa !5
  %s.ptr3 = inttoptr i64 %slot2 to ptr, !dbg !19
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !19
  %value = load i64, ptr %field4, align 8, !dbg !19
  ret i64 %value, !dbg !19
}

define i64 @tls_slot_set(i64 %0, i64 %1) !dbg !20 {
entry:
  %slot = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %slot, align 8, !dbg !19
  %value = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %value, align 8, !dbg !19
  %slot1 = load i64, ptr %slot, align 8, !dbg !19, !tbaa !5
  %s.ptr = inttoptr i64 %slot1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %state = load i64, ptr %field, align 8, !dbg !19
  %match.res = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res, align 8, !dbg !19
  %tag = and i64 %state, 255, !dbg !19
  %match.cmp = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !19

match.end:                                        ; preds = %match.arm2
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  %value3 = load i64, ptr %value, align 8, !dbg !22, !tbaa !5
  %slot4 = load i64, ptr %slot, align 8, !dbg !22, !tbaa !5
  %s.ptr5 = inttoptr i64 %slot4 to ptr, !dbg !22
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !22
  store i64 %value3, ptr %field6, align 8, !dbg !22
  %slot7 = load i64, ptr %slot, align 8, !dbg !23, !tbaa !5
  %s.ptr8 = inttoptr i64 %slot7 to ptr, !dbg !23
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !23
  store i64 1, ptr %field9, align 8, !dbg !23
  ret i64 1, !dbg !24

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !21

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !21

match.arm2:                                       ; preds = %match.next
  br label %match.end, !dbg !21
}

define i64 @tls_slot_is_initialized(i64 %0) !dbg !25 {
entry:
  %slot = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %slot, align 8, !dbg !24
  %slot1 = load i64, ptr %slot, align 8, !dbg !26, !tbaa !5
  %s.ptr = inttoptr i64 %slot1 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !26
  %state = load i64, ptr %field, align 8, !dbg !26
  %call = call i64 @tls_state_is_accessible(i64 %state), !dbg !26
  ret i64 %call, !dbg !26
}

define i64 @tls_slot_destroy(i64 %0) !dbg !27 {
entry:
  %slot = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %slot, align 8, !dbg !26
  %slot1 = load i64, ptr %slot, align 8, !dbg !28, !tbaa !5
  %s.ptr = inttoptr i64 %slot1 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !28
  store i64 0, ptr %field, align 8, !dbg !28
  %slot2 = load i64, ptr %slot, align 8, !dbg !29, !tbaa !5
  %s.ptr3 = inttoptr i64 %slot2 to ptr, !dbg !29
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !29
  store i64 2, ptr %field4, align 8, !dbg !29
  ret i64 2, !dbg !29
}

define i64 @tls_slot_summary(i64 %0) !dbg !30 {
entry:
  %slot = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %slot, align 8, !dbg !29
  %slot1 = load i64, ptr %slot, align 8, !dbg !34, !tbaa !5
  %s.ptr = inttoptr i64 %slot1 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !34
  %state = load i64, ptr %field, align 8, !dbg !34
  %call = call i64 @tls_state_name(i64 %state), !dbg !34
  %sname = alloca i64, align 8, !dbg !34
  store i64 %call, ptr %sname, align 8, !dbg !34
    #dbg_declare(ptr %sname, !32, !DIExpression(), !35)
  %slot2 = load i64, ptr %slot, align 8, !dbg !36, !tbaa !5
  %s.ptr3 = inttoptr i64 %slot2 to ptr, !dbg !36
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !36
  %id = load i64, ptr %field4, align 8, !dbg !36
  %istr = call i64 @__vela_i64_to_string(i64 %id), !dbg !36
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %istr), !dbg !36
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !36
  %slot6 = load i64, ptr %slot, align 8, !dbg !36, !tbaa !5
  %s.ptr7 = inttoptr i64 %slot6 to ptr, !dbg !36
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !36
  %name = load i64, ptr %field8, align 8, !dbg !36
  %concat9 = call i64 @__vela_string_concat(i64 %concat5, i64 %name), !dbg !36
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !36
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 %call), !dbg !36
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !36
  %slot13 = load i64, ptr %slot, align 8, !dbg !36, !tbaa !5
  %s.ptr14 = inttoptr i64 %slot13 to ptr, !dbg !36
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !36
  %thread_id = load i64, ptr %field15, align 8, !dbg !36
  %istr16 = call i64 @__vela_i64_to_string(i64 %thread_id), !dbg !36
  %concat17 = call i64 @__vela_string_concat(i64 %concat12, i64 %istr16), !dbg !36
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !36
  ret i64 %concat18, !dbg !36
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @new_tls_registry(i64 %0) !dbg !37 {
entry:
  %thread_id = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %thread_id, align 8, !dbg !36
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %call = call i64 @List.new(), !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 %call, ptr %field, align 8, !dbg !38
  %thread_id1 = load i64, ptr %thread_id, align 8, !dbg !38, !tbaa !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 %thread_id1, ptr %field2, align 8, !dbg !38
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !38
  store i64 1, ptr %field3, align 8, !dbg !38
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !38
  store i64 1, ptr %field4, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  ret i64 %struct.i64, !dbg !38
}

declare i64 @List.new()

define i64 @tls_find_slot_index(i64 %0, i64 %1) !dbg !39 {
entry:
  %reg = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %reg, align 8, !dbg !38
  %slot_id = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %slot_id, align 8, !dbg !38
  %i = alloca i64, align 8, !dbg !43
  store i64 0, ptr %i, align 8, !dbg !43, !tbaa !5
    #dbg_declare(ptr %i, !41, !DIExpression(), !44)
  %reg1 = load i64, ptr %reg, align 8, !dbg !45, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %slots = load i64, ptr %field, align 8, !dbg !45
  %call = call i64 @List.len(i64 %slots), !dbg !45
  %len = alloca i64, align 8, !dbg !45
  store i64 %call, ptr %len, align 8, !dbg !45
    #dbg_declare(ptr %len, !42, !DIExpression(), !46)
  br label %while.cond, !dbg !47

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !47, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond, label %while.body, label %while.end, !dbg !47

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !47, !tbaa !5
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !47
  %slots6 = load i64, ptr %field5, align 8, !dbg !47
  %i7 = load i64, ptr %i, align 8, !dbg !47, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %slots6, i64 %i7), !dbg !47
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !47
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !47
  %id = load i64, ptr %field9, align 8, !dbg !47
  %slot_id10 = load i64, ptr %slot_id, align 8, !dbg !47, !tbaa !5
  %eq = icmp eq i64 %id, %slot_id10, !dbg !47
  %eq.i64 = zext i1 %eq to i64, !dbg !47
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !47
  br i1 %cond11, label %then, label %else, !dbg !47

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !48

then:                                             ; preds = %while.body
  %i12 = load i64, ptr %i, align 8, !dbg !49, !tbaa !5
  ret i64 %i12, !dbg !49

else:                                             ; preds = %while.body
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !50, !tbaa !5
  %add = add i64 %i13, 1, !dbg !50
  store i64 %add, ptr %i, align 8, !dbg !50, !tbaa !5
  br label %while.cond, !dbg !50
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @tls_registry_create_slot(i64 %0, i64 %1) !dbg !51 {
entry:
  %reg = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %reg, align 8, !dbg !48
  %name = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %name, align 8, !dbg !48
  %reg1 = load i64, ptr %reg, align 8, !dbg !48, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  %is_active = load i64, ptr %field, align 8, !dbg !48
  %not.cmp = icmp eq i64 %is_active, 0, !dbg !48
  %not = zext i1 %not.cmp to i64, !dbg !48
  %cond = trunc i64 %not to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  ret i64 0, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %count = alloca i64, align 8, !dbg !59
  store i64 0, ptr %count, align 8, !dbg !59, !tbaa !5
    #dbg_declare(ptr %count, !53, !DIExpression(), !60)
  %ci = alloca i64, align 8, !dbg !61
  store i64 0, ptr %ci, align 8, !dbg !61, !tbaa !5
    #dbg_declare(ptr %ci, !54, !DIExpression(), !62)
  %reg2 = load i64, ptr %reg, align 8, !dbg !63, !tbaa !5
  %s.ptr3 = inttoptr i64 %reg2 to ptr, !dbg !63
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !63
  %slots = load i64, ptr %field4, align 8, !dbg !63
  %call = call i64 @List.len(i64 %slots), !dbg !63
  %len = alloca i64, align 8, !dbg !63
  store i64 %call, ptr %len, align 8, !dbg !63
    #dbg_declare(ptr %len, !55, !DIExpression(), !64)
  br label %while.cond, !dbg !65

while.cond:                                       ; preds = %while.body, %merge
  %ci5 = load i64, ptr %ci, align 8, !dbg !65, !tbaa !5
  %lt = icmp slt i64 %ci5, %call, !dbg !65
  %lt.i64 = zext i1 %lt to i64, !dbg !65
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !65
  br i1 %cond6, label %while.body, label %while.end, !dbg !65

while.body:                                       ; preds = %while.cond
  %count7 = load i64, ptr %count, align 8, !dbg !66, !tbaa !5
  %add = add i64 %count7, 1, !dbg !66
  store i64 %add, ptr %count, align 8, !dbg !66, !tbaa !5
  %ci8 = load i64, ptr %ci, align 8, !dbg !67, !tbaa !5
  %add9 = add i64 %ci8, 1, !dbg !67
  store i64 %add9, ptr %ci, align 8, !dbg !67, !tbaa !5
  br label %while.cond, !dbg !67

while.end:                                        ; preds = %while.cond
  %count10 = load i64, ptr %count, align 8, !dbg !67, !tbaa !5
  %ge = icmp sge i64 %count10, 256, !dbg !67
  %ge.i64 = zext i1 %ge to i64, !dbg !67
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !67
  br i1 %cond11, label %then12, label %else13, !dbg !67

then12:                                           ; preds = %while.end
  ret i64 0, !dbg !68

else13:                                           ; preds = %while.end
  br label %merge14, !dbg !68

merge14:                                          ; preds = %else13
  %reg15 = load i64, ptr %reg, align 8, !dbg !69, !tbaa !5
  %s.ptr16 = inttoptr i64 %reg15 to ptr, !dbg !69
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !69
  %next_slot_id = load i64, ptr %field17, align 8, !dbg !69
  %id = alloca i64, align 8, !dbg !69
  store i64 %next_slot_id, ptr %id, align 8, !dbg !69
    #dbg_declare(ptr %id, !56, !DIExpression(), !70)
  %reg18 = load i64, ptr %reg, align 8, !dbg !71, !tbaa !5
  %s.ptr19 = inttoptr i64 %reg18 to ptr, !dbg !71
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !71
  %thread_id = load i64, ptr %field20, align 8, !dbg !71
  %name21 = load i64, ptr %name, align 8, !dbg !71, !tbaa !5
  %call22 = call i64 @new_tls_slot(i64 %next_slot_id, i64 %thread_id, i64 %name21), !dbg !71
  %slot = alloca i64, align 8, !dbg !71
  store i64 %call22, ptr %slot, align 8, !dbg !71
    #dbg_declare(ptr %slot, !57, !DIExpression(), !72)
  %reg23 = load i64, ptr %reg, align 8, !dbg !71, !tbaa !5
  %s.ptr24 = inttoptr i64 %reg23 to ptr, !dbg !71
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !71
  %slots26 = load i64, ptr %field25, align 8, !dbg !71
  %call27 = call i64 @List.push(i64 %slots26, i64 %call22), !dbg !71
  %reg28 = load i64, ptr %reg, align 8, !dbg !73, !tbaa !5
  %s.ptr29 = inttoptr i64 %reg28 to ptr, !dbg !73
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !73
  %next_slot_id31 = load i64, ptr %field30, align 8, !dbg !73
  %add32 = add i64 %next_slot_id31, 1, !dbg !73
  %reg33 = load i64, ptr %reg, align 8, !dbg !73, !tbaa !5
  %s.ptr34 = inttoptr i64 %reg33 to ptr, !dbg !73
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !73
  store i64 %add32, ptr %field35, align 8, !dbg !73
  ret i64 %next_slot_id, !dbg !74
}

declare i64 @List.push(i64, i64)

define i64 @tls_registry_get(i64 %0, i64 %1) !dbg !75 {
entry:
  %reg = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %reg, align 8, !dbg !74
  %slot_id = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %slot_id, align 8, !dbg !74
  %reg1 = load i64, ptr %reg, align 8, !dbg !78, !tbaa !5
  %slot_id2 = load i64, ptr %slot_id, align 8, !dbg !78, !tbaa !5
  %call = call i64 @tls_find_slot_index(i64 %reg1, i64 %slot_id2), !dbg !78
  %idx = alloca i64, align 8, !dbg !78
  store i64 %call, ptr %idx, align 8, !dbg !78
    #dbg_declare(ptr %idx, !77, !DIExpression(), !79)
  %lt = icmp slt i64 %call, 0, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  ret i64 0, !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %reg3 = load i64, ptr %reg, align 8, !dbg !81, !tbaa !5
  %s.ptr = inttoptr i64 %reg3 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !81
  %slots = load i64, ptr %field, align 8, !dbg !81
  %tget = call i64 @__typed_list_get_8(i64 %slots, i64 %call), !dbg !81
  %call4 = call i64 @tls_slot_get(i64 %tget), !dbg !81
  ret i64 %call4, !dbg !81
}

define i64 @tls_registry_set(i64 %0, i64 %1, i64 %2) !dbg !82 {
entry:
  %reg = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %reg, align 8, !dbg !81
  %slot_id = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %slot_id, align 8, !dbg !81
  %value = alloca i64, align 8, !dbg !81
  store i64 %2, ptr %value, align 8, !dbg !81
  %reg1 = load i64, ptr %reg, align 8, !dbg !81, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !81
  %is_active = load i64, ptr %field, align 8, !dbg !81
  %not.cmp = icmp eq i64 %is_active, 0, !dbg !81
  %not = zext i1 %not.cmp to i64, !dbg !81
  %cond = trunc i64 %not to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret i64 0, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %reg2 = load i64, ptr %reg, align 8, !dbg !92, !tbaa !5
  %slot_id3 = load i64, ptr %slot_id, align 8, !dbg !92, !tbaa !5
  %call = call i64 @tls_find_slot_index(i64 %reg2, i64 %slot_id3), !dbg !92
  %idx = alloca i64, align 8, !dbg !92
  store i64 %call, ptr %idx, align 8, !dbg !92
    #dbg_declare(ptr %idx, !84, !DIExpression(), !93)
  %lt = icmp slt i64 %call, 0, !dbg !92
  %lt.i64 = zext i1 %lt to i64, !dbg !92
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !92
  br i1 %cond4, label %then5, label %else6, !dbg !92

then5:                                            ; preds = %merge
  ret i64 0, !dbg !94

else6:                                            ; preds = %merge
  br label %merge7, !dbg !94

merge7:                                           ; preds = %else6
  %reg8 = load i64, ptr %reg, align 8, !dbg !95, !tbaa !5
  %s.ptr9 = inttoptr i64 %reg8 to ptr, !dbg !95
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !95
  %slots = load i64, ptr %field10, align 8, !dbg !95
  %tget = call i64 @__typed_list_get_8(i64 %slots, i64 %call), !dbg !95
  %target = alloca i64, align 8, !dbg !95
  store i64 %tget, ptr %target, align 8, !dbg !95
    #dbg_declare(ptr %target, !85, !DIExpression(), !96)
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !95
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !95
  %state = load i64, ptr %field12, align 8, !dbg !95
  %match.res = alloca i64, align 8, !dbg !95
  store i64 0, ptr %match.res, align 8, !dbg !95
  %tag = and i64 %state, 255, !dbg !95
  %match.cmp = icmp eq i64 %tag, 2, !dbg !95
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !95

match.end:                                        ; preds = %match.arm13
  %match.val = load i64, ptr %match.res, align 8, !dbg !97
  %new_slots = alloca i64, align 8, !dbg !98
  %call14 = call i64 @List.new(), !dbg !98
  store i64 %call14, ptr %new_slots, align 8, !dbg !98, !tbaa !5
    #dbg_declare(ptr %new_slots, !86, !DIExpression(), !99)
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100, !tbaa !5
    #dbg_declare(ptr %i, !87, !DIExpression(), !101)
  %reg15 = load i64, ptr %reg, align 8, !dbg !102, !tbaa !5
  %s.ptr16 = inttoptr i64 %reg15 to ptr, !dbg !102
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !102
  %slots18 = load i64, ptr %field17, align 8, !dbg !102
  %call19 = call i64 @List.len(i64 %slots18), !dbg !102
  %len = alloca i64, align 8, !dbg !102
  store i64 %call19, ptr %len, align 8, !dbg !102
    #dbg_declare(ptr %len, !88, !DIExpression(), !103)
  br label %while.cond, !dbg !104

match.arm:                                        ; preds = %merge7
  ret i64 0, !dbg !97

match.next:                                       ; preds = %merge7
  br label %match.arm13, !dbg !97

match.arm13:                                      ; preds = %match.next
  br label %match.end, !dbg !97

while.cond:                                       ; preds = %merge28, %match.end
  %i20 = load i64, ptr %i, align 8, !dbg !104, !tbaa !5
  %lt21 = icmp slt i64 %i20, %call19, !dbg !104
  %lt.i6422 = zext i1 %lt21 to i64, !dbg !104
  %cond23 = trunc i64 %lt.i6422 to i1, !dbg !104
  br i1 %cond23, label %while.body, label %while.end, !dbg !104

while.body:                                       ; preds = %while.cond
  %i24 = load i64, ptr %i, align 8, !dbg !104, !tbaa !5
  %eq = icmp eq i64 %i24, %call, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond25 = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond25, label %then26, label %else27, !dbg !104

while.end:                                        ; preds = %while.cond
  %new_slots59 = load i64, ptr %new_slots, align 8, !dbg !105, !tbaa !5
  %reg60 = load i64, ptr %reg, align 8, !dbg !105, !tbaa !5
  %s.ptr61 = inttoptr i64 %reg60 to ptr, !dbg !105
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !105
  store i64 %new_slots59, ptr %field62, align 8, !dbg !105
  ret i64 1, !dbg !106

then26:                                           ; preds = %while.body
  %reg29 = load i64, ptr %reg, align 8, !dbg !107, !tbaa !5
  %s.ptr30 = inttoptr i64 %reg29 to ptr, !dbg !107
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !107
  %slots32 = load i64, ptr %field31, align 8, !dbg !107
  %i33 = load i64, ptr %i, align 8, !dbg !107, !tbaa !5
  %tget34 = call i64 @__typed_list_get_8(i64 %slots32, i64 %i33), !dbg !107
  %src = alloca i64, align 8, !dbg !107
  store i64 %tget34, ptr %src, align 8, !dbg !107
    #dbg_declare(ptr %src, !89, !DIExpression(), !108)
  %updated = alloca i64, align 8, !dbg !109
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !109
  %s.ptr35 = inttoptr i64 %tget34 to ptr, !dbg !109
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !109
  %id = load i64, ptr %field36, align 8, !dbg !109
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !109
  store i64 %id, ptr %field37, align 8, !dbg !109
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !109
  store i64 1, ptr %field38, align 8, !dbg !109
  %value39 = load i64, ptr %value, align 8, !dbg !109, !tbaa !5
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !109
  store i64 %value39, ptr %field40, align 8, !dbg !109
  %s.ptr41 = inttoptr i64 %tget34 to ptr, !dbg !109
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !109
  %thread_id = load i64, ptr %field42, align 8, !dbg !109
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !109
  store i64 %thread_id, ptr %field43, align 8, !dbg !109
  %s.ptr44 = inttoptr i64 %tget34 to ptr, !dbg !109
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 4, !dbg !109
  %name = load i64, ptr %field45, align 8, !dbg !109
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !109
  store i64 %name, ptr %field46, align 8, !dbg !109
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !109
  store i64 %struct.i64, ptr %updated, align 8, !dbg !109, !tbaa !5
    #dbg_declare(ptr %updated, !90, !DIExpression(), !110)
  %new_slots47 = load i64, ptr %new_slots, align 8, !dbg !109, !tbaa !5
  %updated48 = load i64, ptr %updated, align 8, !dbg !109, !tbaa !5
  %call49 = call i64 @List.push(i64 %new_slots47, i64 %updated48), !dbg !109
  br label %merge28, !dbg !109

else27:                                           ; preds = %while.body
  %new_slots50 = load i64, ptr %new_slots, align 8, !dbg !109, !tbaa !5
  %reg51 = load i64, ptr %reg, align 8, !dbg !109, !tbaa !5
  %s.ptr52 = inttoptr i64 %reg51 to ptr, !dbg !109
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !109
  %slots54 = load i64, ptr %field53, align 8, !dbg !109
  %i55 = load i64, ptr %i, align 8, !dbg !109, !tbaa !5
  %tget56 = call i64 @__typed_list_get_8(i64 %slots54, i64 %i55), !dbg !109
  %call57 = call i64 @List.push(i64 %new_slots50, i64 %tget56), !dbg !109
  br label %merge28, !dbg !109

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %call49, %then26 ], [ %call57, %else27 ], !dbg !109
  %i58 = load i64, ptr %i, align 8, !dbg !111, !tbaa !5
  %add = add i64 %i58, 1, !dbg !111
  store i64 %add, ptr %i, align 8, !dbg !111, !tbaa !5
  br label %while.cond, !dbg !111
}

define i64 @tls_registry_destroy_slot(i64 %0, i64 %1) !dbg !112 {
entry:
  %reg = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %reg, align 8, !dbg !106
  %slot_id = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %slot_id, align 8, !dbg !106
  %reg1 = load i64, ptr %reg, align 8, !dbg !106, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !106
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !106
  %is_active = load i64, ptr %field, align 8, !dbg !106
  %not.cmp = icmp eq i64 %is_active, 0, !dbg !106
  %not = zext i1 %not.cmp to i64, !dbg !106
  %cond = trunc i64 %not to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

then:                                             ; preds = %entry
  ret i64 0, !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  %reg2 = load i64, ptr %reg, align 8, !dbg !121, !tbaa !5
  %slot_id3 = load i64, ptr %slot_id, align 8, !dbg !121, !tbaa !5
  %call = call i64 @tls_find_slot_index(i64 %reg2, i64 %slot_id3), !dbg !121
  %idx = alloca i64, align 8, !dbg !121
  store i64 %call, ptr %idx, align 8, !dbg !121
    #dbg_declare(ptr %idx, !114, !DIExpression(), !122)
  %lt = icmp slt i64 %call, 0, !dbg !121
  %lt.i64 = zext i1 %lt to i64, !dbg !121
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !121
  br i1 %cond4, label %then5, label %else6, !dbg !121

then5:                                            ; preds = %merge
  ret i64 0, !dbg !123

else6:                                            ; preds = %merge
  br label %merge7, !dbg !123

merge7:                                           ; preds = %else6
  %new_slots = alloca i64, align 8, !dbg !124
  %call8 = call i64 @List.new(), !dbg !124
  store i64 %call8, ptr %new_slots, align 8, !dbg !124, !tbaa !5
    #dbg_declare(ptr %new_slots, !115, !DIExpression(), !125)
  %i = alloca i64, align 8, !dbg !126
  store i64 0, ptr %i, align 8, !dbg !126, !tbaa !5
    #dbg_declare(ptr %i, !116, !DIExpression(), !127)
  %reg9 = load i64, ptr %reg, align 8, !dbg !128, !tbaa !5
  %s.ptr10 = inttoptr i64 %reg9 to ptr, !dbg !128
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !128
  %slots = load i64, ptr %field11, align 8, !dbg !128
  %call12 = call i64 @List.len(i64 %slots), !dbg !128
  %len = alloca i64, align 8, !dbg !128
  store i64 %call12, ptr %len, align 8, !dbg !128
    #dbg_declare(ptr %len, !117, !DIExpression(), !129)
  br label %while.cond, !dbg !130

while.cond:                                       ; preds = %merge21, %merge7
  %i13 = load i64, ptr %i, align 8, !dbg !130, !tbaa !5
  %lt14 = icmp slt i64 %i13, %call12, !dbg !130
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !130
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !130
  br i1 %cond16, label %while.body, label %while.end, !dbg !130

while.body:                                       ; preds = %while.cond
  %i17 = load i64, ptr %i, align 8, !dbg !130, !tbaa !5
  %eq = icmp eq i64 %i17, %call, !dbg !130
  %eq.i64 = zext i1 %eq to i64, !dbg !130
  %cond18 = trunc i64 %eq.i64 to i1, !dbg !130
  br i1 %cond18, label %then19, label %else20, !dbg !130

while.end:                                        ; preds = %while.cond
  %new_slots50 = load i64, ptr %new_slots, align 8, !dbg !131, !tbaa !5
  %reg51 = load i64, ptr %reg, align 8, !dbg !131, !tbaa !5
  %s.ptr52 = inttoptr i64 %reg51 to ptr, !dbg !131
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !131
  store i64 %new_slots50, ptr %field53, align 8, !dbg !131
  ret i64 1, !dbg !132

then19:                                           ; preds = %while.body
  %reg22 = load i64, ptr %reg, align 8, !dbg !133, !tbaa !5
  %s.ptr23 = inttoptr i64 %reg22 to ptr, !dbg !133
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !133
  %slots25 = load i64, ptr %field24, align 8, !dbg !133
  %i26 = load i64, ptr %i, align 8, !dbg !133, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %slots25, i64 %i26), !dbg !133
  %src = alloca i64, align 8, !dbg !133
  store i64 %tget, ptr %src, align 8, !dbg !133
    #dbg_declare(ptr %src, !118, !DIExpression(), !134)
  %destroyed = alloca i64, align 8, !dbg !135
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !135
  %s.ptr27 = inttoptr i64 %tget to ptr, !dbg !135
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !135
  %id = load i64, ptr %field28, align 8, !dbg !135
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !135
  store i64 %id, ptr %field29, align 8, !dbg !135
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !135
  store i64 2, ptr %field30, align 8, !dbg !135
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !135
  store i64 0, ptr %field31, align 8, !dbg !135
  %s.ptr32 = inttoptr i64 %tget to ptr, !dbg !135
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !135
  %thread_id = load i64, ptr %field33, align 8, !dbg !135
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !135
  store i64 %thread_id, ptr %field34, align 8, !dbg !135
  %s.ptr35 = inttoptr i64 %tget to ptr, !dbg !135
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 4, !dbg !135
  %name = load i64, ptr %field36, align 8, !dbg !135
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !135
  store i64 %name, ptr %field37, align 8, !dbg !135
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !135
  store i64 %struct.i64, ptr %destroyed, align 8, !dbg !135, !tbaa !5
    #dbg_declare(ptr %destroyed, !119, !DIExpression(), !136)
  %new_slots38 = load i64, ptr %new_slots, align 8, !dbg !135, !tbaa !5
  %destroyed39 = load i64, ptr %destroyed, align 8, !dbg !135, !tbaa !5
  %call40 = call i64 @List.push(i64 %new_slots38, i64 %destroyed39), !dbg !135
  br label %merge21, !dbg !135

else20:                                           ; preds = %while.body
  %new_slots41 = load i64, ptr %new_slots, align 8, !dbg !135, !tbaa !5
  %reg42 = load i64, ptr %reg, align 8, !dbg !135, !tbaa !5
  %s.ptr43 = inttoptr i64 %reg42 to ptr, !dbg !135
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !135
  %slots45 = load i64, ptr %field44, align 8, !dbg !135
  %i46 = load i64, ptr %i, align 8, !dbg !135, !tbaa !5
  %tget47 = call i64 @__typed_list_get_8(i64 %slots45, i64 %i46), !dbg !135
  %call48 = call i64 @List.push(i64 %new_slots41, i64 %tget47), !dbg !135
  br label %merge21, !dbg !135

merge21:                                          ; preds = %else20, %then19
  %ifval = phi i64 [ %call40, %then19 ], [ %call48, %else20 ], !dbg !135
  %i49 = load i64, ptr %i, align 8, !dbg !137, !tbaa !5
  %add = add i64 %i49, 1, !dbg !137
  store i64 %add, ptr %i, align 8, !dbg !137, !tbaa !5
  br label %while.cond, !dbg !137
}

define i64 @tls_registry_cleanup(i64 %0) !dbg !138 {
entry:
  %reg = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %reg, align 8, !dbg !132
  %reg1 = load i64, ptr %reg, align 8, !dbg !145, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !145
  %slots = load i64, ptr %field, align 8, !dbg !145
  %call = call i64 @List.len(i64 %slots), !dbg !145
  %len = alloca i64, align 8, !dbg !145
  store i64 %call, ptr %len, align 8, !dbg !145
    #dbg_declare(ptr %len, !140, !DIExpression(), !146)
  %new_slots = alloca i64, align 8, !dbg !147
  %call2 = call i64 @List.new(), !dbg !147
  store i64 %call2, ptr %new_slots, align 8, !dbg !147, !tbaa !5
    #dbg_declare(ptr %new_slots, !141, !DIExpression(), !148)
  %ri = alloca i64, align 8, !dbg !149
  %sub = sub i64 %call, 1, !dbg !149
  store i64 %sub, ptr %ri, align 8, !dbg !149, !tbaa !5
    #dbg_declare(ptr %ri, !142, !DIExpression(), !150)
  br label %while.cond, !dbg !151

while.cond:                                       ; preds = %while.body, %entry
  %ri3 = load i64, ptr %ri, align 8, !dbg !151, !tbaa !5
  %ge = icmp sge i64 %ri3, 0, !dbg !151
  %ge.i64 = zext i1 %ge to i64, !dbg !151
  %cond = trunc i64 %ge.i64 to i1, !dbg !151
  br i1 %cond, label %while.body, label %while.end, !dbg !151

while.body:                                       ; preds = %while.cond
  %reg4 = load i64, ptr %reg, align 8, !dbg !152, !tbaa !5
  %s.ptr5 = inttoptr i64 %reg4 to ptr, !dbg !152
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !152
  %slots7 = load i64, ptr %field6, align 8, !dbg !152
  %ri8 = load i64, ptr %ri, align 8, !dbg !152, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %slots7, i64 %ri8), !dbg !152
  %src = alloca i64, align 8, !dbg !152
  store i64 %tget, ptr %src, align 8, !dbg !152
    #dbg_declare(ptr %src, !143, !DIExpression(), !153)
  %destroyed = alloca i64, align 8, !dbg !154
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !154
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !154
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !154
  %id = load i64, ptr %field10, align 8, !dbg !154
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !154
  store i64 %id, ptr %field11, align 8, !dbg !154
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !154
  store i64 2, ptr %field12, align 8, !dbg !154
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !154
  store i64 0, ptr %field13, align 8, !dbg !154
  %s.ptr14 = inttoptr i64 %tget to ptr, !dbg !154
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !154
  %thread_id = load i64, ptr %field15, align 8, !dbg !154
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !154
  store i64 %thread_id, ptr %field16, align 8, !dbg !154
  %s.ptr17 = inttoptr i64 %tget to ptr, !dbg !154
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !154
  %name = load i64, ptr %field18, align 8, !dbg !154
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !154
  store i64 %name, ptr %field19, align 8, !dbg !154
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !154
  store i64 %struct.i64, ptr %destroyed, align 8, !dbg !154, !tbaa !5
    #dbg_declare(ptr %destroyed, !144, !DIExpression(), !155)
  %new_slots20 = load i64, ptr %new_slots, align 8, !dbg !154, !tbaa !5
  %destroyed21 = load i64, ptr %destroyed, align 8, !dbg !154, !tbaa !5
  %call22 = call i64 @List.push(i64 %new_slots20, i64 %destroyed21), !dbg !154
  %ri23 = load i64, ptr %ri, align 8, !dbg !156, !tbaa !5
  %sub24 = sub i64 %ri23, 1, !dbg !156
  store i64 %sub24, ptr %ri, align 8, !dbg !156, !tbaa !5
  br label %while.cond, !dbg !156

while.end:                                        ; preds = %while.cond
  %new_slots25 = load i64, ptr %new_slots, align 8, !dbg !157, !tbaa !5
  %reg26 = load i64, ptr %reg, align 8, !dbg !157, !tbaa !5
  %s.ptr27 = inttoptr i64 %reg26 to ptr, !dbg !157
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !157
  store i64 %new_slots25, ptr %field28, align 8, !dbg !157
  %reg29 = load i64, ptr %reg, align 8, !dbg !158, !tbaa !5
  %s.ptr30 = inttoptr i64 %reg29 to ptr, !dbg !158
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !158
  store i64 0, ptr %field31, align 8, !dbg !158
  ret i64 0, !dbg !158
}

define i64 @tls_registry_slot_count(i64 %0) !dbg !159 {
entry:
  %reg = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %reg, align 8, !dbg !158
  %count = alloca i64, align 8, !dbg !164
  store i64 0, ptr %count, align 8, !dbg !164, !tbaa !5
    #dbg_declare(ptr %count, !161, !DIExpression(), !165)
  %i = alloca i64, align 8, !dbg !166
  store i64 0, ptr %i, align 8, !dbg !166, !tbaa !5
    #dbg_declare(ptr %i, !162, !DIExpression(), !167)
  %reg1 = load i64, ptr %reg, align 8, !dbg !168, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !168
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !168
  %slots = load i64, ptr %field, align 8, !dbg !168
  %call = call i64 @List.len(i64 %slots), !dbg !168
  %len = alloca i64, align 8, !dbg !168
  store i64 %call, ptr %len, align 8, !dbg !168
    #dbg_declare(ptr %len, !163, !DIExpression(), !169)
  br label %while.cond, !dbg !170

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !170, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !170
  %lt.i64 = zext i1 %lt to i64, !dbg !170
  %cond = trunc i64 %lt.i64 to i1, !dbg !170
  br i1 %cond, label %while.body, label %while.end, !dbg !170

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !171, !tbaa !5
  %add = add i64 %count3, 1, !dbg !171
  store i64 %add, ptr %count, align 8, !dbg !171, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !172, !tbaa !5
  %add5 = add i64 %i4, 1, !dbg !172
  store i64 %add5, ptr %i, align 8, !dbg !172, !tbaa !5
  br label %while.cond, !dbg !172

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !173, !tbaa !5
  ret i64 %count6, !dbg !173
}

define i64 @tls_registry_is_active(i64 %0) !dbg !174 {
entry:
  %reg = alloca i64, align 8, !dbg !173
  store i64 %0, ptr %reg, align 8, !dbg !173
  %reg1 = load i64, ptr %reg, align 8, !dbg !175, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !175
  %is_active = load i64, ptr %field, align 8, !dbg !175
  ret i64 %is_active, !dbg !175
}

define i64 @tls_registry_summary(i64 %0) !dbg !176 {
entry:
  %reg = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %reg, align 8, !dbg !175
  %reg1 = load i64, ptr %reg, align 8, !dbg !180, !tbaa !5
  %call = call i64 @tls_registry_slot_count(i64 %reg1), !dbg !180
  %count = alloca i64, align 8, !dbg !180
  store i64 %call, ptr %count, align 8, !dbg !180
    #dbg_declare(ptr %count, !178, !DIExpression(), !181)
  %active_str = alloca i64, align 8, !dbg !182
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %active_str, align 8, !dbg !182, !tbaa !5
    #dbg_declare(ptr %active_str, !179, !DIExpression(), !183)
  %reg2 = load i64, ptr %reg, align 8, !dbg !182, !tbaa !5
  %s.ptr = inttoptr i64 %reg2 to ptr, !dbg !182
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !182
  %is_active = load i64, ptr %field, align 8, !dbg !182
  %cond = trunc i64 %is_active to i1, !dbg !182
  br i1 %cond, label %then, label %else, !dbg !182

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %active_str, align 8, !dbg !184, !tbaa !5
  br label %merge, !dbg !184

else:                                             ; preds = %entry
  br label %merge, !dbg !184

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !184
  %reg3 = load i64, ptr %reg, align 8, !dbg !185, !tbaa !5
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !185
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !185
  %thread_id = load i64, ptr %field5, align 8, !dbg !185
  %istr = call i64 @__vela_i64_to_string(i64 %thread_id), !dbg !185
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %istr), !dbg !185
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !185
  %istr7 = call i64 @__vela_i64_to_string(i64 %call), !dbg !185
  %concat8 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr7), !dbg !185
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !185
  %active_str10 = load i64, ptr %active_str, align 8, !dbg !185, !tbaa !5
  %concat11 = call i64 @__vela_string_concat(i64 %concat9, i64 %active_str10), !dbg !185
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !185
  ret i64 %concat12, !dbg !185
}

define i64 @new_tls_arena(i64 %0) !dbg !186 {
entry:
  %thread_id = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %thread_id, align 8, !dbg !185
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !187
  %thread_id1 = load i64, ptr %thread_id, align 8, !dbg !187, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !187
  store i64 %thread_id1, ptr %field, align 8, !dbg !187
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !187
  store i64 0, ptr %field2, align 8, !dbg !187
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !187
  store i64 0, ptr %field3, align 8, !dbg !187
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !187
  store i64 1, ptr %field4, align 8, !dbg !187
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !187
  ret i64 %struct.i64, !dbg !187
}

define i64 @tls_arena_track_alloc(i64 %0, i64 %1) !dbg !188 {
entry:
  %arena = alloca i64, align 8, !dbg !187
  store i64 %0, ptr %arena, align 8, !dbg !187
  %bytes = alloca i64, align 8, !dbg !187
  store i64 %1, ptr %bytes, align 8, !dbg !187
  %arena1 = load i64, ptr %arena, align 8, !dbg !187, !tbaa !5
  %s.ptr = inttoptr i64 %arena1 to ptr, !dbg !187
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !187
  %is_valid = load i64, ptr %field, align 8, !dbg !187
  %not.cmp = icmp eq i64 %is_valid, 0, !dbg !187
  %not = zext i1 %not.cmp to i64, !dbg !187
  %cond = trunc i64 %not to i1, !dbg !187
  br i1 %cond, label %then, label %else, !dbg !187

then:                                             ; preds = %entry
  ret i64 0, !dbg !189

else:                                             ; preds = %entry
  br label %merge, !dbg !189

merge:                                            ; preds = %else
  %arena2 = load i64, ptr %arena, align 8, !dbg !190, !tbaa !5
  %s.ptr3 = inttoptr i64 %arena2 to ptr, !dbg !190
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !190
  %bytes_allocated = load i64, ptr %field4, align 8, !dbg !190
  %bytes5 = load i64, ptr %bytes, align 8, !dbg !190, !tbaa !5
  %add = add i64 %bytes_allocated, %bytes5, !dbg !190
  %arena6 = load i64, ptr %arena, align 8, !dbg !190, !tbaa !5
  %s.ptr7 = inttoptr i64 %arena6 to ptr, !dbg !190
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !190
  store i64 %add, ptr %field8, align 8, !dbg !190
  ret i64 %add, !dbg !190
}

define i64 @tls_arena_reset(i64 %0) !dbg !191 {
entry:
  %arena = alloca i64, align 8, !dbg !190
  store i64 %0, ptr %arena, align 8, !dbg !190
  %arena1 = load i64, ptr %arena, align 8, !dbg !190, !tbaa !5
  %s.ptr = inttoptr i64 %arena1 to ptr, !dbg !190
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !190
  %is_valid = load i64, ptr %field, align 8, !dbg !190
  %not.cmp = icmp eq i64 %is_valid, 0, !dbg !190
  %not = zext i1 %not.cmp to i64, !dbg !190
  %cond = trunc i64 %not to i1, !dbg !190
  br i1 %cond, label %then, label %else, !dbg !190

then:                                             ; preds = %entry
  ret i64 0, !dbg !192

else:                                             ; preds = %entry
  br label %merge, !dbg !192

merge:                                            ; preds = %else
  %arena2 = load i64, ptr %arena, align 8, !dbg !193, !tbaa !5
  %s.ptr3 = inttoptr i64 %arena2 to ptr, !dbg !193
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !193
  store i64 0, ptr %field4, align 8, !dbg !193
  %arena5 = load i64, ptr %arena, align 8, !dbg !194, !tbaa !5
  %s.ptr6 = inttoptr i64 %arena5 to ptr, !dbg !194
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !194
  %reset_count = load i64, ptr %field7, align 8, !dbg !194
  %add = add i64 %reset_count, 1, !dbg !194
  %arena8 = load i64, ptr %arena, align 8, !dbg !194, !tbaa !5
  %s.ptr9 = inttoptr i64 %arena8 to ptr, !dbg !194
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !194
  store i64 %add, ptr %field10, align 8, !dbg !194
  ret i64 %add, !dbg !194
}

define i64 @tls_arena_invalidate(i64 %0) !dbg !195 {
entry:
  %arena = alloca i64, align 8, !dbg !194
  store i64 %0, ptr %arena, align 8, !dbg !194
  %arena1 = load i64, ptr %arena, align 8, !dbg !196, !tbaa !5
  %s.ptr = inttoptr i64 %arena1 to ptr, !dbg !196
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !196
  store i64 0, ptr %field, align 8, !dbg !196
  ret i64 0, !dbg !196
}

define i64 @tls_arena_is_valid(i64 %0) !dbg !197 {
entry:
  %arena = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %arena, align 8, !dbg !196
  %arena1 = load i64, ptr %arena, align 8, !dbg !198, !tbaa !5
  %s.ptr = inttoptr i64 %arena1 to ptr, !dbg !198
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !198
  %is_valid = load i64, ptr %field, align 8, !dbg !198
  ret i64 %is_valid, !dbg !198
}

define i64 @tls_arena_summary(i64 %0) !dbg !199 {
entry:
  %arena = alloca i64, align 8, !dbg !198
  store i64 %0, ptr %arena, align 8, !dbg !198
  %valid_str = alloca i64, align 8, !dbg !202
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %valid_str, align 8, !dbg !202, !tbaa !5
    #dbg_declare(ptr %valid_str, !201, !DIExpression(), !203)
  %arena1 = load i64, ptr %arena, align 8, !dbg !202, !tbaa !5
  %s.ptr = inttoptr i64 %arena1 to ptr, !dbg !202
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !202
  %is_valid = load i64, ptr %field, align 8, !dbg !202
  %cond = trunc i64 %is_valid to i1, !dbg !202
  br i1 %cond, label %then, label %else, !dbg !202

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %valid_str, align 8, !dbg !204, !tbaa !5
  br label %merge, !dbg !204

else:                                             ; preds = %entry
  br label %merge, !dbg !204

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !204
  %arena2 = load i64, ptr %arena, align 8, !dbg !205, !tbaa !5
  %s.ptr3 = inttoptr i64 %arena2 to ptr, !dbg !205
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !205
  %thread_id = load i64, ptr %field4, align 8, !dbg !205
  %istr = call i64 @__vela_i64_to_string(i64 %thread_id), !dbg !205
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %istr), !dbg !205
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !205
  %arena6 = load i64, ptr %arena, align 8, !dbg !205, !tbaa !5
  %s.ptr7 = inttoptr i64 %arena6 to ptr, !dbg !205
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !205
  %bytes_allocated = load i64, ptr %field8, align 8, !dbg !205
  %istr9 = call i64 @__vela_i64_to_string(i64 %bytes_allocated), !dbg !205
  %concat10 = call i64 @__vela_string_concat(i64 %concat5, i64 %istr9), !dbg !205
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !205
  %arena12 = load i64, ptr %arena, align 8, !dbg !205, !tbaa !5
  %s.ptr13 = inttoptr i64 %arena12 to ptr, !dbg !205
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !205
  %reset_count = load i64, ptr %field14, align 8, !dbg !205
  %istr15 = call i64 @__vela_i64_to_string(i64 %reset_count), !dbg !205
  %concat16 = call i64 @__vela_string_concat(i64 %concat11, i64 %istr15), !dbg !205
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !205
  %valid_str18 = load i64, ptr %valid_str, align 8, !dbg !205, !tbaa !5
  %concat19 = call i64 @__vela_string_concat(i64 %concat17, i64 %valid_str18), !dbg !205
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !205
  ret i64 %concat20, !dbg !205
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/thread/tls.vl", directory: ".")
!2 = distinct !DISubprogram(name: "tls_state_name", linkageName: "tls_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 98, column: 33, scope: !2)
!10 = !DILocation(line: 96, column: 37, scope: !2)
!11 = !DILocation(line: 97, column: 35, scope: !2)
!12 = distinct !DISubprogram(name: "tls_state_is_accessible", linkageName: "tls_state_is_accessible", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 108, column: 16, scope: !12)
!14 = !DILocation(line: 107, column: 35, scope: !12)
!15 = distinct !DISubprogram(name: "new_tls_slot", linkageName: "new_tls_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 118, column: 5, scope: !15)
!17 = distinct !DISubprogram(name: "tls_slot_get", linkageName: "tls_slot_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 131, column: 9, scope: !17)
!19 = !DILocation(line: 133, column: 5, scope: !17)
!20 = distinct !DISubprogram(name: "tls_slot_set", linkageName: "tls_slot_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 141, column: 33, scope: !20)
!22 = !DILocation(line: 144, column: 16, scope: !20)
!23 = !DILocation(line: 145, column: 16, scope: !20)
!24 = !DILocation(line: 146, column: 5, scope: !20)
!25 = distinct !DISubprogram(name: "tls_slot_is_initialized", linkageName: "tls_slot_is_initialized", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 151, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "tls_slot_destroy", linkageName: "tls_slot_destroy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 158, column: 16, scope: !27)
!29 = !DILocation(line: 159, column: 16, scope: !27)
!30 = distinct !DISubprogram(name: "tls_slot_summary", linkageName: "tls_slot_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "sname", scope: !30, file: !1, line: 164, type: !33)
!33 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!34 = !DILocation(line: 164, column: 5, scope: !30)
!35 = !DILocation(line: 164, scope: !30)
!36 = !DILocation(line: 165, column: 5, scope: !30)
!37 = distinct !DISubprogram(name: "new_tls_registry", linkageName: "new_tls_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 176, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "tls_find_slot_index", linkageName: "tls_find_slot_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42}
!41 = !DILocalVariable(name: "i", scope: !39, file: !1, line: 188, type: !33)
!42 = !DILocalVariable(name: "len", scope: !39, file: !1, line: 189, type: !33)
!43 = !DILocation(line: 188, column: 5, scope: !39)
!44 = !DILocation(line: 188, scope: !39)
!45 = !DILocation(line: 189, column: 5, scope: !39)
!46 = !DILocation(line: 189, scope: !39)
!47 = !DILocation(line: 190, column: 5, scope: !39)
!48 = !DILocation(line: 196, column: 5, scope: !39)
!49 = !DILocation(line: 192, column: 13, scope: !39)
!50 = !DILocation(line: 194, column: 11, scope: !39)
!51 = distinct !DISubprogram(name: "tls_registry_create_slot", linkageName: "tls_registry_create_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55, !56, !57}
!53 = !DILocalVariable(name: "count", scope: !51, file: !1, line: 207, type: !33)
!54 = !DILocalVariable(name: "ci", scope: !51, file: !1, line: 208, type: !33)
!55 = !DILocalVariable(name: "len", scope: !51, file: !1, line: 209, type: !33)
!56 = !DILocalVariable(name: "id", scope: !51, file: !1, line: 217, type: !33)
!57 = !DILocalVariable(name: "slot", scope: !51, file: !1, line: 218, type: !33)
!58 = !DILocation(line: 204, column: 9, scope: !51)
!59 = !DILocation(line: 207, column: 5, scope: !51)
!60 = !DILocation(line: 207, scope: !51)
!61 = !DILocation(line: 208, column: 5, scope: !51)
!62 = !DILocation(line: 208, scope: !51)
!63 = !DILocation(line: 209, column: 5, scope: !51)
!64 = !DILocation(line: 209, scope: !51)
!65 = !DILocation(line: 210, column: 5, scope: !51)
!66 = !DILocation(line: 211, column: 15, scope: !51)
!67 = !DILocation(line: 212, column: 12, scope: !51)
!68 = !DILocation(line: 215, column: 9, scope: !51)
!69 = !DILocation(line: 217, column: 5, scope: !51)
!70 = !DILocation(line: 217, scope: !51)
!71 = !DILocation(line: 218, column: 5, scope: !51)
!72 = !DILocation(line: 218, scope: !51)
!73 = !DILocation(line: 220, column: 22, scope: !51)
!74 = !DILocation(line: 221, column: 5, scope: !51)
!75 = distinct !DISubprogram(name: "tls_registry_get", linkageName: "tls_registry_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77}
!77 = !DILocalVariable(name: "idx", scope: !75, file: !1, line: 227, type: !33)
!78 = !DILocation(line: 227, column: 5, scope: !75)
!79 = !DILocation(line: 227, scope: !75)
!80 = !DILocation(line: 229, column: 9, scope: !75)
!81 = !DILocation(line: 231, column: 5, scope: !75)
!82 = distinct !DISubprogram(name: "tls_registry_set", linkageName: "tls_registry_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85, !86, !87, !88, !89, !90}
!84 = !DILocalVariable(name: "idx", scope: !82, file: !1, line: 242, type: !33)
!85 = !DILocalVariable(name: "target", scope: !82, file: !1, line: 247, type: !33)
!86 = !DILocalVariable(name: "new_slots", scope: !82, file: !1, line: 253, type: !33)
!87 = !DILocalVariable(name: "i", scope: !82, file: !1, line: 254, type: !33)
!88 = !DILocalVariable(name: "len", scope: !82, file: !1, line: 255, type: !33)
!89 = !DILocalVariable(name: "src", scope: !82, file: !1, line: 258, type: !33)
!90 = !DILocalVariable(name: "updated", scope: !82, file: !1, line: 259, type: !33)
!91 = !DILocation(line: 240, column: 9, scope: !82)
!92 = !DILocation(line: 242, column: 5, scope: !82)
!93 = !DILocation(line: 242, scope: !82)
!94 = !DILocation(line: 244, column: 9, scope: !82)
!95 = !DILocation(line: 247, column: 5, scope: !82)
!96 = !DILocation(line: 247, scope: !82)
!97 = !DILocation(line: 249, column: 33, scope: !82)
!98 = !DILocation(line: 253, column: 5, scope: !82)
!99 = !DILocation(line: 253, scope: !82)
!100 = !DILocation(line: 254, column: 5, scope: !82)
!101 = !DILocation(line: 254, scope: !82)
!102 = !DILocation(line: 255, column: 5, scope: !82)
!103 = !DILocation(line: 255, scope: !82)
!104 = !DILocation(line: 256, column: 5, scope: !82)
!105 = !DILocation(line: 272, column: 15, scope: !82)
!106 = !DILocation(line: 273, column: 5, scope: !82)
!107 = !DILocation(line: 258, column: 13, scope: !82)
!108 = !DILocation(line: 258, scope: !82)
!109 = !DILocation(line: 259, column: 13, scope: !82)
!110 = !DILocation(line: 259, scope: !82)
!111 = !DILocation(line: 270, column: 11, scope: !82)
!112 = distinct !DISubprogram(name: "tls_registry_destroy_slot", linkageName: "tls_registry_destroy_slot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116, !117, !118, !119}
!114 = !DILocalVariable(name: "idx", scope: !112, file: !1, line: 283, type: !33)
!115 = !DILocalVariable(name: "new_slots", scope: !112, file: !1, line: 288, type: !33)
!116 = !DILocalVariable(name: "i", scope: !112, file: !1, line: 289, type: !33)
!117 = !DILocalVariable(name: "len", scope: !112, file: !1, line: 290, type: !33)
!118 = !DILocalVariable(name: "src", scope: !112, file: !1, line: 293, type: !33)
!119 = !DILocalVariable(name: "destroyed", scope: !112, file: !1, line: 294, type: !33)
!120 = !DILocation(line: 281, column: 9, scope: !112)
!121 = !DILocation(line: 283, column: 5, scope: !112)
!122 = !DILocation(line: 283, scope: !112)
!123 = !DILocation(line: 285, column: 9, scope: !112)
!124 = !DILocation(line: 288, column: 5, scope: !112)
!125 = !DILocation(line: 288, scope: !112)
!126 = !DILocation(line: 289, column: 5, scope: !112)
!127 = !DILocation(line: 289, scope: !112)
!128 = !DILocation(line: 290, column: 5, scope: !112)
!129 = !DILocation(line: 290, scope: !112)
!130 = !DILocation(line: 291, column: 5, scope: !112)
!131 = !DILocation(line: 307, column: 15, scope: !112)
!132 = !DILocation(line: 308, column: 5, scope: !112)
!133 = !DILocation(line: 293, column: 13, scope: !112)
!134 = !DILocation(line: 293, scope: !112)
!135 = !DILocation(line: 294, column: 13, scope: !112)
!136 = !DILocation(line: 294, scope: !112)
!137 = !DILocation(line: 305, column: 11, scope: !112)
!138 = distinct !DISubprogram(name: "tls_registry_cleanup", linkageName: "tls_registry_cleanup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141, !142, !143, !144}
!140 = !DILocalVariable(name: "len", scope: !138, file: !1, line: 316, type: !33)
!141 = !DILocalVariable(name: "new_slots", scope: !138, file: !1, line: 320, type: !33)
!142 = !DILocalVariable(name: "ri", scope: !138, file: !1, line: 321, type: !33)
!143 = !DILocalVariable(name: "src", scope: !138, file: !1, line: 323, type: !33)
!144 = !DILocalVariable(name: "destroyed", scope: !138, file: !1, line: 324, type: !33)
!145 = !DILocation(line: 316, column: 5, scope: !138)
!146 = !DILocation(line: 316, scope: !138)
!147 = !DILocation(line: 320, column: 5, scope: !138)
!148 = !DILocation(line: 320, scope: !138)
!149 = !DILocation(line: 321, column: 5, scope: !138)
!150 = !DILocation(line: 321, scope: !138)
!151 = !DILocation(line: 322, column: 5, scope: !138)
!152 = !DILocation(line: 323, column: 9, scope: !138)
!153 = !DILocation(line: 323, scope: !138)
!154 = !DILocation(line: 324, column: 9, scope: !138)
!155 = !DILocation(line: 324, scope: !138)
!156 = !DILocation(line: 332, column: 12, scope: !138)
!157 = !DILocation(line: 334, column: 15, scope: !138)
!158 = !DILocation(line: 335, column: 19, scope: !138)
!159 = distinct !DISubprogram(name: "tls_registry_slot_count", linkageName: "tls_registry_slot_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162, !163}
!161 = !DILocalVariable(name: "count", scope: !159, file: !1, line: 340, type: !33)
!162 = !DILocalVariable(name: "i", scope: !159, file: !1, line: 341, type: !33)
!163 = !DILocalVariable(name: "len", scope: !159, file: !1, line: 342, type: !33)
!164 = !DILocation(line: 340, column: 5, scope: !159)
!165 = !DILocation(line: 340, scope: !159)
!166 = !DILocation(line: 341, column: 5, scope: !159)
!167 = !DILocation(line: 341, scope: !159)
!168 = !DILocation(line: 342, column: 5, scope: !159)
!169 = !DILocation(line: 342, scope: !159)
!170 = !DILocation(line: 343, column: 5, scope: !159)
!171 = !DILocation(line: 344, column: 15, scope: !159)
!172 = !DILocation(line: 345, column: 11, scope: !159)
!173 = !DILocation(line: 347, column: 5, scope: !159)
!174 = distinct !DISubprogram(name: "tls_registry_is_active", linkageName: "tls_registry_is_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!175 = !DILocation(line: 353, column: 5, scope: !174)
!176 = distinct !DISubprogram(name: "tls_registry_summary", linkageName: "tls_registry_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178, !179}
!178 = !DILocalVariable(name: "count", scope: !176, file: !1, line: 358, type: !33)
!179 = !DILocalVariable(name: "active_str", scope: !176, file: !1, line: 359, type: !33)
!180 = !DILocation(line: 358, column: 5, scope: !176)
!181 = !DILocation(line: 358, scope: !176)
!182 = !DILocation(line: 359, column: 5, scope: !176)
!183 = !DILocation(line: 359, scope: !176)
!184 = !DILocation(line: 361, column: 20, scope: !176)
!185 = !DILocation(line: 363, column: 5, scope: !176)
!186 = distinct !DISubprogram(name: "new_tls_arena", linkageName: "new_tls_arena", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!187 = !DILocation(line: 373, column: 5, scope: !186)
!188 = distinct !DISubprogram(name: "tls_arena_track_alloc", linkageName: "tls_arena_track_alloc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!189 = !DILocation(line: 387, column: 9, scope: !188)
!190 = !DILocation(line: 389, column: 27, scope: !188)
!191 = distinct !DISubprogram(name: "tls_arena_reset", linkageName: "tls_arena_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!192 = !DILocation(line: 397, column: 9, scope: !191)
!193 = !DILocation(line: 399, column: 27, scope: !191)
!194 = !DILocation(line: 400, column: 23, scope: !191)
!195 = distinct !DISubprogram(name: "tls_arena_invalidate", linkageName: "tls_arena_invalidate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!196 = !DILocation(line: 406, column: 20, scope: !195)
!197 = distinct !DISubprogram(name: "tls_arena_is_valid", linkageName: "tls_arena_is_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!198 = !DILocation(line: 412, column: 5, scope: !197)
!199 = distinct !DISubprogram(name: "tls_arena_summary", linkageName: "tls_arena_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !200)
!200 = !{!201}
!201 = !DILocalVariable(name: "valid_str", scope: !199, file: !1, line: 417, type: !33)
!202 = !DILocation(line: 417, column: 5, scope: !199)
!203 = !DILocation(line: 417, scope: !199)
!204 = !DILocation(line: 419, column: 19, scope: !199)
!205 = !DILocation(line: 421, column: 5, scope: !199)
