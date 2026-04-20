; ModuleID = 'bootstrap/stage2/src/runtime/security/worker_spawner.vl'
source_filename = "bootstrap/stage2/src/runtime/security/worker_spawner.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"posix\00" }>
@.vstr.1 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"unsupported\00" }>
@.vstr.2 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"unsupported\00" }>
@.vstr.3 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fork_failed\00" }>
@.vstr.4 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"exec_failed\00" }>
@.vstr.5 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"shmem_failed\00" }>
@.vstr.6 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"eventfd_failed\00" }>
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"limit_failed\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"internal\00" }>
@POSIX_KIND = constant i64 0
@UNSUPPORTED_KIND = constant i64 1

define i64 @SpawnerKind.Posix() {
entry:
  ret i64 0
}

define i64 @SpawnerKind.Unsupported() {
entry:
  ret i64 1
}

define i64 @spawner_kind_code(i64 %0) !dbg !2 {
entry:
  %k = alloca i64, align 8
  store i64 %0, ptr %k, align 8
  %k1 = load i64, ptr %k, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %k1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i64 %match.val, !dbg !5

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !5
}

define ptr @spawner_kind_name(i64 %0) !dbg !7 {
entry:
  %k = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %k, align 8, !dbg !5
  %k1 = load i64, ptr %k, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %k1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !8
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !8
  ret ptr %ret.ptr, !dbg !8

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !9
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !9

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !8
}

define i64 @WorkerHandle.__field_get_slot0(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !8
  %slot0 = load i64, ptr %f.ptr, align 8, !dbg !8
  ret i64 %slot0, !dbg !8
}

define i64 @WorkerHandle.__field_set_slot0(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !8
  store i64 %1, ptr %f.ptr, align 8, !dbg !8
  ret i64 0, !dbg !8
}

define i64 @WorkerHandle.__field_get_slot1(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !8
  %slot1 = load i64, ptr %f.ptr, align 8, !dbg !8
  ret i64 %slot1, !dbg !8
}

define i64 @WorkerHandle.__field_set_slot1(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !8
  store i64 %1, ptr %f.ptr, align 8, !dbg !8
  ret i64 0, !dbg !8
}

define i64 @WorkerHandle.__field_get_slot2(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !8
  %slot2 = load i64, ptr %f.ptr, align 8, !dbg !8
  ret i64 %slot2, !dbg !8
}

define i64 @WorkerHandle.__field_set_slot2(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !8
  store i64 %1, ptr %f.ptr, align 8, !dbg !8
  ret i64 0, !dbg !8
}

define i64 @WorkerHandle.__field_get_slot3(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !8
  %slot3 = load i64, ptr %f.ptr, align 8, !dbg !8
  ret i64 %slot3, !dbg !8
}

define i64 @WorkerHandle.__field_set_slot3(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !8
  store i64 %1, ptr %f.ptr, align 8, !dbg !8
  ret i64 0, !dbg !8
}

define i64 @WorkerHandle.__field_get_slot4(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !8
  %slot4 = load i64, ptr %f.ptr, align 8, !dbg !8
  ret i64 %slot4, !dbg !8
}

define i64 @WorkerHandle.__field_set_slot4(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !8
  store i64 %1, ptr %f.ptr, align 8, !dbg !8
  ret i64 0, !dbg !8
}

define ptr @worker_handle_zero() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 0, ptr %field, align 8, !dbg !11
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 0, ptr %field1, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 0, ptr %field2, align 8, !dbg !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 0, ptr %field3, align 8, !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 0, ptr %field4, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

declare noalias ptr @malloc(i32)

define i1 @worker_handle_is_zero(ptr %0) !dbg !12 {
entry:
  %h = alloca ptr, align 8, !dbg !11
  store ptr %0, ptr %h, align 8, !dbg !11
  %h1 = load ptr, ptr %h, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %h1 to i64, !dbg !11
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %slot0 = load i64, ptr %field, align 8, !dbg !11
  %ne = icmp ne i64 %slot0, 0, !dbg !11
  %ne.i64 = zext i1 %ne to i64, !dbg !11
  %cond = trunc i64 %ne.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  ret i1 false, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %h2 = load ptr, ptr %h, align 8, !dbg !13
  %v.i643 = ptrtoint ptr %h2 to i64, !dbg !13
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !13
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !13
  %slot1 = load i64, ptr %field5, align 8, !dbg !13
  %ne6 = icmp ne i64 %slot1, 0, !dbg !13
  %ne.i647 = zext i1 %ne6 to i64, !dbg !13
  %cond8 = trunc i64 %ne.i647 to i1, !dbg !13
  br i1 %cond8, label %then9, label %else10, !dbg !13

then9:                                            ; preds = %merge
  ret i1 false, !dbg !14

else10:                                           ; preds = %merge
  br label %merge11, !dbg !14

merge11:                                          ; preds = %else10
  %h12 = load ptr, ptr %h, align 8, !dbg !14
  %v.i6413 = ptrtoint ptr %h12 to i64, !dbg !14
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !14
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !14
  %slot2 = load i64, ptr %field15, align 8, !dbg !14
  %ne16 = icmp ne i64 %slot2, 0, !dbg !14
  %ne.i6417 = zext i1 %ne16 to i64, !dbg !14
  %cond18 = trunc i64 %ne.i6417 to i1, !dbg !14
  br i1 %cond18, label %then19, label %else20, !dbg !14

then19:                                           ; preds = %merge11
  ret i1 false, !dbg !15

else20:                                           ; preds = %merge11
  br label %merge21, !dbg !15

merge21:                                          ; preds = %else20
  %h22 = load ptr, ptr %h, align 8, !dbg !15
  %v.i6423 = ptrtoint ptr %h22 to i64, !dbg !15
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !15
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !15
  %slot3 = load i64, ptr %field25, align 8, !dbg !15
  %ne26 = icmp ne i64 %slot3, 0, !dbg !15
  %ne.i6427 = zext i1 %ne26 to i64, !dbg !15
  %cond28 = trunc i64 %ne.i6427 to i1, !dbg !15
  br i1 %cond28, label %then29, label %else30, !dbg !15

then29:                                           ; preds = %merge21
  ret i1 false, !dbg !16

else30:                                           ; preds = %merge21
  br label %merge31, !dbg !16

merge31:                                          ; preds = %else30
  %h32 = load ptr, ptr %h, align 8, !dbg !16
  %v.i6433 = ptrtoint ptr %h32 to i64, !dbg !16
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !16
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !16
  %slot4 = load i64, ptr %field35, align 8, !dbg !16
  %ne36 = icmp ne i64 %slot4, 0, !dbg !16
  %ne.i6437 = zext i1 %ne36 to i64, !dbg !16
  %cond38 = trunc i64 %ne.i6437 to i1, !dbg !16
  br i1 %cond38, label %then39, label %else40, !dbg !16

then39:                                           ; preds = %merge31
  ret i1 false, !dbg !17

else40:                                           ; preds = %merge31
  br label %merge41, !dbg !17

merge41:                                          ; preds = %else40
  ret i1 true, !dbg !18
}

define i64 @worker_handle_shmem_addr(ptr %0) !dbg !19 {
entry:
  %h = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %h, align 8, !dbg !18
  %h1 = load ptr, ptr %h, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %h1 to i64, !dbg !20
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !20
  %slot2 = load i64, ptr %field, align 8, !dbg !20
  ret i64 %slot2, !dbg !20
}

define i64 @worker_handle_pid(ptr %0) !dbg !21 {
entry:
  %h = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %h, align 8, !dbg !20
  %h1 = load ptr, ptr %h, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %h1 to i64, !dbg !22
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !22
  %slot0 = load i64, ptr %field, align 8, !dbg !22
  ret i64 %slot0, !dbg !22
}

define i64 @worker_handle_shmem_fd(ptr %0) !dbg !23 {
entry:
  %h = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %h, align 8, !dbg !22
  %h1 = load ptr, ptr %h, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %h1 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !24
  %slot1 = load i64, ptr %field, align 8, !dbg !24
  ret i64 %slot1, !dbg !24
}

define i64 @worker_handle_parent_event_fd(ptr %0) !dbg !25 {
entry:
  %h = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %h, align 8, !dbg !24
  %h1 = load ptr, ptr %h, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %h1 to i64, !dbg !26
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !26
  %slot3 = load i64, ptr %field, align 8, !dbg !26
  ret i64 %slot3, !dbg !26
}

define i64 @worker_handle_worker_event_fd(ptr %0) !dbg !27 {
entry:
  %h = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %h, align 8, !dbg !26
  %h1 = load ptr, ptr %h, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %h1 to i64, !dbg !28
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !28
  %slot4 = load i64, ptr %field, align 8, !dbg !28
  ret i64 %slot4, !dbg !28
}

define i64 @SpawnError.Unsupported() {
entry:
  ret i64 0, !dbg !28
}

define i64 @SpawnError.ForkFailed() {
entry:
  ret i64 1, !dbg !28
}

define i64 @SpawnError.ExecFailed() {
entry:
  ret i64 2, !dbg !28
}

define i64 @SpawnError.ShmemFailed() {
entry:
  ret i64 3, !dbg !28
}

define i64 @SpawnError.EventfdFailed() {
entry:
  ret i64 4, !dbg !28
}

define i64 @SpawnError.LimitFailed() {
entry:
  ret i64 5, !dbg !28
}

define i64 @SpawnError.Internal() {
entry:
  ret i64 6, !dbg !28
}

define i64 @spawn_error_code(i64 %0) !dbg !29 {
entry:
  %e = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %e, align 8, !dbg !28
  %e1 = load i64, ptr %e, align 8, !dbg !28
  %match.res = alloca i64, align 8, !dbg !28
  store i64 0, ptr %match.res, align 8, !dbg !28
  %tag = and i64 %e1, 255, !dbg !28
  %match.cmp = icmp eq i64 %tag, 0, !dbg !28
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !28

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !30
  ret i64 %match.val, !dbg !30

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !31

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !31
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !31

match.arm2:                                       ; preds = %match.next
  ret i64 2, !dbg !32

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !32
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !32

match.arm5:                                       ; preds = %match.next4
  ret i64 3, !dbg !33

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !33
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !33

match.arm8:                                       ; preds = %match.next7
  ret i64 4, !dbg !34

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !34
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !34

match.arm11:                                      ; preds = %match.next10
  ret i64 5, !dbg !35

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !35
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !35

match.arm14:                                      ; preds = %match.next13
  ret i64 6, !dbg !36

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !36
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !36

match.arm17:                                      ; preds = %match.next16
  ret i64 7, !dbg !30
}

define ptr @spawn_error_name(i64 %0) !dbg !37 {
entry:
  %e = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %e, align 8, !dbg !30
  %e1 = load i64, ptr %e, align 8, !dbg !30
  %match.res = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res, align 8, !dbg !30
  %tag = and i64 %e1, 255, !dbg !30
  %match.cmp = icmp eq i64 %tag, 0, !dbg !30
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !30

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !38
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !39

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !39
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !39

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !40

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !40
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !40

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !41

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !41
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !41

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !42

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !42
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !42

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !43

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !43
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !43

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !44

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !44
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !44

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !38
}

define i64 @WorkerSpawner.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !38
  %kind = load i64, ptr %f.ptr, align 8, !dbg !38
  ret i64 %kind, !dbg !38
}

define i64 @WorkerSpawner.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !38
  store i64 %1, ptr %f.ptr, align 8, !dbg !38
  ret i64 0, !dbg !38
}

define ptr @worker_spawner_default() !dbg !45 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !46
  %call = call i64 @spawner_kind_code(ptr null), !dbg !46
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !46
  store i64 %call, ptr %field, align 8, !dbg !46
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !46
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !46
  ret ptr %ret.ptr, !dbg !46
}

define ptr @worker_spawner_unsupported() !dbg !47 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !48
  %call = call i64 @spawner_kind_code(ptr inttoptr (i64 1 to ptr)), !dbg !48
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !48
  store i64 %call, ptr %field, align 8, !dbg !48
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !48
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !48
  ret ptr %ret.ptr, !dbg !48
}

define i64 @worker_spawner_kind(ptr %0) !dbg !49 {
entry:
  %s = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %s, align 8, !dbg !48
  %s1 = load ptr, ptr %s, align 8, !dbg !50
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !50
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !50
  %kind = load i64, ptr %field, align 8, !dbg !50
  ret i64 %kind, !dbg !50
}

define i64 @SpawnerCfg.__field_get_binary_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !50
  %binary_path = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %binary_path, !dbg !50
}

define i64 @SpawnerCfg.__field_set_binary_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @SpawnerCfg.__field_get_shmem_size_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !50
  %shmem_size_bytes = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %shmem_size_bytes, !dbg !50
}

define i64 @SpawnerCfg.__field_set_shmem_size_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @SpawnerCfg.__field_get_max_memory_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !50
  %max_memory_bytes = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %max_memory_bytes, !dbg !50
}

define i64 @SpawnerCfg.__field_set_max_memory_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @SpawnerCfg.__field_get_max_cpu_secs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !50
  %max_cpu_secs = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %max_cpu_secs, !dbg !50
}

define i64 @SpawnerCfg.__field_set_max_cpu_secs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @SpawnerCfg.__field_get_drop_privileges(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !50
  %drop_privileges = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %drop_privileges, !dbg !50
}

define i64 @SpawnerCfg.__field_set_drop_privileges(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define i64 @SpawnerCfg.__field_get_module_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !50
  %module_id = load i64, ptr %f.ptr, align 8, !dbg !50
  ret i64 %module_id, !dbg !50
}

define i64 @SpawnerCfg.__field_set_module_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !50
  store i64 %1, ptr %f.ptr, align 8, !dbg !50
  ret i64 0, !dbg !50
}

define ptr @spawner_cfg_from_worker_config(ptr %0) !dbg !51 {
entry:
  %w = alloca ptr, align 8, !dbg !50
  store ptr %0, ptr %w, align 8, !dbg !50
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %w1 = load i64, ptr %w, align 8, !dbg !52
  %xm.ptr = inttoptr i64 %w1 to ptr, !dbg !52
  %fget = call i64 @WorkerConfig.__field_get_worker_binary_path(ptr %xm.ptr), !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 %fget, ptr %field, align 8, !dbg !52
  %w2 = load i64, ptr %w, align 8, !dbg !52
  %xm.ptr3 = inttoptr i64 %w2 to ptr, !dbg !52
  %fget4 = call i64 @WorkerConfig.__field_get_shmem_size_bytes(ptr %xm.ptr3), !dbg !52
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 %fget4, ptr %field5, align 8, !dbg !52
  %w6 = load i64, ptr %w, align 8, !dbg !52
  %xm.ptr7 = inttoptr i64 %w6 to ptr, !dbg !52
  %fget8 = call i64 @WorkerConfig.__field_get_max_memory_bytes(ptr %xm.ptr7), !dbg !52
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !52
  store i64 %fget8, ptr %field9, align 8, !dbg !52
  %w10 = load i64, ptr %w, align 8, !dbg !52
  %xm.ptr11 = inttoptr i64 %w10 to ptr, !dbg !52
  %fget12 = call i64 @WorkerConfig.__field_get_max_cpu_secs(ptr %xm.ptr11), !dbg !52
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !52
  store i64 %fget12, ptr %field13, align 8, !dbg !52
  %w14 = load i64, ptr %w, align 8, !dbg !52
  %xm.ptr15 = inttoptr i64 %w14 to ptr, !dbg !52
  %fget16 = call i64 @WorkerConfig.__field_get_drop_privileges(ptr %xm.ptr15), !dbg !52
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !52
  store i64 %fget16, ptr %field17, align 8, !dbg !52
  %w18 = load i64, ptr %w, align 8, !dbg !52
  %xm.ptr19 = inttoptr i64 %w18 to ptr, !dbg !52
  %fget20 = call i64 @WorkerConfig.__field_get_module_id(ptr %xm.ptr19), !dbg !52
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !52
  store i64 %fget20, ptr %field21, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !52
  ret ptr %ret.ptr, !dbg !52
}

declare i64 @WorkerConfig.__field_get_worker_binary_path(i64)

declare i64 @WorkerConfig.__field_get_shmem_size_bytes(i64)

declare i64 @WorkerConfig.__field_get_max_memory_bytes(i64)

declare i64 @WorkerConfig.__field_get_max_cpu_secs(i64)

declare i64 @WorkerConfig.__field_get_drop_privileges(i64)

declare i64 @WorkerConfig.__field_get_module_id(i64)

define ptr @spawner_cfg_binary_path(ptr %0) !dbg !53 {
entry:
  %c = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %c, align 8, !dbg !52
  %c1 = load ptr, ptr %c, align 8, !dbg !54
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !54
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !54
  %binary_path = load i64, ptr %field, align 8, !dbg !54
  %ret.ptr = inttoptr i64 %binary_path to ptr, !dbg !54
  ret ptr %ret.ptr, !dbg !54
}

define i64 @spawner_cfg_shmem_size_bytes(ptr %0) !dbg !55 {
entry:
  %c = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %c, align 8, !dbg !54
  %c1 = load ptr, ptr %c, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !56
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !56
  %shmem_size_bytes = load i64, ptr %field, align 8, !dbg !56
  ret i64 %shmem_size_bytes, !dbg !56
}

define i64 @worker_spawner_spawn(ptr %0, ptr %1, ptr %2) !dbg !57 {
entry:
  %s = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %s, align 8, !dbg !56
  %cfg = alloca ptr, align 8, !dbg !56
  store ptr %1, ptr %cfg, align 8, !dbg !56
  %h = alloca ptr, align 8, !dbg !56
  store ptr %2, ptr %h, align 8, !dbg !56
  %s1 = load ptr, ptr %s, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !56
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !56
  %kind = load i64, ptr %field, align 8, !dbg !56
  %eq = icmp eq i64 %kind, 0, !dbg !56
  %eq.i64 = zext i1 %eq to i64, !dbg !56
  %cond = trunc i64 %eq.i64 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  %cfg2 = load ptr, ptr %cfg, align 8, !dbg !58
  %v.i643 = ptrtoint ptr %cfg2 to i64, !dbg !58
  %h4 = load ptr, ptr %h, align 8, !dbg !58
  %v.i645 = ptrtoint ptr %h4 to i64, !dbg !58
  %call = call i64 @posix_spawner_spawn(i64 %v.i643, i64 %v.i645), !dbg !58
  ret i64 %call, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %call6 = call i64 @spawn_error_code(ptr null), !dbg !59
  %neg = sub i64 0, %call6, !dbg !59
  ret i64 %neg, !dbg !59
}

declare i64 @posix_spawner_spawn(i64, i64)

define i1 @worker_spawner_signal_worker(ptr %0, ptr %1, i64 %2) !dbg !60 {
entry:
  %s = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %s, align 8, !dbg !59
  %h = alloca ptr, align 8, !dbg !59
  store ptr %1, ptr %h, align 8, !dbg !59
  %val = alloca i64, align 8, !dbg !59
  store i64 %2, ptr %val, align 8, !dbg !59
  %s1 = load ptr, ptr %s, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !59
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !59
  %kind = load i64, ptr %field, align 8, !dbg !59
  %eq = icmp eq i64 %kind, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  %h2 = load ptr, ptr %h, align 8, !dbg !61
  %v.i643 = ptrtoint ptr %h2 to i64, !dbg !61
  %val4 = load i64, ptr %val, align 8, !dbg !61
  %call = call i64 @posix_spawner_signal_worker(i64 %v.i643, i64 %val4), !dbg !61
  %r.i1 = trunc i64 %call to i1, !dbg !61
  ret i1 %r.i1, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  ret i1 false, !dbg !62
}

declare i64 @posix_spawner_signal_worker(i64, i64)

define i64 @worker_spawner_wait_for_worker(ptr %0, ptr %1) !dbg !63 {
entry:
  %s = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %s, align 8, !dbg !62
  %h = alloca ptr, align 8, !dbg !62
  store ptr %1, ptr %h, align 8, !dbg !62
  %s1 = load ptr, ptr %s, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !62
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  %kind = load i64, ptr %field, align 8, !dbg !62
  %eq = icmp eq i64 %kind, 0, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  %h2 = load ptr, ptr %h, align 8, !dbg !64
  %v.i643 = ptrtoint ptr %h2 to i64, !dbg !64
  %call = call i64 @posix_spawner_wait_for_worker(i64 %v.i643), !dbg !64
  ret i64 %call, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  ret i64 -1, !dbg !65
}

declare i64 @posix_spawner_wait_for_worker(i64)

define i1 @worker_spawner_signal_parent(ptr %0, ptr %1, i64 %2) !dbg !66 {
entry:
  %s = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %s, align 8, !dbg !65
  %h = alloca ptr, align 8, !dbg !65
  store ptr %1, ptr %h, align 8, !dbg !65
  %val = alloca i64, align 8, !dbg !65
  store i64 %2, ptr %val, align 8, !dbg !65
  %s1 = load ptr, ptr %s, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !65
  %kind = load i64, ptr %field, align 8, !dbg !65
  %eq = icmp eq i64 %kind, 0, !dbg !65
  %eq.i64 = zext i1 %eq to i64, !dbg !65
  %cond = trunc i64 %eq.i64 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  %h2 = load ptr, ptr %h, align 8, !dbg !67
  %v.i643 = ptrtoint ptr %h2 to i64, !dbg !67
  %val4 = load i64, ptr %val, align 8, !dbg !67
  %call = call i64 @posix_spawner_signal_parent(i64 %v.i643, i64 %val4), !dbg !67
  %r.i1 = trunc i64 %call to i1, !dbg !67
  ret i1 %r.i1, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  ret i1 false, !dbg !68
}

declare i64 @posix_spawner_signal_parent(i64, i64)

define i64 @worker_spawner_wait_for_parent(ptr %0, ptr %1) !dbg !69 {
entry:
  %s = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %s, align 8, !dbg !68
  %h = alloca ptr, align 8, !dbg !68
  store ptr %1, ptr %h, align 8, !dbg !68
  %s1 = load ptr, ptr %s, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !68
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %kind = load i64, ptr %field, align 8, !dbg !68
  %eq = icmp eq i64 %kind, 0, !dbg !68
  %eq.i64 = zext i1 %eq to i64, !dbg !68
  %cond = trunc i64 %eq.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  %h2 = load ptr, ptr %h, align 8, !dbg !70
  %v.i643 = ptrtoint ptr %h2 to i64, !dbg !70
  %call = call i64 @posix_spawner_wait_for_parent(i64 %v.i643), !dbg !70
  ret i64 %call, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  ret i64 -1, !dbg !71
}

declare i64 @posix_spawner_wait_for_parent(i64)

define i1 @worker_spawner_kill(ptr %0, ptr %1, i64 %2) !dbg !72 {
entry:
  %s = alloca ptr, align 8, !dbg !71
  store ptr %0, ptr %s, align 8, !dbg !71
  %h = alloca ptr, align 8, !dbg !71
  store ptr %1, ptr %h, align 8, !dbg !71
  %shmem_size = alloca i64, align 8, !dbg !71
  store i64 %2, ptr %shmem_size, align 8, !dbg !71
  %s1 = load ptr, ptr %s, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !71
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  %kind = load i64, ptr %field, align 8, !dbg !71
  %eq = icmp eq i64 %kind, 0, !dbg !71
  %eq.i64 = zext i1 %eq to i64, !dbg !71
  %cond = trunc i64 %eq.i64 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

then:                                             ; preds = %entry
  %h2 = load ptr, ptr %h, align 8, !dbg !73
  %v.i643 = ptrtoint ptr %h2 to i64, !dbg !73
  %shmem_size4 = load i64, ptr %shmem_size, align 8, !dbg !73
  %call = call i64 @posix_spawner_kill(i64 %v.i643, i64 %shmem_size4), !dbg !73
  %r.i1 = trunc i64 %call to i1, !dbg !73
  ret i1 %r.i1, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %h5 = load ptr, ptr %h, align 8, !dbg !74
  %v.i646 = ptrtoint ptr %h5 to i64, !dbg !74
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !74
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !74
  store i64 0, ptr %field8, align 8, !dbg !74
  %h9 = load ptr, ptr %h, align 8, !dbg !75
  %v.i6410 = ptrtoint ptr %h9 to i64, !dbg !75
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !75
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !75
  store i64 0, ptr %field12, align 8, !dbg !75
  %h13 = load ptr, ptr %h, align 8, !dbg !76
  %v.i6414 = ptrtoint ptr %h13 to i64, !dbg !76
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !76
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !76
  store i64 0, ptr %field16, align 8, !dbg !76
  %h17 = load ptr, ptr %h, align 8, !dbg !77
  %v.i6418 = ptrtoint ptr %h17 to i64, !dbg !77
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !77
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !77
  store i64 0, ptr %field20, align 8, !dbg !77
  %h21 = load ptr, ptr %h, align 8, !dbg !78
  %v.i6422 = ptrtoint ptr %h21 to i64, !dbg !78
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !78
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 4, !dbg !78
  store i64 0, ptr %field24, align 8, !dbg !78
  ret i1 true, !dbg !79
}

declare i64 @posix_spawner_kill(i64, i64)

define i1 @worker_spawner_release_resources(ptr %0, ptr %1, i64 %2) !dbg !80 {
entry:
  %s = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %s, align 8, !dbg !79
  %h = alloca ptr, align 8, !dbg !79
  store ptr %1, ptr %h, align 8, !dbg !79
  %shmem_size = alloca i64, align 8, !dbg !79
  store i64 %2, ptr %shmem_size, align 8, !dbg !79
  %s1 = load ptr, ptr %s, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !79
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %kind = load i64, ptr %field, align 8, !dbg !79
  %eq = icmp eq i64 %kind, 0, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %cond = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  %h2 = load ptr, ptr %h, align 8, !dbg !81
  %v.i643 = ptrtoint ptr %h2 to i64, !dbg !81
  %shmem_size4 = load i64, ptr %shmem_size, align 8, !dbg !81
  %call = call i64 @posix_spawner_release_resources(i64 %v.i643, i64 %shmem_size4), !dbg !81
  %r.i1 = trunc i64 %call to i1, !dbg !81
  ret i1 %r.i1, !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %h5 = load ptr, ptr %h, align 8, !dbg !82
  %v.i646 = ptrtoint ptr %h5 to i64, !dbg !82
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !82
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !82
  store i64 0, ptr %field8, align 8, !dbg !82
  %h9 = load ptr, ptr %h, align 8, !dbg !83
  %v.i6410 = ptrtoint ptr %h9 to i64, !dbg !83
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !83
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !83
  store i64 0, ptr %field12, align 8, !dbg !83
  %h13 = load ptr, ptr %h, align 8, !dbg !84
  %v.i6414 = ptrtoint ptr %h13 to i64, !dbg !84
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !84
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !84
  store i64 0, ptr %field16, align 8, !dbg !84
  %h17 = load ptr, ptr %h, align 8, !dbg !85
  %v.i6418 = ptrtoint ptr %h17 to i64, !dbg !85
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !85
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !85
  store i64 0, ptr %field20, align 8, !dbg !85
  %h21 = load ptr, ptr %h, align 8, !dbg !86
  %v.i6422 = ptrtoint ptr %h21 to i64, !dbg !86
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !86
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 4, !dbg !86
  store i64 0, ptr %field24, align 8, !dbg !86
  ret i1 true, !dbg !87
}

declare i64 @posix_spawner_release_resources(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/worker_spawner.vl", directory: ".")
!2 = distinct !DISubprogram(name: "spawner_kind_code", linkageName: "spawner_kind_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 29, column: 38, scope: !2)
!6 = !DILocation(line: 28, column: 32, scope: !2)
!7 = distinct !DISubprogram(name: "spawner_kind_name", linkageName: "spawner_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!8 = !DILocation(line: 36, column: 38, scope: !7)
!9 = !DILocation(line: 35, column: 32, scope: !7)
!10 = distinct !DISubprogram(name: "worker_handle_zero", linkageName: "worker_handle_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 62, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "worker_handle_is_zero", linkageName: "worker_handle_is_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 66, column: 23, scope: !12)
!14 = !DILocation(line: 67, column: 23, scope: !12)
!15 = !DILocation(line: 68, column: 23, scope: !12)
!16 = !DILocation(line: 69, column: 23, scope: !12)
!17 = !DILocation(line: 70, column: 23, scope: !12)
!18 = !DILocation(line: 71, column: 5, scope: !12)
!19 = distinct !DISubprogram(name: "worker_handle_shmem_addr", linkageName: "worker_handle_shmem_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 78, column: 57, scope: !19)
!21 = distinct !DISubprogram(name: "worker_handle_pid", linkageName: "worker_handle_pid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 83, column: 50, scope: !21)
!23 = distinct !DISubprogram(name: "worker_handle_shmem_fd", linkageName: "worker_handle_shmem_fd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 84, column: 55, scope: !23)
!25 = distinct !DISubprogram(name: "worker_handle_parent_event_fd", linkageName: "worker_handle_parent_event_fd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 85, column: 62, scope: !25)
!27 = distinct !DISubprogram(name: "worker_handle_worker_event_fd", linkageName: "worker_handle_worker_event_fd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 86, column: 62, scope: !27)
!29 = distinct !DISubprogram(name: "spawn_error_code", linkageName: "spawn_error_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 113, column: 34, scope: !29)
!31 = !DILocation(line: 107, column: 37, scope: !29)
!32 = !DILocation(line: 108, column: 36, scope: !29)
!33 = !DILocation(line: 109, column: 36, scope: !29)
!34 = !DILocation(line: 110, column: 37, scope: !29)
!35 = !DILocation(line: 111, column: 39, scope: !29)
!36 = !DILocation(line: 112, column: 37, scope: !29)
!37 = distinct !DISubprogram(name: "spawn_error_name", linkageName: "spawn_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 125, column: 34, scope: !37)
!39 = !DILocation(line: 119, column: 37, scope: !37)
!40 = !DILocation(line: 120, column: 36, scope: !37)
!41 = !DILocation(line: 121, column: 36, scope: !37)
!42 = !DILocation(line: 122, column: 37, scope: !37)
!43 = !DILocation(line: 123, column: 39, scope: !37)
!44 = !DILocation(line: 124, column: 37, scope: !37)
!45 = distinct !DISubprogram(name: "worker_spawner_default", linkageName: "worker_spawner_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 142, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "worker_spawner_unsupported", linkageName: "worker_spawner_unsupported", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 146, column: 5, scope: !47)
!49 = distinct !DISubprogram(name: "worker_spawner_kind", linkageName: "worker_spawner_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 149, column: 53, scope: !49)
!51 = distinct !DISubprogram(name: "spawner_cfg_from_worker_config", linkageName: "spawner_cfg_from_worker_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 169, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "spawner_cfg_binary_path", linkageName: "spawner_cfg_binary_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 178, column: 57, scope: !53)
!55 = distinct !DISubprogram(name: "spawner_cfg_shmem_size_bytes", linkageName: "spawner_cfg_shmem_size_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 179, column: 59, scope: !55)
!57 = distinct !DISubprogram(name: "worker_spawner_spawn", linkageName: "worker_spawner_spawn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 191, column: 9, scope: !57)
!59 = !DILocation(line: 193, column: 5, scope: !57)
!60 = distinct !DISubprogram(name: "worker_spawner_signal_worker", linkageName: "worker_spawner_signal_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 198, column: 9, scope: !60)
!62 = !DILocation(line: 200, column: 5, scope: !60)
!63 = distinct !DISubprogram(name: "worker_spawner_wait_for_worker", linkageName: "worker_spawner_wait_for_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 205, column: 9, scope: !63)
!65 = !DILocation(line: 207, column: 5, scope: !63)
!66 = distinct !DISubprogram(name: "worker_spawner_signal_parent", linkageName: "worker_spawner_signal_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 212, column: 9, scope: !66)
!68 = !DILocation(line: 214, column: 5, scope: !66)
!69 = distinct !DISubprogram(name: "worker_spawner_wait_for_parent", linkageName: "worker_spawner_wait_for_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 219, column: 9, scope: !69)
!71 = !DILocation(line: 221, column: 5, scope: !69)
!72 = distinct !DISubprogram(name: "worker_spawner_kill", linkageName: "worker_spawner_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 226, column: 9, scope: !72)
!74 = !DILocation(line: 230, column: 13, scope: !72)
!75 = !DILocation(line: 231, column: 13, scope: !72)
!76 = !DILocation(line: 232, column: 13, scope: !72)
!77 = !DILocation(line: 233, column: 13, scope: !72)
!78 = !DILocation(line: 234, column: 13, scope: !72)
!79 = !DILocation(line: 235, column: 5, scope: !72)
!80 = distinct !DISubprogram(name: "worker_spawner_release_resources", linkageName: "worker_spawner_release_resources", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 245, column: 9, scope: !80)
!82 = !DILocation(line: 247, column: 13, scope: !80)
!83 = !DILocation(line: 248, column: 13, scope: !80)
!84 = !DILocation(line: 249, column: 13, scope: !80)
!85 = !DILocation(line: 250, column: 13, scope: !80)
!86 = !DILocation(line: 251, column: 13, scope: !80)
!87 = !DILocation(line: 252, column: 5, scope: !80)
