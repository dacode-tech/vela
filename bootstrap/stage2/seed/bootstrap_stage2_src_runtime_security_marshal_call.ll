; ModuleID = 'bootstrap/stage2/src/runtime/security/marshal_call.vl'
source_filename = "bootstrap/stage2/src/runtime/security/marshal_call.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ERR_SHMEM_TOO_SMALL = constant i64 1
@ERR_BAD_RESULT_TAG = constant i64 3
@ERR_WORKER_ERR = constant i64 4
@ERR_MAGIC_MISMATCH = constant i64 5
@ERR_NULL_SHMEM = constant i64 6
@ERR_NO_WORKER = constant i64 7
@ERR_SIGNAL_FAIL = constant i64 8
@ERR_WAIT_FAIL = constant i64 9
@ERR_BATCH_COUNT_MISMATCH = constant i64 10
@ERR_LENGTH_OVERFLOW = constant i64 11
@MARSHAL_BATCH_MAGIC = constant i64 6216458703890629442
@BATCH_HEADER_SIZE = constant i64 16
@MARSHAL_REPLY_MAGIC_L = constant i64 6216458703890629444
@RESULTS_REGION_OFFSET_L = constant i64 2048

define i64 @BatchCall.__field_get_fn_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %fn_id = load i64, ptr %f.ptr, align 8
  ret i64 %fn_id
}

define i64 @BatchCall.__field_set_fn_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BatchCall.__field_get_args(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %args = load i64, ptr %f.ptr, align 8
  ret i64 %args
}

define i64 @BatchCall.__field_set_args(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @batch_call_new(i64 %0, ptr %1) !dbg !2 {
entry:
  %fn_id = alloca i64, align 8
  store i64 %0, ptr %fn_id, align 8
  %args = alloca i64, align 8
  store ptr %1, ptr %args, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %fn_id1 = load i64, ptr %fn_id, align 8, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %fn_id1, ptr %field, align 8, !dbg !5
  %args2 = load i64, ptr %args, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %args2, ptr %field3, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @batch_call_fn_id(ptr %0) !dbg !6 {
entry:
  %c = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %c, align 8, !dbg !5
  %c1 = load ptr, ptr %c, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !7
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !7
  %fn_id = load i64, ptr %field, align 8, !dbg !7
  ret i64 %fn_id, !dbg !7
}

define internal i64 @handle_index(ptr %0, i64 %1) !dbg !8 {
entry:
  %mgr = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %mgr, align 8, !dbg !7
  %worker_id = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %worker_id, align 8, !dbg !7
  %i = alloca i64, align 8, !dbg !13
  store i64 0, ptr %i, align 8, !dbg !13
    #dbg_declare(ptr %i, !10, !DIExpression(), !14)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !15
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !15
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !15
  %call = call i64 @List.len(i64 %fget), !dbg !15
  %n = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %n, align 8, !dbg !15
    #dbg_declare(ptr %n, !12, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !17
  %lt = icmp slt i64 %i2, %call, !dbg !17
  %lt.i64 = zext i1 %lt to i64, !dbg !17
  %cond = trunc i64 %lt.i64 to i1, !dbg !17
  br i1 %cond, label %while.body, label %while.end, !dbg !17

while.body:                                       ; preds = %while.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !17
  %xm.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !17
  %fget5 = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr4), !dbg !17
  %i6 = load i64, ptr %i, align 8, !dbg !17
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !17
  %worker_id7 = load i64, ptr %worker_id, align 8, !dbg !17
  %eq = icmp eq i64 %idx, %worker_id7, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %cond8, label %then, label %else, !dbg !17

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !18

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !19
  ret i64 %i9, !dbg !19

else:                                             ; preds = %while.body
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !20
  %add = add i64 %i10, 1, !dbg !20
  store i64 %add, ptr %i, align 8, !dbg !20
  br label %while.cond, !dbg !20
}

declare i64 @List.len(i64)

declare i64 @ProcessFfiManager.__field_get_worker_ids(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @marshal_result_err_local(i64 %0) !dbg !21 {
entry:
  %code = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %code, align 8, !dbg !18
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %code1 = load i64, ptr %code, align 8, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %code1, ptr %field, align 8, !dbg !22
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 3, ptr %field2, align 8, !dbg !22
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !22
  store i64 0, ptr %field3, align 8, !dbg !22
  %call = call i64 @List.new(), !dbg !22
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !22
  store i64 %call, ptr %field4, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  ret i64 %struct.i64, !dbg !22
}

declare i64 @List.new()

define internal i64 @batch_encode(i64 %0, i64 %1, ptr %2) !dbg !23 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %shmem_addr, align 8, !dbg !22
  %shmem_size = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %shmem_size, align 8, !dbg !22
  %calls = alloca ptr, align 8, !dbg !22
  store ptr %2, ptr %calls, align 8, !dbg !22
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !22
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 -6, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %shmem_size2 = load i64, ptr %shmem_size, align 8, !dbg !34
  %lt = icmp slt i64 %shmem_size2, 16, !dbg !34
  %lt.i64 = zext i1 %lt to i64, !dbg !34
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !34
  br i1 %cond3, label %then4, label %else5, !dbg !34

then4:                                            ; preds = %merge
  ret i64 -1, !dbg !35

else5:                                            ; preds = %merge
  br label %merge6, !dbg !35

merge6:                                           ; preds = %else5
  %arg_max = alloca i64, align 8, !dbg !36
  %shmem_size7 = load i64, ptr %shmem_size, align 8, !dbg !36
  store i64 %shmem_size7, ptr %arg_max, align 8, !dbg !36
    #dbg_declare(ptr %arg_max, !25, !DIExpression(), !37)
  %shmem_size8 = load i64, ptr %shmem_size, align 8, !dbg !36
  %lt9 = icmp slt i64 2048, %shmem_size8, !dbg !36
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !36
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !36
  br i1 %cond11, label %then12, label %else13, !dbg !36

then12:                                           ; preds = %merge6
  store i64 2048, ptr %arg_max, align 8, !dbg !38
  br label %merge14, !dbg !38

else13:                                           ; preds = %merge6
  br label %merge14, !dbg !38

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ 2048, %then12 ], [ 0, %else13 ], !dbg !38
  %shmem_addr15 = load i64, ptr %shmem_addr, align 8, !dbg !38
  %add = add i64 %shmem_addr15, 0, !dbg !38
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !38
  store volatile i64 6216458703890629442, ptr %vstore.ptr, align 8, !dbg !38
  %shmem_addr16 = load i64, ptr %shmem_addr, align 8, !dbg !38
  %add17 = add i64 %shmem_addr16, 8, !dbg !38
  %calls18 = load i64, ptr %calls, align 8, !dbg !38
  %call = call i64 @List.len(i64 %calls18), !dbg !38
  %vstore.ptr19 = inttoptr i64 %add17 to ptr, !dbg !38
  store volatile i64 %call, ptr %vstore.ptr19, align 8, !dbg !38
  %shmem_size20 = load i64, ptr %shmem_size, align 8, !dbg !38
  %ge = icmp sge i64 %shmem_size20, 32, !dbg !38
  %ge.i64 = zext i1 %ge to i64, !dbg !38
  %cond21 = trunc i64 %ge.i64 to i1, !dbg !38
  br i1 %cond21, label %then22, label %else23, !dbg !38

then22:                                           ; preds = %merge14
  %shmem_addr25 = load i64, ptr %shmem_addr, align 8, !dbg !38
  %add26 = add i64 %shmem_addr25, 24, !dbg !38
  %vstore.ptr27 = inttoptr i64 %add26 to ptr, !dbg !38
  store volatile i64 0, ptr %vstore.ptr27, align 8, !dbg !38
  br label %merge24, !dbg !38

else23:                                           ; preds = %merge14
  br label %merge24, !dbg !38

merge24:                                          ; preds = %else23, %then22
  %ifval28 = phi i64 [ 0, %then22 ], [ 0, %else23 ], !dbg !38
  %shmem_size29 = load i64, ptr %shmem_size, align 8, !dbg !38
  %le = icmp sle i64 2056, %shmem_size29, !dbg !38
  %le.i64 = zext i1 %le to i64, !dbg !38
  %cond30 = trunc i64 %le.i64 to i1, !dbg !38
  br i1 %cond30, label %then31, label %else32, !dbg !38

then31:                                           ; preds = %merge24
  %shmem_addr34 = load i64, ptr %shmem_addr, align 8, !dbg !38
  %add35 = add i64 %shmem_addr34, 2048, !dbg !38
  %vstore.ptr36 = inttoptr i64 %add35 to ptr, !dbg !38
  store volatile i64 0, ptr %vstore.ptr36, align 8, !dbg !38
  br label %merge33, !dbg !38

else32:                                           ; preds = %merge24
  br label %merge33, !dbg !38

merge33:                                          ; preds = %else32, %then31
  %ifval37 = phi i64 [ 0, %then31 ], [ 0, %else32 ], !dbg !38
  %off = alloca i64, align 8, !dbg !39
  store i64 16, ptr %off, align 8, !dbg !39
    #dbg_declare(ptr %off, !26, !DIExpression(), !40)
  %c = alloca i64, align 8, !dbg !41
  store i64 0, ptr %c, align 8, !dbg !41
    #dbg_declare(ptr %c, !27, !DIExpression(), !42)
  %calls38 = load i64, ptr %calls, align 8, !dbg !43
  %call39 = call i64 @List.len(i64 %calls38), !dbg !43
  %ncalls = alloca i64, align 8, !dbg !43
  store i64 %call39, ptr %ncalls, align 8, !dbg !43
    #dbg_declare(ptr %ncalls, !28, !DIExpression(), !44)
  br label %while.cond, !dbg !45

while.cond:                                       ; preds = %while.end74, %merge33
  %c40 = load i64, ptr %c, align 8, !dbg !45
  %lt41 = icmp slt i64 %c40, %call39, !dbg !45
  %lt.i6442 = zext i1 %lt41 to i64, !dbg !45
  %cond43 = trunc i64 %lt.i6442 to i1, !dbg !45
  br i1 %cond43, label %while.body, label %while.end, !dbg !45

while.body:                                       ; preds = %while.cond
  %calls44 = load i64, ptr %calls, align 8, !dbg !46
  %c45 = load i64, ptr %c, align 8, !dbg !46
  %idx = call i64 @List.__index(i64 %calls44, i64 %c45), !dbg !46
  %call46 = alloca i64, align 8, !dbg !46
  store i64 %idx, ptr %call46, align 8, !dbg !46
    #dbg_declare(ptr %call46, !29, !DIExpression(), !47)
  %off47 = load i64, ptr %off, align 8, !dbg !46
  %add48 = add i64 %off47, 16, !dbg !46
  %arg_max49 = load i64, ptr %arg_max, align 8, !dbg !46
  %gt = icmp sgt i64 %add48, %arg_max49, !dbg !46
  %gt.i64 = zext i1 %gt to i64, !dbg !46
  %cond50 = trunc i64 %gt.i64 to i1, !dbg !46
  br i1 %cond50, label %then51, label %else52, !dbg !46

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !48

then51:                                           ; preds = %while.body
  ret i64 -1, !dbg !49

else52:                                           ; preds = %while.body
  br label %merge53, !dbg !49

merge53:                                          ; preds = %else52
  %shmem_addr54 = load i64, ptr %shmem_addr, align 8, !dbg !49
  %off55 = load i64, ptr %off, align 8, !dbg !49
  %add56 = add i64 %shmem_addr54, %off55, !dbg !49
  %s.ptr = inttoptr i64 %idx to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %fn_id = load i64, ptr %field, align 8, !dbg !49
  %vstore.ptr57 = inttoptr i64 %add56 to ptr, !dbg !49
  store volatile i64 %fn_id, ptr %vstore.ptr57, align 8, !dbg !49
  %shmem_addr58 = load i64, ptr %shmem_addr, align 8, !dbg !49
  %off59 = load i64, ptr %off, align 8, !dbg !49
  %add60 = add i64 %shmem_addr58, %off59, !dbg !49
  %add61 = add i64 %add60, 8, !dbg !49
  %s.ptr62 = inttoptr i64 %idx to ptr, !dbg !49
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr62, i32 0, i32 1, !dbg !49
  %args = load i64, ptr %field63, align 8, !dbg !49
  %call64 = call i64 @List.len(i64 %args), !dbg !49
  %vstore.ptr65 = inttoptr i64 %add61 to ptr, !dbg !49
  store volatile i64 %call64, ptr %vstore.ptr65, align 8, !dbg !49
  %off66 = load i64, ptr %off, align 8, !dbg !50
  %add67 = add i64 %off66, 16, !dbg !50
  store i64 %add67, ptr %off, align 8, !dbg !50
  %i = alloca i64, align 8, !dbg !51
  store i64 0, ptr %i, align 8, !dbg !51
    #dbg_declare(ptr %i, !30, !DIExpression(), !52)
  %s.ptr68 = inttoptr i64 %idx to ptr, !dbg !53
  %field69 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr68, i32 0, i32 1, !dbg !53
  %args70 = load i64, ptr %field69, align 8, !dbg !53
  %call71 = call i64 @List.len(i64 %args70), !dbg !53
  %nargs = alloca i64, align 8, !dbg !53
  store i64 %call71, ptr %nargs, align 8, !dbg !53
    #dbg_declare(ptr %nargs, !31, !DIExpression(), !54)
  br label %while.cond72, !dbg !55

while.cond72:                                     ; preds = %merge93, %merge53
  %i75 = load i64, ptr %i, align 8, !dbg !55
  %lt76 = icmp slt i64 %i75, %call71, !dbg !55
  %lt.i6477 = zext i1 %lt76 to i64, !dbg !55
  %cond78 = trunc i64 %lt.i6477 to i1, !dbg !55
  br i1 %cond78, label %while.body73, label %while.end74, !dbg !55

while.body73:                                     ; preds = %while.cond72
  %s.ptr79 = inttoptr i64 %idx to ptr, !dbg !56
  %field80 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr79, i32 0, i32 1, !dbg !56
  %args81 = load i64, ptr %field80, align 8, !dbg !56
  %i82 = load i64, ptr %i, align 8, !dbg !56
  %idx83 = call i64 @List.__index(i64 %args81, i64 %i82), !dbg !56
  %a = alloca i64, align 8, !dbg !56
  store i64 %idx83, ptr %a, align 8, !dbg !56
    #dbg_declare(ptr %a, !32, !DIExpression(), !57)
  %shmem_addr84 = load i64, ptr %shmem_addr, align 8, !dbg !58
  %arg_max85 = load i64, ptr %arg_max, align 8, !dbg !58
  %off86 = load i64, ptr %off, align 8, !dbg !58
  %call87 = call i64 @encode_one_arg(i64 %shmem_addr84, i64 %arg_max85, i64 %off86, i64 %idx83), !dbg !58
  %next = alloca i64, align 8, !dbg !58
  store i64 %call87, ptr %next, align 8, !dbg !58
    #dbg_declare(ptr %next, !33, !DIExpression(), !59)
  %lt88 = icmp slt i64 %call87, 0, !dbg !58
  %lt.i6489 = zext i1 %lt88 to i64, !dbg !58
  %cond90 = trunc i64 %lt.i6489 to i1, !dbg !58
  br i1 %cond90, label %then91, label %else92, !dbg !58

while.end74:                                      ; preds = %while.cond72
  %c96 = load i64, ptr %c, align 8, !dbg !60
  %add97 = add i64 %c96, 1, !dbg !60
  store i64 %add97, ptr %c, align 8, !dbg !60
  br label %while.cond, !dbg !60

then91:                                           ; preds = %while.body73
  ret i64 %call87, !dbg !61

else92:                                           ; preds = %while.body73
  br label %merge93, !dbg !61

merge93:                                          ; preds = %else92
  store i64 %call87, ptr %off, align 8, !dbg !62
  %i94 = load i64, ptr %i, align 8, !dbg !63
  %add95 = add i64 %i94, 1, !dbg !63
  store i64 %add95, ptr %i, align 8, !dbg !63
  br label %while.cond72, !dbg !63
}

declare i64 @encode_one_arg(i64, i64, i64, i64)

define internal ptr @batch_decode(i64 %0, i64 %1, i64 %2) !dbg !64 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %shmem_addr, align 8, !dbg !48
  %shmem_size = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %shmem_size, align 8, !dbg !48
  %expected = alloca i64, align 8, !dbg !48
  store i64 %2, ptr %expected, align 8, !dbg !48
  %out = alloca i64, align 8, !dbg !78
  %call = call i64 @List.new(), !dbg !78
  store i64 %call, ptr %out, align 8, !dbg !78
    #dbg_declare(ptr %out, !66, !DIExpression(), !79)
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !78
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !78
  %eq.i64 = zext i1 %eq to i64, !dbg !78
  %cond = trunc i64 %eq.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  %out2 = load i64, ptr %out, align 8, !dbg !78
  %call3 = call i64 @marshal_result_err_local(i64 -6), !dbg !78
  %call4 = call i64 @List.push(i64 %out2, i64 %call3), !dbg !78
  %out5 = load i64, ptr %out, align 8, !dbg !80
  %ret.ptr = inttoptr i64 %out5 to ptr, !dbg !80
  ret ptr %ret.ptr, !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %shmem_size6 = load i64, ptr %shmem_size, align 8, !dbg !80
  %lt = icmp slt i64 %shmem_size6, 2064, !dbg !80
  %lt.i64 = zext i1 %lt to i64, !dbg !80
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !80
  br i1 %cond7, label %then8, label %else9, !dbg !80

then8:                                            ; preds = %merge
  %out11 = load i64, ptr %out, align 8, !dbg !80
  %call12 = call i64 @marshal_result_err_local(i64 -1), !dbg !80
  %call13 = call i64 @List.push(i64 %out11, i64 %call12), !dbg !80
  %out14 = load i64, ptr %out, align 8, !dbg !81
  %ret.ptr15 = inttoptr i64 %out14 to ptr, !dbg !81
  ret ptr %ret.ptr15, !dbg !81

else9:                                            ; preds = %merge
  br label %merge10, !dbg !81

merge10:                                          ; preds = %else9
  %shmem_addr16 = load i64, ptr %shmem_addr, align 8, !dbg !82
  %add = add i64 %shmem_addr16, 24, !dbg !82
  %vload.ptr = inttoptr i64 %add to ptr, !dbg !82
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !82
  %status = alloca i64, align 8, !dbg !82
  store i64 %vload, ptr %status, align 8, !dbg !82
    #dbg_declare(ptr %status, !67, !DIExpression(), !83)
  %ne = icmp ne i64 %vload, 0, !dbg !82
  %ne.i64 = zext i1 %ne to i64, !dbg !82
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !82
  br i1 %cond17, label %then18, label %else19, !dbg !82

then18:                                           ; preds = %merge10
  %out21 = load i64, ptr %out, align 8, !dbg !82
  %call22 = call i64 @marshal_result_err_local(i64 -4), !dbg !82
  %call23 = call i64 @List.push(i64 %out21, i64 %call22), !dbg !82
  %out24 = load i64, ptr %out, align 8, !dbg !84
  %ret.ptr25 = inttoptr i64 %out24 to ptr, !dbg !84
  ret ptr %ret.ptr25, !dbg !84

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !84

merge20:                                          ; preds = %else19
  %shmem_addr26 = load i64, ptr %shmem_addr, align 8, !dbg !85
  %add27 = add i64 %shmem_addr26, 2048, !dbg !85
  %vload.ptr28 = inttoptr i64 %add27 to ptr, !dbg !85
  %vload29 = load volatile i64, ptr %vload.ptr28, align 8, !dbg !85
  %reply_magic = alloca i64, align 8, !dbg !85
  store i64 %vload29, ptr %reply_magic, align 8, !dbg !85
    #dbg_declare(ptr %reply_magic, !68, !DIExpression(), !86)
  %ne30 = icmp ne i64 %vload29, 6216458703890629444, !dbg !85
  %ne.i6431 = zext i1 %ne30 to i64, !dbg !85
  %cond32 = trunc i64 %ne.i6431 to i1, !dbg !85
  br i1 %cond32, label %then33, label %else34, !dbg !85

then33:                                           ; preds = %merge20
  %out36 = load i64, ptr %out, align 8, !dbg !85
  %call37 = call i64 @marshal_result_err_local(i64 -5), !dbg !85
  %call38 = call i64 @List.push(i64 %out36, i64 %call37), !dbg !85
  %out39 = load i64, ptr %out, align 8, !dbg !87
  %ret.ptr40 = inttoptr i64 %out39 to ptr, !dbg !87
  ret ptr %ret.ptr40, !dbg !87

else34:                                           ; preds = %merge20
  br label %merge35, !dbg !87

merge35:                                          ; preds = %else34
  %shmem_addr41 = load i64, ptr %shmem_addr, align 8, !dbg !88
  %add42 = add i64 %shmem_addr41, 2048, !dbg !88
  %add43 = add i64 %add42, 8, !dbg !88
  %vload.ptr44 = inttoptr i64 %add43 to ptr, !dbg !88
  %vload45 = load volatile i64, ptr %vload.ptr44, align 8, !dbg !88
  %got = alloca i64, align 8, !dbg !88
  store i64 %vload45, ptr %got, align 8, !dbg !88
    #dbg_declare(ptr %got, !69, !DIExpression(), !89)
  %expected46 = load i64, ptr %expected, align 8, !dbg !88
  %ne47 = icmp ne i64 %vload45, %expected46, !dbg !88
  %ne.i6448 = zext i1 %ne47 to i64, !dbg !88
  %cond49 = trunc i64 %ne.i6448 to i1, !dbg !88
  br i1 %cond49, label %then50, label %else51, !dbg !88

then50:                                           ; preds = %merge35
  %out53 = load i64, ptr %out, align 8, !dbg !88
  %call54 = call i64 @marshal_result_err_local(i64 -10), !dbg !88
  %call55 = call i64 @List.push(i64 %out53, i64 %call54), !dbg !88
  %out56 = load i64, ptr %out, align 8, !dbg !90
  %ret.ptr57 = inttoptr i64 %out56 to ptr, !dbg !90
  ret ptr %ret.ptr57, !dbg !90

else51:                                           ; preds = %merge35
  br label %merge52, !dbg !90

merge52:                                          ; preds = %else51
  %off = alloca i64, align 8, !dbg !91
  store i64 2064, ptr %off, align 8, !dbg !91
    #dbg_declare(ptr %off, !70, !DIExpression(), !92)
  %i = alloca i64, align 8, !dbg !93
  store i64 0, ptr %i, align 8, !dbg !93
    #dbg_declare(ptr %i, !71, !DIExpression(), !94)
  br label %while.cond, !dbg !95

while.cond:                                       ; preds = %merge87, %merge52
  %i58 = load i64, ptr %i, align 8, !dbg !95
  %expected59 = load i64, ptr %expected, align 8, !dbg !95
  %lt60 = icmp slt i64 %i58, %expected59, !dbg !95
  %lt.i6461 = zext i1 %lt60 to i64, !dbg !95
  %cond62 = trunc i64 %lt.i6461 to i1, !dbg !95
  br i1 %cond62, label %while.body, label %while.end, !dbg !95

while.body:                                       ; preds = %while.cond
  %off63 = load i64, ptr %off, align 8, !dbg !95
  %add64 = add i64 %off63, 8, !dbg !95
  %shmem_size65 = load i64, ptr %shmem_size, align 8, !dbg !95
  %gt = icmp sgt i64 %add64, %shmem_size65, !dbg !95
  %gt.i64 = zext i1 %gt to i64, !dbg !95
  %cond66 = trunc i64 %gt.i64 to i1, !dbg !95
  br i1 %cond66, label %then67, label %else68, !dbg !95

while.end:                                        ; preds = %while.cond
  %out177 = load i64, ptr %out, align 8, !dbg !96
  %ret.ptr178 = inttoptr i64 %out177 to ptr, !dbg !96
  ret ptr %ret.ptr178, !dbg !96

then67:                                           ; preds = %while.body
  %out70 = load i64, ptr %out, align 8, !dbg !95
  %call71 = call i64 @marshal_result_err_local(i64 -1), !dbg !95
  %call72 = call i64 @List.push(i64 %out70, i64 %call71), !dbg !95
  %out73 = load i64, ptr %out, align 8, !dbg !97
  %ret.ptr74 = inttoptr i64 %out73 to ptr, !dbg !97
  ret ptr %ret.ptr74, !dbg !97

else68:                                           ; preds = %while.body
  br label %merge69, !dbg !97

merge69:                                          ; preds = %else68
  %shmem_addr75 = load i64, ptr %shmem_addr, align 8, !dbg !98
  %off76 = load i64, ptr %off, align 8, !dbg !98
  %add77 = add i64 %shmem_addr75, %off76, !dbg !98
  %vload.ptr78 = inttoptr i64 %add77 to ptr, !dbg !98
  %vload79 = load volatile i64, ptr %vload.ptr78, align 8, !dbg !98
  %tag = alloca i64, align 8, !dbg !98
  store i64 %vload79, ptr %tag, align 8, !dbg !98
    #dbg_declare(ptr %tag, !72, !DIExpression(), !99)
  %off80 = load i64, ptr %off, align 8, !dbg !100
  %add81 = add i64 %off80, 8, !dbg !100
  store i64 %add81, ptr %off, align 8, !dbg !100
  %eq82 = icmp eq i64 %vload79, 3, !dbg !100
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !100
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !100
  br i1 %cond84, label %then85, label %else86, !dbg !100

then85:                                           ; preds = %merge69
  %out88 = load i64, ptr %out, align 8, !dbg !100
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !100
  store i64 0, ptr %field, align 8, !dbg !100
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !100
  store i64 3, ptr %field89, align 8, !dbg !100
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !100
  store i64 0, ptr %field90, align 8, !dbg !100
  %call91 = call i64 @List.new(), !dbg !100
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !100
  store i64 %call91, ptr %field92, align 8, !dbg !100
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !100
  %call93 = call i64 @List.push(i64 %out88, i64 %struct.i64), !dbg !100
  br label %merge87, !dbg !100

else86:                                           ; preds = %merge69
  %ne94 = icmp ne i64 %vload79, 0, !dbg !100
  %ne.i6495 = zext i1 %ne94 to i64, !dbg !100
  %and.l = trunc i64 %ne.i6495 to i1, !dbg !100
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !100

merge87:                                          ; preds = %merge141, %then85
  %ifval174 = phi i64 [ %call93, %then85 ], [ %call173, %merge141 ], !dbg !101
  %i175 = load i64, ptr %i, align 8, !dbg !102
  %add176 = add i64 %i175, 1, !dbg !102
  store i64 %add176, ptr %i, align 8, !dbg !102
  br label %while.cond, !dbg !102

and.rhs:                                          ; preds = %else86
  %ne96 = icmp ne i64 %vload79, 1, !dbg !100
  %ne.i6497 = zext i1 %ne96 to i64, !dbg !100
  %and.r = trunc i64 %ne.i6497 to i1, !dbg !100
  br label %and.merge, !dbg !100

and.merge:                                        ; preds = %and.rhs, %else86
  %and = phi i64 [ 0, %else86 ], [ %ne.i6497, %and.rhs ], !dbg !100
  %and.l98 = trunc i64 %and to i1, !dbg !100
  br i1 %and.l98, label %and.rhs99, label %and.merge100, !dbg !100

and.rhs99:                                        ; preds = %and.merge
  %ne101 = icmp ne i64 %vload79, 2, !dbg !100
  %ne.i64102 = zext i1 %ne101 to i64, !dbg !100
  %and.r103 = trunc i64 %ne.i64102 to i1, !dbg !100
  br label %and.merge100, !dbg !100

and.merge100:                                     ; preds = %and.rhs99, %and.merge
  %and104 = phi i64 [ 0, %and.merge ], [ %ne.i64102, %and.rhs99 ], !dbg !100
  %cond105 = trunc i64 %and104 to i1, !dbg !100
  br i1 %cond105, label %then106, label %else107, !dbg !100

then106:                                          ; preds = %and.merge100
  %out109 = load i64, ptr %out, align 8, !dbg !100
  %call110 = call i64 @marshal_result_err_local(i64 -3), !dbg !100
  %call111 = call i64 @List.push(i64 %out109, i64 %call110), !dbg !100
  %out112 = load i64, ptr %out, align 8, !dbg !103
  %ret.ptr113 = inttoptr i64 %out112 to ptr, !dbg !103
  ret ptr %ret.ptr113, !dbg !103

else107:                                          ; preds = %and.merge100
  br label %merge108, !dbg !103

merge108:                                         ; preds = %else107
  %off114 = load i64, ptr %off, align 8, !dbg !103
  %add115 = add i64 %off114, 8, !dbg !103
  %shmem_size116 = load i64, ptr %shmem_size, align 8, !dbg !103
  %gt117 = icmp sgt i64 %add115, %shmem_size116, !dbg !103
  %gt.i64118 = zext i1 %gt117 to i64, !dbg !103
  %cond119 = trunc i64 %gt.i64118 to i1, !dbg !103
  br i1 %cond119, label %then120, label %else121, !dbg !103

then120:                                          ; preds = %merge108
  %out123 = load i64, ptr %out, align 8, !dbg !103
  %call124 = call i64 @marshal_result_err_local(i64 -1), !dbg !103
  %call125 = call i64 @List.push(i64 %out123, i64 %call124), !dbg !103
  %out126 = load i64, ptr %out, align 8, !dbg !104
  %ret.ptr127 = inttoptr i64 %out126 to ptr, !dbg !104
  ret ptr %ret.ptr127, !dbg !104

else121:                                          ; preds = %merge108
  br label %merge122, !dbg !104

merge122:                                         ; preds = %else121
  %shmem_addr128 = load i64, ptr %shmem_addr, align 8, !dbg !105
  %off129 = load i64, ptr %off, align 8, !dbg !105
  %add130 = add i64 %shmem_addr128, %off129, !dbg !105
  %vload.ptr131 = inttoptr i64 %add130 to ptr, !dbg !105
  %vload132 = load volatile i64, ptr %vload.ptr131, align 8, !dbg !105
  %value = alloca i64, align 8, !dbg !105
  store i64 %vload132, ptr %value, align 8, !dbg !105
    #dbg_declare(ptr %value, !73, !DIExpression(), !106)
  %off133 = load i64, ptr %off, align 8, !dbg !107
  %add134 = add i64 %off133, 8, !dbg !107
  store i64 %add134, ptr %off, align 8, !dbg !107
  %data = alloca i64, align 8, !dbg !108
  %call135 = call i64 @List.new(), !dbg !108
  store i64 %call135, ptr %data, align 8, !dbg !108
    #dbg_declare(ptr %data, !74, !DIExpression(), !109)
  %eq136 = icmp eq i64 %vload79, 2, !dbg !108
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !108
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !108
  br i1 %cond138, label %then139, label %else140, !dbg !108

then139:                                          ; preds = %merge122
  %shmem_size142 = load i64, ptr %shmem_size, align 8, !dbg !110
  %off143 = load i64, ptr %off, align 8, !dbg !110
  %sub = sub i64 %shmem_size142, %off143, !dbg !110
  %remaining = alloca i64, align 8, !dbg !110
  store i64 %sub, ptr %remaining, align 8, !dbg !110
    #dbg_declare(ptr %remaining, !75, !DIExpression(), !111)
  %call144 = call i64 @safe_padded_bytes(i64 %vload132, i64 %sub), !dbg !112
  %pad_i = alloca i64, align 8, !dbg !112
  store i64 %call144, ptr %pad_i, align 8, !dbg !112
    #dbg_declare(ptr %pad_i, !76, !DIExpression(), !113)
  %lt145 = icmp slt i64 %call144, 0, !dbg !112
  %lt.i64146 = zext i1 %lt145 to i64, !dbg !112
  %cond147 = trunc i64 %lt.i64146 to i1, !dbg !112
  br i1 %cond147, label %then148, label %else149, !dbg !112

else140:                                          ; preds = %merge122
  br label %merge141, !dbg !101

merge141:                                         ; preds = %else140, %merge150
  %ifval = phi i64 [ %add164, %merge150 ], [ 0, %else140 ], !dbg !101
  %out165 = load i64, ptr %out, align 8, !dbg !101
  %struct166 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !101
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct166, i32 0, i32 0, !dbg !101
  store i64 0, ptr %field167, align 8, !dbg !101
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct166, i32 0, i32 1, !dbg !101
  store i64 %vload79, ptr %field168, align 8, !dbg !101
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct166, i32 0, i32 2, !dbg !101
  store i64 %vload132, ptr %field169, align 8, !dbg !101
  %data170 = load i64, ptr %data, align 8, !dbg !101
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct166, i32 0, i32 3, !dbg !101
  store i64 %data170, ptr %field171, align 8, !dbg !101
  %struct.i64172 = ptrtoint ptr %struct166 to i64, !dbg !101
  %call173 = call i64 @List.push(i64 %out165, i64 %struct.i64172), !dbg !101
  br label %merge87, !dbg !101

then148:                                          ; preds = %then139
  %out151 = load i64, ptr %out, align 8, !dbg !112
  %call152 = call i64 @marshal_result_err_local(i64 %call144), !dbg !112
  %call153 = call i64 @List.push(i64 %out151, i64 %call152), !dbg !112
  %out154 = load i64, ptr %out, align 8, !dbg !114
  %ret.ptr155 = inttoptr i64 %out154 to ptr, !dbg !114
  ret ptr %ret.ptr155, !dbg !114

else149:                                          ; preds = %then139
  br label %merge150, !dbg !114

merge150:                                         ; preds = %else149
  %shmem_addr156 = load i64, ptr %shmem_addr, align 8, !dbg !115
  %off157 = load i64, ptr %off, align 8, !dbg !115
  %call158 = call i64 @read_bytes(i64 %shmem_addr156, i64 %off157, i64 %vload132), !dbg !115
  store i64 %call158, ptr %data, align 8, !dbg !115
  %off159 = load i64, ptr %off, align 8, !dbg !116
  %add160 = add i64 %off159, %vload132, !dbg !116
  store i64 %add160, ptr %off, align 8, !dbg !116
  %call161 = call i64 @padded_bytes(i64 %vload132), !dbg !117
  %sub162 = sub i64 %call161, %vload132, !dbg !117
  %pad_extra = alloca i64, align 8, !dbg !117
  store i64 %sub162, ptr %pad_extra, align 8, !dbg !117
    #dbg_declare(ptr %pad_extra, !77, !DIExpression(), !118)
  %off163 = load i64, ptr %off, align 8, !dbg !101
  %add164 = add i64 %off163, %sub162, !dbg !101
  store i64 %add164, ptr %off, align 8, !dbg !101
  br label %merge141, !dbg !101
}

declare i64 @List.push(i64, i64)

declare i64 @safe_padded_bytes(i64, i64)

declare i64 @read_bytes(i64, i64, i64)

declare i64 @padded_bytes(i64)

define ptr @process_ffi_marshal_batch(ptr %0, i64 %1, ptr %2) !dbg !119 {
entry:
  %mgr = alloca ptr, align 8, !dbg !96
  store ptr %0, ptr %mgr, align 8, !dbg !96
  %worker_id = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %worker_id, align 8, !dbg !96
  %calls = alloca ptr, align 8, !dbg !96
  store ptr %2, ptr %calls, align 8, !dbg !96
  %out = alloca i64, align 8, !dbg !129
  %call = call i64 @List.new(), !dbg !129
  store i64 %call, ptr %out, align 8, !dbg !129
    #dbg_declare(ptr %out, !121, !DIExpression(), !130)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !131
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !131
  %a.ptr = inttoptr i64 %mgr1 to ptr, !dbg !131
  %call3 = call i64 @handle_index(ptr %a.ptr, i64 %worker_id2), !dbg !131
  %idx = alloca i64, align 8, !dbg !131
  store i64 %call3, ptr %idx, align 8, !dbg !131
    #dbg_declare(ptr %idx, !122, !DIExpression(), !132)
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !131
  %xm.ptr = inttoptr i64 %mgr4 to ptr, !dbg !131
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !131
  %call5 = call i64 @List.len(i64 %fget), !dbg !131
  %ge = icmp sge i64 %call3, %call5, !dbg !131
  %ge.i64 = zext i1 %ge to i64, !dbg !131
  %cond = trunc i64 %ge.i64 to i1, !dbg !131
  br i1 %cond, label %then, label %else, !dbg !131

then:                                             ; preds = %entry
  %out6 = load i64, ptr %out, align 8, !dbg !131
  %call7 = call i64 @marshal_result_err_local(i64 -7), !dbg !131
  %call8 = call i64 @List.push(i64 %out6, i64 %call7), !dbg !131
  %out9 = load i64, ptr %out, align 8, !dbg !133
  %ret.ptr = inttoptr i64 %out9 to ptr, !dbg !133
  ret ptr %ret.ptr, !dbg !133

else:                                             ; preds = %entry
  br label %merge, !dbg !133

merge:                                            ; preds = %else
  %mgr10 = load i64, ptr %mgr, align 8, !dbg !134
  %xm.ptr11 = inttoptr i64 %mgr10 to ptr, !dbg !134
  %fget12 = call i64 @ProcessFfiManager.__field_get_worker_handles(ptr %xm.ptr11), !dbg !134
  %idx13 = call i64 @List.__index(i64 %fget12, i64 %call3), !dbg !134
  %handle = alloca i64, align 8, !dbg !134
  store i64 %idx13, ptr %handle, align 8, !dbg !134
    #dbg_declare(ptr %handle, !123, !DIExpression(), !135)
  %call14 = call i64 @worker_handle_shmem_addr(i64 %idx13), !dbg !136
  %shmem_addr = alloca i64, align 8, !dbg !136
  store i64 %call14, ptr %shmem_addr, align 8, !dbg !136
    #dbg_declare(ptr %shmem_addr, !124, !DIExpression(), !137)
  %eq = icmp eq i64 %call14, 0, !dbg !136
  %eq.i64 = zext i1 %eq to i64, !dbg !136
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !136
  br i1 %cond15, label %then16, label %else17, !dbg !136

then16:                                           ; preds = %merge
  %out19 = load i64, ptr %out, align 8, !dbg !136
  %call20 = call i64 @marshal_result_err_local(i64 -6), !dbg !136
  %call21 = call i64 @List.push(i64 %out19, i64 %call20), !dbg !136
  %out22 = load i64, ptr %out, align 8, !dbg !138
  %ret.ptr23 = inttoptr i64 %out22 to ptr, !dbg !138
  ret ptr %ret.ptr23, !dbg !138

else17:                                           ; preds = %merge
  br label %merge18, !dbg !138

merge18:                                          ; preds = %else17
  %mgr24 = load i64, ptr %mgr, align 8, !dbg !139
  %call25 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr24), !dbg !139
  %call26 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %call25), !dbg !139
  %shmem_size = alloca i64, align 8, !dbg !139
  store i64 %call26, ptr %shmem_size, align 8, !dbg !139
    #dbg_declare(ptr %shmem_size, !125, !DIExpression(), !140)
  %calls27 = load i64, ptr %calls, align 8, !dbg !141
  %a.ptr28 = inttoptr i64 %calls27 to ptr, !dbg !141
  %call29 = call i64 @batch_encode(i64 %call14, i64 %call26, ptr %a.ptr28), !dbg !141
  %enc_rc = alloca i64, align 8, !dbg !141
  store i64 %call29, ptr %enc_rc, align 8, !dbg !141
    #dbg_declare(ptr %enc_rc, !126, !DIExpression(), !142)
  %ne = icmp ne i64 %call29, 0, !dbg !141
  %ne.i64 = zext i1 %ne to i64, !dbg !141
  %cond30 = trunc i64 %ne.i64 to i1, !dbg !141
  br i1 %cond30, label %then31, label %else32, !dbg !141

then31:                                           ; preds = %merge18
  %out34 = load i64, ptr %out, align 8, !dbg !141
  %call35 = call i64 @marshal_result_err_local(i64 %call29), !dbg !141
  %call36 = call i64 @List.push(i64 %out34, i64 %call35), !dbg !141
  %out37 = load i64, ptr %out, align 8, !dbg !143
  %ret.ptr38 = inttoptr i64 %out37 to ptr, !dbg !143
  ret ptr %ret.ptr38, !dbg !143

else32:                                           ; preds = %merge18
  br label %merge33, !dbg !143

merge33:                                          ; preds = %else32
  %mgr39 = load i64, ptr %mgr, align 8, !dbg !144
  %xm.ptr40 = inttoptr i64 %mgr39 to ptr, !dbg !144
  %fget41 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr40), !dbg !144
  %call42 = call i64 @worker_spawner_signal_worker(i64 %fget41, i64 %idx13, i64 1), !dbg !144
  %signaled = alloca i64, align 8, !dbg !144
  store i64 %call42, ptr %signaled, align 8, !dbg !144
    #dbg_declare(ptr %signaled, !127, !DIExpression(), !145)
  %not.cmp = icmp eq i64 %call42, 0, !dbg !144
  %not = zext i1 %not.cmp to i64, !dbg !144
  %cond43 = trunc i64 %not to i1, !dbg !144
  br i1 %cond43, label %then44, label %else45, !dbg !144

then44:                                           ; preds = %merge33
  %out47 = load i64, ptr %out, align 8, !dbg !144
  %call48 = call i64 @marshal_result_err_local(i64 -8), !dbg !144
  %call49 = call i64 @List.push(i64 %out47, i64 %call48), !dbg !144
  %out50 = load i64, ptr %out, align 8, !dbg !146
  %ret.ptr51 = inttoptr i64 %out50 to ptr, !dbg !146
  ret ptr %ret.ptr51, !dbg !146

else45:                                           ; preds = %merge33
  br label %merge46, !dbg !146

merge46:                                          ; preds = %else45
  %mgr52 = load i64, ptr %mgr, align 8, !dbg !147
  %xm.ptr53 = inttoptr i64 %mgr52 to ptr, !dbg !147
  %fget54 = call i64 @ProcessFfiManager.__field_get_spawner(ptr %xm.ptr53), !dbg !147
  %call55 = call i64 @worker_spawner_wait_for_worker(i64 %fget54, i64 %idx13), !dbg !147
  %wait_rc = alloca i64, align 8, !dbg !147
  store i64 %call55, ptr %wait_rc, align 8, !dbg !147
    #dbg_declare(ptr %wait_rc, !128, !DIExpression(), !148)
  %lt = icmp slt i64 %call55, 0, !dbg !147
  %lt.i64 = zext i1 %lt to i64, !dbg !147
  %cond56 = trunc i64 %lt.i64 to i1, !dbg !147
  br i1 %cond56, label %then57, label %else58, !dbg !147

then57:                                           ; preds = %merge46
  %out60 = load i64, ptr %out, align 8, !dbg !147
  %call61 = call i64 @marshal_result_err_local(i64 -9), !dbg !147
  %call62 = call i64 @List.push(i64 %out60, i64 %call61), !dbg !147
  %out63 = load i64, ptr %out, align 8, !dbg !149
  %ret.ptr64 = inttoptr i64 %out63 to ptr, !dbg !149
  ret ptr %ret.ptr64, !dbg !149

else58:                                           ; preds = %merge46
  br label %merge59, !dbg !149

merge59:                                          ; preds = %else58
  %calls65 = load i64, ptr %calls, align 8, !dbg !150
  %call66 = call i64 @List.len(i64 %calls65), !dbg !150
  %call67 = call ptr @batch_decode(i64 %call14, i64 %call26, i64 %call66), !dbg !150
  %r.nat = ptrtoint ptr %call67 to i64, !dbg !150
  %ret.ptr68 = inttoptr i64 %r.nat to ptr, !dbg !150
  ret ptr %ret.ptr68, !dbg !150
}

declare i64 @ProcessFfiManager.__field_get_worker_handles(i64)

declare i64 @worker_handle_shmem_addr(i64)

declare i64 @WorkerConfig.__field_get_shmem_size_bytes(i64)

declare i64 @ProcessFfiManager.__field_get_config(i64)

declare i64 @worker_spawner_signal_worker(i64, i64, i64)

declare i64 @ProcessFfiManager.__field_get_spawner(i64)

declare i64 @worker_spawner_wait_for_worker(i64, i64)

define i64 @marshal_test_case_u64_roundtrip(i64 %0, i64 %1) !dbg !151 {
entry:
  %shmem = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %shmem, align 8, !dbg !150
  %size = alloca i64, align 8, !dbg !150
  store i64 %1, ptr %size, align 8, !dbg !150
  %args = alloca i64, align 8, !dbg !155
  %call = call i64 @List.new(), !dbg !155
  store i64 %call, ptr %args, align 8, !dbg !155
    #dbg_declare(ptr %args, !153, !DIExpression(), !156)
  %args1 = load i64, ptr %args, align 8, !dbg !155
  %call2 = call i64 @marshal_arg_u64(i64 57005), !dbg !155
  %call3 = call i64 @List.push(i64 %args1, i64 %call2), !dbg !155
  %args4 = load i64, ptr %args, align 8, !dbg !155
  %call5 = call i64 @marshal_arg_u64(i64 48879), !dbg !155
  %call6 = call i64 @List.push(i64 %args4, i64 %call5), !dbg !155
  %args7 = load i64, ptr %args, align 8, !dbg !155
  %call8 = call i64 @marshal_arg_u64(i64 51966), !dbg !155
  %call9 = call i64 @List.push(i64 %args7, i64 %call8), !dbg !155
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !157
  %size11 = load i64, ptr %size, align 8, !dbg !157
  %args12 = load i64, ptr %args, align 8, !dbg !157
  %call13 = call i64 @marshal_encode(i64 %shmem10, i64 %size11, i64 42, i64 %args12), !dbg !157
  %rc = alloca i64, align 8, !dbg !157
  store i64 %call13, ptr %rc, align 8, !dbg !157
    #dbg_declare(ptr %rc, !154, !DIExpression(), !158)
  %ne = icmp ne i64 %call13, 0, !dbg !157
  %ne.i64 = zext i1 %ne to i64, !dbg !157
  %cond = trunc i64 %ne.i64 to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  ret i64 100, !dbg !159

else:                                             ; preds = %entry
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %shmem14 = load i64, ptr %shmem, align 8, !dbg !159
  %call15 = call i64 @marshal_test_read_magic(i64 %shmem14), !dbg !159
  br i1 false, label %then16, label %else17, !dbg !159

then16:                                           ; preds = %merge
  ret i64 101, !dbg !160

else17:                                           ; preds = %merge
  br label %merge18, !dbg !160

merge18:                                          ; preds = %else17
  %shmem19 = load i64, ptr %shmem, align 8, !dbg !160
  %call20 = call i64 @marshal_test_read_u64(i64 %shmem19, i64 8), !dbg !160
  %ne21 = icmp ne i64 %call20, 42, !dbg !160
  %ne.i6422 = zext i1 %ne21 to i64, !dbg !160
  %cond23 = trunc i64 %ne.i6422 to i1, !dbg !160
  br i1 %cond23, label %then24, label %else25, !dbg !160

then24:                                           ; preds = %merge18
  ret i64 102, !dbg !161

else25:                                           ; preds = %merge18
  br label %merge26, !dbg !161

merge26:                                          ; preds = %else25
  %shmem27 = load i64, ptr %shmem, align 8, !dbg !161
  %call28 = call i64 @marshal_test_read_u64(i64 %shmem27, i64 16), !dbg !161
  %ne29 = icmp ne i64 %call28, 3, !dbg !161
  %ne.i6430 = zext i1 %ne29 to i64, !dbg !161
  %cond31 = trunc i64 %ne.i6430 to i1, !dbg !161
  br i1 %cond31, label %then32, label %else33, !dbg !161

then32:                                           ; preds = %merge26
  ret i64 103, !dbg !162

else33:                                           ; preds = %merge26
  br label %merge34, !dbg !162

merge34:                                          ; preds = %else33
  %shmem35 = load i64, ptr %shmem, align 8, !dbg !162
  %call36 = call i64 @marshal_test_read_u64(i64 %shmem35, i64 24), !dbg !162
  %ne37 = icmp ne i64 %call36, 0, !dbg !162
  %ne.i6438 = zext i1 %ne37 to i64, !dbg !162
  %cond39 = trunc i64 %ne.i6438 to i1, !dbg !162
  br i1 %cond39, label %then40, label %else41, !dbg !162

then40:                                           ; preds = %merge34
  ret i64 104, !dbg !163

else41:                                           ; preds = %merge34
  br label %merge42, !dbg !163

merge42:                                          ; preds = %else41
  %shmem43 = load i64, ptr %shmem, align 8, !dbg !163
  %call44 = call i64 @marshal_test_read_u64(i64 %shmem43, i64 32), !dbg !163
  %ne45 = icmp ne i64 %call44, 0, !dbg !163
  %ne.i6446 = zext i1 %ne45 to i64, !dbg !163
  %cond47 = trunc i64 %ne.i6446 to i1, !dbg !163
  br i1 %cond47, label %then48, label %else49, !dbg !163

then48:                                           ; preds = %merge42
  ret i64 110, !dbg !164

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !164

merge50:                                          ; preds = %else49
  %shmem51 = load i64, ptr %shmem, align 8, !dbg !164
  %call52 = call i64 @marshal_test_read_u64(i64 %shmem51, i64 40), !dbg !164
  %ne53 = icmp ne i64 %call52, 57005, !dbg !164
  %ne.i6454 = zext i1 %ne53 to i64, !dbg !164
  %cond55 = trunc i64 %ne.i6454 to i1, !dbg !164
  br i1 %cond55, label %then56, label %else57, !dbg !164

then56:                                           ; preds = %merge50
  ret i64 111, !dbg !165

else57:                                           ; preds = %merge50
  br label %merge58, !dbg !165

merge58:                                          ; preds = %else57
  %shmem59 = load i64, ptr %shmem, align 8, !dbg !165
  %call60 = call i64 @marshal_test_read_u64(i64 %shmem59, i64 48), !dbg !165
  %ne61 = icmp ne i64 %call60, 0, !dbg !165
  %ne.i6462 = zext i1 %ne61 to i64, !dbg !165
  %cond63 = trunc i64 %ne.i6462 to i1, !dbg !165
  br i1 %cond63, label %then64, label %else65, !dbg !165

then64:                                           ; preds = %merge58
  ret i64 112, !dbg !166

else65:                                           ; preds = %merge58
  br label %merge66, !dbg !166

merge66:                                          ; preds = %else65
  %shmem67 = load i64, ptr %shmem, align 8, !dbg !166
  %call68 = call i64 @marshal_test_read_u64(i64 %shmem67, i64 56), !dbg !166
  %ne69 = icmp ne i64 %call68, 48879, !dbg !166
  %ne.i6470 = zext i1 %ne69 to i64, !dbg !166
  %cond71 = trunc i64 %ne.i6470 to i1, !dbg !166
  br i1 %cond71, label %then72, label %else73, !dbg !166

then72:                                           ; preds = %merge66
  ret i64 113, !dbg !167

else73:                                           ; preds = %merge66
  br label %merge74, !dbg !167

merge74:                                          ; preds = %else73
  %shmem75 = load i64, ptr %shmem, align 8, !dbg !167
  %call76 = call i64 @marshal_test_read_u64(i64 %shmem75, i64 64), !dbg !167
  %ne77 = icmp ne i64 %call76, 0, !dbg !167
  %ne.i6478 = zext i1 %ne77 to i64, !dbg !167
  %cond79 = trunc i64 %ne.i6478 to i1, !dbg !167
  br i1 %cond79, label %then80, label %else81, !dbg !167

then80:                                           ; preds = %merge74
  ret i64 114, !dbg !168

else81:                                           ; preds = %merge74
  br label %merge82, !dbg !168

merge82:                                          ; preds = %else81
  %shmem83 = load i64, ptr %shmem, align 8, !dbg !168
  %call84 = call i64 @marshal_test_read_u64(i64 %shmem83, i64 72), !dbg !168
  %ne85 = icmp ne i64 %call84, 51966, !dbg !168
  %ne.i6486 = zext i1 %ne85 to i64, !dbg !168
  %cond87 = trunc i64 %ne.i6486 to i1, !dbg !168
  br i1 %cond87, label %then88, label %else89, !dbg !168

then88:                                           ; preds = %merge82
  ret i64 115, !dbg !169

else89:                                           ; preds = %merge82
  br label %merge90, !dbg !169

merge90:                                          ; preds = %else89
  ret i64 0, !dbg !170
}

declare i64 @marshal_arg_u64(i64)

declare i64 @marshal_encode(i64, i64, i64, i64)

declare i64 @marshal_test_read_magic(i64)

declare i64 @marshal_test_read_u64(i64, i64)

define i64 @marshal_test_case_bytes_encode(i64 %0, i64 %1) !dbg !171 {
entry:
  %shmem = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %shmem, align 8, !dbg !170
  %size = alloca i64, align 8, !dbg !170
  store i64 %1, ptr %size, align 8, !dbg !170
  %payload = alloca i64, align 8, !dbg !177
  %call = call i64 @List.new(), !dbg !177
  store i64 %call, ptr %payload, align 8, !dbg !177
    #dbg_declare(ptr %payload, !173, !DIExpression(), !178)
  %payload1 = load i64, ptr %payload, align 8, !dbg !177
  %call2 = call i64 @List.push(i64 %payload1, i64 104), !dbg !177
  %payload3 = load i64, ptr %payload, align 8, !dbg !177
  %call4 = call i64 @List.push(i64 %payload3, i64 101), !dbg !177
  %payload5 = load i64, ptr %payload, align 8, !dbg !177
  %call6 = call i64 @List.push(i64 %payload5, i64 108), !dbg !177
  %payload7 = load i64, ptr %payload, align 8, !dbg !177
  %call8 = call i64 @List.push(i64 %payload7, i64 108), !dbg !177
  %payload9 = load i64, ptr %payload, align 8, !dbg !177
  %call10 = call i64 @List.push(i64 %payload9, i64 111), !dbg !177
  %args = alloca i64, align 8, !dbg !179
  %call11 = call i64 @List.new(), !dbg !179
  store i64 %call11, ptr %args, align 8, !dbg !179
    #dbg_declare(ptr %args, !174, !DIExpression(), !180)
  %args12 = load i64, ptr %args, align 8, !dbg !179
  %payload13 = load i64, ptr %payload, align 8, !dbg !179
  %call14 = call i64 @marshal_arg_bytes(i64 %payload13), !dbg !179
  %call15 = call i64 @List.push(i64 %args12, i64 %call14), !dbg !179
  %shmem16 = load i64, ptr %shmem, align 8, !dbg !181
  %size17 = load i64, ptr %size, align 8, !dbg !181
  %args18 = load i64, ptr %args, align 8, !dbg !181
  %call19 = call i64 @marshal_encode(i64 %shmem16, i64 %size17, i64 7, i64 %args18), !dbg !181
  %rc = alloca i64, align 8, !dbg !181
  store i64 %call19, ptr %rc, align 8, !dbg !181
    #dbg_declare(ptr %rc, !175, !DIExpression(), !182)
  %ne = icmp ne i64 %call19, 0, !dbg !181
  %ne.i64 = zext i1 %ne to i64, !dbg !181
  %cond = trunc i64 %ne.i64 to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

then:                                             ; preds = %entry
  ret i64 200, !dbg !183

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %shmem20 = load i64, ptr %shmem, align 8, !dbg !183
  %call21 = call i64 @marshal_test_read_u64(i64 %shmem20, i64 16), !dbg !183
  %ne22 = icmp ne i64 %call21, 1, !dbg !183
  %ne.i6423 = zext i1 %ne22 to i64, !dbg !183
  %cond24 = trunc i64 %ne.i6423 to i1, !dbg !183
  br i1 %cond24, label %then25, label %else26, !dbg !183

then25:                                           ; preds = %merge
  ret i64 201, !dbg !184

else26:                                           ; preds = %merge
  br label %merge27, !dbg !184

merge27:                                          ; preds = %else26
  %shmem28 = load i64, ptr %shmem, align 8, !dbg !184
  %call29 = call i64 @marshal_test_read_u64(i64 %shmem28, i64 32), !dbg !184
  %ne30 = icmp ne i64 %call29, 2, !dbg !184
  %ne.i6431 = zext i1 %ne30 to i64, !dbg !184
  %cond32 = trunc i64 %ne.i6431 to i1, !dbg !184
  br i1 %cond32, label %then33, label %else34, !dbg !184

then33:                                           ; preds = %merge27
  ret i64 202, !dbg !185

else34:                                           ; preds = %merge27
  br label %merge35, !dbg !185

merge35:                                          ; preds = %else34
  %shmem36 = load i64, ptr %shmem, align 8, !dbg !185
  %call37 = call i64 @marshal_test_read_u64(i64 %shmem36, i64 40), !dbg !185
  %ne38 = icmp ne i64 %call37, 5, !dbg !185
  %ne.i6439 = zext i1 %ne38 to i64, !dbg !185
  %cond40 = trunc i64 %ne.i6439 to i1, !dbg !185
  br i1 %cond40, label %then41, label %else42, !dbg !185

then41:                                           ; preds = %merge35
  ret i64 203, !dbg !186

else42:                                           ; preds = %merge35
  br label %merge43, !dbg !186

merge43:                                          ; preds = %else42
  %shmem44 = load i64, ptr %shmem, align 8, !dbg !187
  %call45 = call i64 @marshal_test_read_u64(i64 %shmem44, i64 48), !dbg !187
  %got = alloca i64, align 8, !dbg !187
  store i64 %call45, ptr %got, align 8, !dbg !187
    #dbg_declare(ptr %got, !176, !DIExpression(), !188)
  %and = and i64 %call45, 255, !dbg !187
  %ne46 = icmp ne i64 %and, 104, !dbg !187
  %ne.i6447 = zext i1 %ne46 to i64, !dbg !187
  %cond48 = trunc i64 %ne.i6447 to i1, !dbg !187
  br i1 %cond48, label %then49, label %else50, !dbg !187

then49:                                           ; preds = %merge43
  %and52 = and i64 %call45, 255, !dbg !189
  %add = add i64 210, %and52, !dbg !189
  ret i64 %add, !dbg !189

else50:                                           ; preds = %merge43
  br label %merge51, !dbg !189

merge51:                                          ; preds = %else50
  %shr = ashr i64 %call45, 8, !dbg !189
  %and53 = and i64 %shr, 255, !dbg !189
  %ne54 = icmp ne i64 %and53, 101, !dbg !189
  %ne.i6455 = zext i1 %ne54 to i64, !dbg !189
  %cond56 = trunc i64 %ne.i6455 to i1, !dbg !189
  br i1 %cond56, label %then57, label %else58, !dbg !189

then57:                                           ; preds = %merge51
  ret i64 220, !dbg !190

else58:                                           ; preds = %merge51
  br label %merge59, !dbg !190

merge59:                                          ; preds = %else58
  %shr60 = ashr i64 %call45, 16, !dbg !190
  %and61 = and i64 %shr60, 255, !dbg !190
  %ne62 = icmp ne i64 %and61, 108, !dbg !190
  %ne.i6463 = zext i1 %ne62 to i64, !dbg !190
  %cond64 = trunc i64 %ne.i6463 to i1, !dbg !190
  br i1 %cond64, label %then65, label %else66, !dbg !190

then65:                                           ; preds = %merge59
  ret i64 230, !dbg !191

else66:                                           ; preds = %merge59
  br label %merge67, !dbg !191

merge67:                                          ; preds = %else66
  %shr68 = ashr i64 %call45, 24, !dbg !191
  %and69 = and i64 %shr68, 255, !dbg !191
  %ne70 = icmp ne i64 %and69, 108, !dbg !191
  %ne.i6471 = zext i1 %ne70 to i64, !dbg !191
  %cond72 = trunc i64 %ne.i6471 to i1, !dbg !191
  br i1 %cond72, label %then73, label %else74, !dbg !191

then73:                                           ; preds = %merge67
  ret i64 240, !dbg !192

else74:                                           ; preds = %merge67
  br label %merge75, !dbg !192

merge75:                                          ; preds = %else74
  %shr76 = ashr i64 %call45, 32, !dbg !192
  %and77 = and i64 %shr76, 255, !dbg !192
  %ne78 = icmp ne i64 %and77, 111, !dbg !192
  %ne.i6479 = zext i1 %ne78 to i64, !dbg !192
  %cond80 = trunc i64 %ne.i6479 to i1, !dbg !192
  br i1 %cond80, label %then81, label %else82, !dbg !192

then81:                                           ; preds = %merge75
  ret i64 250, !dbg !193

else82:                                           ; preds = %merge75
  br label %merge83, !dbg !193

merge83:                                          ; preds = %else82
  ret i64 0, !dbg !194
}

declare i64 @marshal_arg_bytes(i64)

define i64 @marshal_test_case_overflow(i64 %0, i64 %1) !dbg !195 {
entry:
  %shmem = alloca i64, align 8, !dbg !194
  store i64 %0, ptr %shmem, align 8, !dbg !194
  %size = alloca i64, align 8, !dbg !194
  store i64 %1, ptr %size, align 8, !dbg !194
  %payload = alloca i64, align 8, !dbg !201
  %call = call i64 @List.new(), !dbg !201
  store i64 %call, ptr %payload, align 8, !dbg !201
    #dbg_declare(ptr %payload, !197, !DIExpression(), !202)
  %i = alloca i64, align 8, !dbg !203
  store i64 0, ptr %i, align 8, !dbg !203
    #dbg_declare(ptr %i, !198, !DIExpression(), !204)
  br label %while.cond, !dbg !205

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !205
  %lt = icmp slt i64 %i1, 3000, !dbg !205
  %lt.i64 = zext i1 %lt to i64, !dbg !205
  %cond = trunc i64 %lt.i64 to i1, !dbg !205
  br i1 %cond, label %while.body, label %while.end, !dbg !205

while.body:                                       ; preds = %while.cond
  %payload2 = load i64, ptr %payload, align 8, !dbg !205
  %call3 = call i64 @List.push(i64 %payload2, i64 171), !dbg !205
  %i4 = load i64, ptr %i, align 8, !dbg !206
  %add = add i64 %i4, 1, !dbg !206
  store i64 %add, ptr %i, align 8, !dbg !206
  br label %while.cond, !dbg !206

while.end:                                        ; preds = %while.cond
  %args = alloca i64, align 8, !dbg !207
  %call5 = call i64 @List.new(), !dbg !207
  store i64 %call5, ptr %args, align 8, !dbg !207
    #dbg_declare(ptr %args, !199, !DIExpression(), !208)
  %args6 = load i64, ptr %args, align 8, !dbg !207
  %payload7 = load i64, ptr %payload, align 8, !dbg !207
  %call8 = call i64 @marshal_arg_bytes(i64 %payload7), !dbg !207
  %call9 = call i64 @List.push(i64 %args6, i64 %call8), !dbg !207
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !209
  %size11 = load i64, ptr %size, align 8, !dbg !209
  %args12 = load i64, ptr %args, align 8, !dbg !209
  %call13 = call i64 @marshal_encode(i64 %shmem10, i64 %size11, i64 1, i64 %args12), !dbg !209
  %rc = alloca i64, align 8, !dbg !209
  store i64 %call13, ptr %rc, align 8, !dbg !209
    #dbg_declare(ptr %rc, !200, !DIExpression(), !210)
  %ne = icmp ne i64 %call13, -1, !dbg !209
  %ne.i64 = zext i1 %ne to i64, !dbg !209
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !209
  br i1 %cond14, label %then, label %else, !dbg !209

then:                                             ; preds = %while.end
  ret i64 300, !dbg !211

else:                                             ; preds = %while.end
  br label %merge, !dbg !211

merge:                                            ; preds = %else
  ret i64 0, !dbg !212
}

define i64 @marshal_test_case_decode_u64(i64 %0, i64 %1) !dbg !213 {
entry:
  %shmem = alloca i64, align 8, !dbg !212
  store i64 %0, ptr %shmem, align 8, !dbg !212
  %size = alloca i64, align 8, !dbg !212
  store i64 %1, ptr %size, align 8, !dbg !212
  %args = alloca i64, align 8, !dbg !218
  %call = call i64 @List.new(), !dbg !218
  store i64 %call, ptr %args, align 8, !dbg !218
    #dbg_declare(ptr %args, !215, !DIExpression(), !219)
  %args1 = load i64, ptr %args, align 8, !dbg !218
  %call2 = call i64 @marshal_arg_void(), !dbg !218
  %call3 = call i64 @List.push(i64 %args1, i64 %call2), !dbg !218
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !220
  %size5 = load i64, ptr %size, align 8, !dbg !220
  %args6 = load i64, ptr %args, align 8, !dbg !220
  %call7 = call i64 @marshal_encode(i64 %shmem4, i64 %size5, i64 9, i64 %args6), !dbg !220
  %rc = alloca i64, align 8, !dbg !220
  store i64 %call7, ptr %rc, align 8, !dbg !220
    #dbg_declare(ptr %rc, !216, !DIExpression(), !221)
  %ne = icmp ne i64 %call7, 0, !dbg !220
  %ne.i64 = zext i1 %ne to i64, !dbg !220
  %cond = trunc i64 %ne.i64 to i1, !dbg !220
  br i1 %cond, label %then, label %else, !dbg !220

then:                                             ; preds = %entry
  ret i64 400, !dbg !222

else:                                             ; preds = %entry
  br label %merge, !dbg !222

merge:                                            ; preds = %else
  %shmem8 = load i64, ptr %shmem, align 8, !dbg !222
  %call9 = call i64 @marshal_test_write_u64_reply(i64 %shmem8, i64 4276993775), !dbg !222
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !223
  %size11 = load i64, ptr %size, align 8, !dbg !223
  %call12 = call i64 @marshal_decode_result(i64 %shmem10, i64 %size11), !dbg !223
  %r = alloca i64, align 8, !dbg !223
  store i64 %call12, ptr %r, align 8, !dbg !223
    #dbg_declare(ptr %r, !217, !DIExpression(), !224)
  %call13 = call i64 @marshal_result_ok(i64 %call12), !dbg !223
  %not.cmp = icmp eq i64 %call13, 0, !dbg !223
  %not = zext i1 %not.cmp to i64, !dbg !223
  %cond14 = trunc i64 %not to i1, !dbg !223
  br i1 %cond14, label %then15, label %else16, !dbg !223

then15:                                           ; preds = %merge
  ret i64 401, !dbg !225

else16:                                           ; preds = %merge
  br label %merge17, !dbg !225

merge17:                                          ; preds = %else16
  %call18 = call i64 @marshal_result_tag(i64 %call12), !dbg !225
  %ne19 = icmp ne i64 %call18, 0, !dbg !225
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !225
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !225
  br i1 %cond21, label %then22, label %else23, !dbg !225

then22:                                           ; preds = %merge17
  ret i64 402, !dbg !226

else23:                                           ; preds = %merge17
  br label %merge24, !dbg !226

merge24:                                          ; preds = %else23
  %call25 = call i64 @marshal_result_value(i64 %call12), !dbg !226
  %ne26 = icmp ne i64 %call25, 4276993775, !dbg !226
  %ne.i6427 = zext i1 %ne26 to i64, !dbg !226
  %cond28 = trunc i64 %ne.i6427 to i1, !dbg !226
  br i1 %cond28, label %then29, label %else30, !dbg !226

then29:                                           ; preds = %merge24
  ret i64 403, !dbg !227

else30:                                           ; preds = %merge24
  br label %merge31, !dbg !227

merge31:                                          ; preds = %else30
  ret i64 0, !dbg !228
}

declare i64 @marshal_arg_void()

declare i64 @marshal_test_write_u64_reply(i64, i64)

declare i64 @marshal_decode_result(i64, i64)

declare i64 @marshal_result_ok(i64)

declare i64 @marshal_result_tag(i64)

declare i64 @marshal_result_value(i64)

define i64 @marshal_test_case_bad_magic(i64 %0, i64 %1) !dbg !229 {
entry:
  %shmem = alloca i64, align 8, !dbg !228
  store i64 %0, ptr %shmem, align 8, !dbg !228
  %size = alloca i64, align 8, !dbg !228
  store i64 %1, ptr %size, align 8, !dbg !228
  %args = alloca i64, align 8, !dbg !234
  %call = call i64 @List.new(), !dbg !234
  store i64 %call, ptr %args, align 8, !dbg !234
    #dbg_declare(ptr %args, !231, !DIExpression(), !235)
  %args1 = load i64, ptr %args, align 8, !dbg !234
  %call2 = call i64 @marshal_arg_void(), !dbg !234
  %call3 = call i64 @List.push(i64 %args1, i64 %call2), !dbg !234
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !236
  %size5 = load i64, ptr %size, align 8, !dbg !236
  %args6 = load i64, ptr %args, align 8, !dbg !236
  %call7 = call i64 @marshal_encode(i64 %shmem4, i64 %size5, i64 9, i64 %args6), !dbg !236
  %rc = alloca i64, align 8, !dbg !236
  store i64 %call7, ptr %rc, align 8, !dbg !236
    #dbg_declare(ptr %rc, !232, !DIExpression(), !237)
  %ne = icmp ne i64 %call7, 0, !dbg !236
  %ne.i64 = zext i1 %ne to i64, !dbg !236
  %cond = trunc i64 %ne.i64 to i1, !dbg !236
  br i1 %cond, label %then, label %else, !dbg !236

then:                                             ; preds = %entry
  ret i64 500, !dbg !238

else:                                             ; preds = %entry
  br label %merge, !dbg !238

merge:                                            ; preds = %else
  %shmem8 = load i64, ptr %shmem, align 8, !dbg !238
  %call9 = call i64 @marshal_test_corrupt_reply_magic(i64 %shmem8), !dbg !238
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !239
  %size11 = load i64, ptr %size, align 8, !dbg !239
  %call12 = call i64 @marshal_decode_result(i64 %shmem10, i64 %size11), !dbg !239
  %r = alloca i64, align 8, !dbg !239
  store i64 %call12, ptr %r, align 8, !dbg !239
    #dbg_declare(ptr %r, !233, !DIExpression(), !240)
  %call13 = call i64 @marshal_result_ok(i64 %call12), !dbg !239
  %cond14 = trunc i64 %call13 to i1, !dbg !239
  br i1 %cond14, label %then15, label %else16, !dbg !239

then15:                                           ; preds = %merge
  ret i64 501, !dbg !241

else16:                                           ; preds = %merge
  br label %merge17, !dbg !241

merge17:                                          ; preds = %else16
  %call18 = call i64 @marshal_result_error_code(i64 %call12), !dbg !241
  %ne19 = icmp ne i64 %call18, -5, !dbg !241
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !241
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !241
  br i1 %cond21, label %then22, label %else23, !dbg !241

then22:                                           ; preds = %merge17
  ret i64 502, !dbg !242

else23:                                           ; preds = %merge17
  br label %merge24, !dbg !242

merge24:                                          ; preds = %else23
  ret i64 0, !dbg !243
}

declare i64 @marshal_test_corrupt_reply_magic(i64)

declare i64 @marshal_result_error_code(i64)

define i64 @marshal_test_case_decode_bytes(i64 %0, i64 %1) !dbg !244 {
entry:
  %shmem = alloca i64, align 8, !dbg !243
  store i64 %0, ptr %shmem, align 8, !dbg !243
  %size = alloca i64, align 8, !dbg !243
  store i64 %1, ptr %size, align 8, !dbg !243
  %args = alloca i64, align 8, !dbg !250
  %call = call i64 @List.new(), !dbg !250
  store i64 %call, ptr %args, align 8, !dbg !250
    #dbg_declare(ptr %args, !246, !DIExpression(), !251)
  %args1 = load i64, ptr %args, align 8, !dbg !250
  %call2 = call i64 @marshal_arg_void(), !dbg !250
  %call3 = call i64 @List.push(i64 %args1, i64 %call2), !dbg !250
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !252
  %size5 = load i64, ptr %size, align 8, !dbg !252
  %args6 = load i64, ptr %args, align 8, !dbg !252
  %call7 = call i64 @marshal_encode(i64 %shmem4, i64 %size5, i64 9, i64 %args6), !dbg !252
  %rc = alloca i64, align 8, !dbg !252
  store i64 %call7, ptr %rc, align 8, !dbg !252
    #dbg_declare(ptr %rc, !247, !DIExpression(), !253)
  %ne = icmp ne i64 %call7, 0, !dbg !252
  %ne.i64 = zext i1 %ne to i64, !dbg !252
  %cond = trunc i64 %ne.i64 to i1, !dbg !252
  br i1 %cond, label %then, label %else, !dbg !252

then:                                             ; preds = %entry
  ret i64 600, !dbg !254

else:                                             ; preds = %entry
  br label %merge, !dbg !254

merge:                                            ; preds = %else
  %payload = alloca i64, align 8, !dbg !255
  %call8 = call i64 @List.new(), !dbg !255
  store i64 %call8, ptr %payload, align 8, !dbg !255
    #dbg_declare(ptr %payload, !248, !DIExpression(), !256)
  %payload9 = load i64, ptr %payload, align 8, !dbg !255
  %call10 = call i64 @List.push(i64 %payload9, i64 17), !dbg !255
  %payload11 = load i64, ptr %payload, align 8, !dbg !255
  %call12 = call i64 @List.push(i64 %payload11, i64 34), !dbg !255
  %payload13 = load i64, ptr %payload, align 8, !dbg !255
  %call14 = call i64 @List.push(i64 %payload13, i64 51), !dbg !255
  %shmem15 = load i64, ptr %shmem, align 8, !dbg !255
  %payload16 = load i64, ptr %payload, align 8, !dbg !255
  %call17 = call i64 @marshal_test_write_bytes_reply(i64 %shmem15, i64 %payload16), !dbg !255
  %shmem18 = load i64, ptr %shmem, align 8, !dbg !257
  %size19 = load i64, ptr %size, align 8, !dbg !257
  %call20 = call i64 @marshal_decode_result(i64 %shmem18, i64 %size19), !dbg !257
  %r = alloca i64, align 8, !dbg !257
  store i64 %call20, ptr %r, align 8, !dbg !257
    #dbg_declare(ptr %r, !249, !DIExpression(), !258)
  %call21 = call i64 @marshal_result_ok(i64 %call20), !dbg !257
  %not.cmp = icmp eq i64 %call21, 0, !dbg !257
  %not = zext i1 %not.cmp to i64, !dbg !257
  %cond22 = trunc i64 %not to i1, !dbg !257
  br i1 %cond22, label %then23, label %else24, !dbg !257

then23:                                           ; preds = %merge
  ret i64 601, !dbg !259

else24:                                           ; preds = %merge
  br label %merge25, !dbg !259

merge25:                                          ; preds = %else24
  %call26 = call i64 @marshal_result_tag(i64 %call20), !dbg !259
  %ne27 = icmp ne i64 %call26, 2, !dbg !259
  %ne.i6428 = zext i1 %ne27 to i64, !dbg !259
  %cond29 = trunc i64 %ne.i6428 to i1, !dbg !259
  br i1 %cond29, label %then30, label %else31, !dbg !259

then30:                                           ; preds = %merge25
  ret i64 602, !dbg !260

else31:                                           ; preds = %merge25
  br label %merge32, !dbg !260

merge32:                                          ; preds = %else31
  %call33 = call i64 @marshal_result_value(i64 %call20), !dbg !260
  %ne34 = icmp ne i64 %call33, 3, !dbg !260
  %ne.i6435 = zext i1 %ne34 to i64, !dbg !260
  %cond36 = trunc i64 %ne.i6435 to i1, !dbg !260
  br i1 %cond36, label %then37, label %else38, !dbg !260

then37:                                           ; preds = %merge32
  ret i64 603, !dbg !261

else38:                                           ; preds = %merge32
  br label %merge39, !dbg !261

merge39:                                          ; preds = %else38
  %call40 = call i64 @marshal_result_data_len(i64 %call20), !dbg !261
  %ne41 = icmp ne i64 %call40, 3, !dbg !261
  %ne.i6442 = zext i1 %ne41 to i64, !dbg !261
  %cond43 = trunc i64 %ne.i6442 to i1, !dbg !261
  br i1 %cond43, label %then44, label %else45, !dbg !261

then44:                                           ; preds = %merge39
  ret i64 604, !dbg !262

else45:                                           ; preds = %merge39
  br label %merge46, !dbg !262

merge46:                                          ; preds = %else45
  %call47 = call i64 @marshal_result_data_byte(i64 %call20, i64 0), !dbg !262
  %ne48 = icmp ne i64 %call47, 17, !dbg !262
  %ne.i6449 = zext i1 %ne48 to i64, !dbg !262
  %cond50 = trunc i64 %ne.i6449 to i1, !dbg !262
  br i1 %cond50, label %then51, label %else52, !dbg !262

then51:                                           ; preds = %merge46
  ret i64 605, !dbg !263

else52:                                           ; preds = %merge46
  br label %merge53, !dbg !263

merge53:                                          ; preds = %else52
  %call54 = call i64 @marshal_result_data_byte(i64 %call20, i64 1), !dbg !263
  %ne55 = icmp ne i64 %call54, 34, !dbg !263
  %ne.i6456 = zext i1 %ne55 to i64, !dbg !263
  %cond57 = trunc i64 %ne.i6456 to i1, !dbg !263
  br i1 %cond57, label %then58, label %else59, !dbg !263

then58:                                           ; preds = %merge53
  ret i64 606, !dbg !264

else59:                                           ; preds = %merge53
  br label %merge60, !dbg !264

merge60:                                          ; preds = %else59
  %call61 = call i64 @marshal_result_data_byte(i64 %call20, i64 2), !dbg !264
  %ne62 = icmp ne i64 %call61, 51, !dbg !264
  %ne.i6463 = zext i1 %ne62 to i64, !dbg !264
  %cond64 = trunc i64 %ne.i6463 to i1, !dbg !264
  br i1 %cond64, label %then65, label %else66, !dbg !264

then65:                                           ; preds = %merge60
  ret i64 607, !dbg !265

else66:                                           ; preds = %merge60
  br label %merge67, !dbg !265

merge67:                                          ; preds = %else66
  ret i64 0, !dbg !266
}

declare i64 @marshal_test_write_bytes_reply(i64, i64)

declare i64 @marshal_result_data_len(i64)

declare i64 @marshal_result_data_byte(i64, i64)

define i64 @marshal_test_case_i64_bits(i64 %0, i64 %1) !dbg !267 {
entry:
  %shmem = alloca i64, align 8, !dbg !266
  store i64 %0, ptr %shmem, align 8, !dbg !266
  %size = alloca i64, align 8, !dbg !266
  store i64 %1, ptr %size, align 8, !dbg !266
  %call = call i64 @marshal_arg_i64(i64 -1), !dbg !280
  %a_neg1 = alloca i64, align 8, !dbg !280
  store i64 %call, ptr %a_neg1, align 8, !dbg !280
    #dbg_declare(ptr %a_neg1, !269, !DIExpression(), !281)
  %call1 = call i64 @marshal_arg_value(i64 %call), !dbg !280
  %ne = icmp ne i64 %call1, -1, !dbg !280
  %ne.i64 = zext i1 %ne to i64, !dbg !280
  %cond = trunc i64 %ne.i64 to i1, !dbg !280
  br i1 %cond, label %then, label %else, !dbg !280

then:                                             ; preds = %entry
  ret i64 700, !dbg !282

else:                                             ; preds = %entry
  br label %merge, !dbg !282

merge:                                            ; preds = %else
  %i64_max = alloca i64, align 8, !dbg !283
  store i64 9223372036854775807, ptr %i64_max, align 8, !dbg !283
    #dbg_declare(ptr %i64_max, !270, !DIExpression(), !284)
  %i64_min = alloca i64, align 8, !dbg !285
  store i64 -9223372036854775808, ptr %i64_min, align 8, !dbg !285
    #dbg_declare(ptr %i64_min, !271, !DIExpression(), !286)
  %call2 = call i64 @marshal_arg_i64(i64 -9223372036854775808), !dbg !287
  %a_min = alloca i64, align 8, !dbg !287
  store i64 %call2, ptr %a_min, align 8, !dbg !287
    #dbg_declare(ptr %a_min, !272, !DIExpression(), !288)
  %call3 = call i64 @marshal_arg_value(i64 %call2), !dbg !287
  %ne4 = icmp ne i64 %call3, -9223372036854775808, !dbg !287
  %ne.i645 = zext i1 %ne4 to i64, !dbg !287
  %cond6 = trunc i64 %ne.i645 to i1, !dbg !287
  br i1 %cond6, label %then7, label %else8, !dbg !287

then7:                                            ; preds = %merge
  ret i64 701, !dbg !289

else8:                                            ; preds = %merge
  br label %merge9, !dbg !289

merge9:                                           ; preds = %else8
  %call10 = call i64 @marshal_arg_i64(i64 -9223372036854775807), !dbg !290
  %a_min_p1 = alloca i64, align 8, !dbg !290
  store i64 %call10, ptr %a_min_p1, align 8, !dbg !290
    #dbg_declare(ptr %a_min_p1, !273, !DIExpression(), !291)
  %call11 = call i64 @marshal_arg_value(i64 %call10), !dbg !290
  %ne12 = icmp ne i64 %call11, -9223372036854775807, !dbg !290
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !290
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !290
  br i1 %cond14, label %then15, label %else16, !dbg !290

then15:                                           ; preds = %merge9
  ret i64 702, !dbg !292

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !292

merge17:                                          ; preds = %else16
  %call18 = call i64 @marshal_arg_i64(i64 0), !dbg !293
  %a_zero = alloca i64, align 8, !dbg !293
  store i64 %call18, ptr %a_zero, align 8, !dbg !293
    #dbg_declare(ptr %a_zero, !274, !DIExpression(), !294)
  %call19 = call i64 @marshal_arg_value(i64 %call18), !dbg !293
  %ne20 = icmp ne i64 %call19, 0, !dbg !293
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !293
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !293
  br i1 %cond22, label %then23, label %else24, !dbg !293

then23:                                           ; preds = %merge17
  ret i64 703, !dbg !295

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !295

merge25:                                          ; preds = %else24
  %call26 = call i64 @marshal_arg_i64(i64 1), !dbg !296
  %a_one = alloca i64, align 8, !dbg !296
  store i64 %call26, ptr %a_one, align 8, !dbg !296
    #dbg_declare(ptr %a_one, !275, !DIExpression(), !297)
  %call27 = call i64 @marshal_arg_value(i64 %call26), !dbg !296
  %ne28 = icmp ne i64 %call27, 1, !dbg !296
  %ne.i6429 = zext i1 %ne28 to i64, !dbg !296
  %cond30 = trunc i64 %ne.i6429 to i1, !dbg !296
  br i1 %cond30, label %then31, label %else32, !dbg !296

then31:                                           ; preds = %merge25
  ret i64 704, !dbg !298

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !298

merge33:                                          ; preds = %else32
  %call34 = call i64 @marshal_arg_i64(i64 9223372036854775807), !dbg !299
  %a_max = alloca i64, align 8, !dbg !299
  store i64 %call34, ptr %a_max, align 8, !dbg !299
    #dbg_declare(ptr %a_max, !276, !DIExpression(), !300)
  %call35 = call i64 @marshal_arg_value(i64 %call34), !dbg !299
  %ne36 = icmp ne i64 %call35, 9223372036854775807, !dbg !299
  %ne.i6437 = zext i1 %ne36 to i64, !dbg !299
  %cond38 = trunc i64 %ne.i6437 to i1, !dbg !299
  br i1 %cond38, label %then39, label %else40, !dbg !299

then39:                                           ; preds = %merge33
  ret i64 705, !dbg !301

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !301

merge41:                                          ; preds = %else40
  %args = alloca i64, align 8, !dbg !302
  %call42 = call i64 @List.new(), !dbg !302
  store i64 %call42, ptr %args, align 8, !dbg !302
    #dbg_declare(ptr %args, !277, !DIExpression(), !303)
  %args43 = load i64, ptr %args, align 8, !dbg !302
  %call44 = call i64 @marshal_arg_void(), !dbg !302
  %call45 = call i64 @List.push(i64 %args43, i64 %call44), !dbg !302
  %shmem46 = load i64, ptr %shmem, align 8, !dbg !304
  %size47 = load i64, ptr %size, align 8, !dbg !304
  %args48 = load i64, ptr %args, align 8, !dbg !304
  %call49 = call i64 @marshal_encode(i64 %shmem46, i64 %size47, i64 9, i64 %args48), !dbg !304
  %rc = alloca i64, align 8, !dbg !304
  store i64 %call49, ptr %rc, align 8, !dbg !304
    #dbg_declare(ptr %rc, !278, !DIExpression(), !305)
  %ne50 = icmp ne i64 %call49, 0, !dbg !304
  %ne.i6451 = zext i1 %ne50 to i64, !dbg !304
  %cond52 = trunc i64 %ne.i6451 to i1, !dbg !304
  br i1 %cond52, label %then53, label %else54, !dbg !304

then53:                                           ; preds = %merge41
  ret i64 710, !dbg !306

else54:                                           ; preds = %merge41
  br label %merge55, !dbg !306

merge55:                                          ; preds = %else54
  %shmem56 = load i64, ptr %shmem, align 8, !dbg !306
  %call57 = call i64 @marshal_test_write_i64_reply(i64 %shmem56, i64 -1), !dbg !306
  %shmem58 = load i64, ptr %shmem, align 8, !dbg !307
  %size59 = load i64, ptr %size, align 8, !dbg !307
  %call60 = call i64 @marshal_decode_result(i64 %shmem58, i64 %size59), !dbg !307
  %r = alloca i64, align 8, !dbg !307
  store i64 %call60, ptr %r, align 8, !dbg !307
    #dbg_declare(ptr %r, !279, !DIExpression(), !308)
  %call61 = call i64 @marshal_result_ok(i64 %call60), !dbg !307
  %not.cmp = icmp eq i64 %call61, 0, !dbg !307
  %not = zext i1 %not.cmp to i64, !dbg !307
  %cond62 = trunc i64 %not to i1, !dbg !307
  br i1 %cond62, label %then63, label %else64, !dbg !307

then63:                                           ; preds = %merge55
  ret i64 711, !dbg !309

else64:                                           ; preds = %merge55
  br label %merge65, !dbg !309

merge65:                                          ; preds = %else64
  %call66 = call i64 @marshal_result_tag(i64 %call60), !dbg !309
  %ne67 = icmp ne i64 %call66, 1, !dbg !309
  %ne.i6468 = zext i1 %ne67 to i64, !dbg !309
  %cond69 = trunc i64 %ne.i6468 to i1, !dbg !309
  br i1 %cond69, label %then70, label %else71, !dbg !309

then70:                                           ; preds = %merge65
  ret i64 712, !dbg !310

else71:                                           ; preds = %merge65
  br label %merge72, !dbg !310

merge72:                                          ; preds = %else71
  %call73 = call i64 @marshal_result_value(i64 %call60), !dbg !310
  %ne74 = icmp ne i64 %call73, -1, !dbg !310
  %ne.i6475 = zext i1 %ne74 to i64, !dbg !310
  %cond76 = trunc i64 %ne.i6475 to i1, !dbg !310
  br i1 %cond76, label %then77, label %else78, !dbg !310

then77:                                           ; preds = %merge72
  ret i64 713, !dbg !311

else78:                                           ; preds = %merge72
  br label %merge79, !dbg !311

merge79:                                          ; preds = %else78
  ret i64 0, !dbg !312
}

declare i64 @marshal_arg_i64(i64)

declare i64 @marshal_arg_value(i64)

declare i64 @marshal_test_write_i64_reply(i64, i64)

define i64 @marshal_test_case_byte_len_overflow(i64 %0, i64 %1) !dbg !313 {
entry:
  %shmem = alloca i64, align 8, !dbg !312
  store i64 %0, ptr %shmem, align 8, !dbg !312
  %size = alloca i64, align 8, !dbg !312
  store i64 %1, ptr %size, align 8, !dbg !312
  %args = alloca i64, align 8, !dbg !318
  %call = call i64 @List.new(), !dbg !318
  store i64 %call, ptr %args, align 8, !dbg !318
    #dbg_declare(ptr %args, !315, !DIExpression(), !319)
  %args1 = load i64, ptr %args, align 8, !dbg !318
  %call2 = call i64 @marshal_arg_void(), !dbg !318
  %call3 = call i64 @List.push(i64 %args1, i64 %call2), !dbg !318
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !320
  %size5 = load i64, ptr %size, align 8, !dbg !320
  %args6 = load i64, ptr %args, align 8, !dbg !320
  %call7 = call i64 @marshal_encode(i64 %shmem4, i64 %size5, i64 9, i64 %args6), !dbg !320
  %rc = alloca i64, align 8, !dbg !320
  store i64 %call7, ptr %rc, align 8, !dbg !320
    #dbg_declare(ptr %rc, !316, !DIExpression(), !321)
  %ne = icmp ne i64 %call7, 0, !dbg !320
  %ne.i64 = zext i1 %ne to i64, !dbg !320
  %cond = trunc i64 %ne.i64 to i1, !dbg !320
  br i1 %cond, label %then, label %else, !dbg !320

then:                                             ; preds = %entry
  ret i64 800, !dbg !322

else:                                             ; preds = %entry
  br label %merge, !dbg !322

merge:                                            ; preds = %else
  %shmem8 = load i64, ptr %shmem, align 8, !dbg !322
  %call9 = call i64 @marshal_test_write_bytes_reply_raw_len(i64 %shmem8, i64 -16), !dbg !322
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !323
  %size11 = load i64, ptr %size, align 8, !dbg !323
  %call12 = call i64 @marshal_decode_result(i64 %shmem10, i64 %size11), !dbg !323
  %r = alloca i64, align 8, !dbg !323
  store i64 %call12, ptr %r, align 8, !dbg !323
    #dbg_declare(ptr %r, !317, !DIExpression(), !324)
  %call13 = call i64 @marshal_result_ok(i64 %call12), !dbg !323
  %cond14 = trunc i64 %call13 to i1, !dbg !323
  br i1 %cond14, label %then15, label %else16, !dbg !323

then15:                                           ; preds = %merge
  ret i64 801, !dbg !325

else16:                                           ; preds = %merge
  br label %merge17, !dbg !325

merge17:                                          ; preds = %else16
  %call18 = call i64 @marshal_result_error_code(i64 %call12), !dbg !325
  %ne19 = icmp ne i64 %call18, -11, !dbg !325
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !325
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !325
  br i1 %cond21, label %then22, label %else23, !dbg !325

then22:                                           ; preds = %merge17
  ret i64 802, !dbg !326

else23:                                           ; preds = %merge17
  br label %merge24, !dbg !326

merge24:                                          ; preds = %else23
  ret i64 0, !dbg !327
}

declare i64 @marshal_test_write_bytes_reply_raw_len(i64, i64)

define i64 @marshal_test_case_batch_status_err(i64 %0, i64 %1) !dbg !328 {
entry:
  %shmem = alloca i64, align 8, !dbg !327
  store i64 %0, ptr %shmem, align 8, !dbg !327
  %size = alloca i64, align 8, !dbg !327
  store i64 %1, ptr %size, align 8, !dbg !327
  %shmem1 = load i64, ptr %shmem, align 8, !dbg !327
  %call = call i64 @marshal_test_write_batch_header(i64 %shmem1, i64 1, i64 1), !dbg !327
  %shmem2 = load i64, ptr %shmem, align 8, !dbg !327
  %call3 = call i64 @marshal_test_write_at(i64 %shmem2, i64 2064, i64 0), !dbg !327
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !327
  %call5 = call i64 @marshal_test_write_at(i64 %shmem4, i64 2072, i64 42), !dbg !327
  %shmem6 = load i64, ptr %shmem, align 8, !dbg !332
  %size7 = load i64, ptr %size, align 8, !dbg !332
  %call8 = call ptr @batch_decode_for_test(i64 %shmem6, i64 %size7, i64 1), !dbg !332
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !332
  %results = alloca i64, align 8, !dbg !332
  store i64 %r.nat, ptr %results, align 8, !dbg !332
    #dbg_declare(ptr %results, !330, !DIExpression(), !333)
  %call9 = call i64 @List.len(i64 %r.nat), !dbg !332
  %ne = icmp ne i64 %call9, 1, !dbg !332
  %ne.i64 = zext i1 %ne to i64, !dbg !332
  %cond = trunc i64 %ne.i64 to i1, !dbg !332
  br i1 %cond, label %then, label %else, !dbg !332

then:                                             ; preds = %entry
  ret i64 900, !dbg !334

else:                                             ; preds = %entry
  br label %merge, !dbg !334

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %r.nat, i64 0), !dbg !335
  %r = alloca i64, align 8, !dbg !335
  store i64 %idx, ptr %r, align 8, !dbg !335
    #dbg_declare(ptr %r, !331, !DIExpression(), !336)
  %call10 = call i64 @marshal_result_ok(i64 %idx), !dbg !335
  %cond11 = trunc i64 %call10 to i1, !dbg !335
  br i1 %cond11, label %then12, label %else13, !dbg !335

then12:                                           ; preds = %merge
  ret i64 901, !dbg !337

else13:                                           ; preds = %merge
  br label %merge14, !dbg !337

merge14:                                          ; preds = %else13
  %call15 = call i64 @marshal_result_error_code(i64 %idx), !dbg !337
  %ne16 = icmp ne i64 %call15, -4, !dbg !337
  %ne.i6417 = zext i1 %ne16 to i64, !dbg !337
  %cond18 = trunc i64 %ne.i6417 to i1, !dbg !337
  br i1 %cond18, label %then19, label %else20, !dbg !337

then19:                                           ; preds = %merge14
  ret i64 902, !dbg !338

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !338

merge21:                                          ; preds = %else20
  ret i64 0, !dbg !339
}

declare i64 @marshal_test_write_batch_header(i64, i64, i64)

declare i64 @marshal_test_write_at(i64, i64, i64)

define ptr @batch_decode_for_test(i64 %0, i64 %1, i64 %2) !dbg !340 {
entry:
  %shmem = alloca i64, align 8, !dbg !341
  store i64 %0, ptr %shmem, align 8, !dbg !341
  %size = alloca i64, align 8, !dbg !341
  store i64 %1, ptr %size, align 8, !dbg !341
  %expected = alloca i64, align 8, !dbg !341
  store i64 %2, ptr %expected, align 8, !dbg !341
  %shmem1 = load i64, ptr %shmem, align 8, !dbg !346
  %size2 = load i64, ptr %size, align 8, !dbg !346
  %expected3 = load i64, ptr %expected, align 8, !dbg !346
  %call = call ptr @batch_decode(i64 %shmem1, i64 %size2, i64 %expected3), !dbg !346
  %r.nat = ptrtoint ptr %call to i64, !dbg !346
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !346
  ret ptr %ret.ptr, !dbg !346
}

define i64 @marshal_test_case_batch_mixed(i64 %0, i64 %1) !dbg !347 {
entry:
  %shmem = alloca i64, align 8, !dbg !339
  store i64 %0, ptr %shmem, align 8, !dbg !339
  %size = alloca i64, align 8, !dbg !339
  store i64 %1, ptr %size, align 8, !dbg !339
  %shmem1 = load i64, ptr %shmem, align 8, !dbg !339
  %call = call i64 @marshal_test_write_batch_header(i64 %shmem1, i64 3, i64 0), !dbg !339
  %off = alloca i64, align 8, !dbg !354
  store i64 2064, ptr %off, align 8, !dbg !354
    #dbg_declare(ptr %off, !349, !DIExpression(), !355)
  %shmem2 = load i64, ptr %shmem, align 8, !dbg !354
  %off3 = load i64, ptr %off, align 8, !dbg !354
  %call4 = call i64 @marshal_test_write_at(i64 %shmem2, i64 %off3, i64 0), !dbg !354
  %shmem5 = load i64, ptr %shmem, align 8, !dbg !354
  %off6 = load i64, ptr %off, align 8, !dbg !354
  %add = add i64 %off6, 8, !dbg !354
  %call7 = call i64 @marshal_test_write_at(i64 %shmem5, i64 %add, i64 42), !dbg !354
  %off8 = load i64, ptr %off, align 8, !dbg !356
  %add9 = add i64 %off8, 16, !dbg !356
  store i64 %add9, ptr %off, align 8, !dbg !356
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !356
  %off11 = load i64, ptr %off, align 8, !dbg !356
  %call12 = call i64 @marshal_test_write_at(i64 %shmem10, i64 %off11, i64 3), !dbg !356
  %off13 = load i64, ptr %off, align 8, !dbg !357
  %add14 = add i64 %off13, 8, !dbg !357
  store i64 %add14, ptr %off, align 8, !dbg !357
  %shmem15 = load i64, ptr %shmem, align 8, !dbg !357
  %off16 = load i64, ptr %off, align 8, !dbg !357
  %call17 = call i64 @marshal_test_write_at(i64 %shmem15, i64 %off16, i64 2), !dbg !357
  %shmem18 = load i64, ptr %shmem, align 8, !dbg !357
  %off19 = load i64, ptr %off, align 8, !dbg !357
  %add20 = add i64 %off19, 8, !dbg !357
  %call21 = call i64 @marshal_test_write_at(i64 %shmem18, i64 %add20, i64 1), !dbg !357
  %shmem22 = load i64, ptr %shmem, align 8, !dbg !357
  %off23 = load i64, ptr %off, align 8, !dbg !357
  %add24 = add i64 %off23, 16, !dbg !357
  %call25 = call i64 @marshal_test_write_at(i64 %shmem22, i64 %add24, i64 120), !dbg !357
  %shmem26 = load i64, ptr %shmem, align 8, !dbg !358
  %size27 = load i64, ptr %size, align 8, !dbg !358
  %call28 = call ptr @batch_decode_for_test(i64 %shmem26, i64 %size27, i64 3), !dbg !358
  %r.nat = ptrtoint ptr %call28 to i64, !dbg !358
  %results = alloca i64, align 8, !dbg !358
  store i64 %r.nat, ptr %results, align 8, !dbg !358
    #dbg_declare(ptr %results, !350, !DIExpression(), !359)
  %call29 = call i64 @List.len(i64 %r.nat), !dbg !358
  %ne = icmp ne i64 %call29, 3, !dbg !358
  %ne.i64 = zext i1 %ne to i64, !dbg !358
  %cond = trunc i64 %ne.i64 to i1, !dbg !358
  br i1 %cond, label %then, label %else, !dbg !358

then:                                             ; preds = %entry
  ret i64 1000, !dbg !360

else:                                             ; preds = %entry
  br label %merge, !dbg !360

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %r.nat, i64 0), !dbg !361
  %r0 = alloca i64, align 8, !dbg !361
  store i64 %idx, ptr %r0, align 8, !dbg !361
    #dbg_declare(ptr %r0, !351, !DIExpression(), !362)
  %call30 = call i64 @marshal_result_ok(i64 %idx), !dbg !361
  %not.cmp = icmp eq i64 %call30, 0, !dbg !361
  %not = zext i1 %not.cmp to i64, !dbg !361
  %cond31 = trunc i64 %not to i1, !dbg !361
  br i1 %cond31, label %then32, label %else33, !dbg !361

then32:                                           ; preds = %merge
  ret i64 1001, !dbg !363

else33:                                           ; preds = %merge
  br label %merge34, !dbg !363

merge34:                                          ; preds = %else33
  %call35 = call i64 @marshal_result_tag(i64 %idx), !dbg !363
  %ne36 = icmp ne i64 %call35, 0, !dbg !363
  %ne.i6437 = zext i1 %ne36 to i64, !dbg !363
  %cond38 = trunc i64 %ne.i6437 to i1, !dbg !363
  br i1 %cond38, label %then39, label %else40, !dbg !363

then39:                                           ; preds = %merge34
  ret i64 1002, !dbg !364

else40:                                           ; preds = %merge34
  br label %merge41, !dbg !364

merge41:                                          ; preds = %else40
  %call42 = call i64 @marshal_result_value(i64 %idx), !dbg !364
  %ne43 = icmp ne i64 %call42, 42, !dbg !364
  %ne.i6444 = zext i1 %ne43 to i64, !dbg !364
  %cond45 = trunc i64 %ne.i6444 to i1, !dbg !364
  br i1 %cond45, label %then46, label %else47, !dbg !364

then46:                                           ; preds = %merge41
  ret i64 1003, !dbg !365

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !365

merge48:                                          ; preds = %else47
  %idx49 = call i64 @List.__index(i64 %r.nat, i64 1), !dbg !366
  %r1 = alloca i64, align 8, !dbg !366
  store i64 %idx49, ptr %r1, align 8, !dbg !366
    #dbg_declare(ptr %r1, !352, !DIExpression(), !367)
  %call50 = call i64 @marshal_result_ok(i64 %idx49), !dbg !366
  %not.cmp51 = icmp eq i64 %call50, 0, !dbg !366
  %not52 = zext i1 %not.cmp51 to i64, !dbg !366
  %cond53 = trunc i64 %not52 to i1, !dbg !366
  br i1 %cond53, label %then54, label %else55, !dbg !366

then54:                                           ; preds = %merge48
  ret i64 1004, !dbg !368

else55:                                           ; preds = %merge48
  br label %merge56, !dbg !368

merge56:                                          ; preds = %else55
  %call57 = call i64 @marshal_result_tag(i64 %idx49), !dbg !368
  %ne58 = icmp ne i64 %call57, 3, !dbg !368
  %ne.i6459 = zext i1 %ne58 to i64, !dbg !368
  %cond60 = trunc i64 %ne.i6459 to i1, !dbg !368
  br i1 %cond60, label %then61, label %else62, !dbg !368

then61:                                           ; preds = %merge56
  ret i64 1005, !dbg !369

else62:                                           ; preds = %merge56
  br label %merge63, !dbg !369

merge63:                                          ; preds = %else62
  %idx64 = call i64 @List.__index(i64 %r.nat, i64 2), !dbg !370
  %r2 = alloca i64, align 8, !dbg !370
  store i64 %idx64, ptr %r2, align 8, !dbg !370
    #dbg_declare(ptr %r2, !353, !DIExpression(), !371)
  %call65 = call i64 @marshal_result_ok(i64 %idx64), !dbg !370
  %not.cmp66 = icmp eq i64 %call65, 0, !dbg !370
  %not67 = zext i1 %not.cmp66 to i64, !dbg !370
  %cond68 = trunc i64 %not67 to i1, !dbg !370
  br i1 %cond68, label %then69, label %else70, !dbg !370

then69:                                           ; preds = %merge63
  ret i64 1006, !dbg !372

else70:                                           ; preds = %merge63
  br label %merge71, !dbg !372

merge71:                                          ; preds = %else70
  %call72 = call i64 @marshal_result_tag(i64 %idx64), !dbg !372
  %ne73 = icmp ne i64 %call72, 2, !dbg !372
  %ne.i6474 = zext i1 %ne73 to i64, !dbg !372
  %cond75 = trunc i64 %ne.i6474 to i1, !dbg !372
  br i1 %cond75, label %then76, label %else77, !dbg !372

then76:                                           ; preds = %merge71
  ret i64 1007, !dbg !373

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !373

merge78:                                          ; preds = %else77
  %call79 = call i64 @marshal_result_data_len(i64 %idx64), !dbg !373
  %ne80 = icmp ne i64 %call79, 1, !dbg !373
  %ne.i6481 = zext i1 %ne80 to i64, !dbg !373
  %cond82 = trunc i64 %ne.i6481 to i1, !dbg !373
  br i1 %cond82, label %then83, label %else84, !dbg !373

then83:                                           ; preds = %merge78
  ret i64 1008, !dbg !374

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !374

merge85:                                          ; preds = %else84
  %call86 = call i64 @marshal_result_data_byte(i64 %idx64, i64 0), !dbg !374
  %ne87 = icmp ne i64 %call86, 120, !dbg !374
  %ne.i6488 = zext i1 %ne87 to i64, !dbg !374
  %cond89 = trunc i64 %ne.i6488 to i1, !dbg !374
  br i1 %cond89, label %then90, label %else91, !dbg !374

then90:                                           ; preds = %merge85
  ret i64 1009, !dbg !375

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !375

merge92:                                          ; preds = %else91
  ret i64 0, !dbg !376
}

define i64 @marshal_test_case_batch_unknown_tag(i64 %0, i64 %1) !dbg !377 {
entry:
  %shmem = alloca i64, align 8, !dbg !376
  store i64 %0, ptr %shmem, align 8, !dbg !376
  %size = alloca i64, align 8, !dbg !376
  store i64 %1, ptr %size, align 8, !dbg !376
  %shmem1 = load i64, ptr %shmem, align 8, !dbg !376
  %call = call i64 @marshal_test_write_batch_header(i64 %shmem1, i64 1, i64 0), !dbg !376
  %shmem2 = load i64, ptr %shmem, align 8, !dbg !376
  %call3 = call i64 @marshal_test_write_at(i64 %shmem2, i64 2064, i64 99), !dbg !376
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !376
  %call5 = call i64 @marshal_test_write_at(i64 %shmem4, i64 2072, i64 0), !dbg !376
  %shmem6 = load i64, ptr %shmem, align 8, !dbg !381
  %size7 = load i64, ptr %size, align 8, !dbg !381
  %call8 = call ptr @batch_decode_for_test(i64 %shmem6, i64 %size7, i64 1), !dbg !381
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !381
  %results = alloca i64, align 8, !dbg !381
  store i64 %r.nat, ptr %results, align 8, !dbg !381
    #dbg_declare(ptr %results, !379, !DIExpression(), !382)
  %call9 = call i64 @List.len(i64 %r.nat), !dbg !381
  %ne = icmp ne i64 %call9, 1, !dbg !381
  %ne.i64 = zext i1 %ne to i64, !dbg !381
  %cond = trunc i64 %ne.i64 to i1, !dbg !381
  br i1 %cond, label %then, label %else, !dbg !381

then:                                             ; preds = %entry
  ret i64 1100, !dbg !383

else:                                             ; preds = %entry
  br label %merge, !dbg !383

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %r.nat, i64 0), !dbg !384
  %r = alloca i64, align 8, !dbg !384
  store i64 %idx, ptr %r, align 8, !dbg !384
    #dbg_declare(ptr %r, !380, !DIExpression(), !385)
  %call10 = call i64 @marshal_result_ok(i64 %idx), !dbg !384
  %cond11 = trunc i64 %call10 to i1, !dbg !384
  br i1 %cond11, label %then12, label %else13, !dbg !384

then12:                                           ; preds = %merge
  ret i64 1101, !dbg !386

else13:                                           ; preds = %merge
  br label %merge14, !dbg !386

merge14:                                          ; preds = %else13
  %call15 = call i64 @marshal_result_error_code(i64 %idx), !dbg !386
  %ne16 = icmp ne i64 %call15, -3, !dbg !386
  %ne.i6417 = zext i1 %ne16 to i64, !dbg !386
  %cond18 = trunc i64 %ne.i6417 to i1, !dbg !386
  br i1 %cond18, label %then19, label %else20, !dbg !386

then19:                                           ; preds = %merge14
  ret i64 1102, !dbg !387

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !387

merge21:                                          ; preds = %else20
  ret i64 0, !dbg !388
}

define i64 @marshal_test_case_batch_count_mismatch(i64 %0, i64 %1) !dbg !342 {
entry:
  %shmem = alloca i64, align 8, !dbg !388
  store i64 %0, ptr %shmem, align 8, !dbg !388
  %size = alloca i64, align 8, !dbg !388
  store i64 %1, ptr %size, align 8, !dbg !388
  %shmem1 = load i64, ptr %shmem, align 8, !dbg !388
  %call = call i64 @marshal_test_write_batch_header(i64 %shmem1, i64 2, i64 0), !dbg !388
  %shmem2 = load i64, ptr %shmem, align 8, !dbg !389
  %size3 = load i64, ptr %size, align 8, !dbg !389
  %call4 = call ptr @batch_decode_for_test(i64 %shmem2, i64 %size3, i64 3), !dbg !389
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !389
  %results = alloca i64, align 8, !dbg !389
  store i64 %r.nat, ptr %results, align 8, !dbg !389
    #dbg_declare(ptr %results, !344, !DIExpression(), !390)
  %call5 = call i64 @List.len(i64 %r.nat), !dbg !389
  %ne = icmp ne i64 %call5, 1, !dbg !389
  %ne.i64 = zext i1 %ne to i64, !dbg !389
  %cond = trunc i64 %ne.i64 to i1, !dbg !389
  br i1 %cond, label %then, label %else, !dbg !389

then:                                             ; preds = %entry
  ret i64 1200, !dbg !391

else:                                             ; preds = %entry
  br label %merge, !dbg !391

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %r.nat, i64 0), !dbg !392
  %r = alloca i64, align 8, !dbg !392
  store i64 %idx, ptr %r, align 8, !dbg !392
    #dbg_declare(ptr %r, !345, !DIExpression(), !393)
  %call6 = call i64 @marshal_result_ok(i64 %idx), !dbg !392
  %cond7 = trunc i64 %call6 to i1, !dbg !392
  br i1 %cond7, label %then8, label %else9, !dbg !392

then8:                                            ; preds = %merge
  ret i64 1201, !dbg !394

else9:                                            ; preds = %merge
  br label %merge10, !dbg !394

merge10:                                          ; preds = %else9
  %call11 = call i64 @marshal_result_error_code(i64 %idx), !dbg !394
  %ne12 = icmp ne i64 %call11, -10, !dbg !394
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !394
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !394
  br i1 %cond14, label %then15, label %else16, !dbg !394

then15:                                           ; preds = %merge10
  ret i64 1202, !dbg !395

else16:                                           ; preds = %merge10
  br label %merge17, !dbg !395

merge17:                                          ; preds = %else16
  ret i64 0, !dbg !341
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/marshal_call.vl", directory: ".")
!2 = distinct !DISubprogram(name: "batch_call_new", linkageName: "batch_call_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 48, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "batch_call_fn_id", linkageName: "batch_call_fn_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 51, column: 46, scope: !6)
!8 = distinct !DISubprogram(name: "handle_index", linkageName: "handle_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !9)
!9 = !{!10, !12}
!10 = !DILocalVariable(name: "i", scope: !8, file: !1, line: 58, type: !11)
!11 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!12 = !DILocalVariable(name: "n", scope: !8, file: !1, line: 59, type: !11)
!13 = !DILocation(line: 58, column: 5, scope: !8)
!14 = !DILocation(line: 58, scope: !8)
!15 = !DILocation(line: 59, column: 5, scope: !8)
!16 = !DILocation(line: 59, scope: !8)
!17 = !DILocation(line: 60, column: 5, scope: !8)
!18 = !DILocation(line: 64, column: 5, scope: !8)
!19 = !DILocation(line: 61, column: 45, scope: !8)
!20 = !DILocation(line: 62, column: 11, scope: !8)
!21 = distinct !DISubprogram(name: "marshal_result_err_local", linkageName: "marshal_result_err_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 68, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "batch_encode", linkageName: "batch_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26, !27, !28, !29, !30, !31, !32, !33}
!25 = !DILocalVariable(name: "arg_max", scope: !23, file: !1, line: 116, type: !11)
!26 = !DILocalVariable(name: "off", scope: !23, file: !1, line: 131, type: !11)
!27 = !DILocalVariable(name: "c", scope: !23, file: !1, line: 132, type: !11)
!28 = !DILocalVariable(name: "ncalls", scope: !23, file: !1, line: 133, type: !11)
!29 = !DILocalVariable(name: "call", scope: !23, file: !1, line: 135, type: !11)
!30 = !DILocalVariable(name: "i", scope: !23, file: !1, line: 141, type: !11)
!31 = !DILocalVariable(name: "nargs", scope: !23, file: !1, line: 142, type: !11)
!32 = !DILocalVariable(name: "a", scope: !23, file: !1, line: 144, type: !11)
!33 = !DILocalVariable(name: "next", scope: !23, file: !1, line: 145, type: !11)
!34 = !DILocation(line: 114, column: 26, scope: !23)
!35 = !DILocation(line: 115, column: 41, scope: !23)
!36 = !DILocation(line: 116, column: 5, scope: !23)
!37 = !DILocation(line: 116, scope: !23)
!38 = !DILocation(line: 118, column: 17, scope: !23)
!39 = !DILocation(line: 131, column: 5, scope: !23)
!40 = !DILocation(line: 131, scope: !23)
!41 = !DILocation(line: 132, column: 5, scope: !23)
!42 = !DILocation(line: 132, scope: !23)
!43 = !DILocation(line: 133, column: 5, scope: !23)
!44 = !DILocation(line: 133, scope: !23)
!45 = !DILocation(line: 134, column: 5, scope: !23)
!46 = !DILocation(line: 135, column: 9, scope: !23)
!47 = !DILocation(line: 135, scope: !23)
!48 = !DILocation(line: 152, column: 5, scope: !23)
!49 = !DILocation(line: 136, column: 33, scope: !23)
!50 = !DILocation(line: 139, column: 13, scope: !23)
!51 = !DILocation(line: 141, column: 9, scope: !23)
!52 = !DILocation(line: 141, scope: !23)
!53 = !DILocation(line: 142, column: 9, scope: !23)
!54 = !DILocation(line: 142, scope: !23)
!55 = !DILocation(line: 143, column: 9, scope: !23)
!56 = !DILocation(line: 144, column: 13, scope: !23)
!57 = !DILocation(line: 144, scope: !23)
!58 = !DILocation(line: 145, column: 13, scope: !23)
!59 = !DILocation(line: 145, scope: !23)
!60 = !DILocation(line: 150, column: 11, scope: !23)
!61 = !DILocation(line: 146, column: 27, scope: !23)
!62 = !DILocation(line: 147, column: 17, scope: !23)
!63 = !DILocation(line: 148, column: 15, scope: !23)
!64 = distinct !DISubprogram(name: "batch_decode", linkageName: "batch_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77}
!66 = !DILocalVariable(name: "out", scope: !64, file: !1, line: 156, type: !11)
!67 = !DILocalVariable(name: "status", scope: !64, file: !1, line: 169, type: !11)
!68 = !DILocalVariable(name: "reply_magic", scope: !64, file: !1, line: 175, type: !11)
!69 = !DILocalVariable(name: "got", scope: !64, file: !1, line: 180, type: !11)
!70 = !DILocalVariable(name: "off", scope: !64, file: !1, line: 192, type: !11)
!71 = !DILocalVariable(name: "i", scope: !64, file: !1, line: 193, type: !11)
!72 = !DILocalVariable(name: "tag", scope: !64, file: !1, line: 199, type: !11)
!73 = !DILocalVariable(name: "value", scope: !64, file: !1, line: 214, type: !11)
!74 = !DILocalVariable(name: "data", scope: !64, file: !1, line: 217, type: !11)
!75 = !DILocalVariable(name: "remaining", scope: !64, file: !1, line: 219, type: !11)
!76 = !DILocalVariable(name: "pad_i", scope: !64, file: !1, line: 220, type: !11)
!77 = !DILocalVariable(name: "pad_extra", scope: !64, file: !1, line: 228, type: !11)
!78 = !DILocation(line: 156, column: 5, scope: !64)
!79 = !DILocation(line: 156, scope: !64)
!80 = !DILocation(line: 159, column: 9, scope: !64)
!81 = !DILocation(line: 163, column: 9, scope: !64)
!82 = !DILocation(line: 169, column: 5, scope: !64)
!83 = !DILocation(line: 169, scope: !64)
!84 = !DILocation(line: 172, column: 9, scope: !64)
!85 = !DILocation(line: 175, column: 5, scope: !64)
!86 = !DILocation(line: 175, scope: !64)
!87 = !DILocation(line: 178, column: 9, scope: !64)
!88 = !DILocation(line: 180, column: 5, scope: !64)
!89 = !DILocation(line: 180, scope: !64)
!90 = !DILocation(line: 183, column: 9, scope: !64)
!91 = !DILocation(line: 192, column: 5, scope: !64)
!92 = !DILocation(line: 192, scope: !64)
!93 = !DILocation(line: 193, column: 5, scope: !64)
!94 = !DILocation(line: 193, scope: !64)
!95 = !DILocation(line: 194, column: 5, scope: !64)
!96 = !DILocation(line: 237, column: 5, scope: !64)
!97 = !DILocation(line: 197, column: 13, scope: !64)
!98 = !DILocation(line: 199, column: 9, scope: !64)
!99 = !DILocation(line: 199, scope: !64)
!100 = !DILocation(line: 200, column: 13, scope: !64)
!101 = !DILocation(line: 229, column: 21, scope: !64)
!102 = !DILocation(line: 235, column: 11, scope: !64)
!103 = !DILocation(line: 208, column: 17, scope: !64)
!104 = !DILocation(line: 212, column: 17, scope: !64)
!105 = !DILocation(line: 214, column: 13, scope: !64)
!106 = !DILocation(line: 214, scope: !64)
!107 = !DILocation(line: 215, column: 17, scope: !64)
!108 = !DILocation(line: 217, column: 13, scope: !64)
!109 = !DILocation(line: 217, scope: !64)
!110 = !DILocation(line: 219, column: 17, scope: !64)
!111 = !DILocation(line: 219, scope: !64)
!112 = !DILocation(line: 220, column: 17, scope: !64)
!113 = !DILocation(line: 220, scope: !64)
!114 = !DILocation(line: 223, column: 21, scope: !64)
!115 = !DILocation(line: 225, column: 22, scope: !64)
!116 = !DILocation(line: 227, column: 21, scope: !64)
!117 = !DILocation(line: 228, column: 17, scope: !64)
!118 = !DILocation(line: 228, scope: !64)
!119 = distinct !DISubprogram(name: "process_ffi_marshal_batch", linkageName: "process_ffi_marshal_batch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121, !122, !123, !124, !125, !126, !127, !128}
!121 = !DILocalVariable(name: "out", scope: !119, file: !1, line: 245, type: !11)
!122 = !DILocalVariable(name: "idx", scope: !119, file: !1, line: 246, type: !11)
!123 = !DILocalVariable(name: "handle", scope: !119, file: !1, line: 251, type: !11)
!124 = !DILocalVariable(name: "shmem_addr", scope: !119, file: !1, line: 252, type: !11)
!125 = !DILocalVariable(name: "shmem_size", scope: !119, file: !1, line: 257, type: !11)
!126 = !DILocalVariable(name: "enc_rc", scope: !119, file: !1, line: 259, type: !11)
!127 = !DILocalVariable(name: "signaled", scope: !119, file: !1, line: 265, type: !11)
!128 = !DILocalVariable(name: "wait_rc", scope: !119, file: !1, line: 270, type: !11)
!129 = !DILocation(line: 245, column: 5, scope: !119)
!130 = !DILocation(line: 245, scope: !119)
!131 = !DILocation(line: 246, column: 5, scope: !119)
!132 = !DILocation(line: 246, scope: !119)
!133 = !DILocation(line: 249, column: 9, scope: !119)
!134 = !DILocation(line: 251, column: 5, scope: !119)
!135 = !DILocation(line: 251, scope: !119)
!136 = !DILocation(line: 252, column: 5, scope: !119)
!137 = !DILocation(line: 252, scope: !119)
!138 = !DILocation(line: 255, column: 9, scope: !119)
!139 = !DILocation(line: 257, column: 5, scope: !119)
!140 = !DILocation(line: 257, scope: !119)
!141 = !DILocation(line: 259, column: 5, scope: !119)
!142 = !DILocation(line: 259, scope: !119)
!143 = !DILocation(line: 262, column: 9, scope: !119)
!144 = !DILocation(line: 265, column: 5, scope: !119)
!145 = !DILocation(line: 265, scope: !119)
!146 = !DILocation(line: 268, column: 9, scope: !119)
!147 = !DILocation(line: 270, column: 5, scope: !119)
!148 = !DILocation(line: 270, scope: !119)
!149 = !DILocation(line: 273, column: 9, scope: !119)
!150 = !DILocation(line: 275, column: 5, scope: !119)
!151 = distinct !DISubprogram(name: "marshal_test_case_u64_roundtrip", linkageName: "marshal_test_case_u64_roundtrip", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154}
!153 = !DILocalVariable(name: "args", scope: !151, file: !1, line: 292, type: !11)
!154 = !DILocalVariable(name: "rc", scope: !151, file: !1, line: 297, type: !11)
!155 = !DILocation(line: 292, column: 5, scope: !151)
!156 = !DILocation(line: 292, scope: !151)
!157 = !DILocation(line: 297, column: 5, scope: !151)
!158 = !DILocation(line: 297, scope: !151)
!159 = !DILocation(line: 298, column: 18, scope: !151)
!160 = !DILocation(line: 299, column: 58, scope: !151)
!161 = !DILocation(line: 300, column: 48, scope: !151)
!162 = !DILocation(line: 301, column: 48, scope: !151)
!163 = !DILocation(line: 302, column: 48, scope: !151)
!164 = !DILocation(line: 304, column: 53, scope: !151)
!165 = !DILocation(line: 305, column: 53, scope: !151)
!166 = !DILocation(line: 307, column: 53, scope: !151)
!167 = !DILocation(line: 308, column: 53, scope: !151)
!168 = !DILocation(line: 310, column: 53, scope: !151)
!169 = !DILocation(line: 311, column: 53, scope: !151)
!170 = !DILocation(line: 312, column: 5, scope: !151)
!171 = distinct !DISubprogram(name: "marshal_test_case_bytes_encode", linkageName: "marshal_test_case_bytes_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174, !175, !176}
!173 = !DILocalVariable(name: "payload", scope: !171, file: !1, line: 317, type: !11)
!174 = !DILocalVariable(name: "args", scope: !171, file: !1, line: 324, type: !11)
!175 = !DILocalVariable(name: "rc", scope: !171, file: !1, line: 327, type: !11)
!176 = !DILocalVariable(name: "got", scope: !171, file: !1, line: 333, type: !11)
!177 = !DILocation(line: 317, column: 5, scope: !171)
!178 = !DILocation(line: 317, scope: !171)
!179 = !DILocation(line: 324, column: 5, scope: !171)
!180 = !DILocation(line: 324, scope: !171)
!181 = !DILocation(line: 327, column: 5, scope: !171)
!182 = !DILocation(line: 327, scope: !171)
!183 = !DILocation(line: 328, column: 18, scope: !171)
!184 = !DILocation(line: 329, column: 48, scope: !171)
!185 = !DILocation(line: 330, column: 48, scope: !171)
!186 = !DILocation(line: 331, column: 48, scope: !171)
!187 = !DILocation(line: 333, column: 5, scope: !171)
!188 = !DILocation(line: 333, scope: !171)
!189 = !DILocation(line: 334, column: 40, scope: !171)
!190 = !DILocation(line: 335, column: 40, scope: !171)
!191 = !DILocation(line: 336, column: 40, scope: !171)
!192 = !DILocation(line: 337, column: 40, scope: !171)
!193 = !DILocation(line: 338, column: 40, scope: !171)
!194 = !DILocation(line: 339, column: 5, scope: !171)
!195 = distinct !DISubprogram(name: "marshal_test_case_overflow", linkageName: "marshal_test_case_overflow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198, !199, !200}
!197 = !DILocalVariable(name: "payload", scope: !195, file: !1, line: 345, type: !11)
!198 = !DILocalVariable(name: "i", scope: !195, file: !1, line: 346, type: !11)
!199 = !DILocalVariable(name: "args", scope: !195, file: !1, line: 351, type: !11)
!200 = !DILocalVariable(name: "rc", scope: !195, file: !1, line: 354, type: !11)
!201 = !DILocation(line: 345, column: 5, scope: !195)
!202 = !DILocation(line: 345, scope: !195)
!203 = !DILocation(line: 346, column: 5, scope: !195)
!204 = !DILocation(line: 346, scope: !195)
!205 = !DILocation(line: 347, column: 5, scope: !195)
!206 = !DILocation(line: 349, column: 11, scope: !195)
!207 = !DILocation(line: 351, column: 5, scope: !195)
!208 = !DILocation(line: 351, scope: !195)
!209 = !DILocation(line: 354, column: 5, scope: !195)
!210 = !DILocation(line: 354, scope: !195)
!211 = !DILocation(line: 355, column: 22, scope: !195)
!212 = !DILocation(line: 356, column: 5, scope: !195)
!213 = distinct !DISubprogram(name: "marshal_test_case_decode_u64", linkageName: "marshal_test_case_decode_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216, !217}
!215 = !DILocalVariable(name: "args", scope: !213, file: !1, line: 361, type: !11)
!216 = !DILocalVariable(name: "rc", scope: !213, file: !1, line: 363, type: !11)
!217 = !DILocalVariable(name: "r", scope: !213, file: !1, line: 366, type: !11)
!218 = !DILocation(line: 361, column: 5, scope: !213)
!219 = !DILocation(line: 361, scope: !213)
!220 = !DILocation(line: 363, column: 5, scope: !213)
!221 = !DILocation(line: 363, scope: !213)
!222 = !DILocation(line: 364, column: 18, scope: !213)
!223 = !DILocation(line: 366, column: 5, scope: !213)
!224 = !DILocation(line: 366, scope: !213)
!225 = !DILocation(line: 367, column: 36, scope: !213)
!226 = !DILocation(line: 368, column: 38, scope: !213)
!227 = !DILocation(line: 369, column: 49, scope: !213)
!228 = !DILocation(line: 370, column: 5, scope: !213)
!229 = distinct !DISubprogram(name: "marshal_test_case_bad_magic", linkageName: "marshal_test_case_bad_magic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !230)
!230 = !{!231, !232, !233}
!231 = !DILocalVariable(name: "args", scope: !229, file: !1, line: 375, type: !11)
!232 = !DILocalVariable(name: "rc", scope: !229, file: !1, line: 377, type: !11)
!233 = !DILocalVariable(name: "r", scope: !229, file: !1, line: 380, type: !11)
!234 = !DILocation(line: 375, column: 5, scope: !229)
!235 = !DILocation(line: 375, scope: !229)
!236 = !DILocation(line: 377, column: 5, scope: !229)
!237 = !DILocation(line: 377, scope: !229)
!238 = !DILocation(line: 378, column: 18, scope: !229)
!239 = !DILocation(line: 380, column: 5, scope: !229)
!240 = !DILocation(line: 380, scope: !229)
!241 = !DILocation(line: 381, column: 32, scope: !229)
!242 = !DILocation(line: 382, column: 49, scope: !229)
!243 = !DILocation(line: 383, column: 5, scope: !229)
!244 = distinct !DISubprogram(name: "marshal_test_case_decode_bytes", linkageName: "marshal_test_case_decode_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !245)
!245 = !{!246, !247, !248, !249}
!246 = !DILocalVariable(name: "args", scope: !244, file: !1, line: 388, type: !11)
!247 = !DILocalVariable(name: "rc", scope: !244, file: !1, line: 390, type: !11)
!248 = !DILocalVariable(name: "payload", scope: !244, file: !1, line: 392, type: !11)
!249 = !DILocalVariable(name: "r", scope: !244, file: !1, line: 397, type: !11)
!250 = !DILocation(line: 388, column: 5, scope: !244)
!251 = !DILocation(line: 388, scope: !244)
!252 = !DILocation(line: 390, column: 5, scope: !244)
!253 = !DILocation(line: 390, scope: !244)
!254 = !DILocation(line: 391, column: 18, scope: !244)
!255 = !DILocation(line: 392, column: 5, scope: !244)
!256 = !DILocation(line: 392, scope: !244)
!257 = !DILocation(line: 397, column: 5, scope: !244)
!258 = !DILocation(line: 397, scope: !244)
!259 = !DILocation(line: 398, column: 36, scope: !244)
!260 = !DILocation(line: 399, column: 38, scope: !244)
!261 = !DILocation(line: 400, column: 40, scope: !244)
!262 = !DILocation(line: 401, column: 43, scope: !244)
!263 = !DILocation(line: 402, column: 50, scope: !244)
!264 = !DILocation(line: 403, column: 50, scope: !244)
!265 = !DILocation(line: 404, column: 50, scope: !244)
!266 = !DILocation(line: 405, column: 5, scope: !244)
!267 = distinct !DISubprogram(name: "marshal_test_case_i64_bits", linkageName: "marshal_test_case_i64_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !268)
!268 = !{!269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279}
!269 = !DILocalVariable(name: "a_neg1", scope: !267, file: !1, line: 419, type: !11)
!270 = !DILocalVariable(name: "i64_max", scope: !267, file: !1, line: 425, type: !11)
!271 = !DILocalVariable(name: "i64_min", scope: !267, file: !1, line: 426, type: !11)
!272 = !DILocalVariable(name: "a_min", scope: !267, file: !1, line: 427, type: !11)
!273 = !DILocalVariable(name: "a_min_p1", scope: !267, file: !1, line: 431, type: !11)
!274 = !DILocalVariable(name: "a_zero", scope: !267, file: !1, line: 435, type: !11)
!275 = !DILocalVariable(name: "a_one", scope: !267, file: !1, line: 439, type: !11)
!276 = !DILocalVariable(name: "a_max", scope: !267, file: !1, line: 443, type: !11)
!277 = !DILocalVariable(name: "args", scope: !267, file: !1, line: 447, type: !11)
!278 = !DILocalVariable(name: "rc", scope: !267, file: !1, line: 449, type: !11)
!279 = !DILocalVariable(name: "r", scope: !267, file: !1, line: 452, type: !11)
!280 = !DILocation(line: 419, column: 5, scope: !267)
!281 = !DILocation(line: 419, scope: !267)
!282 = !DILocation(line: 420, column: 59, scope: !267)
!283 = !DILocation(line: 425, column: 5, scope: !267)
!284 = !DILocation(line: 425, scope: !267)
!285 = !DILocation(line: 426, column: 5, scope: !267)
!286 = !DILocation(line: 426, scope: !267)
!287 = !DILocation(line: 427, column: 5, scope: !267)
!288 = !DILocation(line: 427, scope: !267)
!289 = !DILocation(line: 428, column: 58, scope: !267)
!290 = !DILocation(line: 431, column: 5, scope: !267)
!291 = !DILocation(line: 431, scope: !267)
!292 = !DILocation(line: 432, column: 61, scope: !267)
!293 = !DILocation(line: 435, column: 5, scope: !267)
!294 = !DILocation(line: 435, scope: !267)
!295 = !DILocation(line: 436, column: 42, scope: !267)
!296 = !DILocation(line: 439, column: 5, scope: !267)
!297 = !DILocation(line: 439, scope: !267)
!298 = !DILocation(line: 440, column: 41, scope: !267)
!299 = !DILocation(line: 443, column: 5, scope: !267)
!300 = !DILocation(line: 443, scope: !267)
!301 = !DILocation(line: 444, column: 58, scope: !267)
!302 = !DILocation(line: 447, column: 5, scope: !267)
!303 = !DILocation(line: 447, scope: !267)
!304 = !DILocation(line: 449, column: 5, scope: !267)
!305 = !DILocation(line: 449, scope: !267)
!306 = !DILocation(line: 450, column: 18, scope: !267)
!307 = !DILocation(line: 452, column: 5, scope: !267)
!308 = !DILocation(line: 452, scope: !267)
!309 = !DILocation(line: 453, column: 36, scope: !267)
!310 = !DILocation(line: 454, column: 38, scope: !267)
!311 = !DILocation(line: 455, column: 57, scope: !267)
!312 = !DILocation(line: 456, column: 5, scope: !267)
!313 = distinct !DISubprogram(name: "marshal_test_case_byte_len_overflow", linkageName: "marshal_test_case_byte_len_overflow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !314)
!314 = !{!315, !316, !317}
!315 = !DILocalVariable(name: "args", scope: !313, file: !1, line: 464, type: !11)
!316 = !DILocalVariable(name: "rc", scope: !313, file: !1, line: 466, type: !11)
!317 = !DILocalVariable(name: "r", scope: !313, file: !1, line: 470, type: !11)
!318 = !DILocation(line: 464, column: 5, scope: !313)
!319 = !DILocation(line: 464, scope: !313)
!320 = !DILocation(line: 466, column: 5, scope: !313)
!321 = !DILocation(line: 466, scope: !313)
!322 = !DILocation(line: 467, column: 18, scope: !313)
!323 = !DILocation(line: 470, column: 5, scope: !313)
!324 = !DILocation(line: 470, scope: !313)
!325 = !DILocation(line: 471, column: 32, scope: !313)
!326 = !DILocation(line: 472, column: 67, scope: !313)
!327 = !DILocation(line: 473, column: 5, scope: !313)
!328 = distinct !DISubprogram(name: "marshal_test_case_batch_status_err", linkageName: "marshal_test_case_batch_status_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !329)
!329 = !{!330, !331}
!330 = !DILocalVariable(name: "results", scope: !328, file: !1, line: 490, type: !11)
!331 = !DILocalVariable(name: "r", scope: !328, file: !1, line: 492, type: !11)
!332 = !DILocation(line: 490, column: 5, scope: !328)
!333 = !DILocation(line: 490, scope: !328)
!334 = !DILocation(line: 491, column: 29, scope: !328)
!335 = !DILocation(line: 492, column: 5, scope: !328)
!336 = !DILocation(line: 492, scope: !328)
!337 = !DILocation(line: 493, column: 32, scope: !328)
!338 = !DILocation(line: 494, column: 62, scope: !328)
!339 = !DILocation(line: 495, column: 5, scope: !328)
!340 = distinct !DISubprogram(name: "batch_decode_for_test", linkageName: "batch_decode_for_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!341 = !DILocation(line: 554, column: 5, scope: !342)
!342 = distinct !DISubprogram(name: "marshal_test_case_batch_count_mismatch", linkageName: "marshal_test_case_batch_count_mismatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !343)
!343 = !{!344, !345}
!344 = !DILocalVariable(name: "results", scope: !342, file: !1, line: 549, type: !11)
!345 = !DILocalVariable(name: "r", scope: !342, file: !1, line: 551, type: !11)
!346 = !DILocation(line: 561, column: 5, scope: !340)
!347 = distinct !DISubprogram(name: "marshal_test_case_batch_mixed", linkageName: "marshal_test_case_batch_mixed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !348)
!348 = !{!349, !350, !351, !352, !353}
!349 = !DILocalVariable(name: "off", scope: !347, file: !1, line: 502, type: !11)
!350 = !DILocalVariable(name: "results", scope: !347, file: !1, line: 515, type: !11)
!351 = !DILocalVariable(name: "r0", scope: !347, file: !1, line: 517, type: !11)
!352 = !DILocalVariable(name: "r1", scope: !347, file: !1, line: 521, type: !11)
!353 = !DILocalVariable(name: "r2", scope: !347, file: !1, line: 524, type: !11)
!354 = !DILocation(line: 502, column: 5, scope: !347)
!355 = !DILocation(line: 502, scope: !347)
!356 = !DILocation(line: 506, column: 9, scope: !347)
!357 = !DILocation(line: 509, column: 9, scope: !347)
!358 = !DILocation(line: 515, column: 5, scope: !347)
!359 = !DILocation(line: 515, scope: !347)
!360 = !DILocation(line: 516, column: 29, scope: !347)
!361 = !DILocation(line: 517, column: 5, scope: !347)
!362 = !DILocation(line: 517, scope: !347)
!363 = !DILocation(line: 518, column: 37, scope: !347)
!364 = !DILocation(line: 519, column: 39, scope: !347)
!365 = !DILocation(line: 520, column: 42, scope: !347)
!366 = !DILocation(line: 521, column: 5, scope: !347)
!367 = !DILocation(line: 521, scope: !347)
!368 = !DILocation(line: 522, column: 37, scope: !347)
!369 = !DILocation(line: 523, column: 39, scope: !347)
!370 = !DILocation(line: 524, column: 5, scope: !347)
!371 = !DILocation(line: 524, scope: !347)
!372 = !DILocation(line: 525, column: 37, scope: !347)
!373 = !DILocation(line: 526, column: 39, scope: !347)
!374 = !DILocation(line: 527, column: 44, scope: !347)
!375 = !DILocation(line: 528, column: 51, scope: !347)
!376 = !DILocation(line: 529, column: 5, scope: !347)
!377 = distinct !DISubprogram(name: "marshal_test_case_batch_unknown_tag", linkageName: "marshal_test_case_batch_unknown_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !378)
!378 = !{!379, !380}
!379 = !DILocalVariable(name: "results", scope: !377, file: !1, line: 537, type: !11)
!380 = !DILocalVariable(name: "r", scope: !377, file: !1, line: 539, type: !11)
!381 = !DILocation(line: 537, column: 5, scope: !377)
!382 = !DILocation(line: 537, scope: !377)
!383 = !DILocation(line: 538, column: 29, scope: !377)
!384 = !DILocation(line: 539, column: 5, scope: !377)
!385 = !DILocation(line: 539, scope: !377)
!386 = !DILocation(line: 540, column: 32, scope: !377)
!387 = !DILocation(line: 541, column: 66, scope: !377)
!388 = !DILocation(line: 542, column: 5, scope: !377)
!389 = !DILocation(line: 549, column: 5, scope: !342)
!390 = !DILocation(line: 549, scope: !342)
!391 = !DILocation(line: 550, column: 29, scope: !342)
!392 = !DILocation(line: 551, column: 5, scope: !342)
!393 = !DILocation(line: 551, scope: !342)
!394 = !DILocation(line: 552, column: 32, scope: !342)
!395 = !DILocation(line: 553, column: 72, scope: !342)
