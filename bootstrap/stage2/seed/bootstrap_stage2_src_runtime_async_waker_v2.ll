; ModuleID = 'bootstrap/stage2/src/runtime/async/waker_v2.vl'
source_filename = "bootstrap/stage2/src/runtime/async/waker_v2.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@WAKER_V2_FN_NONE = constant i64 0
@WAKE_STATE_IDLE = constant i64 0
@WAKE_STATE_WOKEN = constant i64 1
@ORD_RELAXED = constant i64 0
@ORD_ACQUIRE = constant i64 1
@ORD_RELEASE = constant i64 2
@ORD_ACQ_REL = constant i64 3
@ORD_SEQ_CST = constant i64 4
@.vstr = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"WakerV2(null)\00" }>
@.vstr.1 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"WakerV2(task_id=\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

declare i64 @__vela_call_poll_fn(i64, i64, i64)

declare i64 @__vela_call_wake_fn(i64, i64, i64)

declare i64 @__vela_call_fn1(i64, i64)

declare i64 @__vela_call_fn0(i64)

declare i64 @__vela_atomic_cmpxchg_u64(i64, i64, i64, i64, i64)

define i64 @WakerV2.__field_get_task_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %task_id = load i64, ptr %f.ptr, align 8
  ret i64 %task_id
}

define i64 @WakerV2.__field_set_task_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WakerV2.__field_get_executor_ptr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %executor_ptr = load i64, ptr %f.ptr, align 8
  ret i64 %executor_ptr
}

define i64 @WakerV2.__field_set_executor_ptr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WakerV2.__field_get_wake_fn(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %wake_fn = load i64, ptr %f.ptr, align 8
  ret i64 %wake_fn
}

define i64 @WakerV2.__field_set_wake_fn(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @waker_v2_new(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %task_id = alloca i64, align 8
  store i64 %0, ptr %task_id, align 8
  %executor_ptr = alloca i64, align 8
  store i64 %1, ptr %executor_ptr, align 8
  %wake_fn = alloca i64, align 8
  store i64 %2, ptr %wake_fn, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %task_id1 = load i64, ptr %task_id, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %task_id1, ptr %field, align 8, !dbg !5
  %executor_ptr2 = load i64, ptr %executor_ptr, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %executor_ptr2, ptr %field3, align 8, !dbg !5
  %wake_fn4 = load i64, ptr %wake_fn, align 8, !dbg !5, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %wake_fn4, ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @waker_v2_null() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 0, ptr %field, align 8, !dbg !11
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 0, ptr %field1, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 0, ptr %field2, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define i64 @waker_v2_is_null(i64 %0) !dbg !12 {
entry:
  %w = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %w, align 8, !dbg !11
  %w1 = load i64, ptr %w, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !13
  %wake_fn = load i64, ptr %field, align 8, !dbg !13
  %eq = icmp eq i64 %wake_fn, 0, !dbg !13
  %eq.i64 = zext i1 %eq to i64, !dbg !13
  ret i64 %eq.i64, !dbg !13
}

define i64 @waker_v2_wake(i64 %0) !dbg !14 {
entry:
  %w = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %w, align 8, !dbg !13
  %w1 = load i64, ptr %w, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !13
  %wake_fn = load i64, ptr %field, align 8, !dbg !13
  %eq = icmp eq i64 %wake_fn, 0, !dbg !13
  %eq.i64 = zext i1 %eq to i64, !dbg !13
  %cond = trunc i64 %eq.i64 to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

then:                                             ; preds = %entry
  ret i64 0, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %w2 = load i64, ptr %w, align 8, !dbg !15, !tbaa !6
  %s.ptr3 = inttoptr i64 %w2 to ptr, !dbg !15
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !15
  %wake_fn5 = load i64, ptr %field4, align 8, !dbg !15
  %w6 = load i64, ptr %w, align 8, !dbg !15, !tbaa !6
  %s.ptr7 = inttoptr i64 %w6 to ptr, !dbg !15
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !15
  %executor_ptr = load i64, ptr %field8, align 8, !dbg !15
  %w9 = load i64, ptr %w, align 8, !dbg !15, !tbaa !6
  %s.ptr10 = inttoptr i64 %w9 to ptr, !dbg !15
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !15
  %task_id = load i64, ptr %field11, align 8, !dbg !15
  %call = call i64 @__vela_call_wake_fn(i64 %wake_fn5, i64 %executor_ptr, i64 %task_id), !dbg !15
  ret i64 %call, !dbg !15
}

define i64 @waker_v2_wake_by_val(i64 %0, i64 %1, i64 %2) !dbg !16 {
entry:
  %wake_fn = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %wake_fn, align 8, !dbg !15
  %executor_ptr = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %executor_ptr, align 8, !dbg !15
  %task_id = alloca i64, align 8, !dbg !15
  store i64 %2, ptr %task_id, align 8, !dbg !15
  %wake_fn1 = load i64, ptr %wake_fn, align 8, !dbg !15, !tbaa !6
  %eq = icmp eq i64 %wake_fn1, 0, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i64 0, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %wake_fn2 = load i64, ptr %wake_fn, align 8, !dbg !17, !tbaa !6
  %executor_ptr3 = load i64, ptr %executor_ptr, align 8, !dbg !17, !tbaa !6
  %task_id4 = load i64, ptr %task_id, align 8, !dbg !17, !tbaa !6
  %call = call i64 @__vela_call_wake_fn(i64 %wake_fn2, i64 %executor_ptr3, i64 %task_id4), !dbg !17
  ret i64 %call, !dbg !17
}

define i64 @waker_v2_idempotent_wake(i64 %0, i64 %1) !dbg !18 {
entry:
  %w = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %w, align 8, !dbg !17
  %state_ptr = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %state_ptr, align 8, !dbg !17
  %w1 = load i64, ptr %w, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !17
  %wake_fn = load i64, ptr %field, align 8, !dbg !17
  %eq = icmp eq i64 %wake_fn, 0, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %cond = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  ret i64 0, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %idle_val = alloca i64, align 8, !dbg !25
  store i64 0, ptr %idle_val, align 8, !dbg !25
    #dbg_declare(ptr %idle_val, !20, !DIExpression(), !26)
  %woken_val = alloca i64, align 8, !dbg !27
  store i64 1, ptr %woken_val, align 8, !dbg !27
    #dbg_declare(ptr %woken_val, !22, !DIExpression(), !28)
  %state_ptr2 = load i64, ptr %state_ptr, align 8, !dbg !29, !tbaa !6
  %call = call i64 @__vela_atomic_cmpxchg_u64(i64 %state_ptr2, i64 0, i64 1, i64 3, i64 1), !dbg !29
  %cas_result = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %cas_result, align 8, !dbg !29
    #dbg_declare(ptr %cas_result, !23, !DIExpression(), !30)
  %eq3 = icmp eq i64 %call, 0, !dbg !29
  %eq.i644 = zext i1 %eq3 to i64, !dbg !29
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !29
  br i1 %cond5, label %then6, label %else7, !dbg !29

then6:                                            ; preds = %merge
  ret i64 0, !dbg !31

else7:                                            ; preds = %merge
  br label %merge8, !dbg !31

merge8:                                           ; preds = %else7
  %w9 = load i64, ptr %w, align 8, !dbg !31, !tbaa !6
  %s.ptr10 = inttoptr i64 %w9 to ptr, !dbg !31
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !31
  %wake_fn12 = load i64, ptr %field11, align 8, !dbg !31
  %w13 = load i64, ptr %w, align 8, !dbg !31, !tbaa !6
  %s.ptr14 = inttoptr i64 %w13 to ptr, !dbg !31
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !31
  %executor_ptr = load i64, ptr %field15, align 8, !dbg !31
  %w16 = load i64, ptr %w, align 8, !dbg !31, !tbaa !6
  %s.ptr17 = inttoptr i64 %w16 to ptr, !dbg !31
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !31
  %task_id = load i64, ptr %field18, align 8, !dbg !31
  %call19 = call i64 @__vela_call_wake_fn(i64 %wake_fn12, i64 %executor_ptr, i64 %task_id), !dbg !31
  ret i64 1, !dbg !32
}

define i64 @task_poll_v2_call(i64 %0, i64 %1, i64 %2) !dbg !33 {
entry:
  %poll_fn = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %poll_fn, align 8, !dbg !32
  %task_data = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %task_data, align 8, !dbg !32
  %waker_ptr = alloca i64, align 8, !dbg !32
  store i64 %2, ptr %waker_ptr, align 8, !dbg !32
  %poll_fn1 = load i64, ptr %poll_fn, align 8, !dbg !32, !tbaa !6
  %eq = icmp eq i64 %poll_fn1, 0, !dbg !32
  %eq.i64 = zext i1 %eq to i64, !dbg !32
  %cond = trunc i64 %eq.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  ret i64 0, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %poll_fn2 = load i64, ptr %poll_fn, align 8, !dbg !35, !tbaa !6
  %task_data3 = load i64, ptr %task_data, align 8, !dbg !35, !tbaa !6
  %waker_ptr4 = load i64, ptr %waker_ptr, align 8, !dbg !35, !tbaa !6
  %call = call i64 @__vela_call_poll_fn(i64 %poll_fn2, i64 %task_data3, i64 %waker_ptr4), !dbg !35
  ret i64 %call, !dbg !35
}

define i64 @task_poll_v2_is_ready(i64 %0) !dbg !36 {
entry:
  %raw_result = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %raw_result, align 8, !dbg !35
  %raw_result1 = load i64, ptr %raw_result, align 8, !dbg !37, !tbaa !6
  %ne = icmp ne i64 %raw_result1, 0, !dbg !37
  %ne.i64 = zext i1 %ne to i64, !dbg !37
  ret i64 %ne.i64, !dbg !37
}

define i64 @task_poll_v2_value(i64 %0) !dbg !38 {
entry:
  %raw_result = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %raw_result, align 8, !dbg !37
  %raw_result1 = load i64, ptr %raw_result, align 8, !dbg !39, !tbaa !6
  ret i64 %raw_result1, !dbg !39
}

define i64 @waker_v2_call_fn1(i64 %0, i64 %1) !dbg !40 {
entry:
  %fn_ptr = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %fn_ptr, align 8, !dbg !39
  %arg = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %arg, align 8, !dbg !39
  %fn_ptr1 = load i64, ptr %fn_ptr, align 8, !dbg !39, !tbaa !6
  %eq = icmp eq i64 %fn_ptr1, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i64 0, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %fn_ptr2 = load i64, ptr %fn_ptr, align 8, !dbg !42, !tbaa !6
  %arg3 = load i64, ptr %arg, align 8, !dbg !42, !tbaa !6
  %call = call i64 @__vela_call_fn1(i64 %fn_ptr2, i64 %arg3), !dbg !42
  ret i64 %call, !dbg !42
}

define i64 @waker_v2_call_fn0(i64 %0) !dbg !43 {
entry:
  %fn_ptr = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %fn_ptr, align 8, !dbg !42
  %fn_ptr1 = load i64, ptr %fn_ptr, align 8, !dbg !42, !tbaa !6
  %eq = icmp eq i64 %fn_ptr1, 0, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i64 0, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %fn_ptr2 = load i64, ptr %fn_ptr, align 8, !dbg !45, !tbaa !6
  %call = call i64 @__vela_call_fn0(i64 %fn_ptr2), !dbg !45
  ret i64 %call, !dbg !45
}

define i64 @waker_v2_summary(i64 %0) !dbg !46 {
entry:
  %w = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %w, align 8, !dbg !45
  %w1 = load i64, ptr %w, align 8, !dbg !45, !tbaa !6
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  %wake_fn = load i64, ptr %field, align 8, !dbg !45
  %eq = icmp eq i64 %wake_fn, 0, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %w2 = load i64, ptr %w, align 8, !dbg !50, !tbaa !6
  %s.ptr3 = inttoptr i64 %w2 to ptr, !dbg !50
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !50
  %task_id = load i64, ptr %field4, align 8, !dbg !50
  %tid = alloca i64, align 8, !dbg !50
  store i64 %task_id, ptr %tid, align 8, !dbg !50
    #dbg_declare(ptr %tid, !48, !DIExpression(), !51)
  %istr = call i64 @__vela_i64_to_string(i64 %task_id), !dbg !52
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %istr), !dbg !52
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !52
  ret i64 %concat5, !dbg !52
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/waker_v2.vl", directory: ".")
!2 = distinct !DISubprogram(name: "waker_v2_new", linkageName: "waker_v2_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 65, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "waker_v2_null", linkageName: "waker_v2_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 74, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "waker_v2_is_null", linkageName: "waker_v2_is_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 83, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "waker_v2_wake", linkageName: "waker_v2_wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 95, column: 9, scope: !14)
!16 = distinct !DISubprogram(name: "waker_v2_wake_by_val", linkageName: "waker_v2_wake_by_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 104, column: 9, scope: !16)
!18 = distinct !DISubprogram(name: "waker_v2_idempotent_wake", linkageName: "waker_v2_idempotent_wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !22, !23}
!20 = !DILocalVariable(name: "idle_val", scope: !18, file: !1, line: 125, type: !21)
!21 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!22 = !DILocalVariable(name: "woken_val", scope: !18, file: !1, line: 126, type: !21)
!23 = !DILocalVariable(name: "cas_result", scope: !18, file: !1, line: 127, type: !21)
!24 = !DILocation(line: 122, column: 9, scope: !18)
!25 = !DILocation(line: 125, column: 5, scope: !18)
!26 = !DILocation(line: 125, scope: !18)
!27 = !DILocation(line: 126, column: 5, scope: !18)
!28 = !DILocation(line: 126, scope: !18)
!29 = !DILocation(line: 127, column: 5, scope: !18)
!30 = !DILocation(line: 127, scope: !18)
!31 = !DILocation(line: 136, column: 9, scope: !18)
!32 = !DILocation(line: 140, column: 5, scope: !18)
!33 = distinct !DISubprogram(name: "task_poll_v2_call", linkageName: "task_poll_v2_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 156, column: 9, scope: !33)
!35 = !DILocation(line: 158, column: 5, scope: !33)
!36 = distinct !DISubprogram(name: "task_poll_v2_is_ready", linkageName: "task_poll_v2_is_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 171, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "task_poll_v2_value", linkageName: "task_poll_v2_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 177, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "waker_v2_call_fn1", linkageName: "waker_v2_call_fn1", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 188, column: 9, scope: !40)
!42 = !DILocation(line: 190, column: 5, scope: !40)
!43 = distinct !DISubprogram(name: "waker_v2_call_fn0", linkageName: "waker_v2_call_fn0", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 197, column: 9, scope: !43)
!45 = !DILocation(line: 199, column: 5, scope: !43)
!46 = distinct !DISubprogram(name: "waker_v2_summary", linkageName: "waker_v2_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "tid", scope: !46, file: !1, line: 211, type: !21)
!49 = !DILocation(line: 209, column: 9, scope: !46)
!50 = !DILocation(line: 211, column: 5, scope: !46)
!51 = !DILocation(line: 211, scope: !46)
!52 = !DILocation(line: 212, column: 5, scope: !46)
