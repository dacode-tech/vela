; ModuleID = 'bootstrap/stage2/src/runtime/async/task.vl'
source_filename = "bootstrap/stage2/src/runtime/async/task.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TASK_ID_NONE = constant i64 0
@WAKE_FN_NONE = constant i64 0
@MOCK_POLL_READY = constant i64 1
@MOCK_POLL_PENDING = constant i64 2
@MOCK_POLL_COUNTDOWN = constant i64 3
@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Pending\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Ready(\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Pending\00" }>
@.vstr.4 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Waker(null)\00" }>
@.vstr.5 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Waker(task_id=\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Created\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Running\00" }>
@.vstr.9 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Suspended\00" }>
@.vstr.10 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Completed\00" }>
@.vstr.11 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Cancelled\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Task(id=\00" }>
@.vstr.13 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", state=\00" }>
@.vstr.14 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", result=\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.16 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Poll(task=\00" }>
@.vstr.17 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", result=\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @ReadyPollResult.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ReadyPollResult.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PollResult.Ready() {
entry:
  ret i64 0
}

define i64 @PollResult.Pending() {
entry:
  ret i64 1
}

define i64 @poll_result_ready(i64 %0) !dbg !2 {
entry:
  %value = alloca i64, align 8
  store i64 %0, ptr %value, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %value1 = load i64, ptr %value, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %value1, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %shl = shl i64 %struct.i64, 8, !dbg !5
  %enum = or i64 %shl, 0, !dbg !5
  ret i64 %enum, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @poll_result_pending() !dbg !10 {
entry:
  ret i64 1, !dbg !11
}

define i64 @poll_result_is_ready(i64 %0) !dbg !12 {
entry:
  %result = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %result, align 8, !dbg !11
  %result1 = load i64, ptr %result, align 8, !dbg !11, !tbaa !6
  %eq = icmp eq i64 %result1, 1, !dbg !11
  %eq.i64 = zext i1 %eq to i64, !dbg !11
  %cond = trunc i64 %eq.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  ret i64 0, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %result2 = load i64, ptr %result, align 8, !dbg !13, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %tag = and i64 %result2, 255, !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !14
  ret i64 %match.val, !dbg !14

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %result2, 8, !dbg !13
  ret i64 1, !dbg !15

match.next:                                       ; preds = %merge
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !15
  br i1 %match.cmp4, label %match.arm3, label %match.end, !dbg !15

match.arm3:                                       ; preds = %match.next
  ret i64 0, !dbg !14
}

define i64 @poll_result_is_pending(i64 %0) !dbg !16 {
entry:
  %result = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %result, align 8, !dbg !14
  %result1 = load i64, ptr %result, align 8, !dbg !14, !tbaa !6
  %eq = icmp eq i64 %result1, 1, !dbg !14
  %eq.i64 = zext i1 %eq to i64, !dbg !14
  %cond = trunc i64 %eq.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret i64 1, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %result2 = load i64, ptr %result, align 8, !dbg !17, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %tag = and i64 %result2, 255, !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !18
  ret i64 %match.val, !dbg !18

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %result2, 8, !dbg !17
  ret i64 0, !dbg !19

match.next:                                       ; preds = %merge
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !19
  br i1 %match.cmp4, label %match.arm3, label %match.end, !dbg !19

match.arm3:                                       ; preds = %match.next
  ret i64 1, !dbg !18
}

define i64 @poll_result_value(i64 %0) !dbg !20 {
entry:
  %result = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %result, align 8, !dbg !18
  %result1 = load i64, ptr %result, align 8, !dbg !18, !tbaa !6
  %eq = icmp eq i64 %result1, 1, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  %cond = trunc i64 %eq.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 0, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %result2 = load i64, ptr %result, align 8, !dbg !21, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %result2, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !22
  ret i64 %match.val, !dbg !22

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %result2, 8, !dbg !21
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !23
  %value = load i64, ptr %field, align 8, !dbg !23
  ret i64 %value, !dbg !23

match.next:                                       ; preds = %merge
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !23
  br i1 %match.cmp4, label %match.arm3, label %match.end, !dbg !23

match.arm3:                                       ; preds = %match.next
  ret i64 0, !dbg !22
}

define i64 @poll_result_name(i64 %0) !dbg !24 {
entry:
  %result = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %result, align 8, !dbg !22
  %result1 = load i64, ptr %result, align 8, !dbg !22, !tbaa !6
  %eq = icmp eq i64 %result1, 1, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %result2 = load i64, ptr %result, align 8, !dbg !28, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !28
  store i64 0, ptr %match.res, align 8, !dbg !28
  %tag = and i64 %result2, 255, !dbg !28
  %match.cmp = icmp eq i64 %tag, 0, !dbg !28
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !28

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !29
  ret i64 %match.val, !dbg !29

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %result2, 8, !dbg !28
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  %value = load i64, ptr %field, align 8, !dbg !30
  %value3 = alloca i64, align 8, !dbg !30
  store i64 %value, ptr %value3, align 8, !dbg !30
    #dbg_declare(ptr %value3, !26, !DIExpression(), !31)
  %istr = call i64 @__vela_i64_to_string(i64 %value), !dbg !32
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %istr), !dbg !32
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !32
  ret i64 %concat4, !dbg !32

match.next:                                       ; preds = %merge
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !32
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !32

match.arm5:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !29
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @Waker.__field_get_task_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !29
  %task_id = load i64, ptr %f.ptr, align 8, !dbg !29
  ret i64 %task_id, !dbg !29
}

define i64 @Waker.__field_set_task_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !29
  store i64 %1, ptr %f.ptr, align 8, !dbg !29
  ret i64 0, !dbg !29
}

define i64 @Waker.__field_get_executor_ptr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !29
  %executor_ptr = load i64, ptr %f.ptr, align 8, !dbg !29
  ret i64 %executor_ptr, !dbg !29
}

define i64 @Waker.__field_set_executor_ptr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !29
  store i64 %1, ptr %f.ptr, align 8, !dbg !29
  ret i64 0, !dbg !29
}

define i64 @Waker.__field_get_wake_fn(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !29
  %wake_fn = load i64, ptr %f.ptr, align 8, !dbg !29
  ret i64 %wake_fn, !dbg !29
}

define i64 @Waker.__field_set_wake_fn(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !29
  store i64 %1, ptr %f.ptr, align 8, !dbg !29
  ret i64 0, !dbg !29
}

define i64 @new_waker(i64 %0, i64 %1, i64 %2) !dbg !33 {
entry:
  %task_id = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %task_id, align 8, !dbg !29
  %executor_ptr = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %executor_ptr, align 8, !dbg !29
  %wake_fn = alloca i64, align 8, !dbg !29
  store i64 %2, ptr %wake_fn, align 8, !dbg !29
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %task_id1 = load i64, ptr %task_id, align 8, !dbg !34, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 %task_id1, ptr %field, align 8, !dbg !34
  %executor_ptr2 = load i64, ptr %executor_ptr, align 8, !dbg !34, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 %executor_ptr2, ptr %field3, align 8, !dbg !34
  %wake_fn4 = load i64, ptr %wake_fn, align 8, !dbg !34, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 %wake_fn4, ptr %field5, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  ret i64 %struct.i64, !dbg !34
}

define i64 @null_waker() !dbg !35 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 0, ptr %field, align 8, !dbg !36
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 0, ptr %field1, align 8, !dbg !36
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !36
  store i64 0, ptr %field2, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  ret i64 %struct.i64, !dbg !36
}

define i64 @waker_is_null(i64 %0) !dbg !37 {
entry:
  %waker = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %waker, align 8, !dbg !36
  %waker1 = load i64, ptr %waker, align 8, !dbg !38, !tbaa !6
  %s.ptr = inttoptr i64 %waker1 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !38
  %wake_fn = load i64, ptr %field, align 8, !dbg !38
  %eq = icmp eq i64 %wake_fn, 0, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  ret i64 %eq.i64, !dbg !38
}

define i64 @wake(i64 %0) !dbg !39 {
entry:
  %waker = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %waker, align 8, !dbg !38
  %waker1 = load i64, ptr %waker, align 8, !dbg !38, !tbaa !6
  %s.ptr = inttoptr i64 %waker1 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !38
  %wake_fn = load i64, ptr %field, align 8, !dbg !38
  %eq = icmp eq i64 %wake_fn, 0, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 0, !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  ret i64 0, !dbg !41
}

define i64 @waker_task_id(i64 %0) !dbg !42 {
entry:
  %waker = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %waker, align 8, !dbg !41
  %waker1 = load i64, ptr %waker, align 8, !dbg !43, !tbaa !6
  %s.ptr = inttoptr i64 %waker1 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !43
  %task_id = load i64, ptr %field, align 8, !dbg !43
  ret i64 %task_id, !dbg !43
}

define i64 @waker_summary(i64 %0) !dbg !44 {
entry:
  %waker = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %waker, align 8, !dbg !43
  %waker1 = load i64, ptr %waker, align 8, !dbg !43, !tbaa !6
  %s.ptr = inttoptr i64 %waker1 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !43
  %wake_fn = load i64, ptr %field, align 8, !dbg !43
  %eq = icmp eq i64 %wake_fn, 0, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %waker2 = load i64, ptr %waker, align 8, !dbg !48, !tbaa !6
  %s.ptr3 = inttoptr i64 %waker2 to ptr, !dbg !48
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !48
  %task_id = load i64, ptr %field4, align 8, !dbg !48
  %task_id5 = alloca i64, align 8, !dbg !48
  store i64 %task_id, ptr %task_id5, align 8, !dbg !48
    #dbg_declare(ptr %task_id5, !46, !DIExpression(), !49)
  %istr = call i64 @__vela_i64_to_string(i64 %task_id), !dbg !50
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr), !dbg !50
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !50
  ret i64 %concat6, !dbg !50
}

define i64 @TaskState.Created() {
entry:
  ret i64 0, !dbg !50
}

define i64 @TaskState.Running() {
entry:
  ret i64 1, !dbg !50
}

define i64 @TaskState.Suspended() {
entry:
  ret i64 2, !dbg !50
}

define i64 @TaskState.Completed() {
entry:
  ret i64 3, !dbg !50
}

define i64 @TaskState.Cancelled() {
entry:
  ret i64 4, !dbg !50
}

define i64 @task_state_name(i64 %0) !dbg !51 {
entry:
  %state = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %state, align 8, !dbg !50
  %state1 = load i64, ptr %state, align 8, !dbg !50, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !50
  store i64 0, ptr %match.res, align 8, !dbg !50
  %tag = and i64 %state1, 255, !dbg !50
  %match.cmp = icmp eq i64 %tag, 0, !dbg !50
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !50

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !52
  ret i64 %match.val, !dbg !52

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !53

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !53
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !53

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !54

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !54
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !54

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !55

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !55
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !55

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !56

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !56
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !56

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !52
}

define i64 @task_state_is_terminal(i64 %0) !dbg !57 {
entry:
  %state = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %state, align 8, !dbg !52
  %state1 = load i64, ptr %state, align 8, !dbg !52, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !52
  store i64 0, ptr %match.res, align 8, !dbg !52
  %tag = and i64 %state1, 255, !dbg !52
  %match.cmp = icmp eq i64 %tag, 3, !dbg !52
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !52

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !58
  ret i64 %match.val, !dbg !58

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !59

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !59
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !59

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !60

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !60

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !58
}

define i64 @is_valid_task_transition(i64 %0, i64 %1) !dbg !61 {
entry:
  %from = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %from, align 8, !dbg !58
  %to = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %to, align 8, !dbg !58
  %from1 = load i64, ptr %from, align 8, !dbg !58, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !58
  store i64 0, ptr %match.res, align 8, !dbg !58
  %tag = and i64 %from1, 255, !dbg !58
  %match.cmp = icmp eq i64 %tag, 0, !dbg !58
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !58

match.end:                                        ; preds = %match.next51, %match.end37, %match.end19, %match.end5
  %match.val54 = load i64, ptr %match.res, align 8, !dbg !62
  ret i64 %match.val54, !dbg !62

match.arm:                                        ; preds = %entry
  %to2 = load i64, ptr %to, align 8, !dbg !58, !tbaa !6
  %match.res3 = alloca i64, align 8, !dbg !58
  store i64 0, ptr %match.res3, align 8, !dbg !58
  %tag4 = and i64 %to2, 255, !dbg !58
  %match.cmp7 = icmp eq i64 %tag4, 1, !dbg !58
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !58

match.next:                                       ; preds = %entry
  %match.cmp14 = icmp eq i64 %tag, 1, !dbg !63
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !63

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !63
  store i64 %match.val, ptr %match.res, align 8, !dbg !63
  br label %match.end, !dbg !63

match.arm6:                                       ; preds = %match.arm
  ret i64 1, !dbg !64

match.next8:                                      ; preds = %match.arm
  %match.cmp10 = icmp eq i64 %tag4, 4, !dbg !64
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !64

match.arm9:                                       ; preds = %match.next8
  ret i64 1, !dbg !65

match.next11:                                     ; preds = %match.next8
  br label %match.arm12, !dbg !65

match.arm12:                                      ; preds = %match.next11
  ret i64 0, !dbg !63

match.arm13:                                      ; preds = %match.next
  %to16 = load i64, ptr %to, align 8, !dbg !63, !tbaa !6
  %match.res17 = alloca i64, align 8, !dbg !63
  store i64 0, ptr %match.res17, align 8, !dbg !63
  %tag18 = and i64 %to16, 255, !dbg !63
  %match.cmp21 = icmp eq i64 %tag18, 2, !dbg !63
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !63

match.next15:                                     ; preds = %match.next
  %match.cmp32 = icmp eq i64 %tag, 2, !dbg !66
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !66

match.end19:                                      ; No predecessors!
  %match.val30 = load i64, ptr %match.res17, align 8, !dbg !66
  store i64 %match.val30, ptr %match.res, align 8, !dbg !66
  br label %match.end, !dbg !66

match.arm20:                                      ; preds = %match.arm13
  ret i64 1, !dbg !67

match.next22:                                     ; preds = %match.arm13
  %match.cmp24 = icmp eq i64 %tag18, 3, !dbg !67
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !67

match.arm23:                                      ; preds = %match.next22
  ret i64 1, !dbg !68

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag18, 4, !dbg !68
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !68

match.arm26:                                      ; preds = %match.next25
  ret i64 1, !dbg !69

match.next28:                                     ; preds = %match.next25
  br label %match.arm29, !dbg !69

match.arm29:                                      ; preds = %match.next28
  ret i64 0, !dbg !66

match.arm31:                                      ; preds = %match.next15
  %to34 = load i64, ptr %to, align 8, !dbg !66, !tbaa !6
  %match.res35 = alloca i64, align 8, !dbg !66
  store i64 0, ptr %match.res35, align 8, !dbg !66
  %tag36 = and i64 %to34, 255, !dbg !66
  %match.cmp39 = icmp eq i64 %tag36, 1, !dbg !66
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !66

match.next33:                                     ; preds = %match.next15
  %match.cmp50 = icmp eq i64 %tag, 3, !dbg !70
  br i1 %match.cmp50, label %match.arm49, label %match.next51, !dbg !70

match.end37:                                      ; No predecessors!
  %match.val48 = load i64, ptr %match.res35, align 8, !dbg !70
  store i64 %match.val48, ptr %match.res, align 8, !dbg !70
  br label %match.end, !dbg !70

match.arm38:                                      ; preds = %match.arm31
  ret i64 1, !dbg !71

match.next40:                                     ; preds = %match.arm31
  %match.cmp42 = icmp eq i64 %tag36, 3, !dbg !71
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !71

match.arm41:                                      ; preds = %match.next40
  ret i64 1, !dbg !72

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag36, 4, !dbg !72
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !72

match.arm44:                                      ; preds = %match.next43
  ret i64 1, !dbg !73

match.next46:                                     ; preds = %match.next43
  br label %match.arm47, !dbg !73

match.arm47:                                      ; preds = %match.next46
  ret i64 0, !dbg !70

match.arm49:                                      ; preds = %match.next33
  ret i64 0, !dbg !74

match.next51:                                     ; preds = %match.next33
  %match.cmp53 = icmp eq i64 %tag, 4, !dbg !74
  br i1 %match.cmp53, label %match.arm52, label %match.end, !dbg !74

match.arm52:                                      ; preds = %match.next51
  ret i64 0, !dbg !62
}

define i64 @Task.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !62
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  %id = load i64, ptr %f.ptr, align 8, !dbg !62
  ret i64 %id, !dbg !62
}

define i64 @Task.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !62
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  store i64 %1, ptr %f.ptr, align 8, !dbg !62
  ret i64 0, !dbg !62
}

define i64 @Task.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !62
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !62
  %state = load i64, ptr %f.ptr, align 8, !dbg !62
  ret i64 %state, !dbg !62
}

define i64 @Task.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !62
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !62
  store i64 %1, ptr %f.ptr, align 8, !dbg !62
  ret i64 0, !dbg !62
}

define i64 @Task.__field_get_poll_fn(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !62
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !62
  %poll_fn = load i64, ptr %f.ptr, align 8, !dbg !62
  ret i64 %poll_fn, !dbg !62
}

define i64 @Task.__field_set_poll_fn(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !62
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !62
  store i64 %1, ptr %f.ptr, align 8, !dbg !62
  ret i64 0, !dbg !62
}

define i64 @Task.__field_get_task_data(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !62
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !62
  %task_data = load i64, ptr %f.ptr, align 8, !dbg !62
  ret i64 %task_data, !dbg !62
}

define i64 @Task.__field_set_task_data(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !62
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !62
  store i64 %1, ptr %f.ptr, align 8, !dbg !62
  ret i64 0, !dbg !62
}

define i64 @Task.__field_get_result(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !62
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !62
  %result = load i64, ptr %f.ptr, align 8, !dbg !62
  ret i64 %result, !dbg !62
}

define i64 @Task.__field_set_result(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !62
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !62
  store i64 %1, ptr %f.ptr, align 8, !dbg !62
  ret i64 0, !dbg !62
}

define i64 @new_task(i64 %0, i64 %1, i64 %2) !dbg !75 {
entry:
  %id = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %id, align 8, !dbg !62
  %poll_fn = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %poll_fn, align 8, !dbg !62
  %task_data = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %task_data, align 8, !dbg !62
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %id1 = load i64, ptr %id, align 8, !dbg !76, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !76
  store i64 %id1, ptr %field, align 8, !dbg !76
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !76
  store i64 0, ptr %field2, align 8, !dbg !76
  %poll_fn3 = load i64, ptr %poll_fn, align 8, !dbg !76, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !76
  store i64 %poll_fn3, ptr %field4, align 8, !dbg !76
  %task_data5 = load i64, ptr %task_data, align 8, !dbg !76, !tbaa !6
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !76
  store i64 %task_data5, ptr %field6, align 8, !dbg !76
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !76
  store i64 0, ptr %field7, align 8, !dbg !76
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !76
  ret i64 %struct.i64, !dbg !76
}

define i64 @task_is_complete(i64 %0) !dbg !77 {
entry:
  %task = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %task, align 8, !dbg !76
  %task1 = load i64, ptr %task, align 8, !dbg !76, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !76
  %state = load i64, ptr %field, align 8, !dbg !76
  %match.res = alloca i64, align 8, !dbg !76
  store i64 0, ptr %match.res, align 8, !dbg !76
  %tag = and i64 %state, 255, !dbg !76
  %match.cmp = icmp eq i64 %tag, 3, !dbg !76
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !76

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !78
  ret i64 %match.val, !dbg !78

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !79

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !79

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !78
}

define i64 @task_is_cancelled(i64 %0) !dbg !80 {
entry:
  %task = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %task, align 8, !dbg !78
  %task1 = load i64, ptr %task, align 8, !dbg !78, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !78
  %state = load i64, ptr %field, align 8, !dbg !78
  %match.res = alloca i64, align 8, !dbg !78
  store i64 0, ptr %match.res, align 8, !dbg !78
  %tag = and i64 %state, 255, !dbg !78
  %match.cmp = icmp eq i64 %tag, 4, !dbg !78
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !78

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !81
  ret i64 %match.val, !dbg !81

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !82

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !82

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !81
}

define i64 @task_is_running(i64 %0) !dbg !83 {
entry:
  %task = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %task, align 8, !dbg !81
  %task1 = load i64, ptr %task, align 8, !dbg !81, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !81
  %state = load i64, ptr %field, align 8, !dbg !81
  %match.res = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res, align 8, !dbg !81
  %tag = and i64 %state, 255, !dbg !81
  %match.cmp = icmp eq i64 %tag, 1, !dbg !81
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !81

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !84
  ret i64 %match.val, !dbg !84

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !85

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !85

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !84
}

define i64 @task_is_suspended(i64 %0) !dbg !86 {
entry:
  %task = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %task, align 8, !dbg !84
  %task1 = load i64, ptr %task, align 8, !dbg !84, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !84
  %state = load i64, ptr %field, align 8, !dbg !84
  %match.res = alloca i64, align 8, !dbg !84
  store i64 0, ptr %match.res, align 8, !dbg !84
  %tag = and i64 %state, 255, !dbg !84
  %match.cmp = icmp eq i64 %tag, 2, !dbg !84
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !84

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !87
  ret i64 %match.val, !dbg !87

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !88

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !88

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !87
}

define i64 @task_is_pending(i64 %0) !dbg !89 {
entry:
  %task = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %task, align 8, !dbg !87
  %task1 = load i64, ptr %task, align 8, !dbg !87, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !87
  %state = load i64, ptr %field, align 8, !dbg !87
  %match.res = alloca i64, align 8, !dbg !87
  store i64 0, ptr %match.res, align 8, !dbg !87
  %tag = and i64 %state, 255, !dbg !87
  %match.cmp = icmp eq i64 %tag, 3, !dbg !87
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !87

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !90
  ret i64 %match.val, !dbg !90

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !91

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !91
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !91

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !92

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !92

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !90
}

define i64 @task_set_state(i64 %0, i64 %1) !dbg !93 {
entry:
  %task = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %task, align 8, !dbg !90
  %state = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %state, align 8, !dbg !90
  %state1 = load i64, ptr %state, align 8, !dbg !94, !tbaa !6
  %task2 = load i64, ptr %task, align 8, !dbg !94, !tbaa !6
  %s.ptr = inttoptr i64 %task2 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !94
  store i64 %state1, ptr %field, align 8, !dbg !94
  ret i64 %state1, !dbg !94
}

define i64 @task_cancel(i64 %0) !dbg !95 {
entry:
  %task = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %task, align 8, !dbg !94
  %task1 = load i64, ptr %task, align 8, !dbg !96, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !96
  store i64 4, ptr %field, align 8, !dbg !96
  ret i64 4, !dbg !96
}

define i64 @task_set_result(i64 %0, i64 %1) !dbg !97 {
entry:
  %task = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %task, align 8, !dbg !96
  %value = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %value, align 8, !dbg !96
  %value1 = load i64, ptr %value, align 8, !dbg !98, !tbaa !6
  %task2 = load i64, ptr %task, align 8, !dbg !98, !tbaa !6
  %s.ptr = inttoptr i64 %task2 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !98
  store i64 %value1, ptr %field, align 8, !dbg !98
  %task3 = load i64, ptr %task, align 8, !dbg !99, !tbaa !6
  %s.ptr4 = inttoptr i64 %task3 to ptr, !dbg !99
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !99
  store i64 3, ptr %field5, align 8, !dbg !99
  ret i64 3, !dbg !99
}

define i64 @task_get_result(i64 %0) !dbg !100 {
entry:
  %task = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %task, align 8, !dbg !99
  %task1 = load i64, ptr %task, align 8, !dbg !101, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !101
  %result = load i64, ptr %field, align 8, !dbg !101
  ret i64 %result, !dbg !101
}

define i64 @task_id(i64 %0) !dbg !102 {
entry:
  %task = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %task, align 8, !dbg !101
  %task1 = load i64, ptr %task, align 8, !dbg !103, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !103
  %id = load i64, ptr %field, align 8, !dbg !103
  ret i64 %id, !dbg !103
}

define i64 @task_state(i64 %0) !dbg !104 {
entry:
  %task = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %task, align 8, !dbg !103
  %task1 = load i64, ptr %task, align 8, !dbg !105, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !105
  %state = load i64, ptr %field, align 8, !dbg !105
  ret i64 %state, !dbg !105
}

define i64 @mock_poll(i64 %0, i64 %1) !dbg !106 {
entry:
  %task = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %task, align 8, !dbg !105
  %waker = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %waker, align 8, !dbg !105
  %task1 = load i64, ptr %task, align 8, !dbg !105, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !105
  %poll_fn = load i64, ptr %field, align 8, !dbg !105
  %eq = icmp eq i64 %poll_fn, 1, !dbg !105
  %eq.i64 = zext i1 %eq to i64, !dbg !105
  %cond = trunc i64 %eq.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  %task2 = load i64, ptr %task, align 8, !dbg !107, !tbaa !6
  %s.ptr3 = inttoptr i64 %task2 to ptr, !dbg !107
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !107
  %task_data = load i64, ptr %field4, align 8, !dbg !107
  %call = call i64 @poll_result_ready(i64 %task_data), !dbg !107
  ret i64 %call, !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %task5 = load i64, ptr %task, align 8, !dbg !107, !tbaa !6
  %s.ptr6 = inttoptr i64 %task5 to ptr, !dbg !107
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !107
  %poll_fn8 = load i64, ptr %field7, align 8, !dbg !107
  %eq9 = icmp eq i64 %poll_fn8, 2, !dbg !107
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !107
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !107
  br i1 %cond11, label %then12, label %else13, !dbg !107

then12:                                           ; preds = %merge
  %call15 = call i64 @poll_result_pending(), !dbg !108
  ret i64 %call15, !dbg !108

else13:                                           ; preds = %merge
  br label %merge14, !dbg !108

merge14:                                          ; preds = %else13
  %task16 = load i64, ptr %task, align 8, !dbg !108, !tbaa !6
  %s.ptr17 = inttoptr i64 %task16 to ptr, !dbg !108
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !108
  %poll_fn19 = load i64, ptr %field18, align 8, !dbg !108
  %eq20 = icmp eq i64 %poll_fn19, 3, !dbg !108
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !108
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !108
  br i1 %cond22, label %then23, label %else24, !dbg !108

then23:                                           ; preds = %merge14
  %task26 = load i64, ptr %task, align 8, !dbg !108, !tbaa !6
  %s.ptr27 = inttoptr i64 %task26 to ptr, !dbg !108
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !108
  %task_data29 = load i64, ptr %field28, align 8, !dbg !108
  %eq30 = icmp eq i64 %task_data29, 0, !dbg !108
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !108
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !108
  br i1 %cond32, label %then33, label %else34, !dbg !108

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !109

merge25:                                          ; preds = %else24
  %call45 = call i64 @poll_result_pending(), !dbg !110
  ret i64 %call45, !dbg !110

then33:                                           ; preds = %then23
  %call36 = call i64 @poll_result_ready(i64 0), !dbg !111
  ret i64 %call36, !dbg !111

else34:                                           ; preds = %then23
  br label %merge35, !dbg !111

merge35:                                          ; preds = %else34
  %task37 = load i64, ptr %task, align 8, !dbg !112, !tbaa !6
  %s.ptr38 = inttoptr i64 %task37 to ptr, !dbg !112
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !112
  %task_data40 = load i64, ptr %field39, align 8, !dbg !112
  %sub = sub i64 %task_data40, 1, !dbg !112
  %task41 = load i64, ptr %task, align 8, !dbg !112, !tbaa !6
  %s.ptr42 = inttoptr i64 %task41 to ptr, !dbg !112
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !112
  store i64 %sub, ptr %field43, align 8, !dbg !112
  %call44 = call i64 @poll_result_pending(), !dbg !109
  ret i64 %call44, !dbg !109
}

define i64 @task_summary(i64 %0) !dbg !113 {
entry:
  %task = alloca i64, align 8, !dbg !110
  store i64 %0, ptr %task, align 8, !dbg !110
  %task1 = load i64, ptr %task, align 8, !dbg !118, !tbaa !6
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !118
  %state = load i64, ptr %field, align 8, !dbg !118
  %call = call i64 @task_state_name(i64 %state), !dbg !118
  %sname = alloca i64, align 8, !dbg !118
  store i64 %call, ptr %sname, align 8, !dbg !118
    #dbg_declare(ptr %sname, !115, !DIExpression(), !119)
  %task2 = load i64, ptr %task, align 8, !dbg !120, !tbaa !6
  %s.ptr3 = inttoptr i64 %task2 to ptr, !dbg !120
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !120
  %id = load i64, ptr %field4, align 8, !dbg !120
  %id5 = alloca i64, align 8, !dbg !120
  store i64 %id, ptr %id5, align 8, !dbg !120
    #dbg_declare(ptr %id5, !116, !DIExpression(), !121)
  %task6 = load i64, ptr %task, align 8, !dbg !122, !tbaa !6
  %s.ptr7 = inttoptr i64 %task6 to ptr, !dbg !122
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !122
  %result = load i64, ptr %field8, align 8, !dbg !122
  %result9 = alloca i64, align 8, !dbg !122
  store i64 %result, ptr %result9, align 8, !dbg !122
    #dbg_declare(ptr %result9, !117, !DIExpression(), !123)
  %istr = call i64 @__vela_i64_to_string(i64 %id), !dbg !124
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %istr), !dbg !124
  %concat10 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !124
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 %call), !dbg !124
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !124
  %istr13 = call i64 @__vela_i64_to_string(i64 %result), !dbg !124
  %concat14 = call i64 @__vela_string_concat(i64 %concat12, i64 %istr13), !dbg !124
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !124
  ret i64 %concat15, !dbg !124
}

define i64 @poll_result_summary(i64 %0, i64 %1) !dbg !125 {
entry:
  %task_id = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %task_id, align 8, !dbg !124
  %result = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %result, align 8, !dbg !124
  %result1 = load i64, ptr %result, align 8, !dbg !128, !tbaa !6
  %call = call i64 @poll_result_name(i64 %result1), !dbg !128
  %rname = alloca i64, align 8, !dbg !128
  store i64 %call, ptr %rname, align 8, !dbg !128
    #dbg_declare(ptr %rname, !127, !DIExpression(), !129)
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !130, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %task_id2), !dbg !130
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %istr), !dbg !130
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !130
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 %call), !dbg !130
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !130
  ret i64 %concat5, !dbg !130
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/task.vl", directory: ".")
!2 = distinct !DISubprogram(name: "poll_result_ready", linkageName: "poll_result_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 64, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "poll_result_pending", linkageName: "poll_result_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 69, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "poll_result_is_ready", linkageName: "poll_result_is_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 75, column: 9, scope: !12)
!14 = !DILocation(line: 79, column: 33, scope: !12)
!15 = !DILocation(line: 78, column: 34, scope: !12)
!16 = distinct !DISubprogram(name: "poll_result_is_pending", linkageName: "poll_result_is_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 86, column: 9, scope: !16)
!18 = !DILocation(line: 90, column: 33, scope: !16)
!19 = !DILocation(line: 89, column: 34, scope: !16)
!20 = distinct !DISubprogram(name: "poll_result_value", linkageName: "poll_result_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 99, column: 9, scope: !20)
!22 = !DILocation(line: 103, column: 33, scope: !20)
!23 = !DILocation(line: 102, column: 34, scope: !20)
!24 = distinct !DISubprogram(name: "poll_result_name", linkageName: "poll_result_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "value", scope: !24, file: !1, line: 114, type: !27)
!27 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!28 = !DILocation(line: 110, column: 9, scope: !24)
!29 = !DILocation(line: 117, column: 33, scope: !24)
!30 = !DILocation(line: 114, column: 13, scope: !24)
!31 = !DILocation(line: 114, scope: !24)
!32 = !DILocation(line: 115, column: 13, scope: !24)
!33 = distinct !DISubprogram(name: "new_waker", linkageName: "new_waker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 144, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "null_waker", linkageName: "null_waker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 154, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "waker_is_null", linkageName: "waker_is_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 163, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "wake", linkageName: "wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 172, column: 9, scope: !39)
!41 = !DILocation(line: 177, column: 5, scope: !39)
!42 = distinct !DISubprogram(name: "waker_task_id", linkageName: "waker_task_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 182, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "waker_summary", linkageName: "waker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "task_id", scope: !44, file: !1, line: 190, type: !27)
!47 = !DILocation(line: 188, column: 9, scope: !44)
!48 = !DILocation(line: 190, column: 5, scope: !44)
!49 = !DILocation(line: 190, scope: !44)
!50 = !DILocation(line: 191, column: 5, scope: !44)
!51 = distinct !DISubprogram(name: "task_state_name", linkageName: "task_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 226, column: 34, scope: !51)
!53 = !DILocation(line: 222, column: 32, scope: !51)
!54 = !DILocation(line: 223, column: 32, scope: !51)
!55 = !DILocation(line: 224, column: 34, scope: !51)
!56 = !DILocation(line: 225, column: 34, scope: !51)
!57 = distinct !DISubprogram(name: "task_state_is_terminal", linkageName: "task_state_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 236, column: 16, scope: !57)
!59 = !DILocation(line: 234, column: 34, scope: !57)
!60 = !DILocation(line: 235, column: 34, scope: !57)
!61 = distinct !DISubprogram(name: "is_valid_task_transition", linkageName: "is_valid_task_transition", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 273, column: 13, scope: !61)
!63 = !DILocation(line: 248, column: 24, scope: !61)
!64 = !DILocation(line: 246, column: 40, scope: !61)
!65 = !DILocation(line: 247, column: 42, scope: !61)
!66 = !DILocation(line: 256, column: 24, scope: !61)
!67 = !DILocation(line: 253, column: 42, scope: !61)
!68 = !DILocation(line: 254, column: 42, scope: !61)
!69 = !DILocation(line: 255, column: 42, scope: !61)
!70 = !DILocation(line: 264, column: 24, scope: !61)
!71 = !DILocation(line: 261, column: 40, scope: !61)
!72 = !DILocation(line: 262, column: 42, scope: !61)
!73 = !DILocation(line: 263, column: 42, scope: !61)
!74 = !DILocation(line: 269, column: 13, scope: !61)
!75 = distinct !DISubprogram(name: "new_task", linkageName: "new_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = !DILocation(line: 327, column: 5, scope: !75)
!77 = distinct !DISubprogram(name: "task_is_complete", linkageName: "task_is_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 340, column: 16, scope: !77)
!79 = !DILocation(line: 339, column: 34, scope: !77)
!80 = distinct !DISubprogram(name: "task_is_cancelled", linkageName: "task_is_cancelled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 348, column: 16, scope: !80)
!82 = !DILocation(line: 347, column: 34, scope: !80)
!83 = distinct !DISubprogram(name: "task_is_running", linkageName: "task_is_running", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 356, column: 16, scope: !83)
!85 = !DILocation(line: 355, column: 32, scope: !83)
!86 = distinct !DISubprogram(name: "task_is_suspended", linkageName: "task_is_suspended", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 364, column: 16, scope: !86)
!88 = !DILocation(line: 363, column: 34, scope: !86)
!89 = distinct !DISubprogram(name: "task_is_pending", linkageName: "task_is_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 375, column: 16, scope: !89)
!91 = !DILocation(line: 373, column: 34, scope: !89)
!92 = !DILocation(line: 374, column: 34, scope: !89)
!93 = distinct !DISubprogram(name: "task_set_state", linkageName: "task_set_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 384, column: 16, scope: !93)
!95 = distinct !DISubprogram(name: "task_cancel", linkageName: "task_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 390, column: 16, scope: !95)
!97 = distinct !DISubprogram(name: "task_set_result", linkageName: "task_set_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 396, column: 17, scope: !97)
!99 = !DILocation(line: 397, column: 16, scope: !97)
!100 = distinct !DISubprogram(name: "task_get_result", linkageName: "task_get_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 403, column: 5, scope: !100)
!102 = distinct !DISubprogram(name: "task_id", linkageName: "task_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 408, column: 5, scope: !102)
!104 = distinct !DISubprogram(name: "task_state", linkageName: "task_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 413, column: 5, scope: !104)
!106 = distinct !DISubprogram(name: "mock_poll", linkageName: "mock_poll", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 434, column: 9, scope: !106)
!108 = !DILocation(line: 437, column: 9, scope: !106)
!109 = !DILocation(line: 444, column: 9, scope: !106)
!110 = !DILocation(line: 448, column: 5, scope: !106)
!111 = !DILocation(line: 441, column: 13, scope: !106)
!112 = !DILocation(line: 443, column: 24, scope: !106)
!113 = distinct !DISubprogram(name: "task_summary", linkageName: "task_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116, !117}
!115 = !DILocalVariable(name: "sname", scope: !113, file: !1, line: 457, type: !27)
!116 = !DILocalVariable(name: "id", scope: !113, file: !1, line: 458, type: !27)
!117 = !DILocalVariable(name: "result", scope: !113, file: !1, line: 459, type: !27)
!118 = !DILocation(line: 457, column: 5, scope: !113)
!119 = !DILocation(line: 457, scope: !113)
!120 = !DILocation(line: 458, column: 5, scope: !113)
!121 = !DILocation(line: 458, scope: !113)
!122 = !DILocation(line: 459, column: 5, scope: !113)
!123 = !DILocation(line: 459, scope: !113)
!124 = !DILocation(line: 460, column: 5, scope: !113)
!125 = distinct !DISubprogram(name: "poll_result_summary", linkageName: "poll_result_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127}
!127 = !DILocalVariable(name: "rname", scope: !125, file: !1, line: 466, type: !27)
!128 = !DILocation(line: 466, column: 5, scope: !125)
!129 = !DILocation(line: 466, scope: !125)
!130 = !DILocation(line: 467, column: 5, scope: !125)
