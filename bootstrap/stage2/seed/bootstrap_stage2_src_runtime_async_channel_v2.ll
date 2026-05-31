; ModuleID = 'bootstrap/stage2/src/runtime/async/channel_v2.vl'
source_filename = "bootstrap/stage2/src/runtime/async/channel_v2.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ORD_RELAXED = constant i64 0
@ORD_ACQUIRE = constant i64 1
@ORD_RELEASE = constant i64 2
@ORD_ACQ_REL = constant i64 3
@CH_OFF_BUF = constant i64 0
@CH_OFF_CAP = constant i64 8
@CH_OFF_HEAD = constant i64 16
@CH_OFF_TAIL = constant i64 24
@CH_OFF_CLOSED = constant i64 32
@CH_OFF_SEND_WQ = constant i64 40
@CH_OFF_RECV_WQ = constant i64 48
@CH_OFF_EXEC = constant i64 56
@CH_HEADER_SIZE = constant i64 64
@WQ_OFF_TASK = constant i64 0
@WQ_OFF_VALUE = constant i64 8
@WQ_OFF_NEXT = constant i64 16
@WQ_ENTRY_SIZE = constant i64 24

declare i64 @calloc(i64, i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @__vela_atomic_cmpxchg_u64(i64, i64, i64, i64, i64)

declare i64 @exec_v2_wake(i64, i64)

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

define internal i64 @wq_push(i64 %0, i64 %1, i64 %2) !dbg !11 {
entry:
  %queue_head_ptr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %queue_head_ptr, align 8, !dbg !5
  %task_id = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %task_id, align 8, !dbg !5
  %value = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %value, align 8, !dbg !5
  %call = call i64 @calloc(i64 1, i64 24), !dbg !16
  %entry1 = alloca i64, align 8, !dbg !16
  store i64 %call, ptr %entry1, align 8, !dbg !16
    #dbg_declare(ptr %entry1, !13, !DIExpression(), !17)
  %add = add i64 %call, 0, !dbg !16
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !16, !tbaa !6
  %call3 = call i64 @mem_store(i64 %add, i64 %task_id2), !dbg !16
  %add4 = add i64 %call, 8, !dbg !16
  %value5 = load i64, ptr %value, align 8, !dbg !16, !tbaa !6
  %call6 = call i64 @mem_store(i64 %add4, i64 %value5), !dbg !16
  %queue_head_ptr7 = load i64, ptr %queue_head_ptr, align 8, !dbg !18, !tbaa !6
  %call8 = call i64 @mem_load(i64 %queue_head_ptr7), !dbg !18
  %old_head = alloca i64, align 8, !dbg !18
  store i64 %call8, ptr %old_head, align 8, !dbg !18
    #dbg_declare(ptr %old_head, !15, !DIExpression(), !19)
  %add9 = add i64 %call, 16, !dbg !18
  %call10 = call i64 @mem_store(i64 %add9, i64 %call8), !dbg !18
  %queue_head_ptr11 = load i64, ptr %queue_head_ptr, align 8, !dbg !18, !tbaa !6
  %call12 = call i64 @mem_store(i64 %queue_head_ptr11, i64 %call), !dbg !18
  ret i64 %call12, !dbg !18
}

define internal i64 @wq_pop(i64 %0) !dbg !20 {
entry:
  %queue_head_ptr = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %queue_head_ptr, align 8, !dbg !18
  %queue_head_ptr1 = load i64, ptr %queue_head_ptr, align 8, !dbg !24, !tbaa !6
  %call = call i64 @mem_load(i64 %queue_head_ptr1), !dbg !24
  %head = alloca i64, align 8, !dbg !24
  store i64 %call, ptr %head, align 8, !dbg !24
    #dbg_declare(ptr %head, !22, !DIExpression(), !25)
  %eq = icmp eq i64 %call, 0, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %cond = trunc i64 %eq.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret i64 0, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %add = add i64 %call, 16, !dbg !27
  %call2 = call i64 @mem_load(i64 %add), !dbg !27
  %next = alloca i64, align 8, !dbg !27
  store i64 %call2, ptr %next, align 8, !dbg !27
    #dbg_declare(ptr %next, !23, !DIExpression(), !28)
  %queue_head_ptr3 = load i64, ptr %queue_head_ptr, align 8, !dbg !27, !tbaa !6
  %call4 = call i64 @mem_store(i64 %queue_head_ptr3, i64 %call2), !dbg !27
  ret i64 %call, !dbg !29
}

define i64 @chan_new(i64 %0, i64 %1) !dbg !30 {
entry:
  %capacity = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %capacity, align 8, !dbg !29
  %exec = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %exec, align 8, !dbg !29
  %call = call i64 @calloc(i64 1, i64 64), !dbg !34
  %ch = alloca i64, align 8, !dbg !34
  store i64 %call, ptr %ch, align 8, !dbg !34
    #dbg_declare(ptr %ch, !32, !DIExpression(), !35)
  %capacity1 = load i64, ptr %capacity, align 8, !dbg !36, !tbaa !6
  %call2 = call i64 @calloc(i64 %capacity1, i64 8), !dbg !36
  %buf = alloca i64, align 8, !dbg !36
  store i64 %call2, ptr %buf, align 8, !dbg !36
    #dbg_declare(ptr %buf, !33, !DIExpression(), !37)
  %add = add i64 %call, 0, !dbg !36
  %call3 = call i64 @mem_store(i64 %add, i64 %call2), !dbg !36
  %add4 = add i64 %call, 8, !dbg !36
  %capacity5 = load i64, ptr %capacity, align 8, !dbg !36, !tbaa !6
  %call6 = call i64 @mem_store(i64 %add4, i64 %capacity5), !dbg !36
  %add7 = add i64 %call, 16, !dbg !36
  %call8 = call i64 @mem_store(i64 %add7, i64 0), !dbg !36
  %add9 = add i64 %call, 24, !dbg !36
  %call10 = call i64 @mem_store(i64 %add9, i64 0), !dbg !36
  %add11 = add i64 %call, 32, !dbg !36
  %call12 = call i64 @mem_store(i64 %add11, i64 0), !dbg !36
  %add13 = add i64 %call, 40, !dbg !36
  %call14 = call i64 @mem_store(i64 %add13, i64 0), !dbg !36
  %add15 = add i64 %call, 48, !dbg !36
  %call16 = call i64 @mem_store(i64 %add15, i64 0), !dbg !36
  %add17 = add i64 %call, 56, !dbg !36
  %exec18 = load i64, ptr %exec, align 8, !dbg !36, !tbaa !6
  %call19 = call i64 @mem_store(i64 %add17, i64 %exec18), !dbg !36
  ret i64 %call, !dbg !38
}

define i64 @chan_try_send(i64 %0, i64 %1) !dbg !39 {
entry:
  %ch = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %ch, align 8, !dbg !38
  %msg = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %msg, align 8, !dbg !38
  %ch1 = load i64, ptr %ch, align 8, !dbg !54, !tbaa !6
  %add = add i64 %ch1, 32, !dbg !54
  %call = call i64 @mem_load(i64 %add), !dbg !54
  %closed = alloca i64, align 8, !dbg !54
  store i64 %call, ptr %closed, align 8, !dbg !54
    #dbg_declare(ptr %closed, !41, !DIExpression(), !55)
  %ne = icmp ne i64 %call, 0, !dbg !54
  %ne.i64 = zext i1 %ne to i64, !dbg !54
  %cond = trunc i64 %ne.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  ret i64 -1, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !57, !tbaa !6
  %add3 = add i64 %ch2, 8, !dbg !57
  %call4 = call i64 @mem_load(i64 %add3), !dbg !57
  %cap = alloca i64, align 8, !dbg !57
  store i64 %call4, ptr %cap, align 8, !dbg !57
    #dbg_declare(ptr %cap, !42, !DIExpression(), !58)
  %ch5 = load i64, ptr %ch, align 8, !dbg !59, !tbaa !6
  %add6 = add i64 %ch5, 16, !dbg !59
  %call7 = call i64 @__vela_atomic_load_u64(i64 %add6, i64 1), !dbg !59
  %head = alloca i64, align 8, !dbg !59
  store i64 %call7, ptr %head, align 8, !dbg !59
    #dbg_declare(ptr %head, !43, !DIExpression(), !60)
  %ch8 = load i64, ptr %ch, align 8, !dbg !61, !tbaa !6
  %add9 = add i64 %ch8, 24, !dbg !61
  %call10 = call i64 @__vela_atomic_load_u64(i64 %add9, i64 1), !dbg !61
  %tail = alloca i64, align 8, !dbg !61
  store i64 %call10, ptr %tail, align 8, !dbg !61
    #dbg_declare(ptr %tail, !44, !DIExpression(), !62)
  %sub = sub i64 %call10, %call7, !dbg !63
  %count = alloca i64, align 8, !dbg !63
  store i64 %sub, ptr %count, align 8, !dbg !63
    #dbg_declare(ptr %count, !45, !DIExpression(), !64)
  %ge = icmp sge i64 %sub, %call4, !dbg !63
  %ge.i64 = zext i1 %ge to i64, !dbg !63
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !63
  br i1 %cond11, label %then12, label %else13, !dbg !63

then12:                                           ; preds = %merge
  ret i64 0, !dbg !65

else13:                                           ; preds = %merge
  br label %merge14, !dbg !65

merge14:                                          ; preds = %else13
  %add15 = add i64 %call10, 1, !dbg !66
  %new_tail = alloca i64, align 8, !dbg !66
  store i64 %add15, ptr %new_tail, align 8, !dbg !66
    #dbg_declare(ptr %new_tail, !46, !DIExpression(), !67)
  %ch16 = load i64, ptr %ch, align 8, !dbg !68, !tbaa !6
  %add17 = add i64 %ch16, 24, !dbg !68
  %call18 = call i64 @__vela_atomic_cmpxchg_u64(i64 %add17, i64 %call10, i64 %add15, i64 3, i64 0), !dbg !68
  %ok = alloca i64, align 8, !dbg !68
  store i64 %call18, ptr %ok, align 8, !dbg !68
    #dbg_declare(ptr %ok, !47, !DIExpression(), !69)
  %eq = icmp eq i64 %call18, 0, !dbg !68
  %eq.i64 = zext i1 %eq to i64, !dbg !68
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !68
  br i1 %cond19, label %then20, label %else21, !dbg !68

then20:                                           ; preds = %merge14
  ret i64 0, !dbg !70

else21:                                           ; preds = %merge14
  br label %merge22, !dbg !70

merge22:                                          ; preds = %else21
  %ch23 = load i64, ptr %ch, align 8, !dbg !71, !tbaa !6
  %add24 = add i64 %ch23, 0, !dbg !71
  %call25 = call i64 @mem_load(i64 %add24), !dbg !71
  %buf = alloca i64, align 8, !dbg !71
  store i64 %call25, ptr %buf, align 8, !dbg !71
    #dbg_declare(ptr %buf, !48, !DIExpression(), !72)
  %rem = srem i64 %call10, %call4, !dbg !73
  %idx = alloca i64, align 8, !dbg !73
  store i64 %rem, ptr %idx, align 8, !dbg !73
    #dbg_declare(ptr %idx, !49, !DIExpression(), !74)
  %mul = mul i64 %rem, 8, !dbg !75
  %add26 = add i64 %call25, %mul, !dbg !75
  %slot_ptr = alloca i64, align 8, !dbg !75
  store i64 %add26, ptr %slot_ptr, align 8, !dbg !75
    #dbg_declare(ptr %slot_ptr, !50, !DIExpression(), !76)
  %msg27 = load i64, ptr %msg, align 8, !dbg !75, !tbaa !6
  %call28 = call i64 @mem_store(i64 %add26, i64 %msg27), !dbg !75
  %ch29 = load i64, ptr %ch, align 8, !dbg !77, !tbaa !6
  %add30 = add i64 %ch29, 48, !dbg !77
  %call31 = call i64 @wq_pop(i64 %add30), !dbg !77
  %recv_entry = alloca i64, align 8, !dbg !77
  store i64 %call31, ptr %recv_entry, align 8, !dbg !77
    #dbg_declare(ptr %recv_entry, !51, !DIExpression(), !78)
  %ne32 = icmp ne i64 %call31, 0, !dbg !77
  %ne.i6433 = zext i1 %ne32 to i64, !dbg !77
  %cond34 = trunc i64 %ne.i6433 to i1, !dbg !77
  br i1 %cond34, label %then35, label %else36, !dbg !77

then35:                                           ; preds = %merge22
  %add38 = add i64 %call31, 0, !dbg !79
  %call39 = call i64 @mem_load(i64 %add38), !dbg !79
  %task_id = alloca i64, align 8, !dbg !79
  store i64 %call39, ptr %task_id, align 8, !dbg !79
    #dbg_declare(ptr %task_id, !52, !DIExpression(), !80)
  %ch40 = load i64, ptr %ch, align 8, !dbg !81, !tbaa !6
  %add41 = add i64 %ch40, 56, !dbg !81
  %call42 = call i64 @mem_load(i64 %add41), !dbg !81
  %exec = alloca i64, align 8, !dbg !81
  store i64 %call42, ptr %exec, align 8, !dbg !81
    #dbg_declare(ptr %exec, !53, !DIExpression(), !82)
  %call43 = call i64 @exec_v2_wake(i64 %call42, i64 %call39), !dbg !81
  br label %merge37, !dbg !81

else36:                                           ; preds = %merge22
  br label %merge37, !dbg !81

merge37:                                          ; preds = %else36, %then35
  %ifval = phi i64 [ %call43, %then35 ], [ 0, %else36 ], !dbg !81
  ret i64 1, !dbg !83
}

define i64 @chan_try_recv(i64 %0) !dbg !84 {
entry:
  %ch = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %ch, align 8, !dbg !83
  %ch1 = load i64, ptr %ch, align 8, !dbg !100, !tbaa !6
  %add = add i64 %ch1, 16, !dbg !100
  %call = call i64 @__vela_atomic_load_u64(i64 %add, i64 1), !dbg !100
  %head = alloca i64, align 8, !dbg !100
  store i64 %call, ptr %head, align 8, !dbg !100
    #dbg_declare(ptr %head, !86, !DIExpression(), !101)
  %ch2 = load i64, ptr %ch, align 8, !dbg !102, !tbaa !6
  %add3 = add i64 %ch2, 24, !dbg !102
  %call4 = call i64 @__vela_atomic_load_u64(i64 %add3, i64 1), !dbg !102
  %tail = alloca i64, align 8, !dbg !102
  store i64 %call4, ptr %tail, align 8, !dbg !102
    #dbg_declare(ptr %tail, !87, !DIExpression(), !103)
  %eq = icmp eq i64 %call, %call4, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  ret i64 0, !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  %ch5 = load i64, ptr %ch, align 8, !dbg !105, !tbaa !6
  %add6 = add i64 %ch5, 8, !dbg !105
  %call7 = call i64 @mem_load(i64 %add6), !dbg !105
  %cap = alloca i64, align 8, !dbg !105
  store i64 %call7, ptr %cap, align 8, !dbg !105
    #dbg_declare(ptr %cap, !88, !DIExpression(), !106)
  %ch8 = load i64, ptr %ch, align 8, !dbg !107, !tbaa !6
  %add9 = add i64 %ch8, 0, !dbg !107
  %call10 = call i64 @mem_load(i64 %add9), !dbg !107
  %buf = alloca i64, align 8, !dbg !107
  store i64 %call10, ptr %buf, align 8, !dbg !107
    #dbg_declare(ptr %buf, !89, !DIExpression(), !108)
  %rem = srem i64 %call, %call7, !dbg !109
  %idx = alloca i64, align 8, !dbg !109
  store i64 %rem, ptr %idx, align 8, !dbg !109
    #dbg_declare(ptr %idx, !90, !DIExpression(), !110)
  %mul = mul i64 %rem, 8, !dbg !111
  %add11 = add i64 %call10, %mul, !dbg !111
  %slot_ptr = alloca i64, align 8, !dbg !111
  store i64 %add11, ptr %slot_ptr, align 8, !dbg !111
    #dbg_declare(ptr %slot_ptr, !91, !DIExpression(), !112)
  %call12 = call i64 @mem_load(i64 %add11), !dbg !113
  %msg = alloca i64, align 8, !dbg !113
  store i64 %call12, ptr %msg, align 8, !dbg !113
    #dbg_declare(ptr %msg, !92, !DIExpression(), !114)
  %ch13 = load i64, ptr %ch, align 8, !dbg !113, !tbaa !6
  %add14 = add i64 %ch13, 16, !dbg !113
  %add15 = add i64 %call, 1, !dbg !113
  %call16 = call i64 @__vela_atomic_store_u64(i64 %add14, i64 %add15, i64 2), !dbg !113
  %ch17 = load i64, ptr %ch, align 8, !dbg !115, !tbaa !6
  %add18 = add i64 %ch17, 40, !dbg !115
  %call19 = call i64 @wq_pop(i64 %add18), !dbg !115
  %send_entry = alloca i64, align 8, !dbg !115
  store i64 %call19, ptr %send_entry, align 8, !dbg !115
    #dbg_declare(ptr %send_entry, !93, !DIExpression(), !116)
  %ne = icmp ne i64 %call19, 0, !dbg !115
  %ne.i64 = zext i1 %ne to i64, !dbg !115
  %cond20 = trunc i64 %ne.i64 to i1, !dbg !115
  br i1 %cond20, label %then21, label %else22, !dbg !115

then21:                                           ; preds = %merge
  %add24 = add i64 %call19, 8, !dbg !117
  %call25 = call i64 @mem_load(i64 %add24), !dbg !117
  %send_msg = alloca i64, align 8, !dbg !117
  store i64 %call25, ptr %send_msg, align 8, !dbg !117
    #dbg_declare(ptr %send_msg, !94, !DIExpression(), !118)
  %add26 = add i64 %call19, 0, !dbg !119
  %call27 = call i64 @mem_load(i64 %add26), !dbg !119
  %send_task = alloca i64, align 8, !dbg !119
  store i64 %call27, ptr %send_task, align 8, !dbg !119
    #dbg_declare(ptr %send_task, !95, !DIExpression(), !120)
  %ch28 = load i64, ptr %ch, align 8, !dbg !121, !tbaa !6
  %add29 = add i64 %ch28, 24, !dbg !121
  %call30 = call i64 @__vela_atomic_load_u64(i64 %add29, i64 1), !dbg !121
  %new_tail = alloca i64, align 8, !dbg !121
  store i64 %call30, ptr %new_tail, align 8, !dbg !121
    #dbg_declare(ptr %new_tail, !96, !DIExpression(), !122)
  %rem31 = srem i64 %call30, %call7, !dbg !123
  %new_idx = alloca i64, align 8, !dbg !123
  store i64 %rem31, ptr %new_idx, align 8, !dbg !123
    #dbg_declare(ptr %new_idx, !97, !DIExpression(), !124)
  %mul32 = mul i64 %rem31, 8, !dbg !125
  %add33 = add i64 %call10, %mul32, !dbg !125
  %new_slot = alloca i64, align 8, !dbg !125
  store i64 %add33, ptr %new_slot, align 8, !dbg !125
    #dbg_declare(ptr %new_slot, !98, !DIExpression(), !126)
  %call34 = call i64 @mem_store(i64 %add33, i64 %call25), !dbg !125
  %ch35 = load i64, ptr %ch, align 8, !dbg !125, !tbaa !6
  %add36 = add i64 %ch35, 24, !dbg !125
  %add37 = add i64 %call30, 1, !dbg !125
  %call38 = call i64 @__vela_atomic_store_u64(i64 %add36, i64 %add37, i64 2), !dbg !125
  %ch39 = load i64, ptr %ch, align 8, !dbg !127, !tbaa !6
  %add40 = add i64 %ch39, 56, !dbg !127
  %call41 = call i64 @mem_load(i64 %add40), !dbg !127
  %exec = alloca i64, align 8, !dbg !127
  store i64 %call41, ptr %exec, align 8, !dbg !127
    #dbg_declare(ptr %exec, !99, !DIExpression(), !128)
  %call42 = call i64 @exec_v2_wake(i64 %call41, i64 %call27), !dbg !127
  br label %merge23, !dbg !127

else22:                                           ; preds = %merge
  br label %merge23, !dbg !127

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %call42, %then21 ], [ 0, %else22 ], !dbg !127
  ret i64 %call12, !dbg !129
}

define i64 @chan_send(i64 %0, i64 %1, i64 %2) !dbg !130 {
entry:
  %ch = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %ch, align 8, !dbg !129
  %msg = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %msg, align 8, !dbg !129
  %sender_task = alloca i64, align 8, !dbg !129
  store i64 %2, ptr %sender_task, align 8, !dbg !129
  %ch1 = load i64, ptr %ch, align 8, !dbg !134, !tbaa !6
  %add = add i64 %ch1, 32, !dbg !134
  %call = call i64 @mem_load(i64 %add), !dbg !134
  %closed = alloca i64, align 8, !dbg !134
  store i64 %call, ptr %closed, align 8, !dbg !134
    #dbg_declare(ptr %closed, !132, !DIExpression(), !135)
  %ne = icmp ne i64 %call, 0, !dbg !134
  %ne.i64 = zext i1 %ne to i64, !dbg !134
  %cond = trunc i64 %ne.i64 to i1, !dbg !134
  br i1 %cond, label %then, label %else, !dbg !134

then:                                             ; preds = %entry
  ret i64 -1, !dbg !136

else:                                             ; preds = %entry
  br label %merge, !dbg !136

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !137, !tbaa !6
  %msg3 = load i64, ptr %msg, align 8, !dbg !137, !tbaa !6
  %call4 = call i64 @chan_try_send(i64 %ch2, i64 %msg3), !dbg !137
  %result = alloca i64, align 8, !dbg !137
  store i64 %call4, ptr %result, align 8, !dbg !137
    #dbg_declare(ptr %result, !133, !DIExpression(), !138)
  %ne5 = icmp ne i64 %call4, 0, !dbg !137
  %ne.i646 = zext i1 %ne5 to i64, !dbg !137
  %cond7 = trunc i64 %ne.i646 to i1, !dbg !137
  br i1 %cond7, label %then8, label %else9, !dbg !137

then8:                                            ; preds = %merge
  ret i64 %call4, !dbg !139

else9:                                            ; preds = %merge
  br label %merge10, !dbg !139

merge10:                                          ; preds = %else9
  %ch11 = load i64, ptr %ch, align 8, !dbg !139, !tbaa !6
  %add12 = add i64 %ch11, 40, !dbg !139
  %sender_task13 = load i64, ptr %sender_task, align 8, !dbg !139, !tbaa !6
  %msg14 = load i64, ptr %msg, align 8, !dbg !139, !tbaa !6
  %call15 = call i64 @wq_push(i64 %add12, i64 %sender_task13, i64 %msg14), !dbg !139
  ret i64 0, !dbg !140
}

define i64 @chan_recv(i64 %0, i64 %1) !dbg !141 {
entry:
  %ch = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %ch, align 8, !dbg !140
  %receiver_task = alloca i64, align 8, !dbg !140
  store i64 %1, ptr %receiver_task, align 8, !dbg !140
  %ch1 = load i64, ptr %ch, align 8, !dbg !145, !tbaa !6
  %call = call i64 @chan_try_recv(i64 %ch1), !dbg !145
  %msg = alloca i64, align 8, !dbg !145
  store i64 %call, ptr %msg, align 8, !dbg !145
    #dbg_declare(ptr %msg, !143, !DIExpression(), !146)
  %ne = icmp ne i64 %call, 0, !dbg !145
  %ne.i64 = zext i1 %ne to i64, !dbg !145
  %cond = trunc i64 %ne.i64 to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %entry
  ret i64 %call, !dbg !147

else:                                             ; preds = %entry
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !148, !tbaa !6
  %add = add i64 %ch2, 32, !dbg !148
  %call3 = call i64 @mem_load(i64 %add), !dbg !148
  %closed = alloca i64, align 8, !dbg !148
  store i64 %call3, ptr %closed, align 8, !dbg !148
    #dbg_declare(ptr %closed, !144, !DIExpression(), !149)
  %ne4 = icmp ne i64 %call3, 0, !dbg !148
  %ne.i645 = zext i1 %ne4 to i64, !dbg !148
  %cond6 = trunc i64 %ne.i645 to i1, !dbg !148
  br i1 %cond6, label %then7, label %else8, !dbg !148

then7:                                            ; preds = %merge
  ret i64 0, !dbg !150

else8:                                            ; preds = %merge
  br label %merge9, !dbg !150

merge9:                                           ; preds = %else8
  %ch10 = load i64, ptr %ch, align 8, !dbg !150, !tbaa !6
  %add11 = add i64 %ch10, 48, !dbg !150
  %receiver_task12 = load i64, ptr %receiver_task, align 8, !dbg !150, !tbaa !6
  %call13 = call i64 @wq_push(i64 %add11, i64 %receiver_task12, i64 0), !dbg !150
  ret i64 0, !dbg !151
}

define i64 @chan_close(i64 %0) !dbg !152 {
entry:
  %ch = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %ch, align 8, !dbg !151
  %ch1 = load i64, ptr %ch, align 8, !dbg !151, !tbaa !6
  %add = add i64 %ch1, 32, !dbg !151
  %call = call i64 @mem_store(i64 %add, i64 1), !dbg !151
  %ch2 = load i64, ptr %ch, align 8, !dbg !159, !tbaa !6
  %add3 = add i64 %ch2, 56, !dbg !159
  %call4 = call i64 @mem_load(i64 %add3), !dbg !159
  %exec = alloca i64, align 8, !dbg !159
  store i64 %call4, ptr %exec, align 8, !dbg !159
    #dbg_declare(ptr %exec, !154, !DIExpression(), !160)
  %send_entry = alloca i64, align 8, !dbg !161
  %ch5 = load i64, ptr %ch, align 8, !dbg !161, !tbaa !6
  %add6 = add i64 %ch5, 40, !dbg !161
  %call7 = call i64 @wq_pop(i64 %add6), !dbg !161
  store i64 %call7, ptr %send_entry, align 8, !dbg !161, !tbaa !6
    #dbg_declare(ptr %send_entry, !155, !DIExpression(), !162)
  br label %while.cond, !dbg !163

while.cond:                                       ; preds = %while.body, %entry
  %send_entry8 = load i64, ptr %send_entry, align 8, !dbg !163, !tbaa !6
  %ne = icmp ne i64 %send_entry8, 0, !dbg !163
  %ne.i64 = zext i1 %ne to i64, !dbg !163
  %cond = trunc i64 %ne.i64 to i1, !dbg !163
  br i1 %cond, label %while.body, label %while.end, !dbg !163

while.body:                                       ; preds = %while.cond
  %send_entry9 = load i64, ptr %send_entry, align 8, !dbg !164, !tbaa !6
  %add10 = add i64 %send_entry9, 0, !dbg !164
  %call11 = call i64 @mem_load(i64 %add10), !dbg !164
  %task_id = alloca i64, align 8, !dbg !164
  store i64 %call11, ptr %task_id, align 8, !dbg !164
    #dbg_declare(ptr %task_id, !156, !DIExpression(), !165)
  %call12 = call i64 @exec_v2_wake(i64 %call4, i64 %call11), !dbg !164
  %ch13 = load i64, ptr %ch, align 8, !dbg !166, !tbaa !6
  %add14 = add i64 %ch13, 40, !dbg !166
  %call15 = call i64 @wq_pop(i64 %add14), !dbg !166
  store i64 %call15, ptr %send_entry, align 8, !dbg !166, !tbaa !6
  br label %while.cond, !dbg !166

while.end:                                        ; preds = %while.cond
  %recv_entry = alloca i64, align 8, !dbg !167
  %ch16 = load i64, ptr %ch, align 8, !dbg !167, !tbaa !6
  %add17 = add i64 %ch16, 48, !dbg !167
  %call18 = call i64 @wq_pop(i64 %add17), !dbg !167
  store i64 %call18, ptr %recv_entry, align 8, !dbg !167, !tbaa !6
    #dbg_declare(ptr %recv_entry, !157, !DIExpression(), !168)
  br label %while.cond19, !dbg !169

while.cond19:                                     ; preds = %while.body20, %while.end
  %recv_entry22 = load i64, ptr %recv_entry, align 8, !dbg !169, !tbaa !6
  %ne23 = icmp ne i64 %recv_entry22, 0, !dbg !169
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !169
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !169
  br i1 %cond25, label %while.body20, label %while.end21, !dbg !169

while.body20:                                     ; preds = %while.cond19
  %recv_entry26 = load i64, ptr %recv_entry, align 8, !dbg !170, !tbaa !6
  %add27 = add i64 %recv_entry26, 0, !dbg !170
  %call28 = call i64 @mem_load(i64 %add27), !dbg !170
  %task_id29 = alloca i64, align 8, !dbg !170
  store i64 %call28, ptr %task_id29, align 8, !dbg !170
    #dbg_declare(ptr %task_id29, !158, !DIExpression(), !171)
  %call30 = call i64 @exec_v2_wake(i64 %call4, i64 %call28), !dbg !170
  %ch31 = load i64, ptr %ch, align 8, !dbg !172, !tbaa !6
  %add32 = add i64 %ch31, 48, !dbg !172
  %call33 = call i64 @wq_pop(i64 %add32), !dbg !172
  store i64 %call33, ptr %recv_entry, align 8, !dbg !172, !tbaa !6
  br label %while.cond19, !dbg !172

while.end21:                                      ; preds = %while.cond19
  ret i64 0, !dbg !172
}

define i64 @chan_is_closed(i64 %0) !dbg !173 {
entry:
  %ch = alloca i64, align 8, !dbg !172
  store i64 %0, ptr %ch, align 8, !dbg !172
  %ch1 = load i64, ptr %ch, align 8, !dbg !174, !tbaa !6
  %add = add i64 %ch1, 32, !dbg !174
  %call = call i64 @mem_load(i64 %add), !dbg !174
  ret i64 %call, !dbg !174
}

define i64 @chan_len(i64 %0) !dbg !175 {
entry:
  %ch = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %ch, align 8, !dbg !174
  %ch1 = load i64, ptr %ch, align 8, !dbg !179, !tbaa !6
  %add = add i64 %ch1, 16, !dbg !179
  %call = call i64 @__vela_atomic_load_u64(i64 %add, i64 1), !dbg !179
  %head = alloca i64, align 8, !dbg !179
  store i64 %call, ptr %head, align 8, !dbg !179
    #dbg_declare(ptr %head, !177, !DIExpression(), !180)
  %ch2 = load i64, ptr %ch, align 8, !dbg !181, !tbaa !6
  %add3 = add i64 %ch2, 24, !dbg !181
  %call4 = call i64 @__vela_atomic_load_u64(i64 %add3, i64 1), !dbg !181
  %tail = alloca i64, align 8, !dbg !181
  store i64 %call4, ptr %tail, align 8, !dbg !181
    #dbg_declare(ptr %tail, !178, !DIExpression(), !182)
  %sub = sub i64 %call4, %call, !dbg !183
  ret i64 %sub, !dbg !183
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/channel_v2.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mem_load", linkageName: "mem_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 64, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "mem_store", linkageName: "mem_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = distinct !DISubprogram(name: "wq_push", linkageName: "wq_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13, !15}
!13 = !DILocalVariable(name: "entry", scope: !11, file: !1, line: 73, type: !14)
!14 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!15 = !DILocalVariable(name: "old_head", scope: !11, file: !1, line: 76, type: !14)
!16 = !DILocation(line: 73, column: 5, scope: !11)
!17 = !DILocation(line: 73, scope: !11)
!18 = !DILocation(line: 76, column: 5, scope: !11)
!19 = !DILocation(line: 76, scope: !11)
!20 = distinct !DISubprogram(name: "wq_pop", linkageName: "wq_pop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !23}
!22 = !DILocalVariable(name: "head", scope: !20, file: !1, line: 83, type: !14)
!23 = !DILocalVariable(name: "next", scope: !20, file: !1, line: 87, type: !14)
!24 = !DILocation(line: 83, column: 5, scope: !20)
!25 = !DILocation(line: 83, scope: !20)
!26 = !DILocation(line: 85, column: 9, scope: !20)
!27 = !DILocation(line: 87, column: 5, scope: !20)
!28 = !DILocation(line: 87, scope: !20)
!29 = !DILocation(line: 89, column: 5, scope: !20)
!30 = distinct !DISubprogram(name: "chan_new", linkageName: "chan_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !33}
!32 = !DILocalVariable(name: "ch", scope: !30, file: !1, line: 98, type: !14)
!33 = !DILocalVariable(name: "buf", scope: !30, file: !1, line: 99, type: !14)
!34 = !DILocation(line: 98, column: 5, scope: !30)
!35 = !DILocation(line: 98, scope: !30)
!36 = !DILocation(line: 99, column: 5, scope: !30)
!37 = !DILocation(line: 99, scope: !30)
!38 = !DILocation(line: 108, column: 5, scope: !30)
!39 = distinct !DISubprogram(name: "chan_try_send", linkageName: "chan_try_send", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53}
!41 = !DILocalVariable(name: "closed", scope: !39, file: !1, line: 113, type: !14)
!42 = !DILocalVariable(name: "cap", scope: !39, file: !1, line: 117, type: !14)
!43 = !DILocalVariable(name: "head", scope: !39, file: !1, line: 118, type: !14)
!44 = !DILocalVariable(name: "tail", scope: !39, file: !1, line: 119, type: !14)
!45 = !DILocalVariable(name: "count", scope: !39, file: !1, line: 120, type: !14)
!46 = !DILocalVariable(name: "new_tail", scope: !39, file: !1, line: 125, type: !14)
!47 = !DILocalVariable(name: "ok", scope: !39, file: !1, line: 126, type: !14)
!48 = !DILocalVariable(name: "buf", scope: !39, file: !1, line: 132, type: !14)
!49 = !DILocalVariable(name: "idx", scope: !39, file: !1, line: 133, type: !14)
!50 = !DILocalVariable(name: "slot_ptr", scope: !39, file: !1, line: 134, type: !14)
!51 = !DILocalVariable(name: "recv_entry", scope: !39, file: !1, line: 137, type: !14)
!52 = !DILocalVariable(name: "task_id", scope: !39, file: !1, line: 139, type: !14)
!53 = !DILocalVariable(name: "exec", scope: !39, file: !1, line: 140, type: !14)
!54 = !DILocation(line: 113, column: 5, scope: !39)
!55 = !DILocation(line: 113, scope: !39)
!56 = !DILocation(line: 115, column: 9, scope: !39)
!57 = !DILocation(line: 117, column: 5, scope: !39)
!58 = !DILocation(line: 117, scope: !39)
!59 = !DILocation(line: 118, column: 5, scope: !39)
!60 = !DILocation(line: 118, scope: !39)
!61 = !DILocation(line: 119, column: 5, scope: !39)
!62 = !DILocation(line: 119, scope: !39)
!63 = !DILocation(line: 120, column: 5, scope: !39)
!64 = !DILocation(line: 120, scope: !39)
!65 = !DILocation(line: 122, column: 9, scope: !39)
!66 = !DILocation(line: 125, column: 5, scope: !39)
!67 = !DILocation(line: 125, scope: !39)
!68 = !DILocation(line: 126, column: 5, scope: !39)
!69 = !DILocation(line: 126, scope: !39)
!70 = !DILocation(line: 129, column: 9, scope: !39)
!71 = !DILocation(line: 132, column: 5, scope: !39)
!72 = !DILocation(line: 132, scope: !39)
!73 = !DILocation(line: 133, column: 5, scope: !39)
!74 = !DILocation(line: 133, scope: !39)
!75 = !DILocation(line: 134, column: 5, scope: !39)
!76 = !DILocation(line: 134, scope: !39)
!77 = !DILocation(line: 137, column: 5, scope: !39)
!78 = !DILocation(line: 137, scope: !39)
!79 = !DILocation(line: 139, column: 9, scope: !39)
!80 = !DILocation(line: 139, scope: !39)
!81 = !DILocation(line: 140, column: 9, scope: !39)
!82 = !DILocation(line: 140, scope: !39)
!83 = !DILocation(line: 143, column: 5, scope: !39)
!84 = distinct !DISubprogram(name: "chan_try_recv", linkageName: "chan_try_recv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99}
!86 = !DILocalVariable(name: "head", scope: !84, file: !1, line: 148, type: !14)
!87 = !DILocalVariable(name: "tail", scope: !84, file: !1, line: 149, type: !14)
!88 = !DILocalVariable(name: "cap", scope: !84, file: !1, line: 153, type: !14)
!89 = !DILocalVariable(name: "buf", scope: !84, file: !1, line: 154, type: !14)
!90 = !DILocalVariable(name: "idx", scope: !84, file: !1, line: 155, type: !14)
!91 = !DILocalVariable(name: "slot_ptr", scope: !84, file: !1, line: 156, type: !14)
!92 = !DILocalVariable(name: "msg", scope: !84, file: !1, line: 157, type: !14)
!93 = !DILocalVariable(name: "send_entry", scope: !84, file: !1, line: 161, type: !14)
!94 = !DILocalVariable(name: "send_msg", scope: !84, file: !1, line: 164, type: !14)
!95 = !DILocalVariable(name: "send_task", scope: !84, file: !1, line: 165, type: !14)
!96 = !DILocalVariable(name: "new_tail", scope: !84, file: !1, line: 167, type: !14)
!97 = !DILocalVariable(name: "new_idx", scope: !84, file: !1, line: 168, type: !14)
!98 = !DILocalVariable(name: "new_slot", scope: !84, file: !1, line: 169, type: !14)
!99 = !DILocalVariable(name: "exec", scope: !84, file: !1, line: 173, type: !14)
!100 = !DILocation(line: 148, column: 5, scope: !84)
!101 = !DILocation(line: 148, scope: !84)
!102 = !DILocation(line: 149, column: 5, scope: !84)
!103 = !DILocation(line: 149, scope: !84)
!104 = !DILocation(line: 151, column: 9, scope: !84)
!105 = !DILocation(line: 153, column: 5, scope: !84)
!106 = !DILocation(line: 153, scope: !84)
!107 = !DILocation(line: 154, column: 5, scope: !84)
!108 = !DILocation(line: 154, scope: !84)
!109 = !DILocation(line: 155, column: 5, scope: !84)
!110 = !DILocation(line: 155, scope: !84)
!111 = !DILocation(line: 156, column: 5, scope: !84)
!112 = !DILocation(line: 156, scope: !84)
!113 = !DILocation(line: 157, column: 5, scope: !84)
!114 = !DILocation(line: 157, scope: !84)
!115 = !DILocation(line: 161, column: 5, scope: !84)
!116 = !DILocation(line: 161, scope: !84)
!117 = !DILocation(line: 164, column: 9, scope: !84)
!118 = !DILocation(line: 164, scope: !84)
!119 = !DILocation(line: 165, column: 9, scope: !84)
!120 = !DILocation(line: 165, scope: !84)
!121 = !DILocation(line: 167, column: 9, scope: !84)
!122 = !DILocation(line: 167, scope: !84)
!123 = !DILocation(line: 168, column: 9, scope: !84)
!124 = !DILocation(line: 168, scope: !84)
!125 = !DILocation(line: 169, column: 9, scope: !84)
!126 = !DILocation(line: 169, scope: !84)
!127 = !DILocation(line: 173, column: 9, scope: !84)
!128 = !DILocation(line: 173, scope: !84)
!129 = !DILocation(line: 176, column: 5, scope: !84)
!130 = distinct !DISubprogram(name: "chan_send", linkageName: "chan_send", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133}
!132 = !DILocalVariable(name: "closed", scope: !130, file: !1, line: 181, type: !14)
!133 = !DILocalVariable(name: "result", scope: !130, file: !1, line: 185, type: !14)
!134 = !DILocation(line: 181, column: 5, scope: !130)
!135 = !DILocation(line: 181, scope: !130)
!136 = !DILocation(line: 183, column: 9, scope: !130)
!137 = !DILocation(line: 185, column: 5, scope: !130)
!138 = !DILocation(line: 185, scope: !130)
!139 = !DILocation(line: 187, column: 9, scope: !130)
!140 = !DILocation(line: 191, column: 5, scope: !130)
!141 = distinct !DISubprogram(name: "chan_recv", linkageName: "chan_recv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143, !144}
!143 = !DILocalVariable(name: "msg", scope: !141, file: !1, line: 196, type: !14)
!144 = !DILocalVariable(name: "closed", scope: !141, file: !1, line: 201, type: !14)
!145 = !DILocation(line: 196, column: 5, scope: !141)
!146 = !DILocation(line: 196, scope: !141)
!147 = !DILocation(line: 198, column: 9, scope: !141)
!148 = !DILocation(line: 201, column: 5, scope: !141)
!149 = !DILocation(line: 201, scope: !141)
!150 = !DILocation(line: 203, column: 9, scope: !141)
!151 = !DILocation(line: 207, column: 5, scope: !141)
!152 = distinct !DISubprogram(name: "chan_close", linkageName: "chan_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !153)
!153 = !{!154, !155, !156, !157, !158}
!154 = !DILocalVariable(name: "exec", scope: !152, file: !1, line: 213, type: !14)
!155 = !DILocalVariable(name: "send_entry", scope: !152, file: !1, line: 215, type: !14)
!156 = !DILocalVariable(name: "task_id", scope: !152, file: !1, line: 217, type: !14)
!157 = !DILocalVariable(name: "recv_entry", scope: !152, file: !1, line: 222, type: !14)
!158 = !DILocalVariable(name: "task_id", scope: !152, file: !1, line: 224, type: !14)
!159 = !DILocation(line: 213, column: 5, scope: !152)
!160 = !DILocation(line: 213, scope: !152)
!161 = !DILocation(line: 215, column: 5, scope: !152)
!162 = !DILocation(line: 215, scope: !152)
!163 = !DILocation(line: 216, column: 5, scope: !152)
!164 = !DILocation(line: 217, column: 9, scope: !152)
!165 = !DILocation(line: 217, scope: !152)
!166 = !DILocation(line: 219, column: 20, scope: !152)
!167 = !DILocation(line: 222, column: 5, scope: !152)
!168 = !DILocation(line: 222, scope: !152)
!169 = !DILocation(line: 223, column: 5, scope: !152)
!170 = !DILocation(line: 224, column: 9, scope: !152)
!171 = !DILocation(line: 224, scope: !152)
!172 = !DILocation(line: 226, column: 20, scope: !152)
!173 = distinct !DISubprogram(name: "chan_is_closed", linkageName: "chan_is_closed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!174 = !DILocation(line: 232, column: 5, scope: !173)
!175 = distinct !DISubprogram(name: "chan_len", linkageName: "chan_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178}
!177 = !DILocalVariable(name: "head", scope: !175, file: !1, line: 237, type: !14)
!178 = !DILocalVariable(name: "tail", scope: !175, file: !1, line: 238, type: !14)
!179 = !DILocation(line: 237, column: 5, scope: !175)
!180 = !DILocation(line: 237, scope: !175)
!181 = !DILocation(line: 238, column: 5, scope: !175)
!182 = !DILocation(line: 238, scope: !175)
!183 = !DILocation(line: 239, column: 5, scope: !175)
