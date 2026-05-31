; ModuleID = 'bootstrap/stage2/src/runtime/async/queue.vl'
source_filename = "bootstrap/stage2/src/runtime/async/queue.vl"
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

declare i64 @calloc(i64, i64)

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

define i64 @runq_new() !dbg !24 {
entry:
  %call = call i64 @calloc(i64 1, i64 2080), !dbg !27
  %ptr = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %ptr, align 8, !dbg !27
    #dbg_declare(ptr %ptr, !26, !DIExpression(), !28)
  ret i64 %call, !dbg !29
}

define i64 @runq_push(i64 %0, i64 %1) !dbg !30 {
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

define i64 @runq_pop(i64 %0) !dbg !49 {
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

define i64 @runq_set_next(i64 %0, i64 %1) !dbg !73 {
entry:
  %q = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %q, align 8, !dbg !62
  %task_id = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %task_id, align 8, !dbg !62
  %q1 = load i64, ptr %q, align 8, !dbg !74, !tbaa !6
  %add = add i64 %q1, 16, !dbg !74
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !74, !tbaa !6
  %call = call i64 @atomic_exchange(i64 %add, i64 %task_id2), !dbg !74
  ret i64 %call, !dbg !74
}

define i64 @runq_get_next(i64 %0) !dbg !75 {
entry:
  %q = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %q, align 8, !dbg !74
  %q1 = load i64, ptr %q, align 8, !dbg !76, !tbaa !6
  %add = add i64 %q1, 16, !dbg !76
  %call = call i64 @atomic_exchange(i64 %add, i64 0), !dbg !76
  ret i64 %call, !dbg !76
}

define i64 @runq_steal_half(i64 %0, i64 %1) !dbg !77 {
entry:
  %victim = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %victim, align 8, !dbg !76
  %thief = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %thief, align 8, !dbg !76
  %victim1 = load i64, ptr %victim, align 8, !dbg !94, !tbaa !6
  %add = add i64 %victim1, 0, !dbg !94
  %call = call i64 @__vela_atomic_load_u64(i64 %add, i64 1), !dbg !94
  %v_head = alloca i64, align 8, !dbg !94
  store i64 %call, ptr %v_head, align 8, !dbg !94
    #dbg_declare(ptr %v_head, !79, !DIExpression(), !95)
  %victim2 = load i64, ptr %victim, align 8, !dbg !96, !tbaa !6
  %add3 = add i64 %victim2, 8, !dbg !96
  %call4 = call i64 @__vela_atomic_load_u64(i64 %add3, i64 1), !dbg !96
  %v_tail = alloca i64, align 8, !dbg !96
  store i64 %call4, ptr %v_tail, align 8, !dbg !96
    #dbg_declare(ptr %v_tail, !80, !DIExpression(), !97)
  %sub = sub i64 %call4, %call, !dbg !98
  %available = alloca i64, align 8, !dbg !98
  store i64 %sub, ptr %available, align 8, !dbg !98
    #dbg_declare(ptr %available, !81, !DIExpression(), !99)
  %le = icmp sle i64 %sub, 0, !dbg !98
  %le.i64 = zext i1 %le to i64, !dbg !98
  %cond = trunc i64 %le.i64 to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

then:                                             ; preds = %entry
  ret i64 0, !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !101
  %div = sdiv i64 %sub, 2, !dbg !101
  store i64 %div, ptr %n, align 8, !dbg !101, !tbaa !6
    #dbg_declare(ptr %n, !82, !DIExpression(), !102)
  %n5 = load i64, ptr %n, align 8, !dbg !101, !tbaa !6
  %eq = icmp eq i64 %n5, 0, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond6, label %then7, label %else8, !dbg !101

then7:                                            ; preds = %merge
  store i64 1, ptr %n, align 8, !dbg !103, !tbaa !6
  br label %merge9, !dbg !103

else8:                                            ; preds = %merge
  br label %merge9, !dbg !103

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ 1, %then7 ], [ 0, %else8 ], !dbg !103
  %n10 = load i64, ptr %n, align 8, !dbg !103, !tbaa !6
  %gt = icmp sgt i64 %n10, 128, !dbg !103
  %gt.i64 = zext i1 %gt to i64, !dbg !103
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !103
  br i1 %cond11, label %then12, label %else13, !dbg !103

then12:                                           ; preds = %merge9
  store i64 128, ptr %n, align 8, !dbg !104, !tbaa !6
  br label %merge14, !dbg !104

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !104

merge14:                                          ; preds = %else13, %then12
  %ifval15 = phi i64 [ 128, %then12 ], [ 0, %else13 ], !dbg !104
  %thief16 = load i64, ptr %thief, align 8, !dbg !105, !tbaa !6
  %add17 = add i64 %thief16, 8, !dbg !105
  %call18 = call i64 @mem_load(i64 %add17), !dbg !105
  %t_tail = alloca i64, align 8, !dbg !105
  store i64 %call18, ptr %t_tail, align 8, !dbg !105
    #dbg_declare(ptr %t_tail, !83, !DIExpression(), !106)
  %thief19 = load i64, ptr %thief, align 8, !dbg !107, !tbaa !6
  %add20 = add i64 %thief19, 0, !dbg !107
  %call21 = call i64 @__vela_atomic_load_u64(i64 %add20, i64 1), !dbg !107
  %t_head = alloca i64, align 8, !dbg !107
  store i64 %call21, ptr %t_head, align 8, !dbg !107
    #dbg_declare(ptr %t_head, !84, !DIExpression(), !108)
  %sub22 = sub i64 %call18, %call21, !dbg !109
  %sub23 = sub i64 256, %sub22, !dbg !109
  %t_space = alloca i64, align 8, !dbg !109
  store i64 %sub23, ptr %t_space, align 8, !dbg !109
    #dbg_declare(ptr %t_space, !85, !DIExpression(), !110)
  %n24 = load i64, ptr %n, align 8, !dbg !109, !tbaa !6
  %gt25 = icmp sgt i64 %n24, %sub23, !dbg !109
  %gt.i6426 = zext i1 %gt25 to i64, !dbg !109
  %cond27 = trunc i64 %gt.i6426 to i1, !dbg !109
  br i1 %cond27, label %then28, label %else29, !dbg !109

then28:                                           ; preds = %merge14
  store i64 %sub23, ptr %n, align 8, !dbg !111, !tbaa !6
  br label %merge30, !dbg !111

else29:                                           ; preds = %merge14
  br label %merge30, !dbg !111

merge30:                                          ; preds = %else29, %then28
  %ifval31 = phi i64 [ %sub23, %then28 ], [ 0, %else29 ], !dbg !111
  %n32 = load i64, ptr %n, align 8, !dbg !111, !tbaa !6
  %le33 = icmp sle i64 %n32, 0, !dbg !111
  %le.i6434 = zext i1 %le33 to i64, !dbg !111
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !111
  br i1 %cond35, label %then36, label %else37, !dbg !111

then36:                                           ; preds = %merge30
  ret i64 0, !dbg !112

else37:                                           ; preds = %merge30
  br label %merge38, !dbg !112

merge38:                                          ; preds = %else37
  %i = alloca i64, align 8, !dbg !113
  store i64 0, ptr %i, align 8, !dbg !113, !tbaa !6
    #dbg_declare(ptr %i, !86, !DIExpression(), !114)
  br label %while.cond, !dbg !115

while.cond:                                       ; preds = %while.body, %merge38
  %i39 = load i64, ptr %i, align 8, !dbg !115, !tbaa !6
  %n40 = load i64, ptr %n, align 8, !dbg !115, !tbaa !6
  %lt = icmp slt i64 %i39, %n40, !dbg !115
  %lt.i64 = zext i1 %lt to i64, !dbg !115
  %cond41 = trunc i64 %lt.i64 to i1, !dbg !115
  br i1 %cond41, label %while.body, label %while.end, !dbg !115

while.body:                                       ; preds = %while.cond
  %i42 = load i64, ptr %i, align 8, !dbg !116, !tbaa !6
  %add43 = add i64 %call, %i42, !dbg !116
  %and = and i64 %add43, 255, !dbg !116
  %src_idx = alloca i64, align 8, !dbg !116
  store i64 %and, ptr %src_idx, align 8, !dbg !116
    #dbg_declare(ptr %src_idx, !87, !DIExpression(), !117)
  %victim44 = load i64, ptr %victim, align 8, !dbg !118, !tbaa !6
  %add45 = add i64 %victim44, 32, !dbg !118
  %mul = mul i64 %and, 8, !dbg !118
  %add46 = add i64 %add45, %mul, !dbg !118
  %src_ptr = alloca i64, align 8, !dbg !118
  store i64 %add46, ptr %src_ptr, align 8, !dbg !118
    #dbg_declare(ptr %src_ptr, !88, !DIExpression(), !119)
  %call47 = call i64 @mem_load(i64 %add46), !dbg !120
  %task_id = alloca i64, align 8, !dbg !120
  store i64 %call47, ptr %task_id, align 8, !dbg !120
    #dbg_declare(ptr %task_id, !89, !DIExpression(), !121)
  %i48 = load i64, ptr %i, align 8, !dbg !122, !tbaa !6
  %add49 = add i64 %call18, %i48, !dbg !122
  %and50 = and i64 %add49, 255, !dbg !122
  %dst_idx = alloca i64, align 8, !dbg !122
  store i64 %and50, ptr %dst_idx, align 8, !dbg !122
    #dbg_declare(ptr %dst_idx, !90, !DIExpression(), !123)
  %thief51 = load i64, ptr %thief, align 8, !dbg !124, !tbaa !6
  %add52 = add i64 %thief51, 32, !dbg !124
  %mul53 = mul i64 %and50, 8, !dbg !124
  %add54 = add i64 %add52, %mul53, !dbg !124
  %dst_ptr = alloca i64, align 8, !dbg !124
  store i64 %add54, ptr %dst_ptr, align 8, !dbg !124
    #dbg_declare(ptr %dst_ptr, !91, !DIExpression(), !125)
  %call55 = call i64 @mem_store(i64 %add54, i64 %call47), !dbg !124
  %i56 = load i64, ptr %i, align 8, !dbg !126, !tbaa !6
  %add57 = add i64 %i56, 1, !dbg !126
  store i64 %add57, ptr %i, align 8, !dbg !126, !tbaa !6
  br label %while.cond, !dbg !126

while.end:                                        ; preds = %while.cond
  %n58 = load i64, ptr %n, align 8, !dbg !127, !tbaa !6
  %add59 = add i64 %call, %n58, !dbg !127
  %new_v_head = alloca i64, align 8, !dbg !127
  store i64 %add59, ptr %new_v_head, align 8, !dbg !127
    #dbg_declare(ptr %new_v_head, !92, !DIExpression(), !128)
  %victim60 = load i64, ptr %victim, align 8, !dbg !129, !tbaa !6
  %add61 = add i64 %victim60, 0, !dbg !129
  %call62 = call i64 @__vela_atomic_cmpxchg_u64(i64 %add61, i64 %call, i64 %add59, i64 3, i64 1), !dbg !129
  %cas_ok = alloca i64, align 8, !dbg !129
  store i64 %call62, ptr %cas_ok, align 8, !dbg !129
    #dbg_declare(ptr %cas_ok, !93, !DIExpression(), !130)
  %eq63 = icmp eq i64 %call62, 0, !dbg !129
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !129
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !129
  br i1 %cond65, label %then66, label %else67, !dbg !129

then66:                                           ; preds = %while.end
  ret i64 0, !dbg !131

else67:                                           ; preds = %while.end
  br label %merge68, !dbg !131

merge68:                                          ; preds = %else67
  %thief69 = load i64, ptr %thief, align 8, !dbg !131, !tbaa !6
  %add70 = add i64 %thief69, 8, !dbg !131
  %n71 = load i64, ptr %n, align 8, !dbg !131, !tbaa !6
  %add72 = add i64 %call18, %n71, !dbg !131
  %call73 = call i64 @__vela_atomic_store_u64(i64 %add70, i64 %add72, i64 2), !dbg !131
  %n74 = load i64, ptr %n, align 8, !dbg !132, !tbaa !6
  ret i64 %n74, !dbg !132
}

define i64 @runq_len(i64 %0) !dbg !133 {
entry:
  %q = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %q, align 8, !dbg !132
  %q1 = load i64, ptr %q, align 8, !dbg !138, !tbaa !6
  %add = add i64 %q1, 0, !dbg !138
  %call = call i64 @__vela_atomic_load_u64(i64 %add, i64 1), !dbg !138
  %head = alloca i64, align 8, !dbg !138
  store i64 %call, ptr %head, align 8, !dbg !138
    #dbg_declare(ptr %head, !135, !DIExpression(), !139)
  %q2 = load i64, ptr %q, align 8, !dbg !140, !tbaa !6
  %add3 = add i64 %q2, 8, !dbg !140
  %call4 = call i64 @__vela_atomic_load_u64(i64 %add3, i64 1), !dbg !140
  %tail = alloca i64, align 8, !dbg !140
  store i64 %call4, ptr %tail, align 8, !dbg !140
    #dbg_declare(ptr %tail, !136, !DIExpression(), !141)
  %sub = sub i64 %call4, %call, !dbg !142
  %len = alloca i64, align 8, !dbg !142
  store i64 %sub, ptr %len, align 8, !dbg !142
    #dbg_declare(ptr %len, !137, !DIExpression(), !143)
  %lt = icmp slt i64 %sub, 0, !dbg !142
  %lt.i64 = zext i1 %lt to i64, !dbg !142
  %cond = trunc i64 %lt.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  ret i64 0, !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  ret i64 %sub, !dbg !145
}

define i64 @runq_is_empty(i64 %0) !dbg !146 {
entry:
  %q = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %q, align 8, !dbg !145
  %q1 = load i64, ptr %q, align 8, !dbg !151, !tbaa !6
  %add = add i64 %q1, 16, !dbg !151
  %call = call i64 @__vela_atomic_load_u64(i64 %add, i64 1), !dbg !151
  %next = alloca i64, align 8, !dbg !151
  store i64 %call, ptr %next, align 8, !dbg !151
    #dbg_declare(ptr %next, !148, !DIExpression(), !152)
  %ne = icmp ne i64 %call, 0, !dbg !151
  %ne.i64 = zext i1 %ne to i64, !dbg !151
  %cond = trunc i64 %ne.i64 to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %entry
  ret i64 0, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %q2 = load i64, ptr %q, align 8, !dbg !154, !tbaa !6
  %add3 = add i64 %q2, 0, !dbg !154
  %call4 = call i64 @__vela_atomic_load_u64(i64 %add3, i64 1), !dbg !154
  %head = alloca i64, align 8, !dbg !154
  store i64 %call4, ptr %head, align 8, !dbg !154
    #dbg_declare(ptr %head, !149, !DIExpression(), !155)
  %q5 = load i64, ptr %q, align 8, !dbg !156, !tbaa !6
  %add6 = add i64 %q5, 8, !dbg !156
  %call7 = call i64 @__vela_atomic_load_u64(i64 %add6, i64 1), !dbg !156
  %tail = alloca i64, align 8, !dbg !156
  store i64 %call7, ptr %tail, align 8, !dbg !156
    #dbg_declare(ptr %tail, !150, !DIExpression(), !157)
  %eq = icmp eq i64 %call4, %call7, !dbg !158
  %eq.i64 = zext i1 %eq to i64, !dbg !158
  ret i64 %eq.i64, !dbg !158
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/queue.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mem_load", linkageName: "mem_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 63, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "mem_store", linkageName: "mem_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = distinct !DISubprogram(name: "atomic_exchange", linkageName: "atomic_exchange", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13, !15}
!13 = !DILocalVariable(name: "old", scope: !11, file: !1, line: 74, type: !14)
!14 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!15 = !DILocalVariable(name: "ok", scope: !11, file: !1, line: 76, type: !14)
!16 = !DILocation(line: 74, column: 5, scope: !11)
!17 = !DILocation(line: 74, scope: !11)
!18 = !DILocation(line: 75, column: 5, scope: !11)
!19 = !DILocation(line: 76, column: 9, scope: !11)
!20 = !DILocation(line: 76, scope: !11)
!21 = !DILocation(line: 82, column: 5, scope: !11)
!22 = !DILocation(line: 78, column: 13, scope: !11)
!23 = !DILocation(line: 80, column: 13, scope: !11)
!24 = distinct !DISubprogram(name: "runq_new", linkageName: "runq_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "ptr", scope: !24, file: !1, line: 92, type: !14)
!27 = !DILocation(line: 92, column: 5, scope: !24)
!28 = !DILocation(line: 92, scope: !24)
!29 = !DILocation(line: 93, column: 5, scope: !24)
!30 = distinct !DISubprogram(name: "runq_push", linkageName: "runq_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !33, !34, !35, !36}
!32 = !DILocalVariable(name: "tail", scope: !30, file: !1, line: 104, type: !14)
!33 = !DILocalVariable(name: "head", scope: !30, file: !1, line: 105, type: !14)
!34 = !DILocalVariable(name: "count", scope: !30, file: !1, line: 106, type: !14)
!35 = !DILocalVariable(name: "slot_idx", scope: !30, file: !1, line: 111, type: !14)
!36 = !DILocalVariable(name: "slot_ptr", scope: !30, file: !1, line: 112, type: !14)
!37 = !DILocation(line: 104, column: 5, scope: !30)
!38 = !DILocation(line: 104, scope: !30)
!39 = !DILocation(line: 105, column: 5, scope: !30)
!40 = !DILocation(line: 105, scope: !30)
!41 = !DILocation(line: 106, column: 5, scope: !30)
!42 = !DILocation(line: 106, scope: !30)
!43 = !DILocation(line: 108, column: 9, scope: !30)
!44 = !DILocation(line: 111, column: 5, scope: !30)
!45 = !DILocation(line: 111, scope: !30)
!46 = !DILocation(line: 112, column: 5, scope: !30)
!47 = !DILocation(line: 112, scope: !30)
!48 = !DILocation(line: 116, column: 5, scope: !30)
!49 = distinct !DISubprogram(name: "runq_pop", linkageName: "runq_pop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54, !55, !56}
!51 = !DILocalVariable(name: "head", scope: !49, file: !1, line: 125, type: !14)
!52 = !DILocalVariable(name: "tail", scope: !49, file: !1, line: 126, type: !14)
!53 = !DILocalVariable(name: "slot_idx", scope: !49, file: !1, line: 130, type: !14)
!54 = !DILocalVariable(name: "slot_ptr", scope: !49, file: !1, line: 131, type: !14)
!55 = !DILocalVariable(name: "task_id", scope: !49, file: !1, line: 132, type: !14)
!56 = !DILocalVariable(name: "ok", scope: !49, file: !1, line: 134, type: !14)
!57 = !DILocation(line: 124, column: 5, scope: !49)
!58 = !DILocation(line: 125, column: 9, scope: !49)
!59 = !DILocation(line: 125, scope: !49)
!60 = !DILocation(line: 126, column: 9, scope: !49)
!61 = !DILocation(line: 126, scope: !49)
!62 = !DILocation(line: 145, column: 5, scope: !49)
!63 = !DILocation(line: 128, column: 13, scope: !49)
!64 = !DILocation(line: 130, column: 9, scope: !49)
!65 = !DILocation(line: 130, scope: !49)
!66 = !DILocation(line: 131, column: 9, scope: !49)
!67 = !DILocation(line: 131, scope: !49)
!68 = !DILocation(line: 132, column: 9, scope: !49)
!69 = !DILocation(line: 132, scope: !49)
!70 = !DILocation(line: 134, column: 9, scope: !49)
!71 = !DILocation(line: 134, scope: !49)
!72 = !DILocation(line: 142, column: 13, scope: !49)
!73 = distinct !DISubprogram(name: "runq_set_next", linkageName: "runq_set_next", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 155, column: 5, scope: !73)
!75 = distinct !DISubprogram(name: "runq_get_next", linkageName: "runq_get_next", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = !DILocation(line: 161, column: 5, scope: !75)
!77 = distinct !DISubprogram(name: "runq_steal_half", linkageName: "runq_steal_half", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93}
!79 = !DILocalVariable(name: "v_head", scope: !77, file: !1, line: 173, type: !14)
!80 = !DILocalVariable(name: "v_tail", scope: !77, file: !1, line: 174, type: !14)
!81 = !DILocalVariable(name: "available", scope: !77, file: !1, line: 175, type: !14)
!82 = !DILocalVariable(name: "n", scope: !77, file: !1, line: 180, type: !14)
!83 = !DILocalVariable(name: "t_tail", scope: !77, file: !1, line: 188, type: !14)
!84 = !DILocalVariable(name: "t_head", scope: !77, file: !1, line: 189, type: !14)
!85 = !DILocalVariable(name: "t_space", scope: !77, file: !1, line: 190, type: !14)
!86 = !DILocalVariable(name: "i", scope: !77, file: !1, line: 198, type: !14)
!87 = !DILocalVariable(name: "src_idx", scope: !77, file: !1, line: 200, type: !14)
!88 = !DILocalVariable(name: "src_ptr", scope: !77, file: !1, line: 201, type: !14)
!89 = !DILocalVariable(name: "task_id", scope: !77, file: !1, line: 202, type: !14)
!90 = !DILocalVariable(name: "dst_idx", scope: !77, file: !1, line: 203, type: !14)
!91 = !DILocalVariable(name: "dst_ptr", scope: !77, file: !1, line: 204, type: !14)
!92 = !DILocalVariable(name: "new_v_head", scope: !77, file: !1, line: 209, type: !14)
!93 = !DILocalVariable(name: "cas_ok", scope: !77, file: !1, line: 210, type: !14)
!94 = !DILocation(line: 173, column: 5, scope: !77)
!95 = !DILocation(line: 173, scope: !77)
!96 = !DILocation(line: 174, column: 5, scope: !77)
!97 = !DILocation(line: 174, scope: !77)
!98 = !DILocation(line: 175, column: 5, scope: !77)
!99 = !DILocation(line: 175, scope: !77)
!100 = !DILocation(line: 177, column: 9, scope: !77)
!101 = !DILocation(line: 180, column: 5, scope: !77)
!102 = !DILocation(line: 180, scope: !77)
!103 = !DILocation(line: 182, column: 11, scope: !77)
!104 = !DILocation(line: 185, column: 11, scope: !77)
!105 = !DILocation(line: 188, column: 5, scope: !77)
!106 = !DILocation(line: 188, scope: !77)
!107 = !DILocation(line: 189, column: 5, scope: !77)
!108 = !DILocation(line: 189, scope: !77)
!109 = !DILocation(line: 190, column: 5, scope: !77)
!110 = !DILocation(line: 190, scope: !77)
!111 = !DILocation(line: 192, column: 11, scope: !77)
!112 = !DILocation(line: 195, column: 9, scope: !77)
!113 = !DILocation(line: 198, column: 5, scope: !77)
!114 = !DILocation(line: 198, scope: !77)
!115 = !DILocation(line: 199, column: 5, scope: !77)
!116 = !DILocation(line: 200, column: 9, scope: !77)
!117 = !DILocation(line: 200, scope: !77)
!118 = !DILocation(line: 201, column: 9, scope: !77)
!119 = !DILocation(line: 201, scope: !77)
!120 = !DILocation(line: 202, column: 9, scope: !77)
!121 = !DILocation(line: 202, scope: !77)
!122 = !DILocation(line: 203, column: 9, scope: !77)
!123 = !DILocation(line: 203, scope: !77)
!124 = !DILocation(line: 204, column: 9, scope: !77)
!125 = !DILocation(line: 204, scope: !77)
!126 = !DILocation(line: 206, column: 11, scope: !77)
!127 = !DILocation(line: 209, column: 5, scope: !77)
!128 = !DILocation(line: 209, scope: !77)
!129 = !DILocation(line: 210, column: 5, scope: !77)
!130 = !DILocation(line: 210, scope: !77)
!131 = !DILocation(line: 218, column: 9, scope: !77)
!132 = !DILocation(line: 222, column: 5, scope: !77)
!133 = distinct !DISubprogram(name: "runq_len", linkageName: "runq_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136, !137}
!135 = !DILocalVariable(name: "head", scope: !133, file: !1, line: 232, type: !14)
!136 = !DILocalVariable(name: "tail", scope: !133, file: !1, line: 233, type: !14)
!137 = !DILocalVariable(name: "len", scope: !133, file: !1, line: 234, type: !14)
!138 = !DILocation(line: 232, column: 5, scope: !133)
!139 = !DILocation(line: 232, scope: !133)
!140 = !DILocation(line: 233, column: 5, scope: !133)
!141 = !DILocation(line: 233, scope: !133)
!142 = !DILocation(line: 234, column: 5, scope: !133)
!143 = !DILocation(line: 234, scope: !133)
!144 = !DILocation(line: 236, column: 9, scope: !133)
!145 = !DILocation(line: 238, column: 5, scope: !133)
!146 = distinct !DISubprogram(name: "runq_is_empty", linkageName: "runq_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149, !150}
!148 = !DILocalVariable(name: "next", scope: !146, file: !1, line: 243, type: !14)
!149 = !DILocalVariable(name: "head", scope: !146, file: !1, line: 247, type: !14)
!150 = !DILocalVariable(name: "tail", scope: !146, file: !1, line: 248, type: !14)
!151 = !DILocation(line: 243, column: 5, scope: !146)
!152 = !DILocation(line: 243, scope: !146)
!153 = !DILocation(line: 245, column: 9, scope: !146)
!154 = !DILocation(line: 247, column: 5, scope: !146)
!155 = !DILocation(line: 247, scope: !146)
!156 = !DILocation(line: 248, column: 5, scope: !146)
!157 = !DILocation(line: 248, scope: !146)
!158 = !DILocation(line: 249, column: 5, scope: !146)
