; ModuleID = 'bootstrap/stage2/src/runtime/async/executor_v2.vl'
source_filename = "bootstrap/stage2/src/runtime/async/executor_v2.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ORD_RELAXED = constant i64 0
@ORD_ACQUIRE = constant i64 1
@ORD_RELEASE = constant i64 2
@ORD_ACQ_REL = constant i64 3
@RUNQ_SIZE = constant i64 256
@RUNQ_MASK = constant i64 255
@RUNQ_OFF_HEAD = constant i64 0
@RUNQ_OFF_TAIL = constant i64 8
@RUNQ_OFF_NEXT = constant i64 16
@RUNQ_OFF_BUF = constant i64 32
@RUNQ_ALLOC_SIZE = constant i64 2080
@EXEC_OFF_QUEUE = constant i64 0
@EXEC_OFF_SLOTS = constant i64 8
@EXEC_OFF_MAX = constant i64 16
@EXEC_OFF_NEXT_ID = constant i64 24
@EXEC_OFF_COMPLETED = constant i64 32
@EXEC_OFF_ACTIVE = constant i64 40
@EXEC_OFF_CANCEL_FLAGS = constant i64 48
@EXEC_HEADER_SIZE = constant i64 56
@SLOT_OFF_ID = constant i64 0
@SLOT_OFF_POLL_FN = constant i64 8
@SLOT_OFF_TASK_DATA = constant i64 16
@SLOT_OFF_STATE = constant i64 24
@SLOT_OFF_RESULT = constant i64 32
@SLOT_SIZE = constant i64 40
@STATE_UNUSED = constant i64 0
@STATE_READY = constant i64 1
@STATE_RUNNING = constant i64 2
@STATE_DONE = constant i64 3
@STATE_CANCELLED = constant i64 4
@MAX_ITERATIONS = constant i64 1000000

declare i64 @calloc(i64, i64)

declare i64 @__vela_call_poll_fn(i64, i64, i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @__vela_atomic_cmpxchg_u64(i64, i64, i64, i64, i64)

define internal i64 @mem_load(i64 %0) !dbg !2 {
entry:
  %ptr = alloca i64, align 8
  store i64 %0, ptr %ptr, align 8
  %ptr1 = load i64, ptr %ptr, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_atomic_load_u64(i64 %ptr1, i64 0), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @mem_store(i64 %0, i64 %1) !dbg !10 {
entry:
  %ptr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ptr, align 8, !dbg !5
  %val = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %val, align 8, !dbg !5
  %ptr1 = load i64, ptr %ptr, align 8, !dbg !5, !tbaa !6
  %val2 = load i64, ptr %val, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_atomic_store_u64(i64 %ptr1, i64 %val2, i64 0), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @atomic_exchange(i64 %0, i64 %1) !dbg !11 {
entry:
  %ptr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ptr, align 8, !dbg !5
  %new_val = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %new_val, align 8, !dbg !5
  %old = alloca i64, align 8, !dbg !16
  %ptr1 = load i64, ptr %ptr, align 8, !dbg !16, !tbaa !6
  %call = call i64 @__vela_atomic_load_u64(i64 %ptr1, i64 1), !dbg !16
  store i64 %call, ptr %old, align 8, !dbg !16, !tbaa !6
    #dbg_declare(ptr %old, !13, !DIExpression(), !17)
  br label %while.cond, !dbg !18

while.cond:                                       ; preds = %merge, %entry
  br i1 true, label %while.body, label %while.end, !dbg !18

while.body:                                       ; preds = %while.cond
  %ptr2 = load i64, ptr %ptr, align 8, !dbg !19, !tbaa !6
  %old3 = load i64, ptr %old, align 8, !dbg !19, !tbaa !6
  %new_val4 = load i64, ptr %new_val, align 8, !dbg !19, !tbaa !6
  %call5 = call i64 @__vela_atomic_cmpxchg_u64(i64 %ptr2, i64 %old3, i64 %new_val4, i64 3, i64 1), !dbg !19
  %ok = alloca i64, align 8, !dbg !19
  store i64 %call5, ptr %ok, align 8, !dbg !19
    #dbg_declare(ptr %ok, !15, !DIExpression(), !20)
  %eq = icmp eq i64 %call5, 1, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

while.end:                                        ; preds = %while.cond
  %old9 = load i64, ptr %old, align 8, !dbg !21, !tbaa !6
  ret i64 %old9, !dbg !21

then:                                             ; preds = %while.body
  %old6 = load i64, ptr %old, align 8, !dbg !22, !tbaa !6
  ret i64 %old6, !dbg !22

else:                                             ; preds = %while.body
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %ptr7 = load i64, ptr %ptr, align 8, !dbg !23, !tbaa !6
  %call8 = call i64 @__vela_atomic_load_u64(i64 %ptr7, i64 1), !dbg !23
  store i64 %call8, ptr %old, align 8, !dbg !23, !tbaa !6
  br label %while.cond, !dbg !23
}

define internal i64 @exec_v2_runq_new() !dbg !24 {
entry:
  %call = call i64 @calloc(i64 1, i64 2080), !dbg !27
  %ptr = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %ptr, align 8, !dbg !27
    #dbg_declare(ptr %ptr, !26, !DIExpression(), !28)
  ret i64 %call, !dbg !29
}

define internal i64 @exec_v2_runq_push(i64 %0, i64 %1) !dbg !30 {
entry:
  %q = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %q, align 8, !dbg !29
  %task_id = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %task_id, align 8, !dbg !29
  %q1 = load i64, ptr %q, align 8, !dbg !37, !tbaa !6
  %add = add i64 %q1, 8, !dbg !37
  %call = call i64 @mem_load(i64 %add), !dbg !37
  %tail = alloca i64, align 8, !dbg !37
  store i64 %call, ptr %tail, align 8, !dbg !37
    #dbg_declare(ptr %tail, !32, !DIExpression(), !38)
  %q2 = load i64, ptr %q, align 8, !dbg !39, !tbaa !6
  %add3 = add i64 %q2, 0, !dbg !39
  %call4 = call i64 @__vela_atomic_load_u64(i64 %add3, i64 1), !dbg !39
  %head = alloca i64, align 8, !dbg !39
  store i64 %call4, ptr %head, align 8, !dbg !39
    #dbg_declare(ptr %head, !33, !DIExpression(), !40)
  %sub = sub i64 %call, %call4, !dbg !41
  %count = alloca i64, align 8, !dbg !41
  store i64 %sub, ptr %count, align 8, !dbg !41
    #dbg_declare(ptr %count, !34, !DIExpression(), !42)
  %ge = icmp sge i64 %sub, 256, !dbg !41
  %ge.i64 = zext i1 %ge to i64, !dbg !41
  %cond = trunc i64 %ge.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 0, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %and = and i64 %call, 255, !dbg !44
  %slot_idx = alloca i64, align 8, !dbg !44
  store i64 %and, ptr %slot_idx, align 8, !dbg !44
    #dbg_declare(ptr %slot_idx, !35, !DIExpression(), !45)
  %q5 = load i64, ptr %q, align 8, !dbg !46, !tbaa !6
  %add6 = add i64 %q5, 32, !dbg !46
  %mul = mul i64 %and, 8, !dbg !46
  %add7 = add i64 %add6, %mul, !dbg !46
  %slot_ptr = alloca i64, align 8, !dbg !46
  store i64 %add7, ptr %slot_ptr, align 8, !dbg !46
    #dbg_declare(ptr %slot_ptr, !36, !DIExpression(), !47)
  %task_id8 = load i64, ptr %task_id, align 8, !dbg !46, !tbaa !6
  %call9 = call i64 @mem_store(i64 %add7, i64 %task_id8), !dbg !46
  %q10 = load i64, ptr %q, align 8, !dbg !46, !tbaa !6
  %add11 = add i64 %q10, 8, !dbg !46
  %add12 = add i64 %call, 1, !dbg !46
  %call13 = call i64 @__vela_atomic_store_u64(i64 %add11, i64 %add12, i64 2), !dbg !46
  ret i64 1, !dbg !48
}

define internal i64 @exec_v2_runq_pop(i64 %0) !dbg !49 {
entry:
  %q = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %q, align 8, !dbg !48
  br label %while.cond, !dbg !57

while.cond:                                       ; preds = %merge18, %entry
  br i1 true, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %q1 = load i64, ptr %q, align 8, !dbg !58, !tbaa !6
  %add = add i64 %q1, 0, !dbg !58
  %call = call i64 @__vela_atomic_load_u64(i64 %add, i64 1), !dbg !58
  %head = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %head, align 8, !dbg !58
    #dbg_declare(ptr %head, !51, !DIExpression(), !59)
  %q2 = load i64, ptr %q, align 8, !dbg !60, !tbaa !6
  %add3 = add i64 %q2, 8, !dbg !60
  %call4 = call i64 @mem_load(i64 %add3), !dbg !60
  %tail = alloca i64, align 8, !dbg !60
  store i64 %call4, ptr %tail, align 8, !dbg !60
    #dbg_declare(ptr %tail, !52, !DIExpression(), !61)
  %eq = icmp eq i64 %call4, %call, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !62

then:                                             ; preds = %while.body
  ret i64 0, !dbg !63

else:                                             ; preds = %while.body
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %and = and i64 %call, 255, !dbg !64
  %slot_idx = alloca i64, align 8, !dbg !64
  store i64 %and, ptr %slot_idx, align 8, !dbg !64
    #dbg_declare(ptr %slot_idx, !53, !DIExpression(), !65)
  %q5 = load i64, ptr %q, align 8, !dbg !66, !tbaa !6
  %add6 = add i64 %q5, 32, !dbg !66
  %mul = mul i64 %and, 8, !dbg !66
  %add7 = add i64 %add6, %mul, !dbg !66
  %slot_ptr = alloca i64, align 8, !dbg !66
  store i64 %add7, ptr %slot_ptr, align 8, !dbg !66
    #dbg_declare(ptr %slot_ptr, !54, !DIExpression(), !67)
  %call8 = call i64 @mem_load(i64 %add7), !dbg !68
  %task_id = alloca i64, align 8, !dbg !68
  store i64 %call8, ptr %task_id, align 8, !dbg !68
    #dbg_declare(ptr %task_id, !55, !DIExpression(), !69)
  %q9 = load i64, ptr %q, align 8, !dbg !70, !tbaa !6
  %add10 = add i64 %q9, 0, !dbg !70
  %add11 = add i64 %call, 1, !dbg !70
  %call12 = call i64 @__vela_atomic_cmpxchg_u64(i64 %add10, i64 %call, i64 %add11, i64 3, i64 1), !dbg !70
  %ok = alloca i64, align 8, !dbg !70
  store i64 %call12, ptr %ok, align 8, !dbg !70
    #dbg_declare(ptr %ok, !56, !DIExpression(), !71)
  %eq13 = icmp eq i64 %call12, 1, !dbg !70
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !70
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !70
  br i1 %cond15, label %then16, label %else17, !dbg !70

then16:                                           ; preds = %merge
  ret i64 %call8, !dbg !72

else17:                                           ; preds = %merge
  br label %merge18, !dbg !72

merge18:                                          ; preds = %else17
  br label %while.cond, !dbg !72
}

define internal i64 @exec_v2_runq_get_next(i64 %0) !dbg !73 {
entry:
  %q = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %q, align 8, !dbg !62
  %q1 = load i64, ptr %q, align 8, !dbg !74, !tbaa !6
  %add = add i64 %q1, 16, !dbg !74
  %call = call i64 @atomic_exchange(i64 %add, i64 0), !dbg !74
  ret i64 %call, !dbg !74
}

define internal i64 @exec_v2_slot_addr(i64 %0, i64 %1) !dbg !75 {
entry:
  %exec = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %exec, align 8, !dbg !74
  %task_id = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %task_id, align 8, !dbg !74
  %exec1 = load i64, ptr %exec, align 8, !dbg !79, !tbaa !6
  %add = add i64 %exec1, 8, !dbg !79
  %call = call i64 @mem_load(i64 %add), !dbg !79
  %slots_ptr = alloca i64, align 8, !dbg !79
  store i64 %call, ptr %slots_ptr, align 8, !dbg !79
    #dbg_declare(ptr %slots_ptr, !77, !DIExpression(), !80)
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !81, !tbaa !6
  %sub = sub i64 %task_id2, 1, !dbg !81
  %mul = mul i64 %sub, 40, !dbg !81
  %offset = alloca i64, align 8, !dbg !81
  store i64 %mul, ptr %offset, align 8, !dbg !81
    #dbg_declare(ptr %offset, !78, !DIExpression(), !82)
  %add3 = add i64 %call, %mul, !dbg !83
  ret i64 %add3, !dbg !83
}

define i64 @exec_v2_new(i64 %0) !dbg !84 {
entry:
  %max_tasks = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %max_tasks, align 8, !dbg !83
  %call = call i64 @calloc(i64 1, i64 56), !dbg !90
  %exec = alloca i64, align 8, !dbg !90
  store i64 %call, ptr %exec, align 8, !dbg !90
    #dbg_declare(ptr %exec, !86, !DIExpression(), !91)
  %eq = icmp eq i64 %call, 0, !dbg !90
  %eq.i64 = zext i1 %eq to i64, !dbg !90
  %cond = trunc i64 %eq.i64 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  ret i64 0, !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  %call1 = call i64 @exec_v2_runq_new(), !dbg !93
  %queue = alloca i64, align 8, !dbg !93
  store i64 %call1, ptr %queue, align 8, !dbg !93
    #dbg_declare(ptr %queue, !87, !DIExpression(), !94)
  %max_tasks2 = load i64, ptr %max_tasks, align 8, !dbg !95, !tbaa !6
  %call3 = call i64 @calloc(i64 %max_tasks2, i64 40), !dbg !95
  %slots = alloca i64, align 8, !dbg !95
  store i64 %call3, ptr %slots, align 8, !dbg !95
    #dbg_declare(ptr %slots, !88, !DIExpression(), !96)
  %max_tasks4 = load i64, ptr %max_tasks, align 8, !dbg !97, !tbaa !6
  %call5 = call i64 @calloc(i64 %max_tasks4, i64 8), !dbg !97
  %cancel_flags = alloca i64, align 8, !dbg !97
  store i64 %call5, ptr %cancel_flags, align 8, !dbg !97
    #dbg_declare(ptr %cancel_flags, !89, !DIExpression(), !98)
  %add = add i64 %call, 0, !dbg !97
  %call6 = call i64 @mem_store(i64 %add, i64 %call1), !dbg !97
  %add7 = add i64 %call, 8, !dbg !97
  %call8 = call i64 @mem_store(i64 %add7, i64 %call3), !dbg !97
  %add9 = add i64 %call, 16, !dbg !97
  %max_tasks10 = load i64, ptr %max_tasks, align 8, !dbg !97, !tbaa !6
  %call11 = call i64 @mem_store(i64 %add9, i64 %max_tasks10), !dbg !97
  %add12 = add i64 %call, 24, !dbg !97
  %call13 = call i64 @mem_store(i64 %add12, i64 1), !dbg !97
  %add14 = add i64 %call, 32, !dbg !97
  %call15 = call i64 @mem_store(i64 %add14, i64 0), !dbg !97
  %add16 = add i64 %call, 40, !dbg !97
  %call17 = call i64 @mem_store(i64 %add16, i64 0), !dbg !97
  %add18 = add i64 %call, 48, !dbg !97
  %call19 = call i64 @mem_store(i64 %add18, i64 %call5), !dbg !97
  ret i64 %call, !dbg !99
}

define i64 @exec_v2_spawn(i64 %0, i64 %1, i64 %2) !dbg !100 {
entry:
  %exec = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %exec, align 8, !dbg !99
  %poll_fn = alloca i64, align 8, !dbg !99
  store i64 %1, ptr %poll_fn, align 8, !dbg !99
  %task_data = alloca i64, align 8, !dbg !99
  store i64 %2, ptr %task_data, align 8, !dbg !99
  %exec1 = load i64, ptr %exec, align 8, !dbg !109, !tbaa !6
  %add = add i64 %exec1, 24, !dbg !109
  %call = call i64 @mem_load(i64 %add), !dbg !109
  %next_id = alloca i64, align 8, !dbg !109
  store i64 %call, ptr %next_id, align 8, !dbg !109
    #dbg_declare(ptr %next_id, !102, !DIExpression(), !110)
  %exec2 = load i64, ptr %exec, align 8, !dbg !111, !tbaa !6
  %add3 = add i64 %exec2, 16, !dbg !111
  %call4 = call i64 @mem_load(i64 %add3), !dbg !111
  %max_tasks = alloca i64, align 8, !dbg !111
  store i64 %call4, ptr %max_tasks, align 8, !dbg !111
    #dbg_declare(ptr %max_tasks, !103, !DIExpression(), !112)
  %gt = icmp sgt i64 %call, %call4, !dbg !111
  %gt.i64 = zext i1 %gt to i64, !dbg !111
  %cond = trunc i64 %gt.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  ret i64 0, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  %task_id = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %task_id, align 8, !dbg !114
    #dbg_declare(ptr %task_id, !104, !DIExpression(), !115)
  %exec5 = load i64, ptr %exec, align 8, !dbg !114, !tbaa !6
  %add6 = add i64 %exec5, 24, !dbg !114
  %add7 = add i64 %call, 1, !dbg !114
  %call8 = call i64 @mem_store(i64 %add6, i64 %add7), !dbg !114
  %exec9 = load i64, ptr %exec, align 8, !dbg !116, !tbaa !6
  %call10 = call i64 @exec_v2_slot_addr(i64 %exec9, i64 %call), !dbg !116
  %slot = alloca i64, align 8, !dbg !116
  store i64 %call10, ptr %slot, align 8, !dbg !116
    #dbg_declare(ptr %slot, !105, !DIExpression(), !117)
  %add11 = add i64 %call10, 0, !dbg !116
  %call12 = call i64 @mem_store(i64 %add11, i64 %call), !dbg !116
  %add13 = add i64 %call10, 8, !dbg !116
  %poll_fn14 = load i64, ptr %poll_fn, align 8, !dbg !116, !tbaa !6
  %call15 = call i64 @mem_store(i64 %add13, i64 %poll_fn14), !dbg !116
  %add16 = add i64 %call10, 16, !dbg !116
  %task_data17 = load i64, ptr %task_data, align 8, !dbg !116, !tbaa !6
  %call18 = call i64 @mem_store(i64 %add16, i64 %task_data17), !dbg !116
  %add19 = add i64 %call10, 24, !dbg !116
  %call20 = call i64 @mem_store(i64 %add19, i64 1), !dbg !116
  %add21 = add i64 %call10, 32, !dbg !116
  %call22 = call i64 @mem_store(i64 %add21, i64 0), !dbg !116
  %exec23 = load i64, ptr %exec, align 8, !dbg !118, !tbaa !6
  %add24 = add i64 %exec23, 0, !dbg !118
  %call25 = call i64 @mem_load(i64 %add24), !dbg !118
  %queue = alloca i64, align 8, !dbg !118
  store i64 %call25, ptr %queue, align 8, !dbg !118
    #dbg_declare(ptr %queue, !106, !DIExpression(), !119)
  %call26 = call i64 @exec_v2_runq_push(i64 %call25, i64 %call), !dbg !120
  %pushed = alloca i64, align 8, !dbg !120
  store i64 %call26, ptr %pushed, align 8, !dbg !120
    #dbg_declare(ptr %pushed, !107, !DIExpression(), !121)
  %eq = icmp eq i64 %call26, 0, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !120
  br i1 %cond27, label %then28, label %else29, !dbg !120

then28:                                           ; preds = %merge
  %add31 = add i64 %call10, 24, !dbg !120
  %call32 = call i64 @mem_store(i64 %add31, i64 0), !dbg !120
  %exec33 = load i64, ptr %exec, align 8, !dbg !120, !tbaa !6
  %add34 = add i64 %exec33, 24, !dbg !120
  %call35 = call i64 @mem_store(i64 %add34, i64 %call), !dbg !120
  ret i64 0, !dbg !122

else29:                                           ; preds = %merge
  br label %merge30, !dbg !122

merge30:                                          ; preds = %else29
  %exec36 = load i64, ptr %exec, align 8, !dbg !123, !tbaa !6
  %add37 = add i64 %exec36, 40, !dbg !123
  %call38 = call i64 @mem_load(i64 %add37), !dbg !123
  %active = alloca i64, align 8, !dbg !123
  store i64 %call38, ptr %active, align 8, !dbg !123
    #dbg_declare(ptr %active, !108, !DIExpression(), !124)
  %exec39 = load i64, ptr %exec, align 8, !dbg !123, !tbaa !6
  %add40 = add i64 %exec39, 40, !dbg !123
  %add41 = add i64 %call38, 1, !dbg !123
  %call42 = call i64 @mem_store(i64 %add40, i64 %add41), !dbg !123
  ret i64 %call, !dbg !125
}

define i64 @exec_v2_poll_one(i64 %0) !dbg !126 {
entry:
  %exec = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %exec, align 8, !dbg !125
  %exec1 = load i64, ptr %exec, align 8, !dbg !141, !tbaa !6
  %add = add i64 %exec1, 0, !dbg !141
  %call = call i64 @mem_load(i64 %add), !dbg !141
  %queue = alloca i64, align 8, !dbg !141
  store i64 %call, ptr %queue, align 8, !dbg !141
    #dbg_declare(ptr %queue, !128, !DIExpression(), !142)
  %task_id = alloca i64, align 8, !dbg !143
  %call2 = call i64 @exec_v2_runq_get_next(i64 %call), !dbg !143
  store i64 %call2, ptr %task_id, align 8, !dbg !143, !tbaa !6
    #dbg_declare(ptr %task_id, !129, !DIExpression(), !144)
  %task_id3 = load i64, ptr %task_id, align 8, !dbg !143, !tbaa !6
  %eq = icmp eq i64 %task_id3, 0, !dbg !143
  %eq.i64 = zext i1 %eq to i64, !dbg !143
  %cond = trunc i64 %eq.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %entry
  %call4 = call i64 @exec_v2_runq_pop(i64 %call), !dbg !145
  store i64 %call4, ptr %task_id, align 8, !dbg !145, !tbaa !6
  br label %merge, !dbg !145

else:                                             ; preds = %entry
  br label %merge, !dbg !145

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !145
  %task_id5 = load i64, ptr %task_id, align 8, !dbg !145, !tbaa !6
  %eq6 = icmp eq i64 %task_id5, 0, !dbg !145
  %eq.i647 = zext i1 %eq6 to i64, !dbg !145
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !145
  br i1 %cond8, label %then9, label %else10, !dbg !145

then9:                                            ; preds = %merge
  ret i64 0, !dbg !146

else10:                                           ; preds = %merge
  br label %merge11, !dbg !146

merge11:                                          ; preds = %else10
  %exec12 = load i64, ptr %exec, align 8, !dbg !147, !tbaa !6
  %add13 = add i64 %exec12, 48, !dbg !147
  %call14 = call i64 @mem_load(i64 %add13), !dbg !147
  %cancel_flags = alloca i64, align 8, !dbg !147
  store i64 %call14, ptr %cancel_flags, align 8, !dbg !147
    #dbg_declare(ptr %cancel_flags, !130, !DIExpression(), !148)
  %task_id15 = load i64, ptr %task_id, align 8, !dbg !149, !tbaa !6
  %sub = sub i64 %task_id15, 1, !dbg !149
  %mul = mul i64 %sub, 8, !dbg !149
  %add16 = add i64 %call14, %mul, !dbg !149
  %flag_ptr = alloca i64, align 8, !dbg !149
  store i64 %add16, ptr %flag_ptr, align 8, !dbg !149
    #dbg_declare(ptr %flag_ptr, !131, !DIExpression(), !150)
  %call17 = call i64 @mem_load(i64 %add16), !dbg !151
  %cancelled = alloca i64, align 8, !dbg !151
  store i64 %call17, ptr %cancelled, align 8, !dbg !151
    #dbg_declare(ptr %cancelled, !132, !DIExpression(), !152)
  %eq18 = icmp eq i64 %call17, 1, !dbg !151
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !151
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !151
  br i1 %cond20, label %then21, label %else22, !dbg !151

then21:                                           ; preds = %merge11
  %exec24 = load i64, ptr %exec, align 8, !dbg !153, !tbaa !6
  %task_id25 = load i64, ptr %task_id, align 8, !dbg !153, !tbaa !6
  %call26 = call i64 @exec_v2_slot_addr(i64 %exec24, i64 %task_id25), !dbg !153
  %slot = alloca i64, align 8, !dbg !153
  store i64 %call26, ptr %slot, align 8, !dbg !153
    #dbg_declare(ptr %slot, !133, !DIExpression(), !154)
  %add27 = add i64 %call26, 24, !dbg !153
  %call28 = call i64 @mem_store(i64 %add27, i64 4), !dbg !153
  %exec29 = load i64, ptr %exec, align 8, !dbg !155, !tbaa !6
  %add30 = add i64 %exec29, 40, !dbg !155
  %call31 = call i64 @mem_load(i64 %add30), !dbg !155
  %active = alloca i64, align 8, !dbg !155
  store i64 %call31, ptr %active, align 8, !dbg !155
    #dbg_declare(ptr %active, !134, !DIExpression(), !156)
  %exec32 = load i64, ptr %exec, align 8, !dbg !155, !tbaa !6
  %add33 = add i64 %exec32, 40, !dbg !155
  %sub34 = sub i64 %call31, 1, !dbg !155
  %call35 = call i64 @mem_store(i64 %add33, i64 %sub34), !dbg !155
  %task_id36 = load i64, ptr %task_id, align 8, !dbg !157, !tbaa !6
  ret i64 %task_id36, !dbg !157

else22:                                           ; preds = %merge11
  br label %merge23, !dbg !157

merge23:                                          ; preds = %else22
  %exec37 = load i64, ptr %exec, align 8, !dbg !158, !tbaa !6
  %task_id38 = load i64, ptr %task_id, align 8, !dbg !158, !tbaa !6
  %call39 = call i64 @exec_v2_slot_addr(i64 %exec37, i64 %task_id38), !dbg !158
  %slot40 = alloca i64, align 8, !dbg !158
  store i64 %call39, ptr %slot40, align 8, !dbg !158
    #dbg_declare(ptr %slot40, !135, !DIExpression(), !159)
  %add41 = add i64 %call39, 24, !dbg !158
  %call42 = call i64 @mem_store(i64 %add41, i64 2), !dbg !158
  %add43 = add i64 %call39, 8, !dbg !160
  %call44 = call i64 @mem_load(i64 %add43), !dbg !160
  %poll_fn = alloca i64, align 8, !dbg !160
  store i64 %call44, ptr %poll_fn, align 8, !dbg !160
    #dbg_declare(ptr %poll_fn, !136, !DIExpression(), !161)
  %add45 = add i64 %call39, 16, !dbg !162
  %call46 = call i64 @mem_load(i64 %add45), !dbg !162
  %task_data = alloca i64, align 8, !dbg !162
  store i64 %call46, ptr %task_data, align 8, !dbg !162
    #dbg_declare(ptr %task_data, !137, !DIExpression(), !163)
  %exec47 = load i64, ptr %exec, align 8, !dbg !164, !tbaa !6
  %call48 = call i64 @__vela_call_poll_fn(i64 %call44, i64 %call46, i64 %exec47), !dbg !164
  %result = alloca i64, align 8, !dbg !164
  store i64 %call48, ptr %result, align 8, !dbg !164
    #dbg_declare(ptr %result, !138, !DIExpression(), !165)
  %ne = icmp ne i64 %call48, 0, !dbg !164
  %ne.i64 = zext i1 %ne to i64, !dbg !164
  %cond49 = trunc i64 %ne.i64 to i1, !dbg !164
  br i1 %cond49, label %then50, label %else51, !dbg !164

then50:                                           ; preds = %merge23
  %add53 = add i64 %call39, 24, !dbg !164
  %call54 = call i64 @mem_store(i64 %add53, i64 3), !dbg !164
  %add55 = add i64 %call39, 32, !dbg !164
  %call56 = call i64 @mem_store(i64 %add55, i64 %call48), !dbg !164
  %exec57 = load i64, ptr %exec, align 8, !dbg !166, !tbaa !6
  %add58 = add i64 %exec57, 32, !dbg !166
  %call59 = call i64 @mem_load(i64 %add58), !dbg !166
  %completed = alloca i64, align 8, !dbg !166
  store i64 %call59, ptr %completed, align 8, !dbg !166
    #dbg_declare(ptr %completed, !139, !DIExpression(), !167)
  %exec60 = load i64, ptr %exec, align 8, !dbg !166, !tbaa !6
  %add61 = add i64 %exec60, 32, !dbg !166
  %add62 = add i64 %call59, 1, !dbg !166
  %call63 = call i64 @mem_store(i64 %add61, i64 %add62), !dbg !166
  %exec64 = load i64, ptr %exec, align 8, !dbg !168, !tbaa !6
  %add65 = add i64 %exec64, 40, !dbg !168
  %call66 = call i64 @mem_load(i64 %add65), !dbg !168
  %active67 = alloca i64, align 8, !dbg !168
  store i64 %call66, ptr %active67, align 8, !dbg !168
    #dbg_declare(ptr %active67, !140, !DIExpression(), !169)
  %exec68 = load i64, ptr %exec, align 8, !dbg !168, !tbaa !6
  %add69 = add i64 %exec68, 40, !dbg !168
  %sub70 = sub i64 %call66, 1, !dbg !168
  %call71 = call i64 @mem_store(i64 %add69, i64 %sub70), !dbg !168
  br label %merge52, !dbg !168

else51:                                           ; preds = %merge23
  %add72 = add i64 %call39, 24, !dbg !168
  %call73 = call i64 @mem_store(i64 %add72, i64 1), !dbg !168
  %task_id74 = load i64, ptr %task_id, align 8, !dbg !168, !tbaa !6
  %call75 = call i64 @exec_v2_runq_push(i64 %call, i64 %task_id74), !dbg !168
  br label %merge52, !dbg !168

merge52:                                          ; preds = %else51, %then50
  %ifval76 = phi i64 [ %call71, %then50 ], [ %call75, %else51 ], !dbg !168
  %task_id77 = load i64, ptr %task_id, align 8, !dbg !170, !tbaa !6
  ret i64 %task_id77, !dbg !170
}

define i64 @exec_v2_run_until_complete(i64 %0) !dbg !171 {
entry:
  %exec = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %exec, align 8, !dbg !170
  %iterations = alloca i64, align 8, !dbg !176
  store i64 0, ptr %iterations, align 8, !dbg !176, !tbaa !6
    #dbg_declare(ptr %iterations, !173, !DIExpression(), !177)
  br label %while.cond, !dbg !178

while.cond:                                       ; preds = %merge12, %entry
  %iterations1 = load i64, ptr %iterations, align 8, !dbg !178, !tbaa !6
  %lt = icmp slt i64 %iterations1, 1000000, !dbg !178
  %lt.i64 = zext i1 %lt to i64, !dbg !178
  %cond = trunc i64 %lt.i64 to i1, !dbg !178
  br i1 %cond, label %while.body, label %while.end, !dbg !178

while.body:                                       ; preds = %while.cond
  %exec2 = load i64, ptr %exec, align 8, !dbg !179, !tbaa !6
  %add = add i64 %exec2, 40, !dbg !179
  %call = call i64 @mem_load(i64 %add), !dbg !179
  %active = alloca i64, align 8, !dbg !179
  store i64 %call, ptr %active, align 8, !dbg !179
    #dbg_declare(ptr %active, !174, !DIExpression(), !180)
  %le = icmp sle i64 %call, 0, !dbg !179
  %le.i64 = zext i1 %le to i64, !dbg !179
  %cond3 = trunc i64 %le.i64 to i1, !dbg !179
  br i1 %cond3, label %then, label %else, !dbg !179

while.end:                                        ; preds = %while.cond
  %exec18 = load i64, ptr %exec, align 8, !dbg !181, !tbaa !6
  %add19 = add i64 %exec18, 32, !dbg !181
  %call20 = call i64 @mem_load(i64 %add19), !dbg !181
  ret i64 %call20, !dbg !181

then:                                             ; preds = %while.body
  %exec4 = load i64, ptr %exec, align 8, !dbg !182, !tbaa !6
  %add5 = add i64 %exec4, 32, !dbg !182
  %call6 = call i64 @mem_load(i64 %add5), !dbg !182
  ret i64 %call6, !dbg !182

else:                                             ; preds = %while.body
  br label %merge, !dbg !182

merge:                                            ; preds = %else
  %exec7 = load i64, ptr %exec, align 8, !dbg !183, !tbaa !6
  %call8 = call i64 @exec_v2_poll_one(i64 %exec7), !dbg !183
  %polled = alloca i64, align 8, !dbg !183
  store i64 %call8, ptr %polled, align 8, !dbg !183
    #dbg_declare(ptr %polled, !175, !DIExpression(), !184)
  %eq = icmp eq i64 %call8, 0, !dbg !183
  %eq.i64 = zext i1 %eq to i64, !dbg !183
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !183
  br i1 %cond9, label %then10, label %else11, !dbg !183

then10:                                           ; preds = %merge
  %exec13 = load i64, ptr %exec, align 8, !dbg !185, !tbaa !6
  %add14 = add i64 %exec13, 32, !dbg !185
  %call15 = call i64 @mem_load(i64 %add14), !dbg !185
  ret i64 %call15, !dbg !185

else11:                                           ; preds = %merge
  br label %merge12, !dbg !185

merge12:                                          ; preds = %else11
  %iterations16 = load i64, ptr %iterations, align 8, !dbg !186, !tbaa !6
  %add17 = add i64 %iterations16, 1, !dbg !186
  store i64 %add17, ptr %iterations, align 8, !dbg !186, !tbaa !6
  br label %while.cond, !dbg !186
}

define i64 @exec_v2_wake(i64 %0, i64 %1) !dbg !187 {
entry:
  %exec = alloca i64, align 8, !dbg !181
  store i64 %0, ptr %exec, align 8, !dbg !181
  %task_id = alloca i64, align 8, !dbg !181
  store i64 %1, ptr %task_id, align 8, !dbg !181
  %task_id1 = load i64, ptr %task_id, align 8, !dbg !181, !tbaa !6
  %lt = icmp slt i64 %task_id1, 1, !dbg !181
  %lt.i64 = zext i1 %lt to i64, !dbg !181
  %cond = trunc i64 %lt.i64 to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

then:                                             ; preds = %entry
  ret i64 0, !dbg !193

else:                                             ; preds = %entry
  br label %merge, !dbg !193

merge:                                            ; preds = %else
  %exec2 = load i64, ptr %exec, align 8, !dbg !194, !tbaa !6
  %add = add i64 %exec2, 16, !dbg !194
  %call = call i64 @mem_load(i64 %add), !dbg !194
  %max_tasks = alloca i64, align 8, !dbg !194
  store i64 %call, ptr %max_tasks, align 8, !dbg !194
    #dbg_declare(ptr %max_tasks, !189, !DIExpression(), !195)
  %task_id3 = load i64, ptr %task_id, align 8, !dbg !194, !tbaa !6
  %gt = icmp sgt i64 %task_id3, %call, !dbg !194
  %gt.i64 = zext i1 %gt to i64, !dbg !194
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !194
  br i1 %cond4, label %then5, label %else6, !dbg !194

then5:                                            ; preds = %merge
  ret i64 0, !dbg !196

else6:                                            ; preds = %merge
  br label %merge7, !dbg !196

merge7:                                           ; preds = %else6
  %exec8 = load i64, ptr %exec, align 8, !dbg !197, !tbaa !6
  %task_id9 = load i64, ptr %task_id, align 8, !dbg !197, !tbaa !6
  %call10 = call i64 @exec_v2_slot_addr(i64 %exec8, i64 %task_id9), !dbg !197
  %slot = alloca i64, align 8, !dbg !197
  store i64 %call10, ptr %slot, align 8, !dbg !197
    #dbg_declare(ptr %slot, !190, !DIExpression(), !198)
  %add11 = add i64 %call10, 24, !dbg !199
  %call12 = call i64 @mem_load(i64 %add11), !dbg !199
  %state = alloca i64, align 8, !dbg !199
  store i64 %call12, ptr %state, align 8, !dbg !199
    #dbg_declare(ptr %state, !191, !DIExpression(), !200)
  %eq = icmp eq i64 %call12, 3, !dbg !199
  %eq.i64 = zext i1 %eq to i64, !dbg !199
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !199
  br i1 %cond13, label %then14, label %else15, !dbg !199

then14:                                           ; preds = %merge7
  ret i64 0, !dbg !201

else15:                                           ; preds = %merge7
  br label %merge16, !dbg !201

merge16:                                          ; preds = %else15
  %eq17 = icmp eq i64 %call12, 4, !dbg !201
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !201
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !201
  br i1 %cond19, label %then20, label %else21, !dbg !201

then20:                                           ; preds = %merge16
  ret i64 0, !dbg !202

else21:                                           ; preds = %merge16
  br label %merge22, !dbg !202

merge22:                                          ; preds = %else21
  %eq23 = icmp eq i64 %call12, 0, !dbg !202
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !202
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !202
  br i1 %cond25, label %then26, label %else27, !dbg !202

then26:                                           ; preds = %merge22
  ret i64 0, !dbg !203

else27:                                           ; preds = %merge22
  br label %merge28, !dbg !203

merge28:                                          ; preds = %else27
  %add29 = add i64 %call10, 24, !dbg !203
  %call30 = call i64 @mem_store(i64 %add29, i64 1), !dbg !203
  %exec31 = load i64, ptr %exec, align 8, !dbg !204, !tbaa !6
  %add32 = add i64 %exec31, 0, !dbg !204
  %call33 = call i64 @mem_load(i64 %add32), !dbg !204
  %queue = alloca i64, align 8, !dbg !204
  store i64 %call33, ptr %queue, align 8, !dbg !204
    #dbg_declare(ptr %queue, !192, !DIExpression(), !205)
  %task_id34 = load i64, ptr %task_id, align 8, !dbg !204, !tbaa !6
  %call35 = call i64 @exec_v2_runq_push(i64 %call33, i64 %task_id34), !dbg !204
  ret i64 %call35, !dbg !204
}

define i64 @exec_v2_task_result(i64 %0, i64 %1) !dbg !206 {
entry:
  %exec = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %exec, align 8, !dbg !204
  %task_id = alloca i64, align 8, !dbg !204
  store i64 %1, ptr %task_id, align 8, !dbg !204
  %task_id1 = load i64, ptr %task_id, align 8, !dbg !204, !tbaa !6
  %lt = icmp slt i64 %task_id1, 1, !dbg !204
  %lt.i64 = zext i1 %lt to i64, !dbg !204
  %cond = trunc i64 %lt.i64 to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  ret i64 0, !dbg !211

else:                                             ; preds = %entry
  br label %merge, !dbg !211

merge:                                            ; preds = %else
  %exec2 = load i64, ptr %exec, align 8, !dbg !212, !tbaa !6
  %add = add i64 %exec2, 16, !dbg !212
  %call = call i64 @mem_load(i64 %add), !dbg !212
  %max_tasks = alloca i64, align 8, !dbg !212
  store i64 %call, ptr %max_tasks, align 8, !dbg !212
    #dbg_declare(ptr %max_tasks, !208, !DIExpression(), !213)
  %task_id3 = load i64, ptr %task_id, align 8, !dbg !212, !tbaa !6
  %gt = icmp sgt i64 %task_id3, %call, !dbg !212
  %gt.i64 = zext i1 %gt to i64, !dbg !212
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !212
  br i1 %cond4, label %then5, label %else6, !dbg !212

then5:                                            ; preds = %merge
  ret i64 0, !dbg !214

else6:                                            ; preds = %merge
  br label %merge7, !dbg !214

merge7:                                           ; preds = %else6
  %exec8 = load i64, ptr %exec, align 8, !dbg !215, !tbaa !6
  %task_id9 = load i64, ptr %task_id, align 8, !dbg !215, !tbaa !6
  %call10 = call i64 @exec_v2_slot_addr(i64 %exec8, i64 %task_id9), !dbg !215
  %slot = alloca i64, align 8, !dbg !215
  store i64 %call10, ptr %slot, align 8, !dbg !215
    #dbg_declare(ptr %slot, !209, !DIExpression(), !216)
  %add11 = add i64 %call10, 24, !dbg !217
  %call12 = call i64 @mem_load(i64 %add11), !dbg !217
  %state = alloca i64, align 8, !dbg !217
  store i64 %call12, ptr %state, align 8, !dbg !217
    #dbg_declare(ptr %state, !210, !DIExpression(), !218)
  %ne = icmp ne i64 %call12, 3, !dbg !217
  %ne.i64 = zext i1 %ne to i64, !dbg !217
  %cond13 = trunc i64 %ne.i64 to i1, !dbg !217
  br i1 %cond13, label %then14, label %else15, !dbg !217

then14:                                           ; preds = %merge7
  ret i64 0, !dbg !219

else15:                                           ; preds = %merge7
  br label %merge16, !dbg !219

merge16:                                          ; preds = %else15
  %add17 = add i64 %call10, 32, !dbg !220
  %call18 = call i64 @mem_load(i64 %add17), !dbg !220
  ret i64 %call18, !dbg !220
}

define i64 @exec_v2_active_count(i64 %0) !dbg !221 {
entry:
  %exec = alloca i64, align 8, !dbg !220
  store i64 %0, ptr %exec, align 8, !dbg !220
  %exec1 = load i64, ptr %exec, align 8, !dbg !222, !tbaa !6
  %add = add i64 %exec1, 40, !dbg !222
  %call = call i64 @mem_load(i64 %add), !dbg !222
  ret i64 %call, !dbg !222
}

define i64 @exec_v2_cancel(i64 %0, i64 %1) !dbg !223 {
entry:
  %exec = alloca i64, align 8, !dbg !222
  store i64 %0, ptr %exec, align 8, !dbg !222
  %task_id = alloca i64, align 8, !dbg !222
  store i64 %1, ptr %task_id, align 8, !dbg !222
  %task_id1 = load i64, ptr %task_id, align 8, !dbg !222, !tbaa !6
  %lt = icmp slt i64 %task_id1, 1, !dbg !222
  %lt.i64 = zext i1 %lt to i64, !dbg !222
  %cond = trunc i64 %lt.i64 to i1, !dbg !222
  br i1 %cond, label %then, label %else, !dbg !222

then:                                             ; preds = %entry
  ret i64 0, !dbg !230

else:                                             ; preds = %entry
  br label %merge, !dbg !230

merge:                                            ; preds = %else
  %exec2 = load i64, ptr %exec, align 8, !dbg !231, !tbaa !6
  %add = add i64 %exec2, 16, !dbg !231
  %call = call i64 @mem_load(i64 %add), !dbg !231
  %max_tasks = alloca i64, align 8, !dbg !231
  store i64 %call, ptr %max_tasks, align 8, !dbg !231
    #dbg_declare(ptr %max_tasks, !225, !DIExpression(), !232)
  %task_id3 = load i64, ptr %task_id, align 8, !dbg !231, !tbaa !6
  %gt = icmp sgt i64 %task_id3, %call, !dbg !231
  %gt.i64 = zext i1 %gt to i64, !dbg !231
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !231
  br i1 %cond4, label %then5, label %else6, !dbg !231

then5:                                            ; preds = %merge
  ret i64 0, !dbg !233

else6:                                            ; preds = %merge
  br label %merge7, !dbg !233

merge7:                                           ; preds = %else6
  %exec8 = load i64, ptr %exec, align 8, !dbg !234, !tbaa !6
  %task_id9 = load i64, ptr %task_id, align 8, !dbg !234, !tbaa !6
  %call10 = call i64 @exec_v2_slot_addr(i64 %exec8, i64 %task_id9), !dbg !234
  %slot = alloca i64, align 8, !dbg !234
  store i64 %call10, ptr %slot, align 8, !dbg !234
    #dbg_declare(ptr %slot, !226, !DIExpression(), !235)
  %add11 = add i64 %call10, 24, !dbg !236
  %call12 = call i64 @mem_load(i64 %add11), !dbg !236
  %state = alloca i64, align 8, !dbg !236
  store i64 %call12, ptr %state, align 8, !dbg !236
    #dbg_declare(ptr %state, !227, !DIExpression(), !237)
  %eq = icmp eq i64 %call12, 3, !dbg !236
  %eq.i64 = zext i1 %eq to i64, !dbg !236
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !236
  br i1 %cond13, label %then14, label %else15, !dbg !236

then14:                                           ; preds = %merge7
  ret i64 0, !dbg !238

else15:                                           ; preds = %merge7
  br label %merge16, !dbg !238

merge16:                                          ; preds = %else15
  %eq17 = icmp eq i64 %call12, 4, !dbg !238
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !238
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !238
  br i1 %cond19, label %then20, label %else21, !dbg !238

then20:                                           ; preds = %merge16
  ret i64 0, !dbg !239

else21:                                           ; preds = %merge16
  br label %merge22, !dbg !239

merge22:                                          ; preds = %else21
  %eq23 = icmp eq i64 %call12, 0, !dbg !239
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !239
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !239
  br i1 %cond25, label %then26, label %else27, !dbg !239

then26:                                           ; preds = %merge22
  ret i64 0, !dbg !240

else27:                                           ; preds = %merge22
  br label %merge28, !dbg !240

merge28:                                          ; preds = %else27
  %exec29 = load i64, ptr %exec, align 8, !dbg !241, !tbaa !6
  %add30 = add i64 %exec29, 48, !dbg !241
  %call31 = call i64 @mem_load(i64 %add30), !dbg !241
  %cancel_flags = alloca i64, align 8, !dbg !241
  store i64 %call31, ptr %cancel_flags, align 8, !dbg !241
    #dbg_declare(ptr %cancel_flags, !228, !DIExpression(), !242)
  %task_id32 = load i64, ptr %task_id, align 8, !dbg !243, !tbaa !6
  %sub = sub i64 %task_id32, 1, !dbg !243
  %mul = mul i64 %sub, 8, !dbg !243
  %add33 = add i64 %call31, %mul, !dbg !243
  %flag_ptr = alloca i64, align 8, !dbg !243
  store i64 %add33, ptr %flag_ptr, align 8, !dbg !243
    #dbg_declare(ptr %flag_ptr, !229, !DIExpression(), !244)
  %call34 = call i64 @mem_store(i64 %add33, i64 1), !dbg !243
  ret i64 %call34, !dbg !243
}

define i64 @exec_v2_is_cancelled(i64 %0, i64 %1) !dbg !245 {
entry:
  %exec = alloca i64, align 8, !dbg !243
  store i64 %0, ptr %exec, align 8, !dbg !243
  %task_id = alloca i64, align 8, !dbg !243
  store i64 %1, ptr %task_id, align 8, !dbg !243
  %task_id1 = load i64, ptr %task_id, align 8, !dbg !243, !tbaa !6
  %lt = icmp slt i64 %task_id1, 1, !dbg !243
  %lt.i64 = zext i1 %lt to i64, !dbg !243
  %cond = trunc i64 %lt.i64 to i1, !dbg !243
  br i1 %cond, label %then, label %else, !dbg !243

then:                                             ; preds = %entry
  ret i64 0, !dbg !250

else:                                             ; preds = %entry
  br label %merge, !dbg !250

merge:                                            ; preds = %else
  %exec2 = load i64, ptr %exec, align 8, !dbg !251, !tbaa !6
  %add = add i64 %exec2, 16, !dbg !251
  %call = call i64 @mem_load(i64 %add), !dbg !251
  %max_tasks = alloca i64, align 8, !dbg !251
  store i64 %call, ptr %max_tasks, align 8, !dbg !251
    #dbg_declare(ptr %max_tasks, !247, !DIExpression(), !252)
  %task_id3 = load i64, ptr %task_id, align 8, !dbg !251, !tbaa !6
  %gt = icmp sgt i64 %task_id3, %call, !dbg !251
  %gt.i64 = zext i1 %gt to i64, !dbg !251
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !251
  br i1 %cond4, label %then5, label %else6, !dbg !251

then5:                                            ; preds = %merge
  ret i64 0, !dbg !253

else6:                                            ; preds = %merge
  br label %merge7, !dbg !253

merge7:                                           ; preds = %else6
  %exec8 = load i64, ptr %exec, align 8, !dbg !254, !tbaa !6
  %add9 = add i64 %exec8, 48, !dbg !254
  %call10 = call i64 @mem_load(i64 %add9), !dbg !254
  %cancel_flags = alloca i64, align 8, !dbg !254
  store i64 %call10, ptr %cancel_flags, align 8, !dbg !254
    #dbg_declare(ptr %cancel_flags, !248, !DIExpression(), !255)
  %task_id11 = load i64, ptr %task_id, align 8, !dbg !256, !tbaa !6
  %sub = sub i64 %task_id11, 1, !dbg !256
  %mul = mul i64 %sub, 8, !dbg !256
  %add12 = add i64 %call10, %mul, !dbg !256
  %flag_ptr = alloca i64, align 8, !dbg !256
  store i64 %add12, ptr %flag_ptr, align 8, !dbg !256
    #dbg_declare(ptr %flag_ptr, !249, !DIExpression(), !257)
  %call13 = call i64 @mem_load(i64 %add12), !dbg !258
  ret i64 %call13, !dbg !258
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/executor_v2.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mem_load", linkageName: "mem_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 97, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "mem_store", linkageName: "mem_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = distinct !DISubprogram(name: "atomic_exchange", linkageName: "atomic_exchange", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13, !15}
!13 = !DILocalVariable(name: "old", scope: !11, file: !1, line: 105, type: !14)
!14 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!15 = !DILocalVariable(name: "ok", scope: !11, file: !1, line: 107, type: !14)
!16 = !DILocation(line: 105, column: 5, scope: !11)
!17 = !DILocation(line: 105, scope: !11)
!18 = !DILocation(line: 106, column: 5, scope: !11)
!19 = !DILocation(line: 107, column: 9, scope: !11)
!20 = !DILocation(line: 107, scope: !11)
!21 = !DILocation(line: 113, column: 5, scope: !11)
!22 = !DILocation(line: 109, column: 13, scope: !11)
!23 = !DILocation(line: 111, column: 13, scope: !11)
!24 = distinct !DISubprogram(name: "exec_v2_runq_new", linkageName: "exec_v2_runq_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "ptr", scope: !24, file: !1, line: 121, type: !14)
!27 = !DILocation(line: 121, column: 5, scope: !24)
!28 = !DILocation(line: 121, scope: !24)
!29 = !DILocation(line: 122, column: 5, scope: !24)
!30 = distinct !DISubprogram(name: "exec_v2_runq_push", linkageName: "exec_v2_runq_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !33, !34, !35, !36}
!32 = !DILocalVariable(name: "tail", scope: !30, file: !1, line: 126, type: !14)
!33 = !DILocalVariable(name: "head", scope: !30, file: !1, line: 127, type: !14)
!34 = !DILocalVariable(name: "count", scope: !30, file: !1, line: 128, type: !14)
!35 = !DILocalVariable(name: "slot_idx", scope: !30, file: !1, line: 132, type: !14)
!36 = !DILocalVariable(name: "slot_ptr", scope: !30, file: !1, line: 133, type: !14)
!37 = !DILocation(line: 126, column: 5, scope: !30)
!38 = !DILocation(line: 126, scope: !30)
!39 = !DILocation(line: 127, column: 5, scope: !30)
!40 = !DILocation(line: 127, scope: !30)
!41 = !DILocation(line: 128, column: 5, scope: !30)
!42 = !DILocation(line: 128, scope: !30)
!43 = !DILocation(line: 130, column: 9, scope: !30)
!44 = !DILocation(line: 132, column: 5, scope: !30)
!45 = !DILocation(line: 132, scope: !30)
!46 = !DILocation(line: 133, column: 5, scope: !30)
!47 = !DILocation(line: 133, scope: !30)
!48 = !DILocation(line: 136, column: 5, scope: !30)
!49 = distinct !DISubprogram(name: "exec_v2_runq_pop", linkageName: "exec_v2_runq_pop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54, !55, !56}
!51 = !DILocalVariable(name: "head", scope: !49, file: !1, line: 141, type: !14)
!52 = !DILocalVariable(name: "tail", scope: !49, file: !1, line: 142, type: !14)
!53 = !DILocalVariable(name: "slot_idx", scope: !49, file: !1, line: 146, type: !14)
!54 = !DILocalVariable(name: "slot_ptr", scope: !49, file: !1, line: 147, type: !14)
!55 = !DILocalVariable(name: "task_id", scope: !49, file: !1, line: 148, type: !14)
!56 = !DILocalVariable(name: "ok", scope: !49, file: !1, line: 149, type: !14)
!57 = !DILocation(line: 140, column: 5, scope: !49)
!58 = !DILocation(line: 141, column: 9, scope: !49)
!59 = !DILocation(line: 141, scope: !49)
!60 = !DILocation(line: 142, column: 9, scope: !49)
!61 = !DILocation(line: 142, scope: !49)
!62 = !DILocation(line: 160, column: 5, scope: !49)
!63 = !DILocation(line: 144, column: 13, scope: !49)
!64 = !DILocation(line: 146, column: 9, scope: !49)
!65 = !DILocation(line: 146, scope: !49)
!66 = !DILocation(line: 147, column: 9, scope: !49)
!67 = !DILocation(line: 147, scope: !49)
!68 = !DILocation(line: 148, column: 9, scope: !49)
!69 = !DILocation(line: 148, scope: !49)
!70 = !DILocation(line: 149, column: 9, scope: !49)
!71 = !DILocation(line: 149, scope: !49)
!72 = !DILocation(line: 157, column: 13, scope: !49)
!73 = distinct !DISubprogram(name: "exec_v2_runq_get_next", linkageName: "exec_v2_runq_get_next", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 164, column: 5, scope: !73)
!75 = distinct !DISubprogram(name: "exec_v2_slot_addr", linkageName: "exec_v2_slot_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78}
!77 = !DILocalVariable(name: "slots_ptr", scope: !75, file: !1, line: 174, type: !14)
!78 = !DILocalVariable(name: "offset", scope: !75, file: !1, line: 175, type: !14)
!79 = !DILocation(line: 174, column: 5, scope: !75)
!80 = !DILocation(line: 174, scope: !75)
!81 = !DILocation(line: 175, column: 5, scope: !75)
!82 = !DILocation(line: 175, scope: !75)
!83 = !DILocation(line: 176, column: 5, scope: !75)
!84 = distinct !DISubprogram(name: "exec_v2_new", linkageName: "exec_v2_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88, !89}
!86 = !DILocalVariable(name: "exec", scope: !84, file: !1, line: 186, type: !14)
!87 = !DILocalVariable(name: "queue", scope: !84, file: !1, line: 190, type: !14)
!88 = !DILocalVariable(name: "slots", scope: !84, file: !1, line: 191, type: !14)
!89 = !DILocalVariable(name: "cancel_flags", scope: !84, file: !1, line: 192, type: !14)
!90 = !DILocation(line: 186, column: 5, scope: !84)
!91 = !DILocation(line: 186, scope: !84)
!92 = !DILocation(line: 188, column: 9, scope: !84)
!93 = !DILocation(line: 190, column: 5, scope: !84)
!94 = !DILocation(line: 190, scope: !84)
!95 = !DILocation(line: 191, column: 5, scope: !84)
!96 = !DILocation(line: 191, scope: !84)
!97 = !DILocation(line: 192, column: 5, scope: !84)
!98 = !DILocation(line: 192, scope: !84)
!99 = !DILocation(line: 200, column: 5, scope: !84)
!100 = distinct !DISubprogram(name: "exec_v2_spawn", linkageName: "exec_v2_spawn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103, !104, !105, !106, !107, !108}
!102 = !DILocalVariable(name: "next_id", scope: !100, file: !1, line: 206, type: !14)
!103 = !DILocalVariable(name: "max_tasks", scope: !100, file: !1, line: 207, type: !14)
!104 = !DILocalVariable(name: "task_id", scope: !100, file: !1, line: 212, type: !14)
!105 = !DILocalVariable(name: "slot", scope: !100, file: !1, line: 215, type: !14)
!106 = !DILocalVariable(name: "queue", scope: !100, file: !1, line: 222, type: !14)
!107 = !DILocalVariable(name: "pushed", scope: !100, file: !1, line: 223, type: !14)
!108 = !DILocalVariable(name: "active", scope: !100, file: !1, line: 230, type: !14)
!109 = !DILocation(line: 206, column: 5, scope: !100)
!110 = !DILocation(line: 206, scope: !100)
!111 = !DILocation(line: 207, column: 5, scope: !100)
!112 = !DILocation(line: 207, scope: !100)
!113 = !DILocation(line: 209, column: 9, scope: !100)
!114 = !DILocation(line: 212, column: 5, scope: !100)
!115 = !DILocation(line: 212, scope: !100)
!116 = !DILocation(line: 215, column: 5, scope: !100)
!117 = !DILocation(line: 215, scope: !100)
!118 = !DILocation(line: 222, column: 5, scope: !100)
!119 = !DILocation(line: 222, scope: !100)
!120 = !DILocation(line: 223, column: 5, scope: !100)
!121 = !DILocation(line: 223, scope: !100)
!122 = !DILocation(line: 227, column: 9, scope: !100)
!123 = !DILocation(line: 230, column: 5, scope: !100)
!124 = !DILocation(line: 230, scope: !100)
!125 = !DILocation(line: 232, column: 5, scope: !100)
!126 = distinct !DISubprogram(name: "exec_v2_poll_one", linkageName: "exec_v2_poll_one", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140}
!128 = !DILocalVariable(name: "queue", scope: !126, file: !1, line: 238, type: !14)
!129 = !DILocalVariable(name: "task_id", scope: !126, file: !1, line: 240, type: !14)
!130 = !DILocalVariable(name: "cancel_flags", scope: !126, file: !1, line: 249, type: !14)
!131 = !DILocalVariable(name: "flag_ptr", scope: !126, file: !1, line: 250, type: !14)
!132 = !DILocalVariable(name: "cancelled", scope: !126, file: !1, line: 251, type: !14)
!133 = !DILocalVariable(name: "slot", scope: !126, file: !1, line: 253, type: !14)
!134 = !DILocalVariable(name: "active", scope: !126, file: !1, line: 255, type: !14)
!135 = !DILocalVariable(name: "slot", scope: !126, file: !1, line: 260, type: !14)
!136 = !DILocalVariable(name: "poll_fn", scope: !126, file: !1, line: 262, type: !14)
!137 = !DILocalVariable(name: "task_data", scope: !126, file: !1, line: 263, type: !14)
!138 = !DILocalVariable(name: "result", scope: !126, file: !1, line: 265, type: !14)
!139 = !DILocalVariable(name: "completed", scope: !126, file: !1, line: 270, type: !14)
!140 = !DILocalVariable(name: "active", scope: !126, file: !1, line: 272, type: !14)
!141 = !DILocation(line: 238, column: 5, scope: !126)
!142 = !DILocation(line: 238, scope: !126)
!143 = !DILocation(line: 240, column: 5, scope: !126)
!144 = !DILocation(line: 240, scope: !126)
!145 = !DILocation(line: 243, column: 17, scope: !126)
!146 = !DILocation(line: 246, column: 9, scope: !126)
!147 = !DILocation(line: 249, column: 5, scope: !126)
!148 = !DILocation(line: 249, scope: !126)
!149 = !DILocation(line: 250, column: 5, scope: !126)
!150 = !DILocation(line: 250, scope: !126)
!151 = !DILocation(line: 251, column: 5, scope: !126)
!152 = !DILocation(line: 251, scope: !126)
!153 = !DILocation(line: 253, column: 9, scope: !126)
!154 = !DILocation(line: 253, scope: !126)
!155 = !DILocation(line: 255, column: 9, scope: !126)
!156 = !DILocation(line: 255, scope: !126)
!157 = !DILocation(line: 257, column: 9, scope: !126)
!158 = !DILocation(line: 260, column: 5, scope: !126)
!159 = !DILocation(line: 260, scope: !126)
!160 = !DILocation(line: 262, column: 5, scope: !126)
!161 = !DILocation(line: 262, scope: !126)
!162 = !DILocation(line: 263, column: 5, scope: !126)
!163 = !DILocation(line: 263, scope: !126)
!164 = !DILocation(line: 265, column: 5, scope: !126)
!165 = !DILocation(line: 265, scope: !126)
!166 = !DILocation(line: 270, column: 9, scope: !126)
!167 = !DILocation(line: 270, scope: !126)
!168 = !DILocation(line: 272, column: 9, scope: !126)
!169 = !DILocation(line: 272, scope: !126)
!170 = !DILocation(line: 279, column: 5, scope: !126)
!171 = distinct !DISubprogram(name: "exec_v2_run_until_complete", linkageName: "exec_v2_run_until_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174, !175}
!173 = !DILocalVariable(name: "iterations", scope: !171, file: !1, line: 285, type: !14)
!174 = !DILocalVariable(name: "active", scope: !171, file: !1, line: 287, type: !14)
!175 = !DILocalVariable(name: "polled", scope: !171, file: !1, line: 291, type: !14)
!176 = !DILocation(line: 285, column: 5, scope: !171)
!177 = !DILocation(line: 285, scope: !171)
!178 = !DILocation(line: 286, column: 5, scope: !171)
!179 = !DILocation(line: 287, column: 9, scope: !171)
!180 = !DILocation(line: 287, scope: !171)
!181 = !DILocation(line: 298, column: 5, scope: !171)
!182 = !DILocation(line: 289, column: 13, scope: !171)
!183 = !DILocation(line: 291, column: 9, scope: !171)
!184 = !DILocation(line: 291, scope: !171)
!185 = !DILocation(line: 294, column: 13, scope: !171)
!186 = !DILocation(line: 296, column: 20, scope: !171)
!187 = distinct !DISubprogram(name: "exec_v2_wake", linkageName: "exec_v2_wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !188)
!188 = !{!189, !190, !191, !192}
!189 = !DILocalVariable(name: "max_tasks", scope: !187, file: !1, line: 307, type: !14)
!190 = !DILocalVariable(name: "slot", scope: !187, file: !1, line: 311, type: !14)
!191 = !DILocalVariable(name: "state", scope: !187, file: !1, line: 312, type: !14)
!192 = !DILocalVariable(name: "queue", scope: !187, file: !1, line: 324, type: !14)
!193 = !DILocation(line: 305, column: 9, scope: !187)
!194 = !DILocation(line: 307, column: 5, scope: !187)
!195 = !DILocation(line: 307, scope: !187)
!196 = !DILocation(line: 309, column: 9, scope: !187)
!197 = !DILocation(line: 311, column: 5, scope: !187)
!198 = !DILocation(line: 311, scope: !187)
!199 = !DILocation(line: 312, column: 5, scope: !187)
!200 = !DILocation(line: 312, scope: !187)
!201 = !DILocation(line: 315, column: 9, scope: !187)
!202 = !DILocation(line: 318, column: 9, scope: !187)
!203 = !DILocation(line: 321, column: 9, scope: !187)
!204 = !DILocation(line: 324, column: 5, scope: !187)
!205 = !DILocation(line: 324, scope: !187)
!206 = distinct !DISubprogram(name: "exec_v2_task_result", linkageName: "exec_v2_task_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209, !210}
!208 = !DILocalVariable(name: "max_tasks", scope: !206, file: !1, line: 335, type: !14)
!209 = !DILocalVariable(name: "slot", scope: !206, file: !1, line: 339, type: !14)
!210 = !DILocalVariable(name: "state", scope: !206, file: !1, line: 340, type: !14)
!211 = !DILocation(line: 333, column: 9, scope: !206)
!212 = !DILocation(line: 335, column: 5, scope: !206)
!213 = !DILocation(line: 335, scope: !206)
!214 = !DILocation(line: 337, column: 9, scope: !206)
!215 = !DILocation(line: 339, column: 5, scope: !206)
!216 = !DILocation(line: 339, scope: !206)
!217 = !DILocation(line: 340, column: 5, scope: !206)
!218 = !DILocation(line: 340, scope: !206)
!219 = !DILocation(line: 342, column: 9, scope: !206)
!220 = !DILocation(line: 344, column: 5, scope: !206)
!221 = distinct !DISubprogram(name: "exec_v2_active_count", linkageName: "exec_v2_active_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!222 = !DILocation(line: 349, column: 5, scope: !221)
!223 = distinct !DISubprogram(name: "exec_v2_cancel", linkageName: "exec_v2_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !224)
!224 = !{!225, !226, !227, !228, !229}
!225 = !DILocalVariable(name: "max_tasks", scope: !223, file: !1, line: 358, type: !14)
!226 = !DILocalVariable(name: "slot", scope: !223, file: !1, line: 363, type: !14)
!227 = !DILocalVariable(name: "state", scope: !223, file: !1, line: 364, type: !14)
!228 = !DILocalVariable(name: "cancel_flags", scope: !223, file: !1, line: 374, type: !14)
!229 = !DILocalVariable(name: "flag_ptr", scope: !223, file: !1, line: 375, type: !14)
!230 = !DILocation(line: 356, column: 9, scope: !223)
!231 = !DILocation(line: 358, column: 5, scope: !223)
!232 = !DILocation(line: 358, scope: !223)
!233 = !DILocation(line: 360, column: 9, scope: !223)
!234 = !DILocation(line: 363, column: 5, scope: !223)
!235 = !DILocation(line: 363, scope: !223)
!236 = !DILocation(line: 364, column: 5, scope: !223)
!237 = !DILocation(line: 364, scope: !223)
!238 = !DILocation(line: 366, column: 9, scope: !223)
!239 = !DILocation(line: 369, column: 9, scope: !223)
!240 = !DILocation(line: 372, column: 9, scope: !223)
!241 = !DILocation(line: 374, column: 5, scope: !223)
!242 = !DILocation(line: 374, scope: !223)
!243 = !DILocation(line: 375, column: 5, scope: !223)
!244 = !DILocation(line: 375, scope: !223)
!245 = distinct !DISubprogram(name: "exec_v2_is_cancelled", linkageName: "exec_v2_is_cancelled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !246)
!246 = !{!247, !248, !249}
!247 = !DILocalVariable(name: "max_tasks", scope: !245, file: !1, line: 384, type: !14)
!248 = !DILocalVariable(name: "cancel_flags", scope: !245, file: !1, line: 388, type: !14)
!249 = !DILocalVariable(name: "flag_ptr", scope: !245, file: !1, line: 389, type: !14)
!250 = !DILocation(line: 382, column: 9, scope: !245)
!251 = !DILocation(line: 384, column: 5, scope: !245)
!252 = !DILocation(line: 384, scope: !245)
!253 = !DILocation(line: 386, column: 9, scope: !245)
!254 = !DILocation(line: 388, column: 5, scope: !245)
!255 = !DILocation(line: 388, scope: !245)
!256 = !DILocation(line: 389, column: 5, scope: !245)
!257 = !DILocation(line: 389, scope: !245)
!258 = !DILocation(line: 390, column: 5, scope: !245)
