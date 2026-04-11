; ModuleID = 'bootstrap/stage2/src/runtime/async/task.vl'
source_filename = "bootstrap/stage2/src/runtime/async/task.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%enum.PollResult = type { i8, i64 }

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

define i64 @ReadyPollResult.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ReadyPollResult.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @PollResult.Ready(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.PollResult, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

declare noalias ptr @malloc(i32)

define ptr @PollResult.Pending() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.PollResult, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @poll_result_ready(i64 %0) !dbg !2 {
entry:
  %value = alloca i64, align 8
  store i64 %0, ptr %value, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %value1 = load i64, ptr %value, align 8, !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %value1, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %enum.ptr = call ptr @PollResult.Ready(i64 %struct.i64), !dbg !5
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !5
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define ptr @poll_result_pending() !dbg !6 {
entry:
  %enum.ptr = call ptr @PollResult.Pending(), !dbg !7
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !7
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define i1 @poll_result_is_ready(ptr %0) !dbg !8 {
entry:
  %result = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %result, align 8, !dbg !7
  %result1 = load ptr, ptr %result, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !7
  %enum.ptr = call ptr @PollResult.Pending(), !dbg !7
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !7
  %eq = icmp eq i64 %v.i64, %enum.i64, !dbg !7
  %eq.i64 = zext i1 %eq to i64, !dbg !7
  %cond = trunc i64 %eq.i64 to i1, !dbg !7
  br i1 %cond, label %then, label %else, !dbg !7

then:                                             ; preds = %entry
  ret i1 false, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %result2 = load ptr, ptr %result, align 8, !dbg !9
  %v.i643 = ptrtoint ptr %result2 to i64, !dbg !9
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %is.null = icmp eq i64 %v.i643, 0, !dbg !9
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !9

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %v.i643 to ptr, !dbg !9
  %tag.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %subj.ptr, i32 0, i32 0, !dbg !9
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !9
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !9
  br label %tag.done, !dbg !9

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %v.i643, 255, !dbg !9
  br label %tag.done, !dbg !9

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !10
  %r.i1 = trunc i64 %match.val to i1, !dbg !10
  ret i1 %r.i1, !dbg !10

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i643 to ptr, !dbg !9
  %pay.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %subj.ptr2, i32 0, i32 1, !dbg !9
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !9
  ret i1 true, !dbg !11

match.next:                                       ; preds = %tag.done
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp5, label %match.arm4, label %match.end, !dbg !11

match.arm4:                                       ; preds = %match.next
  ret i1 false, !dbg !10
}

define i1 @poll_result_is_pending(ptr %0) !dbg !12 {
entry:
  %result = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %result, align 8, !dbg !10
  %result1 = load ptr, ptr %result, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !10
  %enum.ptr = call ptr @PollResult.Pending(), !dbg !10
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !10
  %eq = icmp eq i64 %v.i64, %enum.i64, !dbg !10
  %eq.i64 = zext i1 %eq to i64, !dbg !10
  %cond = trunc i64 %eq.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  ret i1 true, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %result2 = load ptr, ptr %result, align 8, !dbg !13
  %v.i643 = ptrtoint ptr %result2 to i64, !dbg !13
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %is.null = icmp eq i64 %v.i643, 0, !dbg !13
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !13

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %v.i643 to ptr, !dbg !13
  %tag.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %subj.ptr, i32 0, i32 0, !dbg !13
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !13
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !13
  br label %tag.done, !dbg !13

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %v.i643, 255, !dbg !13
  br label %tag.done, !dbg !13

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !14
  %r.i1 = trunc i64 %match.val to i1, !dbg !14
  ret i1 %r.i1, !dbg !14

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i643 to ptr, !dbg !13
  %pay.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %subj.ptr2, i32 0, i32 1, !dbg !13
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !13
  ret i1 false, !dbg !15

match.next:                                       ; preds = %tag.done
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !15
  br i1 %match.cmp5, label %match.arm4, label %match.end, !dbg !15

match.arm4:                                       ; preds = %match.next
  ret i1 true, !dbg !14
}

define i64 @poll_result_value(ptr %0) !dbg !16 {
entry:
  %result = alloca ptr, align 8, !dbg !14
  store ptr %0, ptr %result, align 8, !dbg !14
  %result1 = load ptr, ptr %result, align 8, !dbg !14
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !14
  %enum.ptr = call ptr @PollResult.Pending(), !dbg !14
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !14
  %eq = icmp eq i64 %v.i64, %enum.i64, !dbg !14
  %eq.i64 = zext i1 %eq to i64, !dbg !14
  %cond = trunc i64 %eq.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret i64 0, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %result2 = load ptr, ptr %result, align 8, !dbg !17
  %v.i643 = ptrtoint ptr %result2 to i64, !dbg !17
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %is.null = icmp eq i64 %v.i643, 0, !dbg !17
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !17

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %v.i643 to ptr, !dbg !17
  %tag.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %subj.ptr, i32 0, i32 0, !dbg !17
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !17
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !17
  br label %tag.done, !dbg !17

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %v.i643, 255, !dbg !17
  br label %tag.done, !dbg !17

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !18
  ret i64 %match.val, !dbg !18

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i643 to ptr, !dbg !17
  %pay.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %subj.ptr2, i32 0, i32 1, !dbg !17
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !17
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %value = load i64, ptr %field, align 8, !dbg !19
  ret i64 %value, !dbg !19

match.next:                                       ; preds = %tag.done
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !19
  br i1 %match.cmp5, label %match.arm4, label %match.end, !dbg !19

match.arm4:                                       ; preds = %match.next
  ret i64 0, !dbg !18
}

define ptr @poll_result_name(ptr %0) !dbg !20 {
entry:
  %result = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %result, align 8, !dbg !18
  %result1 = load ptr, ptr %result, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !18
  %enum.ptr = call ptr @PollResult.Pending(), !dbg !18
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !18
  %eq = icmp eq i64 %v.i64, %enum.i64, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  %cond = trunc i64 %eq.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %result2 = load ptr, ptr %result, align 8, !dbg !24
  %v.i643 = ptrtoint ptr %result2 to i64, !dbg !24
  %match.res = alloca i64, align 8, !dbg !24
  store i64 0, ptr %match.res, align 8, !dbg !24
  %is.null = icmp eq i64 %v.i643, 0, !dbg !24
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !24

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %v.i643 to ptr, !dbg !24
  %tag.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %subj.ptr, i32 0, i32 0, !dbg !24
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !24
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !24
  br label %tag.done, !dbg !24

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %v.i643, 255, !dbg !24
  br label %tag.done, !dbg !24

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !24
  %match.cmp = icmp eq i64 %tag, 0, !dbg !24
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !24

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  %ret.ptr9 = inttoptr i64 %match.val to ptr, !dbg !25
  ret ptr %ret.ptr9, !dbg !25

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i643 to ptr, !dbg !24
  %pay.ptr = getelementptr inbounds nuw %enum.PollResult, ptr %subj.ptr2, i32 0, i32 1, !dbg !24
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !24
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !26
  %value = load i64, ptr %field, align 8, !dbg !26
  %value4 = alloca i64, align 8, !dbg !26
  store i64 %value, ptr %value4, align 8, !dbg !26
    #dbg_declare(ptr %value4, !22, !DIExpression(), !27)
  %istr = call ptr @__vela_i64_to_string(i64 %value), !dbg !28
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !28
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !28
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !28
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !28
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !28
  %ret.ptr = inttoptr i64 %concat.i646 to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28

match.next:                                       ; preds = %tag.done
  %match.cmp8 = icmp eq i64 %tag, 1, !dbg !28
  br i1 %match.cmp8, label %match.arm7, label %match.end, !dbg !28

match.arm7:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !25
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @Waker.__field_get_task_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !25
  %task_id = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %task_id, !dbg !25
}

define i64 @Waker.__field_set_task_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @Waker.__field_get_executor_ptr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !25
  %executor_ptr = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %executor_ptr, !dbg !25
}

define i64 @Waker.__field_set_executor_ptr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @Waker.__field_get_wake_fn(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !25
  %wake_fn = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %wake_fn, !dbg !25
}

define i64 @Waker.__field_set_wake_fn(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define ptr @new_waker(i64 %0, i64 %1, i64 %2) !dbg !29 {
entry:
  %task_id = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %task_id, align 8, !dbg !25
  %executor_ptr = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %executor_ptr, align 8, !dbg !25
  %wake_fn = alloca i64, align 8, !dbg !25
  store i64 %2, ptr %wake_fn, align 8, !dbg !25
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %task_id1 = load i64, ptr %task_id, align 8, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 %task_id1, ptr %field, align 8, !dbg !30
  %executor_ptr2 = load i64, ptr %executor_ptr, align 8, !dbg !30
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 %executor_ptr2, ptr %field3, align 8, !dbg !30
  %wake_fn4 = load i64, ptr %wake_fn, align 8, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 %wake_fn4, ptr %field5, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !30
  ret ptr %ret.ptr, !dbg !30
}

define ptr @null_waker() !dbg !31 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 0, ptr %field, align 8, !dbg !32
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 0, ptr %field1, align 8, !dbg !32
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 0, ptr %field2, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

define i1 @waker_is_null(ptr %0) !dbg !33 {
entry:
  %waker = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %waker, align 8, !dbg !32
  %waker1 = load ptr, ptr %waker, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %waker1 to i64, !dbg !34
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !34
  %wake_fn = load i64, ptr %field, align 8, !dbg !34
  %eq = icmp eq i64 %wake_fn, 0, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !34
  ret i1 %r.i1, !dbg !34
}

define void @wake(ptr %0) !dbg !35 {
entry:
  %waker = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %waker, align 8, !dbg !34
  %waker1 = load ptr, ptr %waker, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %waker1 to i64, !dbg !34
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !34
  %wake_fn = load i64, ptr %field, align 8, !dbg !34
  %eq = icmp eq i64 %wake_fn, 0, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret void, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  ret void, !dbg !37
}

define i64 @waker_task_id(ptr %0) !dbg !38 {
entry:
  %waker = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %waker, align 8, !dbg !37
  %waker1 = load ptr, ptr %waker, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %waker1 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %task_id = load i64, ptr %field, align 8, !dbg !39
  ret i64 %task_id, !dbg !39
}

define ptr @waker_summary(ptr %0) !dbg !40 {
entry:
  %waker = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %waker, align 8, !dbg !39
  %waker1 = load ptr, ptr %waker, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %waker1 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !39
  %wake_fn = load i64, ptr %field, align 8, !dbg !39
  %eq = icmp eq i64 %wake_fn, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %waker2 = load ptr, ptr %waker, align 8, !dbg !44
  %v.i643 = ptrtoint ptr %waker2 to i64, !dbg !44
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !44
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !44
  %task_id = load i64, ptr %field5, align 8, !dbg !44
  %task_id6 = alloca i64, align 8, !dbg !44
  store i64 %task_id, ptr %task_id6, align 8, !dbg !44
    #dbg_declare(ptr %task_id6, !42, !DIExpression(), !45)
  %istr = call ptr @__vela_i64_to_string(i64 %task_id), !dbg !46
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !46
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !46
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !46
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !46
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !46
  %ret.ptr = inttoptr i64 %concat.i648 to ptr, !dbg !46
  ret ptr %ret.ptr, !dbg !46
}

define i64 @TaskState.Created() {
entry:
  ret i64 0, !dbg !46
}

define i64 @TaskState.Running() {
entry:
  ret i64 1, !dbg !46
}

define i64 @TaskState.Suspended() {
entry:
  ret i64 2, !dbg !46
}

define i64 @TaskState.Completed() {
entry:
  ret i64 3, !dbg !46
}

define i64 @TaskState.Cancelled() {
entry:
  ret i64 4, !dbg !46
}

define ptr @task_state_name(i64 %0) !dbg !47 {
entry:
  %state = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %state, align 8, !dbg !46
  %state1 = load i64, ptr %state, align 8, !dbg !46
  %match.res = alloca i64, align 8, !dbg !46
  store i64 0, ptr %match.res, align 8, !dbg !46
  %tag = and i64 %state1, 255, !dbg !46
  %match.cmp = icmp eq i64 %tag, 0, !dbg !46
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !46

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !48
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !48
  ret ptr %ret.ptr, !dbg !48

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !49

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !49
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !49

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !50

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !50
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !50

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !51

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !51
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !51

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !52

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !52
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !52

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !48
}

define i1 @task_state_is_terminal(i64 %0) !dbg !53 {
entry:
  %state = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %state, align 8, !dbg !48
  %state1 = load i64, ptr %state, align 8, !dbg !48
  %match.res = alloca i64, align 8, !dbg !48
  store i64 0, ptr %match.res, align 8, !dbg !48
  %tag = and i64 %state1, 255, !dbg !48
  %match.cmp = icmp eq i64 %tag, 3, !dbg !48
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !48

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !54
  %r.i1 = trunc i64 %match.val to i1, !dbg !54
  ret i1 %r.i1, !dbg !54

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !55

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !55
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !55

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !56

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !56

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !54
}

define i1 @is_valid_task_transition(i64 %0, i64 %1) !dbg !57 {
entry:
  %from = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %from, align 8, !dbg !54
  %to = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %to, align 8, !dbg !54
  %from1 = load i64, ptr %from, align 8, !dbg !54
  %match.res = alloca i64, align 8, !dbg !54
  store i64 0, ptr %match.res, align 8, !dbg !54
  %tag = and i64 %from1, 255, !dbg !54
  %match.cmp = icmp eq i64 %tag, 0, !dbg !54
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !54

match.end:                                        ; preds = %match.next51, %match.end37, %match.end19, %match.end5
  %match.val54 = load i64, ptr %match.res, align 8, !dbg !58
  %r.i1 = trunc i64 %match.val54 to i1, !dbg !58
  ret i1 %r.i1, !dbg !58

match.arm:                                        ; preds = %entry
  %to2 = load i64, ptr %to, align 8, !dbg !54
  %match.res3 = alloca i64, align 8, !dbg !54
  store i64 0, ptr %match.res3, align 8, !dbg !54
  %tag4 = and i64 %to2, 255, !dbg !54
  %match.cmp7 = icmp eq i64 %tag4, 1, !dbg !54
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !54

match.next:                                       ; preds = %entry
  %match.cmp14 = icmp eq i64 %tag, 1, !dbg !59
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !59

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !59
  store i64 %match.val, ptr %match.res, align 8, !dbg !59
  br label %match.end, !dbg !59

match.arm6:                                       ; preds = %match.arm
  ret i1 true, !dbg !60

match.next8:                                      ; preds = %match.arm
  %match.cmp10 = icmp eq i64 %tag4, 4, !dbg !60
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !60

match.arm9:                                       ; preds = %match.next8
  ret i1 true, !dbg !61

match.next11:                                     ; preds = %match.next8
  br label %match.arm12, !dbg !61

match.arm12:                                      ; preds = %match.next11
  ret i1 false, !dbg !59

match.arm13:                                      ; preds = %match.next
  %to16 = load i64, ptr %to, align 8, !dbg !59
  %match.res17 = alloca i64, align 8, !dbg !59
  store i64 0, ptr %match.res17, align 8, !dbg !59
  %tag18 = and i64 %to16, 255, !dbg !59
  %match.cmp21 = icmp eq i64 %tag18, 2, !dbg !59
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !59

match.next15:                                     ; preds = %match.next
  %match.cmp32 = icmp eq i64 %tag, 2, !dbg !62
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !62

match.end19:                                      ; No predecessors!
  %match.val30 = load i64, ptr %match.res17, align 8, !dbg !62
  store i64 %match.val30, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62

match.arm20:                                      ; preds = %match.arm13
  ret i1 true, !dbg !63

match.next22:                                     ; preds = %match.arm13
  %match.cmp24 = icmp eq i64 %tag18, 3, !dbg !63
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !63

match.arm23:                                      ; preds = %match.next22
  ret i1 true, !dbg !64

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag18, 4, !dbg !64
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !64

match.arm26:                                      ; preds = %match.next25
  ret i1 true, !dbg !65

match.next28:                                     ; preds = %match.next25
  br label %match.arm29, !dbg !65

match.arm29:                                      ; preds = %match.next28
  ret i1 false, !dbg !62

match.arm31:                                      ; preds = %match.next15
  %to34 = load i64, ptr %to, align 8, !dbg !62
  %match.res35 = alloca i64, align 8, !dbg !62
  store i64 0, ptr %match.res35, align 8, !dbg !62
  %tag36 = and i64 %to34, 255, !dbg !62
  %match.cmp39 = icmp eq i64 %tag36, 1, !dbg !62
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !62

match.next33:                                     ; preds = %match.next15
  %match.cmp50 = icmp eq i64 %tag, 3, !dbg !66
  br i1 %match.cmp50, label %match.arm49, label %match.next51, !dbg !66

match.end37:                                      ; No predecessors!
  %match.val48 = load i64, ptr %match.res35, align 8, !dbg !66
  store i64 %match.val48, ptr %match.res, align 8, !dbg !66
  br label %match.end, !dbg !66

match.arm38:                                      ; preds = %match.arm31
  ret i1 true, !dbg !67

match.next40:                                     ; preds = %match.arm31
  %match.cmp42 = icmp eq i64 %tag36, 3, !dbg !67
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !67

match.arm41:                                      ; preds = %match.next40
  ret i1 true, !dbg !68

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag36, 4, !dbg !68
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !68

match.arm44:                                      ; preds = %match.next43
  ret i1 true, !dbg !69

match.next46:                                     ; preds = %match.next43
  br label %match.arm47, !dbg !69

match.arm47:                                      ; preds = %match.next46
  ret i1 false, !dbg !66

match.arm49:                                      ; preds = %match.next33
  ret i1 false, !dbg !70

match.next51:                                     ; preds = %match.next33
  %match.cmp53 = icmp eq i64 %tag, 4, !dbg !70
  br i1 %match.cmp53, label %match.arm52, label %match.end, !dbg !70

match.arm52:                                      ; preds = %match.next51
  ret i1 false, !dbg !58
}

define i64 @Task.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !58
  %id = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %id, !dbg !58
}

define i64 @Task.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @Task.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !58
  %state = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %state, !dbg !58
}

define i64 @Task.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @Task.__field_get_poll_fn(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !58
  %poll_fn = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %poll_fn, !dbg !58
}

define i64 @Task.__field_set_poll_fn(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @Task.__field_get_task_data(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !58
  %task_data = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %task_data, !dbg !58
}

define i64 @Task.__field_set_task_data(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @Task.__field_get_result(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !58
  %result = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %result, !dbg !58
}

define i64 @Task.__field_set_result(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define ptr @new_task(i64 %0, i64 %1, i64 %2) !dbg !71 {
entry:
  %id = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %id, align 8, !dbg !58
  %poll_fn = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %poll_fn, align 8, !dbg !58
  %task_data = alloca i64, align 8, !dbg !58
  store i64 %2, ptr %task_data, align 8, !dbg !58
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !72
  %id1 = load i64, ptr %id, align 8, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !72
  store i64 %id1, ptr %field, align 8, !dbg !72
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !72
  store i64 0, ptr %field2, align 8, !dbg !72
  %poll_fn3 = load i64, ptr %poll_fn, align 8, !dbg !72
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !72
  store i64 %poll_fn3, ptr %field4, align 8, !dbg !72
  %task_data5 = load i64, ptr %task_data, align 8, !dbg !72
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !72
  store i64 %task_data5, ptr %field6, align 8, !dbg !72
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !72
  store i64 0, ptr %field7, align 8, !dbg !72
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !72
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !72
  ret ptr %ret.ptr, !dbg !72
}

define i1 @task_is_complete(ptr %0) !dbg !73 {
entry:
  %task = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %task, align 8, !dbg !72
  %task1 = load ptr, ptr %task, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !72
  %state = load i64, ptr %field, align 8, !dbg !72
  %match.res = alloca i64, align 8, !dbg !72
  store i64 0, ptr %match.res, align 8, !dbg !72
  %tag = and i64 %state, 255, !dbg !72
  %match.cmp = icmp eq i64 %tag, 3, !dbg !72
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !72

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !74
  %r.i1 = trunc i64 %match.val to i1, !dbg !74
  ret i1 %r.i1, !dbg !74

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !75

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !75

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !74
}

define i1 @task_is_cancelled(ptr %0) !dbg !76 {
entry:
  %task = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %task, align 8, !dbg !74
  %task1 = load ptr, ptr %task, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !74
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !74
  %state = load i64, ptr %field, align 8, !dbg !74
  %match.res = alloca i64, align 8, !dbg !74
  store i64 0, ptr %match.res, align 8, !dbg !74
  %tag = and i64 %state, 255, !dbg !74
  %match.cmp = icmp eq i64 %tag, 4, !dbg !74
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !74

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !77
  %r.i1 = trunc i64 %match.val to i1, !dbg !77
  ret i1 %r.i1, !dbg !77

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !78

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !78

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !77
}

define i1 @task_is_running(ptr %0) !dbg !79 {
entry:
  %task = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %task, align 8, !dbg !77
  %task1 = load ptr, ptr %task, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %state = load i64, ptr %field, align 8, !dbg !77
  %match.res = alloca i64, align 8, !dbg !77
  store i64 0, ptr %match.res, align 8, !dbg !77
  %tag = and i64 %state, 255, !dbg !77
  %match.cmp = icmp eq i64 %tag, 1, !dbg !77
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !77

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !80
  %r.i1 = trunc i64 %match.val to i1, !dbg !80
  ret i1 %r.i1, !dbg !80

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !81

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !81

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !80
}

define i1 @task_is_suspended(ptr %0) !dbg !82 {
entry:
  %task = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %task, align 8, !dbg !80
  %task1 = load ptr, ptr %task, align 8, !dbg !80
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !80
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !80
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !80
  %state = load i64, ptr %field, align 8, !dbg !80
  %match.res = alloca i64, align 8, !dbg !80
  store i64 0, ptr %match.res, align 8, !dbg !80
  %tag = and i64 %state, 255, !dbg !80
  %match.cmp = icmp eq i64 %tag, 2, !dbg !80
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !80

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !83
  %r.i1 = trunc i64 %match.val to i1, !dbg !83
  ret i1 %r.i1, !dbg !83

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !84

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !84

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !83
}

define i1 @task_is_pending(ptr %0) !dbg !85 {
entry:
  %task = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %task, align 8, !dbg !83
  %task1 = load ptr, ptr %task, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !83
  %state = load i64, ptr %field, align 8, !dbg !83
  %match.res = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  %tag = and i64 %state, 255, !dbg !83
  %match.cmp = icmp eq i64 %tag, 3, !dbg !83
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !83

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !86
  %r.i1 = trunc i64 %match.val to i1, !dbg !86
  ret i1 %r.i1, !dbg !86

match.arm:                                        ; preds = %entry
  ret i1 false, !dbg !87

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !87
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !87

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !88

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !88

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !86
}

define void @task_set_state(ptr %0, i64 %1) !dbg !89 {
entry:
  %task = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %task, align 8, !dbg !86
  %state = alloca i64, align 8, !dbg !86
  store i64 %1, ptr %state, align 8, !dbg !86
  %state1 = load i64, ptr %state, align 8, !dbg !90
  %task2 = load ptr, ptr %task, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %task2 to i64, !dbg !90
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !90
  store i64 %state1, ptr %field, align 8, !dbg !90
  ret void, !dbg !90
}

define void @task_cancel(ptr %0) !dbg !91 {
entry:
  %task = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %task, align 8, !dbg !90
  %task1 = load ptr, ptr %task, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !92
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !92
  store i64 4, ptr %field, align 8, !dbg !92
  ret void, !dbg !92
}

define void @task_set_result(ptr %0, i64 %1) !dbg !93 {
entry:
  %task = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %task, align 8, !dbg !92
  %value = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %value, align 8, !dbg !92
  %value1 = load i64, ptr %value, align 8, !dbg !94
  %task2 = load ptr, ptr %task, align 8, !dbg !94
  %v.i64 = ptrtoint ptr %task2 to i64, !dbg !94
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !94
  store i64 %value1, ptr %field, align 8, !dbg !94
  %task3 = load ptr, ptr %task, align 8, !dbg !95
  %v.i644 = ptrtoint ptr %task3 to i64, !dbg !95
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !95
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !95
  store i64 3, ptr %field6, align 8, !dbg !95
  ret void, !dbg !95
}

define i64 @task_get_result(ptr %0) !dbg !96 {
entry:
  %task = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %task, align 8, !dbg !95
  %task1 = load ptr, ptr %task, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !97
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !97
  %result = load i64, ptr %field, align 8, !dbg !97
  ret i64 %result, !dbg !97
}

define i64 @task_id(ptr %0) !dbg !98 {
entry:
  %task = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %task, align 8, !dbg !97
  %task1 = load ptr, ptr %task, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !99
  %id = load i64, ptr %field, align 8, !dbg !99
  ret i64 %id, !dbg !99
}

define i64 @task_state(ptr %0) !dbg !100 {
entry:
  %task = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %task, align 8, !dbg !99
  %task1 = load ptr, ptr %task, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !101
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !101
  %state = load i64, ptr %field, align 8, !dbg !101
  ret i64 %state, !dbg !101
}

define ptr @mock_poll(ptr %0, ptr %1) !dbg !102 {
entry:
  %task = alloca ptr, align 8, !dbg !101
  store ptr %0, ptr %task, align 8, !dbg !101
  %waker = alloca ptr, align 8, !dbg !101
  store ptr %1, ptr %waker, align 8, !dbg !101
  %task1 = load ptr, ptr %task, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !101
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !101
  %poll_fn = load i64, ptr %field, align 8, !dbg !101
  %eq = icmp eq i64 %poll_fn, 1, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  %task2 = load ptr, ptr %task, align 8, !dbg !103
  %v.i643 = ptrtoint ptr %task2 to i64, !dbg !103
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !103
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !103
  %task_data = load i64, ptr %field5, align 8, !dbg !103
  %call = call ptr @poll_result_ready(i64 %task_data), !dbg !103
  %r.i64 = ptrtoint ptr %call to i64, !dbg !103
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !103
  ret ptr %ret.ptr, !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %task6 = load ptr, ptr %task, align 8, !dbg !103
  %v.i647 = ptrtoint ptr %task6 to i64, !dbg !103
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !103
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !103
  %poll_fn10 = load i64, ptr %field9, align 8, !dbg !103
  %eq11 = icmp eq i64 %poll_fn10, 2, !dbg !103
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !103
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !103
  br i1 %cond13, label %then14, label %else15, !dbg !103

then14:                                           ; preds = %merge
  %call17 = call ptr @poll_result_pending(), !dbg !104
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !104
  %ret.ptr19 = inttoptr i64 %r.i6418 to ptr, !dbg !104
  ret ptr %ret.ptr19, !dbg !104

else15:                                           ; preds = %merge
  br label %merge16, !dbg !104

merge16:                                          ; preds = %else15
  %task20 = load ptr, ptr %task, align 8, !dbg !104
  %v.i6421 = ptrtoint ptr %task20 to i64, !dbg !104
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !104
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !104
  %poll_fn24 = load i64, ptr %field23, align 8, !dbg !104
  %eq25 = icmp eq i64 %poll_fn24, 3, !dbg !104
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !104
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !104
  br i1 %cond27, label %then28, label %else29, !dbg !104

then28:                                           ; preds = %merge16
  %task31 = load ptr, ptr %task, align 8, !dbg !104
  %v.i6432 = ptrtoint ptr %task31 to i64, !dbg !104
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !104
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !104
  %task_data35 = load i64, ptr %field34, align 8, !dbg !104
  %eq36 = icmp eq i64 %task_data35, 0, !dbg !104
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !104
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !104
  br i1 %cond38, label %then39, label %else40, !dbg !104

else29:                                           ; preds = %merge16
  br label %merge30, !dbg !105

merge30:                                          ; preds = %else29
  %call57 = call ptr @poll_result_pending(), !dbg !106
  %r.i6458 = ptrtoint ptr %call57 to i64, !dbg !106
  %ret.ptr59 = inttoptr i64 %r.i6458 to ptr, !dbg !106
  ret ptr %ret.ptr59, !dbg !106

then39:                                           ; preds = %then28
  %call42 = call ptr @poll_result_ready(i64 0), !dbg !107
  %r.i6443 = ptrtoint ptr %call42 to i64, !dbg !107
  %ret.ptr44 = inttoptr i64 %r.i6443 to ptr, !dbg !107
  ret ptr %ret.ptr44, !dbg !107

else40:                                           ; preds = %then28
  br label %merge41, !dbg !107

merge41:                                          ; preds = %else40
  %task45 = load ptr, ptr %task, align 8, !dbg !108
  %v.i6446 = ptrtoint ptr %task45 to i64, !dbg !108
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !108
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !108
  %task_data49 = load i64, ptr %field48, align 8, !dbg !108
  %sub = sub i64 %task_data49, 1, !dbg !108
  %task50 = load ptr, ptr %task, align 8, !dbg !108
  %v.i6451 = ptrtoint ptr %task50 to i64, !dbg !108
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !108
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 3, !dbg !108
  store i64 %sub, ptr %field53, align 8, !dbg !108
  %call54 = call ptr @poll_result_pending(), !dbg !105
  %r.i6455 = ptrtoint ptr %call54 to i64, !dbg !105
  %ret.ptr56 = inttoptr i64 %r.i6455 to ptr, !dbg !105
  ret ptr %ret.ptr56, !dbg !105
}

define ptr @task_summary(ptr %0) !dbg !109 {
entry:
  %task = alloca ptr, align 8, !dbg !106
  store ptr %0, ptr %task, align 8, !dbg !106
  %task1 = load ptr, ptr %task, align 8, !dbg !114
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !114
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !114
  %state = load i64, ptr %field, align 8, !dbg !114
  %a.ptr = inttoptr i64 %state to ptr, !dbg !114
  %call = call ptr @task_state_name(ptr %a.ptr), !dbg !114
  %r.i64 = ptrtoint ptr %call to i64, !dbg !114
  %sname = alloca i64, align 8, !dbg !114
  store i64 %r.i64, ptr %sname, align 8, !dbg !114
    #dbg_declare(ptr %sname, !111, !DIExpression(), !115)
  %task2 = load ptr, ptr %task, align 8, !dbg !116
  %v.i643 = ptrtoint ptr %task2 to i64, !dbg !116
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !116
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !116
  %id = load i64, ptr %field5, align 8, !dbg !116
  %id6 = alloca i64, align 8, !dbg !116
  store i64 %id, ptr %id6, align 8, !dbg !116
    #dbg_declare(ptr %id6, !112, !DIExpression(), !117)
  %task7 = load ptr, ptr %task, align 8, !dbg !118
  %v.i648 = ptrtoint ptr %task7 to i64, !dbg !118
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !118
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !118
  %result = load i64, ptr %field10, align 8, !dbg !118
  %result11 = alloca i64, align 8, !dbg !118
  store i64 %result, ptr %result11, align 8, !dbg !118
    #dbg_declare(ptr %result11, !113, !DIExpression(), !119)
  %istr = call ptr @__vela_i64_to_string(i64 %id), !dbg !120
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !120
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !120
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !120
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !120
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !120
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %r.i64), !dbg !120
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !120
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !120
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !120
  %istr18 = call ptr @__vela_i64_to_string(i64 %result), !dbg !120
  %istr.i6419 = ptrtoint ptr %istr18 to i64, !dbg !120
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %istr.i6419), !dbg !120
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !120
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !120
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !120
  %ret.ptr = inttoptr i64 %concat.i6423 to ptr, !dbg !120
  ret ptr %ret.ptr, !dbg !120
}

define ptr @poll_result_summary(i64 %0, ptr %1) !dbg !121 {
entry:
  %task_id = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %task_id, align 8, !dbg !120
  %result = alloca ptr, align 8, !dbg !120
  store ptr %1, ptr %result, align 8, !dbg !120
  %result1 = load ptr, ptr %result, align 8, !dbg !124
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !124
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !124
  %call = call ptr @poll_result_name(ptr %a.ptr), !dbg !124
  %r.i64 = ptrtoint ptr %call to i64, !dbg !124
  %rname = alloca i64, align 8, !dbg !124
  store i64 %r.i64, ptr %rname, align 8, !dbg !124
    #dbg_declare(ptr %rname, !123, !DIExpression(), !125)
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !126
  %istr = call ptr @__vela_i64_to_string(i64 %task_id2), !dbg !126
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !126
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !126
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !126
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !126
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !126
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 %r.i64), !dbg !126
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !126
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !126
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !126
  %ret.ptr = inttoptr i64 %concat.i648 to ptr, !dbg !126
  ret ptr %ret.ptr, !dbg !126
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/task.vl", directory: ".")
!2 = distinct !DISubprogram(name: "poll_result_ready", linkageName: "poll_result_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 64, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "poll_result_pending", linkageName: "poll_result_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 69, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "poll_result_is_ready", linkageName: "poll_result_is_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 75, column: 9, scope: !8)
!10 = !DILocation(line: 79, column: 33, scope: !8)
!11 = !DILocation(line: 78, column: 34, scope: !8)
!12 = distinct !DISubprogram(name: "poll_result_is_pending", linkageName: "poll_result_is_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 86, column: 9, scope: !12)
!14 = !DILocation(line: 90, column: 33, scope: !12)
!15 = !DILocation(line: 89, column: 34, scope: !12)
!16 = distinct !DISubprogram(name: "poll_result_value", linkageName: "poll_result_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 99, column: 9, scope: !16)
!18 = !DILocation(line: 103, column: 33, scope: !16)
!19 = !DILocation(line: 102, column: 34, scope: !16)
!20 = distinct !DISubprogram(name: "poll_result_name", linkageName: "poll_result_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22}
!22 = !DILocalVariable(name: "value", scope: !20, file: !1, line: 114, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocation(line: 110, column: 9, scope: !20)
!25 = !DILocation(line: 117, column: 33, scope: !20)
!26 = !DILocation(line: 114, column: 13, scope: !20)
!27 = !DILocation(line: 114, scope: !20)
!28 = !DILocation(line: 115, column: 13, scope: !20)
!29 = distinct !DISubprogram(name: "new_waker", linkageName: "new_waker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 144, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "null_waker", linkageName: "null_waker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 154, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "waker_is_null", linkageName: "waker_is_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 163, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "wake", linkageName: "wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 172, column: 9, scope: !35)
!37 = !DILocation(line: 177, column: 5, scope: !35)
!38 = distinct !DISubprogram(name: "waker_task_id", linkageName: "waker_task_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 182, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "waker_summary", linkageName: "waker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42}
!42 = !DILocalVariable(name: "task_id", scope: !40, file: !1, line: 190, type: !23)
!43 = !DILocation(line: 188, column: 9, scope: !40)
!44 = !DILocation(line: 190, column: 5, scope: !40)
!45 = !DILocation(line: 190, scope: !40)
!46 = !DILocation(line: 191, column: 5, scope: !40)
!47 = distinct !DISubprogram(name: "task_state_name", linkageName: "task_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 226, column: 34, scope: !47)
!49 = !DILocation(line: 222, column: 32, scope: !47)
!50 = !DILocation(line: 223, column: 32, scope: !47)
!51 = !DILocation(line: 224, column: 34, scope: !47)
!52 = !DILocation(line: 225, column: 34, scope: !47)
!53 = distinct !DISubprogram(name: "task_state_is_terminal", linkageName: "task_state_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 236, column: 16, scope: !53)
!55 = !DILocation(line: 234, column: 34, scope: !53)
!56 = !DILocation(line: 235, column: 34, scope: !53)
!57 = distinct !DISubprogram(name: "is_valid_task_transition", linkageName: "is_valid_task_transition", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 273, column: 13, scope: !57)
!59 = !DILocation(line: 248, column: 24, scope: !57)
!60 = !DILocation(line: 246, column: 40, scope: !57)
!61 = !DILocation(line: 247, column: 42, scope: !57)
!62 = !DILocation(line: 256, column: 24, scope: !57)
!63 = !DILocation(line: 253, column: 42, scope: !57)
!64 = !DILocation(line: 254, column: 42, scope: !57)
!65 = !DILocation(line: 255, column: 42, scope: !57)
!66 = !DILocation(line: 264, column: 24, scope: !57)
!67 = !DILocation(line: 261, column: 40, scope: !57)
!68 = !DILocation(line: 262, column: 42, scope: !57)
!69 = !DILocation(line: 263, column: 42, scope: !57)
!70 = !DILocation(line: 269, column: 13, scope: !57)
!71 = distinct !DISubprogram(name: "new_task", linkageName: "new_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 327, column: 5, scope: !71)
!73 = distinct !DISubprogram(name: "task_is_complete", linkageName: "task_is_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 340, column: 16, scope: !73)
!75 = !DILocation(line: 339, column: 34, scope: !73)
!76 = distinct !DISubprogram(name: "task_is_cancelled", linkageName: "task_is_cancelled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 348, column: 16, scope: !76)
!78 = !DILocation(line: 347, column: 34, scope: !76)
!79 = distinct !DISubprogram(name: "task_is_running", linkageName: "task_is_running", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 356, column: 16, scope: !79)
!81 = !DILocation(line: 355, column: 32, scope: !79)
!82 = distinct !DISubprogram(name: "task_is_suspended", linkageName: "task_is_suspended", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 364, column: 16, scope: !82)
!84 = !DILocation(line: 363, column: 34, scope: !82)
!85 = distinct !DISubprogram(name: "task_is_pending", linkageName: "task_is_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 375, column: 16, scope: !85)
!87 = !DILocation(line: 373, column: 34, scope: !85)
!88 = !DILocation(line: 374, column: 34, scope: !85)
!89 = distinct !DISubprogram(name: "task_set_state", linkageName: "task_set_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 384, column: 16, scope: !89)
!91 = distinct !DISubprogram(name: "task_cancel", linkageName: "task_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 390, column: 16, scope: !91)
!93 = distinct !DISubprogram(name: "task_set_result", linkageName: "task_set_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 396, column: 17, scope: !93)
!95 = !DILocation(line: 397, column: 16, scope: !93)
!96 = distinct !DISubprogram(name: "task_get_result", linkageName: "task_get_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 403, column: 5, scope: !96)
!98 = distinct !DISubprogram(name: "task_id", linkageName: "task_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 408, column: 5, scope: !98)
!100 = distinct !DISubprogram(name: "task_state", linkageName: "task_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 413, column: 5, scope: !100)
!102 = distinct !DISubprogram(name: "mock_poll", linkageName: "mock_poll", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 434, column: 9, scope: !102)
!104 = !DILocation(line: 437, column: 9, scope: !102)
!105 = !DILocation(line: 444, column: 9, scope: !102)
!106 = !DILocation(line: 448, column: 5, scope: !102)
!107 = !DILocation(line: 441, column: 13, scope: !102)
!108 = !DILocation(line: 443, column: 24, scope: !102)
!109 = distinct !DISubprogram(name: "task_summary", linkageName: "task_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113}
!111 = !DILocalVariable(name: "sname", scope: !109, file: !1, line: 457, type: !23)
!112 = !DILocalVariable(name: "id", scope: !109, file: !1, line: 458, type: !23)
!113 = !DILocalVariable(name: "result", scope: !109, file: !1, line: 459, type: !23)
!114 = !DILocation(line: 457, column: 5, scope: !109)
!115 = !DILocation(line: 457, scope: !109)
!116 = !DILocation(line: 458, column: 5, scope: !109)
!117 = !DILocation(line: 458, scope: !109)
!118 = !DILocation(line: 459, column: 5, scope: !109)
!119 = !DILocation(line: 459, scope: !109)
!120 = !DILocation(line: 460, column: 5, scope: !109)
!121 = distinct !DISubprogram(name: "poll_result_summary", linkageName: "poll_result_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123}
!123 = !DILocalVariable(name: "rname", scope: !121, file: !1, line: 466, type: !23)
!124 = !DILocation(line: 466, column: 5, scope: !121)
!125 = !DILocation(line: 466, scope: !121)
!126 = !DILocation(line: 467, column: 5, scope: !121)
