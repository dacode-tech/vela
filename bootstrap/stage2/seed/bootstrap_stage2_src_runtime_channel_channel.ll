; ModuleID = 'bootstrap/stage2/src/runtime/channel/channel.vl'
source_filename = "bootstrap/stage2/src/runtime/channel/channel.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%enum.RecvResult = type { i8, i64 }

@CHANNEL_UNBOUNDED_MAX = constant i64 1048576
@FIRST_CHANNEL_ID = constant i64 1
@RENDEZVOUS_CAPACITY = constant i64 0
@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Bounded\00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Unbounded\00" }>
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Rendezvous\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Open\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Closed\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Drained\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Ok\00" }>
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Full\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Closed\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Ok(\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Empty\00" }>
@.vstr.12 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Closed\00" }>
@.vstr.13 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Channel(id=\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", kind=\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", state=\00" }>
@.vstr.16 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", buffered=\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", sent=\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", recv=\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @ChannelKind.Bounded() {
entry:
  ret i64 0
}

define i64 @ChannelKind.Unbounded() {
entry:
  ret i64 1
}

define i64 @ChannelKind.Rendezvous() {
entry:
  ret i64 2
}

define i64 @ChannelState.Open() {
entry:
  ret i64 0
}

define i64 @ChannelState.Closed() {
entry:
  ret i64 1
}

define i64 @ChannelState.Drained() {
entry:
  ret i64 2
}

define i64 @SendResult.Ok() {
entry:
  ret i64 0
}

define i64 @SendResult.Full() {
entry:
  ret i64 1
}

define i64 @SendResult.Closed() {
entry:
  ret i64 2
}

define i64 @OkRecvResult.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @OkRecvResult.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @RecvResult.Ok(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.RecvResult, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.RecvResult, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.RecvResult, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

declare noalias ptr @malloc(i32)

define ptr @RecvResult.Empty() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.RecvResult, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.RecvResult, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @RecvResult.Closed() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.RecvResult, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.RecvResult, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define i64 @Channel.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @Channel.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @Channel.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @Channel.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_buffer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %buffer = load i64, ptr %f.ptr, align 8
  ret i64 %buffer
}

define i64 @Channel.__field_set_buffer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_capacity(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %capacity = load i64, ptr %f.ptr, align 8
  ret i64 %capacity
}

define i64 @Channel.__field_set_capacity(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_send_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %send_count = load i64, ptr %f.ptr, align 8
  ret i64 %send_count
}

define i64 @Channel.__field_set_send_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_recv_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %recv_count = load i64, ptr %f.ptr, align 8
  ret i64 %recv_count
}

define i64 @Channel.__field_set_recv_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_waiters_send(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %waiters_send = load i64, ptr %f.ptr, align 8
  ret i64 %waiters_send
}

define i64 @Channel.__field_set_waiters_send(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_waiters_recv(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %waiters_recv = load i64, ptr %f.ptr, align 8
  ret i64 %waiters_recv
}

define i64 @Channel.__field_set_waiters_recv(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @channel_kind_name(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define ptr @channel_state_name(i64 %0) !dbg !8 {
entry:
  %state = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %state, align 8, !dbg !5
  %state1 = load i64, ptr %state, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %state1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !9
}

define ptr @send_result_name(ptr %0) !dbg !12 {
entry:
  %result = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %result, align 8, !dbg !9
  %result1 = load i64, ptr %result, align 8, !dbg !9
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %result1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !14
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !14

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !15

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !15
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !15

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !13
}

define ptr @recv_result_name(ptr %0) !dbg !16 {
entry:
  %result = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %result, align 8, !dbg !13
  %result1 = load ptr, ptr %result, align 8, !dbg !13
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !13
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %is.null = icmp eq i64 %v.i64, 0, !dbg !13
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !13

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !13
  %tag.ptr = getelementptr inbounds nuw %enum.RecvResult, ptr %subj.ptr, i32 0, i32 0, !dbg !13
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !13
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !13
  br label %tag.done, !dbg !13

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !13
  br label %tag.done, !dbg !13

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  %ret.ptr10 = inttoptr i64 %match.val to ptr, !dbg !20
  ret ptr %ret.ptr10, !dbg !20

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr = getelementptr inbounds nuw %enum.RecvResult, ptr %subj.ptr2, i32 0, i32 1, !dbg !13
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !13
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %value = load i64, ptr %field, align 8, !dbg !21
  %value2 = alloca i64, align 8, !dbg !21
  store i64 %value, ptr %value2, align 8, !dbg !21
    #dbg_declare(ptr %value2, !18, !DIExpression(), !22)
  %istr = call ptr @__vela_i64_to_string(i64 %value), !dbg !23
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !23
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !23
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !23
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !23
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !23
  %ret.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !23
  ret ptr %ret.ptr, !dbg !23

match.next:                                       ; preds = %tag.done
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !24

match.next7:                                      ; preds = %match.next
  %match.cmp9 = icmp eq i64 %tag, 2, !dbg !24
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !24

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !20
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i1 @recv_result_is_ok(ptr %0) !dbg !25 {
entry:
  %result = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %result, align 8, !dbg !20
  %result1 = load ptr, ptr %result, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !20
  %match.res = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res, align 8, !dbg !20
  %is.null = icmp eq i64 %v.i64, 0, !dbg !20
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !20

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %tag.ptr = getelementptr inbounds nuw %enum.RecvResult, ptr %subj.ptr, i32 0, i32 0, !dbg !20
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !20
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !20
  br label %tag.done, !dbg !20

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !20
  br label %tag.done, !dbg !20

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !20
  %match.cmp = icmp eq i64 %tag, 0, !dbg !20
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !20

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !26
  %r.i1 = trunc i64 %match.val to i1, !dbg !26
  ret i1 %r.i1, !dbg !26

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr = getelementptr inbounds nuw %enum.RecvResult, ptr %subj.ptr2, i32 0, i32 1, !dbg !20
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !20
  ret i1 true, !dbg !27

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !27
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !27

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !28

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !28
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !28

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !26
}

define i64 @recv_result_value(ptr %0) !dbg !29 {
entry:
  %result = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %result, align 8, !dbg !26
  %result1 = load ptr, ptr %result, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !26
  %match.res = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res, align 8, !dbg !26
  %is.null = icmp eq i64 %v.i64, 0, !dbg !26
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !26

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %tag.ptr = getelementptr inbounds nuw %enum.RecvResult, ptr %subj.ptr, i32 0, i32 0, !dbg !26
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !26
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !26
  br label %tag.done, !dbg !26

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !26
  br label %tag.done, !dbg !26

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !26
  %match.cmp = icmp eq i64 %tag, 0, !dbg !26
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !26

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !30
  ret i64 %match.val, !dbg !30

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %pay.ptr = getelementptr inbounds nuw %enum.RecvResult, ptr %subj.ptr2, i32 0, i32 1, !dbg !26
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !26
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %value = load i64, ptr %field, align 8, !dbg !31
  ret i64 %value, !dbg !31

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !31
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !31

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !32

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !32
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !32

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !30
}

define ptr @new_bounded_channel(i64 %0, i64 %1) !dbg !33 {
entry:
  %id = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %id, align 8, !dbg !30
  %capacity = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %capacity, align 8, !dbg !30
  %actual_cap = alloca i64, align 8, !dbg !36
  %capacity1 = load i64, ptr %capacity, align 8, !dbg !36
  store i64 %capacity1, ptr %actual_cap, align 8, !dbg !36
    #dbg_declare(ptr %actual_cap, !35, !DIExpression(), !37)
  %actual_cap2 = load i64, ptr %actual_cap, align 8, !dbg !36
  %eq = icmp eq i64 %actual_cap2, 0, !dbg !36
  %eq.i64 = zext i1 %eq to i64, !dbg !36
  %cond = trunc i64 %eq.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  store i64 1, ptr %actual_cap, align 8, !dbg !38
  br label %merge, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !38
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %id3 = load i64, ptr %id, align 8, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 %id3, ptr %field, align 8, !dbg !39
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 0, ptr %field4, align 8, !dbg !39
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !39
  store i64 0, ptr %field5, align 8, !dbg !39
  %call = call i64 @List.new(), !dbg !39
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !39
  store i64 %call, ptr %field6, align 8, !dbg !39
  %actual_cap7 = load i64, ptr %actual_cap, align 8, !dbg !39
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !39
  store i64 %actual_cap7, ptr %field8, align 8, !dbg !39
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !39
  store i64 0, ptr %field9, align 8, !dbg !39
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !39
  store i64 0, ptr %field10, align 8, !dbg !39
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !39
  store i64 0, ptr %field11, align 8, !dbg !39
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !39
  store i64 0, ptr %field12, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !39
  ret ptr %ret.ptr, !dbg !39
}

declare i64 @List.new()

define ptr @new_unbounded_channel(i64 %0) !dbg !40 {
entry:
  %id = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %id, align 8, !dbg !39
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %id1 = load i64, ptr %id, align 8, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %id1, ptr %field, align 8, !dbg !41
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 1, ptr %field2, align 8, !dbg !41
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 0, ptr %field3, align 8, !dbg !41
  %call = call i64 @List.new(), !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 %call, ptr %field4, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 1048576, ptr %field5, align 8, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 0, ptr %field6, align 8, !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !41
  store i64 0, ptr %field7, align 8, !dbg !41
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !41
  store i64 0, ptr %field8, align 8, !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !41
  store i64 0, ptr %field9, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41
}

define ptr @new_rendezvous_channel(i64 %0) !dbg !42 {
entry:
  %id = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %id, align 8, !dbg !41
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %id1 = load i64, ptr %id, align 8, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %id1, ptr %field, align 8, !dbg !43
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 2, ptr %field2, align 8, !dbg !43
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 0, ptr %field3, align 8, !dbg !43
  %call = call i64 @List.new(), !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 %call, ptr %field4, align 8, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !43
  store i64 0, ptr %field5, align 8, !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !43
  store i64 0, ptr %field6, align 8, !dbg !43
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !43
  store i64 0, ptr %field7, align 8, !dbg !43
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !43
  store i64 0, ptr %field8, align 8, !dbg !43
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !43
  store i64 0, ptr %field9, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

define i64 @channel_buffer_dequeue(ptr %0) !dbg !44 {
entry:
  %ch = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %ch, align 8, !dbg !43
  %ch1 = load ptr, ptr %ch, align 8, !dbg !50
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !50
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !50
  %buffer = load i64, ptr %field, align 8, !dbg !50
  %call = call i64 @List.len(i64 %buffer), !dbg !50
  %len = alloca i64, align 8, !dbg !50
  store i64 %call, ptr %len, align 8, !dbg !50
    #dbg_declare(ptr %len, !46, !DIExpression(), !51)
  %eq = icmp eq i64 %call, 0, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %cond = trunc i64 %eq.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret i64 0, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %ch2 = load ptr, ptr %ch, align 8, !dbg !53
  %v.i643 = ptrtoint ptr %ch2 to i64, !dbg !53
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !53
  %buffer6 = load i64, ptr %field5, align 8, !dbg !53
  %idx = call i64 @List.__index(i64 %buffer6, i64 0), !dbg !53
  %result = alloca i64, align 8, !dbg !53
  store i64 %idx, ptr %result, align 8, !dbg !53
    #dbg_declare(ptr %result, !47, !DIExpression(), !54)
  %new_buffer = alloca i64, align 8, !dbg !55
  %call7 = call i64 @List.new(), !dbg !55
  store i64 %call7, ptr %new_buffer, align 8, !dbg !55
    #dbg_declare(ptr %new_buffer, !48, !DIExpression(), !56)
  %i = alloca i64, align 8, !dbg !57
  store i64 1, ptr %i, align 8, !dbg !57
    #dbg_declare(ptr %i, !49, !DIExpression(), !58)
  br label %while.cond, !dbg !59

while.cond:                                       ; preds = %while.body, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !59
  %lt = icmp slt i64 %i8, %call, !dbg !59
  %lt.i64 = zext i1 %lt to i64, !dbg !59
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !59
  br i1 %cond9, label %while.body, label %while.end, !dbg !59

while.body:                                       ; preds = %while.cond
  %new_buffer10 = load i64, ptr %new_buffer, align 8, !dbg !59
  %ch11 = load ptr, ptr %ch, align 8, !dbg !59
  %v.i6412 = ptrtoint ptr %ch11 to i64, !dbg !59
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !59
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !59
  %buffer15 = load i64, ptr %field14, align 8, !dbg !59
  %i16 = load i64, ptr %i, align 8, !dbg !59
  %idx17 = call i64 @List.__index(i64 %buffer15, i64 %i16), !dbg !59
  %call18 = call i64 @List.push(i64 %new_buffer10, i64 %idx17), !dbg !59
  %i19 = load i64, ptr %i, align 8, !dbg !60
  %add = add i64 %i19, 1, !dbg !60
  store i64 %add, ptr %i, align 8, !dbg !60
  br label %while.cond, !dbg !60

while.end:                                        ; preds = %while.cond
  %new_buffer20 = load i64, ptr %new_buffer, align 8, !dbg !61
  %ch21 = load ptr, ptr %ch, align 8, !dbg !61
  %v.i6422 = ptrtoint ptr %ch21 to i64, !dbg !61
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !61
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !61
  store i64 %new_buffer20, ptr %field24, align 8, !dbg !61
  ret i64 %idx, !dbg !62
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @channel_len(ptr %0) !dbg !63 {
entry:
  %ch = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %ch, align 8, !dbg !62
  %ch1 = load ptr, ptr %ch, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !64
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !64
  %send_count = load i64, ptr %field, align 8, !dbg !64
  %ch2 = load ptr, ptr %ch, align 8, !dbg !64
  %v.i643 = ptrtoint ptr %ch2 to i64, !dbg !64
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !64
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !64
  %recv_count = load i64, ptr %field5, align 8, !dbg !64
  %sub = sub i64 %send_count, %recv_count, !dbg !64
  ret i64 %sub, !dbg !64
}

define i64 @channel_capacity(ptr %0) !dbg !65 {
entry:
  %ch = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %ch, align 8, !dbg !64
  %ch1 = load ptr, ptr %ch, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !66
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !66
  %capacity = load i64, ptr %field, align 8, !dbg !66
  ret i64 %capacity, !dbg !66
}

define i64 @channel_send_count(ptr %0) !dbg !67 {
entry:
  %ch = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %ch, align 8, !dbg !66
  %ch1 = load ptr, ptr %ch, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !68
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !68
  %send_count = load i64, ptr %field, align 8, !dbg !68
  ret i64 %send_count, !dbg !68
}

define i64 @channel_recv_count(ptr %0) !dbg !69 {
entry:
  %ch = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %ch, align 8, !dbg !68
  %ch1 = load ptr, ptr %ch, align 8, !dbg !70
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !70
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !70
  %recv_count = load i64, ptr %field, align 8, !dbg !70
  ret i64 %recv_count, !dbg !70
}

define i1 @channel_is_empty(ptr %0) !dbg !71 {
entry:
  %ch = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %ch, align 8, !dbg !70
  %ch1 = load ptr, ptr %ch, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !72
  %buffer = load i64, ptr %field, align 8, !dbg !72
  %call = call i64 @List.len(i64 %buffer), !dbg !72
  %eq = icmp eq i64 %call, 0, !dbg !72
  %eq.i64 = zext i1 %eq to i64, !dbg !72
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !72
  ret i1 %r.i1, !dbg !72
}

define i1 @channel_is_full(ptr %0) !dbg !73 {
entry:
  %ch = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %ch, align 8, !dbg !72
  %ch1 = load ptr, ptr %ch, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !72
  %kind = load i64, ptr %field, align 8, !dbg !72
  %match.res = alloca i64, align 8, !dbg !72
  store i64 0, ptr %match.res, align 8, !dbg !72
  %tag = and i64 %kind, 255, !dbg !72
  %match.cmp = icmp eq i64 %tag, 1, !dbg !72
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !72

match.end:                                        ; preds = %match.arm2
  %match.val = load i64, ptr %match.res, align 8, !dbg !76
  %ch3 = load ptr, ptr %ch, align 8, !dbg !77
  %v.i644 = ptrtoint ptr %ch3 to i64, !dbg !77
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !77
  %call = call i64 @channel_len(ptr %a.ptr), !dbg !77
  %current = alloca i64, align 8, !dbg !77
  store i64 %call, ptr %current, align 8, !dbg !77
    #dbg_declare(ptr %current, !75, !DIExpression(), !78)
  %ch5 = load ptr, ptr %ch, align 8, !dbg !79
  %v.i646 = ptrtoint ptr %ch5 to i64, !dbg !79
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !79
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !79
  %capacity = load i64, ptr %field8, align 8, !dbg !79
  %ge = icmp sge i64 %call, %capacity, !dbg !79
  %ge.i64 = zext i1 %ge to i64, !dbg !79
  %r.i1 = trunc i64 %ge.i64 to i1, !dbg !79
  ret i1 %r.i1, !dbg !79

match.arm:                                        ; preds = %entry
  ret i1 false, !dbg !76

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !76

match.arm2:                                       ; preds = %match.next
  br label %match.end, !dbg !76
}

define i1 @channel_is_closed(ptr %0) !dbg !80 {
entry:
  %ch = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %ch, align 8, !dbg !79
  %ch1 = load ptr, ptr %ch, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !79
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %state = load i64, ptr %field, align 8, !dbg !79
  %match.res = alloca i64, align 8, !dbg !79
  store i64 0, ptr %match.res, align 8, !dbg !79
  %tag = and i64 %state, 255, !dbg !79
  %match.cmp = icmp eq i64 %tag, 0, !dbg !79
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !79

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !81
  %r.i1 = trunc i64 %match.val to i1, !dbg !81
  ret i1 %r.i1, !dbg !81

match.arm:                                        ; preds = %entry
  ret i1 false, !dbg !82

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !82
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !82

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !83

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !83
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !83

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !81
}

define i1 @channel_is_drained(ptr %0) !dbg !84 {
entry:
  %ch = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %ch, align 8, !dbg !81
  %ch1 = load ptr, ptr %ch, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !81
  %state = load i64, ptr %field, align 8, !dbg !81
  %match.res = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res, align 8, !dbg !81
  %tag = and i64 %state, 255, !dbg !81
  %match.cmp = icmp eq i64 %tag, 2, !dbg !81
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !81

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !85
  %r.i1 = trunc i64 %match.val to i1, !dbg !85
  ret i1 %r.i1, !dbg !85

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !86

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !86

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !85
}

define ptr @channel_summary(ptr %0) !dbg !87 {
entry:
  %ch = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %ch, align 8, !dbg !85
  %ch1 = load ptr, ptr %ch, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !92
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !92
  %kind = load i64, ptr %field, align 8, !dbg !92
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !92
  %call = call ptr @channel_kind_name(ptr %a.ptr), !dbg !92
  %r.nat = ptrtoint ptr %call to i64, !dbg !92
  %kname = alloca i64, align 8, !dbg !92
  store i64 %r.nat, ptr %kname, align 8, !dbg !92
    #dbg_declare(ptr %kname, !89, !DIExpression(), !93)
  %ch2 = load ptr, ptr %ch, align 8, !dbg !94
  %v.i643 = ptrtoint ptr %ch2 to i64, !dbg !94
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !94
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !94
  %state = load i64, ptr %field5, align 8, !dbg !94
  %a.ptr6 = inttoptr i64 %state to ptr, !dbg !94
  %call7 = call ptr @channel_state_name(ptr %a.ptr6), !dbg !94
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !94
  %sname = alloca i64, align 8, !dbg !94
  store i64 %r.nat8, ptr %sname, align 8, !dbg !94
    #dbg_declare(ptr %sname, !90, !DIExpression(), !95)
  %ch9 = load ptr, ptr %ch, align 8, !dbg !96
  %v.i6410 = ptrtoint ptr %ch9 to i64, !dbg !96
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !96
  %call12 = call i64 @channel_len(ptr %a.ptr11), !dbg !96
  %buffered = alloca i64, align 8, !dbg !96
  store i64 %call12, ptr %buffered, align 8, !dbg !96
    #dbg_declare(ptr %buffered, !91, !DIExpression(), !97)
  %ch13 = load ptr, ptr %ch, align 8, !dbg !98
  %field14 = call i64 @Channel.__field_get_id(ptr %ch13), !dbg !98
  %istr = call ptr @__vela_i64_to_string(i64 %field14), !dbg !98
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !98
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !98
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !98
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !98
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !98
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 %r.nat), !dbg !98
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !98
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !98
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !98
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %r.nat8), !dbg !98
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !98
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !98
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !98
  %istr25 = call ptr @__vela_i64_to_string(i64 %call12), !dbg !98
  %istr.i6426 = ptrtoint ptr %istr25 to i64, !dbg !98
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 %istr.i6426), !dbg !98
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !98
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !98
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !98
  %ch31 = load ptr, ptr %ch, align 8, !dbg !98
  %field32 = call i64 @Channel.__field_get_capacity(ptr %ch31), !dbg !98
  %istr33 = call ptr @__vela_i64_to_string(i64 %field32), !dbg !98
  %istr.i6434 = ptrtoint ptr %istr33 to i64, !dbg !98
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 %istr.i6434), !dbg !98
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !98
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !98
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !98
  %ch39 = load ptr, ptr %ch, align 8, !dbg !98
  %field40 = call i64 @Channel.__field_get_send_count(ptr %ch39), !dbg !98
  %istr41 = call ptr @__vela_i64_to_string(i64 %field40), !dbg !98
  %istr.i6442 = ptrtoint ptr %istr41 to i64, !dbg !98
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 %istr.i6442), !dbg !98
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !98
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !98
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !98
  %ch47 = load ptr, ptr %ch, align 8, !dbg !98
  %field48 = call i64 @Channel.__field_get_recv_count(ptr %ch47), !dbg !98
  %istr49 = call ptr @__vela_i64_to_string(i64 %field48), !dbg !98
  %istr.i6450 = ptrtoint ptr %istr49 to i64, !dbg !98
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 %istr.i6450), !dbg !98
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !98
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !98
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !98
  %ret.ptr = inttoptr i64 %concat.i6454 to ptr, !dbg !98
  ret ptr %ret.ptr, !dbg !98
}

define i64 @channel_try_send(ptr %0, i64 %1) !dbg !99 {
entry:
  %ch = alloca ptr, align 8, !dbg !98
  store ptr %0, ptr %ch, align 8, !dbg !98
  %value = alloca i64, align 8, !dbg !98
  store i64 %1, ptr %value, align 8, !dbg !98
  %ch1 = load ptr, ptr %ch, align 8, !dbg !98
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !98
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !98
  %call = call i1 @channel_is_closed(ptr %a.ptr), !dbg !98
  %p.nat = zext i1 %call to i64, !dbg !98
  %cond = trunc i64 %p.nat to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

then:                                             ; preds = %entry
  ret i64 2, !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  %ch2 = load ptr, ptr %ch, align 8, !dbg !100
  %v.i643 = ptrtoint ptr %ch2 to i64, !dbg !100
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !100
  %kind = load i64, ptr %field, align 8, !dbg !100
  %match.res = alloca i64, align 8, !dbg !100
  store i64 0, ptr %match.res, align 8, !dbg !100
  %tag = and i64 %kind, 255, !dbg !100
  %match.cmp = icmp eq i64 %tag, 2, !dbg !100
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !100

match.end:                                        ; preds = %match.arm4
  %match.val = load i64, ptr %match.res, align 8, !dbg !101
  %ch5 = load ptr, ptr %ch, align 8, !dbg !101
  %v.i646 = ptrtoint ptr %ch5 to i64, !dbg !101
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !101
  %call8 = call i1 @channel_is_full(ptr %a.ptr7), !dbg !101
  %p.nat9 = zext i1 %call8 to i64, !dbg !101
  %cond10 = trunc i64 %p.nat9 to i1, !dbg !101
  br i1 %cond10, label %then11, label %else12, !dbg !101

match.arm:                                        ; preds = %merge
  ret i64 1, !dbg !101

match.next:                                       ; preds = %merge
  br label %match.arm4, !dbg !101

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !101

then11:                                           ; preds = %match.end
  ret i64 1, !dbg !102

else12:                                           ; preds = %match.end
  br label %merge13, !dbg !102

merge13:                                          ; preds = %else12
  %ch14 = load ptr, ptr %ch, align 8, !dbg !102
  %v.i6415 = ptrtoint ptr %ch14 to i64, !dbg !102
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !102
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !102
  %buffer = load i64, ptr %field17, align 8, !dbg !102
  %value18 = load i64, ptr %value, align 8, !dbg !102
  %call19 = call i64 @List.push(i64 %buffer, i64 %value18), !dbg !102
  %ch20 = load ptr, ptr %ch, align 8, !dbg !103
  %v.i6421 = ptrtoint ptr %ch20 to i64, !dbg !103
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !103
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 5, !dbg !103
  %send_count = load i64, ptr %field23, align 8, !dbg !103
  %add = add i64 %send_count, 1, !dbg !103
  %ch24 = load ptr, ptr %ch, align 8, !dbg !103
  %v.i6425 = ptrtoint ptr %ch24 to i64, !dbg !103
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !103
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 5, !dbg !103
  store i64 %add, ptr %field27, align 8, !dbg !103
  ret i64 0, !dbg !104
}

define ptr @channel_try_recv(ptr %0) !dbg !105 {
entry:
  %ch = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %ch, align 8, !dbg !104
  %ch1 = load ptr, ptr %ch, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !104
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !104
  %buffer = load i64, ptr %field, align 8, !dbg !104
  %call = call i64 @List.len(i64 %buffer), !dbg !104
  %gt = icmp sgt i64 %call, 0, !dbg !104
  %gt.i64 = zext i1 %gt to i64, !dbg !104
  %cond = trunc i64 %gt.i64 to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  %ch2 = load ptr, ptr %ch, align 8, !dbg !108
  %v.i643 = ptrtoint ptr %ch2 to i64, !dbg !108
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !108
  %call4 = call i64 @channel_buffer_dequeue(ptr %a.ptr), !dbg !108
  %value = alloca i64, align 8, !dbg !108
  store i64 %call4, ptr %value, align 8, !dbg !108
    #dbg_declare(ptr %value, !107, !DIExpression(), !109)
  %ch5 = load ptr, ptr %ch, align 8, !dbg !110
  %v.i646 = ptrtoint ptr %ch5 to i64, !dbg !110
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !110
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 6, !dbg !110
  %recv_count = load i64, ptr %field8, align 8, !dbg !110
  %add = add i64 %recv_count, 1, !dbg !110
  %ch9 = load ptr, ptr %ch, align 8, !dbg !110
  %v.i6410 = ptrtoint ptr %ch9 to i64, !dbg !110
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !110
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 6, !dbg !110
  store i64 %add, ptr %field12, align 8, !dbg !110
  %ch13 = load ptr, ptr %ch, align 8, !dbg !110
  %v.i6414 = ptrtoint ptr %ch13 to i64, !dbg !110
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !110
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !110
  %state = load i64, ptr %field16, align 8, !dbg !110
  %match.res = alloca i64, align 8, !dbg !110
  store i64 0, ptr %match.res, align 8, !dbg !110
  %tag = and i64 %state, 255, !dbg !110
  %match.cmp = icmp eq i64 %tag, 1, !dbg !110
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %ch33 = load ptr, ptr %ch, align 8, !dbg !111
  %v.i6434 = ptrtoint ptr %ch33 to i64, !dbg !111
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !111
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !111
  %state37 = load i64, ptr %field36, align 8, !dbg !111
  %match.res38 = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res38, align 8, !dbg !111
  %tag39 = and i64 %state37, 255, !dbg !111
  %match.cmp42 = icmp eq i64 %tag39, 1, !dbg !111
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !111

match.end:                                        ; preds = %match.arm31, %merge26
  %match.val = load i64, ptr %match.res, align 8, !dbg !112
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !111
  %field32 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !111
  store i64 %call4, ptr %field32, align 8, !dbg !111
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !111
  %enum.ptr = call ptr @RecvResult.Ok(i64 %struct.i64), !dbg !111
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !111
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !111
  ret ptr %ret.ptr, !dbg !111

match.arm:                                        ; preds = %then
  %ch17 = load ptr, ptr %ch, align 8, !dbg !110
  %v.i6418 = ptrtoint ptr %ch17 to i64, !dbg !110
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !110
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !110
  %buffer21 = load i64, ptr %field20, align 8, !dbg !110
  %call22 = call i64 @List.len(i64 %buffer21), !dbg !110
  %eq = icmp eq i64 %call22, 0, !dbg !110
  %eq.i64 = zext i1 %eq to i64, !dbg !110
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !110
  br i1 %cond23, label %then24, label %else25, !dbg !110

match.next:                                       ; preds = %then
  br label %match.arm31, !dbg !112

then24:                                           ; preds = %match.arm
  %ch27 = load ptr, ptr %ch, align 8, !dbg !112
  %v.i6428 = ptrtoint ptr %ch27 to i64, !dbg !112
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !112
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !112
  store i64 2, ptr %field30, align 8, !dbg !112
  br label %merge26, !dbg !112

else25:                                           ; preds = %match.arm
  br label %merge26, !dbg !112

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ 2, %then24 ], [ 0, %else25 ], !dbg !112
  store i64 %ifval, ptr %match.res, align 8, !dbg !112
  br label %match.end, !dbg !112

match.arm31:                                      ; preds = %match.next
  br label %match.end, !dbg !112

match.end40:                                      ; preds = %match.arm57
  %match.val58 = load i64, ptr %match.res38, align 8, !dbg !113
  %enum.ptr59 = call ptr @RecvResult.Empty(), !dbg !114
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !114
  %ret.ptr61 = inttoptr i64 %enum.i6460 to ptr, !dbg !114
  ret ptr %ret.ptr61, !dbg !114

match.arm41:                                      ; preds = %merge
  %ch44 = load ptr, ptr %ch, align 8, !dbg !115
  %v.i6445 = ptrtoint ptr %ch44 to i64, !dbg !115
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !115
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !115
  store i64 2, ptr %field47, align 8, !dbg !115
  %enum.ptr48 = call ptr @RecvResult.Closed(), !dbg !116
  %enum.i6449 = ptrtoint ptr %enum.ptr48 to i64, !dbg !116
  %ret.ptr50 = inttoptr i64 %enum.i6449 to ptr, !dbg !116
  ret ptr %ret.ptr50, !dbg !116

match.next43:                                     ; preds = %merge
  %match.cmp52 = icmp eq i64 %tag39, 2, !dbg !116
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !116

match.arm51:                                      ; preds = %match.next43
  %enum.ptr54 = call ptr @RecvResult.Closed(), !dbg !113
  %enum.i6455 = ptrtoint ptr %enum.ptr54 to i64, !dbg !113
  %ret.ptr56 = inttoptr i64 %enum.i6455 to ptr, !dbg !113
  ret ptr %ret.ptr56, !dbg !113

match.next53:                                     ; preds = %match.next43
  br label %match.arm57, !dbg !113

match.arm57:                                      ; preds = %match.next53
  br label %match.end40, !dbg !113
}

define void @channel_close(ptr %0) !dbg !117 {
entry:
  %ch = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %ch, align 8, !dbg !114
  %ch1 = load ptr, ptr %ch, align 8, !dbg !114
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !114
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !114
  %state = load i64, ptr %field, align 8, !dbg !114
  %match.res = alloca i64, align 8, !dbg !114
  store i64 0, ptr %match.res, align 8, !dbg !114
  %tag = and i64 %state, 255, !dbg !114
  %match.cmp = icmp eq i64 %tag, 0, !dbg !114
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !114

match.end:                                        ; preds = %match.arm14, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !118
  ret void, !dbg !118

match.arm:                                        ; preds = %entry
  %ch2 = load ptr, ptr %ch, align 8, !dbg !114
  %v.i643 = ptrtoint ptr %ch2 to i64, !dbg !114
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !114
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !114
  %buffer = load i64, ptr %field5, align 8, !dbg !114
  %call = call i64 @List.len(i64 %buffer), !dbg !114
  %eq = icmp eq i64 %call, 0, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %cond = trunc i64 %eq.i64 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

match.next:                                       ; preds = %entry
  br label %match.arm14, !dbg !118

then:                                             ; preds = %match.arm
  %ch6 = load ptr, ptr %ch, align 8, !dbg !119
  %v.i647 = ptrtoint ptr %ch6 to i64, !dbg !119
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !119
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !119
  store i64 2, ptr %field9, align 8, !dbg !119
  br label %merge, !dbg !119

else:                                             ; preds = %match.arm
  %ch10 = load ptr, ptr %ch, align 8, !dbg !118
  %v.i6411 = ptrtoint ptr %ch10 to i64, !dbg !118
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !118
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !118
  store i64 1, ptr %field13, align 8, !dbg !118
  br label %merge, !dbg !118

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 2, %then ], [ 1, %else ], !dbg !118
  store i64 %ifval, ptr %match.res, align 8, !dbg !118
  br label %match.end, !dbg !118

match.arm14:                                      ; preds = %match.next
  br label %match.end, !dbg !118
}

define i64 @channel_send(ptr %0, i64 %1) !dbg !120 {
entry:
  %ch = alloca ptr, align 8, !dbg !118
  store ptr %0, ptr %ch, align 8, !dbg !118
  %value = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %value, align 8, !dbg !118
  %ch1 = load ptr, ptr %ch, align 8, !dbg !121
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !121
  %value2 = load i64, ptr %value, align 8, !dbg !121
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !121
  %call = call i64 @channel_try_send(ptr %a.ptr, i64 %value2), !dbg !121
  ret i64 %call, !dbg !121
}

define ptr @channel_recv(ptr %0) !dbg !122 {
entry:
  %ch = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %ch, align 8, !dbg !121
  %ch1 = load ptr, ptr %ch, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %ch1 to i64, !dbg !123
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %call = call ptr @channel_try_recv(ptr %a.ptr), !dbg !123
  %r.nat = ptrtoint ptr %call to i64, !dbg !123
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !123
  ret ptr %ret.ptr, !dbg !123
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/channel/channel.vl", directory: ".")
!2 = distinct !DISubprogram(name: "channel_kind_name", linkageName: "channel_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 105, column: 37, scope: !2)
!6 = !DILocation(line: 103, column: 34, scope: !2)
!7 = !DILocation(line: 104, column: 36, scope: !2)
!8 = distinct !DISubprogram(name: "channel_state_name", linkageName: "channel_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 114, column: 35, scope: !8)
!10 = !DILocation(line: 112, column: 32, scope: !8)
!11 = !DILocation(line: 113, column: 34, scope: !8)
!12 = distinct !DISubprogram(name: "send_result_name", linkageName: "send_result_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 123, column: 32, scope: !12)
!14 = !DILocation(line: 121, column: 28, scope: !12)
!15 = !DILocation(line: 122, column: 30, scope: !12)
!16 = distinct !DISubprogram(name: "recv_result_name", linkageName: "recv_result_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "value", scope: !16, file: !1, line: 131, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocation(line: 135, column: 32, scope: !16)
!21 = !DILocation(line: 131, column: 13, scope: !16)
!22 = !DILocation(line: 131, scope: !16)
!23 = !DILocation(line: 132, column: 13, scope: !16)
!24 = !DILocation(line: 134, column: 31, scope: !16)
!25 = distinct !DISubprogram(name: "recv_result_is_ok", linkageName: "recv_result_is_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 144, column: 32, scope: !25)
!27 = !DILocation(line: 142, column: 31, scope: !25)
!28 = !DILocation(line: 143, column: 31, scope: !25)
!29 = distinct !DISubprogram(name: "recv_result_value", linkageName: "recv_result_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 154, column: 32, scope: !29)
!31 = !DILocation(line: 152, column: 31, scope: !29)
!32 = !DILocation(line: 153, column: 31, scope: !29)
!33 = distinct !DISubprogram(name: "new_bounded_channel", linkageName: "new_bounded_channel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "actual_cap", scope: !33, file: !1, line: 165, type: !19)
!36 = !DILocation(line: 165, column: 5, scope: !33)
!37 = !DILocation(line: 165, scope: !33)
!38 = !DILocation(line: 167, column: 20, scope: !33)
!39 = !DILocation(line: 169, column: 5, scope: !33)
!40 = distinct !DISubprogram(name: "new_unbounded_channel", linkageName: "new_unbounded_channel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 185, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "new_rendezvous_channel", linkageName: "new_rendezvous_channel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 202, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "channel_buffer_dequeue", linkageName: "channel_buffer_dequeue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47, !48, !49}
!46 = !DILocalVariable(name: "len", scope: !44, file: !1, line: 223, type: !19)
!47 = !DILocalVariable(name: "result", scope: !44, file: !1, line: 227, type: !19)
!48 = !DILocalVariable(name: "new_buffer", scope: !44, file: !1, line: 228, type: !19)
!49 = !DILocalVariable(name: "i", scope: !44, file: !1, line: 229, type: !19)
!50 = !DILocation(line: 223, column: 5, scope: !44)
!51 = !DILocation(line: 223, scope: !44)
!52 = !DILocation(line: 225, column: 9, scope: !44)
!53 = !DILocation(line: 227, column: 5, scope: !44)
!54 = !DILocation(line: 227, scope: !44)
!55 = !DILocation(line: 228, column: 5, scope: !44)
!56 = !DILocation(line: 228, scope: !44)
!57 = !DILocation(line: 229, column: 5, scope: !44)
!58 = !DILocation(line: 229, scope: !44)
!59 = !DILocation(line: 230, column: 5, scope: !44)
!60 = !DILocation(line: 232, column: 11, scope: !44)
!61 = !DILocation(line: 234, column: 15, scope: !44)
!62 = !DILocation(line: 235, column: 5, scope: !44)
!63 = distinct !DISubprogram(name: "channel_len", linkageName: "channel_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 245, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "channel_capacity", linkageName: "channel_capacity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 250, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "channel_send_count", linkageName: "channel_send_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 255, column: 5, scope: !67)
!69 = distinct !DISubprogram(name: "channel_recv_count", linkageName: "channel_recv_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 260, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "channel_is_empty", linkageName: "channel_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 265, column: 5, scope: !71)
!73 = distinct !DISubprogram(name: "channel_is_full", linkageName: "channel_is_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75}
!75 = !DILocalVariable(name: "current", scope: !73, file: !1, line: 276, type: !19)
!76 = !DILocation(line: 273, column: 36, scope: !73)
!77 = !DILocation(line: 276, column: 5, scope: !73)
!78 = !DILocation(line: 276, scope: !73)
!79 = !DILocation(line: 277, column: 5, scope: !73)
!80 = distinct !DISubprogram(name: "channel_is_closed", linkageName: "channel_is_closed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 285, column: 35, scope: !80)
!82 = !DILocation(line: 283, column: 32, scope: !80)
!83 = !DILocation(line: 284, column: 34, scope: !80)
!84 = distinct !DISubprogram(name: "channel_is_drained", linkageName: "channel_is_drained", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 293, column: 16, scope: !84)
!86 = !DILocation(line: 292, column: 35, scope: !84)
!87 = distinct !DISubprogram(name: "channel_summary", linkageName: "channel_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91}
!89 = !DILocalVariable(name: "kname", scope: !87, file: !1, line: 299, type: !19)
!90 = !DILocalVariable(name: "sname", scope: !87, file: !1, line: 300, type: !19)
!91 = !DILocalVariable(name: "buffered", scope: !87, file: !1, line: 301, type: !19)
!92 = !DILocation(line: 299, column: 5, scope: !87)
!93 = !DILocation(line: 299, scope: !87)
!94 = !DILocation(line: 300, column: 5, scope: !87)
!95 = !DILocation(line: 300, scope: !87)
!96 = !DILocation(line: 301, column: 5, scope: !87)
!97 = !DILocation(line: 301, scope: !87)
!98 = !DILocation(line: 302, column: 5, scope: !87)
!99 = distinct !DISubprogram(name: "channel_try_send", linkageName: "channel_try_send", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!100 = !DILocation(line: 315, column: 9, scope: !99)
!101 = !DILocation(line: 322, column: 13, scope: !99)
!102 = !DILocation(line: 328, column: 9, scope: !99)
!103 = !DILocation(line: 332, column: 19, scope: !99)
!104 = !DILocation(line: 333, column: 5, scope: !99)
!105 = distinct !DISubprogram(name: "channel_try_recv", linkageName: "channel_try_recv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107}
!107 = !DILocalVariable(name: "value", scope: !105, file: !1, line: 346, type: !19)
!108 = !DILocation(line: 346, column: 9, scope: !105)
!109 = !DILocation(line: 346, scope: !105)
!110 = !DILocation(line: 347, column: 23, scope: !105)
!111 = !DILocation(line: 357, column: 9, scope: !105)
!112 = !DILocation(line: 352, column: 30, scope: !105)
!113 = !DILocation(line: 366, column: 13, scope: !105)
!114 = !DILocation(line: 371, column: 5, scope: !105)
!115 = !DILocation(line: 362, column: 22, scope: !105)
!116 = !DILocation(line: 363, column: 13, scope: !105)
!117 = distinct !DISubprogram(name: "channel_close", linkageName: "channel_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!118 = !DILocation(line: 387, column: 26, scope: !117)
!119 = !DILocation(line: 385, column: 26, scope: !117)
!120 = distinct !DISubprogram(name: "channel_send", linkageName: "channel_send", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 403, column: 5, scope: !120)
!122 = distinct !DISubprogram(name: "channel_recv", linkageName: "channel_recv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 411, column: 5, scope: !122)
