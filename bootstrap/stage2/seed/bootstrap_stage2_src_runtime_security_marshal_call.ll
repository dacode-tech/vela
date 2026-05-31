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

define i64 @BatchCall.__field_get_fn_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %fn_id = load i64, ptr %f.ptr, align 8
  ret i64 %fn_id
}

define i64 @BatchCall.__field_set_fn_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BatchCall.__field_get_args(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %args = load i64, ptr %f.ptr, align 8
  ret i64 %args
}

define i64 @BatchCall.__field_set_args(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @batch_call_new(i64 %0, i64 %1) !dbg !2 {
entry:
  %fn_id = alloca i64, align 8
  store i64 %0, ptr %fn_id, align 8
  %args = alloca i64, align 8
  store i64 %1, ptr %args, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %fn_id1 = load i64, ptr %fn_id, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %fn_id1, ptr %field, align 8, !dbg !5
  %args2 = load i64, ptr %args, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %args2, ptr %field3, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @batch_call_fn_id(i64 %0) !dbg !10 {
entry:
  %c = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %c, align 8, !dbg !5
  %c1 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %fn_id = load i64, ptr %field, align 8, !dbg !11
  ret i64 %fn_id, !dbg !11
}

define internal i64 @handle_index(i64 %0, i64 %1) !dbg !12 {
entry:
  %mgr = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %mgr, align 8, !dbg !11
  %worker_id = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %worker_id, align 8, !dbg !11
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17, !tbaa !6
    #dbg_declare(ptr %i, !14, !DIExpression(), !18)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %worker_ids = load i64, ptr %field, align 8, !dbg !19
  %call = call i64 @List.len(i64 %worker_ids), !dbg !19
  %n = alloca i64, align 8, !dbg !19
  store i64 %call, ptr %n, align 8, !dbg !19
    #dbg_declare(ptr %n, !16, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !21, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !21
  %lt.i64 = zext i1 %lt to i64, !dbg !21
  %cond = trunc i64 %lt.i64 to i1, !dbg !21
  br i1 %cond, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !21, !tbaa !6
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !21
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !21
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !21
  %i7 = load i64, ptr %i, align 8, !dbg !21, !tbaa !6
  %idx = call i64 @List.__index(i64 %worker_ids6, i64 %i7), !dbg !21
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !21, !tbaa !6
  %eq = icmp eq i64 %idx, %worker_id8, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond9, label %then, label %else, !dbg !21

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !22

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !23, !tbaa !6
  ret i64 %i10, !dbg !23

else:                                             ; preds = %while.body
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !24, !tbaa !6
  %add = add i64 %i11, 1, !dbg !24
  store i64 %add, ptr %i, align 8, !dbg !24, !tbaa !6
  br label %while.cond, !dbg !24
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @marshal_result_err_local(i64 %0) !dbg !25 {
entry:
  %code = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %code, align 8, !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %code1 = load i64, ptr %code, align 8, !dbg !26, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %code1, ptr %field, align 8, !dbg !26
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 3, ptr %field2, align 8, !dbg !26
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 0, ptr %field3, align 8, !dbg !26
  %call = call i64 @List.new(), !dbg !26
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !26
  store i64 %call, ptr %field4, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  ret i64 %struct.i64, !dbg !26
}

declare i64 @List.new()

define internal i64 @batch_encode(i64 %0, i64 %1, i64 %2) !dbg !27 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %shmem_addr, align 8, !dbg !26
  %shmem_size = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %shmem_size, align 8, !dbg !26
  %calls = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %calls, align 8, !dbg !26
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !26, !tbaa !6
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  ret i64 -6, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %shmem_size2 = load i64, ptr %shmem_size, align 8, !dbg !38, !tbaa !6
  %lt = icmp slt i64 %shmem_size2, 16, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %cond3, label %then4, label %else5, !dbg !38

then4:                                            ; preds = %merge
  ret i64 -1, !dbg !39

else5:                                            ; preds = %merge
  br label %merge6, !dbg !39

merge6:                                           ; preds = %else5
  %arg_max = alloca i64, align 8, !dbg !40
  %shmem_size7 = load i64, ptr %shmem_size, align 8, !dbg !40, !tbaa !6
  store i64 %shmem_size7, ptr %arg_max, align 8, !dbg !40, !tbaa !6
    #dbg_declare(ptr %arg_max, !29, !DIExpression(), !41)
  %shmem_size8 = load i64, ptr %shmem_size, align 8, !dbg !40, !tbaa !6
  %lt9 = icmp slt i64 2048, %shmem_size8, !dbg !40
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !40
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !40
  br i1 %cond11, label %then12, label %else13, !dbg !40

then12:                                           ; preds = %merge6
  store i64 2048, ptr %arg_max, align 8, !dbg !42, !tbaa !6
  br label %merge14, !dbg !42

else13:                                           ; preds = %merge6
  br label %merge14, !dbg !42

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ 2048, %then12 ], [ 0, %else13 ], !dbg !42
  %shmem_addr15 = load i64, ptr %shmem_addr, align 8, !dbg !42, !tbaa !6
  %add = add i64 %shmem_addr15, 0, !dbg !42
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !42
  store volatile i64 6216458703890629442, ptr %vstore.ptr, align 8, !dbg !42
  %shmem_addr16 = load i64, ptr %shmem_addr, align 8, !dbg !42, !tbaa !6
  %add17 = add i64 %shmem_addr16, 8, !dbg !42
  %calls18 = load i64, ptr %calls, align 8, !dbg !42, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %calls18), !dbg !42
  %vstore.ptr19 = inttoptr i64 %add17 to ptr, !dbg !42
  store volatile i64 %tlen, ptr %vstore.ptr19, align 8, !dbg !42
  %shmem_size20 = load i64, ptr %shmem_size, align 8, !dbg !42, !tbaa !6
  %ge = icmp sge i64 %shmem_size20, 32, !dbg !42
  %ge.i64 = zext i1 %ge to i64, !dbg !42
  %cond21 = trunc i64 %ge.i64 to i1, !dbg !42
  br i1 %cond21, label %then22, label %else23, !dbg !42

then22:                                           ; preds = %merge14
  %shmem_addr25 = load i64, ptr %shmem_addr, align 8, !dbg !42, !tbaa !6
  %add26 = add i64 %shmem_addr25, 24, !dbg !42
  %vstore.ptr27 = inttoptr i64 %add26 to ptr, !dbg !42
  store volatile i64 0, ptr %vstore.ptr27, align 8, !dbg !42
  br label %merge24, !dbg !42

else23:                                           ; preds = %merge14
  br label %merge24, !dbg !42

merge24:                                          ; preds = %else23, %then22
  %ifval28 = phi i64 [ 0, %then22 ], [ 0, %else23 ], !dbg !42
  %shmem_size29 = load i64, ptr %shmem_size, align 8, !dbg !42, !tbaa !6
  %le = icmp sle i64 2056, %shmem_size29, !dbg !42
  %le.i64 = zext i1 %le to i64, !dbg !42
  %cond30 = trunc i64 %le.i64 to i1, !dbg !42
  br i1 %cond30, label %then31, label %else32, !dbg !42

then31:                                           ; preds = %merge24
  %shmem_addr34 = load i64, ptr %shmem_addr, align 8, !dbg !42, !tbaa !6
  %add35 = add i64 %shmem_addr34, 2048, !dbg !42
  %vstore.ptr36 = inttoptr i64 %add35 to ptr, !dbg !42
  store volatile i64 0, ptr %vstore.ptr36, align 8, !dbg !42
  br label %merge33, !dbg !42

else32:                                           ; preds = %merge24
  br label %merge33, !dbg !42

merge33:                                          ; preds = %else32, %then31
  %ifval37 = phi i64 [ 0, %then31 ], [ 0, %else32 ], !dbg !42
  %off = alloca i64, align 8, !dbg !43
  store i64 16, ptr %off, align 8, !dbg !43, !tbaa !6
    #dbg_declare(ptr %off, !30, !DIExpression(), !44)
  %c = alloca i64, align 8, !dbg !45
  store i64 0, ptr %c, align 8, !dbg !45, !tbaa !6
    #dbg_declare(ptr %c, !31, !DIExpression(), !46)
  %calls38 = load i64, ptr %calls, align 8, !dbg !47, !tbaa !6
  %tlen39 = call i64 @__typed_list_len(i64 %calls38), !dbg !47
  %ncalls = alloca i64, align 8, !dbg !47
  store i64 %tlen39, ptr %ncalls, align 8, !dbg !47
    #dbg_declare(ptr %ncalls, !32, !DIExpression(), !48)
  br label %while.cond, !dbg !49

while.cond:                                       ; preds = %while.end73, %merge33
  %c40 = load i64, ptr %c, align 8, !dbg !49, !tbaa !6
  %lt41 = icmp slt i64 %c40, %tlen39, !dbg !49
  %lt.i6442 = zext i1 %lt41 to i64, !dbg !49
  %cond43 = trunc i64 %lt.i6442 to i1, !dbg !49
  br i1 %cond43, label %while.body, label %while.end, !dbg !49

while.body:                                       ; preds = %while.cond
  %calls44 = load i64, ptr %calls, align 8, !dbg !50, !tbaa !6
  %c45 = load i64, ptr %c, align 8, !dbg !50, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %calls44, i64 %c45), !dbg !50
  %call = alloca i64, align 8, !dbg !50
  store i64 %tget, ptr %call, align 8, !dbg !50
    #dbg_declare(ptr %call, !33, !DIExpression(), !51)
  %off46 = load i64, ptr %off, align 8, !dbg !50, !tbaa !6
  %add47 = add i64 %off46, 16, !dbg !50
  %arg_max48 = load i64, ptr %arg_max, align 8, !dbg !50, !tbaa !6
  %gt = icmp sgt i64 %add47, %arg_max48, !dbg !50
  %gt.i64 = zext i1 %gt to i64, !dbg !50
  %cond49 = trunc i64 %gt.i64 to i1, !dbg !50
  br i1 %cond49, label %then50, label %else51, !dbg !50

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !52

then50:                                           ; preds = %while.body
  ret i64 -1, !dbg !53

else51:                                           ; preds = %while.body
  br label %merge52, !dbg !53

merge52:                                          ; preds = %else51
  %shmem_addr53 = load i64, ptr %shmem_addr, align 8, !dbg !53, !tbaa !6
  %off54 = load i64, ptr %off, align 8, !dbg !53, !tbaa !6
  %add55 = add i64 %shmem_addr53, %off54, !dbg !53
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %fn_id = load i64, ptr %field, align 8, !dbg !53
  %vstore.ptr56 = inttoptr i64 %add55 to ptr, !dbg !53
  store volatile i64 %fn_id, ptr %vstore.ptr56, align 8, !dbg !53
  %shmem_addr57 = load i64, ptr %shmem_addr, align 8, !dbg !53, !tbaa !6
  %off58 = load i64, ptr %off, align 8, !dbg !53, !tbaa !6
  %add59 = add i64 %shmem_addr57, %off58, !dbg !53
  %add60 = add i64 %add59, 8, !dbg !53
  %s.ptr61 = inttoptr i64 %tget to ptr, !dbg !53
  %field62 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr61, i32 0, i32 1, !dbg !53
  %args = load i64, ptr %field62, align 8, !dbg !53
  %call63 = call i64 @List.len(i64 %args), !dbg !53
  %vstore.ptr64 = inttoptr i64 %add60 to ptr, !dbg !53
  store volatile i64 %call63, ptr %vstore.ptr64, align 8, !dbg !53
  %off65 = load i64, ptr %off, align 8, !dbg !54, !tbaa !6
  %add66 = add i64 %off65, 16, !dbg !54
  store i64 %add66, ptr %off, align 8, !dbg !54, !tbaa !6
  %i = alloca i64, align 8, !dbg !55
  store i64 0, ptr %i, align 8, !dbg !55, !tbaa !6
    #dbg_declare(ptr %i, !34, !DIExpression(), !56)
  %s.ptr67 = inttoptr i64 %tget to ptr, !dbg !57
  %field68 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr67, i32 0, i32 1, !dbg !57
  %args69 = load i64, ptr %field68, align 8, !dbg !57
  %call70 = call i64 @List.len(i64 %args69), !dbg !57
  %nargs = alloca i64, align 8, !dbg !57
  store i64 %call70, ptr %nargs, align 8, !dbg !57
    #dbg_declare(ptr %nargs, !35, !DIExpression(), !58)
  br label %while.cond71, !dbg !59

while.cond71:                                     ; preds = %merge92, %merge52
  %i74 = load i64, ptr %i, align 8, !dbg !59, !tbaa !6
  %lt75 = icmp slt i64 %i74, %call70, !dbg !59
  %lt.i6476 = zext i1 %lt75 to i64, !dbg !59
  %cond77 = trunc i64 %lt.i6476 to i1, !dbg !59
  br i1 %cond77, label %while.body72, label %while.end73, !dbg !59

while.body72:                                     ; preds = %while.cond71
  %s.ptr78 = inttoptr i64 %tget to ptr, !dbg !60
  %field79 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr78, i32 0, i32 1, !dbg !60
  %args80 = load i64, ptr %field79, align 8, !dbg !60
  %i81 = load i64, ptr %i, align 8, !dbg !60, !tbaa !6
  %tget82 = call i64 @__typed_list_get_8(i64 %args80, i64 %i81), !dbg !60
  %a = alloca i64, align 8, !dbg !60
  store i64 %tget82, ptr %a, align 8, !dbg !60
    #dbg_declare(ptr %a, !36, !DIExpression(), !61)
  %shmem_addr83 = load i64, ptr %shmem_addr, align 8, !dbg !62, !tbaa !6
  %arg_max84 = load i64, ptr %arg_max, align 8, !dbg !62, !tbaa !6
  %off85 = load i64, ptr %off, align 8, !dbg !62, !tbaa !6
  %call86 = call i64 @encode_one_arg(i64 %shmem_addr83, i64 %arg_max84, i64 %off85, i64 %tget82), !dbg !62
  %next = alloca i64, align 8, !dbg !62
  store i64 %call86, ptr %next, align 8, !dbg !62
    #dbg_declare(ptr %next, !37, !DIExpression(), !63)
  %lt87 = icmp slt i64 %call86, 0, !dbg !62
  %lt.i6488 = zext i1 %lt87 to i64, !dbg !62
  %cond89 = trunc i64 %lt.i6488 to i1, !dbg !62
  br i1 %cond89, label %then90, label %else91, !dbg !62

while.end73:                                      ; preds = %while.cond71
  %c95 = load i64, ptr %c, align 8, !dbg !64, !tbaa !6
  %add96 = add i64 %c95, 1, !dbg !64
  store i64 %add96, ptr %c, align 8, !dbg !64, !tbaa !6
  br label %while.cond, !dbg !64

then90:                                           ; preds = %while.body72
  ret i64 %call86, !dbg !65

else91:                                           ; preds = %while.body72
  br label %merge92, !dbg !65

merge92:                                          ; preds = %else91
  store i64 %call86, ptr %off, align 8, !dbg !66, !tbaa !6
  %i93 = load i64, ptr %i, align 8, !dbg !67, !tbaa !6
  %add94 = add i64 %i93, 1, !dbg !67
  store i64 %add94, ptr %i, align 8, !dbg !67, !tbaa !6
  br label %while.cond71, !dbg !67
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @encode_one_arg(i64, i64, i64, i64)

define internal i64 @batch_decode(i64 %0, i64 %1, i64 %2) !dbg !68 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %shmem_addr, align 8, !dbg !52
  %shmem_size = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %shmem_size, align 8, !dbg !52
  %expected = alloca i64, align 8, !dbg !52
  store i64 %2, ptr %expected, align 8, !dbg !52
  %out = alloca i64, align 8, !dbg !82
  %call = call i64 @List.new(), !dbg !82
  store i64 %call, ptr %out, align 8, !dbg !82, !tbaa !6
    #dbg_declare(ptr %out, !70, !DIExpression(), !83)
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !82, !tbaa !6
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !82
  %eq.i64 = zext i1 %eq to i64, !dbg !82
  %cond = trunc i64 %eq.i64 to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  %out2 = load i64, ptr %out, align 8, !dbg !82, !tbaa !6
  %call3 = call i64 @marshal_result_err_local(i64 -6), !dbg !82
  %call4 = call i64 @List.push(i64 %out2, i64 %call3), !dbg !82
  %out5 = load i64, ptr %out, align 8, !dbg !84, !tbaa !6
  ret i64 %out5, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %shmem_size6 = load i64, ptr %shmem_size, align 8, !dbg !84, !tbaa !6
  %lt = icmp slt i64 %shmem_size6, 2064, !dbg !84
  %lt.i64 = zext i1 %lt to i64, !dbg !84
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !84
  br i1 %cond7, label %then8, label %else9, !dbg !84

then8:                                            ; preds = %merge
  %out11 = load i64, ptr %out, align 8, !dbg !84, !tbaa !6
  %call12 = call i64 @marshal_result_err_local(i64 -1), !dbg !84
  %call13 = call i64 @List.push(i64 %out11, i64 %call12), !dbg !84
  %out14 = load i64, ptr %out, align 8, !dbg !85, !tbaa !6
  ret i64 %out14, !dbg !85

else9:                                            ; preds = %merge
  br label %merge10, !dbg !85

merge10:                                          ; preds = %else9
  %shmem_addr15 = load i64, ptr %shmem_addr, align 8, !dbg !86, !tbaa !6
  %add = add i64 %shmem_addr15, 24, !dbg !86
  %vload.ptr = inttoptr i64 %add to ptr, !dbg !86
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !86
  %status = alloca i64, align 8, !dbg !86
  store i64 %vload, ptr %status, align 8, !dbg !86
    #dbg_declare(ptr %status, !71, !DIExpression(), !87)
  %ne = icmp ne i64 %vload, 0, !dbg !86
  %ne.i64 = zext i1 %ne to i64, !dbg !86
  %cond16 = trunc i64 %ne.i64 to i1, !dbg !86
  br i1 %cond16, label %then17, label %else18, !dbg !86

then17:                                           ; preds = %merge10
  %out20 = load i64, ptr %out, align 8, !dbg !86, !tbaa !6
  %call21 = call i64 @marshal_result_err_local(i64 -4), !dbg !86
  %call22 = call i64 @List.push(i64 %out20, i64 %call21), !dbg !86
  %out23 = load i64, ptr %out, align 8, !dbg !88, !tbaa !6
  ret i64 %out23, !dbg !88

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !88

merge19:                                          ; preds = %else18
  %shmem_addr24 = load i64, ptr %shmem_addr, align 8, !dbg !89, !tbaa !6
  %add25 = add i64 %shmem_addr24, 2048, !dbg !89
  %vload.ptr26 = inttoptr i64 %add25 to ptr, !dbg !89
  %vload27 = load volatile i64, ptr %vload.ptr26, align 8, !dbg !89
  %reply_magic = alloca i64, align 8, !dbg !89
  store i64 %vload27, ptr %reply_magic, align 8, !dbg !89
    #dbg_declare(ptr %reply_magic, !72, !DIExpression(), !90)
  %ne28 = icmp ne i64 %vload27, 6216458703890629444, !dbg !89
  %ne.i6429 = zext i1 %ne28 to i64, !dbg !89
  %cond30 = trunc i64 %ne.i6429 to i1, !dbg !89
  br i1 %cond30, label %then31, label %else32, !dbg !89

then31:                                           ; preds = %merge19
  %out34 = load i64, ptr %out, align 8, !dbg !89, !tbaa !6
  %call35 = call i64 @marshal_result_err_local(i64 -5), !dbg !89
  %call36 = call i64 @List.push(i64 %out34, i64 %call35), !dbg !89
  %out37 = load i64, ptr %out, align 8, !dbg !91, !tbaa !6
  ret i64 %out37, !dbg !91

else32:                                           ; preds = %merge19
  br label %merge33, !dbg !91

merge33:                                          ; preds = %else32
  %shmem_addr38 = load i64, ptr %shmem_addr, align 8, !dbg !92, !tbaa !6
  %add39 = add i64 %shmem_addr38, 2048, !dbg !92
  %add40 = add i64 %add39, 8, !dbg !92
  %vload.ptr41 = inttoptr i64 %add40 to ptr, !dbg !92
  %vload42 = load volatile i64, ptr %vload.ptr41, align 8, !dbg !92
  %got = alloca i64, align 8, !dbg !92
  store i64 %vload42, ptr %got, align 8, !dbg !92
    #dbg_declare(ptr %got, !73, !DIExpression(), !93)
  %expected43 = load i64, ptr %expected, align 8, !dbg !92, !tbaa !6
  %ne44 = icmp ne i64 %vload42, %expected43, !dbg !92
  %ne.i6445 = zext i1 %ne44 to i64, !dbg !92
  %cond46 = trunc i64 %ne.i6445 to i1, !dbg !92
  br i1 %cond46, label %then47, label %else48, !dbg !92

then47:                                           ; preds = %merge33
  %out50 = load i64, ptr %out, align 8, !dbg !92, !tbaa !6
  %call51 = call i64 @marshal_result_err_local(i64 -10), !dbg !92
  %call52 = call i64 @List.push(i64 %out50, i64 %call51), !dbg !92
  %out53 = load i64, ptr %out, align 8, !dbg !94, !tbaa !6
  ret i64 %out53, !dbg !94

else48:                                           ; preds = %merge33
  br label %merge49, !dbg !94

merge49:                                          ; preds = %else48
  %off = alloca i64, align 8, !dbg !95
  store i64 2064, ptr %off, align 8, !dbg !95, !tbaa !6
    #dbg_declare(ptr %off, !74, !DIExpression(), !96)
  %i = alloca i64, align 8, !dbg !97
  store i64 0, ptr %i, align 8, !dbg !97, !tbaa !6
    #dbg_declare(ptr %i, !75, !DIExpression(), !98)
  br label %while.cond, !dbg !99

while.cond:                                       ; preds = %merge82, %merge49
  %i54 = load i64, ptr %i, align 8, !dbg !99, !tbaa !6
  %expected55 = load i64, ptr %expected, align 8, !dbg !99, !tbaa !6
  %lt56 = icmp slt i64 %i54, %expected55, !dbg !99
  %lt.i6457 = zext i1 %lt56 to i64, !dbg !99
  %cond58 = trunc i64 %lt.i6457 to i1, !dbg !99
  br i1 %cond58, label %while.body, label %while.end, !dbg !99

while.body:                                       ; preds = %while.cond
  %off59 = load i64, ptr %off, align 8, !dbg !99, !tbaa !6
  %add60 = add i64 %off59, 8, !dbg !99
  %shmem_size61 = load i64, ptr %shmem_size, align 8, !dbg !99, !tbaa !6
  %gt = icmp sgt i64 %add60, %shmem_size61, !dbg !99
  %gt.i64 = zext i1 %gt to i64, !dbg !99
  %cond62 = trunc i64 %gt.i64 to i1, !dbg !99
  br i1 %cond62, label %then63, label %else64, !dbg !99

while.end:                                        ; preds = %while.cond
  %out169 = load i64, ptr %out, align 8, !dbg !100, !tbaa !6
  ret i64 %out169, !dbg !100

then63:                                           ; preds = %while.body
  %out66 = load i64, ptr %out, align 8, !dbg !99, !tbaa !6
  %call67 = call i64 @marshal_result_err_local(i64 -1), !dbg !99
  %call68 = call i64 @List.push(i64 %out66, i64 %call67), !dbg !99
  %out69 = load i64, ptr %out, align 8, !dbg !101, !tbaa !6
  ret i64 %out69, !dbg !101

else64:                                           ; preds = %while.body
  br label %merge65, !dbg !101

merge65:                                          ; preds = %else64
  %shmem_addr70 = load i64, ptr %shmem_addr, align 8, !dbg !102, !tbaa !6
  %off71 = load i64, ptr %off, align 8, !dbg !102, !tbaa !6
  %add72 = add i64 %shmem_addr70, %off71, !dbg !102
  %vload.ptr73 = inttoptr i64 %add72 to ptr, !dbg !102
  %vload74 = load volatile i64, ptr %vload.ptr73, align 8, !dbg !102
  %tag = alloca i64, align 8, !dbg !102
  store i64 %vload74, ptr %tag, align 8, !dbg !102
    #dbg_declare(ptr %tag, !76, !DIExpression(), !103)
  %off75 = load i64, ptr %off, align 8, !dbg !104, !tbaa !6
  %add76 = add i64 %off75, 8, !dbg !104
  store i64 %add76, ptr %off, align 8, !dbg !104, !tbaa !6
  %eq77 = icmp eq i64 %vload74, 3, !dbg !104
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !104
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !104
  br i1 %cond79, label %then80, label %else81, !dbg !104

then80:                                           ; preds = %merge65
  %out83 = load i64, ptr %out, align 8, !dbg !104, !tbaa !6
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !104
  store i64 0, ptr %field, align 8, !dbg !104
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !104
  store i64 3, ptr %field84, align 8, !dbg !104
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !104
  store i64 0, ptr %field85, align 8, !dbg !104
  %call86 = call i64 @List.new(), !dbg !104
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !104
  store i64 %call86, ptr %field87, align 8, !dbg !104
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !104
  %call88 = call i64 @List.push(i64 %out83, i64 %struct.i64), !dbg !104
  br label %merge82, !dbg !104

else81:                                           ; preds = %merge65
  %ne89 = icmp ne i64 %vload74, 0, !dbg !104
  %ne.i6490 = zext i1 %ne89 to i64, !dbg !104
  %and.l = trunc i64 %ne.i6490 to i1, !dbg !104
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !104

merge82:                                          ; preds = %merge134, %then80
  %ifval166 = phi i64 [ %call88, %then80 ], [ %call165, %merge134 ], !dbg !105
  %i167 = load i64, ptr %i, align 8, !dbg !106, !tbaa !6
  %add168 = add i64 %i167, 1, !dbg !106
  store i64 %add168, ptr %i, align 8, !dbg !106, !tbaa !6
  br label %while.cond, !dbg !106

and.rhs:                                          ; preds = %else81
  %ne91 = icmp ne i64 %vload74, 1, !dbg !104
  %ne.i6492 = zext i1 %ne91 to i64, !dbg !104
  %and.r = trunc i64 %ne.i6492 to i1, !dbg !104
  br label %and.merge, !dbg !104

and.merge:                                        ; preds = %and.rhs, %else81
  %and = phi i64 [ 0, %else81 ], [ %ne.i6492, %and.rhs ], !dbg !104
  %and.l93 = trunc i64 %and to i1, !dbg !104
  br i1 %and.l93, label %and.rhs94, label %and.merge95, !dbg !104

and.rhs94:                                        ; preds = %and.merge
  %ne96 = icmp ne i64 %vload74, 2, !dbg !104
  %ne.i6497 = zext i1 %ne96 to i64, !dbg !104
  %and.r98 = trunc i64 %ne.i6497 to i1, !dbg !104
  br label %and.merge95, !dbg !104

and.merge95:                                      ; preds = %and.rhs94, %and.merge
  %and99 = phi i64 [ 0, %and.merge ], [ %ne.i6497, %and.rhs94 ], !dbg !104
  %cond100 = trunc i64 %and99 to i1, !dbg !104
  br i1 %cond100, label %then101, label %else102, !dbg !104

then101:                                          ; preds = %and.merge95
  %out104 = load i64, ptr %out, align 8, !dbg !104, !tbaa !6
  %call105 = call i64 @marshal_result_err_local(i64 -3), !dbg !104
  %call106 = call i64 @List.push(i64 %out104, i64 %call105), !dbg !104
  %out107 = load i64, ptr %out, align 8, !dbg !107, !tbaa !6
  ret i64 %out107, !dbg !107

else102:                                          ; preds = %and.merge95
  br label %merge103, !dbg !107

merge103:                                         ; preds = %else102
  %off108 = load i64, ptr %off, align 8, !dbg !107, !tbaa !6
  %add109 = add i64 %off108, 8, !dbg !107
  %shmem_size110 = load i64, ptr %shmem_size, align 8, !dbg !107, !tbaa !6
  %gt111 = icmp sgt i64 %add109, %shmem_size110, !dbg !107
  %gt.i64112 = zext i1 %gt111 to i64, !dbg !107
  %cond113 = trunc i64 %gt.i64112 to i1, !dbg !107
  br i1 %cond113, label %then114, label %else115, !dbg !107

then114:                                          ; preds = %merge103
  %out117 = load i64, ptr %out, align 8, !dbg !107, !tbaa !6
  %call118 = call i64 @marshal_result_err_local(i64 -1), !dbg !107
  %call119 = call i64 @List.push(i64 %out117, i64 %call118), !dbg !107
  %out120 = load i64, ptr %out, align 8, !dbg !108, !tbaa !6
  ret i64 %out120, !dbg !108

else115:                                          ; preds = %merge103
  br label %merge116, !dbg !108

merge116:                                         ; preds = %else115
  %shmem_addr121 = load i64, ptr %shmem_addr, align 8, !dbg !109, !tbaa !6
  %off122 = load i64, ptr %off, align 8, !dbg !109, !tbaa !6
  %add123 = add i64 %shmem_addr121, %off122, !dbg !109
  %vload.ptr124 = inttoptr i64 %add123 to ptr, !dbg !109
  %vload125 = load volatile i64, ptr %vload.ptr124, align 8, !dbg !109
  %value = alloca i64, align 8, !dbg !109
  store i64 %vload125, ptr %value, align 8, !dbg !109
    #dbg_declare(ptr %value, !77, !DIExpression(), !110)
  %off126 = load i64, ptr %off, align 8, !dbg !111, !tbaa !6
  %add127 = add i64 %off126, 8, !dbg !111
  store i64 %add127, ptr %off, align 8, !dbg !111, !tbaa !6
  %data = alloca i64, align 8, !dbg !112
  %call128 = call i64 @List.new(), !dbg !112
  store i64 %call128, ptr %data, align 8, !dbg !112, !tbaa !6
    #dbg_declare(ptr %data, !78, !DIExpression(), !113)
  %eq129 = icmp eq i64 %vload74, 2, !dbg !112
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !112
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !112
  br i1 %cond131, label %then132, label %else133, !dbg !112

then132:                                          ; preds = %merge116
  %shmem_size135 = load i64, ptr %shmem_size, align 8, !dbg !114, !tbaa !6
  %off136 = load i64, ptr %off, align 8, !dbg !114, !tbaa !6
  %sub = sub i64 %shmem_size135, %off136, !dbg !114
  %remaining = alloca i64, align 8, !dbg !114
  store i64 %sub, ptr %remaining, align 8, !dbg !114
    #dbg_declare(ptr %remaining, !79, !DIExpression(), !115)
  %call137 = call i64 @safe_padded_bytes(i64 %vload125, i64 %sub), !dbg !116
  %pad_i = alloca i64, align 8, !dbg !116
  store i64 %call137, ptr %pad_i, align 8, !dbg !116
    #dbg_declare(ptr %pad_i, !80, !DIExpression(), !117)
  %lt138 = icmp slt i64 %call137, 0, !dbg !116
  %lt.i64139 = zext i1 %lt138 to i64, !dbg !116
  %cond140 = trunc i64 %lt.i64139 to i1, !dbg !116
  br i1 %cond140, label %then141, label %else142, !dbg !116

else133:                                          ; preds = %merge116
  br label %merge134, !dbg !105

merge134:                                         ; preds = %else133, %merge143
  %ifval = phi i64 [ %add156, %merge143 ], [ 0, %else133 ], !dbg !105
  %out157 = load i64, ptr %out, align 8, !dbg !105, !tbaa !6
  %struct158 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 0, !dbg !105
  store i64 0, ptr %field159, align 8, !dbg !105
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 1, !dbg !105
  store i64 %vload74, ptr %field160, align 8, !dbg !105
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 2, !dbg !105
  store i64 %vload125, ptr %field161, align 8, !dbg !105
  %data162 = load i64, ptr %data, align 8, !dbg !105, !tbaa !6
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 3, !dbg !105
  store i64 %data162, ptr %field163, align 8, !dbg !105
  %struct.i64164 = ptrtoint ptr %struct158 to i64, !dbg !105
  %call165 = call i64 @List.push(i64 %out157, i64 %struct.i64164), !dbg !105
  br label %merge82, !dbg !105

then141:                                          ; preds = %then132
  %out144 = load i64, ptr %out, align 8, !dbg !116, !tbaa !6
  %call145 = call i64 @marshal_result_err_local(i64 %call137), !dbg !116
  %call146 = call i64 @List.push(i64 %out144, i64 %call145), !dbg !116
  %out147 = load i64, ptr %out, align 8, !dbg !118, !tbaa !6
  ret i64 %out147, !dbg !118

else142:                                          ; preds = %then132
  br label %merge143, !dbg !118

merge143:                                         ; preds = %else142
  %shmem_addr148 = load i64, ptr %shmem_addr, align 8, !dbg !119, !tbaa !6
  %off149 = load i64, ptr %off, align 8, !dbg !119, !tbaa !6
  %call150 = call i64 @read_bytes(i64 %shmem_addr148, i64 %off149, i64 %vload125), !dbg !119
  store i64 %call150, ptr %data, align 8, !dbg !119, !tbaa !6
  %off151 = load i64, ptr %off, align 8, !dbg !120, !tbaa !6
  %add152 = add i64 %off151, %vload125, !dbg !120
  store i64 %add152, ptr %off, align 8, !dbg !120, !tbaa !6
  %call153 = call i64 @padded_bytes(i64 %vload125), !dbg !121
  %sub154 = sub i64 %call153, %vload125, !dbg !121
  %pad_extra = alloca i64, align 8, !dbg !121
  store i64 %sub154, ptr %pad_extra, align 8, !dbg !121
    #dbg_declare(ptr %pad_extra, !81, !DIExpression(), !122)
  %off155 = load i64, ptr %off, align 8, !dbg !105, !tbaa !6
  %add156 = add i64 %off155, %sub154, !dbg !105
  store i64 %add156, ptr %off, align 8, !dbg !105, !tbaa !6
  br label %merge134, !dbg !105
}

declare i64 @List.push(i64, i64)

declare i64 @safe_padded_bytes(i64, i64)

declare i64 @read_bytes(i64, i64, i64)

declare i64 @padded_bytes(i64)

define i64 @process_ffi_marshal_batch(i64 %0, i64 %1, i64 %2) !dbg !123 {
entry:
  %mgr = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %mgr, align 8, !dbg !100
  %worker_id = alloca i64, align 8, !dbg !100
  store i64 %1, ptr %worker_id, align 8, !dbg !100
  %calls = alloca i64, align 8, !dbg !100
  store i64 %2, ptr %calls, align 8, !dbg !100
  %out = alloca i64, align 8, !dbg !133
  %call = call i64 @List.new(), !dbg !133
  store i64 %call, ptr %out, align 8, !dbg !133, !tbaa !6
    #dbg_declare(ptr %out, !125, !DIExpression(), !134)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !135, !tbaa !6
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !135, !tbaa !6
  %call3 = call i64 @handle_index(i64 %mgr1, i64 %worker_id2), !dbg !135
  %idx = alloca i64, align 8, !dbg !135
  store i64 %call3, ptr %idx, align 8, !dbg !135
    #dbg_declare(ptr %idx, !126, !DIExpression(), !136)
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !135, !tbaa !6
  %s.ptr = inttoptr i64 %mgr4 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !135
  %worker_ids = load i64, ptr %field, align 8, !dbg !135
  %call5 = call i64 @List.len(i64 %worker_ids), !dbg !135
  %ge = icmp sge i64 %call3, %call5, !dbg !135
  %ge.i64 = zext i1 %ge to i64, !dbg !135
  %cond = trunc i64 %ge.i64 to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

then:                                             ; preds = %entry
  %out6 = load i64, ptr %out, align 8, !dbg !135, !tbaa !6
  %call7 = call i64 @marshal_result_err_local(i64 -7), !dbg !135
  %call8 = call i64 @List.push(i64 %out6, i64 %call7), !dbg !135
  %out9 = load i64, ptr %out, align 8, !dbg !137, !tbaa !6
  ret i64 %out9, !dbg !137

else:                                             ; preds = %entry
  br label %merge, !dbg !137

merge:                                            ; preds = %else
  %mgr10 = load i64, ptr %mgr, align 8, !dbg !138, !tbaa !6
  %s.ptr11 = inttoptr i64 %mgr10 to ptr, !dbg !138
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 6, !dbg !138
  %worker_handles = load i64, ptr %field12, align 8, !dbg !138
  %idx13 = call i64 @List.__index(i64 %worker_handles, i64 %call3), !dbg !138
  %handle = alloca i64, align 8, !dbg !138
  store i64 %idx13, ptr %handle, align 8, !dbg !138
    #dbg_declare(ptr %handle, !127, !DIExpression(), !139)
  %call14 = call i64 @worker_handle_shmem_addr(i64 %idx13), !dbg !140
  %shmem_addr = alloca i64, align 8, !dbg !140
  store i64 %call14, ptr %shmem_addr, align 8, !dbg !140
    #dbg_declare(ptr %shmem_addr, !128, !DIExpression(), !141)
  %eq = icmp eq i64 %call14, 0, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond15, label %then16, label %else17, !dbg !140

then16:                                           ; preds = %merge
  %out19 = load i64, ptr %out, align 8, !dbg !140, !tbaa !6
  %call20 = call i64 @marshal_result_err_local(i64 -6), !dbg !140
  %call21 = call i64 @List.push(i64 %out19, i64 %call20), !dbg !140
  %out22 = load i64, ptr %out, align 8, !dbg !142, !tbaa !6
  ret i64 %out22, !dbg !142

else17:                                           ; preds = %merge
  br label %merge18, !dbg !142

merge18:                                          ; preds = %else17
  %mgr23 = load i64, ptr %mgr, align 8, !dbg !143, !tbaa !6
  %call24 = call i64 @ProcessFfiManager.__field_get_config(i64 %mgr23), !dbg !143
  %call25 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %call24), !dbg !143
  %shmem_size = alloca i64, align 8, !dbg !143
  store i64 %call25, ptr %shmem_size, align 8, !dbg !143
    #dbg_declare(ptr %shmem_size, !129, !DIExpression(), !144)
  %calls26 = load i64, ptr %calls, align 8, !dbg !145, !tbaa !6
  %call27 = call i64 @batch_encode(i64 %call14, i64 %call25, i64 %calls26), !dbg !145
  %enc_rc = alloca i64, align 8, !dbg !145
  store i64 %call27, ptr %enc_rc, align 8, !dbg !145
    #dbg_declare(ptr %enc_rc, !130, !DIExpression(), !146)
  %ne = icmp ne i64 %call27, 0, !dbg !145
  %ne.i64 = zext i1 %ne to i64, !dbg !145
  %cond28 = trunc i64 %ne.i64 to i1, !dbg !145
  br i1 %cond28, label %then29, label %else30, !dbg !145

then29:                                           ; preds = %merge18
  %out32 = load i64, ptr %out, align 8, !dbg !145, !tbaa !6
  %call33 = call i64 @marshal_result_err_local(i64 %call27), !dbg !145
  %call34 = call i64 @List.push(i64 %out32, i64 %call33), !dbg !145
  %out35 = load i64, ptr %out, align 8, !dbg !147, !tbaa !6
  ret i64 %out35, !dbg !147

else30:                                           ; preds = %merge18
  br label %merge31, !dbg !147

merge31:                                          ; preds = %else30
  %mgr36 = load i64, ptr %mgr, align 8, !dbg !148, !tbaa !6
  %s.ptr37 = inttoptr i64 %mgr36 to ptr, !dbg !148
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 7, !dbg !148
  %spawner = load i64, ptr %field38, align 8, !dbg !148
  %call39 = call i64 @worker_spawner_signal_worker(i64 %spawner, i64 %idx13, i64 1), !dbg !148
  %signaled = alloca i64, align 8, !dbg !148
  store i64 %call39, ptr %signaled, align 8, !dbg !148
    #dbg_declare(ptr %signaled, !131, !DIExpression(), !149)
  %not.cmp = icmp eq i64 %call39, 0, !dbg !148
  %not = zext i1 %not.cmp to i64, !dbg !148
  %cond40 = trunc i64 %not to i1, !dbg !148
  br i1 %cond40, label %then41, label %else42, !dbg !148

then41:                                           ; preds = %merge31
  %out44 = load i64, ptr %out, align 8, !dbg !148, !tbaa !6
  %call45 = call i64 @marshal_result_err_local(i64 -8), !dbg !148
  %call46 = call i64 @List.push(i64 %out44, i64 %call45), !dbg !148
  %out47 = load i64, ptr %out, align 8, !dbg !150, !tbaa !6
  ret i64 %out47, !dbg !150

else42:                                           ; preds = %merge31
  br label %merge43, !dbg !150

merge43:                                          ; preds = %else42
  %mgr48 = load i64, ptr %mgr, align 8, !dbg !151, !tbaa !6
  %s.ptr49 = inttoptr i64 %mgr48 to ptr, !dbg !151
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 7, !dbg !151
  %spawner51 = load i64, ptr %field50, align 8, !dbg !151
  %call52 = call i64 @worker_spawner_wait_for_worker(i64 %spawner51, i64 %idx13), !dbg !151
  %wait_rc = alloca i64, align 8, !dbg !151
  store i64 %call52, ptr %wait_rc, align 8, !dbg !151
    #dbg_declare(ptr %wait_rc, !132, !DIExpression(), !152)
  %lt = icmp slt i64 %call52, 0, !dbg !151
  %lt.i64 = zext i1 %lt to i64, !dbg !151
  %cond53 = trunc i64 %lt.i64 to i1, !dbg !151
  br i1 %cond53, label %then54, label %else55, !dbg !151

then54:                                           ; preds = %merge43
  %out57 = load i64, ptr %out, align 8, !dbg !151, !tbaa !6
  %call58 = call i64 @marshal_result_err_local(i64 -9), !dbg !151
  %call59 = call i64 @List.push(i64 %out57, i64 %call58), !dbg !151
  %out60 = load i64, ptr %out, align 8, !dbg !153, !tbaa !6
  ret i64 %out60, !dbg !153

else55:                                           ; preds = %merge43
  br label %merge56, !dbg !153

merge56:                                          ; preds = %else55
  %calls61 = load i64, ptr %calls, align 8, !dbg !154, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %calls61), !dbg !154
  %call62 = call i64 @batch_decode(i64 %call14, i64 %call25, i64 %tlen), !dbg !154
  ret i64 %call62, !dbg !154
}

declare i64 @worker_handle_shmem_addr(i64)

declare i64 @WorkerConfig.__field_get_shmem_size_bytes(i64)

declare i64 @ProcessFfiManager.__field_get_config(i64)

declare i64 @worker_spawner_signal_worker(i64, i64, i64)

declare i64 @worker_spawner_wait_for_worker(i64, i64)

define i64 @marshal_test_case_u64_roundtrip(i64 %0, i64 %1) !dbg !155 {
entry:
  %shmem = alloca i64, align 8, !dbg !154
  store i64 %0, ptr %shmem, align 8, !dbg !154
  %size = alloca i64, align 8, !dbg !154
  store i64 %1, ptr %size, align 8, !dbg !154
  %args = alloca i64, align 8, !dbg !159
  %call = call i64 @List.new(), !dbg !159
  store i64 %call, ptr %args, align 8, !dbg !159, !tbaa !6
    #dbg_declare(ptr %args, !157, !DIExpression(), !160)
  %args1 = load i64, ptr %args, align 8, !dbg !159, !tbaa !6
  %call2 = call i64 @marshal_arg_u64(i64 57005), !dbg !159
  %call3 = call i64 @List.push(i64 %args1, i64 %call2), !dbg !159
  %args4 = load i64, ptr %args, align 8, !dbg !159, !tbaa !6
  %call5 = call i64 @marshal_arg_u64(i64 48879), !dbg !159
  %call6 = call i64 @List.push(i64 %args4, i64 %call5), !dbg !159
  %args7 = load i64, ptr %args, align 8, !dbg !159, !tbaa !6
  %call8 = call i64 @marshal_arg_u64(i64 51966), !dbg !159
  %call9 = call i64 @List.push(i64 %args7, i64 %call8), !dbg !159
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !161, !tbaa !6
  %size11 = load i64, ptr %size, align 8, !dbg !161, !tbaa !6
  %args12 = load i64, ptr %args, align 8, !dbg !161, !tbaa !6
  %ref = load ptr, ptr %args, align 8, !dbg !161, !tbaa !162
  %call13 = call i64 @marshal_encode(i64 %shmem10, i64 %size11, i64 42, ptr %ref), !dbg !161
  %rc = alloca i64, align 8, !dbg !161
  store i64 %call13, ptr %rc, align 8, !dbg !161
    #dbg_declare(ptr %rc, !158, !DIExpression(), !164)
  %ne = icmp ne i64 %call13, 0, !dbg !161
  %ne.i64 = zext i1 %ne to i64, !dbg !161
  %cond = trunc i64 %ne.i64 to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %entry
  ret i64 100, !dbg !165

else:                                             ; preds = %entry
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  %shmem14 = load i64, ptr %shmem, align 8, !dbg !165, !tbaa !6
  %call15 = call i64 @marshal_test_read_magic(i64 %shmem14), !dbg !165
  br i1 false, label %then16, label %else17, !dbg !165

then16:                                           ; preds = %merge
  ret i64 101, !dbg !166

else17:                                           ; preds = %merge
  br label %merge18, !dbg !166

merge18:                                          ; preds = %else17
  %shmem19 = load i64, ptr %shmem, align 8, !dbg !166, !tbaa !6
  %call20 = call i64 @marshal_test_read_u64(i64 %shmem19, i64 8), !dbg !166
  %ne21 = icmp ne i64 %call20, 42, !dbg !166
  %ne.i6422 = zext i1 %ne21 to i64, !dbg !166
  %cond23 = trunc i64 %ne.i6422 to i1, !dbg !166
  br i1 %cond23, label %then24, label %else25, !dbg !166

then24:                                           ; preds = %merge18
  ret i64 102, !dbg !167

else25:                                           ; preds = %merge18
  br label %merge26, !dbg !167

merge26:                                          ; preds = %else25
  %shmem27 = load i64, ptr %shmem, align 8, !dbg !167, !tbaa !6
  %call28 = call i64 @marshal_test_read_u64(i64 %shmem27, i64 16), !dbg !167
  %ne29 = icmp ne i64 %call28, 3, !dbg !167
  %ne.i6430 = zext i1 %ne29 to i64, !dbg !167
  %cond31 = trunc i64 %ne.i6430 to i1, !dbg !167
  br i1 %cond31, label %then32, label %else33, !dbg !167

then32:                                           ; preds = %merge26
  ret i64 103, !dbg !168

else33:                                           ; preds = %merge26
  br label %merge34, !dbg !168

merge34:                                          ; preds = %else33
  %shmem35 = load i64, ptr %shmem, align 8, !dbg !168, !tbaa !6
  %call36 = call i64 @marshal_test_read_u64(i64 %shmem35, i64 24), !dbg !168
  %ne37 = icmp ne i64 %call36, 0, !dbg !168
  %ne.i6438 = zext i1 %ne37 to i64, !dbg !168
  %cond39 = trunc i64 %ne.i6438 to i1, !dbg !168
  br i1 %cond39, label %then40, label %else41, !dbg !168

then40:                                           ; preds = %merge34
  ret i64 104, !dbg !169

else41:                                           ; preds = %merge34
  br label %merge42, !dbg !169

merge42:                                          ; preds = %else41
  %shmem43 = load i64, ptr %shmem, align 8, !dbg !169, !tbaa !6
  %call44 = call i64 @marshal_test_read_u64(i64 %shmem43, i64 32), !dbg !169
  %ne45 = icmp ne i64 %call44, 0, !dbg !169
  %ne.i6446 = zext i1 %ne45 to i64, !dbg !169
  %cond47 = trunc i64 %ne.i6446 to i1, !dbg !169
  br i1 %cond47, label %then48, label %else49, !dbg !169

then48:                                           ; preds = %merge42
  ret i64 110, !dbg !170

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !170

merge50:                                          ; preds = %else49
  %shmem51 = load i64, ptr %shmem, align 8, !dbg !170, !tbaa !6
  %call52 = call i64 @marshal_test_read_u64(i64 %shmem51, i64 40), !dbg !170
  %ne53 = icmp ne i64 %call52, 57005, !dbg !170
  %ne.i6454 = zext i1 %ne53 to i64, !dbg !170
  %cond55 = trunc i64 %ne.i6454 to i1, !dbg !170
  br i1 %cond55, label %then56, label %else57, !dbg !170

then56:                                           ; preds = %merge50
  ret i64 111, !dbg !171

else57:                                           ; preds = %merge50
  br label %merge58, !dbg !171

merge58:                                          ; preds = %else57
  %shmem59 = load i64, ptr %shmem, align 8, !dbg !171, !tbaa !6
  %call60 = call i64 @marshal_test_read_u64(i64 %shmem59, i64 48), !dbg !171
  %ne61 = icmp ne i64 %call60, 0, !dbg !171
  %ne.i6462 = zext i1 %ne61 to i64, !dbg !171
  %cond63 = trunc i64 %ne.i6462 to i1, !dbg !171
  br i1 %cond63, label %then64, label %else65, !dbg !171

then64:                                           ; preds = %merge58
  ret i64 112, !dbg !172

else65:                                           ; preds = %merge58
  br label %merge66, !dbg !172

merge66:                                          ; preds = %else65
  %shmem67 = load i64, ptr %shmem, align 8, !dbg !172, !tbaa !6
  %call68 = call i64 @marshal_test_read_u64(i64 %shmem67, i64 56), !dbg !172
  %ne69 = icmp ne i64 %call68, 48879, !dbg !172
  %ne.i6470 = zext i1 %ne69 to i64, !dbg !172
  %cond71 = trunc i64 %ne.i6470 to i1, !dbg !172
  br i1 %cond71, label %then72, label %else73, !dbg !172

then72:                                           ; preds = %merge66
  ret i64 113, !dbg !173

else73:                                           ; preds = %merge66
  br label %merge74, !dbg !173

merge74:                                          ; preds = %else73
  %shmem75 = load i64, ptr %shmem, align 8, !dbg !173, !tbaa !6
  %call76 = call i64 @marshal_test_read_u64(i64 %shmem75, i64 64), !dbg !173
  %ne77 = icmp ne i64 %call76, 0, !dbg !173
  %ne.i6478 = zext i1 %ne77 to i64, !dbg !173
  %cond79 = trunc i64 %ne.i6478 to i1, !dbg !173
  br i1 %cond79, label %then80, label %else81, !dbg !173

then80:                                           ; preds = %merge74
  ret i64 114, !dbg !174

else81:                                           ; preds = %merge74
  br label %merge82, !dbg !174

merge82:                                          ; preds = %else81
  %shmem83 = load i64, ptr %shmem, align 8, !dbg !174, !tbaa !6
  %call84 = call i64 @marshal_test_read_u64(i64 %shmem83, i64 72), !dbg !174
  %ne85 = icmp ne i64 %call84, 51966, !dbg !174
  %ne.i6486 = zext i1 %ne85 to i64, !dbg !174
  %cond87 = trunc i64 %ne.i6486 to i1, !dbg !174
  br i1 %cond87, label %then88, label %else89, !dbg !174

then88:                                           ; preds = %merge82
  ret i64 115, !dbg !175

else89:                                           ; preds = %merge82
  br label %merge90, !dbg !175

merge90:                                          ; preds = %else89
  ret i64 0, !dbg !176
}

declare i64 @marshal_arg_u64(i64)

declare i64 @marshal_encode(i64, i64, i64, i64)

declare i64 @marshal_test_read_magic(i64)

declare i64 @marshal_test_read_u64(i64, i64)

define i64 @marshal_test_case_bytes_encode(i64 %0, i64 %1) !dbg !177 {
entry:
  %shmem = alloca i64, align 8, !dbg !176
  store i64 %0, ptr %shmem, align 8, !dbg !176
  %size = alloca i64, align 8, !dbg !176
  store i64 %1, ptr %size, align 8, !dbg !176
  %payload = alloca i64, align 8, !dbg !183
  %call = call i64 @List.new(), !dbg !183
  store i64 %call, ptr %payload, align 8, !dbg !183, !tbaa !6
    #dbg_declare(ptr %payload, !179, !DIExpression(), !184)
  %payload1 = load i64, ptr %payload, align 8, !dbg !183, !tbaa !6
  %call2 = call i64 @List.push(i64 %payload1, i64 104), !dbg !183
  %payload3 = load i64, ptr %payload, align 8, !dbg !183, !tbaa !6
  %call4 = call i64 @List.push(i64 %payload3, i64 101), !dbg !183
  %payload5 = load i64, ptr %payload, align 8, !dbg !183, !tbaa !6
  %call6 = call i64 @List.push(i64 %payload5, i64 108), !dbg !183
  %payload7 = load i64, ptr %payload, align 8, !dbg !183, !tbaa !6
  %call8 = call i64 @List.push(i64 %payload7, i64 108), !dbg !183
  %payload9 = load i64, ptr %payload, align 8, !dbg !183, !tbaa !6
  %call10 = call i64 @List.push(i64 %payload9, i64 111), !dbg !183
  %args = alloca i64, align 8, !dbg !185
  %call11 = call i64 @List.new(), !dbg !185
  store i64 %call11, ptr %args, align 8, !dbg !185, !tbaa !6
    #dbg_declare(ptr %args, !180, !DIExpression(), !186)
  %args12 = load i64, ptr %args, align 8, !dbg !185, !tbaa !6
  %payload13 = load i64, ptr %payload, align 8, !dbg !185, !tbaa !6
  %call14 = call i64 @marshal_arg_bytes(i64 %payload13), !dbg !185
  %call15 = call i64 @List.push(i64 %args12, i64 %call14), !dbg !185
  %shmem16 = load i64, ptr %shmem, align 8, !dbg !187, !tbaa !6
  %size17 = load i64, ptr %size, align 8, !dbg !187, !tbaa !6
  %args18 = load i64, ptr %args, align 8, !dbg !187, !tbaa !6
  %ref = load ptr, ptr %args, align 8, !dbg !187, !tbaa !162
  %call19 = call i64 @marshal_encode(i64 %shmem16, i64 %size17, i64 7, ptr %ref), !dbg !187
  %rc = alloca i64, align 8, !dbg !187
  store i64 %call19, ptr %rc, align 8, !dbg !187
    #dbg_declare(ptr %rc, !181, !DIExpression(), !188)
  %ne = icmp ne i64 %call19, 0, !dbg !187
  %ne.i64 = zext i1 %ne to i64, !dbg !187
  %cond = trunc i64 %ne.i64 to i1, !dbg !187
  br i1 %cond, label %then, label %else, !dbg !187

then:                                             ; preds = %entry
  ret i64 200, !dbg !189

else:                                             ; preds = %entry
  br label %merge, !dbg !189

merge:                                            ; preds = %else
  %shmem20 = load i64, ptr %shmem, align 8, !dbg !189, !tbaa !6
  %call21 = call i64 @marshal_test_read_u64(i64 %shmem20, i64 16), !dbg !189
  %ne22 = icmp ne i64 %call21, 1, !dbg !189
  %ne.i6423 = zext i1 %ne22 to i64, !dbg !189
  %cond24 = trunc i64 %ne.i6423 to i1, !dbg !189
  br i1 %cond24, label %then25, label %else26, !dbg !189

then25:                                           ; preds = %merge
  ret i64 201, !dbg !190

else26:                                           ; preds = %merge
  br label %merge27, !dbg !190

merge27:                                          ; preds = %else26
  %shmem28 = load i64, ptr %shmem, align 8, !dbg !190, !tbaa !6
  %call29 = call i64 @marshal_test_read_u64(i64 %shmem28, i64 32), !dbg !190
  %ne30 = icmp ne i64 %call29, 2, !dbg !190
  %ne.i6431 = zext i1 %ne30 to i64, !dbg !190
  %cond32 = trunc i64 %ne.i6431 to i1, !dbg !190
  br i1 %cond32, label %then33, label %else34, !dbg !190

then33:                                           ; preds = %merge27
  ret i64 202, !dbg !191

else34:                                           ; preds = %merge27
  br label %merge35, !dbg !191

merge35:                                          ; preds = %else34
  %shmem36 = load i64, ptr %shmem, align 8, !dbg !191, !tbaa !6
  %call37 = call i64 @marshal_test_read_u64(i64 %shmem36, i64 40), !dbg !191
  %ne38 = icmp ne i64 %call37, 5, !dbg !191
  %ne.i6439 = zext i1 %ne38 to i64, !dbg !191
  %cond40 = trunc i64 %ne.i6439 to i1, !dbg !191
  br i1 %cond40, label %then41, label %else42, !dbg !191

then41:                                           ; preds = %merge35
  ret i64 203, !dbg !192

else42:                                           ; preds = %merge35
  br label %merge43, !dbg !192

merge43:                                          ; preds = %else42
  %shmem44 = load i64, ptr %shmem, align 8, !dbg !193, !tbaa !6
  %call45 = call i64 @marshal_test_read_u64(i64 %shmem44, i64 48), !dbg !193
  %got = alloca i64, align 8, !dbg !193
  store i64 %call45, ptr %got, align 8, !dbg !193
    #dbg_declare(ptr %got, !182, !DIExpression(), !194)
  %and = and i64 %call45, 255, !dbg !193
  %ne46 = icmp ne i64 %and, 104, !dbg !193
  %ne.i6447 = zext i1 %ne46 to i64, !dbg !193
  %cond48 = trunc i64 %ne.i6447 to i1, !dbg !193
  br i1 %cond48, label %then49, label %else50, !dbg !193

then49:                                           ; preds = %merge43
  %and52 = and i64 %call45, 255, !dbg !195
  %add = add i64 210, %and52, !dbg !195
  ret i64 %add, !dbg !195

else50:                                           ; preds = %merge43
  br label %merge51, !dbg !195

merge51:                                          ; preds = %else50
  %shr = ashr i64 %call45, 8, !dbg !195
  %and53 = and i64 %shr, 255, !dbg !195
  %ne54 = icmp ne i64 %and53, 101, !dbg !195
  %ne.i6455 = zext i1 %ne54 to i64, !dbg !195
  %cond56 = trunc i64 %ne.i6455 to i1, !dbg !195
  br i1 %cond56, label %then57, label %else58, !dbg !195

then57:                                           ; preds = %merge51
  ret i64 220, !dbg !196

else58:                                           ; preds = %merge51
  br label %merge59, !dbg !196

merge59:                                          ; preds = %else58
  %shr60 = ashr i64 %call45, 16, !dbg !196
  %and61 = and i64 %shr60, 255, !dbg !196
  %ne62 = icmp ne i64 %and61, 108, !dbg !196
  %ne.i6463 = zext i1 %ne62 to i64, !dbg !196
  %cond64 = trunc i64 %ne.i6463 to i1, !dbg !196
  br i1 %cond64, label %then65, label %else66, !dbg !196

then65:                                           ; preds = %merge59
  ret i64 230, !dbg !197

else66:                                           ; preds = %merge59
  br label %merge67, !dbg !197

merge67:                                          ; preds = %else66
  %shr68 = ashr i64 %call45, 24, !dbg !197
  %and69 = and i64 %shr68, 255, !dbg !197
  %ne70 = icmp ne i64 %and69, 108, !dbg !197
  %ne.i6471 = zext i1 %ne70 to i64, !dbg !197
  %cond72 = trunc i64 %ne.i6471 to i1, !dbg !197
  br i1 %cond72, label %then73, label %else74, !dbg !197

then73:                                           ; preds = %merge67
  ret i64 240, !dbg !198

else74:                                           ; preds = %merge67
  br label %merge75, !dbg !198

merge75:                                          ; preds = %else74
  %shr76 = ashr i64 %call45, 32, !dbg !198
  %and77 = and i64 %shr76, 255, !dbg !198
  %ne78 = icmp ne i64 %and77, 111, !dbg !198
  %ne.i6479 = zext i1 %ne78 to i64, !dbg !198
  %cond80 = trunc i64 %ne.i6479 to i1, !dbg !198
  br i1 %cond80, label %then81, label %else82, !dbg !198

then81:                                           ; preds = %merge75
  ret i64 250, !dbg !199

else82:                                           ; preds = %merge75
  br label %merge83, !dbg !199

merge83:                                          ; preds = %else82
  ret i64 0, !dbg !200
}

declare i64 @marshal_arg_bytes(i64)

define i64 @marshal_test_case_overflow(i64 %0, i64 %1) !dbg !201 {
entry:
  %shmem = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %shmem, align 8, !dbg !200
  %size = alloca i64, align 8, !dbg !200
  store i64 %1, ptr %size, align 8, !dbg !200
  %payload = alloca i64, align 8, !dbg !207
  %call = call i64 @List.new(), !dbg !207
  store i64 %call, ptr %payload, align 8, !dbg !207, !tbaa !6
    #dbg_declare(ptr %payload, !203, !DIExpression(), !208)
  %i = alloca i64, align 8, !dbg !209
  store i64 0, ptr %i, align 8, !dbg !209, !tbaa !6
    #dbg_declare(ptr %i, !204, !DIExpression(), !210)
  br label %while.cond, !dbg !211

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !211, !tbaa !6
  %lt = icmp slt i64 %i1, 3000, !dbg !211
  %lt.i64 = zext i1 %lt to i64, !dbg !211
  %cond = trunc i64 %lt.i64 to i1, !dbg !211
  br i1 %cond, label %while.body, label %while.end, !dbg !211

while.body:                                       ; preds = %while.cond
  %payload2 = load i64, ptr %payload, align 8, !dbg !211, !tbaa !6
  %call3 = call i64 @List.push(i64 %payload2, i64 171), !dbg !211
  %i4 = load i64, ptr %i, align 8, !dbg !212, !tbaa !6
  %add = add i64 %i4, 1, !dbg !212
  store i64 %add, ptr %i, align 8, !dbg !212, !tbaa !6
  br label %while.cond, !dbg !212

while.end:                                        ; preds = %while.cond
  %args = alloca i64, align 8, !dbg !213
  %call5 = call i64 @List.new(), !dbg !213
  store i64 %call5, ptr %args, align 8, !dbg !213, !tbaa !6
    #dbg_declare(ptr %args, !205, !DIExpression(), !214)
  %args6 = load i64, ptr %args, align 8, !dbg !213, !tbaa !6
  %payload7 = load i64, ptr %payload, align 8, !dbg !213, !tbaa !6
  %call8 = call i64 @marshal_arg_bytes(i64 %payload7), !dbg !213
  %call9 = call i64 @List.push(i64 %args6, i64 %call8), !dbg !213
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !215, !tbaa !6
  %size11 = load i64, ptr %size, align 8, !dbg !215, !tbaa !6
  %args12 = load i64, ptr %args, align 8, !dbg !215, !tbaa !6
  %ref = load ptr, ptr %args, align 8, !dbg !215, !tbaa !162
  %call13 = call i64 @marshal_encode(i64 %shmem10, i64 %size11, i64 1, ptr %ref), !dbg !215
  %rc = alloca i64, align 8, !dbg !215
  store i64 %call13, ptr %rc, align 8, !dbg !215
    #dbg_declare(ptr %rc, !206, !DIExpression(), !216)
  %ne = icmp ne i64 %call13, -1, !dbg !215
  %ne.i64 = zext i1 %ne to i64, !dbg !215
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !215
  br i1 %cond14, label %then, label %else, !dbg !215

then:                                             ; preds = %while.end
  ret i64 300, !dbg !217

else:                                             ; preds = %while.end
  br label %merge, !dbg !217

merge:                                            ; preds = %else
  ret i64 0, !dbg !218
}

define i64 @marshal_test_case_decode_u64(i64 %0, i64 %1) !dbg !219 {
entry:
  %shmem = alloca i64, align 8, !dbg !218
  store i64 %0, ptr %shmem, align 8, !dbg !218
  %size = alloca i64, align 8, !dbg !218
  store i64 %1, ptr %size, align 8, !dbg !218
  %args = alloca i64, align 8, !dbg !224
  %call = call i64 @List.new(), !dbg !224
  store i64 %call, ptr %args, align 8, !dbg !224, !tbaa !6
    #dbg_declare(ptr %args, !221, !DIExpression(), !225)
  %args1 = load i64, ptr %args, align 8, !dbg !224, !tbaa !6
  %call2 = call i64 @marshal_arg_void(), !dbg !224
  %call3 = call i64 @List.push(i64 %args1, i64 %call2), !dbg !224
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !226, !tbaa !6
  %size5 = load i64, ptr %size, align 8, !dbg !226, !tbaa !6
  %args6 = load i64, ptr %args, align 8, !dbg !226, !tbaa !6
  %ref = load ptr, ptr %args, align 8, !dbg !226, !tbaa !162
  %call7 = call i64 @marshal_encode(i64 %shmem4, i64 %size5, i64 9, ptr %ref), !dbg !226
  %rc = alloca i64, align 8, !dbg !226
  store i64 %call7, ptr %rc, align 8, !dbg !226
    #dbg_declare(ptr %rc, !222, !DIExpression(), !227)
  %ne = icmp ne i64 %call7, 0, !dbg !226
  %ne.i64 = zext i1 %ne to i64, !dbg !226
  %cond = trunc i64 %ne.i64 to i1, !dbg !226
  br i1 %cond, label %then, label %else, !dbg !226

then:                                             ; preds = %entry
  ret i64 400, !dbg !228

else:                                             ; preds = %entry
  br label %merge, !dbg !228

merge:                                            ; preds = %else
  %shmem8 = load i64, ptr %shmem, align 8, !dbg !228, !tbaa !6
  %call9 = call i64 @marshal_test_write_u64_reply(i64 %shmem8, i64 4276993775), !dbg !228
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !229, !tbaa !6
  %size11 = load i64, ptr %size, align 8, !dbg !229, !tbaa !6
  %call12 = call i64 @marshal_decode_result(i64 %shmem10, i64 %size11), !dbg !229
  %r = alloca i64, align 8, !dbg !229
  store i64 %call12, ptr %r, align 8, !dbg !229
    #dbg_declare(ptr %r, !223, !DIExpression(), !230)
  %call13 = call i64 @marshal_result_ok(i64 %call12), !dbg !229
  %not.cmp = icmp eq i64 %call13, 0, !dbg !229
  %not = zext i1 %not.cmp to i64, !dbg !229
  %cond14 = trunc i64 %not to i1, !dbg !229
  br i1 %cond14, label %then15, label %else16, !dbg !229

then15:                                           ; preds = %merge
  ret i64 401, !dbg !231

else16:                                           ; preds = %merge
  br label %merge17, !dbg !231

merge17:                                          ; preds = %else16
  %call18 = call i64 @marshal_result_tag(i64 %call12), !dbg !231
  %ne19 = icmp ne i64 %call18, 0, !dbg !231
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !231
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !231
  br i1 %cond21, label %then22, label %else23, !dbg !231

then22:                                           ; preds = %merge17
  ret i64 402, !dbg !232

else23:                                           ; preds = %merge17
  br label %merge24, !dbg !232

merge24:                                          ; preds = %else23
  %call25 = call i64 @marshal_result_value(i64 %call12), !dbg !232
  %ne26 = icmp ne i64 %call25, 4276993775, !dbg !232
  %ne.i6427 = zext i1 %ne26 to i64, !dbg !232
  %cond28 = trunc i64 %ne.i6427 to i1, !dbg !232
  br i1 %cond28, label %then29, label %else30, !dbg !232

then29:                                           ; preds = %merge24
  ret i64 403, !dbg !233

else30:                                           ; preds = %merge24
  br label %merge31, !dbg !233

merge31:                                          ; preds = %else30
  ret i64 0, !dbg !234
}

declare i64 @marshal_arg_void()

declare i64 @marshal_test_write_u64_reply(i64, i64)

declare i64 @marshal_decode_result(i64, i64)

declare i64 @marshal_result_ok(i64)

declare i64 @marshal_result_tag(i64)

declare i64 @marshal_result_value(i64)

define i64 @marshal_test_case_bad_magic(i64 %0, i64 %1) !dbg !235 {
entry:
  %shmem = alloca i64, align 8, !dbg !234
  store i64 %0, ptr %shmem, align 8, !dbg !234
  %size = alloca i64, align 8, !dbg !234
  store i64 %1, ptr %size, align 8, !dbg !234
  %args = alloca i64, align 8, !dbg !240
  %call = call i64 @List.new(), !dbg !240
  store i64 %call, ptr %args, align 8, !dbg !240, !tbaa !6
    #dbg_declare(ptr %args, !237, !DIExpression(), !241)
  %args1 = load i64, ptr %args, align 8, !dbg !240, !tbaa !6
  %call2 = call i64 @marshal_arg_void(), !dbg !240
  %call3 = call i64 @List.push(i64 %args1, i64 %call2), !dbg !240
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !242, !tbaa !6
  %size5 = load i64, ptr %size, align 8, !dbg !242, !tbaa !6
  %args6 = load i64, ptr %args, align 8, !dbg !242, !tbaa !6
  %ref = load ptr, ptr %args, align 8, !dbg !242, !tbaa !162
  %call7 = call i64 @marshal_encode(i64 %shmem4, i64 %size5, i64 9, ptr %ref), !dbg !242
  %rc = alloca i64, align 8, !dbg !242
  store i64 %call7, ptr %rc, align 8, !dbg !242
    #dbg_declare(ptr %rc, !238, !DIExpression(), !243)
  %ne = icmp ne i64 %call7, 0, !dbg !242
  %ne.i64 = zext i1 %ne to i64, !dbg !242
  %cond = trunc i64 %ne.i64 to i1, !dbg !242
  br i1 %cond, label %then, label %else, !dbg !242

then:                                             ; preds = %entry
  ret i64 500, !dbg !244

else:                                             ; preds = %entry
  br label %merge, !dbg !244

merge:                                            ; preds = %else
  %shmem8 = load i64, ptr %shmem, align 8, !dbg !244, !tbaa !6
  %call9 = call i64 @marshal_test_corrupt_reply_magic(i64 %shmem8), !dbg !244
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !245, !tbaa !6
  %size11 = load i64, ptr %size, align 8, !dbg !245, !tbaa !6
  %call12 = call i64 @marshal_decode_result(i64 %shmem10, i64 %size11), !dbg !245
  %r = alloca i64, align 8, !dbg !245
  store i64 %call12, ptr %r, align 8, !dbg !245
    #dbg_declare(ptr %r, !239, !DIExpression(), !246)
  %call13 = call i64 @marshal_result_ok(i64 %call12), !dbg !245
  %cond14 = trunc i64 %call13 to i1, !dbg !245
  br i1 %cond14, label %then15, label %else16, !dbg !245

then15:                                           ; preds = %merge
  ret i64 501, !dbg !247

else16:                                           ; preds = %merge
  br label %merge17, !dbg !247

merge17:                                          ; preds = %else16
  %call18 = call i64 @marshal_result_error_code(i64 %call12), !dbg !247
  %ne19 = icmp ne i64 %call18, -5, !dbg !247
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !247
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !247
  br i1 %cond21, label %then22, label %else23, !dbg !247

then22:                                           ; preds = %merge17
  ret i64 502, !dbg !248

else23:                                           ; preds = %merge17
  br label %merge24, !dbg !248

merge24:                                          ; preds = %else23
  ret i64 0, !dbg !249
}

declare i64 @marshal_test_corrupt_reply_magic(i64)

declare i64 @marshal_result_error_code(i64)

define i64 @marshal_test_case_decode_bytes(i64 %0, i64 %1) !dbg !250 {
entry:
  %shmem = alloca i64, align 8, !dbg !249
  store i64 %0, ptr %shmem, align 8, !dbg !249
  %size = alloca i64, align 8, !dbg !249
  store i64 %1, ptr %size, align 8, !dbg !249
  %args = alloca i64, align 8, !dbg !256
  %call = call i64 @List.new(), !dbg !256
  store i64 %call, ptr %args, align 8, !dbg !256, !tbaa !6
    #dbg_declare(ptr %args, !252, !DIExpression(), !257)
  %args1 = load i64, ptr %args, align 8, !dbg !256, !tbaa !6
  %call2 = call i64 @marshal_arg_void(), !dbg !256
  %call3 = call i64 @List.push(i64 %args1, i64 %call2), !dbg !256
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !258, !tbaa !6
  %size5 = load i64, ptr %size, align 8, !dbg !258, !tbaa !6
  %args6 = load i64, ptr %args, align 8, !dbg !258, !tbaa !6
  %ref = load ptr, ptr %args, align 8, !dbg !258, !tbaa !162
  %call7 = call i64 @marshal_encode(i64 %shmem4, i64 %size5, i64 9, ptr %ref), !dbg !258
  %rc = alloca i64, align 8, !dbg !258
  store i64 %call7, ptr %rc, align 8, !dbg !258
    #dbg_declare(ptr %rc, !253, !DIExpression(), !259)
  %ne = icmp ne i64 %call7, 0, !dbg !258
  %ne.i64 = zext i1 %ne to i64, !dbg !258
  %cond = trunc i64 %ne.i64 to i1, !dbg !258
  br i1 %cond, label %then, label %else, !dbg !258

then:                                             ; preds = %entry
  ret i64 600, !dbg !260

else:                                             ; preds = %entry
  br label %merge, !dbg !260

merge:                                            ; preds = %else
  %payload = alloca i64, align 8, !dbg !261
  %call8 = call i64 @List.new(), !dbg !261
  store i64 %call8, ptr %payload, align 8, !dbg !261, !tbaa !6
    #dbg_declare(ptr %payload, !254, !DIExpression(), !262)
  %payload9 = load i64, ptr %payload, align 8, !dbg !261, !tbaa !6
  %call10 = call i64 @List.push(i64 %payload9, i64 17), !dbg !261
  %payload11 = load i64, ptr %payload, align 8, !dbg !261, !tbaa !6
  %call12 = call i64 @List.push(i64 %payload11, i64 34), !dbg !261
  %payload13 = load i64, ptr %payload, align 8, !dbg !261, !tbaa !6
  %call14 = call i64 @List.push(i64 %payload13, i64 51), !dbg !261
  %shmem15 = load i64, ptr %shmem, align 8, !dbg !261, !tbaa !6
  %payload16 = load i64, ptr %payload, align 8, !dbg !261, !tbaa !6
  %call17 = call i64 @marshal_test_write_bytes_reply(i64 %shmem15, i64 %payload16), !dbg !261
  %shmem18 = load i64, ptr %shmem, align 8, !dbg !263, !tbaa !6
  %size19 = load i64, ptr %size, align 8, !dbg !263, !tbaa !6
  %call20 = call i64 @marshal_decode_result(i64 %shmem18, i64 %size19), !dbg !263
  %r = alloca i64, align 8, !dbg !263
  store i64 %call20, ptr %r, align 8, !dbg !263
    #dbg_declare(ptr %r, !255, !DIExpression(), !264)
  %call21 = call i64 @marshal_result_ok(i64 %call20), !dbg !263
  %not.cmp = icmp eq i64 %call21, 0, !dbg !263
  %not = zext i1 %not.cmp to i64, !dbg !263
  %cond22 = trunc i64 %not to i1, !dbg !263
  br i1 %cond22, label %then23, label %else24, !dbg !263

then23:                                           ; preds = %merge
  ret i64 601, !dbg !265

else24:                                           ; preds = %merge
  br label %merge25, !dbg !265

merge25:                                          ; preds = %else24
  %call26 = call i64 @marshal_result_tag(i64 %call20), !dbg !265
  %ne27 = icmp ne i64 %call26, 2, !dbg !265
  %ne.i6428 = zext i1 %ne27 to i64, !dbg !265
  %cond29 = trunc i64 %ne.i6428 to i1, !dbg !265
  br i1 %cond29, label %then30, label %else31, !dbg !265

then30:                                           ; preds = %merge25
  ret i64 602, !dbg !266

else31:                                           ; preds = %merge25
  br label %merge32, !dbg !266

merge32:                                          ; preds = %else31
  %call33 = call i64 @marshal_result_value(i64 %call20), !dbg !266
  %ne34 = icmp ne i64 %call33, 3, !dbg !266
  %ne.i6435 = zext i1 %ne34 to i64, !dbg !266
  %cond36 = trunc i64 %ne.i6435 to i1, !dbg !266
  br i1 %cond36, label %then37, label %else38, !dbg !266

then37:                                           ; preds = %merge32
  ret i64 603, !dbg !267

else38:                                           ; preds = %merge32
  br label %merge39, !dbg !267

merge39:                                          ; preds = %else38
  %call40 = call i64 @marshal_result_data_len(i64 %call20), !dbg !267
  %ne41 = icmp ne i64 %call40, 3, !dbg !267
  %ne.i6442 = zext i1 %ne41 to i64, !dbg !267
  %cond43 = trunc i64 %ne.i6442 to i1, !dbg !267
  br i1 %cond43, label %then44, label %else45, !dbg !267

then44:                                           ; preds = %merge39
  ret i64 604, !dbg !268

else45:                                           ; preds = %merge39
  br label %merge46, !dbg !268

merge46:                                          ; preds = %else45
  %call47 = call i64 @marshal_result_data_byte(i64 %call20, i64 0), !dbg !268
  %ne48 = icmp ne i64 %call47, 17, !dbg !268
  %ne.i6449 = zext i1 %ne48 to i64, !dbg !268
  %cond50 = trunc i64 %ne.i6449 to i1, !dbg !268
  br i1 %cond50, label %then51, label %else52, !dbg !268

then51:                                           ; preds = %merge46
  ret i64 605, !dbg !269

else52:                                           ; preds = %merge46
  br label %merge53, !dbg !269

merge53:                                          ; preds = %else52
  %call54 = call i64 @marshal_result_data_byte(i64 %call20, i64 1), !dbg !269
  %ne55 = icmp ne i64 %call54, 34, !dbg !269
  %ne.i6456 = zext i1 %ne55 to i64, !dbg !269
  %cond57 = trunc i64 %ne.i6456 to i1, !dbg !269
  br i1 %cond57, label %then58, label %else59, !dbg !269

then58:                                           ; preds = %merge53
  ret i64 606, !dbg !270

else59:                                           ; preds = %merge53
  br label %merge60, !dbg !270

merge60:                                          ; preds = %else59
  %call61 = call i64 @marshal_result_data_byte(i64 %call20, i64 2), !dbg !270
  %ne62 = icmp ne i64 %call61, 51, !dbg !270
  %ne.i6463 = zext i1 %ne62 to i64, !dbg !270
  %cond64 = trunc i64 %ne.i6463 to i1, !dbg !270
  br i1 %cond64, label %then65, label %else66, !dbg !270

then65:                                           ; preds = %merge60
  ret i64 607, !dbg !271

else66:                                           ; preds = %merge60
  br label %merge67, !dbg !271

merge67:                                          ; preds = %else66
  ret i64 0, !dbg !272
}

declare i64 @marshal_test_write_bytes_reply(i64, i64)

declare i64 @marshal_result_data_len(i64)

declare i64 @marshal_result_data_byte(i64, i64)

define i64 @marshal_test_case_i64_bits(i64 %0, i64 %1) !dbg !273 {
entry:
  %shmem = alloca i64, align 8, !dbg !272
  store i64 %0, ptr %shmem, align 8, !dbg !272
  %size = alloca i64, align 8, !dbg !272
  store i64 %1, ptr %size, align 8, !dbg !272
  %call = call i64 @marshal_arg_i64(i64 -1), !dbg !286
  %a_neg1 = alloca i64, align 8, !dbg !286
  store i64 %call, ptr %a_neg1, align 8, !dbg !286
    #dbg_declare(ptr %a_neg1, !275, !DIExpression(), !287)
  %call1 = call i64 @marshal_arg_value(i64 %call), !dbg !286
  %ne = icmp ne i64 %call1, -1, !dbg !286
  %ne.i64 = zext i1 %ne to i64, !dbg !286
  %cond = trunc i64 %ne.i64 to i1, !dbg !286
  br i1 %cond, label %then, label %else, !dbg !286

then:                                             ; preds = %entry
  ret i64 700, !dbg !288

else:                                             ; preds = %entry
  br label %merge, !dbg !288

merge:                                            ; preds = %else
  %i64_max = alloca i64, align 8, !dbg !289
  store i64 9223372036854775807, ptr %i64_max, align 8, !dbg !289
    #dbg_declare(ptr %i64_max, !276, !DIExpression(), !290)
  %i64_min = alloca i64, align 8, !dbg !291
  store i64 -9223372036854775808, ptr %i64_min, align 8, !dbg !291
    #dbg_declare(ptr %i64_min, !277, !DIExpression(), !292)
  %call2 = call i64 @marshal_arg_i64(i64 -9223372036854775808), !dbg !293
  %a_min = alloca i64, align 8, !dbg !293
  store i64 %call2, ptr %a_min, align 8, !dbg !293
    #dbg_declare(ptr %a_min, !278, !DIExpression(), !294)
  %call3 = call i64 @marshal_arg_value(i64 %call2), !dbg !293
  %ne4 = icmp ne i64 %call3, -9223372036854775808, !dbg !293
  %ne.i645 = zext i1 %ne4 to i64, !dbg !293
  %cond6 = trunc i64 %ne.i645 to i1, !dbg !293
  br i1 %cond6, label %then7, label %else8, !dbg !293

then7:                                            ; preds = %merge
  ret i64 701, !dbg !295

else8:                                            ; preds = %merge
  br label %merge9, !dbg !295

merge9:                                           ; preds = %else8
  %call10 = call i64 @marshal_arg_i64(i64 -9223372036854775807), !dbg !296
  %a_min_p1 = alloca i64, align 8, !dbg !296
  store i64 %call10, ptr %a_min_p1, align 8, !dbg !296
    #dbg_declare(ptr %a_min_p1, !279, !DIExpression(), !297)
  %call11 = call i64 @marshal_arg_value(i64 %call10), !dbg !296
  %ne12 = icmp ne i64 %call11, -9223372036854775807, !dbg !296
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !296
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !296
  br i1 %cond14, label %then15, label %else16, !dbg !296

then15:                                           ; preds = %merge9
  ret i64 702, !dbg !298

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !298

merge17:                                          ; preds = %else16
  %call18 = call i64 @marshal_arg_i64(i64 0), !dbg !299
  %a_zero = alloca i64, align 8, !dbg !299
  store i64 %call18, ptr %a_zero, align 8, !dbg !299
    #dbg_declare(ptr %a_zero, !280, !DIExpression(), !300)
  %call19 = call i64 @marshal_arg_value(i64 %call18), !dbg !299
  %ne20 = icmp ne i64 %call19, 0, !dbg !299
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !299
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !299
  br i1 %cond22, label %then23, label %else24, !dbg !299

then23:                                           ; preds = %merge17
  ret i64 703, !dbg !301

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !301

merge25:                                          ; preds = %else24
  %call26 = call i64 @marshal_arg_i64(i64 1), !dbg !302
  %a_one = alloca i64, align 8, !dbg !302
  store i64 %call26, ptr %a_one, align 8, !dbg !302
    #dbg_declare(ptr %a_one, !281, !DIExpression(), !303)
  %call27 = call i64 @marshal_arg_value(i64 %call26), !dbg !302
  %ne28 = icmp ne i64 %call27, 1, !dbg !302
  %ne.i6429 = zext i1 %ne28 to i64, !dbg !302
  %cond30 = trunc i64 %ne.i6429 to i1, !dbg !302
  br i1 %cond30, label %then31, label %else32, !dbg !302

then31:                                           ; preds = %merge25
  ret i64 704, !dbg !304

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !304

merge33:                                          ; preds = %else32
  %call34 = call i64 @marshal_arg_i64(i64 9223372036854775807), !dbg !305
  %a_max = alloca i64, align 8, !dbg !305
  store i64 %call34, ptr %a_max, align 8, !dbg !305
    #dbg_declare(ptr %a_max, !282, !DIExpression(), !306)
  %call35 = call i64 @marshal_arg_value(i64 %call34), !dbg !305
  %ne36 = icmp ne i64 %call35, 9223372036854775807, !dbg !305
  %ne.i6437 = zext i1 %ne36 to i64, !dbg !305
  %cond38 = trunc i64 %ne.i6437 to i1, !dbg !305
  br i1 %cond38, label %then39, label %else40, !dbg !305

then39:                                           ; preds = %merge33
  ret i64 705, !dbg !307

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !307

merge41:                                          ; preds = %else40
  %args = alloca i64, align 8, !dbg !308
  %call42 = call i64 @List.new(), !dbg !308
  store i64 %call42, ptr %args, align 8, !dbg !308, !tbaa !6
    #dbg_declare(ptr %args, !283, !DIExpression(), !309)
  %args43 = load i64, ptr %args, align 8, !dbg !308, !tbaa !6
  %call44 = call i64 @marshal_arg_void(), !dbg !308
  %call45 = call i64 @List.push(i64 %args43, i64 %call44), !dbg !308
  %shmem46 = load i64, ptr %shmem, align 8, !dbg !310, !tbaa !6
  %size47 = load i64, ptr %size, align 8, !dbg !310, !tbaa !6
  %args48 = load i64, ptr %args, align 8, !dbg !310, !tbaa !6
  %ref = load ptr, ptr %args, align 8, !dbg !310, !tbaa !162
  %call49 = call i64 @marshal_encode(i64 %shmem46, i64 %size47, i64 9, ptr %ref), !dbg !310
  %rc = alloca i64, align 8, !dbg !310
  store i64 %call49, ptr %rc, align 8, !dbg !310
    #dbg_declare(ptr %rc, !284, !DIExpression(), !311)
  %ne50 = icmp ne i64 %call49, 0, !dbg !310
  %ne.i6451 = zext i1 %ne50 to i64, !dbg !310
  %cond52 = trunc i64 %ne.i6451 to i1, !dbg !310
  br i1 %cond52, label %then53, label %else54, !dbg !310

then53:                                           ; preds = %merge41
  ret i64 710, !dbg !312

else54:                                           ; preds = %merge41
  br label %merge55, !dbg !312

merge55:                                          ; preds = %else54
  %shmem56 = load i64, ptr %shmem, align 8, !dbg !312, !tbaa !6
  %call57 = call i64 @marshal_test_write_i64_reply(i64 %shmem56, i64 -1), !dbg !312
  %shmem58 = load i64, ptr %shmem, align 8, !dbg !313, !tbaa !6
  %size59 = load i64, ptr %size, align 8, !dbg !313, !tbaa !6
  %call60 = call i64 @marshal_decode_result(i64 %shmem58, i64 %size59), !dbg !313
  %r = alloca i64, align 8, !dbg !313
  store i64 %call60, ptr %r, align 8, !dbg !313
    #dbg_declare(ptr %r, !285, !DIExpression(), !314)
  %call61 = call i64 @marshal_result_ok(i64 %call60), !dbg !313
  %not.cmp = icmp eq i64 %call61, 0, !dbg !313
  %not = zext i1 %not.cmp to i64, !dbg !313
  %cond62 = trunc i64 %not to i1, !dbg !313
  br i1 %cond62, label %then63, label %else64, !dbg !313

then63:                                           ; preds = %merge55
  ret i64 711, !dbg !315

else64:                                           ; preds = %merge55
  br label %merge65, !dbg !315

merge65:                                          ; preds = %else64
  %call66 = call i64 @marshal_result_tag(i64 %call60), !dbg !315
  %ne67 = icmp ne i64 %call66, 1, !dbg !315
  %ne.i6468 = zext i1 %ne67 to i64, !dbg !315
  %cond69 = trunc i64 %ne.i6468 to i1, !dbg !315
  br i1 %cond69, label %then70, label %else71, !dbg !315

then70:                                           ; preds = %merge65
  ret i64 712, !dbg !316

else71:                                           ; preds = %merge65
  br label %merge72, !dbg !316

merge72:                                          ; preds = %else71
  %call73 = call i64 @marshal_result_value(i64 %call60), !dbg !316
  %ne74 = icmp ne i64 %call73, -1, !dbg !316
  %ne.i6475 = zext i1 %ne74 to i64, !dbg !316
  %cond76 = trunc i64 %ne.i6475 to i1, !dbg !316
  br i1 %cond76, label %then77, label %else78, !dbg !316

then77:                                           ; preds = %merge72
  ret i64 713, !dbg !317

else78:                                           ; preds = %merge72
  br label %merge79, !dbg !317

merge79:                                          ; preds = %else78
  ret i64 0, !dbg !318
}

declare i64 @marshal_arg_i64(i64)

declare i64 @marshal_arg_value(i64)

declare i64 @marshal_test_write_i64_reply(i64, i64)

define i64 @marshal_test_case_byte_len_overflow(i64 %0, i64 %1) !dbg !319 {
entry:
  %shmem = alloca i64, align 8, !dbg !318
  store i64 %0, ptr %shmem, align 8, !dbg !318
  %size = alloca i64, align 8, !dbg !318
  store i64 %1, ptr %size, align 8, !dbg !318
  %args = alloca i64, align 8, !dbg !324
  %call = call i64 @List.new(), !dbg !324
  store i64 %call, ptr %args, align 8, !dbg !324, !tbaa !6
    #dbg_declare(ptr %args, !321, !DIExpression(), !325)
  %args1 = load i64, ptr %args, align 8, !dbg !324, !tbaa !6
  %call2 = call i64 @marshal_arg_void(), !dbg !324
  %call3 = call i64 @List.push(i64 %args1, i64 %call2), !dbg !324
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !326, !tbaa !6
  %size5 = load i64, ptr %size, align 8, !dbg !326, !tbaa !6
  %args6 = load i64, ptr %args, align 8, !dbg !326, !tbaa !6
  %ref = load ptr, ptr %args, align 8, !dbg !326, !tbaa !162
  %call7 = call i64 @marshal_encode(i64 %shmem4, i64 %size5, i64 9, ptr %ref), !dbg !326
  %rc = alloca i64, align 8, !dbg !326
  store i64 %call7, ptr %rc, align 8, !dbg !326
    #dbg_declare(ptr %rc, !322, !DIExpression(), !327)
  %ne = icmp ne i64 %call7, 0, !dbg !326
  %ne.i64 = zext i1 %ne to i64, !dbg !326
  %cond = trunc i64 %ne.i64 to i1, !dbg !326
  br i1 %cond, label %then, label %else, !dbg !326

then:                                             ; preds = %entry
  ret i64 800, !dbg !328

else:                                             ; preds = %entry
  br label %merge, !dbg !328

merge:                                            ; preds = %else
  %shmem8 = load i64, ptr %shmem, align 8, !dbg !328, !tbaa !6
  %call9 = call i64 @marshal_test_write_bytes_reply_raw_len(i64 %shmem8, i64 -16), !dbg !328
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !329, !tbaa !6
  %size11 = load i64, ptr %size, align 8, !dbg !329, !tbaa !6
  %call12 = call i64 @marshal_decode_result(i64 %shmem10, i64 %size11), !dbg !329
  %r = alloca i64, align 8, !dbg !329
  store i64 %call12, ptr %r, align 8, !dbg !329
    #dbg_declare(ptr %r, !323, !DIExpression(), !330)
  %call13 = call i64 @marshal_result_ok(i64 %call12), !dbg !329
  %cond14 = trunc i64 %call13 to i1, !dbg !329
  br i1 %cond14, label %then15, label %else16, !dbg !329

then15:                                           ; preds = %merge
  ret i64 801, !dbg !331

else16:                                           ; preds = %merge
  br label %merge17, !dbg !331

merge17:                                          ; preds = %else16
  %call18 = call i64 @marshal_result_error_code(i64 %call12), !dbg !331
  %ne19 = icmp ne i64 %call18, -11, !dbg !331
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !331
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !331
  br i1 %cond21, label %then22, label %else23, !dbg !331

then22:                                           ; preds = %merge17
  ret i64 802, !dbg !332

else23:                                           ; preds = %merge17
  br label %merge24, !dbg !332

merge24:                                          ; preds = %else23
  ret i64 0, !dbg !333
}

declare i64 @marshal_test_write_bytes_reply_raw_len(i64, i64)

define i64 @marshal_test_case_batch_status_err(i64 %0, i64 %1) !dbg !334 {
entry:
  %shmem = alloca i64, align 8, !dbg !333
  store i64 %0, ptr %shmem, align 8, !dbg !333
  %size = alloca i64, align 8, !dbg !333
  store i64 %1, ptr %size, align 8, !dbg !333
  %shmem1 = load i64, ptr %shmem, align 8, !dbg !333, !tbaa !6
  %call = call i64 @marshal_test_write_batch_header(i64 %shmem1, i64 1, i64 1), !dbg !333
  %shmem2 = load i64, ptr %shmem, align 8, !dbg !333, !tbaa !6
  %call3 = call i64 @marshal_test_write_at(i64 %shmem2, i64 2064, i64 0), !dbg !333
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !333, !tbaa !6
  %call5 = call i64 @marshal_test_write_at(i64 %shmem4, i64 2072, i64 42), !dbg !333
  %shmem6 = load i64, ptr %shmem, align 8, !dbg !338, !tbaa !6
  %size7 = load i64, ptr %size, align 8, !dbg !338, !tbaa !6
  %call8 = call i64 @batch_decode_for_test(i64 %shmem6, i64 %size7, i64 1), !dbg !338
  %results = alloca i64, align 8, !dbg !338
  store i64 %call8, ptr %results, align 8, !dbg !338
    #dbg_declare(ptr %results, !336, !DIExpression(), !339)
  %call9 = call i64 @List.len(i64 %call8), !dbg !338
  %ne = icmp ne i64 %call9, 1, !dbg !338
  %ne.i64 = zext i1 %ne to i64, !dbg !338
  %cond = trunc i64 %ne.i64 to i1, !dbg !338
  br i1 %cond, label %then, label %else, !dbg !338

then:                                             ; preds = %entry
  ret i64 900, !dbg !340

else:                                             ; preds = %entry
  br label %merge, !dbg !340

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %call8, i64 0), !dbg !341
  %r = alloca i64, align 8, !dbg !341
  store i64 %idx, ptr %r, align 8, !dbg !341
    #dbg_declare(ptr %r, !337, !DIExpression(), !342)
  %call10 = call i64 @marshal_result_ok(i64 %idx), !dbg !341
  %cond11 = trunc i64 %call10 to i1, !dbg !341
  br i1 %cond11, label %then12, label %else13, !dbg !341

then12:                                           ; preds = %merge
  ret i64 901, !dbg !343

else13:                                           ; preds = %merge
  br label %merge14, !dbg !343

merge14:                                          ; preds = %else13
  %call15 = call i64 @marshal_result_error_code(i64 %idx), !dbg !343
  %ne16 = icmp ne i64 %call15, -4, !dbg !343
  %ne.i6417 = zext i1 %ne16 to i64, !dbg !343
  %cond18 = trunc i64 %ne.i6417 to i1, !dbg !343
  br i1 %cond18, label %then19, label %else20, !dbg !343

then19:                                           ; preds = %merge14
  ret i64 902, !dbg !344

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !344

merge21:                                          ; preds = %else20
  ret i64 0, !dbg !345
}

declare i64 @marshal_test_write_batch_header(i64, i64, i64)

declare i64 @marshal_test_write_at(i64, i64, i64)

define i64 @batch_decode_for_test(i64 %0, i64 %1, i64 %2) !dbg !346 {
entry:
  %shmem = alloca i64, align 8, !dbg !347
  store i64 %0, ptr %shmem, align 8, !dbg !347
  %size = alloca i64, align 8, !dbg !347
  store i64 %1, ptr %size, align 8, !dbg !347
  %expected = alloca i64, align 8, !dbg !347
  store i64 %2, ptr %expected, align 8, !dbg !347
  %shmem1 = load i64, ptr %shmem, align 8, !dbg !352, !tbaa !6
  %size2 = load i64, ptr %size, align 8, !dbg !352, !tbaa !6
  %expected3 = load i64, ptr %expected, align 8, !dbg !352, !tbaa !6
  %call = call i64 @batch_decode(i64 %shmem1, i64 %size2, i64 %expected3), !dbg !352
  ret i64 %call, !dbg !352
}

define i64 @marshal_test_case_batch_mixed(i64 %0, i64 %1) !dbg !353 {
entry:
  %shmem = alloca i64, align 8, !dbg !345
  store i64 %0, ptr %shmem, align 8, !dbg !345
  %size = alloca i64, align 8, !dbg !345
  store i64 %1, ptr %size, align 8, !dbg !345
  %shmem1 = load i64, ptr %shmem, align 8, !dbg !345, !tbaa !6
  %call = call i64 @marshal_test_write_batch_header(i64 %shmem1, i64 3, i64 0), !dbg !345
  %off = alloca i64, align 8, !dbg !360
  store i64 2064, ptr %off, align 8, !dbg !360, !tbaa !6
    #dbg_declare(ptr %off, !355, !DIExpression(), !361)
  %shmem2 = load i64, ptr %shmem, align 8, !dbg !360, !tbaa !6
  %off3 = load i64, ptr %off, align 8, !dbg !360, !tbaa !6
  %call4 = call i64 @marshal_test_write_at(i64 %shmem2, i64 %off3, i64 0), !dbg !360
  %shmem5 = load i64, ptr %shmem, align 8, !dbg !360, !tbaa !6
  %off6 = load i64, ptr %off, align 8, !dbg !360, !tbaa !6
  %add = add i64 %off6, 8, !dbg !360
  %call7 = call i64 @marshal_test_write_at(i64 %shmem5, i64 %add, i64 42), !dbg !360
  %off8 = load i64, ptr %off, align 8, !dbg !362, !tbaa !6
  %add9 = add i64 %off8, 16, !dbg !362
  store i64 %add9, ptr %off, align 8, !dbg !362, !tbaa !6
  %shmem10 = load i64, ptr %shmem, align 8, !dbg !362, !tbaa !6
  %off11 = load i64, ptr %off, align 8, !dbg !362, !tbaa !6
  %call12 = call i64 @marshal_test_write_at(i64 %shmem10, i64 %off11, i64 3), !dbg !362
  %off13 = load i64, ptr %off, align 8, !dbg !363, !tbaa !6
  %add14 = add i64 %off13, 8, !dbg !363
  store i64 %add14, ptr %off, align 8, !dbg !363, !tbaa !6
  %shmem15 = load i64, ptr %shmem, align 8, !dbg !363, !tbaa !6
  %off16 = load i64, ptr %off, align 8, !dbg !363, !tbaa !6
  %call17 = call i64 @marshal_test_write_at(i64 %shmem15, i64 %off16, i64 2), !dbg !363
  %shmem18 = load i64, ptr %shmem, align 8, !dbg !363, !tbaa !6
  %off19 = load i64, ptr %off, align 8, !dbg !363, !tbaa !6
  %add20 = add i64 %off19, 8, !dbg !363
  %call21 = call i64 @marshal_test_write_at(i64 %shmem18, i64 %add20, i64 1), !dbg !363
  %shmem22 = load i64, ptr %shmem, align 8, !dbg !363, !tbaa !6
  %off23 = load i64, ptr %off, align 8, !dbg !363, !tbaa !6
  %add24 = add i64 %off23, 16, !dbg !363
  %call25 = call i64 @marshal_test_write_at(i64 %shmem22, i64 %add24, i64 120), !dbg !363
  %shmem26 = load i64, ptr %shmem, align 8, !dbg !364, !tbaa !6
  %size27 = load i64, ptr %size, align 8, !dbg !364, !tbaa !6
  %call28 = call i64 @batch_decode_for_test(i64 %shmem26, i64 %size27, i64 3), !dbg !364
  %results = alloca i64, align 8, !dbg !364
  store i64 %call28, ptr %results, align 8, !dbg !364
    #dbg_declare(ptr %results, !356, !DIExpression(), !365)
  %call29 = call i64 @List.len(i64 %call28), !dbg !364
  %ne = icmp ne i64 %call29, 3, !dbg !364
  %ne.i64 = zext i1 %ne to i64, !dbg !364
  %cond = trunc i64 %ne.i64 to i1, !dbg !364
  br i1 %cond, label %then, label %else, !dbg !364

then:                                             ; preds = %entry
  ret i64 1000, !dbg !366

else:                                             ; preds = %entry
  br label %merge, !dbg !366

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %call28, i64 0), !dbg !367
  %r0 = alloca i64, align 8, !dbg !367
  store i64 %idx, ptr %r0, align 8, !dbg !367
    #dbg_declare(ptr %r0, !357, !DIExpression(), !368)
  %call30 = call i64 @marshal_result_ok(i64 %idx), !dbg !367
  %not.cmp = icmp eq i64 %call30, 0, !dbg !367
  %not = zext i1 %not.cmp to i64, !dbg !367
  %cond31 = trunc i64 %not to i1, !dbg !367
  br i1 %cond31, label %then32, label %else33, !dbg !367

then32:                                           ; preds = %merge
  ret i64 1001, !dbg !369

else33:                                           ; preds = %merge
  br label %merge34, !dbg !369

merge34:                                          ; preds = %else33
  %call35 = call i64 @marshal_result_tag(i64 %idx), !dbg !369
  %ne36 = icmp ne i64 %call35, 0, !dbg !369
  %ne.i6437 = zext i1 %ne36 to i64, !dbg !369
  %cond38 = trunc i64 %ne.i6437 to i1, !dbg !369
  br i1 %cond38, label %then39, label %else40, !dbg !369

then39:                                           ; preds = %merge34
  ret i64 1002, !dbg !370

else40:                                           ; preds = %merge34
  br label %merge41, !dbg !370

merge41:                                          ; preds = %else40
  %call42 = call i64 @marshal_result_value(i64 %idx), !dbg !370
  %ne43 = icmp ne i64 %call42, 42, !dbg !370
  %ne.i6444 = zext i1 %ne43 to i64, !dbg !370
  %cond45 = trunc i64 %ne.i6444 to i1, !dbg !370
  br i1 %cond45, label %then46, label %else47, !dbg !370

then46:                                           ; preds = %merge41
  ret i64 1003, !dbg !371

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !371

merge48:                                          ; preds = %else47
  %idx49 = call i64 @List.__index(i64 %call28, i64 1), !dbg !372
  %r1 = alloca i64, align 8, !dbg !372
  store i64 %idx49, ptr %r1, align 8, !dbg !372
    #dbg_declare(ptr %r1, !358, !DIExpression(), !373)
  %call50 = call i64 @marshal_result_ok(i64 %idx49), !dbg !372
  %not.cmp51 = icmp eq i64 %call50, 0, !dbg !372
  %not52 = zext i1 %not.cmp51 to i64, !dbg !372
  %cond53 = trunc i64 %not52 to i1, !dbg !372
  br i1 %cond53, label %then54, label %else55, !dbg !372

then54:                                           ; preds = %merge48
  ret i64 1004, !dbg !374

else55:                                           ; preds = %merge48
  br label %merge56, !dbg !374

merge56:                                          ; preds = %else55
  %call57 = call i64 @marshal_result_tag(i64 %idx49), !dbg !374
  %ne58 = icmp ne i64 %call57, 3, !dbg !374
  %ne.i6459 = zext i1 %ne58 to i64, !dbg !374
  %cond60 = trunc i64 %ne.i6459 to i1, !dbg !374
  br i1 %cond60, label %then61, label %else62, !dbg !374

then61:                                           ; preds = %merge56
  ret i64 1005, !dbg !375

else62:                                           ; preds = %merge56
  br label %merge63, !dbg !375

merge63:                                          ; preds = %else62
  %idx64 = call i64 @List.__index(i64 %call28, i64 2), !dbg !376
  %r2 = alloca i64, align 8, !dbg !376
  store i64 %idx64, ptr %r2, align 8, !dbg !376
    #dbg_declare(ptr %r2, !359, !DIExpression(), !377)
  %call65 = call i64 @marshal_result_ok(i64 %idx64), !dbg !376
  %not.cmp66 = icmp eq i64 %call65, 0, !dbg !376
  %not67 = zext i1 %not.cmp66 to i64, !dbg !376
  %cond68 = trunc i64 %not67 to i1, !dbg !376
  br i1 %cond68, label %then69, label %else70, !dbg !376

then69:                                           ; preds = %merge63
  ret i64 1006, !dbg !378

else70:                                           ; preds = %merge63
  br label %merge71, !dbg !378

merge71:                                          ; preds = %else70
  %call72 = call i64 @marshal_result_tag(i64 %idx64), !dbg !378
  %ne73 = icmp ne i64 %call72, 2, !dbg !378
  %ne.i6474 = zext i1 %ne73 to i64, !dbg !378
  %cond75 = trunc i64 %ne.i6474 to i1, !dbg !378
  br i1 %cond75, label %then76, label %else77, !dbg !378

then76:                                           ; preds = %merge71
  ret i64 1007, !dbg !379

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !379

merge78:                                          ; preds = %else77
  %call79 = call i64 @marshal_result_data_len(i64 %idx64), !dbg !379
  %ne80 = icmp ne i64 %call79, 1, !dbg !379
  %ne.i6481 = zext i1 %ne80 to i64, !dbg !379
  %cond82 = trunc i64 %ne.i6481 to i1, !dbg !379
  br i1 %cond82, label %then83, label %else84, !dbg !379

then83:                                           ; preds = %merge78
  ret i64 1008, !dbg !380

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !380

merge85:                                          ; preds = %else84
  %call86 = call i64 @marshal_result_data_byte(i64 %idx64, i64 0), !dbg !380
  %ne87 = icmp ne i64 %call86, 120, !dbg !380
  %ne.i6488 = zext i1 %ne87 to i64, !dbg !380
  %cond89 = trunc i64 %ne.i6488 to i1, !dbg !380
  br i1 %cond89, label %then90, label %else91, !dbg !380

then90:                                           ; preds = %merge85
  ret i64 1009, !dbg !381

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !381

merge92:                                          ; preds = %else91
  ret i64 0, !dbg !382
}

define i64 @marshal_test_case_batch_unknown_tag(i64 %0, i64 %1) !dbg !383 {
entry:
  %shmem = alloca i64, align 8, !dbg !382
  store i64 %0, ptr %shmem, align 8, !dbg !382
  %size = alloca i64, align 8, !dbg !382
  store i64 %1, ptr %size, align 8, !dbg !382
  %shmem1 = load i64, ptr %shmem, align 8, !dbg !382, !tbaa !6
  %call = call i64 @marshal_test_write_batch_header(i64 %shmem1, i64 1, i64 0), !dbg !382
  %shmem2 = load i64, ptr %shmem, align 8, !dbg !382, !tbaa !6
  %call3 = call i64 @marshal_test_write_at(i64 %shmem2, i64 2064, i64 99), !dbg !382
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !382, !tbaa !6
  %call5 = call i64 @marshal_test_write_at(i64 %shmem4, i64 2072, i64 0), !dbg !382
  %shmem6 = load i64, ptr %shmem, align 8, !dbg !387, !tbaa !6
  %size7 = load i64, ptr %size, align 8, !dbg !387, !tbaa !6
  %call8 = call i64 @batch_decode_for_test(i64 %shmem6, i64 %size7, i64 1), !dbg !387
  %results = alloca i64, align 8, !dbg !387
  store i64 %call8, ptr %results, align 8, !dbg !387
    #dbg_declare(ptr %results, !385, !DIExpression(), !388)
  %call9 = call i64 @List.len(i64 %call8), !dbg !387
  %ne = icmp ne i64 %call9, 1, !dbg !387
  %ne.i64 = zext i1 %ne to i64, !dbg !387
  %cond = trunc i64 %ne.i64 to i1, !dbg !387
  br i1 %cond, label %then, label %else, !dbg !387

then:                                             ; preds = %entry
  ret i64 1100, !dbg !389

else:                                             ; preds = %entry
  br label %merge, !dbg !389

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %call8, i64 0), !dbg !390
  %r = alloca i64, align 8, !dbg !390
  store i64 %idx, ptr %r, align 8, !dbg !390
    #dbg_declare(ptr %r, !386, !DIExpression(), !391)
  %call10 = call i64 @marshal_result_ok(i64 %idx), !dbg !390
  %cond11 = trunc i64 %call10 to i1, !dbg !390
  br i1 %cond11, label %then12, label %else13, !dbg !390

then12:                                           ; preds = %merge
  ret i64 1101, !dbg !392

else13:                                           ; preds = %merge
  br label %merge14, !dbg !392

merge14:                                          ; preds = %else13
  %call15 = call i64 @marshal_result_error_code(i64 %idx), !dbg !392
  %ne16 = icmp ne i64 %call15, -3, !dbg !392
  %ne.i6417 = zext i1 %ne16 to i64, !dbg !392
  %cond18 = trunc i64 %ne.i6417 to i1, !dbg !392
  br i1 %cond18, label %then19, label %else20, !dbg !392

then19:                                           ; preds = %merge14
  ret i64 1102, !dbg !393

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !393

merge21:                                          ; preds = %else20
  ret i64 0, !dbg !394
}

define i64 @marshal_test_case_batch_count_mismatch(i64 %0, i64 %1) !dbg !348 {
entry:
  %shmem = alloca i64, align 8, !dbg !394
  store i64 %0, ptr %shmem, align 8, !dbg !394
  %size = alloca i64, align 8, !dbg !394
  store i64 %1, ptr %size, align 8, !dbg !394
  %shmem1 = load i64, ptr %shmem, align 8, !dbg !394, !tbaa !6
  %call = call i64 @marshal_test_write_batch_header(i64 %shmem1, i64 2, i64 0), !dbg !394
  %shmem2 = load i64, ptr %shmem, align 8, !dbg !395, !tbaa !6
  %size3 = load i64, ptr %size, align 8, !dbg !395, !tbaa !6
  %call4 = call i64 @batch_decode_for_test(i64 %shmem2, i64 %size3, i64 3), !dbg !395
  %results = alloca i64, align 8, !dbg !395
  store i64 %call4, ptr %results, align 8, !dbg !395
    #dbg_declare(ptr %results, !350, !DIExpression(), !396)
  %call5 = call i64 @List.len(i64 %call4), !dbg !395
  %ne = icmp ne i64 %call5, 1, !dbg !395
  %ne.i64 = zext i1 %ne to i64, !dbg !395
  %cond = trunc i64 %ne.i64 to i1, !dbg !395
  br i1 %cond, label %then, label %else, !dbg !395

then:                                             ; preds = %entry
  ret i64 1200, !dbg !397

else:                                             ; preds = %entry
  br label %merge, !dbg !397

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %call4, i64 0), !dbg !398
  %r = alloca i64, align 8, !dbg !398
  store i64 %idx, ptr %r, align 8, !dbg !398
    #dbg_declare(ptr %r, !351, !DIExpression(), !399)
  %call6 = call i64 @marshal_result_ok(i64 %idx), !dbg !398
  %cond7 = trunc i64 %call6 to i1, !dbg !398
  br i1 %cond7, label %then8, label %else9, !dbg !398

then8:                                            ; preds = %merge
  ret i64 1201, !dbg !400

else9:                                            ; preds = %merge
  br label %merge10, !dbg !400

merge10:                                          ; preds = %else9
  %call11 = call i64 @marshal_result_error_code(i64 %idx), !dbg !400
  %ne12 = icmp ne i64 %call11, -10, !dbg !400
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !400
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !400
  br i1 %cond14, label %then15, label %else16, !dbg !400

then15:                                           ; preds = %merge10
  ret i64 1202, !dbg !401

else16:                                           ; preds = %merge10
  br label %merge17, !dbg !401

merge17:                                          ; preds = %else16
  ret i64 0, !dbg !347
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/marshal_call.vl", directory: ".")
!2 = distinct !DISubprogram(name: "batch_call_new", linkageName: "batch_call_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 48, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "batch_call_fn_id", linkageName: "batch_call_fn_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 51, column: 46, scope: !10)
!12 = distinct !DISubprogram(name: "handle_index", linkageName: "handle_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14, !16}
!14 = !DILocalVariable(name: "i", scope: !12, file: !1, line: 58, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "n", scope: !12, file: !1, line: 59, type: !15)
!17 = !DILocation(line: 58, column: 5, scope: !12)
!18 = !DILocation(line: 58, scope: !12)
!19 = !DILocation(line: 59, column: 5, scope: !12)
!20 = !DILocation(line: 59, scope: !12)
!21 = !DILocation(line: 60, column: 5, scope: !12)
!22 = !DILocation(line: 64, column: 5, scope: !12)
!23 = !DILocation(line: 61, column: 45, scope: !12)
!24 = !DILocation(line: 62, column: 11, scope: !12)
!25 = distinct !DISubprogram(name: "marshal_result_err_local", linkageName: "marshal_result_err_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 68, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "batch_encode", linkageName: "batch_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !30, !31, !32, !33, !34, !35, !36, !37}
!29 = !DILocalVariable(name: "arg_max", scope: !27, file: !1, line: 116, type: !15)
!30 = !DILocalVariable(name: "off", scope: !27, file: !1, line: 131, type: !15)
!31 = !DILocalVariable(name: "c", scope: !27, file: !1, line: 132, type: !15)
!32 = !DILocalVariable(name: "ncalls", scope: !27, file: !1, line: 133, type: !15)
!33 = !DILocalVariable(name: "call", scope: !27, file: !1, line: 135, type: !15)
!34 = !DILocalVariable(name: "i", scope: !27, file: !1, line: 141, type: !15)
!35 = !DILocalVariable(name: "nargs", scope: !27, file: !1, line: 142, type: !15)
!36 = !DILocalVariable(name: "a", scope: !27, file: !1, line: 144, type: !15)
!37 = !DILocalVariable(name: "next", scope: !27, file: !1, line: 145, type: !15)
!38 = !DILocation(line: 114, column: 26, scope: !27)
!39 = !DILocation(line: 115, column: 41, scope: !27)
!40 = !DILocation(line: 116, column: 5, scope: !27)
!41 = !DILocation(line: 116, scope: !27)
!42 = !DILocation(line: 118, column: 17, scope: !27)
!43 = !DILocation(line: 131, column: 5, scope: !27)
!44 = !DILocation(line: 131, scope: !27)
!45 = !DILocation(line: 132, column: 5, scope: !27)
!46 = !DILocation(line: 132, scope: !27)
!47 = !DILocation(line: 133, column: 5, scope: !27)
!48 = !DILocation(line: 133, scope: !27)
!49 = !DILocation(line: 134, column: 5, scope: !27)
!50 = !DILocation(line: 135, column: 9, scope: !27)
!51 = !DILocation(line: 135, scope: !27)
!52 = !DILocation(line: 152, column: 5, scope: !27)
!53 = !DILocation(line: 136, column: 33, scope: !27)
!54 = !DILocation(line: 139, column: 13, scope: !27)
!55 = !DILocation(line: 141, column: 9, scope: !27)
!56 = !DILocation(line: 141, scope: !27)
!57 = !DILocation(line: 142, column: 9, scope: !27)
!58 = !DILocation(line: 142, scope: !27)
!59 = !DILocation(line: 143, column: 9, scope: !27)
!60 = !DILocation(line: 144, column: 13, scope: !27)
!61 = !DILocation(line: 144, scope: !27)
!62 = !DILocation(line: 145, column: 13, scope: !27)
!63 = !DILocation(line: 145, scope: !27)
!64 = !DILocation(line: 150, column: 11, scope: !27)
!65 = !DILocation(line: 146, column: 27, scope: !27)
!66 = !DILocation(line: 147, column: 17, scope: !27)
!67 = !DILocation(line: 148, column: 15, scope: !27)
!68 = distinct !DISubprogram(name: "batch_decode", linkageName: "batch_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81}
!70 = !DILocalVariable(name: "out", scope: !68, file: !1, line: 156, type: !15)
!71 = !DILocalVariable(name: "status", scope: !68, file: !1, line: 169, type: !15)
!72 = !DILocalVariable(name: "reply_magic", scope: !68, file: !1, line: 175, type: !15)
!73 = !DILocalVariable(name: "got", scope: !68, file: !1, line: 180, type: !15)
!74 = !DILocalVariable(name: "off", scope: !68, file: !1, line: 192, type: !15)
!75 = !DILocalVariable(name: "i", scope: !68, file: !1, line: 193, type: !15)
!76 = !DILocalVariable(name: "tag", scope: !68, file: !1, line: 199, type: !15)
!77 = !DILocalVariable(name: "value", scope: !68, file: !1, line: 214, type: !15)
!78 = !DILocalVariable(name: "data", scope: !68, file: !1, line: 217, type: !15)
!79 = !DILocalVariable(name: "remaining", scope: !68, file: !1, line: 219, type: !15)
!80 = !DILocalVariable(name: "pad_i", scope: !68, file: !1, line: 220, type: !15)
!81 = !DILocalVariable(name: "pad_extra", scope: !68, file: !1, line: 228, type: !15)
!82 = !DILocation(line: 156, column: 5, scope: !68)
!83 = !DILocation(line: 156, scope: !68)
!84 = !DILocation(line: 159, column: 9, scope: !68)
!85 = !DILocation(line: 163, column: 9, scope: !68)
!86 = !DILocation(line: 169, column: 5, scope: !68)
!87 = !DILocation(line: 169, scope: !68)
!88 = !DILocation(line: 172, column: 9, scope: !68)
!89 = !DILocation(line: 175, column: 5, scope: !68)
!90 = !DILocation(line: 175, scope: !68)
!91 = !DILocation(line: 178, column: 9, scope: !68)
!92 = !DILocation(line: 180, column: 5, scope: !68)
!93 = !DILocation(line: 180, scope: !68)
!94 = !DILocation(line: 183, column: 9, scope: !68)
!95 = !DILocation(line: 192, column: 5, scope: !68)
!96 = !DILocation(line: 192, scope: !68)
!97 = !DILocation(line: 193, column: 5, scope: !68)
!98 = !DILocation(line: 193, scope: !68)
!99 = !DILocation(line: 194, column: 5, scope: !68)
!100 = !DILocation(line: 237, column: 5, scope: !68)
!101 = !DILocation(line: 197, column: 13, scope: !68)
!102 = !DILocation(line: 199, column: 9, scope: !68)
!103 = !DILocation(line: 199, scope: !68)
!104 = !DILocation(line: 200, column: 13, scope: !68)
!105 = !DILocation(line: 229, column: 21, scope: !68)
!106 = !DILocation(line: 235, column: 11, scope: !68)
!107 = !DILocation(line: 208, column: 17, scope: !68)
!108 = !DILocation(line: 212, column: 17, scope: !68)
!109 = !DILocation(line: 214, column: 13, scope: !68)
!110 = !DILocation(line: 214, scope: !68)
!111 = !DILocation(line: 215, column: 17, scope: !68)
!112 = !DILocation(line: 217, column: 13, scope: !68)
!113 = !DILocation(line: 217, scope: !68)
!114 = !DILocation(line: 219, column: 17, scope: !68)
!115 = !DILocation(line: 219, scope: !68)
!116 = !DILocation(line: 220, column: 17, scope: !68)
!117 = !DILocation(line: 220, scope: !68)
!118 = !DILocation(line: 223, column: 21, scope: !68)
!119 = !DILocation(line: 225, column: 22, scope: !68)
!120 = !DILocation(line: 227, column: 21, scope: !68)
!121 = !DILocation(line: 228, column: 17, scope: !68)
!122 = !DILocation(line: 228, scope: !68)
!123 = distinct !DISubprogram(name: "process_ffi_marshal_batch", linkageName: "process_ffi_marshal_batch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126, !127, !128, !129, !130, !131, !132}
!125 = !DILocalVariable(name: "out", scope: !123, file: !1, line: 245, type: !15)
!126 = !DILocalVariable(name: "idx", scope: !123, file: !1, line: 246, type: !15)
!127 = !DILocalVariable(name: "handle", scope: !123, file: !1, line: 251, type: !15)
!128 = !DILocalVariable(name: "shmem_addr", scope: !123, file: !1, line: 252, type: !15)
!129 = !DILocalVariable(name: "shmem_size", scope: !123, file: !1, line: 257, type: !15)
!130 = !DILocalVariable(name: "enc_rc", scope: !123, file: !1, line: 259, type: !15)
!131 = !DILocalVariable(name: "signaled", scope: !123, file: !1, line: 265, type: !15)
!132 = !DILocalVariable(name: "wait_rc", scope: !123, file: !1, line: 270, type: !15)
!133 = !DILocation(line: 245, column: 5, scope: !123)
!134 = !DILocation(line: 245, scope: !123)
!135 = !DILocation(line: 246, column: 5, scope: !123)
!136 = !DILocation(line: 246, scope: !123)
!137 = !DILocation(line: 249, column: 9, scope: !123)
!138 = !DILocation(line: 251, column: 5, scope: !123)
!139 = !DILocation(line: 251, scope: !123)
!140 = !DILocation(line: 252, column: 5, scope: !123)
!141 = !DILocation(line: 252, scope: !123)
!142 = !DILocation(line: 255, column: 9, scope: !123)
!143 = !DILocation(line: 257, column: 5, scope: !123)
!144 = !DILocation(line: 257, scope: !123)
!145 = !DILocation(line: 259, column: 5, scope: !123)
!146 = !DILocation(line: 259, scope: !123)
!147 = !DILocation(line: 262, column: 9, scope: !123)
!148 = !DILocation(line: 265, column: 5, scope: !123)
!149 = !DILocation(line: 265, scope: !123)
!150 = !DILocation(line: 268, column: 9, scope: !123)
!151 = !DILocation(line: 270, column: 5, scope: !123)
!152 = !DILocation(line: 270, scope: !123)
!153 = !DILocation(line: 273, column: 9, scope: !123)
!154 = !DILocation(line: 275, column: 5, scope: !123)
!155 = distinct !DISubprogram(name: "marshal_test_case_u64_roundtrip", linkageName: "marshal_test_case_u64_roundtrip", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158}
!157 = !DILocalVariable(name: "args", scope: !155, file: !1, line: 292, type: !15)
!158 = !DILocalVariable(name: "rc", scope: !155, file: !1, line: 297, type: !15)
!159 = !DILocation(line: 292, column: 5, scope: !155)
!160 = !DILocation(line: 292, scope: !155)
!161 = !DILocation(line: 297, column: 5, scope: !155)
!162 = !{!163, !163, i64 0}
!163 = !{!"vela_ptr", !8, i64 0}
!164 = !DILocation(line: 297, scope: !155)
!165 = !DILocation(line: 298, column: 18, scope: !155)
!166 = !DILocation(line: 299, column: 58, scope: !155)
!167 = !DILocation(line: 300, column: 48, scope: !155)
!168 = !DILocation(line: 301, column: 48, scope: !155)
!169 = !DILocation(line: 302, column: 48, scope: !155)
!170 = !DILocation(line: 304, column: 53, scope: !155)
!171 = !DILocation(line: 305, column: 53, scope: !155)
!172 = !DILocation(line: 307, column: 53, scope: !155)
!173 = !DILocation(line: 308, column: 53, scope: !155)
!174 = !DILocation(line: 310, column: 53, scope: !155)
!175 = !DILocation(line: 311, column: 53, scope: !155)
!176 = !DILocation(line: 312, column: 5, scope: !155)
!177 = distinct !DISubprogram(name: "marshal_test_case_bytes_encode", linkageName: "marshal_test_case_bytes_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !178)
!178 = !{!179, !180, !181, !182}
!179 = !DILocalVariable(name: "payload", scope: !177, file: !1, line: 317, type: !15)
!180 = !DILocalVariable(name: "args", scope: !177, file: !1, line: 324, type: !15)
!181 = !DILocalVariable(name: "rc", scope: !177, file: !1, line: 327, type: !15)
!182 = !DILocalVariable(name: "got", scope: !177, file: !1, line: 333, type: !15)
!183 = !DILocation(line: 317, column: 5, scope: !177)
!184 = !DILocation(line: 317, scope: !177)
!185 = !DILocation(line: 324, column: 5, scope: !177)
!186 = !DILocation(line: 324, scope: !177)
!187 = !DILocation(line: 327, column: 5, scope: !177)
!188 = !DILocation(line: 327, scope: !177)
!189 = !DILocation(line: 328, column: 18, scope: !177)
!190 = !DILocation(line: 329, column: 48, scope: !177)
!191 = !DILocation(line: 330, column: 48, scope: !177)
!192 = !DILocation(line: 331, column: 48, scope: !177)
!193 = !DILocation(line: 333, column: 5, scope: !177)
!194 = !DILocation(line: 333, scope: !177)
!195 = !DILocation(line: 334, column: 40, scope: !177)
!196 = !DILocation(line: 335, column: 40, scope: !177)
!197 = !DILocation(line: 336, column: 40, scope: !177)
!198 = !DILocation(line: 337, column: 40, scope: !177)
!199 = !DILocation(line: 338, column: 40, scope: !177)
!200 = !DILocation(line: 339, column: 5, scope: !177)
!201 = distinct !DISubprogram(name: "marshal_test_case_overflow", linkageName: "marshal_test_case_overflow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !202)
!202 = !{!203, !204, !205, !206}
!203 = !DILocalVariable(name: "payload", scope: !201, file: !1, line: 345, type: !15)
!204 = !DILocalVariable(name: "i", scope: !201, file: !1, line: 346, type: !15)
!205 = !DILocalVariable(name: "args", scope: !201, file: !1, line: 351, type: !15)
!206 = !DILocalVariable(name: "rc", scope: !201, file: !1, line: 354, type: !15)
!207 = !DILocation(line: 345, column: 5, scope: !201)
!208 = !DILocation(line: 345, scope: !201)
!209 = !DILocation(line: 346, column: 5, scope: !201)
!210 = !DILocation(line: 346, scope: !201)
!211 = !DILocation(line: 347, column: 5, scope: !201)
!212 = !DILocation(line: 349, column: 11, scope: !201)
!213 = !DILocation(line: 351, column: 5, scope: !201)
!214 = !DILocation(line: 351, scope: !201)
!215 = !DILocation(line: 354, column: 5, scope: !201)
!216 = !DILocation(line: 354, scope: !201)
!217 = !DILocation(line: 355, column: 22, scope: !201)
!218 = !DILocation(line: 356, column: 5, scope: !201)
!219 = distinct !DISubprogram(name: "marshal_test_case_decode_u64", linkageName: "marshal_test_case_decode_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !220)
!220 = !{!221, !222, !223}
!221 = !DILocalVariable(name: "args", scope: !219, file: !1, line: 361, type: !15)
!222 = !DILocalVariable(name: "rc", scope: !219, file: !1, line: 363, type: !15)
!223 = !DILocalVariable(name: "r", scope: !219, file: !1, line: 366, type: !15)
!224 = !DILocation(line: 361, column: 5, scope: !219)
!225 = !DILocation(line: 361, scope: !219)
!226 = !DILocation(line: 363, column: 5, scope: !219)
!227 = !DILocation(line: 363, scope: !219)
!228 = !DILocation(line: 364, column: 18, scope: !219)
!229 = !DILocation(line: 366, column: 5, scope: !219)
!230 = !DILocation(line: 366, scope: !219)
!231 = !DILocation(line: 367, column: 36, scope: !219)
!232 = !DILocation(line: 368, column: 38, scope: !219)
!233 = !DILocation(line: 369, column: 49, scope: !219)
!234 = !DILocation(line: 370, column: 5, scope: !219)
!235 = distinct !DISubprogram(name: "marshal_test_case_bad_magic", linkageName: "marshal_test_case_bad_magic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !236)
!236 = !{!237, !238, !239}
!237 = !DILocalVariable(name: "args", scope: !235, file: !1, line: 375, type: !15)
!238 = !DILocalVariable(name: "rc", scope: !235, file: !1, line: 377, type: !15)
!239 = !DILocalVariable(name: "r", scope: !235, file: !1, line: 380, type: !15)
!240 = !DILocation(line: 375, column: 5, scope: !235)
!241 = !DILocation(line: 375, scope: !235)
!242 = !DILocation(line: 377, column: 5, scope: !235)
!243 = !DILocation(line: 377, scope: !235)
!244 = !DILocation(line: 378, column: 18, scope: !235)
!245 = !DILocation(line: 380, column: 5, scope: !235)
!246 = !DILocation(line: 380, scope: !235)
!247 = !DILocation(line: 381, column: 32, scope: !235)
!248 = !DILocation(line: 382, column: 49, scope: !235)
!249 = !DILocation(line: 383, column: 5, scope: !235)
!250 = distinct !DISubprogram(name: "marshal_test_case_decode_bytes", linkageName: "marshal_test_case_decode_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253, !254, !255}
!252 = !DILocalVariable(name: "args", scope: !250, file: !1, line: 388, type: !15)
!253 = !DILocalVariable(name: "rc", scope: !250, file: !1, line: 390, type: !15)
!254 = !DILocalVariable(name: "payload", scope: !250, file: !1, line: 392, type: !15)
!255 = !DILocalVariable(name: "r", scope: !250, file: !1, line: 397, type: !15)
!256 = !DILocation(line: 388, column: 5, scope: !250)
!257 = !DILocation(line: 388, scope: !250)
!258 = !DILocation(line: 390, column: 5, scope: !250)
!259 = !DILocation(line: 390, scope: !250)
!260 = !DILocation(line: 391, column: 18, scope: !250)
!261 = !DILocation(line: 392, column: 5, scope: !250)
!262 = !DILocation(line: 392, scope: !250)
!263 = !DILocation(line: 397, column: 5, scope: !250)
!264 = !DILocation(line: 397, scope: !250)
!265 = !DILocation(line: 398, column: 36, scope: !250)
!266 = !DILocation(line: 399, column: 38, scope: !250)
!267 = !DILocation(line: 400, column: 40, scope: !250)
!268 = !DILocation(line: 401, column: 43, scope: !250)
!269 = !DILocation(line: 402, column: 50, scope: !250)
!270 = !DILocation(line: 403, column: 50, scope: !250)
!271 = !DILocation(line: 404, column: 50, scope: !250)
!272 = !DILocation(line: 405, column: 5, scope: !250)
!273 = distinct !DISubprogram(name: "marshal_test_case_i64_bits", linkageName: "marshal_test_case_i64_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !274)
!274 = !{!275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285}
!275 = !DILocalVariable(name: "a_neg1", scope: !273, file: !1, line: 419, type: !15)
!276 = !DILocalVariable(name: "i64_max", scope: !273, file: !1, line: 425, type: !15)
!277 = !DILocalVariable(name: "i64_min", scope: !273, file: !1, line: 426, type: !15)
!278 = !DILocalVariable(name: "a_min", scope: !273, file: !1, line: 427, type: !15)
!279 = !DILocalVariable(name: "a_min_p1", scope: !273, file: !1, line: 431, type: !15)
!280 = !DILocalVariable(name: "a_zero", scope: !273, file: !1, line: 435, type: !15)
!281 = !DILocalVariable(name: "a_one", scope: !273, file: !1, line: 439, type: !15)
!282 = !DILocalVariable(name: "a_max", scope: !273, file: !1, line: 443, type: !15)
!283 = !DILocalVariable(name: "args", scope: !273, file: !1, line: 447, type: !15)
!284 = !DILocalVariable(name: "rc", scope: !273, file: !1, line: 449, type: !15)
!285 = !DILocalVariable(name: "r", scope: !273, file: !1, line: 452, type: !15)
!286 = !DILocation(line: 419, column: 5, scope: !273)
!287 = !DILocation(line: 419, scope: !273)
!288 = !DILocation(line: 420, column: 59, scope: !273)
!289 = !DILocation(line: 425, column: 5, scope: !273)
!290 = !DILocation(line: 425, scope: !273)
!291 = !DILocation(line: 426, column: 5, scope: !273)
!292 = !DILocation(line: 426, scope: !273)
!293 = !DILocation(line: 427, column: 5, scope: !273)
!294 = !DILocation(line: 427, scope: !273)
!295 = !DILocation(line: 428, column: 58, scope: !273)
!296 = !DILocation(line: 431, column: 5, scope: !273)
!297 = !DILocation(line: 431, scope: !273)
!298 = !DILocation(line: 432, column: 61, scope: !273)
!299 = !DILocation(line: 435, column: 5, scope: !273)
!300 = !DILocation(line: 435, scope: !273)
!301 = !DILocation(line: 436, column: 42, scope: !273)
!302 = !DILocation(line: 439, column: 5, scope: !273)
!303 = !DILocation(line: 439, scope: !273)
!304 = !DILocation(line: 440, column: 41, scope: !273)
!305 = !DILocation(line: 443, column: 5, scope: !273)
!306 = !DILocation(line: 443, scope: !273)
!307 = !DILocation(line: 444, column: 58, scope: !273)
!308 = !DILocation(line: 447, column: 5, scope: !273)
!309 = !DILocation(line: 447, scope: !273)
!310 = !DILocation(line: 449, column: 5, scope: !273)
!311 = !DILocation(line: 449, scope: !273)
!312 = !DILocation(line: 450, column: 18, scope: !273)
!313 = !DILocation(line: 452, column: 5, scope: !273)
!314 = !DILocation(line: 452, scope: !273)
!315 = !DILocation(line: 453, column: 36, scope: !273)
!316 = !DILocation(line: 454, column: 38, scope: !273)
!317 = !DILocation(line: 455, column: 57, scope: !273)
!318 = !DILocation(line: 456, column: 5, scope: !273)
!319 = distinct !DISubprogram(name: "marshal_test_case_byte_len_overflow", linkageName: "marshal_test_case_byte_len_overflow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !320)
!320 = !{!321, !322, !323}
!321 = !DILocalVariable(name: "args", scope: !319, file: !1, line: 464, type: !15)
!322 = !DILocalVariable(name: "rc", scope: !319, file: !1, line: 466, type: !15)
!323 = !DILocalVariable(name: "r", scope: !319, file: !1, line: 470, type: !15)
!324 = !DILocation(line: 464, column: 5, scope: !319)
!325 = !DILocation(line: 464, scope: !319)
!326 = !DILocation(line: 466, column: 5, scope: !319)
!327 = !DILocation(line: 466, scope: !319)
!328 = !DILocation(line: 467, column: 18, scope: !319)
!329 = !DILocation(line: 470, column: 5, scope: !319)
!330 = !DILocation(line: 470, scope: !319)
!331 = !DILocation(line: 471, column: 32, scope: !319)
!332 = !DILocation(line: 472, column: 67, scope: !319)
!333 = !DILocation(line: 473, column: 5, scope: !319)
!334 = distinct !DISubprogram(name: "marshal_test_case_batch_status_err", linkageName: "marshal_test_case_batch_status_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !335)
!335 = !{!336, !337}
!336 = !DILocalVariable(name: "results", scope: !334, file: !1, line: 490, type: !15)
!337 = !DILocalVariable(name: "r", scope: !334, file: !1, line: 492, type: !15)
!338 = !DILocation(line: 490, column: 5, scope: !334)
!339 = !DILocation(line: 490, scope: !334)
!340 = !DILocation(line: 491, column: 29, scope: !334)
!341 = !DILocation(line: 492, column: 5, scope: !334)
!342 = !DILocation(line: 492, scope: !334)
!343 = !DILocation(line: 493, column: 32, scope: !334)
!344 = !DILocation(line: 494, column: 62, scope: !334)
!345 = !DILocation(line: 495, column: 5, scope: !334)
!346 = distinct !DISubprogram(name: "batch_decode_for_test", linkageName: "batch_decode_for_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!347 = !DILocation(line: 554, column: 5, scope: !348)
!348 = distinct !DISubprogram(name: "marshal_test_case_batch_count_mismatch", linkageName: "marshal_test_case_batch_count_mismatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !349)
!349 = !{!350, !351}
!350 = !DILocalVariable(name: "results", scope: !348, file: !1, line: 549, type: !15)
!351 = !DILocalVariable(name: "r", scope: !348, file: !1, line: 551, type: !15)
!352 = !DILocation(line: 561, column: 5, scope: !346)
!353 = distinct !DISubprogram(name: "marshal_test_case_batch_mixed", linkageName: "marshal_test_case_batch_mixed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !354)
!354 = !{!355, !356, !357, !358, !359}
!355 = !DILocalVariable(name: "off", scope: !353, file: !1, line: 502, type: !15)
!356 = !DILocalVariable(name: "results", scope: !353, file: !1, line: 515, type: !15)
!357 = !DILocalVariable(name: "r0", scope: !353, file: !1, line: 517, type: !15)
!358 = !DILocalVariable(name: "r1", scope: !353, file: !1, line: 521, type: !15)
!359 = !DILocalVariable(name: "r2", scope: !353, file: !1, line: 524, type: !15)
!360 = !DILocation(line: 502, column: 5, scope: !353)
!361 = !DILocation(line: 502, scope: !353)
!362 = !DILocation(line: 506, column: 9, scope: !353)
!363 = !DILocation(line: 509, column: 9, scope: !353)
!364 = !DILocation(line: 515, column: 5, scope: !353)
!365 = !DILocation(line: 515, scope: !353)
!366 = !DILocation(line: 516, column: 29, scope: !353)
!367 = !DILocation(line: 517, column: 5, scope: !353)
!368 = !DILocation(line: 517, scope: !353)
!369 = !DILocation(line: 518, column: 37, scope: !353)
!370 = !DILocation(line: 519, column: 39, scope: !353)
!371 = !DILocation(line: 520, column: 42, scope: !353)
!372 = !DILocation(line: 521, column: 5, scope: !353)
!373 = !DILocation(line: 521, scope: !353)
!374 = !DILocation(line: 522, column: 37, scope: !353)
!375 = !DILocation(line: 523, column: 39, scope: !353)
!376 = !DILocation(line: 524, column: 5, scope: !353)
!377 = !DILocation(line: 524, scope: !353)
!378 = !DILocation(line: 525, column: 37, scope: !353)
!379 = !DILocation(line: 526, column: 39, scope: !353)
!380 = !DILocation(line: 527, column: 44, scope: !353)
!381 = !DILocation(line: 528, column: 51, scope: !353)
!382 = !DILocation(line: 529, column: 5, scope: !353)
!383 = distinct !DISubprogram(name: "marshal_test_case_batch_unknown_tag", linkageName: "marshal_test_case_batch_unknown_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !384)
!384 = !{!385, !386}
!385 = !DILocalVariable(name: "results", scope: !383, file: !1, line: 537, type: !15)
!386 = !DILocalVariable(name: "r", scope: !383, file: !1, line: 539, type: !15)
!387 = !DILocation(line: 537, column: 5, scope: !383)
!388 = !DILocation(line: 537, scope: !383)
!389 = !DILocation(line: 538, column: 29, scope: !383)
!390 = !DILocation(line: 539, column: 5, scope: !383)
!391 = !DILocation(line: 539, scope: !383)
!392 = !DILocation(line: 540, column: 32, scope: !383)
!393 = !DILocation(line: 541, column: 66, scope: !383)
!394 = !DILocation(line: 542, column: 5, scope: !383)
!395 = !DILocation(line: 549, column: 5, scope: !348)
!396 = !DILocation(line: 549, scope: !348)
!397 = !DILocation(line: 550, column: 29, scope: !348)
!398 = !DILocation(line: 551, column: 5, scope: !348)
!399 = !DILocation(line: 551, scope: !348)
!400 = !DILocation(line: 552, column: 32, scope: !348)
!401 = !DILocation(line: 553, column: 72, scope: !348)
