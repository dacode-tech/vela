; ModuleID = 'bootstrap/stage2/src/runtime/channel/channel.vl'
source_filename = "bootstrap/stage2/src/runtime/channel/channel.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

define i64 @OkRecvResult.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @OkRecvResult.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RecvResult.Ok() {
entry:
  ret i64 0
}

define i64 @RecvResult.Empty() {
entry:
  ret i64 1
}

define i64 @RecvResult.Closed() {
entry:
  ret i64 2
}

define i64 @Channel.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @Channel.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @Channel.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @Channel.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_buffer(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %buffer = load i64, ptr %f.ptr, align 8
  ret i64 %buffer
}

define i64 @Channel.__field_set_buffer(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_capacity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %capacity = load i64, ptr %f.ptr, align 8
  ret i64 %capacity
}

define i64 @Channel.__field_set_capacity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_send_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %send_count = load i64, ptr %f.ptr, align 8
  ret i64 %send_count
}

define i64 @Channel.__field_set_send_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_recv_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %recv_count = load i64, ptr %f.ptr, align 8
  ret i64 %recv_count
}

define i64 @Channel.__field_set_recv_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_waiters_send(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %waiters_send = load i64, ptr %f.ptr, align 8
  ret i64 %waiters_send
}

define i64 @Channel.__field_set_waiters_send(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Channel.__field_get_waiters_recv(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %waiters_recv = load i64, ptr %f.ptr, align 8
  ret i64 %waiters_recv
}

define i64 @Channel.__field_set_waiters_recv(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @channel_kind_name(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !9
}

define i64 @channel_state_name(i64 %0) !dbg !12 {
entry:
  %state = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %state, align 8, !dbg !9
  %state1 = load i64, ptr %state, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %state1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  ret i64 %match.val, !dbg !13

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !14

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !14
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !14

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !15

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !15
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !15

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !13
}

define i64 @send_result_name(i64 %0) !dbg !16 {
entry:
  %result = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %result, align 8, !dbg !13
  %result1 = load i64, ptr %result, align 8, !dbg !13, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %tag = and i64 %result1, 255, !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  ret i64 %match.val, !dbg !17

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !18

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !18
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !18

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !19

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !19

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !17
}

define i64 @recv_result_name(i64 %0) !dbg !20 {
entry:
  %result = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %result, align 8, !dbg !17
  %result1 = load i64, ptr %result, align 8, !dbg !17, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %tag = and i64 %result1, 255, !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next6
  %match.val = load i64, ptr %match.res, align 8, !dbg !24
  ret i64 %match.val, !dbg !24

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %result1, 8, !dbg !17
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %value = load i64, ptr %field, align 8, !dbg !25
  %value2 = alloca i64, align 8, !dbg !25
  store i64 %value, ptr %value2, align 8, !dbg !25
    #dbg_declare(ptr %value2, !22, !DIExpression(), !26)
  %istr = call i64 @__vela_i64_to_string(i64 %value), !dbg !27
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %istr), !dbg !27
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !27
  ret i64 %concat3, !dbg !27

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !27
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !27

match.arm4:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !28

match.next6:                                      ; preds = %match.next
  %match.cmp8 = icmp eq i64 %tag, 2, !dbg !28
  br i1 %match.cmp8, label %match.arm7, label %match.end, !dbg !28

match.arm7:                                       ; preds = %match.next6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !24
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @recv_result_is_ok(i64 %0) !dbg !29 {
entry:
  %result = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %result, align 8, !dbg !24
  %result1 = load i64, ptr %result, align 8, !dbg !24, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !24
  store i64 0, ptr %match.res, align 8, !dbg !24
  %tag = and i64 %result1, 255, !dbg !24
  %match.cmp = icmp eq i64 %tag, 0, !dbg !24
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !24

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !30
  ret i64 %match.val, !dbg !30

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %result1, 8, !dbg !24
  ret i64 1, !dbg !31

match.next:                                       ; preds = %entry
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

define i64 @recv_result_value(i64 %0) !dbg !33 {
entry:
  %result = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %result, align 8, !dbg !30
  %result1 = load i64, ptr %result, align 8, !dbg !30, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res, align 8, !dbg !30
  %tag = and i64 %result1, 255, !dbg !30
  %match.cmp = icmp eq i64 %tag, 0, !dbg !30
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !30

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !34
  ret i64 %match.val, !dbg !34

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %result1, 8, !dbg !30
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !35
  %value = load i64, ptr %field, align 8, !dbg !35
  ret i64 %value, !dbg !35

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !35
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !35

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !36

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !36
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !36

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !34
}

define i64 @new_bounded_channel(i64 %0, i64 %1) !dbg !37 {
entry:
  %id = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %id, align 8, !dbg !34
  %capacity = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %capacity, align 8, !dbg !34
  %actual_cap = alloca i64, align 8, !dbg !40
  %capacity1 = load i64, ptr %capacity, align 8, !dbg !40, !tbaa !5
  store i64 %capacity1, ptr %actual_cap, align 8, !dbg !40, !tbaa !5
    #dbg_declare(ptr %actual_cap, !39, !DIExpression(), !41)
  %actual_cap2 = load i64, ptr %actual_cap, align 8, !dbg !40, !tbaa !5
  %eq = icmp eq i64 %actual_cap2, 0, !dbg !40
  %eq.i64 = zext i1 %eq to i64, !dbg !40
  %cond = trunc i64 %eq.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  store i64 1, ptr %actual_cap, align 8, !dbg !42, !tbaa !5
  br label %merge, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !42
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %id3 = load i64, ptr %id, align 8, !dbg !43, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %id3, ptr %field, align 8, !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 0, ptr %field4, align 8, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 0, ptr %field5, align 8, !dbg !43
  %call = call i64 @List.new(), !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 %call, ptr %field6, align 8, !dbg !43
  %actual_cap7 = load i64, ptr %actual_cap, align 8, !dbg !43, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !43
  store i64 %actual_cap7, ptr %field8, align 8, !dbg !43
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !43
  store i64 0, ptr %field9, align 8, !dbg !43
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !43
  store i64 0, ptr %field10, align 8, !dbg !43
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !43
  store i64 0, ptr %field11, align 8, !dbg !43
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !43
  store i64 0, ptr %field12, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  ret i64 %struct.i64, !dbg !43
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @new_unbounded_channel(i64 %0) !dbg !44 {
entry:
  %id = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %id, align 8, !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %id1 = load i64, ptr %id, align 8, !dbg !45, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %id1, ptr %field, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 1, ptr %field2, align 8, !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 0, ptr %field3, align 8, !dbg !45
  %call = call i64 @List.new(), !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 %call, ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 1048576, ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 0, ptr %field6, align 8, !dbg !45
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !45
  store i64 0, ptr %field7, align 8, !dbg !45
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !45
  store i64 0, ptr %field8, align 8, !dbg !45
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !45
  store i64 0, ptr %field9, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  ret i64 %struct.i64, !dbg !45
}

define i64 @new_rendezvous_channel(i64 %0) !dbg !46 {
entry:
  %id = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %id, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %id1 = load i64, ptr %id, align 8, !dbg !47, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %id1, ptr %field, align 8, !dbg !47
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 2, ptr %field2, align 8, !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 0, ptr %field3, align 8, !dbg !47
  %call = call i64 @List.new(), !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 %call, ptr %field4, align 8, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 0, ptr %field5, align 8, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !47
  store i64 0, ptr %field6, align 8, !dbg !47
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !47
  store i64 0, ptr %field7, align 8, !dbg !47
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !47
  store i64 0, ptr %field8, align 8, !dbg !47
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !47
  store i64 0, ptr %field9, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  ret i64 %struct.i64, !dbg !47
}

define i64 @channel_buffer_dequeue(i64 %0) !dbg !48 {
entry:
  %ch = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %ch, align 8, !dbg !47
  %ch1 = load i64, ptr %ch, align 8, !dbg !54, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !54
  %buffer = load i64, ptr %field, align 8, !dbg !54
  %call = call i64 @List.len(i64 %buffer), !dbg !54
  %len = alloca i64, align 8, !dbg !54
  store i64 %call, ptr %len, align 8, !dbg !54
    #dbg_declare(ptr %len, !50, !DIExpression(), !55)
  %eq = icmp eq i64 %call, 0, !dbg !54
  %eq.i64 = zext i1 %eq to i64, !dbg !54
  %cond = trunc i64 %eq.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  ret i64 0, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !57, !tbaa !5
  %s.ptr3 = inttoptr i64 %ch2 to ptr, !dbg !57
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !57
  %buffer5 = load i64, ptr %field4, align 8, !dbg !57
  %tget = call i64 @__typed_list_get_8(i64 %buffer5, i64 0), !dbg !57
  %result = alloca i64, align 8, !dbg !57
  store i64 %tget, ptr %result, align 8, !dbg !57
    #dbg_declare(ptr %result, !51, !DIExpression(), !58)
  %new_buffer = alloca i64, align 8, !dbg !59
  %call6 = call i64 @List.new(), !dbg !59
  store i64 %call6, ptr %new_buffer, align 8, !dbg !59, !tbaa !5
    #dbg_declare(ptr %new_buffer, !52, !DIExpression(), !60)
  %i = alloca i64, align 8, !dbg !61
  store i64 1, ptr %i, align 8, !dbg !61, !tbaa !5
    #dbg_declare(ptr %i, !53, !DIExpression(), !62)
  br label %while.cond, !dbg !63

while.cond:                                       ; preds = %while.body, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !63, !tbaa !5
  %lt = icmp slt i64 %i7, %call, !dbg !63
  %lt.i64 = zext i1 %lt to i64, !dbg !63
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !63
  br i1 %cond8, label %while.body, label %while.end, !dbg !63

while.body:                                       ; preds = %while.cond
  %new_buffer9 = load i64, ptr %new_buffer, align 8, !dbg !63, !tbaa !5
  %ch10 = load i64, ptr %ch, align 8, !dbg !63, !tbaa !5
  %s.ptr11 = inttoptr i64 %ch10 to ptr, !dbg !63
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !63
  %buffer13 = load i64, ptr %field12, align 8, !dbg !63
  %i14 = load i64, ptr %i, align 8, !dbg !63, !tbaa !5
  %tget15 = call i64 @__typed_list_get_8(i64 %buffer13, i64 %i14), !dbg !63
  %call16 = call i64 @List.push(i64 %new_buffer9, i64 %tget15), !dbg !63
  %i17 = load i64, ptr %i, align 8, !dbg !64, !tbaa !5
  %add = add i64 %i17, 1, !dbg !64
  store i64 %add, ptr %i, align 8, !dbg !64, !tbaa !5
  br label %while.cond, !dbg !64

while.end:                                        ; preds = %while.cond
  %new_buffer18 = load i64, ptr %new_buffer, align 8, !dbg !65, !tbaa !5
  %ch19 = load i64, ptr %ch, align 8, !dbg !65, !tbaa !5
  %s.ptr20 = inttoptr i64 %ch19 to ptr, !dbg !65
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !65
  store i64 %new_buffer18, ptr %field21, align 8, !dbg !65
  ret i64 %tget, !dbg !66
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @channel_len(i64 %0) !dbg !67 {
entry:
  %ch = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %ch, align 8, !dbg !66
  %ch1 = load i64, ptr %ch, align 8, !dbg !68, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !68
  %send_count = load i64, ptr %field, align 8, !dbg !68
  %ch2 = load i64, ptr %ch, align 8, !dbg !68, !tbaa !5
  %s.ptr3 = inttoptr i64 %ch2 to ptr, !dbg !68
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !68
  %recv_count = load i64, ptr %field4, align 8, !dbg !68
  %sub = sub i64 %send_count, %recv_count, !dbg !68
  ret i64 %sub, !dbg !68
}

define i64 @channel_capacity(i64 %0) !dbg !69 {
entry:
  %ch = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %ch, align 8, !dbg !68
  %ch1 = load i64, ptr %ch, align 8, !dbg !70, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !70
  %capacity = load i64, ptr %field, align 8, !dbg !70
  ret i64 %capacity, !dbg !70
}

define i64 @channel_send_count(i64 %0) !dbg !71 {
entry:
  %ch = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %ch, align 8, !dbg !70
  %ch1 = load i64, ptr %ch, align 8, !dbg !72, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !72
  %send_count = load i64, ptr %field, align 8, !dbg !72
  ret i64 %send_count, !dbg !72
}

define i64 @channel_recv_count(i64 %0) !dbg !73 {
entry:
  %ch = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %ch, align 8, !dbg !72
  %ch1 = load i64, ptr %ch, align 8, !dbg !74, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !74
  %recv_count = load i64, ptr %field, align 8, !dbg !74
  ret i64 %recv_count, !dbg !74
}

define i64 @channel_is_empty(i64 %0) !dbg !75 {
entry:
  %ch = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %ch, align 8, !dbg !74
  %ch1 = load i64, ptr %ch, align 8, !dbg !76, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !76
  %buffer = load i64, ptr %field, align 8, !dbg !76
  %call = call i64 @List.len(i64 %buffer), !dbg !76
  %eq = icmp eq i64 %call, 0, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  ret i64 %eq.i64, !dbg !76
}

define i64 @channel_is_full(i64 %0) !dbg !77 {
entry:
  %ch = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %ch, align 8, !dbg !76
  %ch1 = load i64, ptr %ch, align 8, !dbg !76, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !76
  %kind = load i64, ptr %field, align 8, !dbg !76
  %match.res = alloca i64, align 8, !dbg !76
  store i64 0, ptr %match.res, align 8, !dbg !76
  %tag = and i64 %kind, 255, !dbg !76
  %match.cmp = icmp eq i64 %tag, 1, !dbg !76
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !76

match.end:                                        ; preds = %match.arm2
  %match.val = load i64, ptr %match.res, align 8, !dbg !80
  %ch3 = load i64, ptr %ch, align 8, !dbg !81, !tbaa !5
  %call = call i64 @channel_len(i64 %ch3), !dbg !81
  %current = alloca i64, align 8, !dbg !81
  store i64 %call, ptr %current, align 8, !dbg !81
    #dbg_declare(ptr %current, !79, !DIExpression(), !82)
  %ch4 = load i64, ptr %ch, align 8, !dbg !83, !tbaa !5
  %s.ptr5 = inttoptr i64 %ch4 to ptr, !dbg !83
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !83
  %capacity = load i64, ptr %field6, align 8, !dbg !83
  %ge = icmp sge i64 %call, %capacity, !dbg !83
  %ge.i64 = zext i1 %ge to i64, !dbg !83
  ret i64 %ge.i64, !dbg !83

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !80

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !80

match.arm2:                                       ; preds = %match.next
  br label %match.end, !dbg !80
}

define i64 @channel_is_closed(i64 %0) !dbg !84 {
entry:
  %ch = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %ch, align 8, !dbg !83
  %ch1 = load i64, ptr %ch, align 8, !dbg !83, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !83
  %state = load i64, ptr %field, align 8, !dbg !83
  %match.res = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  %tag = and i64 %state, 255, !dbg !83
  %match.cmp = icmp eq i64 %tag, 0, !dbg !83
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !83

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !85
  ret i64 %match.val, !dbg !85

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !86

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !86
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !86

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !87

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !87
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !87

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !85
}

define i64 @channel_is_drained(i64 %0) !dbg !88 {
entry:
  %ch = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %ch, align 8, !dbg !85
  %ch1 = load i64, ptr %ch, align 8, !dbg !85, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !85
  %state = load i64, ptr %field, align 8, !dbg !85
  %match.res = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res, align 8, !dbg !85
  %tag = and i64 %state, 255, !dbg !85
  %match.cmp = icmp eq i64 %tag, 2, !dbg !85
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !85

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !89
  ret i64 %match.val, !dbg !89

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !90

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !90

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !89
}

define i64 @channel_summary(i64 %0) !dbg !91 {
entry:
  %ch = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %ch, align 8, !dbg !89
  %ch1 = load i64, ptr %ch, align 8, !dbg !96, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !96
  %kind = load i64, ptr %field, align 8, !dbg !96
  %call = call i64 @channel_kind_name(i64 %kind), !dbg !96
  %kname = alloca i64, align 8, !dbg !96
  store i64 %call, ptr %kname, align 8, !dbg !96
    #dbg_declare(ptr %kname, !93, !DIExpression(), !97)
  %ch2 = load i64, ptr %ch, align 8, !dbg !98, !tbaa !5
  %s.ptr3 = inttoptr i64 %ch2 to ptr, !dbg !98
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !98
  %state = load i64, ptr %field4, align 8, !dbg !98
  %call5 = call i64 @channel_state_name(i64 %state), !dbg !98
  %sname = alloca i64, align 8, !dbg !98
  store i64 %call5, ptr %sname, align 8, !dbg !98
    #dbg_declare(ptr %sname, !94, !DIExpression(), !99)
  %ch6 = load i64, ptr %ch, align 8, !dbg !100, !tbaa !5
  %call7 = call i64 @channel_len(i64 %ch6), !dbg !100
  %buffered = alloca i64, align 8, !dbg !100
  store i64 %call7, ptr %buffered, align 8, !dbg !100
    #dbg_declare(ptr %buffered, !95, !DIExpression(), !101)
  %ch8 = load i64, ptr %ch, align 8, !dbg !102, !tbaa !5
  %s.ptr9 = inttoptr i64 %ch8 to ptr, !dbg !102
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !102
  %id = load i64, ptr %field10, align 8, !dbg !102
  %istr = call i64 @__vela_i64_to_string(i64 %id), !dbg !102
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %istr), !dbg !102
  %concat11 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !102
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 %call), !dbg !102
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !102
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 %call5), !dbg !102
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !102
  %istr16 = call i64 @__vela_i64_to_string(i64 %call7), !dbg !102
  %concat17 = call i64 @__vela_string_concat(i64 %concat15, i64 %istr16), !dbg !102
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !102
  %ch19 = load i64, ptr %ch, align 8, !dbg !102, !tbaa !5
  %s.ptr20 = inttoptr i64 %ch19 to ptr, !dbg !102
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !102
  %capacity = load i64, ptr %field21, align 8, !dbg !102
  %istr22 = call i64 @__vela_i64_to_string(i64 %capacity), !dbg !102
  %concat23 = call i64 @__vela_string_concat(i64 %concat18, i64 %istr22), !dbg !102
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !102
  %ch25 = load i64, ptr %ch, align 8, !dbg !102, !tbaa !5
  %s.ptr26 = inttoptr i64 %ch25 to ptr, !dbg !102
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 5, !dbg !102
  %send_count = load i64, ptr %field27, align 8, !dbg !102
  %istr28 = call i64 @__vela_i64_to_string(i64 %send_count), !dbg !102
  %concat29 = call i64 @__vela_string_concat(i64 %concat24, i64 %istr28), !dbg !102
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !102
  %ch31 = load i64, ptr %ch, align 8, !dbg !102, !tbaa !5
  %s.ptr32 = inttoptr i64 %ch31 to ptr, !dbg !102
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 6, !dbg !102
  %recv_count = load i64, ptr %field33, align 8, !dbg !102
  %istr34 = call i64 @__vela_i64_to_string(i64 %recv_count), !dbg !102
  %concat35 = call i64 @__vela_string_concat(i64 %concat30, i64 %istr34), !dbg !102
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !102
  ret i64 %concat36, !dbg !102
}

define i64 @channel_try_send(i64 %0, i64 %1) !dbg !103 {
entry:
  %ch = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %ch, align 8, !dbg !102
  %value = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %value, align 8, !dbg !102
  %ch1 = load i64, ptr %ch, align 8, !dbg !102, !tbaa !5
  %call = call i64 @channel_is_closed(i64 %ch1), !dbg !102
  %cond = trunc i64 %call to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  ret i64 2, !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !104, !tbaa !5
  %s.ptr = inttoptr i64 %ch2 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !104
  %kind = load i64, ptr %field, align 8, !dbg !104
  %match.res = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  %tag = and i64 %kind, 255, !dbg !104
  %match.cmp = icmp eq i64 %tag, 2, !dbg !104
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !104

match.end:                                        ; preds = %match.arm3
  %match.val = load i64, ptr %match.res, align 8, !dbg !105
  %ch4 = load i64, ptr %ch, align 8, !dbg !105, !tbaa !5
  %call5 = call i64 @channel_is_full(i64 %ch4), !dbg !105
  %cond6 = trunc i64 %call5 to i1, !dbg !105
  br i1 %cond6, label %then7, label %else8, !dbg !105

match.arm:                                        ; preds = %merge
  ret i64 1, !dbg !105

match.next:                                       ; preds = %merge
  br label %match.arm3, !dbg !105

match.arm3:                                       ; preds = %match.next
  br label %match.end, !dbg !105

then7:                                            ; preds = %match.end
  ret i64 1, !dbg !106

else8:                                            ; preds = %match.end
  br label %merge9, !dbg !106

merge9:                                           ; preds = %else8
  %ch10 = load i64, ptr %ch, align 8, !dbg !106, !tbaa !5
  %s.ptr11 = inttoptr i64 %ch10 to ptr, !dbg !106
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !106
  %buffer = load i64, ptr %field12, align 8, !dbg !106
  %value13 = load i64, ptr %value, align 8, !dbg !106, !tbaa !5
  %call14 = call i64 @List.push(i64 %buffer, i64 %value13), !dbg !106
  %ch15 = load i64, ptr %ch, align 8, !dbg !107, !tbaa !5
  %s.ptr16 = inttoptr i64 %ch15 to ptr, !dbg !107
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 5, !dbg !107
  %send_count = load i64, ptr %field17, align 8, !dbg !107
  %add = add i64 %send_count, 1, !dbg !107
  %ch18 = load i64, ptr %ch, align 8, !dbg !107, !tbaa !5
  %s.ptr19 = inttoptr i64 %ch18 to ptr, !dbg !107
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 5, !dbg !107
  store i64 %add, ptr %field20, align 8, !dbg !107
  ret i64 0, !dbg !108
}

define i64 @channel_try_recv(i64 %0) !dbg !109 {
entry:
  %ch = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %ch, align 8, !dbg !108
  %ch1 = load i64, ptr %ch, align 8, !dbg !108, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !108
  %buffer = load i64, ptr %field, align 8, !dbg !108
  %call = call i64 @List.len(i64 %buffer), !dbg !108
  %gt = icmp sgt i64 %call, 0, !dbg !108
  %gt.i64 = zext i1 %gt to i64, !dbg !108
  %cond = trunc i64 %gt.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

then:                                             ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !112, !tbaa !5
  %call3 = call i64 @channel_buffer_dequeue(i64 %ch2), !dbg !112
  %value = alloca i64, align 8, !dbg !112
  store i64 %call3, ptr %value, align 8, !dbg !112
    #dbg_declare(ptr %value, !111, !DIExpression(), !113)
  %ch4 = load i64, ptr %ch, align 8, !dbg !114, !tbaa !5
  %s.ptr5 = inttoptr i64 %ch4 to ptr, !dbg !114
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 6, !dbg !114
  %recv_count = load i64, ptr %field6, align 8, !dbg !114
  %add = add i64 %recv_count, 1, !dbg !114
  %ch7 = load i64, ptr %ch, align 8, !dbg !114, !tbaa !5
  %s.ptr8 = inttoptr i64 %ch7 to ptr, !dbg !114
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 6, !dbg !114
  store i64 %add, ptr %field9, align 8, !dbg !114
  %ch10 = load i64, ptr %ch, align 8, !dbg !114, !tbaa !5
  %s.ptr11 = inttoptr i64 %ch10 to ptr, !dbg !114
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !114
  %state = load i64, ptr %field12, align 8, !dbg !114
  %match.res = alloca i64, align 8, !dbg !114
  store i64 0, ptr %match.res, align 8, !dbg !114
  %tag = and i64 %state, 255, !dbg !114
  %match.cmp = icmp eq i64 %tag, 1, !dbg !114
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !114

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  %ch27 = load i64, ptr %ch, align 8, !dbg !115, !tbaa !5
  %s.ptr28 = inttoptr i64 %ch27 to ptr, !dbg !115
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !115
  %state30 = load i64, ptr %field29, align 8, !dbg !115
  %match.res31 = alloca i64, align 8, !dbg !115
  store i64 0, ptr %match.res31, align 8, !dbg !115
  %tag32 = and i64 %state30, 255, !dbg !115
  %match.cmp35 = icmp eq i64 %tag32, 1, !dbg !115
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !115

match.end:                                        ; preds = %match.arm25, %merge21
  %match.val = load i64, ptr %match.res, align 8, !dbg !116
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !115
  %field26 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !115
  store i64 %call3, ptr %field26, align 8, !dbg !115
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !115
  %shl = shl i64 %struct.i64, 8, !dbg !115
  %enum = or i64 %shl, 0, !dbg !115
  ret i64 %enum, !dbg !115

match.arm:                                        ; preds = %then
  %ch13 = load i64, ptr %ch, align 8, !dbg !114, !tbaa !5
  %s.ptr14 = inttoptr i64 %ch13 to ptr, !dbg !114
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !114
  %buffer16 = load i64, ptr %field15, align 8, !dbg !114
  %call17 = call i64 @List.len(i64 %buffer16), !dbg !114
  %eq = icmp eq i64 %call17, 0, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %cond18 = trunc i64 %eq.i64 to i1, !dbg !114
  br i1 %cond18, label %then19, label %else20, !dbg !114

match.next:                                       ; preds = %then
  br label %match.arm25, !dbg !116

then19:                                           ; preds = %match.arm
  %ch22 = load i64, ptr %ch, align 8, !dbg !116, !tbaa !5
  %s.ptr23 = inttoptr i64 %ch22 to ptr, !dbg !116
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !116
  store i64 2, ptr %field24, align 8, !dbg !116
  br label %merge21, !dbg !116

else20:                                           ; preds = %match.arm
  br label %merge21, !dbg !116

merge21:                                          ; preds = %else20, %then19
  %ifval = phi i64 [ 2, %then19 ], [ 0, %else20 ], !dbg !116
  store i64 %ifval, ptr %match.res, align 8, !dbg !116
  br label %match.end, !dbg !116

match.arm25:                                      ; preds = %match.next
  br label %match.end, !dbg !116

match.end33:                                      ; preds = %match.arm43
  %match.val44 = load i64, ptr %match.res31, align 8, !dbg !117
  ret i64 1, !dbg !118

match.arm34:                                      ; preds = %merge
  %ch37 = load i64, ptr %ch, align 8, !dbg !119, !tbaa !5
  %s.ptr38 = inttoptr i64 %ch37 to ptr, !dbg !119
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !119
  store i64 2, ptr %field39, align 8, !dbg !119
  ret i64 2, !dbg !120

match.next36:                                     ; preds = %merge
  %match.cmp41 = icmp eq i64 %tag32, 2, !dbg !120
  br i1 %match.cmp41, label %match.arm40, label %match.next42, !dbg !120

match.arm40:                                      ; preds = %match.next36
  ret i64 2, !dbg !117

match.next42:                                     ; preds = %match.next36
  br label %match.arm43, !dbg !117

match.arm43:                                      ; preds = %match.next42
  br label %match.end33, !dbg !117
}

define i64 @channel_close(i64 %0) !dbg !121 {
entry:
  %ch = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %ch, align 8, !dbg !118
  %ch1 = load i64, ptr %ch, align 8, !dbg !118, !tbaa !5
  %s.ptr = inttoptr i64 %ch1 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !118
  %state = load i64, ptr %field, align 8, !dbg !118
  %match.res = alloca i64, align 8, !dbg !118
  store i64 0, ptr %match.res, align 8, !dbg !118
  %tag = and i64 %state, 255, !dbg !118
  %match.cmp = icmp eq i64 %tag, 0, !dbg !118
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !118

match.end:                                        ; preds = %match.arm11, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !122
  ret i64 %match.val, !dbg !122

match.arm:                                        ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !118, !tbaa !5
  %s.ptr3 = inttoptr i64 %ch2 to ptr, !dbg !118
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !118
  %buffer = load i64, ptr %field4, align 8, !dbg !118
  %call = call i64 @List.len(i64 %buffer), !dbg !118
  %eq = icmp eq i64 %call, 0, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %cond = trunc i64 %eq.i64 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

match.next:                                       ; preds = %entry
  br label %match.arm11, !dbg !122

then:                                             ; preds = %match.arm
  %ch5 = load i64, ptr %ch, align 8, !dbg !123, !tbaa !5
  %s.ptr6 = inttoptr i64 %ch5 to ptr, !dbg !123
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !123
  store i64 2, ptr %field7, align 8, !dbg !123
  br label %merge, !dbg !123

else:                                             ; preds = %match.arm
  %ch8 = load i64, ptr %ch, align 8, !dbg !122, !tbaa !5
  %s.ptr9 = inttoptr i64 %ch8 to ptr, !dbg !122
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !122
  store i64 1, ptr %field10, align 8, !dbg !122
  br label %merge, !dbg !122

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 2, %then ], [ 1, %else ], !dbg !122
  store i64 %ifval, ptr %match.res, align 8, !dbg !122
  br label %match.end, !dbg !122

match.arm11:                                      ; preds = %match.next
  br label %match.end, !dbg !122
}

define i64 @channel_send(i64 %0, i64 %1) !dbg !124 {
entry:
  %ch = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %ch, align 8, !dbg !122
  %value = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %value, align 8, !dbg !122
  %ch1 = load i64, ptr %ch, align 8, !dbg !125, !tbaa !5
  %value2 = load i64, ptr %value, align 8, !dbg !125, !tbaa !5
  %call = call i64 @channel_try_send(i64 %ch1, i64 %value2), !dbg !125
  ret i64 %call, !dbg !125
}

define i64 @channel_recv(i64 %0) !dbg !126 {
entry:
  %ch = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %ch, align 8, !dbg !125
  %ch1 = load i64, ptr %ch, align 8, !dbg !127, !tbaa !5
  %call = call i64 @channel_try_recv(i64 %ch1), !dbg !127
  ret i64 %call, !dbg !127
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/channel/channel.vl", directory: ".")
!2 = distinct !DISubprogram(name: "channel_kind_name", linkageName: "channel_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 105, column: 37, scope: !2)
!10 = !DILocation(line: 103, column: 34, scope: !2)
!11 = !DILocation(line: 104, column: 36, scope: !2)
!12 = distinct !DISubprogram(name: "channel_state_name", linkageName: "channel_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 114, column: 35, scope: !12)
!14 = !DILocation(line: 112, column: 32, scope: !12)
!15 = !DILocation(line: 113, column: 34, scope: !12)
!16 = distinct !DISubprogram(name: "send_result_name", linkageName: "send_result_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 123, column: 32, scope: !16)
!18 = !DILocation(line: 121, column: 28, scope: !16)
!19 = !DILocation(line: 122, column: 30, scope: !16)
!20 = distinct !DISubprogram(name: "recv_result_name", linkageName: "recv_result_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22}
!22 = !DILocalVariable(name: "value", scope: !20, file: !1, line: 131, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocation(line: 135, column: 32, scope: !20)
!25 = !DILocation(line: 131, column: 13, scope: !20)
!26 = !DILocation(line: 131, scope: !20)
!27 = !DILocation(line: 132, column: 13, scope: !20)
!28 = !DILocation(line: 134, column: 31, scope: !20)
!29 = distinct !DISubprogram(name: "recv_result_is_ok", linkageName: "recv_result_is_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 144, column: 32, scope: !29)
!31 = !DILocation(line: 142, column: 31, scope: !29)
!32 = !DILocation(line: 143, column: 31, scope: !29)
!33 = distinct !DISubprogram(name: "recv_result_value", linkageName: "recv_result_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 154, column: 32, scope: !33)
!35 = !DILocation(line: 152, column: 31, scope: !33)
!36 = !DILocation(line: 153, column: 31, scope: !33)
!37 = distinct !DISubprogram(name: "new_bounded_channel", linkageName: "new_bounded_channel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "actual_cap", scope: !37, file: !1, line: 165, type: !23)
!40 = !DILocation(line: 165, column: 5, scope: !37)
!41 = !DILocation(line: 165, scope: !37)
!42 = !DILocation(line: 167, column: 20, scope: !37)
!43 = !DILocation(line: 169, column: 5, scope: !37)
!44 = distinct !DISubprogram(name: "new_unbounded_channel", linkageName: "new_unbounded_channel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 185, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "new_rendezvous_channel", linkageName: "new_rendezvous_channel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 202, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "channel_buffer_dequeue", linkageName: "channel_buffer_dequeue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51, !52, !53}
!50 = !DILocalVariable(name: "len", scope: !48, file: !1, line: 223, type: !23)
!51 = !DILocalVariable(name: "result", scope: !48, file: !1, line: 227, type: !23)
!52 = !DILocalVariable(name: "new_buffer", scope: !48, file: !1, line: 228, type: !23)
!53 = !DILocalVariable(name: "i", scope: !48, file: !1, line: 229, type: !23)
!54 = !DILocation(line: 223, column: 5, scope: !48)
!55 = !DILocation(line: 223, scope: !48)
!56 = !DILocation(line: 225, column: 9, scope: !48)
!57 = !DILocation(line: 227, column: 5, scope: !48)
!58 = !DILocation(line: 227, scope: !48)
!59 = !DILocation(line: 228, column: 5, scope: !48)
!60 = !DILocation(line: 228, scope: !48)
!61 = !DILocation(line: 229, column: 5, scope: !48)
!62 = !DILocation(line: 229, scope: !48)
!63 = !DILocation(line: 230, column: 5, scope: !48)
!64 = !DILocation(line: 232, column: 11, scope: !48)
!65 = !DILocation(line: 234, column: 15, scope: !48)
!66 = !DILocation(line: 235, column: 5, scope: !48)
!67 = distinct !DISubprogram(name: "channel_len", linkageName: "channel_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 245, column: 5, scope: !67)
!69 = distinct !DISubprogram(name: "channel_capacity", linkageName: "channel_capacity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 250, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "channel_send_count", linkageName: "channel_send_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 255, column: 5, scope: !71)
!73 = distinct !DISubprogram(name: "channel_recv_count", linkageName: "channel_recv_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 260, column: 5, scope: !73)
!75 = distinct !DISubprogram(name: "channel_is_empty", linkageName: "channel_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = !DILocation(line: 265, column: 5, scope: !75)
!77 = distinct !DISubprogram(name: "channel_is_full", linkageName: "channel_is_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79}
!79 = !DILocalVariable(name: "current", scope: !77, file: !1, line: 276, type: !23)
!80 = !DILocation(line: 273, column: 36, scope: !77)
!81 = !DILocation(line: 276, column: 5, scope: !77)
!82 = !DILocation(line: 276, scope: !77)
!83 = !DILocation(line: 277, column: 5, scope: !77)
!84 = distinct !DISubprogram(name: "channel_is_closed", linkageName: "channel_is_closed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 285, column: 35, scope: !84)
!86 = !DILocation(line: 283, column: 32, scope: !84)
!87 = !DILocation(line: 284, column: 34, scope: !84)
!88 = distinct !DISubprogram(name: "channel_is_drained", linkageName: "channel_is_drained", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 293, column: 16, scope: !88)
!90 = !DILocation(line: 292, column: 35, scope: !88)
!91 = distinct !DISubprogram(name: "channel_summary", linkageName: "channel_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95}
!93 = !DILocalVariable(name: "kname", scope: !91, file: !1, line: 299, type: !23)
!94 = !DILocalVariable(name: "sname", scope: !91, file: !1, line: 300, type: !23)
!95 = !DILocalVariable(name: "buffered", scope: !91, file: !1, line: 301, type: !23)
!96 = !DILocation(line: 299, column: 5, scope: !91)
!97 = !DILocation(line: 299, scope: !91)
!98 = !DILocation(line: 300, column: 5, scope: !91)
!99 = !DILocation(line: 300, scope: !91)
!100 = !DILocation(line: 301, column: 5, scope: !91)
!101 = !DILocation(line: 301, scope: !91)
!102 = !DILocation(line: 302, column: 5, scope: !91)
!103 = distinct !DISubprogram(name: "channel_try_send", linkageName: "channel_try_send", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = !DILocation(line: 315, column: 9, scope: !103)
!105 = !DILocation(line: 322, column: 13, scope: !103)
!106 = !DILocation(line: 328, column: 9, scope: !103)
!107 = !DILocation(line: 332, column: 19, scope: !103)
!108 = !DILocation(line: 333, column: 5, scope: !103)
!109 = distinct !DISubprogram(name: "channel_try_recv", linkageName: "channel_try_recv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111}
!111 = !DILocalVariable(name: "value", scope: !109, file: !1, line: 346, type: !23)
!112 = !DILocation(line: 346, column: 9, scope: !109)
!113 = !DILocation(line: 346, scope: !109)
!114 = !DILocation(line: 347, column: 23, scope: !109)
!115 = !DILocation(line: 357, column: 9, scope: !109)
!116 = !DILocation(line: 352, column: 30, scope: !109)
!117 = !DILocation(line: 366, column: 13, scope: !109)
!118 = !DILocation(line: 371, column: 5, scope: !109)
!119 = !DILocation(line: 362, column: 22, scope: !109)
!120 = !DILocation(line: 363, column: 13, scope: !109)
!121 = distinct !DISubprogram(name: "channel_close", linkageName: "channel_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!122 = !DILocation(line: 387, column: 26, scope: !121)
!123 = !DILocation(line: 385, column: 26, scope: !121)
!124 = distinct !DISubprogram(name: "channel_send", linkageName: "channel_send", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 403, column: 5, scope: !124)
!126 = distinct !DISubprogram(name: "channel_recv", linkageName: "channel_recv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 411, column: 5, scope: !126)
