; ModuleID = 'bootstrap/stage2/src/runtime/security/process_ffi_spawn.vl'
source_filename = "bootstrap/stage2/src/runtime/security/process_ffi_spawn.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer

define internal i64 @worker_index(ptr %0, i64 %1) !dbg !2 {
entry:
  %mgr = alloca ptr, align 8
  store ptr %0, ptr %mgr, align 8
  %worker_id = alloca i64, align 8
  store i64 %1, ptr %worker_id, align 8
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !5
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !5
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !5
  %call = call i64 @List.len(i64 %fget), !dbg !5
  %i = alloca i64, align 8, !dbg !5
  store i64 0, ptr %i, align 8, !dbg !5
  br label %for.cond, !dbg !5

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !5
  %cmp = icmp slt i64 %i2, %call, !dbg !5
  br i1 %cmp, label %for.body, label %for.end, !dbg !5

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !5
  %xm.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !5
  %fget5 = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr4), !dbg !5
  %i6 = load i64, ptr %i, align 8, !dbg !5
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !5
  %worker_id7 = load i64, ptr %worker_id, align 8, !dbg !5
  %eq = icmp eq i64 %idx, %worker_id7, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !6
  %i.next = add i64 %i.cur, 1, !dbg !6
  store i64 %i.next, ptr %i, align 8, !dbg !6
  br label %for.cond, !dbg !6

for.end:                                          ; preds = %for.cond
  %mgr9 = load i64, ptr %mgr, align 8, !dbg !7
  %call10 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr9), !dbg !7
  %call11 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call10), !dbg !7
  ret i64 %call11, !dbg !7

then:                                             ; preds = %for.body
  %i8 = load i64, ptr %i, align 8, !dbg !6
  ret i64 %i8, !dbg !6

else:                                             ; preds = %for.body
  br label %merge, !dbg !6

merge:                                            ; preds = %else
  br label %for.inc, !dbg !6
}

declare i64 @List.len(i64)

declare i64 @ProcessFfiManager.__field_get_worker_ids(i64)

declare i64 @List.__index(i64, i64)

declare i64 @WorkerConfig.__field_get_pool_size(i64)

declare i64 @ProcessFfiManager.__field_get_config(i64)

define internal i1 @index_invalid(ptr %0, i64 %1) !dbg !8 {
entry:
  %mgr = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %mgr, align 8, !dbg !7
  %idx = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %idx, align 8, !dbg !7
  %idx1 = load i64, ptr %idx, align 8, !dbg !7
  %mgr2 = load i64, ptr %mgr, align 8, !dbg !7
  %xm.ptr = inttoptr i64 %mgr2 to ptr, !dbg !7
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !7
  %call = call i64 @List.len(i64 %fget), !dbg !7
  %ge = icmp sge i64 %idx1, %call, !dbg !7
  %ge.i64 = zext i1 %ge to i64, !dbg !7
  %cond = trunc i64 %ge.i64 to i1, !dbg !7
  br i1 %cond, label %then, label %else, !dbg !7

then:                                             ; preds = %entry
  ret i1 true, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  ret i1 false, !dbg !10
}

define internal void @write_handle_at(ptr %0, i64 %1, i64 %2) !dbg !11 {
entry:
  %mgr = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %mgr, align 8, !dbg !10
  %worker_id = alloca i64, align 8, !dbg !10
  store i64 %1, ptr %worker_id, align 8, !dbg !10
  %h = alloca i64, align 8, !dbg !10
  store i64 %2, ptr %h, align 8, !dbg !10
  %handles = alloca i64, align 8, !dbg !15
  %call = call i64 @List.new(), !dbg !15
  store i64 %call, ptr %handles, align 8, !dbg !15
    #dbg_declare(ptr %handles, !13, !DIExpression(), !16)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !17
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !17
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !17
  %call2 = call i64 @List.len(i64 %fget), !dbg !17
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17
  br label %for.cond, !dbg !17

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !17
  %cmp = icmp slt i64 %i3, %call2, !dbg !17
  br i1 %cmp, label %for.body, label %for.end, !dbg !17

for.body:                                         ; preds = %for.cond
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !17
  %xm.ptr5 = inttoptr i64 %mgr4 to ptr, !dbg !17
  %fget6 = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr5), !dbg !17
  %i7 = load i64, ptr %i, align 8, !dbg !17
  %idx = call i64 @List.__index(i64 %fget6, i64 %i7), !dbg !17
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !17
  %eq = icmp eq i64 %idx, %worker_id8, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %cond = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !17
  %i.next = add i64 %i.cur, 1, !dbg !17
  store i64 %i.next, ptr %i, align 8, !dbg !17
  br label %for.cond, !dbg !17

for.end:                                          ; preds = %for.cond
  %handles19 = load i64, ptr %handles, align 8, !dbg !18
  %mgr20 = load i64, ptr %mgr, align 8, !dbg !18
  %xm.ptr21 = inttoptr i64 %mgr20 to ptr, !dbg !18
  %fset = call i64 @ProcessFfiManager.__field_set_worker_handles(ptr %xm.ptr21, i64 %handles19), !dbg !18
  ret void, !dbg !18

then:                                             ; preds = %for.body
  %handles9 = load i64, ptr %handles, align 8, !dbg !17
  %h10 = load i64, ptr %h, align 8, !dbg !17
  %call11 = call i64 @List.push(i64 %handles9, i64 %h10), !dbg !17
  br label %merge, !dbg !17

else:                                             ; preds = %for.body
  %handles12 = load i64, ptr %handles, align 8, !dbg !17
  %mgr13 = load i64, ptr %mgr, align 8, !dbg !17
  %xm.ptr14 = inttoptr i64 %mgr13 to ptr, !dbg !17
  %fget15 = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr14), !dbg !17
  %i16 = load i64, ptr %i, align 8, !dbg !17
  %idx17 = call i64 @List.__index(i64 %fget15, i64 %i16), !dbg !17
  %call18 = call i64 @List.push(i64 %handles12, i64 %idx17), !dbg !17
  br label %merge, !dbg !17

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call11, %then ], [ %call18, %else ], !dbg !17
  br label %for.inc, !dbg !17
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @ProcessFfiManager.__field_get_worker_handles(i64)

declare i64 @ProcessFfiManager.__field_set_worker_handles(i64, i64)

define internal void @mark_terminated(ptr %0, i64 %1) !dbg !19 {
entry:
  %mgr = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %mgr, align 8, !dbg !18
  %worker_id = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %worker_id, align 8, !dbg !18
  %states = alloca i64, align 8, !dbg !23
  %call = call i64 @List.new(), !dbg !23
  store i64 %call, ptr %states, align 8, !dbg !23
    #dbg_declare(ptr %states, !21, !DIExpression(), !24)
  %term_code = alloca i64, align 8, !dbg !25
  store i64 4, ptr %term_code, align 8, !dbg !25
    #dbg_declare(ptr %term_code, !22, !DIExpression(), !26)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !27
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !27
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !27
  %call2 = call i64 @List.len(i64 %fget), !dbg !27
  %i = alloca i64, align 8, !dbg !27
  store i64 0, ptr %i, align 8, !dbg !27
  br label %for.cond, !dbg !27

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !27
  %cmp = icmp slt i64 %i3, %call2, !dbg !27
  br i1 %cmp, label %for.body, label %for.end, !dbg !27

for.body:                                         ; preds = %for.cond
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !27
  %xm.ptr5 = inttoptr i64 %mgr4 to ptr, !dbg !27
  %fget6 = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr5), !dbg !27
  %i7 = load i64, ptr %i, align 8, !dbg !27
  %idx = call i64 @List.__index(i64 %fget6, i64 %i7), !dbg !27
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !27
  %eq = icmp eq i64 %idx, %worker_id8, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !27
  %i.next = add i64 %i.cur, 1, !dbg !27
  store i64 %i.next, ptr %i, align 8, !dbg !27
  br label %for.cond, !dbg !27

for.end:                                          ; preds = %for.cond
  %states18 = load i64, ptr %states, align 8, !dbg !28
  %mgr19 = load i64, ptr %mgr, align 8, !dbg !28
  %xm.ptr20 = inttoptr i64 %mgr19 to ptr, !dbg !28
  %fset = call i64 @ProcessFfiManager.__field_set_worker_states(ptr %xm.ptr20, i64 %states18), !dbg !28
  ret void, !dbg !28

then:                                             ; preds = %for.body
  %states9 = load i64, ptr %states, align 8, !dbg !27
  %call10 = call i64 @List.push(i64 %states9, i64 4), !dbg !27
  br label %merge, !dbg !27

else:                                             ; preds = %for.body
  %states11 = load i64, ptr %states, align 8, !dbg !27
  %mgr12 = load i64, ptr %mgr, align 8, !dbg !27
  %xm.ptr13 = inttoptr i64 %mgr12 to ptr, !dbg !27
  %fget14 = call i64 @ProcessFfiManager.__field_get_worker_states(ptr %xm.ptr13), !dbg !27
  %i15 = load i64, ptr %i, align 8, !dbg !27
  %idx16 = call i64 @List.__index(i64 %fget14, i64 %i15), !dbg !27
  %call17 = call i64 @List.push(i64 %states11, i64 %idx16), !dbg !27
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ %call17, %else ], !dbg !27
  br label %for.inc, !dbg !27
}

declare i64 @ProcessFfiManager.__field_get_worker_states(i64)

declare i64 @ProcessFfiManager.__field_set_worker_states(i64, i64)

define i64 @process_ffi_shmem_addr(ptr %0, i64 %1) !dbg !29 {
entry:
  %mgr = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %mgr, align 8, !dbg !28
  %worker_id = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %worker_id, align 8, !dbg !28
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !32
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !32
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !32
  %call = call i64 @List.len(i64 %fget), !dbg !32
  %i = alloca i64, align 8, !dbg !32
  store i64 0, ptr %i, align 8, !dbg !32
  br label %for.cond, !dbg !32

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !32
  %cmp = icmp slt i64 %i2, %call, !dbg !32
  br i1 %cmp, label %for.body, label %for.end, !dbg !32

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !32
  %xm.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !32
  %fget5 = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr4), !dbg !32
  %i6 = load i64, ptr %i, align 8, !dbg !32
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !32
  %worker_id7 = load i64, ptr %worker_id, align 8, !dbg !32
  %eq = icmp eq i64 %idx, %worker_id7, !dbg !32
  %eq.i64 = zext i1 %eq to i64, !dbg !32
  %cond = trunc i64 %eq.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !33
  %i.next = add i64 %i.cur, 1, !dbg !33
  store i64 %i.next, ptr %i, align 8, !dbg !33
  br label %for.cond, !dbg !33

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !34

then:                                             ; preds = %for.body
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !35
  %xm.ptr9 = inttoptr i64 %mgr8 to ptr, !dbg !35
  %fget10 = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr9), !dbg !35
  %i11 = load i64, ptr %i, align 8, !dbg !35
  %idx12 = call i64 @List.__index(i64 %fget10, i64 %i11), !dbg !35
  %h = alloca i64, align 8, !dbg !35
  store i64 %idx12, ptr %h, align 8, !dbg !35
    #dbg_declare(ptr %h, !31, !DIExpression(), !36)
  %call13 = call i64 @worker_handle_shmem_addr(i64 %idx12), !dbg !33
  ret i64 %call13, !dbg !33

else:                                             ; preds = %for.body
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  br label %for.inc, !dbg !33
}

declare i64 @worker_handle_shmem_addr(i64)

define i64 @process_ffi_shmem_size(ptr %0, i64 %1) !dbg !37 {
entry:
  %mgr = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %mgr, align 8, !dbg !34
  %worker_id = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %worker_id, align 8, !dbg !34
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !38
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !38
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !38
  %call = call i64 @List.len(i64 %fget), !dbg !38
  %i = alloca i64, align 8, !dbg !38
  store i64 0, ptr %i, align 8, !dbg !38
  br label %for.cond, !dbg !38

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !38
  %cmp = icmp slt i64 %i2, %call, !dbg !38
  br i1 %cmp, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !38
  %xm.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !38
  %fget5 = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr4), !dbg !38
  %i6 = load i64, ptr %i, align 8, !dbg !38
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !38
  %worker_id7 = load i64, ptr %worker_id, align 8, !dbg !38
  %eq = icmp eq i64 %idx, %worker_id7, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !39
  %i.next = add i64 %i.cur, 1, !dbg !39
  store i64 %i.next, ptr %i, align 8, !dbg !39
  br label %for.cond, !dbg !39

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !40

then:                                             ; preds = %for.body
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !39
  %call9 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr8), !dbg !39
  %call10 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %call9), !dbg !39
  ret i64 %call10, !dbg !39

else:                                             ; preds = %for.body
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  br label %for.inc, !dbg !39
}

declare i64 @WorkerConfig.__field_get_shmem_size_bytes(i64)

define i64 @process_ffi_worker_pid(ptr %0, i64 %1) !dbg !41 {
entry:
  %mgr = alloca ptr, align 8, !dbg !40
  store ptr %0, ptr %mgr, align 8, !dbg !40
  %worker_id = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %worker_id, align 8, !dbg !40
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !44
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !44
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !44
  %call = call i64 @List.len(i64 %fget), !dbg !44
  %i = alloca i64, align 8, !dbg !44
  store i64 0, ptr %i, align 8, !dbg !44
  br label %for.cond, !dbg !44

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !44
  %cmp = icmp slt i64 %i2, %call, !dbg !44
  br i1 %cmp, label %for.body, label %for.end, !dbg !44

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !44
  %xm.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !44
  %fget5 = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr4), !dbg !44
  %i6 = load i64, ptr %i, align 8, !dbg !44
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !44
  %worker_id7 = load i64, ptr %worker_id, align 8, !dbg !44
  %eq = icmp eq i64 %idx, %worker_id7, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !45
  %i.next = add i64 %i.cur, 1, !dbg !45
  store i64 %i.next, ptr %i, align 8, !dbg !45
  br label %for.cond, !dbg !45

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !46

then:                                             ; preds = %for.body
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !47
  %xm.ptr9 = inttoptr i64 %mgr8 to ptr, !dbg !47
  %fget10 = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr9), !dbg !47
  %i11 = load i64, ptr %i, align 8, !dbg !47
  %idx12 = call i64 @List.__index(i64 %fget10, i64 %i11), !dbg !47
  %h = alloca i64, align 8, !dbg !47
  store i64 %idx12, ptr %h, align 8, !dbg !47
    #dbg_declare(ptr %h, !43, !DIExpression(), !48)
  %call13 = call i64 @worker_handle_pid(i64 %idx12), !dbg !45
  ret i64 %call13, !dbg !45

else:                                             ; preds = %for.body
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  br label %for.inc, !dbg !45
}

declare i64 @worker_handle_pid(i64)

define i1 @process_ffi_signal_worker(ptr %0, i64 %1, i64 %2) !dbg !49 {
entry:
  %mgr = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %mgr, align 8, !dbg !46
  %worker_id = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %worker_id, align 8, !dbg !46
  %val = alloca i64, align 8, !dbg !46
  store i64 %2, ptr %val, align 8, !dbg !46
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !53
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !53
  %a.ptr = inttoptr i64 %mgr1 to ptr, !dbg !53
  %call = call i64 @worker_index(ptr %a.ptr, i64 %worker_id2), !dbg !53
  %idx = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %idx, align 8, !dbg !53
    #dbg_declare(ptr %idx, !51, !DIExpression(), !54)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !53
  %a.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !53
  %call5 = call i1 @index_invalid(ptr %a.ptr4, i64 %call), !dbg !53
  %p.nat = zext i1 %call5 to i64, !dbg !53
  %cond = trunc i64 %p.nat to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret i1 false, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %mgr6 = load i64, ptr %mgr, align 8, !dbg !56
  %xm.ptr = inttoptr i64 %mgr6 to ptr, !dbg !56
  %fget = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr), !dbg !56
  %idx7 = call i64 @List.__index(i64 %fget, i64 %call), !dbg !56
  %h = alloca i64, align 8, !dbg !56
  store i64 %idx7, ptr %h, align 8, !dbg !56
    #dbg_declare(ptr %h, !52, !DIExpression(), !57)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !58
  %xm.ptr9 = inttoptr i64 %mgr8 to ptr, !dbg !58
  %fget10 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr9), !dbg !58
  %val11 = load i64, ptr %val, align 8, !dbg !58
  %call12 = call i64 @worker_spawner_signal_worker(i64 %fget10, i64 %idx7, i64 %val11), !dbg !58
  %r.i1 = trunc i64 %call12 to i1, !dbg !58
  ret i1 %r.i1, !dbg !58
}

declare i64 @worker_spawner_signal_worker(i64, i64, i64)

declare i64 @ProcessFfiManager.__field_get_spawner(i64)

define i64 @process_ffi_wait_for_worker(ptr %0, i64 %1) !dbg !59 {
entry:
  %mgr = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %mgr, align 8, !dbg !58
  %worker_id = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %worker_id, align 8, !dbg !58
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !63
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !63
  %a.ptr = inttoptr i64 %mgr1 to ptr, !dbg !63
  %call = call i64 @worker_index(ptr %a.ptr, i64 %worker_id2), !dbg !63
  %idx = alloca i64, align 8, !dbg !63
  store i64 %call, ptr %idx, align 8, !dbg !63
    #dbg_declare(ptr %idx, !61, !DIExpression(), !64)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !63
  %a.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !63
  %call5 = call i1 @index_invalid(ptr %a.ptr4, i64 %call), !dbg !63
  %p.nat = zext i1 %call5 to i64, !dbg !63
  %cond = trunc i64 %p.nat to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  ret i64 -1, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %mgr6 = load i64, ptr %mgr, align 8, !dbg !66
  %xm.ptr = inttoptr i64 %mgr6 to ptr, !dbg !66
  %fget = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr), !dbg !66
  %idx7 = call i64 @List.__index(i64 %fget, i64 %call), !dbg !66
  %h = alloca i64, align 8, !dbg !66
  store i64 %idx7, ptr %h, align 8, !dbg !66
    #dbg_declare(ptr %h, !62, !DIExpression(), !67)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !68
  %xm.ptr9 = inttoptr i64 %mgr8 to ptr, !dbg !68
  %fget10 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr9), !dbg !68
  %call11 = call i64 @worker_spawner_wait_for_worker(i64 %fget10, i64 %idx7), !dbg !68
  ret i64 %call11, !dbg !68
}

declare i64 @worker_spawner_wait_for_worker(i64, i64)

define i1 @process_ffi_signal_parent(ptr %0, i64 %1, i64 %2) !dbg !69 {
entry:
  %mgr = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %mgr, align 8, !dbg !68
  %worker_id = alloca i64, align 8, !dbg !68
  store i64 %1, ptr %worker_id, align 8, !dbg !68
  %val = alloca i64, align 8, !dbg !68
  store i64 %2, ptr %val, align 8, !dbg !68
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !73
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !73
  %a.ptr = inttoptr i64 %mgr1 to ptr, !dbg !73
  %call = call i64 @worker_index(ptr %a.ptr, i64 %worker_id2), !dbg !73
  %idx = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %idx, align 8, !dbg !73
    #dbg_declare(ptr %idx, !71, !DIExpression(), !74)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !73
  %a.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !73
  %call5 = call i1 @index_invalid(ptr %a.ptr4, i64 %call), !dbg !73
  %p.nat = zext i1 %call5 to i64, !dbg !73
  %cond = trunc i64 %p.nat to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i1 false, !dbg !75

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %mgr6 = load i64, ptr %mgr, align 8, !dbg !76
  %xm.ptr = inttoptr i64 %mgr6 to ptr, !dbg !76
  %fget = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr), !dbg !76
  %idx7 = call i64 @List.__index(i64 %fget, i64 %call), !dbg !76
  %h = alloca i64, align 8, !dbg !76
  store i64 %idx7, ptr %h, align 8, !dbg !76
    #dbg_declare(ptr %h, !72, !DIExpression(), !77)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !78
  %xm.ptr9 = inttoptr i64 %mgr8 to ptr, !dbg !78
  %fget10 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr9), !dbg !78
  %val11 = load i64, ptr %val, align 8, !dbg !78
  %call12 = call i64 @worker_spawner_signal_parent(i64 %fget10, i64 %idx7, i64 %val11), !dbg !78
  %r.i1 = trunc i64 %call12 to i1, !dbg !78
  ret i1 %r.i1, !dbg !78
}

declare i64 @worker_spawner_signal_parent(i64, i64, i64)

define i64 @process_ffi_wait_for_parent(ptr %0, i64 %1) !dbg !79 {
entry:
  %mgr = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %mgr, align 8, !dbg !78
  %worker_id = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %worker_id, align 8, !dbg !78
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !83
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !83
  %a.ptr = inttoptr i64 %mgr1 to ptr, !dbg !83
  %call = call i64 @worker_index(ptr %a.ptr, i64 %worker_id2), !dbg !83
  %idx = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %idx, align 8, !dbg !83
    #dbg_declare(ptr %idx, !81, !DIExpression(), !84)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !83
  %a.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !83
  %call5 = call i1 @index_invalid(ptr %a.ptr4, i64 %call), !dbg !83
  %p.nat = zext i1 %call5 to i64, !dbg !83
  %cond = trunc i64 %p.nat to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  ret i64 -1, !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %mgr6 = load i64, ptr %mgr, align 8, !dbg !86
  %xm.ptr = inttoptr i64 %mgr6 to ptr, !dbg !86
  %fget = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr), !dbg !86
  %idx7 = call i64 @List.__index(i64 %fget, i64 %call), !dbg !86
  %h = alloca i64, align 8, !dbg !86
  store i64 %idx7, ptr %h, align 8, !dbg !86
    #dbg_declare(ptr %h, !82, !DIExpression(), !87)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !88
  %xm.ptr9 = inttoptr i64 %mgr8 to ptr, !dbg !88
  %fget10 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr9), !dbg !88
  %call11 = call i64 @worker_spawner_wait_for_parent(i64 %fget10, i64 %idx7), !dbg !88
  ret i64 %call11, !dbg !88
}

declare i64 @worker_spawner_wait_for_parent(i64, i64)

define i1 @process_ffi_spawn_worker(ptr %0, i64 %1) !dbg !89 {
entry:
  %mgr = alloca ptr, align 8, !dbg !88
  store ptr %0, ptr %mgr, align 8, !dbg !88
  %worker_id = alloca i64, align 8, !dbg !88
  store i64 %1, ptr %worker_id, align 8, !dbg !88
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !88
  %call = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr1), !dbg !88
  %call2 = call i64 @WorkerConfig.__field_get_worker_binary_path(i64 %call), !dbg !88
  %streq = call i64 @str_eq(i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !88
  %cond = trunc i64 %streq to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  ret i1 false, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !96
  %worker_id4 = load i64, ptr %worker_id, align 8, !dbg !96
  %a.ptr = inttoptr i64 %mgr3 to ptr, !dbg !96
  %call5 = call i64 @worker_index(ptr %a.ptr, i64 %worker_id4), !dbg !96
  %idx = alloca i64, align 8, !dbg !96
  store i64 %call5, ptr %idx, align 8, !dbg !96
    #dbg_declare(ptr %idx, !91, !DIExpression(), !97)
  %mgr6 = load i64, ptr %mgr, align 8, !dbg !96
  %a.ptr7 = inttoptr i64 %mgr6 to ptr, !dbg !96
  %call8 = call i1 @index_invalid(ptr %a.ptr7, i64 %call5), !dbg !96
  %p.nat = zext i1 %call8 to i64, !dbg !96
  %cond9 = trunc i64 %p.nat to i1, !dbg !96
  br i1 %cond9, label %then10, label %else11, !dbg !96

then10:                                           ; preds = %merge
  ret i1 false, !dbg !98

else11:                                           ; preds = %merge
  br label %merge12, !dbg !98

merge12:                                          ; preds = %else11
  %mgr13 = load i64, ptr %mgr, align 8, !dbg !99
  %xm.ptr = inttoptr i64 %mgr13 to ptr, !dbg !99
  %fget = call i64 @ProcessFfiManager.__field_get_config(ptr %xm.ptr), !dbg !99
  %call14 = call i64 @spawner_cfg_from_worker_config(i64 %fget), !dbg !99
  %cfg = alloca i64, align 8, !dbg !99
  store i64 %call14, ptr %cfg, align 8, !dbg !99
    #dbg_declare(ptr %cfg, !92, !DIExpression(), !100)
  %handle = alloca i64, align 8, !dbg !101
  %call15 = call i64 @worker_handle_zero(), !dbg !101
  store i64 %call15, ptr %handle, align 8, !dbg !101
    #dbg_declare(ptr %handle, !93, !DIExpression(), !102)
  %mgr16 = load i64, ptr %mgr, align 8, !dbg !103
  %xm.ptr17 = inttoptr i64 %mgr16 to ptr, !dbg !103
  %fget18 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr17), !dbg !103
  %handle19 = load i64, ptr %handle, align 8, !dbg !103
  %call20 = call i64 @worker_spawner_spawn(i64 %fget18, i64 %call14, i64 %handle19), !dbg !103
  %rc = alloca i64, align 8, !dbg !103
  store i64 %call20, ptr %rc, align 8, !dbg !103
    #dbg_declare(ptr %rc, !94, !DIExpression(), !104)
  %ne = icmp ne i64 %call20, 0, !dbg !103
  %ne.i64 = zext i1 %ne to i64, !dbg !103
  %cond21 = trunc i64 %ne.i64 to i1, !dbg !103
  br i1 %cond21, label %then22, label %else23, !dbg !103

then22:                                           ; preds = %merge12
  %mgr25 = load i64, ptr %mgr, align 8, !dbg !103
  %worker_id26 = load i64, ptr %worker_id, align 8, !dbg !103
  %a.ptr27 = inttoptr i64 %mgr25 to ptr, !dbg !103
  call void @mark_terminated(ptr %a.ptr27, i64 %worker_id26), !dbg !103
  ret i1 false, !dbg !105

else23:                                           ; preds = %merge12
  br label %merge24, !dbg !105

merge24:                                          ; preds = %else23
  %mgr28 = load i64, ptr %mgr, align 8, !dbg !105
  %worker_id29 = load i64, ptr %worker_id, align 8, !dbg !105
  %handle30 = load i64, ptr %handle, align 8, !dbg !105
  %a.ptr31 = inttoptr i64 %mgr28 to ptr, !dbg !105
  %a.ptr32 = inttoptr i64 %handle30 to ptr, !dbg !105
  call void @write_handle_at(ptr %a.ptr31, i64 %worker_id29, ptr %a.ptr32), !dbg !105
  ret i1 true, !dbg !106
}

declare i64 @WorkerConfig.__field_get_worker_binary_path(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @spawner_cfg_from_worker_config(i64)

declare i64 @worker_handle_zero()

declare i64 @worker_spawner_spawn(i64, i64, i64)

define i1 @process_ffi_kill_worker(ptr %0, i64 %1) !dbg !107 {
entry:
  %mgr = alloca ptr, align 8, !dbg !106
  store ptr %0, ptr %mgr, align 8, !dbg !106
  %worker_id = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %worker_id, align 8, !dbg !106
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !112
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !112
  %a.ptr = inttoptr i64 %mgr1 to ptr, !dbg !112
  %call = call i64 @worker_index(ptr %a.ptr, i64 %worker_id2), !dbg !112
  %idx = alloca i64, align 8, !dbg !112
  store i64 %call, ptr %idx, align 8, !dbg !112
    #dbg_declare(ptr %idx, !109, !DIExpression(), !113)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !112
  %a.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !112
  %call5 = call i1 @index_invalid(ptr %a.ptr4, i64 %call), !dbg !112
  %p.nat = zext i1 %call5 to i64, !dbg !112
  %cond = trunc i64 %p.nat to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

then:                                             ; preds = %entry
  ret i1 false, !dbg !114

else:                                             ; preds = %entry
  br label %merge, !dbg !114

merge:                                            ; preds = %else
  %h = alloca i64, align 8, !dbg !115
  %mgr6 = load i64, ptr %mgr, align 8, !dbg !115
  %xm.ptr = inttoptr i64 %mgr6 to ptr, !dbg !115
  %fget = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr), !dbg !115
  %idx7 = call i64 @List.__index(i64 %fget, i64 %call), !dbg !115
  store i64 %idx7, ptr %h, align 8, !dbg !115
    #dbg_declare(ptr %h, !110, !DIExpression(), !116)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !117
  %call9 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr8), !dbg !117
  %call10 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %call9), !dbg !117
  %size = alloca i64, align 8, !dbg !117
  store i64 %call10, ptr %size, align 8, !dbg !117
    #dbg_declare(ptr %size, !111, !DIExpression(), !118)
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !117
  %xm.ptr12 = inttoptr i64 %mgr11 to ptr, !dbg !117
  %fget13 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr12), !dbg !117
  %h14 = load i64, ptr %h, align 8, !dbg !117
  %call15 = call i64 @worker_spawner_kill(i64 %fget13, i64 %h14, i64 %call10), !dbg !117
  %mgr16 = load i64, ptr %mgr, align 8, !dbg !117
  %worker_id17 = load i64, ptr %worker_id, align 8, !dbg !117
  %h18 = load i64, ptr %h, align 8, !dbg !117
  %a.ptr19 = inttoptr i64 %mgr16 to ptr, !dbg !117
  %a.ptr20 = inttoptr i64 %h18 to ptr, !dbg !117
  call void @write_handle_at(ptr %a.ptr19, i64 %worker_id17, ptr %a.ptr20), !dbg !117
  %mgr21 = load i64, ptr %mgr, align 8, !dbg !117
  %worker_id22 = load i64, ptr %worker_id, align 8, !dbg !117
  %a.ptr23 = inttoptr i64 %mgr21 to ptr, !dbg !117
  call void @mark_terminated(ptr %a.ptr23, i64 %worker_id22), !dbg !117
  ret i1 true, !dbg !119
}

declare i64 @worker_spawner_kill(i64, i64, i64)

define i1 @process_ffi_destroy_pool(ptr %0) !dbg !120 {
entry:
  %mgr = alloca ptr, align 8, !dbg !119
  store ptr %0, ptr %mgr, align 8, !dbg !119
  %i = alloca i64, align 8, !dbg !125
  store i64 0, ptr %i, align 8, !dbg !125
    #dbg_declare(ptr %i, !122, !DIExpression(), !126)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !127
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !127
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !127
  %call = call i64 @List.len(i64 %fget), !dbg !127
  %n = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %n, align 8, !dbg !127
    #dbg_declare(ptr %n, !123, !DIExpression(), !128)
  br label %while.cond, !dbg !129

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !129
  %lt = icmp slt i64 %i2, %call, !dbg !129
  %lt.i64 = zext i1 %lt to i64, !dbg !129
  %cond = trunc i64 %lt.i64 to i1, !dbg !129
  br i1 %cond, label %while.body, label %while.end, !dbg !129

while.body:                                       ; preds = %while.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !130
  %xm.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !130
  %fget5 = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr4), !dbg !130
  %i6 = load i64, ptr %i, align 8, !dbg !130
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !130
  %id = alloca i64, align 8, !dbg !130
  store i64 %idx, ptr %id, align 8, !dbg !130
    #dbg_declare(ptr %id, !124, !DIExpression(), !131)
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !130
  %a.ptr = inttoptr i64 %mgr7 to ptr, !dbg !130
  %call8 = call i1 @process_ffi_kill_worker(ptr %a.ptr, i64 %idx), !dbg !130
  %p.nat = zext i1 %call8 to i64, !dbg !130
  %i9 = load i64, ptr %i, align 8, !dbg !132
  %add = add i64 %i9, 1, !dbg !132
  store i64 %add, ptr %i, align 8, !dbg !132
  br label %while.cond, !dbg !132

while.end:                                        ; preds = %while.cond
  %call10 = call i64 @List.new(), !dbg !133
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !133
  %xm.ptr12 = inttoptr i64 %mgr11 to ptr, !dbg !133
  %fset = call i64 @ProcessFfiManager.__field_set_worker_ids(ptr %xm.ptr12, i64 %call10), !dbg !133
  %call13 = call i64 @List.new(), !dbg !134
  %mgr14 = load i64, ptr %mgr, align 8, !dbg !134
  %xm.ptr15 = inttoptr i64 %mgr14 to ptr, !dbg !134
  %fset16 = call i64 @ProcessFfiManager.__field_set_worker_states(ptr %xm.ptr15, i64 %call13), !dbg !134
  %call17 = call i64 @List.new(), !dbg !135
  %mgr18 = load i64, ptr %mgr, align 8, !dbg !135
  %xm.ptr19 = inttoptr i64 %mgr18 to ptr, !dbg !135
  %fset20 = call i64 @ProcessFfiManager.__field_set_worker_restart_counts(ptr %xm.ptr19, i64 %call17), !dbg !135
  %call21 = call i64 @List.new(), !dbg !136
  %mgr22 = load i64, ptr %mgr, align 8, !dbg !136
  %xm.ptr23 = inttoptr i64 %mgr22 to ptr, !dbg !136
  %fset24 = call i64 @ProcessFfiManager.__field_set_worker_call_counts(ptr %xm.ptr23, i64 %call21), !dbg !136
  %call25 = call i64 @List.new(), !dbg !137
  %mgr26 = load i64, ptr %mgr, align 8, !dbg !137
  %xm.ptr27 = inttoptr i64 %mgr26 to ptr, !dbg !137
  %fset28 = call i64 @ProcessFfiManager.__field_set_worker_last_exit_codes(ptr %xm.ptr27, i64 %call25), !dbg !137
  %call29 = call i64 @List.new(), !dbg !138
  %mgr30 = load i64, ptr %mgr, align 8, !dbg !138
  %xm.ptr31 = inttoptr i64 %mgr30 to ptr, !dbg !138
  %fset32 = call i64 @ProcessFfiManager.__field_set_worker_last_signals(ptr %xm.ptr31, i64 %call29), !dbg !138
  %call33 = call i64 @List.new(), !dbg !139
  %mgr34 = load i64, ptr %mgr, align 8, !dbg !139
  %xm.ptr35 = inttoptr i64 %mgr34 to ptr, !dbg !139
  %fset36 = call i64 @ProcessFfiManager.__field_set_worker_handles(ptr %xm.ptr35, i64 %call33), !dbg !139
  %mgr37 = load i64, ptr %mgr, align 8, !dbg !140
  %xm.ptr38 = inttoptr i64 %mgr37 to ptr, !dbg !140
  %fset39 = call i64 @ProcessFfiManager.__field_set_is_initialized(ptr %xm.ptr38, i64 0), !dbg !140
  ret i1 true, !dbg !141
}

declare i64 @ProcessFfiManager.__field_set_worker_ids(i64, i64)

declare i64 @ProcessFfiManager.__field_set_worker_restart_counts(i64, i64)

declare i64 @ProcessFfiManager.__field_set_worker_call_counts(i64, i64)

declare i64 @ProcessFfiManager.__field_set_worker_last_exit_codes(i64, i64)

declare i64 @ProcessFfiManager.__field_set_worker_last_signals(i64, i64)

declare i64 @ProcessFfiManager.__field_set_is_initialized(i64, i64)

define i1 @process_ffi_cleanup_worker_resources(ptr %0, i64 %1) !dbg !142 {
entry:
  %mgr = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %mgr, align 8, !dbg !141
  %worker_id = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %worker_id, align 8, !dbg !141
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !147
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !147
  %a.ptr = inttoptr i64 %mgr1 to ptr, !dbg !147
  %call = call i64 @worker_index(ptr %a.ptr, i64 %worker_id2), !dbg !147
  %idx = alloca i64, align 8, !dbg !147
  store i64 %call, ptr %idx, align 8, !dbg !147
    #dbg_declare(ptr %idx, !144, !DIExpression(), !148)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !147
  %a.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !147
  %call5 = call i1 @index_invalid(ptr %a.ptr4, i64 %call), !dbg !147
  %p.nat = zext i1 %call5 to i64, !dbg !147
  %cond = trunc i64 %p.nat to i1, !dbg !147
  br i1 %cond, label %then, label %else, !dbg !147

then:                                             ; preds = %entry
  ret i1 false, !dbg !149

else:                                             ; preds = %entry
  br label %merge, !dbg !149

merge:                                            ; preds = %else
  %h = alloca i64, align 8, !dbg !150
  %mgr6 = load i64, ptr %mgr, align 8, !dbg !150
  %xm.ptr = inttoptr i64 %mgr6 to ptr, !dbg !150
  %fget = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr), !dbg !150
  %idx7 = call i64 @List.__index(i64 %fget, i64 %call), !dbg !150
  store i64 %idx7, ptr %h, align 8, !dbg !150
    #dbg_declare(ptr %h, !145, !DIExpression(), !151)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !152
  %call9 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr8), !dbg !152
  %call10 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %call9), !dbg !152
  %size = alloca i64, align 8, !dbg !152
  store i64 %call10, ptr %size, align 8, !dbg !152
    #dbg_declare(ptr %size, !146, !DIExpression(), !153)
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !152
  %xm.ptr12 = inttoptr i64 %mgr11 to ptr, !dbg !152
  %fget13 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr12), !dbg !152
  %h14 = load i64, ptr %h, align 8, !dbg !152
  %call15 = call i64 @worker_spawner_release_resources(i64 %fget13, i64 %h14, i64 %call10), !dbg !152
  %mgr16 = load i64, ptr %mgr, align 8, !dbg !152
  %worker_id17 = load i64, ptr %worker_id, align 8, !dbg !152
  %h18 = load i64, ptr %h, align 8, !dbg !152
  %a.ptr19 = inttoptr i64 %mgr16 to ptr, !dbg !152
  %a.ptr20 = inttoptr i64 %h18 to ptr, !dbg !152
  call void @write_handle_at(ptr %a.ptr19, i64 %worker_id17, ptr %a.ptr20), !dbg !152
  ret i1 true, !dbg !154
}

declare i64 @worker_spawner_release_resources(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/process_ffi_spawn.vl", directory: ".")
!2 = distinct !DISubprogram(name: "worker_index", linkageName: "worker_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 16, column: 5, scope: !2)
!6 = !DILocation(line: 17, column: 45, scope: !2)
!7 = !DILocation(line: 19, column: 5, scope: !2)
!8 = distinct !DISubprogram(name: "index_invalid", linkageName: "index_invalid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 23, column: 38, scope: !8)
!10 = !DILocation(line: 24, column: 5, scope: !8)
!11 = distinct !DISubprogram(name: "write_handle_at", linkageName: "write_handle_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13}
!13 = !DILocalVariable(name: "handles", scope: !11, file: !1, line: 28, type: !14)
!14 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!15 = !DILocation(line: 28, column: 5, scope: !11)
!16 = !DILocation(line: 28, scope: !11)
!17 = !DILocation(line: 29, column: 5, scope: !11)
!18 = !DILocation(line: 36, column: 24, scope: !11)
!19 = distinct !DISubprogram(name: "mark_terminated", linkageName: "mark_terminated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21, !22}
!21 = !DILocalVariable(name: "states", scope: !19, file: !1, line: 40, type: !14)
!22 = !DILocalVariable(name: "term_code", scope: !19, file: !1, line: 41, type: !14)
!23 = !DILocation(line: 40, column: 5, scope: !19)
!24 = !DILocation(line: 40, scope: !19)
!25 = !DILocation(line: 41, column: 5, scope: !19)
!26 = !DILocation(line: 41, scope: !19)
!27 = !DILocation(line: 42, column: 5, scope: !19)
!28 = !DILocation(line: 49, column: 23, scope: !19)
!29 = distinct !DISubprogram(name: "process_ffi_shmem_addr", linkageName: "process_ffi_shmem_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "h", scope: !29, file: !1, line: 59, type: !14)
!32 = !DILocation(line: 57, column: 5, scope: !29)
!33 = !DILocation(line: 60, column: 13, scope: !29)
!34 = !DILocation(line: 63, column: 5, scope: !29)
!35 = !DILocation(line: 59, column: 13, scope: !29)
!36 = !DILocation(line: 59, scope: !29)
!37 = distinct !DISubprogram(name: "process_ffi_shmem_size", linkageName: "process_ffi_shmem_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 67, column: 5, scope: !37)
!39 = !DILocation(line: 69, column: 13, scope: !37)
!40 = !DILocation(line: 72, column: 5, scope: !37)
!41 = distinct !DISubprogram(name: "process_ffi_worker_pid", linkageName: "process_ffi_worker_pid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "h", scope: !41, file: !1, line: 81, type: !14)
!44 = !DILocation(line: 79, column: 5, scope: !41)
!45 = !DILocation(line: 82, column: 13, scope: !41)
!46 = !DILocation(line: 85, column: 5, scope: !41)
!47 = !DILocation(line: 81, column: 13, scope: !41)
!48 = !DILocation(line: 81, scope: !41)
!49 = distinct !DISubprogram(name: "process_ffi_signal_worker", linkageName: "process_ffi_signal_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52}
!51 = !DILocalVariable(name: "idx", scope: !49, file: !1, line: 92, type: !14)
!52 = !DILocalVariable(name: "h", scope: !49, file: !1, line: 94, type: !14)
!53 = !DILocation(line: 92, column: 5, scope: !49)
!54 = !DILocation(line: 92, scope: !49)
!55 = !DILocation(line: 93, column: 34, scope: !49)
!56 = !DILocation(line: 94, column: 5, scope: !49)
!57 = !DILocation(line: 94, scope: !49)
!58 = !DILocation(line: 95, column: 5, scope: !49)
!59 = distinct !DISubprogram(name: "process_ffi_wait_for_worker", linkageName: "process_ffi_wait_for_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62}
!61 = !DILocalVariable(name: "idx", scope: !59, file: !1, line: 99, type: !14)
!62 = !DILocalVariable(name: "h", scope: !59, file: !1, line: 101, type: !14)
!63 = !DILocation(line: 99, column: 5, scope: !59)
!64 = !DILocation(line: 99, scope: !59)
!65 = !DILocation(line: 100, column: 34, scope: !59)
!66 = !DILocation(line: 101, column: 5, scope: !59)
!67 = !DILocation(line: 101, scope: !59)
!68 = !DILocation(line: 102, column: 5, scope: !59)
!69 = distinct !DISubprogram(name: "process_ffi_signal_parent", linkageName: "process_ffi_signal_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72}
!71 = !DILocalVariable(name: "idx", scope: !69, file: !1, line: 106, type: !14)
!72 = !DILocalVariable(name: "h", scope: !69, file: !1, line: 108, type: !14)
!73 = !DILocation(line: 106, column: 5, scope: !69)
!74 = !DILocation(line: 106, scope: !69)
!75 = !DILocation(line: 107, column: 34, scope: !69)
!76 = !DILocation(line: 108, column: 5, scope: !69)
!77 = !DILocation(line: 108, scope: !69)
!78 = !DILocation(line: 109, column: 5, scope: !69)
!79 = distinct !DISubprogram(name: "process_ffi_wait_for_parent", linkageName: "process_ffi_wait_for_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82}
!81 = !DILocalVariable(name: "idx", scope: !79, file: !1, line: 113, type: !14)
!82 = !DILocalVariable(name: "h", scope: !79, file: !1, line: 115, type: !14)
!83 = !DILocation(line: 113, column: 5, scope: !79)
!84 = !DILocation(line: 113, scope: !79)
!85 = !DILocation(line: 114, column: 34, scope: !79)
!86 = !DILocation(line: 115, column: 5, scope: !79)
!87 = !DILocation(line: 115, scope: !79)
!88 = !DILocation(line: 116, column: 5, scope: !79)
!89 = distinct !DISubprogram(name: "process_ffi_spawn_worker", linkageName: "process_ffi_spawn_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91, !92, !93, !94}
!91 = !DILocalVariable(name: "idx", scope: !89, file: !1, line: 128, type: !14)
!92 = !DILocalVariable(name: "cfg", scope: !89, file: !1, line: 131, type: !14)
!93 = !DILocalVariable(name: "handle", scope: !89, file: !1, line: 132, type: !14)
!94 = !DILocalVariable(name: "rc", scope: !89, file: !1, line: 133, type: !14)
!95 = !DILocation(line: 126, column: 9, scope: !89)
!96 = !DILocation(line: 128, column: 5, scope: !89)
!97 = !DILocation(line: 128, scope: !89)
!98 = !DILocation(line: 129, column: 34, scope: !89)
!99 = !DILocation(line: 131, column: 5, scope: !89)
!100 = !DILocation(line: 131, scope: !89)
!101 = !DILocation(line: 132, column: 5, scope: !89)
!102 = !DILocation(line: 132, scope: !89)
!103 = !DILocation(line: 133, column: 5, scope: !89)
!104 = !DILocation(line: 133, scope: !89)
!105 = !DILocation(line: 137, column: 9, scope: !89)
!106 = !DILocation(line: 140, column: 5, scope: !89)
!107 = distinct !DISubprogram(name: "process_ffi_kill_worker", linkageName: "process_ffi_kill_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110, !111}
!109 = !DILocalVariable(name: "idx", scope: !107, file: !1, line: 147, type: !14)
!110 = !DILocalVariable(name: "h", scope: !107, file: !1, line: 150, type: !14)
!111 = !DILocalVariable(name: "size", scope: !107, file: !1, line: 151, type: !14)
!112 = !DILocation(line: 147, column: 5, scope: !107)
!113 = !DILocation(line: 147, scope: !107)
!114 = !DILocation(line: 148, column: 34, scope: !107)
!115 = !DILocation(line: 150, column: 5, scope: !107)
!116 = !DILocation(line: 150, scope: !107)
!117 = !DILocation(line: 151, column: 5, scope: !107)
!118 = !DILocation(line: 151, scope: !107)
!119 = !DILocation(line: 155, column: 5, scope: !107)
!120 = distinct !DISubprogram(name: "process_ffi_destroy_pool", linkageName: "process_ffi_destroy_pool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123, !124}
!122 = !DILocalVariable(name: "i", scope: !120, file: !1, line: 163, type: !14)
!123 = !DILocalVariable(name: "n", scope: !120, file: !1, line: 164, type: !14)
!124 = !DILocalVariable(name: "id", scope: !120, file: !1, line: 166, type: !14)
!125 = !DILocation(line: 163, column: 5, scope: !120)
!126 = !DILocation(line: 163, scope: !120)
!127 = !DILocation(line: 164, column: 5, scope: !120)
!128 = !DILocation(line: 164, scope: !120)
!129 = !DILocation(line: 165, column: 5, scope: !120)
!130 = !DILocation(line: 166, column: 9, scope: !120)
!131 = !DILocation(line: 166, scope: !120)
!132 = !DILocation(line: 168, column: 11, scope: !120)
!133 = !DILocation(line: 170, column: 20, scope: !120)
!134 = !DILocation(line: 171, column: 23, scope: !120)
!135 = !DILocation(line: 172, column: 31, scope: !120)
!136 = !DILocation(line: 173, column: 28, scope: !120)
!137 = !DILocation(line: 174, column: 32, scope: !120)
!138 = !DILocation(line: 175, column: 29, scope: !120)
!139 = !DILocation(line: 176, column: 24, scope: !120)
!140 = !DILocation(line: 177, column: 24, scope: !120)
!141 = !DILocation(line: 178, column: 5, scope: !120)
!142 = distinct !DISubprogram(name: "process_ffi_cleanup_worker_resources", linkageName: "process_ffi_cleanup_worker_resources", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144, !145, !146}
!144 = !DILocalVariable(name: "idx", scope: !142, file: !1, line: 188, type: !14)
!145 = !DILocalVariable(name: "h", scope: !142, file: !1, line: 191, type: !14)
!146 = !DILocalVariable(name: "size", scope: !142, file: !1, line: 192, type: !14)
!147 = !DILocation(line: 188, column: 5, scope: !142)
!148 = !DILocation(line: 188, scope: !142)
!149 = !DILocation(line: 189, column: 34, scope: !142)
!150 = !DILocation(line: 191, column: 5, scope: !142)
!151 = !DILocation(line: 191, scope: !142)
!152 = !DILocation(line: 192, column: 5, scope: !142)
!153 = !DILocation(line: 192, scope: !142)
!154 = !DILocation(line: 195, column: 5, scope: !142)
