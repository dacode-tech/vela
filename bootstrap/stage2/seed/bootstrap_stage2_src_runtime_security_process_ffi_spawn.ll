; ModuleID = 'bootstrap/stage2/src/runtime/security/process_ffi_spawn.vl'
source_filename = "bootstrap/stage2/src/runtime/security/process_ffi_spawn.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer

define internal i64 @worker_index(i64 %0, i64 %1) !dbg !2 {
entry:
  %mgr = alloca i64, align 8
  store i64 %0, ptr %mgr, align 8
  %worker_id = alloca i64, align 8
  store i64 %1, ptr %worker_id, align 8
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %worker_ids = load i64, ptr %field, align 8, !dbg !5
  %call = call i64 @List.len(i64 %worker_ids), !dbg !5
  %i = alloca i64, align 8, !dbg !5
  store i64 0, ptr %i, align 8, !dbg !5
  br label %for.cond, !dbg !5

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !5
  %cmp = icmp slt i64 %i2, %call, !dbg !5
  br i1 %cmp, label %for.body, label %for.end, !dbg !5

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !5, !tbaa !6
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !5
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !5
  %i7 = load i64, ptr %i, align 8, !dbg !5, !tbaa !6
  %idx = call i64 @List.__index(i64 %worker_ids6, i64 %i7), !dbg !5
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !5, !tbaa !6
  %eq = icmp eq i64 %idx, %worker_id8, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !10
  %i.next = add i64 %i.cur, 1, !dbg !10
  store i64 %i.next, ptr %i, align 8, !dbg !10
  br label %for.cond, !dbg !10

for.end:                                          ; preds = %for.cond
  %mgr10 = load i64, ptr %mgr, align 8, !dbg !11, !tbaa !6
  %call11 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr10), !dbg !11
  %call12 = call i64 @WorkerConfig.__field_get_pool_size(i64 %call11), !dbg !11
  ret i64 %call12, !dbg !11

then:                                             ; preds = %for.body
  %i9 = load i64, ptr %i, align 8, !dbg !10, !tbaa !6
  ret i64 %i9, !dbg !10

else:                                             ; preds = %for.body
  br label %merge, !dbg !10

merge:                                            ; preds = %else
  br label %for.inc, !dbg !10
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @WorkerConfig.__field_get_pool_size(i64)

declare i64 @ProcessFfiManager.__field_get_config(i64)

define internal i64 @index_invalid(i64 %0, i64 %1) !dbg !12 {
entry:
  %mgr = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %mgr, align 8, !dbg !11
  %idx = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %idx, align 8, !dbg !11
  %idx1 = load i64, ptr %idx, align 8, !dbg !11, !tbaa !6
  %mgr2 = load i64, ptr %mgr, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %mgr2 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %worker_ids = load i64, ptr %field, align 8, !dbg !11
  %call = call i64 @List.len(i64 %worker_ids), !dbg !11
  %ge = icmp sge i64 %idx1, %call, !dbg !11
  %ge.i64 = zext i1 %ge to i64, !dbg !11
  %cond = trunc i64 %ge.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  ret i64 1, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  ret i64 0, !dbg !14
}

define internal i64 @write_handle_at(i64 %0, i64 %1, i64 %2) !dbg !15 {
entry:
  %mgr = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %mgr, align 8, !dbg !14
  %worker_id = alloca i64, align 8, !dbg !14
  store i64 %1, ptr %worker_id, align 8, !dbg !14
  %h = alloca i64, align 8, !dbg !14
  store i64 %2, ptr %h, align 8, !dbg !14
  %handles = alloca i64, align 8, !dbg !19
  %call = call i64 @List.new(), !dbg !19
  store i64 %call, ptr %handles, align 8, !dbg !19, !tbaa !6
    #dbg_declare(ptr %handles, !17, !DIExpression(), !20)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !21, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %worker_ids = load i64, ptr %field, align 8, !dbg !21
  %call2 = call i64 @List.len(i64 %worker_ids), !dbg !21
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21
  br label %for.cond, !dbg !21

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !21
  %cmp = icmp slt i64 %i3, %call2, !dbg !21
  br i1 %cmp, label %for.body, label %for.end, !dbg !21

for.body:                                         ; preds = %for.cond
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !21, !tbaa !6
  %s.ptr5 = inttoptr i64 %mgr4 to ptr, !dbg !21
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !21
  %worker_ids7 = load i64, ptr %field6, align 8, !dbg !21
  %i8 = load i64, ptr %i, align 8, !dbg !21, !tbaa !6
  %idx = call i64 @List.__index(i64 %worker_ids7, i64 %i8), !dbg !21
  %worker_id9 = load i64, ptr %worker_id, align 8, !dbg !21, !tbaa !6
  %eq = icmp eq i64 %idx, %worker_id9, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !21
  %i.next = add i64 %i.cur, 1, !dbg !21
  store i64 %i.next, ptr %i, align 8, !dbg !21
  br label %for.cond, !dbg !21

for.end:                                          ; preds = %for.cond
  %handles20 = load i64, ptr %handles, align 8, !dbg !22, !tbaa !6
  %mgr21 = load i64, ptr %mgr, align 8, !dbg !22, !tbaa !6
  %s.ptr22 = inttoptr i64 %mgr21 to ptr, !dbg !22
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 6, !dbg !22
  store i64 %handles20, ptr %field23, align 8, !dbg !22
  ret i64 %handles20, !dbg !22

then:                                             ; preds = %for.body
  %handles10 = load i64, ptr %handles, align 8, !dbg !21, !tbaa !6
  %h11 = load i64, ptr %h, align 8, !dbg !21, !tbaa !6
  %call12 = call i64 @List.push(i64 %handles10, i64 %h11), !dbg !21
  br label %merge, !dbg !21

else:                                             ; preds = %for.body
  %handles13 = load i64, ptr %handles, align 8, !dbg !21, !tbaa !6
  %mgr14 = load i64, ptr %mgr, align 8, !dbg !21, !tbaa !6
  %s.ptr15 = inttoptr i64 %mgr14 to ptr, !dbg !21
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 6, !dbg !21
  %worker_handles = load i64, ptr %field16, align 8, !dbg !21
  %i17 = load i64, ptr %i, align 8, !dbg !21, !tbaa !6
  %idx18 = call i64 @List.__index(i64 %worker_handles, i64 %i17), !dbg !21
  %call19 = call i64 @List.push(i64 %handles13, i64 %idx18), !dbg !21
  br label %merge, !dbg !21

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ %call19, %else ], !dbg !21
  br label %for.inc, !dbg !21
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal i64 @mark_terminated(i64 %0, i64 %1) !dbg !23 {
entry:
  %mgr = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %mgr, align 8, !dbg !22
  %worker_id = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %worker_id, align 8, !dbg !22
  %states = alloca i64, align 8, !dbg !27
  %call = call i64 @List.new(), !dbg !27
  store i64 %call, ptr %states, align 8, !dbg !27, !tbaa !6
    #dbg_declare(ptr %states, !25, !DIExpression(), !28)
  %term_code = alloca i64, align 8, !dbg !29
  store i64 4, ptr %term_code, align 8, !dbg !29
    #dbg_declare(ptr %term_code, !26, !DIExpression(), !30)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !31, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %worker_ids = load i64, ptr %field, align 8, !dbg !31
  %call2 = call i64 @List.len(i64 %worker_ids), !dbg !31
  %i = alloca i64, align 8, !dbg !31
  store i64 0, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !31
  %cmp = icmp slt i64 %i3, %call2, !dbg !31
  br i1 %cmp, label %for.body, label %for.end, !dbg !31

for.body:                                         ; preds = %for.cond
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !31, !tbaa !6
  %s.ptr5 = inttoptr i64 %mgr4 to ptr, !dbg !31
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !31
  %worker_ids7 = load i64, ptr %field6, align 8, !dbg !31
  %i8 = load i64, ptr %i, align 8, !dbg !31, !tbaa !6
  %idx = call i64 @List.__index(i64 %worker_ids7, i64 %i8), !dbg !31
  %worker_id9 = load i64, ptr %worker_id, align 8, !dbg !31, !tbaa !6
  %eq = icmp eq i64 %idx, %worker_id9, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !31
  %i.next = add i64 %i.cur, 1, !dbg !31
  store i64 %i.next, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.end:                                          ; preds = %for.cond
  %states19 = load i64, ptr %states, align 8, !dbg !32, !tbaa !6
  %mgr20 = load i64, ptr %mgr, align 8, !dbg !32, !tbaa !6
  %s.ptr21 = inttoptr i64 %mgr20 to ptr, !dbg !32
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !32
  store i64 %states19, ptr %field22, align 8, !dbg !32
  ret i64 %states19, !dbg !32

then:                                             ; preds = %for.body
  %states10 = load i64, ptr %states, align 8, !dbg !31, !tbaa !6
  %call11 = call i64 @List.push(i64 %states10, i64 4), !dbg !31
  br label %merge, !dbg !31

else:                                             ; preds = %for.body
  %states12 = load i64, ptr %states, align 8, !dbg !31, !tbaa !6
  %mgr13 = load i64, ptr %mgr, align 8, !dbg !31, !tbaa !6
  %s.ptr14 = inttoptr i64 %mgr13 to ptr, !dbg !31
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !31
  %worker_states = load i64, ptr %field15, align 8, !dbg !31
  %i16 = load i64, ptr %i, align 8, !dbg !31, !tbaa !6
  %idx17 = call i64 @List.__index(i64 %worker_states, i64 %i16), !dbg !31
  %call18 = call i64 @List.push(i64 %states12, i64 %idx17), !dbg !31
  br label %merge, !dbg !31

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call11, %then ], [ %call18, %else ], !dbg !31
  br label %for.inc, !dbg !31
}

define i64 @process_ffi_shmem_addr(i64 %0, i64 %1) !dbg !33 {
entry:
  %mgr = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %mgr, align 8, !dbg !32
  %worker_id = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %worker_id, align 8, !dbg !32
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !36, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !36
  %worker_ids = load i64, ptr %field, align 8, !dbg !36
  %call = call i64 @List.len(i64 %worker_ids), !dbg !36
  %i = alloca i64, align 8, !dbg !36
  store i64 0, ptr %i, align 8, !dbg !36
  br label %for.cond, !dbg !36

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !36
  %cmp = icmp slt i64 %i2, %call, !dbg !36
  br i1 %cmp, label %for.body, label %for.end, !dbg !36

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !36, !tbaa !6
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !36
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !36
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !36
  %i7 = load i64, ptr %i, align 8, !dbg !36, !tbaa !6
  %idx = call i64 @List.__index(i64 %worker_ids6, i64 %i7), !dbg !36
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !36, !tbaa !6
  %eq = icmp eq i64 %idx, %worker_id8, !dbg !36
  %eq.i64 = zext i1 %eq to i64, !dbg !36
  %cond = trunc i64 %eq.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !37
  %i.next = add i64 %i.cur, 1, !dbg !37
  store i64 %i.next, ptr %i, align 8, !dbg !37
  br label %for.cond, !dbg !37

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !38

then:                                             ; preds = %for.body
  %mgr9 = load i64, ptr %mgr, align 8, !dbg !39, !tbaa !6
  %s.ptr10 = inttoptr i64 %mgr9 to ptr, !dbg !39
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !39
  %worker_handles = load i64, ptr %field11, align 8, !dbg !39
  %i12 = load i64, ptr %i, align 8, !dbg !39, !tbaa !6
  %idx13 = call i64 @List.__index(i64 %worker_handles, i64 %i12), !dbg !39
  %h = alloca i64, align 8, !dbg !39
  store i64 %idx13, ptr %h, align 8, !dbg !39
    #dbg_declare(ptr %h, !35, !DIExpression(), !40)
  %call14 = call i64 @worker_handle_shmem_addr(i64 %idx13), !dbg !37
  ret i64 %call14, !dbg !37

else:                                             ; preds = %for.body
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  br label %for.inc, !dbg !37
}

declare i64 @worker_handle_shmem_addr(i64)

define i64 @process_ffi_shmem_size(i64 %0, i64 %1) !dbg !41 {
entry:
  %mgr = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %mgr, align 8, !dbg !38
  %worker_id = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %worker_id, align 8, !dbg !38
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !42, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !42
  %worker_ids = load i64, ptr %field, align 8, !dbg !42
  %call = call i64 @List.len(i64 %worker_ids), !dbg !42
  %i = alloca i64, align 8, !dbg !42
  store i64 0, ptr %i, align 8, !dbg !42
  br label %for.cond, !dbg !42

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !42
  %cmp = icmp slt i64 %i2, %call, !dbg !42
  br i1 %cmp, label %for.body, label %for.end, !dbg !42

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !42, !tbaa !6
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !42
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !42
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !42
  %i7 = load i64, ptr %i, align 8, !dbg !42, !tbaa !6
  %idx = call i64 @List.__index(i64 %worker_ids6, i64 %i7), !dbg !42
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !42, !tbaa !6
  %eq = icmp eq i64 %idx, %worker_id8, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !43
  %i.next = add i64 %i.cur, 1, !dbg !43
  store i64 %i.next, ptr %i, align 8, !dbg !43
  br label %for.cond, !dbg !43

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !44

then:                                             ; preds = %for.body
  %mgr9 = load i64, ptr %mgr, align 8, !dbg !43, !tbaa !6
  %call10 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr9), !dbg !43
  %call11 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %call10), !dbg !43
  ret i64 %call11, !dbg !43

else:                                             ; preds = %for.body
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  br label %for.inc, !dbg !43
}

declare i64 @WorkerConfig.__field_get_shmem_size_bytes(i64)

define i64 @process_ffi_worker_pid(i64 %0, i64 %1) !dbg !45 {
entry:
  %mgr = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %mgr, align 8, !dbg !44
  %worker_id = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %worker_id, align 8, !dbg !44
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !48, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  %worker_ids = load i64, ptr %field, align 8, !dbg !48
  %call = call i64 @List.len(i64 %worker_ids), !dbg !48
  %i = alloca i64, align 8, !dbg !48
  store i64 0, ptr %i, align 8, !dbg !48
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !48
  %cmp = icmp slt i64 %i2, %call, !dbg !48
  br i1 %cmp, label %for.body, label %for.end, !dbg !48

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !48, !tbaa !6
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !48
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !48
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !48
  %i7 = load i64, ptr %i, align 8, !dbg !48, !tbaa !6
  %idx = call i64 @List.__index(i64 %worker_ids6, i64 %i7), !dbg !48
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !48, !tbaa !6
  %eq = icmp eq i64 %idx, %worker_id8, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %cond = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !49
  %i.next = add i64 %i.cur, 1, !dbg !49
  store i64 %i.next, ptr %i, align 8, !dbg !49
  br label %for.cond, !dbg !49

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !50

then:                                             ; preds = %for.body
  %mgr9 = load i64, ptr %mgr, align 8, !dbg !51, !tbaa !6
  %s.ptr10 = inttoptr i64 %mgr9 to ptr, !dbg !51
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !51
  %worker_handles = load i64, ptr %field11, align 8, !dbg !51
  %i12 = load i64, ptr %i, align 8, !dbg !51, !tbaa !6
  %idx13 = call i64 @List.__index(i64 %worker_handles, i64 %i12), !dbg !51
  %h = alloca i64, align 8, !dbg !51
  store i64 %idx13, ptr %h, align 8, !dbg !51
    #dbg_declare(ptr %h, !47, !DIExpression(), !52)
  %call14 = call i64 @worker_handle_pid(i64 %idx13), !dbg !49
  ret i64 %call14, !dbg !49

else:                                             ; preds = %for.body
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  br label %for.inc, !dbg !49
}

declare i64 @worker_handle_pid(i64)

define i64 @process_ffi_signal_worker(i64 %0, i64 %1, i64 %2) !dbg !53 {
entry:
  %mgr = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %mgr, align 8, !dbg !50
  %worker_id = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %worker_id, align 8, !dbg !50
  %val = alloca i64, align 8, !dbg !50
  store i64 %2, ptr %val, align 8, !dbg !50
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !57, !tbaa !6
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !57, !tbaa !6
  %call = call i64 @worker_index(i64 %mgr1, i64 %worker_id2), !dbg !57
  %idx = alloca i64, align 8, !dbg !57
  store i64 %call, ptr %idx, align 8, !dbg !57
    #dbg_declare(ptr %idx, !55, !DIExpression(), !58)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !57, !tbaa !6
  %call4 = call i64 @index_invalid(i64 %mgr3, i64 %call), !dbg !57
  %cond = trunc i64 %call4 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  ret i64 0, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %mgr5 = load i64, ptr %mgr, align 8, !dbg !60, !tbaa !6
  %s.ptr = inttoptr i64 %mgr5 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !60
  %worker_handles = load i64, ptr %field, align 8, !dbg !60
  %idx6 = call i64 @List.__index(i64 %worker_handles, i64 %call), !dbg !60
  %h = alloca i64, align 8, !dbg !60
  store i64 %idx6, ptr %h, align 8, !dbg !60
    #dbg_declare(ptr %h, !56, !DIExpression(), !61)
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !62, !tbaa !6
  %s.ptr8 = inttoptr i64 %mgr7 to ptr, !dbg !62
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 7, !dbg !62
  %spawner = load i64, ptr %field9, align 8, !dbg !62
  %val10 = load i64, ptr %val, align 8, !dbg !62, !tbaa !6
  %call11 = call i64 @worker_spawner_signal_worker(i64 %spawner, i64 %idx6, i64 %val10), !dbg !62
  ret i64 %call11, !dbg !62
}

declare i64 @worker_spawner_signal_worker(i64, i64, i64)

define i64 @process_ffi_wait_for_worker(i64 %0, i64 %1) !dbg !63 {
entry:
  %mgr = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %mgr, align 8, !dbg !62
  %worker_id = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %worker_id, align 8, !dbg !62
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !67, !tbaa !6
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !67, !tbaa !6
  %call = call i64 @worker_index(i64 %mgr1, i64 %worker_id2), !dbg !67
  %idx = alloca i64, align 8, !dbg !67
  store i64 %call, ptr %idx, align 8, !dbg !67
    #dbg_declare(ptr %idx, !65, !DIExpression(), !68)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !67, !tbaa !6
  %call4 = call i64 @index_invalid(i64 %mgr3, i64 %call), !dbg !67
  %cond = trunc i64 %call4 to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret i64 -1, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %mgr5 = load i64, ptr %mgr, align 8, !dbg !70, !tbaa !6
  %s.ptr = inttoptr i64 %mgr5 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !70
  %worker_handles = load i64, ptr %field, align 8, !dbg !70
  %idx6 = call i64 @List.__index(i64 %worker_handles, i64 %call), !dbg !70
  %h = alloca i64, align 8, !dbg !70
  store i64 %idx6, ptr %h, align 8, !dbg !70
    #dbg_declare(ptr %h, !66, !DIExpression(), !71)
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !72, !tbaa !6
  %s.ptr8 = inttoptr i64 %mgr7 to ptr, !dbg !72
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 7, !dbg !72
  %spawner = load i64, ptr %field9, align 8, !dbg !72
  %call10 = call i64 @worker_spawner_wait_for_worker(i64 %spawner, i64 %idx6), !dbg !72
  ret i64 %call10, !dbg !72
}

declare i64 @worker_spawner_wait_for_worker(i64, i64)

define i64 @process_ffi_signal_parent(i64 %0, i64 %1, i64 %2) !dbg !73 {
entry:
  %mgr = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %mgr, align 8, !dbg !72
  %worker_id = alloca i64, align 8, !dbg !72
  store i64 %1, ptr %worker_id, align 8, !dbg !72
  %val = alloca i64, align 8, !dbg !72
  store i64 %2, ptr %val, align 8, !dbg !72
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !77, !tbaa !6
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !77, !tbaa !6
  %call = call i64 @worker_index(i64 %mgr1, i64 %worker_id2), !dbg !77
  %idx = alloca i64, align 8, !dbg !77
  store i64 %call, ptr %idx, align 8, !dbg !77
    #dbg_declare(ptr %idx, !75, !DIExpression(), !78)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !77, !tbaa !6
  %call4 = call i64 @index_invalid(i64 %mgr3, i64 %call), !dbg !77
  %cond = trunc i64 %call4 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i64 0, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %mgr5 = load i64, ptr %mgr, align 8, !dbg !80, !tbaa !6
  %s.ptr = inttoptr i64 %mgr5 to ptr, !dbg !80
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !80
  %worker_handles = load i64, ptr %field, align 8, !dbg !80
  %idx6 = call i64 @List.__index(i64 %worker_handles, i64 %call), !dbg !80
  %h = alloca i64, align 8, !dbg !80
  store i64 %idx6, ptr %h, align 8, !dbg !80
    #dbg_declare(ptr %h, !76, !DIExpression(), !81)
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !82, !tbaa !6
  %s.ptr8 = inttoptr i64 %mgr7 to ptr, !dbg !82
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 7, !dbg !82
  %spawner = load i64, ptr %field9, align 8, !dbg !82
  %val10 = load i64, ptr %val, align 8, !dbg !82, !tbaa !6
  %call11 = call i64 @worker_spawner_signal_parent(i64 %spawner, i64 %idx6, i64 %val10), !dbg !82
  ret i64 %call11, !dbg !82
}

declare i64 @worker_spawner_signal_parent(i64, i64, i64)

define i64 @process_ffi_wait_for_parent(i64 %0, i64 %1) !dbg !83 {
entry:
  %mgr = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %mgr, align 8, !dbg !82
  %worker_id = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %worker_id, align 8, !dbg !82
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !87, !tbaa !6
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !87, !tbaa !6
  %call = call i64 @worker_index(i64 %mgr1, i64 %worker_id2), !dbg !87
  %idx = alloca i64, align 8, !dbg !87
  store i64 %call, ptr %idx, align 8, !dbg !87
    #dbg_declare(ptr %idx, !85, !DIExpression(), !88)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !87, !tbaa !6
  %call4 = call i64 @index_invalid(i64 %mgr3, i64 %call), !dbg !87
  %cond = trunc i64 %call4 to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %entry
  ret i64 -1, !dbg !89

else:                                             ; preds = %entry
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  %mgr5 = load i64, ptr %mgr, align 8, !dbg !90, !tbaa !6
  %s.ptr = inttoptr i64 %mgr5 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !90
  %worker_handles = load i64, ptr %field, align 8, !dbg !90
  %idx6 = call i64 @List.__index(i64 %worker_handles, i64 %call), !dbg !90
  %h = alloca i64, align 8, !dbg !90
  store i64 %idx6, ptr %h, align 8, !dbg !90
    #dbg_declare(ptr %h, !86, !DIExpression(), !91)
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !92, !tbaa !6
  %s.ptr8 = inttoptr i64 %mgr7 to ptr, !dbg !92
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 7, !dbg !92
  %spawner = load i64, ptr %field9, align 8, !dbg !92
  %call10 = call i64 @worker_spawner_wait_for_parent(i64 %spawner, i64 %idx6), !dbg !92
  ret i64 %call10, !dbg !92
}

declare i64 @worker_spawner_wait_for_parent(i64, i64)

define i64 @process_ffi_spawn_worker(i64 %0, i64 %1) !dbg !93 {
entry:
  %mgr = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %mgr, align 8, !dbg !92
  %worker_id = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %worker_id, align 8, !dbg !92
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !92, !tbaa !6
  %call = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr1), !dbg !92
  %call2 = call i64 @WorkerConfig.__field_get_worker_binary_path(i64 %call), !dbg !92
  %streq = call i64 @str_eq(i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !92
  %cond = trunc i64 %streq to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  ret i64 0, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !100, !tbaa !6
  %worker_id4 = load i64, ptr %worker_id, align 8, !dbg !100, !tbaa !6
  %call5 = call i64 @worker_index(i64 %mgr3, i64 %worker_id4), !dbg !100
  %idx = alloca i64, align 8, !dbg !100
  store i64 %call5, ptr %idx, align 8, !dbg !100
    #dbg_declare(ptr %idx, !95, !DIExpression(), !101)
  %mgr6 = load i64, ptr %mgr, align 8, !dbg !100, !tbaa !6
  %call7 = call i64 @index_invalid(i64 %mgr6, i64 %call5), !dbg !100
  %cond8 = trunc i64 %call7 to i1, !dbg !100
  br i1 %cond8, label %then9, label %else10, !dbg !100

then9:                                            ; preds = %merge
  ret i64 0, !dbg !102

else10:                                           ; preds = %merge
  br label %merge11, !dbg !102

merge11:                                          ; preds = %else10
  %mgr12 = load i64, ptr %mgr, align 8, !dbg !103, !tbaa !6
  %s.ptr = inttoptr i64 %mgr12 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !103
  %config = load i64, ptr %field, align 8, !dbg !103
  %call13 = call i64 @spawner_cfg_from_worker_config(i64 %config), !dbg !103
  %cfg = alloca i64, align 8, !dbg !103
  store i64 %call13, ptr %cfg, align 8, !dbg !103
    #dbg_declare(ptr %cfg, !96, !DIExpression(), !104)
  %handle = alloca i64, align 8, !dbg !105
  %call14 = call i64 @worker_handle_zero(), !dbg !105
  store i64 %call14, ptr %handle, align 8, !dbg !105, !tbaa !6
    #dbg_declare(ptr %handle, !97, !DIExpression(), !106)
  %mgr15 = load i64, ptr %mgr, align 8, !dbg !107, !tbaa !6
  %s.ptr16 = inttoptr i64 %mgr15 to ptr, !dbg !107
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 7, !dbg !107
  %spawner = load i64, ptr %field17, align 8, !dbg !107
  %handle18 = load i64, ptr %handle, align 8, !dbg !107, !tbaa !6
  %ref = load ptr, ptr %handle, align 8, !dbg !107, !tbaa !108
  %call19 = call i64 @worker_spawner_spawn(i64 %spawner, i64 %call13, ptr %ref), !dbg !107
  %rc = alloca i64, align 8, !dbg !107
  store i64 %call19, ptr %rc, align 8, !dbg !107
    #dbg_declare(ptr %rc, !98, !DIExpression(), !110)
  %ne = icmp ne i64 %call19, 0, !dbg !107
  %ne.i64 = zext i1 %ne to i64, !dbg !107
  %cond20 = trunc i64 %ne.i64 to i1, !dbg !107
  br i1 %cond20, label %then21, label %else22, !dbg !107

then21:                                           ; preds = %merge11
  %mgr24 = load i64, ptr %mgr, align 8, !dbg !107, !tbaa !6
  %worker_id25 = load i64, ptr %worker_id, align 8, !dbg !107, !tbaa !6
  %call26 = call i64 @mark_terminated(i64 %mgr24, i64 %worker_id25), !dbg !107
  ret i64 0, !dbg !111

else22:                                           ; preds = %merge11
  br label %merge23, !dbg !111

merge23:                                          ; preds = %else22
  %mgr27 = load i64, ptr %mgr, align 8, !dbg !111, !tbaa !6
  %worker_id28 = load i64, ptr %worker_id, align 8, !dbg !111, !tbaa !6
  %handle29 = load i64, ptr %handle, align 8, !dbg !111, !tbaa !6
  %call30 = call i64 @write_handle_at(i64 %mgr27, i64 %worker_id28, i64 %handle29), !dbg !111
  ret i64 1, !dbg !112
}

declare i64 @WorkerConfig.__field_get_worker_binary_path(i64)

declare i64 @str_eq(i64, i64)

declare i64 @spawner_cfg_from_worker_config(i64)

declare i64 @worker_handle_zero()

declare i64 @worker_spawner_spawn(i64, i64, i64)

define i64 @process_ffi_kill_worker(i64 %0, i64 %1) !dbg !113 {
entry:
  %mgr = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %mgr, align 8, !dbg !112
  %worker_id = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %worker_id, align 8, !dbg !112
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !118, !tbaa !6
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !118, !tbaa !6
  %call = call i64 @worker_index(i64 %mgr1, i64 %worker_id2), !dbg !118
  %idx = alloca i64, align 8, !dbg !118
  store i64 %call, ptr %idx, align 8, !dbg !118
    #dbg_declare(ptr %idx, !115, !DIExpression(), !119)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !118, !tbaa !6
  %call4 = call i64 @index_invalid(i64 %mgr3, i64 %call), !dbg !118
  %cond = trunc i64 %call4 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

then:                                             ; preds = %entry
  ret i64 0, !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  %h = alloca i64, align 8, !dbg !121
  %mgr5 = load i64, ptr %mgr, align 8, !dbg !121, !tbaa !6
  %s.ptr = inttoptr i64 %mgr5 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !121
  %worker_handles = load i64, ptr %field, align 8, !dbg !121
  %idx6 = call i64 @List.__index(i64 %worker_handles, i64 %call), !dbg !121
  store i64 %idx6, ptr %h, align 8, !dbg !121, !tbaa !6
    #dbg_declare(ptr %h, !116, !DIExpression(), !122)
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !123, !tbaa !6
  %call8 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr7), !dbg !123
  %call9 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %call8), !dbg !123
  %size = alloca i64, align 8, !dbg !123
  store i64 %call9, ptr %size, align 8, !dbg !123
    #dbg_declare(ptr %size, !117, !DIExpression(), !124)
  %mgr10 = load i64, ptr %mgr, align 8, !dbg !123, !tbaa !6
  %s.ptr11 = inttoptr i64 %mgr10 to ptr, !dbg !123
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 7, !dbg !123
  %spawner = load i64, ptr %field12, align 8, !dbg !123
  %h13 = load i64, ptr %h, align 8, !dbg !123, !tbaa !6
  %call14 = call i64 @worker_spawner_kill(i64 %spawner, ptr %h, i64 %call9), !dbg !123
  %mgr15 = load i64, ptr %mgr, align 8, !dbg !123, !tbaa !6
  %worker_id16 = load i64, ptr %worker_id, align 8, !dbg !123, !tbaa !6
  %h17 = load i64, ptr %h, align 8, !dbg !123, !tbaa !6
  %call18 = call i64 @write_handle_at(i64 %mgr15, i64 %worker_id16, i64 %h17), !dbg !123
  %mgr19 = load i64, ptr %mgr, align 8, !dbg !123, !tbaa !6
  %worker_id20 = load i64, ptr %worker_id, align 8, !dbg !123, !tbaa !6
  %call21 = call i64 @mark_terminated(i64 %mgr19, i64 %worker_id20), !dbg !123
  ret i64 1, !dbg !125
}

declare i64 @worker_spawner_kill(i64, i64, i64)

define i64 @process_ffi_destroy_pool(i64 %0) !dbg !126 {
entry:
  %mgr = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %mgr, align 8, !dbg !125
  %i = alloca i64, align 8, !dbg !131
  store i64 0, ptr %i, align 8, !dbg !131, !tbaa !6
    #dbg_declare(ptr %i, !128, !DIExpression(), !132)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !133, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !133
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !133
  %worker_ids = load i64, ptr %field, align 8, !dbg !133
  %call = call i64 @List.len(i64 %worker_ids), !dbg !133
  %n = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %n, align 8, !dbg !133
    #dbg_declare(ptr %n, !129, !DIExpression(), !134)
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !135, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !135
  %lt.i64 = zext i1 %lt to i64, !dbg !135
  %cond = trunc i64 %lt.i64 to i1, !dbg !135
  br i1 %cond, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !136, !tbaa !6
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !136
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !136
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !136
  %i7 = load i64, ptr %i, align 8, !dbg !136, !tbaa !6
  %idx = call i64 @List.__index(i64 %worker_ids6, i64 %i7), !dbg !136
  %id = alloca i64, align 8, !dbg !136
  store i64 %idx, ptr %id, align 8, !dbg !136
    #dbg_declare(ptr %id, !130, !DIExpression(), !137)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !136, !tbaa !6
  %call9 = call i64 @process_ffi_kill_worker(i64 %mgr8, i64 %idx), !dbg !136
  %i10 = load i64, ptr %i, align 8, !dbg !138, !tbaa !6
  %add = add i64 %i10, 1, !dbg !138
  store i64 %add, ptr %i, align 8, !dbg !138, !tbaa !6
  br label %while.cond, !dbg !138

while.end:                                        ; preds = %while.cond
  %call11 = call i64 @List.new(), !dbg !139
  %mgr12 = load i64, ptr %mgr, align 8, !dbg !139, !tbaa !6
  %s.ptr13 = inttoptr i64 %mgr12 to ptr, !dbg !139
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !139
  store i64 %call11, ptr %field14, align 8, !dbg !139
  %call15 = call i64 @List.new(), !dbg !140
  %mgr16 = load i64, ptr %mgr, align 8, !dbg !140, !tbaa !6
  %s.ptr17 = inttoptr i64 %mgr16 to ptr, !dbg !140
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !140
  store i64 %call15, ptr %field18, align 8, !dbg !140
  %call19 = call i64 @List.new(), !dbg !141
  %mgr20 = load i64, ptr %mgr, align 8, !dbg !141, !tbaa !6
  %s.ptr21 = inttoptr i64 %mgr20 to ptr, !dbg !141
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !141
  store i64 %call19, ptr %field22, align 8, !dbg !141
  %call23 = call i64 @List.new(), !dbg !142
  %mgr24 = load i64, ptr %mgr, align 8, !dbg !142, !tbaa !6
  %s.ptr25 = inttoptr i64 %mgr24 to ptr, !dbg !142
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !142
  store i64 %call23, ptr %field26, align 8, !dbg !142
  %call27 = call i64 @List.new(), !dbg !143
  %mgr28 = load i64, ptr %mgr, align 8, !dbg !143, !tbaa !6
  %s.ptr29 = inttoptr i64 %mgr28 to ptr, !dbg !143
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 4, !dbg !143
  store i64 %call27, ptr %field30, align 8, !dbg !143
  %call31 = call i64 @List.new(), !dbg !144
  %mgr32 = load i64, ptr %mgr, align 8, !dbg !144, !tbaa !6
  %s.ptr33 = inttoptr i64 %mgr32 to ptr, !dbg !144
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 5, !dbg !144
  store i64 %call31, ptr %field34, align 8, !dbg !144
  %call35 = call i64 @List.new(), !dbg !145
  %mgr36 = load i64, ptr %mgr, align 8, !dbg !145, !tbaa !6
  %s.ptr37 = inttoptr i64 %mgr36 to ptr, !dbg !145
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 6, !dbg !145
  store i64 %call35, ptr %field38, align 8, !dbg !145
  %mgr39 = load i64, ptr %mgr, align 8, !dbg !146, !tbaa !6
  %s.ptr40 = inttoptr i64 %mgr39 to ptr, !dbg !146
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 14, !dbg !146
  store i64 0, ptr %field41, align 8, !dbg !146
  ret i64 1, !dbg !147
}

define i64 @process_ffi_cleanup_worker_resources(i64 %0, i64 %1) !dbg !148 {
entry:
  %mgr = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %mgr, align 8, !dbg !147
  %worker_id = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %worker_id, align 8, !dbg !147
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !153, !tbaa !6
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !153, !tbaa !6
  %call = call i64 @worker_index(i64 %mgr1, i64 %worker_id2), !dbg !153
  %idx = alloca i64, align 8, !dbg !153
  store i64 %call, ptr %idx, align 8, !dbg !153
    #dbg_declare(ptr %idx, !150, !DIExpression(), !154)
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !153, !tbaa !6
  %call4 = call i64 @index_invalid(i64 %mgr3, i64 %call), !dbg !153
  %cond = trunc i64 %call4 to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  ret i64 0, !dbg !155

else:                                             ; preds = %entry
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %h = alloca i64, align 8, !dbg !156
  %mgr5 = load i64, ptr %mgr, align 8, !dbg !156, !tbaa !6
  %s.ptr = inttoptr i64 %mgr5 to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !156
  %worker_handles = load i64, ptr %field, align 8, !dbg !156
  %idx6 = call i64 @List.__index(i64 %worker_handles, i64 %call), !dbg !156
  store i64 %idx6, ptr %h, align 8, !dbg !156, !tbaa !6
    #dbg_declare(ptr %h, !151, !DIExpression(), !157)
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !158, !tbaa !6
  %call8 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr7), !dbg !158
  %call9 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %call8), !dbg !158
  %size = alloca i64, align 8, !dbg !158
  store i64 %call9, ptr %size, align 8, !dbg !158
    #dbg_declare(ptr %size, !152, !DIExpression(), !159)
  %mgr10 = load i64, ptr %mgr, align 8, !dbg !158, !tbaa !6
  %s.ptr11 = inttoptr i64 %mgr10 to ptr, !dbg !158
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 7, !dbg !158
  %spawner = load i64, ptr %field12, align 8, !dbg !158
  %h13 = load i64, ptr %h, align 8, !dbg !158, !tbaa !6
  %call14 = call i64 @worker_spawner_release_resources(i64 %spawner, ptr %h, i64 %call9), !dbg !158
  %mgr15 = load i64, ptr %mgr, align 8, !dbg !158, !tbaa !6
  %worker_id16 = load i64, ptr %worker_id, align 8, !dbg !158, !tbaa !6
  %h17 = load i64, ptr %h, align 8, !dbg !158, !tbaa !6
  %call18 = call i64 @write_handle_at(i64 %mgr15, i64 %worker_id16, i64 %h17), !dbg !158
  ret i64 1, !dbg !160
}

declare i64 @worker_spawner_release_resources(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/process_ffi_spawn.vl", directory: ".")
!2 = distinct !DISubprogram(name: "worker_index", linkageName: "worker_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 16, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = !DILocation(line: 17, column: 45, scope: !2)
!11 = !DILocation(line: 19, column: 5, scope: !2)
!12 = distinct !DISubprogram(name: "index_invalid", linkageName: "index_invalid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 23, column: 38, scope: !12)
!14 = !DILocation(line: 24, column: 5, scope: !12)
!15 = distinct !DISubprogram(name: "write_handle_at", linkageName: "write_handle_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17}
!17 = !DILocalVariable(name: "handles", scope: !15, file: !1, line: 28, type: !18)
!18 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!19 = !DILocation(line: 28, column: 5, scope: !15)
!20 = !DILocation(line: 28, scope: !15)
!21 = !DILocation(line: 29, column: 5, scope: !15)
!22 = !DILocation(line: 36, column: 24, scope: !15)
!23 = distinct !DISubprogram(name: "mark_terminated", linkageName: "mark_terminated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26}
!25 = !DILocalVariable(name: "states", scope: !23, file: !1, line: 40, type: !18)
!26 = !DILocalVariable(name: "term_code", scope: !23, file: !1, line: 41, type: !18)
!27 = !DILocation(line: 40, column: 5, scope: !23)
!28 = !DILocation(line: 40, scope: !23)
!29 = !DILocation(line: 41, column: 5, scope: !23)
!30 = !DILocation(line: 41, scope: !23)
!31 = !DILocation(line: 42, column: 5, scope: !23)
!32 = !DILocation(line: 49, column: 23, scope: !23)
!33 = distinct !DISubprogram(name: "process_ffi_shmem_addr", linkageName: "process_ffi_shmem_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "h", scope: !33, file: !1, line: 59, type: !18)
!36 = !DILocation(line: 57, column: 5, scope: !33)
!37 = !DILocation(line: 60, column: 13, scope: !33)
!38 = !DILocation(line: 63, column: 5, scope: !33)
!39 = !DILocation(line: 59, column: 13, scope: !33)
!40 = !DILocation(line: 59, scope: !33)
!41 = distinct !DISubprogram(name: "process_ffi_shmem_size", linkageName: "process_ffi_shmem_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 67, column: 5, scope: !41)
!43 = !DILocation(line: 69, column: 13, scope: !41)
!44 = !DILocation(line: 72, column: 5, scope: !41)
!45 = distinct !DISubprogram(name: "process_ffi_worker_pid", linkageName: "process_ffi_worker_pid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47}
!47 = !DILocalVariable(name: "h", scope: !45, file: !1, line: 81, type: !18)
!48 = !DILocation(line: 79, column: 5, scope: !45)
!49 = !DILocation(line: 82, column: 13, scope: !45)
!50 = !DILocation(line: 85, column: 5, scope: !45)
!51 = !DILocation(line: 81, column: 13, scope: !45)
!52 = !DILocation(line: 81, scope: !45)
!53 = distinct !DISubprogram(name: "process_ffi_signal_worker", linkageName: "process_ffi_signal_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56}
!55 = !DILocalVariable(name: "idx", scope: !53, file: !1, line: 92, type: !18)
!56 = !DILocalVariable(name: "h", scope: !53, file: !1, line: 94, type: !18)
!57 = !DILocation(line: 92, column: 5, scope: !53)
!58 = !DILocation(line: 92, scope: !53)
!59 = !DILocation(line: 93, column: 34, scope: !53)
!60 = !DILocation(line: 94, column: 5, scope: !53)
!61 = !DILocation(line: 94, scope: !53)
!62 = !DILocation(line: 95, column: 5, scope: !53)
!63 = distinct !DISubprogram(name: "process_ffi_wait_for_worker", linkageName: "process_ffi_wait_for_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66}
!65 = !DILocalVariable(name: "idx", scope: !63, file: !1, line: 99, type: !18)
!66 = !DILocalVariable(name: "h", scope: !63, file: !1, line: 101, type: !18)
!67 = !DILocation(line: 99, column: 5, scope: !63)
!68 = !DILocation(line: 99, scope: !63)
!69 = !DILocation(line: 100, column: 34, scope: !63)
!70 = !DILocation(line: 101, column: 5, scope: !63)
!71 = !DILocation(line: 101, scope: !63)
!72 = !DILocation(line: 102, column: 5, scope: !63)
!73 = distinct !DISubprogram(name: "process_ffi_signal_parent", linkageName: "process_ffi_signal_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76}
!75 = !DILocalVariable(name: "idx", scope: !73, file: !1, line: 106, type: !18)
!76 = !DILocalVariable(name: "h", scope: !73, file: !1, line: 108, type: !18)
!77 = !DILocation(line: 106, column: 5, scope: !73)
!78 = !DILocation(line: 106, scope: !73)
!79 = !DILocation(line: 107, column: 34, scope: !73)
!80 = !DILocation(line: 108, column: 5, scope: !73)
!81 = !DILocation(line: 108, scope: !73)
!82 = !DILocation(line: 109, column: 5, scope: !73)
!83 = distinct !DISubprogram(name: "process_ffi_wait_for_parent", linkageName: "process_ffi_wait_for_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85, !86}
!85 = !DILocalVariable(name: "idx", scope: !83, file: !1, line: 113, type: !18)
!86 = !DILocalVariable(name: "h", scope: !83, file: !1, line: 115, type: !18)
!87 = !DILocation(line: 113, column: 5, scope: !83)
!88 = !DILocation(line: 113, scope: !83)
!89 = !DILocation(line: 114, column: 34, scope: !83)
!90 = !DILocation(line: 115, column: 5, scope: !83)
!91 = !DILocation(line: 115, scope: !83)
!92 = !DILocation(line: 116, column: 5, scope: !83)
!93 = distinct !DISubprogram(name: "process_ffi_spawn_worker", linkageName: "process_ffi_spawn_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97, !98}
!95 = !DILocalVariable(name: "idx", scope: !93, file: !1, line: 128, type: !18)
!96 = !DILocalVariable(name: "cfg", scope: !93, file: !1, line: 131, type: !18)
!97 = !DILocalVariable(name: "handle", scope: !93, file: !1, line: 132, type: !18)
!98 = !DILocalVariable(name: "rc", scope: !93, file: !1, line: 133, type: !18)
!99 = !DILocation(line: 126, column: 9, scope: !93)
!100 = !DILocation(line: 128, column: 5, scope: !93)
!101 = !DILocation(line: 128, scope: !93)
!102 = !DILocation(line: 129, column: 34, scope: !93)
!103 = !DILocation(line: 131, column: 5, scope: !93)
!104 = !DILocation(line: 131, scope: !93)
!105 = !DILocation(line: 132, column: 5, scope: !93)
!106 = !DILocation(line: 132, scope: !93)
!107 = !DILocation(line: 133, column: 5, scope: !93)
!108 = !{!109, !109, i64 0}
!109 = !{!"vela_ptr", !8, i64 0}
!110 = !DILocation(line: 133, scope: !93)
!111 = !DILocation(line: 137, column: 9, scope: !93)
!112 = !DILocation(line: 140, column: 5, scope: !93)
!113 = distinct !DISubprogram(name: "process_ffi_kill_worker", linkageName: "process_ffi_kill_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116, !117}
!115 = !DILocalVariable(name: "idx", scope: !113, file: !1, line: 147, type: !18)
!116 = !DILocalVariable(name: "h", scope: !113, file: !1, line: 150, type: !18)
!117 = !DILocalVariable(name: "size", scope: !113, file: !1, line: 151, type: !18)
!118 = !DILocation(line: 147, column: 5, scope: !113)
!119 = !DILocation(line: 147, scope: !113)
!120 = !DILocation(line: 148, column: 34, scope: !113)
!121 = !DILocation(line: 150, column: 5, scope: !113)
!122 = !DILocation(line: 150, scope: !113)
!123 = !DILocation(line: 151, column: 5, scope: !113)
!124 = !DILocation(line: 151, scope: !113)
!125 = !DILocation(line: 155, column: 5, scope: !113)
!126 = distinct !DISubprogram(name: "process_ffi_destroy_pool", linkageName: "process_ffi_destroy_pool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130}
!128 = !DILocalVariable(name: "i", scope: !126, file: !1, line: 163, type: !18)
!129 = !DILocalVariable(name: "n", scope: !126, file: !1, line: 164, type: !18)
!130 = !DILocalVariable(name: "id", scope: !126, file: !1, line: 166, type: !18)
!131 = !DILocation(line: 163, column: 5, scope: !126)
!132 = !DILocation(line: 163, scope: !126)
!133 = !DILocation(line: 164, column: 5, scope: !126)
!134 = !DILocation(line: 164, scope: !126)
!135 = !DILocation(line: 165, column: 5, scope: !126)
!136 = !DILocation(line: 166, column: 9, scope: !126)
!137 = !DILocation(line: 166, scope: !126)
!138 = !DILocation(line: 168, column: 11, scope: !126)
!139 = !DILocation(line: 170, column: 20, scope: !126)
!140 = !DILocation(line: 171, column: 23, scope: !126)
!141 = !DILocation(line: 172, column: 31, scope: !126)
!142 = !DILocation(line: 173, column: 28, scope: !126)
!143 = !DILocation(line: 174, column: 32, scope: !126)
!144 = !DILocation(line: 175, column: 29, scope: !126)
!145 = !DILocation(line: 176, column: 24, scope: !126)
!146 = !DILocation(line: 177, column: 24, scope: !126)
!147 = !DILocation(line: 178, column: 5, scope: !126)
!148 = distinct !DISubprogram(name: "process_ffi_cleanup_worker_resources", linkageName: "process_ffi_cleanup_worker_resources", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150, !151, !152}
!150 = !DILocalVariable(name: "idx", scope: !148, file: !1, line: 188, type: !18)
!151 = !DILocalVariable(name: "h", scope: !148, file: !1, line: 191, type: !18)
!152 = !DILocalVariable(name: "size", scope: !148, file: !1, line: 192, type: !18)
!153 = !DILocation(line: 188, column: 5, scope: !148)
!154 = !DILocation(line: 188, scope: !148)
!155 = !DILocation(line: 189, column: 34, scope: !148)
!156 = !DILocation(line: 191, column: 5, scope: !148)
!157 = !DILocation(line: 191, scope: !148)
!158 = !DILocation(line: 192, column: 5, scope: !148)
!159 = !DILocation(line: 192, scope: !148)
!160 = !DILocation(line: 195, column: 5, scope: !148)
