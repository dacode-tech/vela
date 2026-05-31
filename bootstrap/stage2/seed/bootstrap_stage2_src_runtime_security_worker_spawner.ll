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
  %k1 = load i64, ptr %k, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %k1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !9
}

define i64 @spawner_kind_name(i64 %0) !dbg !11 {
entry:
  %k = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %k, align 8, !dbg !9
  %k1 = load i64, ptr %k, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %k1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  ret i64 %match.val, !dbg !12

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !13

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !13
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !13

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !12
}

define i64 @WorkerHandle.__field_get_slot0(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !12
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !12
  %slot0 = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %slot0, !dbg !12
}

define i64 @WorkerHandle.__field_set_slot0(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !12
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @WorkerHandle.__field_get_slot1(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !12
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !12
  %slot1 = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %slot1, !dbg !12
}

define i64 @WorkerHandle.__field_set_slot1(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !12
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @WorkerHandle.__field_get_slot2(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !12
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !12
  %slot2 = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %slot2, !dbg !12
}

define i64 @WorkerHandle.__field_set_slot2(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !12
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @WorkerHandle.__field_get_slot3(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !12
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !12
  %slot3 = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %slot3, !dbg !12
}

define i64 @WorkerHandle.__field_set_slot3(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !12
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @WorkerHandle.__field_get_slot4(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !12
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !12
  %slot4 = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %slot4, !dbg !12
}

define i64 @WorkerHandle.__field_set_slot4(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !12
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @worker_handle_zero() !dbg !14 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 0, ptr %field, align 8, !dbg !15
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 0, ptr %field1, align 8, !dbg !15
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 0, ptr %field2, align 8, !dbg !15
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !15
  store i64 0, ptr %field3, align 8, !dbg !15
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !15
  store i64 0, ptr %field4, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

declare noalias ptr @malloc(i32)

define i64 @worker_handle_is_zero(i64 %0) !dbg !16 {
entry:
  %h = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %h, align 8, !dbg !15
  %h1 = load i64, ptr %h, align 8, !dbg !15, !tbaa !5
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %slot0 = load i64, ptr %field, align 8, !dbg !15
  %ne = icmp ne i64 %slot0, 0, !dbg !15
  %ne.i64 = zext i1 %ne to i64, !dbg !15
  %cond = trunc i64 %ne.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i64 0, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %h2 = load i64, ptr %h, align 8, !dbg !17, !tbaa !5
  %s.ptr3 = inttoptr i64 %h2 to ptr, !dbg !17
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !17
  %slot1 = load i64, ptr %field4, align 8, !dbg !17
  %ne5 = icmp ne i64 %slot1, 0, !dbg !17
  %ne.i646 = zext i1 %ne5 to i64, !dbg !17
  %cond7 = trunc i64 %ne.i646 to i1, !dbg !17
  br i1 %cond7, label %then8, label %else9, !dbg !17

then8:                                            ; preds = %merge
  ret i64 0, !dbg !18

else9:                                            ; preds = %merge
  br label %merge10, !dbg !18

merge10:                                          ; preds = %else9
  %h11 = load i64, ptr %h, align 8, !dbg !18, !tbaa !5
  %s.ptr12 = inttoptr i64 %h11 to ptr, !dbg !18
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !18
  %slot2 = load i64, ptr %field13, align 8, !dbg !18
  %ne14 = icmp ne i64 %slot2, 0, !dbg !18
  %ne.i6415 = zext i1 %ne14 to i64, !dbg !18
  %cond16 = trunc i64 %ne.i6415 to i1, !dbg !18
  br i1 %cond16, label %then17, label %else18, !dbg !18

then17:                                           ; preds = %merge10
  ret i64 0, !dbg !19

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !19

merge19:                                          ; preds = %else18
  %h20 = load i64, ptr %h, align 8, !dbg !19, !tbaa !5
  %s.ptr21 = inttoptr i64 %h20 to ptr, !dbg !19
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !19
  %slot3 = load i64, ptr %field22, align 8, !dbg !19
  %ne23 = icmp ne i64 %slot3, 0, !dbg !19
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !19
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !19
  br i1 %cond25, label %then26, label %else27, !dbg !19

then26:                                           ; preds = %merge19
  ret i64 0, !dbg !20

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !20

merge28:                                          ; preds = %else27
  %h29 = load i64, ptr %h, align 8, !dbg !20, !tbaa !5
  %s.ptr30 = inttoptr i64 %h29 to ptr, !dbg !20
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 4, !dbg !20
  %slot4 = load i64, ptr %field31, align 8, !dbg !20
  %ne32 = icmp ne i64 %slot4, 0, !dbg !20
  %ne.i6433 = zext i1 %ne32 to i64, !dbg !20
  %cond34 = trunc i64 %ne.i6433 to i1, !dbg !20
  br i1 %cond34, label %then35, label %else36, !dbg !20

then35:                                           ; preds = %merge28
  ret i64 0, !dbg !21

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !21

merge37:                                          ; preds = %else36
  ret i64 1, !dbg !22
}

define i64 @worker_handle_shmem_addr(i64 %0) !dbg !23 {
entry:
  %h = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %h, align 8, !dbg !22
  %h1 = load i64, ptr %h, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !24
  %slot2 = load i64, ptr %field, align 8, !dbg !24
  ret i64 %slot2, !dbg !24
}

define i64 @worker_handle_pid(i64 %0) !dbg !25 {
entry:
  %h = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %h, align 8, !dbg !24
  %h1 = load i64, ptr %h, align 8, !dbg !26, !tbaa !5
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !26
  %slot0 = load i64, ptr %field, align 8, !dbg !26
  ret i64 %slot0, !dbg !26
}

define i64 @worker_handle_shmem_fd(i64 %0) !dbg !27 {
entry:
  %h = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %h, align 8, !dbg !26
  %h1 = load i64, ptr %h, align 8, !dbg !28, !tbaa !5
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !28
  %slot1 = load i64, ptr %field, align 8, !dbg !28
  ret i64 %slot1, !dbg !28
}

define i64 @worker_handle_parent_event_fd(i64 %0) !dbg !29 {
entry:
  %h = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %h, align 8, !dbg !28
  %h1 = load i64, ptr %h, align 8, !dbg !30, !tbaa !5
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  %slot3 = load i64, ptr %field, align 8, !dbg !30
  ret i64 %slot3, !dbg !30
}

define i64 @worker_handle_worker_event_fd(i64 %0) !dbg !31 {
entry:
  %h = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %h, align 8, !dbg !30
  %h1 = load i64, ptr %h, align 8, !dbg !32, !tbaa !5
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !32
  %slot4 = load i64, ptr %field, align 8, !dbg !32
  ret i64 %slot4, !dbg !32
}

define i64 @SpawnError.Unsupported() {
entry:
  ret i64 0, !dbg !32
}

define i64 @SpawnError.ForkFailed() {
entry:
  ret i64 1, !dbg !32
}

define i64 @SpawnError.ExecFailed() {
entry:
  ret i64 2, !dbg !32
}

define i64 @SpawnError.ShmemFailed() {
entry:
  ret i64 3, !dbg !32
}

define i64 @SpawnError.EventfdFailed() {
entry:
  ret i64 4, !dbg !32
}

define i64 @SpawnError.LimitFailed() {
entry:
  ret i64 5, !dbg !32
}

define i64 @SpawnError.Internal() {
entry:
  ret i64 6, !dbg !32
}

define i64 @spawn_error_code(i64 %0) !dbg !33 {
entry:
  %e = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %e, align 8, !dbg !32
  %e1 = load i64, ptr %e, align 8, !dbg !32, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res, align 8, !dbg !32
  %tag = and i64 %e1, 255, !dbg !32
  %match.cmp = icmp eq i64 %tag, 0, !dbg !32
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !32

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !34
  ret i64 %match.val, !dbg !34

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !35

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !35
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !35

match.arm2:                                       ; preds = %match.next
  ret i64 2, !dbg !36

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !36
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !36

match.arm5:                                       ; preds = %match.next4
  ret i64 3, !dbg !37

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !37
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !37

match.arm8:                                       ; preds = %match.next7
  ret i64 4, !dbg !38

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !38
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !38

match.arm11:                                      ; preds = %match.next10
  ret i64 5, !dbg !39

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !39
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !39

match.arm14:                                      ; preds = %match.next13
  ret i64 6, !dbg !40

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !40
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !40

match.arm17:                                      ; preds = %match.next16
  ret i64 7, !dbg !34
}

define i64 @spawn_error_name(i64 %0) !dbg !41 {
entry:
  %e = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %e, align 8, !dbg !34
  %e1 = load i64, ptr %e, align 8, !dbg !34, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  %tag = and i64 %e1, 255, !dbg !34
  %match.cmp = icmp eq i64 %tag, 0, !dbg !34
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !34

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !42
  ret i64 %match.val, !dbg !42

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !43

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !43
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !43

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !44

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !44
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !44

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !45

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !45
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !45

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !46

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !46
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !46

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !47

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !47
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !47

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !48

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !48
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !48

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !42
}

define i64 @WorkerSpawner.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !42
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !42
  %kind = load i64, ptr %f.ptr, align 8, !dbg !42
  ret i64 %kind, !dbg !42
}

define i64 @WorkerSpawner.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !42
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !42
  store i64 %1, ptr %f.ptr, align 8, !dbg !42
  ret i64 0, !dbg !42
}

define i64 @worker_spawner_default() !dbg !49 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !50
  %call = call i64 @spawner_kind_code(i64 0), !dbg !50
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !50
  store i64 %call, ptr %field, align 8, !dbg !50
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !50
  ret i64 %struct.i64, !dbg !50
}

define i64 @worker_spawner_unsupported() !dbg !51 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !52
  %call = call i64 @spawner_kind_code(i64 1), !dbg !52
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 %call, ptr %field, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  ret i64 %struct.i64, !dbg !52
}

define i64 @worker_spawner_kind(i64 %0) !dbg !53 {
entry:
  %s = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %s, align 8, !dbg !52
  %s1 = load i64, ptr %s, align 8, !dbg !54, !tbaa !5
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !54
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !54
  %kind = load i64, ptr %field, align 8, !dbg !54
  ret i64 %kind, !dbg !54
}

define i64 @SpawnerCfg.__field_get_binary_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !54
  %binary_path = load i64, ptr %f.ptr, align 8, !dbg !54
  ret i64 %binary_path, !dbg !54
}

define i64 @SpawnerCfg.__field_set_binary_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !54
  store i64 %1, ptr %f.ptr, align 8, !dbg !54
  ret i64 0, !dbg !54
}

define i64 @SpawnerCfg.__field_get_shmem_size_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !54
  %shmem_size_bytes = load i64, ptr %f.ptr, align 8, !dbg !54
  ret i64 %shmem_size_bytes, !dbg !54
}

define i64 @SpawnerCfg.__field_set_shmem_size_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !54
  store i64 %1, ptr %f.ptr, align 8, !dbg !54
  ret i64 0, !dbg !54
}

define i64 @SpawnerCfg.__field_get_max_memory_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !54
  %max_memory_bytes = load i64, ptr %f.ptr, align 8, !dbg !54
  ret i64 %max_memory_bytes, !dbg !54
}

define i64 @SpawnerCfg.__field_set_max_memory_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !54
  store i64 %1, ptr %f.ptr, align 8, !dbg !54
  ret i64 0, !dbg !54
}

define i64 @SpawnerCfg.__field_get_max_cpu_secs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !54
  %max_cpu_secs = load i64, ptr %f.ptr, align 8, !dbg !54
  ret i64 %max_cpu_secs, !dbg !54
}

define i64 @SpawnerCfg.__field_set_max_cpu_secs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !54
  store i64 %1, ptr %f.ptr, align 8, !dbg !54
  ret i64 0, !dbg !54
}

define i64 @SpawnerCfg.__field_get_drop_privileges(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !54
  %drop_privileges = load i64, ptr %f.ptr, align 8, !dbg !54
  ret i64 %drop_privileges, !dbg !54
}

define i64 @SpawnerCfg.__field_set_drop_privileges(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !54
  store i64 %1, ptr %f.ptr, align 8, !dbg !54
  ret i64 0, !dbg !54
}

define i64 @SpawnerCfg.__field_get_module_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !54
  %module_id = load i64, ptr %f.ptr, align 8, !dbg !54
  ret i64 %module_id, !dbg !54
}

define i64 @SpawnerCfg.__field_set_module_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !54
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !54
  store i64 %1, ptr %f.ptr, align 8, !dbg !54
  ret i64 0, !dbg !54
}

define i64 @spawner_cfg_from_worker_config(i64 %0) !dbg !55 {
entry:
  %w = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %w, align 8, !dbg !54
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %w1 = load i64, ptr %w, align 8, !dbg !56, !tbaa !5
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !56
  %worker_binary_path = load i64, ptr %field, align 8, !dbg !56
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 %worker_binary_path, ptr %field2, align 8, !dbg !56
  %w3 = load i64, ptr %w, align 8, !dbg !56, !tbaa !5
  %s.ptr4 = inttoptr i64 %w3 to ptr, !dbg !56
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 11, !dbg !56
  %shmem_size_bytes = load i64, ptr %field5, align 8, !dbg !56
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 %shmem_size_bytes, ptr %field6, align 8, !dbg !56
  %w7 = load i64, ptr %w, align 8, !dbg !56, !tbaa !5
  %s.ptr8 = inttoptr i64 %w7 to ptr, !dbg !56
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !56
  %max_memory_bytes = load i64, ptr %field9, align 8, !dbg !56
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !56
  store i64 %max_memory_bytes, ptr %field10, align 8, !dbg !56
  %w11 = load i64, ptr %w, align 8, !dbg !56, !tbaa !5
  %s.ptr12 = inttoptr i64 %w11 to ptr, !dbg !56
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !56
  %max_cpu_secs = load i64, ptr %field13, align 8, !dbg !56
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !56
  store i64 %max_cpu_secs, ptr %field14, align 8, !dbg !56
  %w15 = load i64, ptr %w, align 8, !dbg !56, !tbaa !5
  %s.ptr16 = inttoptr i64 %w15 to ptr, !dbg !56
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 9, !dbg !56
  %drop_privileges = load i64, ptr %field17, align 8, !dbg !56
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !56
  store i64 %drop_privileges, ptr %field18, align 8, !dbg !56
  %w19 = load i64, ptr %w, align 8, !dbg !56, !tbaa !5
  %s.ptr20 = inttoptr i64 %w19 to ptr, !dbg !56
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 12, !dbg !56
  %module_id = load i64, ptr %field21, align 8, !dbg !56
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !56
  store i64 %module_id, ptr %field22, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  ret i64 %struct.i64, !dbg !56
}

define i64 @spawner_cfg_binary_path(i64 %0) !dbg !57 {
entry:
  %c = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %c, align 8, !dbg !56
  %c1 = load i64, ptr %c, align 8, !dbg !58, !tbaa !5
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  %binary_path = load i64, ptr %field, align 8, !dbg !58
  ret i64 %binary_path, !dbg !58
}

define i64 @spawner_cfg_shmem_size_bytes(i64 %0) !dbg !59 {
entry:
  %c = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %c, align 8, !dbg !58
  %c1 = load i64, ptr %c, align 8, !dbg !60, !tbaa !5
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !60
  %shmem_size_bytes = load i64, ptr %field, align 8, !dbg !60
  ret i64 %shmem_size_bytes, !dbg !60
}

define i64 @worker_spawner_spawn(i64 %0, i64 %1, i64 %2) !dbg !61 {
entry:
  %s = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %s, align 8, !dbg !60
  %cfg = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %cfg, align 8, !dbg !60
  %h = alloca i64, align 8, !dbg !60
  store i64 %2, ptr %h, align 8, !dbg !60
  %s1 = load i64, ptr %s, align 8, !dbg !60, !tbaa !5
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  %kind = load i64, ptr %field, align 8, !dbg !60
  %eq = icmp eq i64 %kind, 0, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !62, !tbaa !5
  %h3 = load i64, ptr %h, align 8, !dbg !62, !tbaa !5
  %call = call i64 @posix_spawner_spawn(i64 %cfg2, i64 %h3), !dbg !62
  ret i64 %call, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %call4 = call i64 @spawn_error_code(i64 0), !dbg !63
  %neg = sub i64 0, %call4, !dbg !63
  ret i64 %neg, !dbg !63
}

declare i64 @posix_spawner_spawn(i64, i64)

define i64 @worker_spawner_signal_worker(i64 %0, i64 %1, i64 %2) !dbg !64 {
entry:
  %s = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %s, align 8, !dbg !63
  %h = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %h, align 8, !dbg !63
  %val = alloca i64, align 8, !dbg !63
  store i64 %2, ptr %val, align 8, !dbg !63
  %s1 = load i64, ptr %s, align 8, !dbg !63, !tbaa !5
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %kind = load i64, ptr %field, align 8, !dbg !63
  %eq = icmp eq i64 %kind, 0, !dbg !63
  %eq.i64 = zext i1 %eq to i64, !dbg !63
  %cond = trunc i64 %eq.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  %h2 = load i64, ptr %h, align 8, !dbg !65, !tbaa !5
  %val3 = load i64, ptr %val, align 8, !dbg !65, !tbaa !5
  %call = call i64 @posix_spawner_signal_worker(i64 %h2, i64 %val3), !dbg !65
  ret i64 %call, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  ret i64 0, !dbg !66
}

declare i64 @posix_spawner_signal_worker(i64, i64)

define i64 @worker_spawner_wait_for_worker(i64 %0, i64 %1) !dbg !67 {
entry:
  %s = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %s, align 8, !dbg !66
  %h = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %h, align 8, !dbg !66
  %s1 = load i64, ptr %s, align 8, !dbg !66, !tbaa !5
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  %kind = load i64, ptr %field, align 8, !dbg !66
  %eq = icmp eq i64 %kind, 0, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %cond = trunc i64 %eq.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  %h2 = load i64, ptr %h, align 8, !dbg !68, !tbaa !5
  %call = call i64 @posix_spawner_wait_for_worker(i64 %h2), !dbg !68
  ret i64 %call, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  ret i64 -1, !dbg !69
}

declare i64 @posix_spawner_wait_for_worker(i64)

define i64 @worker_spawner_signal_parent(i64 %0, i64 %1, i64 %2) !dbg !70 {
entry:
  %s = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %s, align 8, !dbg !69
  %h = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %h, align 8, !dbg !69
  %val = alloca i64, align 8, !dbg !69
  store i64 %2, ptr %val, align 8, !dbg !69
  %s1 = load i64, ptr %s, align 8, !dbg !69, !tbaa !5
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !69
  %kind = load i64, ptr %field, align 8, !dbg !69
  %eq = icmp eq i64 %kind, 0, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  %h2 = load i64, ptr %h, align 8, !dbg !71, !tbaa !5
  %val3 = load i64, ptr %val, align 8, !dbg !71, !tbaa !5
  %call = call i64 @posix_spawner_signal_parent(i64 %h2, i64 %val3), !dbg !71
  ret i64 %call, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  ret i64 0, !dbg !72
}

declare i64 @posix_spawner_signal_parent(i64, i64)

define i64 @worker_spawner_wait_for_parent(i64 %0, i64 %1) !dbg !73 {
entry:
  %s = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %s, align 8, !dbg !72
  %h = alloca i64, align 8, !dbg !72
  store i64 %1, ptr %h, align 8, !dbg !72
  %s1 = load i64, ptr %s, align 8, !dbg !72, !tbaa !5
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !72
  %kind = load i64, ptr %field, align 8, !dbg !72
  %eq = icmp eq i64 %kind, 0, !dbg !72
  %eq.i64 = zext i1 %eq to i64, !dbg !72
  %cond = trunc i64 %eq.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  %h2 = load i64, ptr %h, align 8, !dbg !74, !tbaa !5
  %call = call i64 @posix_spawner_wait_for_parent(i64 %h2), !dbg !74
  ret i64 %call, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  ret i64 -1, !dbg !75
}

declare i64 @posix_spawner_wait_for_parent(i64)

define i64 @worker_spawner_kill(i64 %0, i64 %1, i64 %2) !dbg !76 {
entry:
  %s = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %s, align 8, !dbg !75
  %h = alloca i64, align 8, !dbg !75
  store i64 %1, ptr %h, align 8, !dbg !75
  %shmem_size = alloca i64, align 8, !dbg !75
  store i64 %2, ptr %shmem_size, align 8, !dbg !75
  %s1 = load i64, ptr %s, align 8, !dbg !75, !tbaa !5
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !75
  %kind = load i64, ptr %field, align 8, !dbg !75
  %eq = icmp eq i64 %kind, 0, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  %h2 = load i64, ptr %h, align 8, !dbg !77, !tbaa !5
  %shmem_size3 = load i64, ptr %shmem_size, align 8, !dbg !77, !tbaa !5
  %call = call i64 @posix_spawner_kill(i64 %h2, i64 %shmem_size3), !dbg !77
  ret i64 %call, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %h4 = load i64, ptr %h, align 8, !dbg !78, !tbaa !5
  %s.ptr5 = inttoptr i64 %h4 to ptr, !dbg !78
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !78
  store i64 0, ptr %field6, align 8, !dbg !78
  %h7 = load i64, ptr %h, align 8, !dbg !79, !tbaa !5
  %s.ptr8 = inttoptr i64 %h7 to ptr, !dbg !79
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !79
  store i64 0, ptr %field9, align 8, !dbg !79
  %h10 = load i64, ptr %h, align 8, !dbg !80, !tbaa !5
  %s.ptr11 = inttoptr i64 %h10 to ptr, !dbg !80
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !80
  store i64 0, ptr %field12, align 8, !dbg !80
  %h13 = load i64, ptr %h, align 8, !dbg !81, !tbaa !5
  %s.ptr14 = inttoptr i64 %h13 to ptr, !dbg !81
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !81
  store i64 0, ptr %field15, align 8, !dbg !81
  %h16 = load i64, ptr %h, align 8, !dbg !82, !tbaa !5
  %s.ptr17 = inttoptr i64 %h16 to ptr, !dbg !82
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !82
  store i64 0, ptr %field18, align 8, !dbg !82
  ret i64 1, !dbg !83
}

declare i64 @posix_spawner_kill(i64, i64)

define i64 @worker_spawner_release_resources(i64 %0, i64 %1, i64 %2) !dbg !84 {
entry:
  %s = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %s, align 8, !dbg !83
  %h = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %h, align 8, !dbg !83
  %shmem_size = alloca i64, align 8, !dbg !83
  store i64 %2, ptr %shmem_size, align 8, !dbg !83
  %s1 = load i64, ptr %s, align 8, !dbg !83, !tbaa !5
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !83
  %kind = load i64, ptr %field, align 8, !dbg !83
  %eq = icmp eq i64 %kind, 0, !dbg !83
  %eq.i64 = zext i1 %eq to i64, !dbg !83
  %cond = trunc i64 %eq.i64 to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  %h2 = load i64, ptr %h, align 8, !dbg !85, !tbaa !5
  %shmem_size3 = load i64, ptr %shmem_size, align 8, !dbg !85, !tbaa !5
  %call = call i64 @posix_spawner_release_resources(i64 %h2, i64 %shmem_size3), !dbg !85
  ret i64 %call, !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %h4 = load i64, ptr %h, align 8, !dbg !86, !tbaa !5
  %s.ptr5 = inttoptr i64 %h4 to ptr, !dbg !86
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !86
  store i64 0, ptr %field6, align 8, !dbg !86
  %h7 = load i64, ptr %h, align 8, !dbg !87, !tbaa !5
  %s.ptr8 = inttoptr i64 %h7 to ptr, !dbg !87
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !87
  store i64 0, ptr %field9, align 8, !dbg !87
  %h10 = load i64, ptr %h, align 8, !dbg !88, !tbaa !5
  %s.ptr11 = inttoptr i64 %h10 to ptr, !dbg !88
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !88
  store i64 0, ptr %field12, align 8, !dbg !88
  %h13 = load i64, ptr %h, align 8, !dbg !89, !tbaa !5
  %s.ptr14 = inttoptr i64 %h13 to ptr, !dbg !89
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !89
  store i64 0, ptr %field15, align 8, !dbg !89
  %h16 = load i64, ptr %h, align 8, !dbg !90, !tbaa !5
  %s.ptr17 = inttoptr i64 %h16 to ptr, !dbg !90
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !90
  store i64 0, ptr %field18, align 8, !dbg !90
  ret i64 1, !dbg !91
}

declare i64 @posix_spawner_release_resources(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/worker_spawner.vl", directory: ".")
!2 = distinct !DISubprogram(name: "spawner_kind_code", linkageName: "spawner_kind_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 29, column: 38, scope: !2)
!10 = !DILocation(line: 28, column: 32, scope: !2)
!11 = distinct !DISubprogram(name: "spawner_kind_name", linkageName: "spawner_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 36, column: 38, scope: !11)
!13 = !DILocation(line: 35, column: 32, scope: !11)
!14 = distinct !DISubprogram(name: "worker_handle_zero", linkageName: "worker_handle_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 62, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "worker_handle_is_zero", linkageName: "worker_handle_is_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 66, column: 23, scope: !16)
!18 = !DILocation(line: 67, column: 23, scope: !16)
!19 = !DILocation(line: 68, column: 23, scope: !16)
!20 = !DILocation(line: 69, column: 23, scope: !16)
!21 = !DILocation(line: 70, column: 23, scope: !16)
!22 = !DILocation(line: 71, column: 5, scope: !16)
!23 = distinct !DISubprogram(name: "worker_handle_shmem_addr", linkageName: "worker_handle_shmem_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 78, column: 57, scope: !23)
!25 = distinct !DISubprogram(name: "worker_handle_pid", linkageName: "worker_handle_pid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 83, column: 50, scope: !25)
!27 = distinct !DISubprogram(name: "worker_handle_shmem_fd", linkageName: "worker_handle_shmem_fd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 84, column: 55, scope: !27)
!29 = distinct !DISubprogram(name: "worker_handle_parent_event_fd", linkageName: "worker_handle_parent_event_fd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 85, column: 62, scope: !29)
!31 = distinct !DISubprogram(name: "worker_handle_worker_event_fd", linkageName: "worker_handle_worker_event_fd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 86, column: 62, scope: !31)
!33 = distinct !DISubprogram(name: "spawn_error_code", linkageName: "spawn_error_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 113, column: 34, scope: !33)
!35 = !DILocation(line: 107, column: 37, scope: !33)
!36 = !DILocation(line: 108, column: 36, scope: !33)
!37 = !DILocation(line: 109, column: 36, scope: !33)
!38 = !DILocation(line: 110, column: 37, scope: !33)
!39 = !DILocation(line: 111, column: 39, scope: !33)
!40 = !DILocation(line: 112, column: 37, scope: !33)
!41 = distinct !DISubprogram(name: "spawn_error_name", linkageName: "spawn_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 125, column: 34, scope: !41)
!43 = !DILocation(line: 119, column: 37, scope: !41)
!44 = !DILocation(line: 120, column: 36, scope: !41)
!45 = !DILocation(line: 121, column: 36, scope: !41)
!46 = !DILocation(line: 122, column: 37, scope: !41)
!47 = !DILocation(line: 123, column: 39, scope: !41)
!48 = !DILocation(line: 124, column: 37, scope: !41)
!49 = distinct !DISubprogram(name: "worker_spawner_default", linkageName: "worker_spawner_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 142, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "worker_spawner_unsupported", linkageName: "worker_spawner_unsupported", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 146, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "worker_spawner_kind", linkageName: "worker_spawner_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 149, column: 53, scope: !53)
!55 = distinct !DISubprogram(name: "spawner_cfg_from_worker_config", linkageName: "spawner_cfg_from_worker_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 169, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "spawner_cfg_binary_path", linkageName: "spawner_cfg_binary_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 178, column: 57, scope: !57)
!59 = distinct !DISubprogram(name: "spawner_cfg_shmem_size_bytes", linkageName: "spawner_cfg_shmem_size_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 179, column: 59, scope: !59)
!61 = distinct !DISubprogram(name: "worker_spawner_spawn", linkageName: "worker_spawner_spawn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 191, column: 9, scope: !61)
!63 = !DILocation(line: 193, column: 5, scope: !61)
!64 = distinct !DISubprogram(name: "worker_spawner_signal_worker", linkageName: "worker_spawner_signal_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 198, column: 9, scope: !64)
!66 = !DILocation(line: 200, column: 5, scope: !64)
!67 = distinct !DISubprogram(name: "worker_spawner_wait_for_worker", linkageName: "worker_spawner_wait_for_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 205, column: 9, scope: !67)
!69 = !DILocation(line: 207, column: 5, scope: !67)
!70 = distinct !DISubprogram(name: "worker_spawner_signal_parent", linkageName: "worker_spawner_signal_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 212, column: 9, scope: !70)
!72 = !DILocation(line: 214, column: 5, scope: !70)
!73 = distinct !DISubprogram(name: "worker_spawner_wait_for_parent", linkageName: "worker_spawner_wait_for_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 219, column: 9, scope: !73)
!75 = !DILocation(line: 221, column: 5, scope: !73)
!76 = distinct !DISubprogram(name: "worker_spawner_kill", linkageName: "worker_spawner_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 226, column: 9, scope: !76)
!78 = !DILocation(line: 230, column: 13, scope: !76)
!79 = !DILocation(line: 231, column: 13, scope: !76)
!80 = !DILocation(line: 232, column: 13, scope: !76)
!81 = !DILocation(line: 233, column: 13, scope: !76)
!82 = !DILocation(line: 234, column: 13, scope: !76)
!83 = !DILocation(line: 235, column: 5, scope: !76)
!84 = distinct !DISubprogram(name: "worker_spawner_release_resources", linkageName: "worker_spawner_release_resources", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 245, column: 9, scope: !84)
!86 = !DILocation(line: 247, column: 13, scope: !84)
!87 = !DILocation(line: 248, column: 13, scope: !84)
!88 = !DILocation(line: 249, column: 13, scope: !84)
!89 = !DILocation(line: 250, column: 13, scope: !84)
!90 = !DILocation(line: 251, column: 13, scope: !84)
!91 = !DILocation(line: 252, column: 5, scope: !84)
