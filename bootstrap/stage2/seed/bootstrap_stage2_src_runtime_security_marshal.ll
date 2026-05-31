; ModuleID = 'bootstrap/stage2/src/runtime/security/marshal.vl'
source_filename = "bootstrap/stage2/src/runtime/security/marshal.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@MARSHAL_MAGIC = constant i64 6216458703890629443
@MARSHAL_REPLY_MAGIC = constant i64 6216458703890629444
@RESULTS_REGION_OFFSET = constant i64 2048
@HEADER_SIZE = constant i64 32
@TAG_U64 = constant i64 0
@TAG_I64 = constant i64 1
@TAG_BYTES = constant i64 2
@TAG_VOID = constant i64 3
@ERR_SHMEM_TOO_SMALL = constant i64 1
@ERR_INVALID_MAGIC = constant i64 2
@ERR_BAD_RESULT_TAG = constant i64 3
@ERR_WORKER_ERR = constant i64 4
@ERR_MAGIC_MISMATCH = constant i64 5
@ERR_NULL_SHMEM = constant i64 6
@ERR_BATCH_COUNT_MISMATCH = constant i64 10
@ERR_LENGTH_OVERFLOW = constant i64 11
@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"bytes\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>

define i64 @MarshalTag.U64() {
entry:
  ret i64 0
}

define i64 @MarshalTag.I64() {
entry:
  ret i64 1
}

define i64 @MarshalTag.Bytes() {
entry:
  ret i64 2
}

define i64 @MarshalTag.Void() {
entry:
  ret i64 3
}

define i64 @marshal_tag_code(i64 %0) !dbg !2 {
entry:
  %t = alloca i64, align 8
  store i64 %0, ptr %t, align 8
  %t1 = load i64, ptr %t, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %t1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !9
}

define i64 @marshal_tag_name(i64 %0) !dbg !13 {
entry:
  %t = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %t, align 8, !dbg !9
  %t1 = load i64, ptr %t, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %t1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !14
  ret i64 %match.val, !dbg !14

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !15

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !15
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !15

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !16

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !16
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !16

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !17

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !17
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !17

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !14
}

define i64 @MarshalArg.__field_get_tag(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  %tag = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %tag, !dbg !14
}

define i64 @MarshalArg.__field_set_tag(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MarshalArg.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !14
  %value = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %value, !dbg !14
}

define i64 @MarshalArg.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MarshalArg.__field_get_data(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !14
  %data = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %data, !dbg !14
}

define i64 @MarshalArg.__field_set_data(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MarshalResult.__field_get_error_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  %error_code = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %error_code, !dbg !14
}

define i64 @MarshalResult.__field_set_error_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MarshalResult.__field_get_tag(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !14
  %tag = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %tag, !dbg !14
}

define i64 @MarshalResult.__field_set_tag(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MarshalResult.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !14
  %value = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %value, !dbg !14
}

define i64 @MarshalResult.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MarshalResult.__field_get_data(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !14
  %data = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %data, !dbg !14
}

define i64 @MarshalResult.__field_set_data(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @marshal_arg_u64(i64 %0) !dbg !18 {
entry:
  %v = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %v, align 8, !dbg !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 0, ptr %field, align 8, !dbg !19
  %v1 = load i64, ptr %v, align 8, !dbg !19, !tbaa !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 %v1, ptr %field2, align 8, !dbg !19
  %call = call i64 @List.new(), !dbg !19
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 %call, ptr %field3, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  ret i64 %struct.i64, !dbg !19
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

declare i64 @__vela_i64_to_u64_bits(i64)

define i64 @marshal_arg_i64(i64 %0) !dbg !20 {
entry:
  %v = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %v, align 8, !dbg !19
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 1, ptr %field, align 8, !dbg !21
  %v1 = load i64, ptr %v, align 8, !dbg !21, !tbaa !5
  %call = call i64 @__vela_i64_to_u64_bits(i64 %v1), !dbg !21
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !21
  store i64 %call, ptr %field2, align 8, !dbg !21
  %call3 = call i64 @List.new(), !dbg !21
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !21
  store i64 %call3, ptr %field4, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  ret i64 %struct.i64, !dbg !21
}

define i64 @marshal_arg_bytes(i64 %0) !dbg !22 {
entry:
  %b = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %b, align 8, !dbg !21
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 2, ptr %field, align 8, !dbg !23
  %b1 = load i64, ptr %b, align 8, !dbg !23, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %b1), !dbg !23
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 %tlen, ptr %field2, align 8, !dbg !23
  %b3 = load i64, ptr %b, align 8, !dbg !23, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %b3, ptr %field4, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  ret i64 %struct.i64, !dbg !23
}

declare i64 @__typed_list_len(i64)

define i64 @marshal_arg_void() !dbg !24 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !25
  store i64 3, ptr %field, align 8, !dbg !25
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !25
  store i64 0, ptr %field1, align 8, !dbg !25
  %call = call i64 @List.new(), !dbg !25
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !25
  store i64 %call, ptr %field2, align 8, !dbg !25
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !25
  ret i64 %struct.i64, !dbg !25
}

define i64 @marshal_arg_tag(i64 %0) !dbg !26 {
entry:
  %a = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %a, align 8, !dbg !25
  %a1 = load i64, ptr %a, align 8, !dbg !27, !tbaa !5
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %tag = load i64, ptr %field, align 8, !dbg !27
  ret i64 %tag, !dbg !27
}

define i64 @marshal_arg_value(i64 %0) !dbg !28 {
entry:
  %a = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %a, align 8, !dbg !27
  %a1 = load i64, ptr %a, align 8, !dbg !29, !tbaa !5
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !29
  %value = load i64, ptr %field, align 8, !dbg !29
  ret i64 %value, !dbg !29
}

define i64 @marshal_arg_data_len(i64 %0) !dbg !30 {
entry:
  %a = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %a, align 8, !dbg !29
  %a1 = load i64, ptr %a, align 8, !dbg !31, !tbaa !5
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !31
  %data = load i64, ptr %field, align 8, !dbg !31
  %call = call i64 @List.len(i64 %data), !dbg !31
  ret i64 %call, !dbg !31
}

declare i64 @List.len(i64)

define i64 @marshal_result_ok(i64 %0) !dbg !32 {
entry:
  %r = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %r, align 8, !dbg !31
  %r1 = load i64, ptr %r, align 8, !dbg !33, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !33
  %error_code = load i64, ptr %field, align 8, !dbg !33
  %eq = icmp eq i64 %error_code, 0, !dbg !33
  %eq.i64 = zext i1 %eq to i64, !dbg !33
  ret i64 %eq.i64, !dbg !33
}

define i64 @marshal_result_error_code(i64 %0) !dbg !34 {
entry:
  %r = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %r, align 8, !dbg !33
  %r1 = load i64, ptr %r, align 8, !dbg !35, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !35
  %error_code = load i64, ptr %field, align 8, !dbg !35
  ret i64 %error_code, !dbg !35
}

define i64 @marshal_result_tag(i64 %0) !dbg !36 {
entry:
  %r = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %r, align 8, !dbg !35
  %r1 = load i64, ptr %r, align 8, !dbg !37, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  %tag = load i64, ptr %field, align 8, !dbg !37
  ret i64 %tag, !dbg !37
}

define i64 @marshal_result_value(i64 %0) !dbg !38 {
entry:
  %r = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %r, align 8, !dbg !37
  %r1 = load i64, ptr %r, align 8, !dbg !39, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !39
  %value = load i64, ptr %field, align 8, !dbg !39
  ret i64 %value, !dbg !39
}

define i64 @marshal_result_data_len(i64 %0) !dbg !40 {
entry:
  %r = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %r, align 8, !dbg !39
  %r1 = load i64, ptr %r, align 8, !dbg !41, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !41
  %data = load i64, ptr %field, align 8, !dbg !41
  %call = call i64 @List.len(i64 %data), !dbg !41
  ret i64 %call, !dbg !41
}

define i64 @marshal_result_data_byte(i64 %0, i64 %1) !dbg !42 {
entry:
  %r = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %r, align 8, !dbg !41
  %i = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %i, align 8, !dbg !41
  %i1 = load i64, ptr %i, align 8, !dbg !41, !tbaa !5
  %r2 = load i64, ptr %r, align 8, !dbg !41, !tbaa !5
  %s.ptr = inttoptr i64 %r2 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !41
  %data = load i64, ptr %field, align 8, !dbg !41
  %call = call i64 @List.len(i64 %data), !dbg !41
  %ge = icmp sge i64 %i1, %call, !dbg !41
  %ge.i64 = zext i1 %ge to i64, !dbg !41
  %cond = trunc i64 %ge.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 0, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %r3 = load i64, ptr %r, align 8, !dbg !44, !tbaa !5
  %s.ptr4 = inttoptr i64 %r3 to ptr, !dbg !44
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !44
  %data6 = load i64, ptr %field5, align 8, !dbg !44
  %i7 = load i64, ptr %i, align 8, !dbg !44, !tbaa !5
  %tget = call i64 @__typed_list_get_1(i64 %data6, i64 %i7), !dbg !44
  ret i64 %tget, !dbg !44
}

declare i64 @__typed_list_get_1(i64, i64)

define internal i64 @marshal_result_err(i64 %0) !dbg !45 {
entry:
  %code = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %code, align 8, !dbg !44
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !46
  %code1 = load i64, ptr %code, align 8, !dbg !46, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !46
  store i64 %code1, ptr %field, align 8, !dbg !46
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !46
  store i64 3, ptr %field2, align 8, !dbg !46
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !46
  store i64 0, ptr %field3, align 8, !dbg !46
  %call = call i64 @List.new(), !dbg !46
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !46
  store i64 %call, ptr %field4, align 8, !dbg !46
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !46
  ret i64 %struct.i64, !dbg !46
}

define i64 @padded_words(i64 %0) !dbg !47 {
entry:
  %byte_len = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %byte_len, align 8, !dbg !46
  %byte_len1 = load i64, ptr %byte_len, align 8, !dbg !48, !tbaa !5
  %add = add i64 %byte_len1, 7, !dbg !48
  %div = sdiv i64 %add, 8, !dbg !48
  ret i64 %div, !dbg !48
}

define i64 @padded_bytes(i64 %0) !dbg !49 {
entry:
  %byte_len = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %byte_len, align 8, !dbg !48
  %byte_len1 = load i64, ptr %byte_len, align 8, !dbg !50, !tbaa !5
  %call = call i64 @padded_words(i64 %byte_len1), !dbg !50
  %mul = mul i64 %call, 8, !dbg !50
  ret i64 %mul, !dbg !50
}

define i64 @safe_padded_bytes(i64 %0, i64 %1) !dbg !51 {
entry:
  %byte_len = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %byte_len, align 8, !dbg !50
  %remaining = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %remaining, align 8, !dbg !50
  %byte_len1 = load i64, ptr %byte_len, align 8, !dbg !56, !tbaa !5
  %and = and i64 %byte_len1, -9223372036854775808, !dbg !56
  %high_bit = alloca i64, align 8, !dbg !56
  store i64 %and, ptr %high_bit, align 8, !dbg !56
    #dbg_declare(ptr %high_bit, !53, !DIExpression(), !57)
  %ne = icmp ne i64 %and, 0, !dbg !56
  %ne.i64 = zext i1 %ne to i64, !dbg !56
  %cond = trunc i64 %ne.i64 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  ret i64 -11, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %byte_len2 = load i64, ptr %byte_len, align 8, !dbg !58, !tbaa !5
  %remaining3 = load i64, ptr %remaining, align 8, !dbg !58, !tbaa !5
  %gt = icmp sgt i64 %byte_len2, %remaining3, !dbg !58
  %gt.i64 = zext i1 %gt to i64, !dbg !58
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !58
  br i1 %cond4, label %then5, label %else6, !dbg !58

then5:                                            ; preds = %merge
  ret i64 -11, !dbg !59

else6:                                            ; preds = %merge
  br label %merge7, !dbg !59

merge7:                                           ; preds = %else6
  %byte_len8 = load i64, ptr %byte_len, align 8, !dbg !60, !tbaa !5
  %call = call i64 @padded_bytes(i64 %byte_len8), !dbg !60
  %padded = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %padded, align 8, !dbg !60
    #dbg_declare(ptr %padded, !55, !DIExpression(), !61)
  %remaining9 = load i64, ptr %remaining, align 8, !dbg !60, !tbaa !5
  %gt10 = icmp sgt i64 %call, %remaining9, !dbg !60
  %gt.i6411 = zext i1 %gt10 to i64, !dbg !60
  %cond12 = trunc i64 %gt.i6411 to i1, !dbg !60
  br i1 %cond12, label %then13, label %else14, !dbg !60

then13:                                           ; preds = %merge7
  ret i64 -11, !dbg !62

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !62

merge15:                                          ; preds = %else14
  ret i64 %call, !dbg !63
}

define internal i64 @pack_word(i64 %0, i64 %1) !dbg !64 {
entry:
  %data = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %data, align 8, !dbg !63
  %start = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %start, align 8, !dbg !63
  %word = alloca i64, align 8, !dbg !71
  store i64 0, ptr %word, align 8, !dbg !71, !tbaa !5
    #dbg_declare(ptr %word, !66, !DIExpression(), !72)
  %i = alloca i64, align 8, !dbg !73
  store i64 0, ptr %i, align 8, !dbg !73, !tbaa !5
    #dbg_declare(ptr %i, !67, !DIExpression(), !74)
  %data1 = load i64, ptr %data, align 8, !dbg !75, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %data1), !dbg !75
  %len = alloca i64, align 8, !dbg !75
  store i64 %tlen, ptr %len, align 8, !dbg !75
    #dbg_declare(ptr %len, !68, !DIExpression(), !76)
  br label %while.cond, !dbg !77

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !77, !tbaa !5
  %lt = icmp slt i64 %i2, 8, !dbg !77
  %lt.i64 = zext i1 %lt to i64, !dbg !77
  %cond = trunc i64 %lt.i64 to i1, !dbg !77
  br i1 %cond, label %while.body, label %while.end, !dbg !77

while.body:                                       ; preds = %while.cond
  %start3 = load i64, ptr %start, align 8, !dbg !78, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !78, !tbaa !5
  %add = add i64 %start3, %i4, !dbg !78
  %idx = alloca i64, align 8, !dbg !78
  store i64 %add, ptr %idx, align 8, !dbg !78
    #dbg_declare(ptr %idx, !69, !DIExpression(), !79)
  %lt5 = icmp slt i64 %add, %tlen, !dbg !78
  %lt.i646 = zext i1 %lt5 to i64, !dbg !78
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !78
  br i1 %cond7, label %then, label %else, !dbg !78

while.end:                                        ; preds = %while.cond
  %word13 = load i64, ptr %word, align 8, !dbg !80, !tbaa !5
  ret i64 %word13, !dbg !80

then:                                             ; preds = %while.body
  %data8 = load i64, ptr %data, align 8, !dbg !81, !tbaa !5
  %tget = call i64 @__typed_list_get_1(i64 %data8, i64 %add), !dbg !81
  %and = and i64 %tget, 255, !dbg !81
  %b = alloca i64, align 8, !dbg !81
  store i64 %and, ptr %b, align 8, !dbg !81
    #dbg_declare(ptr %b, !70, !DIExpression(), !82)
  %word9 = load i64, ptr %word, align 8, !dbg !83, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !83, !tbaa !5
  %mul = mul i64 %i10, 8, !dbg !83
  %shl = shl i64 %and, %mul, !dbg !83
  %or = or i64 %word9, %shl, !dbg !83
  store i64 %or, ptr %word, align 8, !dbg !83, !tbaa !5
  br label %merge, !dbg !83

else:                                             ; preds = %while.body
  br label %merge, !dbg !83

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or, %then ], [ 0, %else ], !dbg !83
  %i11 = load i64, ptr %i, align 8, !dbg !84, !tbaa !5
  %add12 = add i64 %i11, 1, !dbg !84
  store i64 %add12, ptr %i, align 8, !dbg !84, !tbaa !5
  br label %while.cond, !dbg !84
}

define i64 @encode_one_arg(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !85 {
entry:
  %shmem = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %shmem, align 8, !dbg !80
  %max = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %max, align 8, !dbg !80
  %offset = alloca i64, align 8, !dbg !80
  store i64 %2, ptr %offset, align 8, !dbg !80
  %arg = alloca i64, align 8, !dbg !80
  store i64 %3, ptr %arg, align 8, !dbg !80
  %off = alloca i64, align 8, !dbg !93
  %offset1 = load i64, ptr %offset, align 8, !dbg !93, !tbaa !5
  store i64 %offset1, ptr %off, align 8, !dbg !93, !tbaa !5
    #dbg_declare(ptr %off, !87, !DIExpression(), !94)
  %off2 = load i64, ptr %off, align 8, !dbg !93, !tbaa !5
  %add = add i64 %off2, 8, !dbg !93
  %max3 = load i64, ptr %max, align 8, !dbg !93, !tbaa !5
  %gt = icmp sgt i64 %add, %max3, !dbg !93
  %gt.i64 = zext i1 %gt to i64, !dbg !93
  %cond = trunc i64 %gt.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  ret i64 -1, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !95, !tbaa !5
  %off5 = load i64, ptr %off, align 8, !dbg !95, !tbaa !5
  %add6 = add i64 %shmem4, %off5, !dbg !95
  %arg7 = load i64, ptr %arg, align 8, !dbg !95, !tbaa !5
  %s.ptr = inttoptr i64 %arg7 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !95
  %tag = load i64, ptr %field, align 8, !dbg !95
  %vstore.ptr = inttoptr i64 %add6 to ptr, !dbg !95
  store volatile i64 %tag, ptr %vstore.ptr, align 8, !dbg !95
  %off8 = load i64, ptr %off, align 8, !dbg !96, !tbaa !5
  %add9 = add i64 %off8, 8, !dbg !96
  store i64 %add9, ptr %off, align 8, !dbg !96, !tbaa !5
  %arg10 = load i64, ptr %arg, align 8, !dbg !96, !tbaa !5
  %s.ptr11 = inttoptr i64 %arg10 to ptr, !dbg !96
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !96
  %tag13 = load i64, ptr %field12, align 8, !dbg !96
  %eq = icmp eq i64 %tag13, 3, !dbg !96
  %eq.i64 = zext i1 %eq to i64, !dbg !96
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !96
  br i1 %cond14, label %then15, label %else16, !dbg !96

then15:                                           ; preds = %merge
  %off18 = load i64, ptr %off, align 8, !dbg !97, !tbaa !5
  ret i64 %off18, !dbg !97

else16:                                           ; preds = %merge
  br label %merge17, !dbg !97

merge17:                                          ; preds = %else16
  %off19 = load i64, ptr %off, align 8, !dbg !97, !tbaa !5
  %add20 = add i64 %off19, 8, !dbg !97
  %max21 = load i64, ptr %max, align 8, !dbg !97, !tbaa !5
  %gt22 = icmp sgt i64 %add20, %max21, !dbg !97
  %gt.i6423 = zext i1 %gt22 to i64, !dbg !97
  %cond24 = trunc i64 %gt.i6423 to i1, !dbg !97
  br i1 %cond24, label %then25, label %else26, !dbg !97

then25:                                           ; preds = %merge17
  ret i64 -1, !dbg !98

else26:                                           ; preds = %merge17
  br label %merge27, !dbg !98

merge27:                                          ; preds = %else26
  %shmem28 = load i64, ptr %shmem, align 8, !dbg !98, !tbaa !5
  %off29 = load i64, ptr %off, align 8, !dbg !98, !tbaa !5
  %add30 = add i64 %shmem28, %off29, !dbg !98
  %arg31 = load i64, ptr %arg, align 8, !dbg !98, !tbaa !5
  %s.ptr32 = inttoptr i64 %arg31 to ptr, !dbg !98
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !98
  %value = load i64, ptr %field33, align 8, !dbg !98
  %vstore.ptr34 = inttoptr i64 %add30 to ptr, !dbg !98
  store volatile i64 %value, ptr %vstore.ptr34, align 8, !dbg !98
  %off35 = load i64, ptr %off, align 8, !dbg !99, !tbaa !5
  %add36 = add i64 %off35, 8, !dbg !99
  store i64 %add36, ptr %off, align 8, !dbg !99, !tbaa !5
  %arg37 = load i64, ptr %arg, align 8, !dbg !99, !tbaa !5
  %s.ptr38 = inttoptr i64 %arg37 to ptr, !dbg !99
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !99
  %tag40 = load i64, ptr %field39, align 8, !dbg !99
  %eq41 = icmp eq i64 %tag40, 2, !dbg !99
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !99
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !99
  br i1 %cond43, label %then44, label %else45, !dbg !99

then44:                                           ; preds = %merge27
  %arg47 = load i64, ptr %arg, align 8, !dbg !100, !tbaa !5
  %s.ptr48 = inttoptr i64 %arg47 to ptr, !dbg !100
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !100
  %data = load i64, ptr %field49, align 8, !dbg !100
  %call = call i64 @List.len(i64 %data), !dbg !100
  %blen = alloca i64, align 8, !dbg !100
  store i64 %call, ptr %blen, align 8, !dbg !100
    #dbg_declare(ptr %blen, !88, !DIExpression(), !101)
  %call50 = call i64 @padded_bytes(i64 %call), !dbg !102
  %pad = alloca i64, align 8, !dbg !102
  store i64 %call50, ptr %pad, align 8, !dbg !102
    #dbg_declare(ptr %pad, !89, !DIExpression(), !103)
  %off51 = load i64, ptr %off, align 8, !dbg !102, !tbaa !5
  %add52 = add i64 %off51, %call50, !dbg !102
  %max53 = load i64, ptr %max, align 8, !dbg !102, !tbaa !5
  %gt54 = icmp sgt i64 %add52, %max53, !dbg !102
  %gt.i6455 = zext i1 %gt54 to i64, !dbg !102
  %cond56 = trunc i64 %gt.i6455 to i1, !dbg !102
  br i1 %cond56, label %then57, label %else58, !dbg !102

else45:                                           ; preds = %merge27
  br label %merge46, !dbg !104

merge46:                                          ; preds = %else45, %while.end
  %ifval = phi i64 [ %add79, %while.end ], [ 0, %else45 ], !dbg !104
  %off80 = load i64, ptr %off, align 8, !dbg !105, !tbaa !5
  ret i64 %off80, !dbg !105

then57:                                           ; preds = %then44
  ret i64 -1, !dbg !106

else58:                                           ; preds = %then44
  br label %merge59, !dbg !106

merge59:                                          ; preds = %else58
  %w = alloca i64, align 8, !dbg !107
  store i64 0, ptr %w, align 8, !dbg !107, !tbaa !5
    #dbg_declare(ptr %w, !90, !DIExpression(), !108)
  %call60 = call i64 @padded_words(i64 %call), !dbg !109
  %wcount = alloca i64, align 8, !dbg !109
  store i64 %call60, ptr %wcount, align 8, !dbg !109
    #dbg_declare(ptr %wcount, !91, !DIExpression(), !110)
  br label %while.cond, !dbg !111

while.cond:                                       ; preds = %while.body, %merge59
  %w61 = load i64, ptr %w, align 8, !dbg !111, !tbaa !5
  %lt = icmp slt i64 %w61, %call60, !dbg !111
  %lt.i64 = zext i1 %lt to i64, !dbg !111
  %cond62 = trunc i64 %lt.i64 to i1, !dbg !111
  br i1 %cond62, label %while.body, label %while.end, !dbg !111

while.body:                                       ; preds = %while.cond
  %arg63 = load i64, ptr %arg, align 8, !dbg !112, !tbaa !5
  %s.ptr64 = inttoptr i64 %arg63 to ptr, !dbg !112
  %field65 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !112
  %data66 = load i64, ptr %field65, align 8, !dbg !112
  %w67 = load i64, ptr %w, align 8, !dbg !112, !tbaa !5
  %mul = mul i64 %w67, 8, !dbg !112
  %call68 = call i64 @pack_word(i64 %data66, i64 %mul), !dbg !112
  %word = alloca i64, align 8, !dbg !112
  store i64 %call68, ptr %word, align 8, !dbg !112
    #dbg_declare(ptr %word, !92, !DIExpression(), !113)
  %shmem69 = load i64, ptr %shmem, align 8, !dbg !112, !tbaa !5
  %off70 = load i64, ptr %off, align 8, !dbg !112, !tbaa !5
  %add71 = add i64 %shmem69, %off70, !dbg !112
  %w72 = load i64, ptr %w, align 8, !dbg !112, !tbaa !5
  %mul73 = mul i64 %w72, 8, !dbg !112
  %add74 = add i64 %add71, %mul73, !dbg !112
  %vstore.ptr75 = inttoptr i64 %add74 to ptr, !dbg !112
  store volatile i64 %call68, ptr %vstore.ptr75, align 8, !dbg !112
  %w76 = load i64, ptr %w, align 8, !dbg !114, !tbaa !5
  %add77 = add i64 %w76, 1, !dbg !114
  store i64 %add77, ptr %w, align 8, !dbg !114, !tbaa !5
  br label %while.cond, !dbg !114

while.end:                                        ; preds = %while.cond
  %off78 = load i64, ptr %off, align 8, !dbg !104, !tbaa !5
  %add79 = add i64 %off78, %call50, !dbg !104
  store i64 %add79, ptr %off, align 8, !dbg !104, !tbaa !5
  br label %merge46, !dbg !104
}

define i64 @marshal_encode(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !115 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %shmem_addr, align 8, !dbg !105
  %shmem_size = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %shmem_size, align 8, !dbg !105
  %fn_id = alloca i64, align 8, !dbg !105
  store i64 %2, ptr %fn_id, align 8, !dbg !105
  %args = alloca i64, align 8, !dbg !105
  store i64 %3, ptr %args, align 8, !dbg !105
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !105, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !105
  %eq.i64 = zext i1 %eq to i64, !dbg !105
  %cond = trunc i64 %eq.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret i64 -6, !dbg !123

else:                                             ; preds = %entry
  br label %merge, !dbg !123

merge:                                            ; preds = %else
  %shmem_size2 = load i64, ptr %shmem_size, align 8, !dbg !123, !tbaa !5
  %lt = icmp slt i64 %shmem_size2, 32, !dbg !123
  %lt.i64 = zext i1 %lt to i64, !dbg !123
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !123
  br i1 %cond3, label %then4, label %else5, !dbg !123

then4:                                            ; preds = %merge
  ret i64 -1, !dbg !124

else5:                                            ; preds = %merge
  br label %merge6, !dbg !124

merge6:                                           ; preds = %else5
  %arg_max = alloca i64, align 8, !dbg !125
  %shmem_size7 = load i64, ptr %shmem_size, align 8, !dbg !125, !tbaa !5
  store i64 %shmem_size7, ptr %arg_max, align 8, !dbg !125, !tbaa !5
    #dbg_declare(ptr %arg_max, !117, !DIExpression(), !126)
  %shmem_size8 = load i64, ptr %shmem_size, align 8, !dbg !125, !tbaa !5
  %lt9 = icmp slt i64 2048, %shmem_size8, !dbg !125
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !125
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !125
  br i1 %cond11, label %then12, label %else13, !dbg !125

then12:                                           ; preds = %merge6
  store i64 2048, ptr %arg_max, align 8, !dbg !127, !tbaa !5
  br label %merge14, !dbg !127

else13:                                           ; preds = %merge6
  br label %merge14, !dbg !127

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ 2048, %then12 ], [ 0, %else13 ], !dbg !127
  %arg_max15 = load i64, ptr %arg_max, align 8, !dbg !127, !tbaa !5
  %lt16 = icmp slt i64 %arg_max15, 32, !dbg !127
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !127
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !127
  br i1 %cond18, label %then19, label %else20, !dbg !127

then19:                                           ; preds = %merge14
  ret i64 -1, !dbg !128

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !128

merge21:                                          ; preds = %else20
  %shmem_addr22 = load i64, ptr %shmem_addr, align 8, !dbg !128, !tbaa !5
  %add = add i64 %shmem_addr22, 0, !dbg !128
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !128
  store volatile i64 6216458703890629443, ptr %vstore.ptr, align 8, !dbg !128
  %shmem_addr23 = load i64, ptr %shmem_addr, align 8, !dbg !128, !tbaa !5
  %add24 = add i64 %shmem_addr23, 8, !dbg !128
  %fn_id25 = load i64, ptr %fn_id, align 8, !dbg !128, !tbaa !5
  %vstore.ptr26 = inttoptr i64 %add24 to ptr, !dbg !128
  store volatile i64 %fn_id25, ptr %vstore.ptr26, align 8, !dbg !128
  %shmem_addr27 = load i64, ptr %shmem_addr, align 8, !dbg !128, !tbaa !5
  %add28 = add i64 %shmem_addr27, 16, !dbg !128
  %args29 = load i64, ptr %args, align 8, !dbg !128, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %args29), !dbg !128
  %vstore.ptr30 = inttoptr i64 %add28 to ptr, !dbg !128
  store volatile i64 %tlen, ptr %vstore.ptr30, align 8, !dbg !128
  %shmem_addr31 = load i64, ptr %shmem_addr, align 8, !dbg !128, !tbaa !5
  %add32 = add i64 %shmem_addr31, 24, !dbg !128
  %vstore.ptr33 = inttoptr i64 %add32 to ptr, !dbg !128
  store volatile i64 0, ptr %vstore.ptr33, align 8, !dbg !128
  %shmem_size34 = load i64, ptr %shmem_size, align 8, !dbg !128, !tbaa !5
  %le = icmp sle i64 2056, %shmem_size34, !dbg !128
  %le.i64 = zext i1 %le to i64, !dbg !128
  %cond35 = trunc i64 %le.i64 to i1, !dbg !128
  br i1 %cond35, label %then36, label %else37, !dbg !128

then36:                                           ; preds = %merge21
  %shmem_addr39 = load i64, ptr %shmem_addr, align 8, !dbg !128, !tbaa !5
  %add40 = add i64 %shmem_addr39, 2048, !dbg !128
  %vstore.ptr41 = inttoptr i64 %add40 to ptr, !dbg !128
  store volatile i64 0, ptr %vstore.ptr41, align 8, !dbg !128
  br label %merge38, !dbg !128

else37:                                           ; preds = %merge21
  br label %merge38, !dbg !128

merge38:                                          ; preds = %else37, %then36
  %ifval42 = phi i64 [ 0, %then36 ], [ 0, %else37 ], !dbg !128
  %off = alloca i64, align 8, !dbg !129
  store i64 32, ptr %off, align 8, !dbg !129, !tbaa !5
    #dbg_declare(ptr %off, !118, !DIExpression(), !130)
  %i = alloca i64, align 8, !dbg !131
  store i64 0, ptr %i, align 8, !dbg !131, !tbaa !5
    #dbg_declare(ptr %i, !119, !DIExpression(), !132)
  %args43 = load i64, ptr %args, align 8, !dbg !133, !tbaa !5
  %tlen44 = call i64 @__typed_list_len(i64 %args43), !dbg !133
  %n = alloca i64, align 8, !dbg !133
  store i64 %tlen44, ptr %n, align 8, !dbg !133
    #dbg_declare(ptr %n, !120, !DIExpression(), !134)
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %merge59, %merge38
  %i45 = load i64, ptr %i, align 8, !dbg !135, !tbaa !5
  %lt46 = icmp slt i64 %i45, %tlen44, !dbg !135
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !135
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !135
  br i1 %cond48, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %args49 = load i64, ptr %args, align 8, !dbg !136, !tbaa !5
  %i50 = load i64, ptr %i, align 8, !dbg !136, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %args49, i64 %i50), !dbg !136
  %arg = alloca i64, align 8, !dbg !136
  store i64 %tget, ptr %arg, align 8, !dbg !136
    #dbg_declare(ptr %arg, !121, !DIExpression(), !137)
  %shmem_addr51 = load i64, ptr %shmem_addr, align 8, !dbg !138, !tbaa !5
  %arg_max52 = load i64, ptr %arg_max, align 8, !dbg !138, !tbaa !5
  %off53 = load i64, ptr %off, align 8, !dbg !138, !tbaa !5
  %call = call i64 @encode_one_arg(i64 %shmem_addr51, i64 %arg_max52, i64 %off53, i64 %tget), !dbg !138
  %next = alloca i64, align 8, !dbg !138
  store i64 %call, ptr %next, align 8, !dbg !138
    #dbg_declare(ptr %next, !122, !DIExpression(), !139)
  %lt54 = icmp slt i64 %call, 0, !dbg !138
  %lt.i6455 = zext i1 %lt54 to i64, !dbg !138
  %cond56 = trunc i64 %lt.i6455 to i1, !dbg !138
  br i1 %cond56, label %then57, label %else58, !dbg !138

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !140

then57:                                           ; preds = %while.body
  ret i64 %call, !dbg !141

else58:                                           ; preds = %while.body
  br label %merge59, !dbg !141

merge59:                                          ; preds = %else58
  store i64 %call, ptr %off, align 8, !dbg !142, !tbaa !5
  %i60 = load i64, ptr %i, align 8, !dbg !143, !tbaa !5
  %add61 = add i64 %i60, 1, !dbg !143
  store i64 %add61, ptr %i, align 8, !dbg !143, !tbaa !5
  br label %while.cond, !dbg !143
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @read_bytes(i64 %0, i64 %1, i64 %2) !dbg !144 {
entry:
  %shmem = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %shmem, align 8, !dbg !140
  %offset = alloca i64, align 8, !dbg !140
  store i64 %1, ptr %offset, align 8, !dbg !140
  %byte_len = alloca i64, align 8, !dbg !140
  store i64 %2, ptr %byte_len, align 8, !dbg !140
  %out = alloca i64, align 8, !dbg !154
  %call = call i64 @List.new(), !dbg !154
  store i64 %call, ptr %out, align 8, !dbg !154, !tbaa !5
    #dbg_declare(ptr %out, !146, !DIExpression(), !155)
  %w = alloca i64, align 8, !dbg !156
  store i64 0, ptr %w, align 8, !dbg !156, !tbaa !5
    #dbg_declare(ptr %w, !147, !DIExpression(), !157)
  %byte_len1 = load i64, ptr %byte_len, align 8, !dbg !158, !tbaa !5
  %call2 = call i64 @padded_words(i64 %byte_len1), !dbg !158
  %wcount = alloca i64, align 8, !dbg !158
  store i64 %call2, ptr %wcount, align 8, !dbg !158
    #dbg_declare(ptr %wcount, !148, !DIExpression(), !159)
  br label %while.cond, !dbg !160

while.cond:                                       ; preds = %while.end10, %entry
  %w3 = load i64, ptr %w, align 8, !dbg !160, !tbaa !5
  %lt = icmp slt i64 %w3, %call2, !dbg !160
  %lt.i64 = zext i1 %lt to i64, !dbg !160
  %cond = trunc i64 %lt.i64 to i1, !dbg !160
  br i1 %cond, label %while.body, label %while.end, !dbg !160

while.body:                                       ; preds = %while.cond
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !161, !tbaa !5
  %offset5 = load i64, ptr %offset, align 8, !dbg !161, !tbaa !5
  %add = add i64 %shmem4, %offset5, !dbg !161
  %w6 = load i64, ptr %w, align 8, !dbg !161, !tbaa !5
  %mul = mul i64 %w6, 8, !dbg !161
  %add7 = add i64 %add, %mul, !dbg !161
  %vload.ptr = inttoptr i64 %add7 to ptr, !dbg !161
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !161
  %word = alloca i64, align 8, !dbg !161
  store i64 %vload, ptr %word, align 8, !dbg !161
    #dbg_declare(ptr %word, !149, !DIExpression(), !162)
  %i = alloca i64, align 8, !dbg !163
  store i64 0, ptr %i, align 8, !dbg !163, !tbaa !5
    #dbg_declare(ptr %i, !150, !DIExpression(), !164)
  br label %while.cond8, !dbg !165

while.end:                                        ; preds = %while.cond
  %out31 = load i64, ptr %out, align 8, !dbg !166, !tbaa !5
  ret i64 %out31, !dbg !166

while.cond8:                                      ; preds = %merge, %while.body
  %i11 = load i64, ptr %i, align 8, !dbg !165, !tbaa !5
  %lt12 = icmp slt i64 %i11, 8, !dbg !165
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !165
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !165
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !165

while.body9:                                      ; preds = %while.cond8
  %w15 = load i64, ptr %w, align 8, !dbg !167, !tbaa !5
  %mul16 = mul i64 %w15, 8, !dbg !167
  %i17 = load i64, ptr %i, align 8, !dbg !167, !tbaa !5
  %add18 = add i64 %mul16, %i17, !dbg !167
  %idx = alloca i64, align 8, !dbg !167
  store i64 %add18, ptr %idx, align 8, !dbg !167
    #dbg_declare(ptr %idx, !151, !DIExpression(), !168)
  %byte_len19 = load i64, ptr %byte_len, align 8, !dbg !167, !tbaa !5
  %lt20 = icmp slt i64 %add18, %byte_len19, !dbg !167
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !167
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !167
  br i1 %cond22, label %then, label %else, !dbg !167

while.end10:                                      ; preds = %while.cond8
  %w29 = load i64, ptr %w, align 8, !dbg !169, !tbaa !5
  %add30 = add i64 %w29, 1, !dbg !169
  store i64 %add30, ptr %w, align 8, !dbg !169, !tbaa !5
  br label %while.cond, !dbg !169

then:                                             ; preds = %while.body9
  %i23 = load i64, ptr %i, align 8, !dbg !170, !tbaa !5
  %mul24 = mul i64 %i23, 8, !dbg !170
  %sh = alloca i64, align 8, !dbg !170
  store i64 %mul24, ptr %sh, align 8, !dbg !170
    #dbg_declare(ptr %sh, !152, !DIExpression(), !171)
  %shr = ashr i64 %vload, %mul24, !dbg !172
  %and = and i64 %shr, 255, !dbg !172
  %b = alloca i64, align 8, !dbg !172
  store i64 %and, ptr %b, align 8, !dbg !172
    #dbg_declare(ptr %b, !153, !DIExpression(), !173)
  %out25 = load i64, ptr %out, align 8, !dbg !172, !tbaa !5
  %call26 = call i64 @List.push(i64 %out25, i64 %and), !dbg !172
  br label %merge, !dbg !172

else:                                             ; preds = %while.body9
  br label %merge, !dbg !172

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call26, %then ], [ 0, %else ], !dbg !172
  %i27 = load i64, ptr %i, align 8, !dbg !174, !tbaa !5
  %add28 = add i64 %i27, 1, !dbg !174
  store i64 %add28, ptr %i, align 8, !dbg !174, !tbaa !5
  br label %while.cond8, !dbg !174
}

declare i64 @List.push(i64, i64)

define i64 @DecodeOneOutcome.__field_get_error_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !166
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !166
  %error_code = load i64, ptr %f.ptr, align 8, !dbg !166
  ret i64 %error_code, !dbg !166
}

define i64 @DecodeOneOutcome.__field_set_error_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !166
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !166
  store i64 %1, ptr %f.ptr, align 8, !dbg !166
  ret i64 0, !dbg !166
}

define i64 @DecodeOneOutcome.__field_get_tag(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !166
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !166
  %tag = load i64, ptr %f.ptr, align 8, !dbg !166
  ret i64 %tag, !dbg !166
}

define i64 @DecodeOneOutcome.__field_set_tag(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !166
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !166
  store i64 %1, ptr %f.ptr, align 8, !dbg !166
  ret i64 0, !dbg !166
}

define i64 @DecodeOneOutcome.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !166
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !166
  %value = load i64, ptr %f.ptr, align 8, !dbg !166
  ret i64 %value, !dbg !166
}

define i64 @DecodeOneOutcome.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !166
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !166
  store i64 %1, ptr %f.ptr, align 8, !dbg !166
  ret i64 0, !dbg !166
}

define i64 @DecodeOneOutcome.__field_get_data(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !166
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !166
  %data = load i64, ptr %f.ptr, align 8, !dbg !166
  ret i64 %data, !dbg !166
}

define i64 @DecodeOneOutcome.__field_set_data(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !166
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !166
  store i64 %1, ptr %f.ptr, align 8, !dbg !166
  ret i64 0, !dbg !166
}

define i64 @DecodeOneOutcome.__field_get_new_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !166
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !166
  %new_offset = load i64, ptr %f.ptr, align 8, !dbg !166
  ret i64 %new_offset, !dbg !166
}

define i64 @DecodeOneOutcome.__field_set_new_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !166
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !166
  store i64 %1, ptr %f.ptr, align 8, !dbg !166
  ret i64 0, !dbg !166
}

define i64 @decode_one_outcome_err(i64 %0) !dbg !175 {
entry:
  %code = alloca i64, align 8, !dbg !166
  store i64 %0, ptr %code, align 8, !dbg !166
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !176
  %code1 = load i64, ptr %code, align 8, !dbg !176, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !176
  store i64 %code1, ptr %field, align 8, !dbg !176
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !176
  store i64 3, ptr %field2, align 8, !dbg !176
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !176
  store i64 0, ptr %field3, align 8, !dbg !176
  %call = call i64 @List.new(), !dbg !176
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !176
  store i64 %call, ptr %field4, align 8, !dbg !176
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !176
  store i64 0, ptr %field5, align 8, !dbg !176
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !176
  ret i64 %struct.i64, !dbg !176
}

define i64 @decode_one_record(i64 %0, i64 %1, i64 %2) !dbg !177 {
entry:
  %shmem = alloca i64, align 8, !dbg !176
  store i64 %0, ptr %shmem, align 8, !dbg !176
  %max = alloca i64, align 8, !dbg !176
  store i64 %1, ptr %max, align 8, !dbg !176
  %off = alloca i64, align 8, !dbg !176
  store i64 %2, ptr %off, align 8, !dbg !176
  %off1 = load i64, ptr %off, align 8, !dbg !176, !tbaa !5
  %add = add i64 %off1, 8, !dbg !176
  %max2 = load i64, ptr %max, align 8, !dbg !176, !tbaa !5
  %gt = icmp sgt i64 %add, %max2, !dbg !176
  %gt.i64 = zext i1 %gt to i64, !dbg !176
  %cond = trunc i64 %gt.i64 to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  %call = call i64 @decode_one_outcome_err(i64 -1), !dbg !185
  ret i64 %call, !dbg !185

else:                                             ; preds = %entry
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  %shmem3 = load i64, ptr %shmem, align 8, !dbg !186, !tbaa !5
  %off4 = load i64, ptr %off, align 8, !dbg !186, !tbaa !5
  %add5 = add i64 %shmem3, %off4, !dbg !186
  %vload.ptr = inttoptr i64 %add5 to ptr, !dbg !186
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !186
  %tag = alloca i64, align 8, !dbg !186
  store i64 %vload, ptr %tag, align 8, !dbg !186
    #dbg_declare(ptr %tag, !179, !DIExpression(), !187)
  %cursor = alloca i64, align 8, !dbg !188
  %off6 = load i64, ptr %off, align 8, !dbg !188, !tbaa !5
  %add7 = add i64 %off6, 8, !dbg !188
  store i64 %add7, ptr %cursor, align 8, !dbg !188, !tbaa !5
    #dbg_declare(ptr %cursor, !180, !DIExpression(), !189)
  %eq = icmp eq i64 %vload, 3, !dbg !188
  %eq.i64 = zext i1 %eq to i64, !dbg !188
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !188
  br i1 %cond8, label %then9, label %else10, !dbg !188

then9:                                            ; preds = %merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !190
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !190
  store i64 0, ptr %field, align 8, !dbg !190
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !190
  store i64 3, ptr %field12, align 8, !dbg !190
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !190
  store i64 0, ptr %field13, align 8, !dbg !190
  %call14 = call i64 @List.new(), !dbg !190
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !190
  store i64 %call14, ptr %field15, align 8, !dbg !190
  %cursor16 = load i64, ptr %cursor, align 8, !dbg !190, !tbaa !5
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !190
  store i64 %cursor16, ptr %field17, align 8, !dbg !190
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !190
  ret i64 %struct.i64, !dbg !190

else10:                                           ; preds = %merge
  br label %merge11, !dbg !190

merge11:                                          ; preds = %else10
  %ne = icmp ne i64 %vload, 0, !dbg !190
  %ne.i64 = zext i1 %ne to i64, !dbg !190
  %and.l = trunc i64 %ne.i64 to i1, !dbg !190
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !190

and.rhs:                                          ; preds = %merge11
  %ne18 = icmp ne i64 %vload, 1, !dbg !190
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !190
  %and.r = trunc i64 %ne.i6419 to i1, !dbg !190
  br label %and.merge, !dbg !190

and.merge:                                        ; preds = %and.rhs, %merge11
  %and = phi i64 [ 0, %merge11 ], [ %ne.i6419, %and.rhs ], !dbg !190
  %and.l20 = trunc i64 %and to i1, !dbg !190
  br i1 %and.l20, label %and.rhs21, label %and.merge22, !dbg !190

and.rhs21:                                        ; preds = %and.merge
  %ne23 = icmp ne i64 %vload, 2, !dbg !190
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !190
  %and.r25 = trunc i64 %ne.i6424 to i1, !dbg !190
  br label %and.merge22, !dbg !190

and.merge22:                                      ; preds = %and.rhs21, %and.merge
  %and26 = phi i64 [ 0, %and.merge ], [ %ne.i6424, %and.rhs21 ], !dbg !190
  %cond27 = trunc i64 %and26 to i1, !dbg !190
  br i1 %cond27, label %then28, label %else29, !dbg !190

then28:                                           ; preds = %and.merge22
  %call31 = call i64 @decode_one_outcome_err(i64 -3), !dbg !191
  ret i64 %call31, !dbg !191

else29:                                           ; preds = %and.merge22
  br label %merge30, !dbg !191

merge30:                                          ; preds = %else29
  %cursor32 = load i64, ptr %cursor, align 8, !dbg !191, !tbaa !5
  %add33 = add i64 %cursor32, 8, !dbg !191
  %max34 = load i64, ptr %max, align 8, !dbg !191, !tbaa !5
  %gt35 = icmp sgt i64 %add33, %max34, !dbg !191
  %gt.i6436 = zext i1 %gt35 to i64, !dbg !191
  %cond37 = trunc i64 %gt.i6436 to i1, !dbg !191
  br i1 %cond37, label %then38, label %else39, !dbg !191

then38:                                           ; preds = %merge30
  %call41 = call i64 @decode_one_outcome_err(i64 -1), !dbg !192
  ret i64 %call41, !dbg !192

else39:                                           ; preds = %merge30
  br label %merge40, !dbg !192

merge40:                                          ; preds = %else39
  %shmem42 = load i64, ptr %shmem, align 8, !dbg !193, !tbaa !5
  %cursor43 = load i64, ptr %cursor, align 8, !dbg !193, !tbaa !5
  %add44 = add i64 %shmem42, %cursor43, !dbg !193
  %vload.ptr45 = inttoptr i64 %add44 to ptr, !dbg !193
  %vload46 = load volatile i64, ptr %vload.ptr45, align 8, !dbg !193
  %value = alloca i64, align 8, !dbg !193
  store i64 %vload46, ptr %value, align 8, !dbg !193
    #dbg_declare(ptr %value, !181, !DIExpression(), !194)
  %cursor47 = load i64, ptr %cursor, align 8, !dbg !195, !tbaa !5
  %add48 = add i64 %cursor47, 8, !dbg !195
  store i64 %add48, ptr %cursor, align 8, !dbg !195, !tbaa !5
  %data = alloca i64, align 8, !dbg !196
  %call49 = call i64 @List.new(), !dbg !196
  store i64 %call49, ptr %data, align 8, !dbg !196, !tbaa !5
    #dbg_declare(ptr %data, !182, !DIExpression(), !197)
  %eq50 = icmp eq i64 %vload, 2, !dbg !196
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !196
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !196
  br i1 %cond52, label %then53, label %else54, !dbg !196

then53:                                           ; preds = %merge40
  %max56 = load i64, ptr %max, align 8, !dbg !198, !tbaa !5
  %cursor57 = load i64, ptr %cursor, align 8, !dbg !198, !tbaa !5
  %sub = sub i64 %max56, %cursor57, !dbg !198
  %remaining = alloca i64, align 8, !dbg !198
  store i64 %sub, ptr %remaining, align 8, !dbg !198
    #dbg_declare(ptr %remaining, !183, !DIExpression(), !199)
  %call58 = call i64 @safe_padded_bytes(i64 %vload46, i64 %sub), !dbg !200
  %pad = alloca i64, align 8, !dbg !200
  store i64 %call58, ptr %pad, align 8, !dbg !200
    #dbg_declare(ptr %pad, !184, !DIExpression(), !201)
  %lt = icmp slt i64 %call58, 0, !dbg !200
  %lt.i64 = zext i1 %lt to i64, !dbg !200
  %cond59 = trunc i64 %lt.i64 to i1, !dbg !200
  br i1 %cond59, label %then60, label %else61, !dbg !200

else54:                                           ; preds = %merge40
  br label %merge55, !dbg !202

merge55:                                          ; preds = %else54, %merge62
  %ifval = phi i64 [ %add68, %merge62 ], [ 0, %else54 ], !dbg !202
  %struct69 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !203
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 0, !dbg !203
  store i64 0, ptr %field70, align 8, !dbg !203
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 1, !dbg !203
  store i64 %vload, ptr %field71, align 8, !dbg !203
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 2, !dbg !203
  store i64 %vload46, ptr %field72, align 8, !dbg !203
  %data73 = load i64, ptr %data, align 8, !dbg !203, !tbaa !5
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 3, !dbg !203
  store i64 %data73, ptr %field74, align 8, !dbg !203
  %cursor75 = load i64, ptr %cursor, align 8, !dbg !203, !tbaa !5
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 4, !dbg !203
  store i64 %cursor75, ptr %field76, align 8, !dbg !203
  %struct.i6477 = ptrtoint ptr %struct69 to i64, !dbg !203
  ret i64 %struct.i6477, !dbg !203

then60:                                           ; preds = %then53
  %call63 = call i64 @decode_one_outcome_err(i64 %call58), !dbg !204
  ret i64 %call63, !dbg !204

else61:                                           ; preds = %then53
  br label %merge62, !dbg !204

merge62:                                          ; preds = %else61
  %shmem64 = load i64, ptr %shmem, align 8, !dbg !205, !tbaa !5
  %cursor65 = load i64, ptr %cursor, align 8, !dbg !205, !tbaa !5
  %call66 = call i64 @read_bytes(i64 %shmem64, i64 %cursor65, i64 %vload46), !dbg !205
  store i64 %call66, ptr %data, align 8, !dbg !205, !tbaa !5
  %cursor67 = load i64, ptr %cursor, align 8, !dbg !202, !tbaa !5
  %add68 = add i64 %cursor67, %call58, !dbg !202
  store i64 %add68, ptr %cursor, align 8, !dbg !202, !tbaa !5
  br label %merge55, !dbg !202
}

define i64 @marshal_decode_result(i64 %0, i64 %1) !dbg !206 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !203
  store i64 %0, ptr %shmem_addr, align 8, !dbg !203
  %shmem_size = alloca i64, align 8, !dbg !203
  store i64 %1, ptr %shmem_size, align 8, !dbg !203
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !203, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !203
  %eq.i64 = zext i1 %eq to i64, !dbg !203
  %cond = trunc i64 %eq.i64 to i1, !dbg !203
  br i1 %cond, label %then, label %else, !dbg !203

then:                                             ; preds = %entry
  %call = call i64 @marshal_result_err(i64 -6), !dbg !217
  ret i64 %call, !dbg !217

else:                                             ; preds = %entry
  br label %merge, !dbg !217

merge:                                            ; preds = %else
  %shmem_size2 = load i64, ptr %shmem_size, align 8, !dbg !217, !tbaa !5
  %lt = icmp slt i64 %shmem_size2, 2072, !dbg !217
  %lt.i64 = zext i1 %lt to i64, !dbg !217
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !217
  br i1 %cond3, label %then4, label %else5, !dbg !217

then4:                                            ; preds = %merge
  %call7 = call i64 @marshal_result_err(i64 -1), !dbg !218
  ret i64 %call7, !dbg !218

else5:                                            ; preds = %merge
  br label %merge6, !dbg !218

merge6:                                           ; preds = %else5
  %shmem_addr8 = load i64, ptr %shmem_addr, align 8, !dbg !219, !tbaa !5
  %add = add i64 %shmem_addr8, 24, !dbg !219
  %vload.ptr = inttoptr i64 %add to ptr, !dbg !219
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !219
  %status = alloca i64, align 8, !dbg !219
  store i64 %vload, ptr %status, align 8, !dbg !219
    #dbg_declare(ptr %status, !208, !DIExpression(), !220)
  %ne = icmp ne i64 %vload, 0, !dbg !219
  %ne.i64 = zext i1 %ne to i64, !dbg !219
  %cond9 = trunc i64 %ne.i64 to i1, !dbg !219
  br i1 %cond9, label %then10, label %else11, !dbg !219

then10:                                           ; preds = %merge6
  %call13 = call i64 @marshal_result_err(i64 -4), !dbg !221
  ret i64 %call13, !dbg !221

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !221

merge12:                                          ; preds = %else11
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !222, !tbaa !5
  %add15 = add i64 %shmem_addr14, 2048, !dbg !222
  %vload.ptr16 = inttoptr i64 %add15 to ptr, !dbg !222
  %vload17 = load volatile i64, ptr %vload.ptr16, align 8, !dbg !222
  %reply_magic = alloca i64, align 8, !dbg !222
  store i64 %vload17, ptr %reply_magic, align 8, !dbg !222
    #dbg_declare(ptr %reply_magic, !209, !DIExpression(), !223)
  %ne18 = icmp ne i64 %vload17, 6216458703890629444, !dbg !222
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !222
  %cond20 = trunc i64 %ne.i6419 to i1, !dbg !222
  br i1 %cond20, label %then21, label %else22, !dbg !222

then21:                                           ; preds = %merge12
  %call24 = call i64 @marshal_result_err(i64 -5), !dbg !224
  ret i64 %call24, !dbg !224

else22:                                           ; preds = %merge12
  br label %merge23, !dbg !224

merge23:                                          ; preds = %else22
  %shmem_addr25 = load i64, ptr %shmem_addr, align 8, !dbg !225, !tbaa !5
  %add26 = add i64 %shmem_addr25, 2048, !dbg !225
  %add27 = add i64 %add26, 8, !dbg !225
  %vload.ptr28 = inttoptr i64 %add27 to ptr, !dbg !225
  %vload29 = load volatile i64, ptr %vload.ptr28, align 8, !dbg !225
  %result_count = alloca i64, align 8, !dbg !225
  store i64 %vload29, ptr %result_count, align 8, !dbg !225
    #dbg_declare(ptr %result_count, !210, !DIExpression(), !226)
  %eq30 = icmp eq i64 %vload29, 0, !dbg !225
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !225
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !225
  br i1 %cond32, label %then33, label %else34, !dbg !225

then33:                                           ; preds = %merge23
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !227
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !227
  store i64 0, ptr %field, align 8, !dbg !227
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !227
  store i64 3, ptr %field36, align 8, !dbg !227
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !227
  store i64 0, ptr %field37, align 8, !dbg !227
  %call38 = call i64 @List.new(), !dbg !227
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !227
  store i64 %call38, ptr %field39, align 8, !dbg !227
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !227
  ret i64 %struct.i64, !dbg !227

else34:                                           ; preds = %merge23
  br label %merge35, !dbg !227

merge35:                                          ; preds = %else34
  %off = alloca i64, align 8, !dbg !228
  store i64 2064, ptr %off, align 8, !dbg !228, !tbaa !5
    #dbg_declare(ptr %off, !211, !DIExpression(), !229)
  %off40 = load i64, ptr %off, align 8, !dbg !228, !tbaa !5
  %add41 = add i64 %off40, 8, !dbg !228
  %shmem_size42 = load i64, ptr %shmem_size, align 8, !dbg !228, !tbaa !5
  %gt = icmp sgt i64 %add41, %shmem_size42, !dbg !228
  %gt.i64 = zext i1 %gt to i64, !dbg !228
  %cond43 = trunc i64 %gt.i64 to i1, !dbg !228
  br i1 %cond43, label %then44, label %else45, !dbg !228

then44:                                           ; preds = %merge35
  %call47 = call i64 @marshal_result_err(i64 -1), !dbg !230
  ret i64 %call47, !dbg !230

else45:                                           ; preds = %merge35
  br label %merge46, !dbg !230

merge46:                                          ; preds = %else45
  %shmem_addr48 = load i64, ptr %shmem_addr, align 8, !dbg !231, !tbaa !5
  %off49 = load i64, ptr %off, align 8, !dbg !231, !tbaa !5
  %add50 = add i64 %shmem_addr48, %off49, !dbg !231
  %vload.ptr51 = inttoptr i64 %add50 to ptr, !dbg !231
  %vload52 = load volatile i64, ptr %vload.ptr51, align 8, !dbg !231
  %tag = alloca i64, align 8, !dbg !231
  store i64 %vload52, ptr %tag, align 8, !dbg !231
    #dbg_declare(ptr %tag, !212, !DIExpression(), !232)
  %off53 = load i64, ptr %off, align 8, !dbg !233, !tbaa !5
  %add54 = add i64 %off53, 8, !dbg !233
  store i64 %add54, ptr %off, align 8, !dbg !233, !tbaa !5
  %eq55 = icmp eq i64 %vload52, 3, !dbg !233
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !233
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !233
  br i1 %cond57, label %then58, label %else59, !dbg !233

then58:                                           ; preds = %merge46
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !234
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !234
  store i64 0, ptr %field62, align 8, !dbg !234
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !234
  store i64 3, ptr %field63, align 8, !dbg !234
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 2, !dbg !234
  store i64 0, ptr %field64, align 8, !dbg !234
  %call65 = call i64 @List.new(), !dbg !234
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 3, !dbg !234
  store i64 %call65, ptr %field66, align 8, !dbg !234
  %struct.i6467 = ptrtoint ptr %struct61 to i64, !dbg !234
  ret i64 %struct.i6467, !dbg !234

else59:                                           ; preds = %merge46
  br label %merge60, !dbg !234

merge60:                                          ; preds = %else59
  %ne68 = icmp ne i64 %vload52, 0, !dbg !234
  %ne.i6469 = zext i1 %ne68 to i64, !dbg !234
  %and.l = trunc i64 %ne.i6469 to i1, !dbg !234
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !234

and.rhs:                                          ; preds = %merge60
  %ne70 = icmp ne i64 %vload52, 1, !dbg !234
  %ne.i6471 = zext i1 %ne70 to i64, !dbg !234
  %and.r = trunc i64 %ne.i6471 to i1, !dbg !234
  br label %and.merge, !dbg !234

and.merge:                                        ; preds = %and.rhs, %merge60
  %and = phi i64 [ 0, %merge60 ], [ %ne.i6471, %and.rhs ], !dbg !234
  %and.l72 = trunc i64 %and to i1, !dbg !234
  br i1 %and.l72, label %and.rhs73, label %and.merge74, !dbg !234

and.rhs73:                                        ; preds = %and.merge
  %ne75 = icmp ne i64 %vload52, 2, !dbg !234
  %ne.i6476 = zext i1 %ne75 to i64, !dbg !234
  %and.r77 = trunc i64 %ne.i6476 to i1, !dbg !234
  br label %and.merge74, !dbg !234

and.merge74:                                      ; preds = %and.rhs73, %and.merge
  %and78 = phi i64 [ 0, %and.merge ], [ %ne.i6476, %and.rhs73 ], !dbg !234
  %cond79 = trunc i64 %and78 to i1, !dbg !234
  br i1 %cond79, label %then80, label %else81, !dbg !234

then80:                                           ; preds = %and.merge74
  %call83 = call i64 @marshal_result_err(i64 -3), !dbg !235
  ret i64 %call83, !dbg !235

else81:                                           ; preds = %and.merge74
  br label %merge82, !dbg !235

merge82:                                          ; preds = %else81
  %off84 = load i64, ptr %off, align 8, !dbg !235, !tbaa !5
  %add85 = add i64 %off84, 8, !dbg !235
  %shmem_size86 = load i64, ptr %shmem_size, align 8, !dbg !235, !tbaa !5
  %gt87 = icmp sgt i64 %add85, %shmem_size86, !dbg !235
  %gt.i6488 = zext i1 %gt87 to i64, !dbg !235
  %cond89 = trunc i64 %gt.i6488 to i1, !dbg !235
  br i1 %cond89, label %then90, label %else91, !dbg !235

then90:                                           ; preds = %merge82
  %call93 = call i64 @marshal_result_err(i64 -1), !dbg !236
  ret i64 %call93, !dbg !236

else91:                                           ; preds = %merge82
  br label %merge92, !dbg !236

merge92:                                          ; preds = %else91
  %shmem_addr94 = load i64, ptr %shmem_addr, align 8, !dbg !237, !tbaa !5
  %off95 = load i64, ptr %off, align 8, !dbg !237, !tbaa !5
  %add96 = add i64 %shmem_addr94, %off95, !dbg !237
  %vload.ptr97 = inttoptr i64 %add96 to ptr, !dbg !237
  %vload98 = load volatile i64, ptr %vload.ptr97, align 8, !dbg !237
  %value = alloca i64, align 8, !dbg !237
  store i64 %vload98, ptr %value, align 8, !dbg !237
    #dbg_declare(ptr %value, !213, !DIExpression(), !238)
  %off99 = load i64, ptr %off, align 8, !dbg !239, !tbaa !5
  %add100 = add i64 %off99, 8, !dbg !239
  store i64 %add100, ptr %off, align 8, !dbg !239, !tbaa !5
  %data = alloca i64, align 8, !dbg !240
  %call101 = call i64 @List.new(), !dbg !240
  store i64 %call101, ptr %data, align 8, !dbg !240, !tbaa !5
    #dbg_declare(ptr %data, !214, !DIExpression(), !241)
  %eq102 = icmp eq i64 %vload52, 2, !dbg !240
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !240
  %cond104 = trunc i64 %eq.i64103 to i1, !dbg !240
  br i1 %cond104, label %then105, label %else106, !dbg !240

then105:                                          ; preds = %merge92
  %shmem_size108 = load i64, ptr %shmem_size, align 8, !dbg !242, !tbaa !5
  %off109 = load i64, ptr %off, align 8, !dbg !242, !tbaa !5
  %sub = sub i64 %shmem_size108, %off109, !dbg !242
  %remaining = alloca i64, align 8, !dbg !242
  store i64 %sub, ptr %remaining, align 8, !dbg !242
    #dbg_declare(ptr %remaining, !215, !DIExpression(), !243)
  %call110 = call i64 @safe_padded_bytes(i64 %vload98, i64 %sub), !dbg !244
  %pad_i = alloca i64, align 8, !dbg !244
  store i64 %call110, ptr %pad_i, align 8, !dbg !244
    #dbg_declare(ptr %pad_i, !216, !DIExpression(), !245)
  %lt111 = icmp slt i64 %call110, 0, !dbg !244
  %lt.i64112 = zext i1 %lt111 to i64, !dbg !244
  %cond113 = trunc i64 %lt.i64112 to i1, !dbg !244
  br i1 %cond113, label %then114, label %else115, !dbg !244

else106:                                          ; preds = %merge92
  br label %merge107, !dbg !246

merge107:                                         ; preds = %else106, %merge116
  %ifval = phi i64 [ %call120, %merge116 ], [ 0, %else106 ], !dbg !246
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !247
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !247
  store i64 0, ptr %field122, align 8, !dbg !247
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !247
  store i64 %vload52, ptr %field123, align 8, !dbg !247
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !247
  store i64 %vload98, ptr %field124, align 8, !dbg !247
  %data125 = load i64, ptr %data, align 8, !dbg !247, !tbaa !5
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 3, !dbg !247
  store i64 %data125, ptr %field126, align 8, !dbg !247
  %struct.i64127 = ptrtoint ptr %struct121 to i64, !dbg !247
  ret i64 %struct.i64127, !dbg !247

then114:                                          ; preds = %then105
  %call117 = call i64 @marshal_result_err(i64 %call110), !dbg !248
  ret i64 %call117, !dbg !248

else115:                                          ; preds = %then105
  br label %merge116, !dbg !248

merge116:                                         ; preds = %else115
  %shmem_addr118 = load i64, ptr %shmem_addr, align 8, !dbg !246, !tbaa !5
  %off119 = load i64, ptr %off, align 8, !dbg !246, !tbaa !5
  %call120 = call i64 @read_bytes(i64 %shmem_addr118, i64 %off119, i64 %vload98), !dbg !246
  store i64 %call120, ptr %data, align 8, !dbg !246, !tbaa !5
  br label %merge107, !dbg !246
}

define i64 @marshal_test_write_u64_reply(i64 %0, i64 %1) !dbg !249 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !247
  store i64 %0, ptr %shmem_addr, align 8, !dbg !247
  %value = alloca i64, align 8, !dbg !247
  store i64 %1, ptr %value, align 8, !dbg !247
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !247, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !247
  %eq.i64 = zext i1 %eq to i64, !dbg !247
  %cond = trunc i64 %eq.i64 to i1, !dbg !247
  br i1 %cond, label %then, label %else, !dbg !247

then:                                             ; preds = %entry
  ret i64 0, !dbg !250

else:                                             ; preds = %entry
  br label %merge, !dbg !250

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !250, !tbaa !5
  %add = add i64 %shmem_addr2, 24, !dbg !250
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !250
  store volatile i64 0, ptr %vstore.ptr, align 8, !dbg !250
  %shmem_addr3 = load i64, ptr %shmem_addr, align 8, !dbg !250, !tbaa !5
  %add4 = add i64 %shmem_addr3, 2048, !dbg !250
  %vstore.ptr5 = inttoptr i64 %add4 to ptr, !dbg !250
  store volatile i64 6216458703890629444, ptr %vstore.ptr5, align 8, !dbg !250
  %shmem_addr6 = load i64, ptr %shmem_addr, align 8, !dbg !250, !tbaa !5
  %add7 = add i64 %shmem_addr6, 2048, !dbg !250
  %add8 = add i64 %add7, 8, !dbg !250
  %vstore.ptr9 = inttoptr i64 %add8 to ptr, !dbg !250
  store volatile i64 1, ptr %vstore.ptr9, align 8, !dbg !250
  %shmem_addr10 = load i64, ptr %shmem_addr, align 8, !dbg !250, !tbaa !5
  %add11 = add i64 %shmem_addr10, 2048, !dbg !250
  %add12 = add i64 %add11, 16, !dbg !250
  %vstore.ptr13 = inttoptr i64 %add12 to ptr, !dbg !250
  store volatile i64 0, ptr %vstore.ptr13, align 8, !dbg !250
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !250, !tbaa !5
  %add15 = add i64 %shmem_addr14, 2048, !dbg !250
  %add16 = add i64 %add15, 24, !dbg !250
  %value17 = load i64, ptr %value, align 8, !dbg !250, !tbaa !5
  %vstore.ptr18 = inttoptr i64 %add16 to ptr, !dbg !250
  store volatile i64 %value17, ptr %vstore.ptr18, align 8, !dbg !250
  ret i64 0, !dbg !250
}

define i64 @marshal_test_write_bytes_reply(i64 %0, i64 %1) !dbg !251 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !250
  store i64 %0, ptr %shmem_addr, align 8, !dbg !250
  %data = alloca i64, align 8, !dbg !250
  store i64 %1, ptr %data, align 8, !dbg !250
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !250, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !250
  %eq.i64 = zext i1 %eq to i64, !dbg !250
  %cond = trunc i64 %eq.i64 to i1, !dbg !250
  br i1 %cond, label %then, label %else, !dbg !250

then:                                             ; preds = %entry
  ret i64 0, !dbg !256

else:                                             ; preds = %entry
  br label %merge, !dbg !256

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !256, !tbaa !5
  %add = add i64 %shmem_addr2, 24, !dbg !256
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !256
  store volatile i64 0, ptr %vstore.ptr, align 8, !dbg !256
  %shmem_addr3 = load i64, ptr %shmem_addr, align 8, !dbg !256, !tbaa !5
  %add4 = add i64 %shmem_addr3, 2048, !dbg !256
  %vstore.ptr5 = inttoptr i64 %add4 to ptr, !dbg !256
  store volatile i64 6216458703890629444, ptr %vstore.ptr5, align 8, !dbg !256
  %shmem_addr6 = load i64, ptr %shmem_addr, align 8, !dbg !256, !tbaa !5
  %add7 = add i64 %shmem_addr6, 2048, !dbg !256
  %add8 = add i64 %add7, 8, !dbg !256
  %vstore.ptr9 = inttoptr i64 %add8 to ptr, !dbg !256
  store volatile i64 1, ptr %vstore.ptr9, align 8, !dbg !256
  %shmem_addr10 = load i64, ptr %shmem_addr, align 8, !dbg !256, !tbaa !5
  %add11 = add i64 %shmem_addr10, 2048, !dbg !256
  %add12 = add i64 %add11, 16, !dbg !256
  %vstore.ptr13 = inttoptr i64 %add12 to ptr, !dbg !256
  store volatile i64 2, ptr %vstore.ptr13, align 8, !dbg !256
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !256, !tbaa !5
  %add15 = add i64 %shmem_addr14, 2048, !dbg !256
  %add16 = add i64 %add15, 24, !dbg !256
  %data17 = load i64, ptr %data, align 8, !dbg !256, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %data17), !dbg !256
  %vstore.ptr18 = inttoptr i64 %add16 to ptr, !dbg !256
  store volatile i64 %tlen, ptr %vstore.ptr18, align 8, !dbg !256
  %w = alloca i64, align 8, !dbg !257
  store i64 0, ptr %w, align 8, !dbg !257, !tbaa !5
    #dbg_declare(ptr %w, !253, !DIExpression(), !258)
  %data19 = load i64, ptr %data, align 8, !dbg !259, !tbaa !5
  %tlen20 = call i64 @__typed_list_len(i64 %data19), !dbg !259
  %call = call i64 @padded_words(i64 %tlen20), !dbg !259
  %wcount = alloca i64, align 8, !dbg !259
  store i64 %call, ptr %wcount, align 8, !dbg !259
    #dbg_declare(ptr %wcount, !254, !DIExpression(), !260)
  br label %while.cond, !dbg !261

while.cond:                                       ; preds = %while.body, %merge
  %w21 = load i64, ptr %w, align 8, !dbg !261, !tbaa !5
  %lt = icmp slt i64 %w21, %call, !dbg !261
  %lt.i64 = zext i1 %lt to i64, !dbg !261
  %cond22 = trunc i64 %lt.i64 to i1, !dbg !261
  br i1 %cond22, label %while.body, label %while.end, !dbg !261

while.body:                                       ; preds = %while.cond
  %data23 = load i64, ptr %data, align 8, !dbg !262, !tbaa !5
  %ref = load ptr, ptr %data, align 8, !dbg !262, !tbaa !263
  %w24 = load i64, ptr %w, align 8, !dbg !262, !tbaa !5
  %mul = mul i64 %w24, 8, !dbg !262
  %call25 = call i64 @pack_word(ptr %ref, i64 %mul), !dbg !262
  %word = alloca i64, align 8, !dbg !262
  store i64 %call25, ptr %word, align 8, !dbg !262
    #dbg_declare(ptr %word, !255, !DIExpression(), !265)
  %shmem_addr26 = load i64, ptr %shmem_addr, align 8, !dbg !262, !tbaa !5
  %add27 = add i64 %shmem_addr26, 2048, !dbg !262
  %add28 = add i64 %add27, 32, !dbg !262
  %w29 = load i64, ptr %w, align 8, !dbg !262, !tbaa !5
  %mul30 = mul i64 %w29, 8, !dbg !262
  %add31 = add i64 %add28, %mul30, !dbg !262
  %vstore.ptr32 = inttoptr i64 %add31 to ptr, !dbg !262
  store volatile i64 %call25, ptr %vstore.ptr32, align 8, !dbg !262
  %w33 = load i64, ptr %w, align 8, !dbg !266, !tbaa !5
  %add34 = add i64 %w33, 1, !dbg !266
  store i64 %add34, ptr %w, align 8, !dbg !266, !tbaa !5
  br label %while.cond, !dbg !266

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !266
}

define i64 @marshal_test_corrupt_reply_magic(i64 %0) !dbg !267 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !266
  store i64 %0, ptr %shmem_addr, align 8, !dbg !266
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !266, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !266
  %eq.i64 = zext i1 %eq to i64, !dbg !266
  %cond = trunc i64 %eq.i64 to i1, !dbg !266
  br i1 %cond, label %then, label %else, !dbg !266

then:                                             ; preds = %entry
  ret i64 0, !dbg !268

else:                                             ; preds = %entry
  br label %merge, !dbg !268

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !268, !tbaa !5
  %add = add i64 %shmem_addr2, 2048, !dbg !268
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !268
  store volatile i64 3735928559, ptr %vstore.ptr, align 8, !dbg !268
  ret i64 0, !dbg !268
}

define i64 @marshal_test_read_magic(i64 %0) !dbg !269 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !268
  store i64 %0, ptr %shmem_addr, align 8, !dbg !268
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !268, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !268
  %eq.i64 = zext i1 %eq to i64, !dbg !268
  %cond = trunc i64 %eq.i64 to i1, !dbg !268
  br i1 %cond, label %then, label %else, !dbg !268

then:                                             ; preds = %entry
  ret i64 0, !dbg !270

else:                                             ; preds = %entry
  br label %merge, !dbg !270

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !271, !tbaa !5
  %vload.ptr = inttoptr i64 %shmem_addr2 to ptr, !dbg !271
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !271
  ret i64 %vload, !dbg !271
}

define i64 @marshal_test_read_u64(i64 %0, i64 %1) !dbg !272 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !271
  store i64 %0, ptr %shmem_addr, align 8, !dbg !271
  %offset = alloca i64, align 8, !dbg !271
  store i64 %1, ptr %offset, align 8, !dbg !271
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !271, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !271
  %eq.i64 = zext i1 %eq to i64, !dbg !271
  %cond = trunc i64 %eq.i64 to i1, !dbg !271
  br i1 %cond, label %then, label %else, !dbg !271

then:                                             ; preds = %entry
  ret i64 0, !dbg !273

else:                                             ; preds = %entry
  br label %merge, !dbg !273

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !274, !tbaa !5
  %offset3 = load i64, ptr %offset, align 8, !dbg !274, !tbaa !5
  %add = add i64 %shmem_addr2, %offset3, !dbg !274
  %vload.ptr = inttoptr i64 %add to ptr, !dbg !274
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !274
  ret i64 %vload, !dbg !274
}

define i64 @marshal_test_write_i64_reply(i64 %0, i64 %1) !dbg !275 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !274
  store i64 %0, ptr %shmem_addr, align 8, !dbg !274
  %raw = alloca i64, align 8, !dbg !274
  store i64 %1, ptr %raw, align 8, !dbg !274
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !274, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !274
  %eq.i64 = zext i1 %eq to i64, !dbg !274
  %cond = trunc i64 %eq.i64 to i1, !dbg !274
  br i1 %cond, label %then, label %else, !dbg !274

then:                                             ; preds = %entry
  ret i64 0, !dbg !276

else:                                             ; preds = %entry
  br label %merge, !dbg !276

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !276, !tbaa !5
  %add = add i64 %shmem_addr2, 24, !dbg !276
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !276
  store volatile i64 0, ptr %vstore.ptr, align 8, !dbg !276
  %shmem_addr3 = load i64, ptr %shmem_addr, align 8, !dbg !276, !tbaa !5
  %add4 = add i64 %shmem_addr3, 2048, !dbg !276
  %vstore.ptr5 = inttoptr i64 %add4 to ptr, !dbg !276
  store volatile i64 6216458703890629444, ptr %vstore.ptr5, align 8, !dbg !276
  %shmem_addr6 = load i64, ptr %shmem_addr, align 8, !dbg !276, !tbaa !5
  %add7 = add i64 %shmem_addr6, 2048, !dbg !276
  %add8 = add i64 %add7, 8, !dbg !276
  %vstore.ptr9 = inttoptr i64 %add8 to ptr, !dbg !276
  store volatile i64 1, ptr %vstore.ptr9, align 8, !dbg !276
  %shmem_addr10 = load i64, ptr %shmem_addr, align 8, !dbg !276, !tbaa !5
  %add11 = add i64 %shmem_addr10, 2048, !dbg !276
  %add12 = add i64 %add11, 16, !dbg !276
  %vstore.ptr13 = inttoptr i64 %add12 to ptr, !dbg !276
  store volatile i64 1, ptr %vstore.ptr13, align 8, !dbg !276
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !276, !tbaa !5
  %add15 = add i64 %shmem_addr14, 2048, !dbg !276
  %add16 = add i64 %add15, 24, !dbg !276
  %raw17 = load i64, ptr %raw, align 8, !dbg !276, !tbaa !5
  %vstore.ptr18 = inttoptr i64 %add16 to ptr, !dbg !276
  store volatile i64 %raw17, ptr %vstore.ptr18, align 8, !dbg !276
  ret i64 0, !dbg !276
}

define i64 @marshal_test_write_bytes_reply_raw_len(i64 %0, i64 %1) !dbg !277 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !276
  store i64 %0, ptr %shmem_addr, align 8, !dbg !276
  %raw_len = alloca i64, align 8, !dbg !276
  store i64 %1, ptr %raw_len, align 8, !dbg !276
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !276, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !276
  %eq.i64 = zext i1 %eq to i64, !dbg !276
  %cond = trunc i64 %eq.i64 to i1, !dbg !276
  br i1 %cond, label %then, label %else, !dbg !276

then:                                             ; preds = %entry
  ret i64 0, !dbg !278

else:                                             ; preds = %entry
  br label %merge, !dbg !278

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !278, !tbaa !5
  %add = add i64 %shmem_addr2, 24, !dbg !278
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !278
  store volatile i64 0, ptr %vstore.ptr, align 8, !dbg !278
  %shmem_addr3 = load i64, ptr %shmem_addr, align 8, !dbg !278, !tbaa !5
  %add4 = add i64 %shmem_addr3, 2048, !dbg !278
  %vstore.ptr5 = inttoptr i64 %add4 to ptr, !dbg !278
  store volatile i64 6216458703890629444, ptr %vstore.ptr5, align 8, !dbg !278
  %shmem_addr6 = load i64, ptr %shmem_addr, align 8, !dbg !278, !tbaa !5
  %add7 = add i64 %shmem_addr6, 2048, !dbg !278
  %add8 = add i64 %add7, 8, !dbg !278
  %vstore.ptr9 = inttoptr i64 %add8 to ptr, !dbg !278
  store volatile i64 1, ptr %vstore.ptr9, align 8, !dbg !278
  %shmem_addr10 = load i64, ptr %shmem_addr, align 8, !dbg !278, !tbaa !5
  %add11 = add i64 %shmem_addr10, 2048, !dbg !278
  %add12 = add i64 %add11, 16, !dbg !278
  %vstore.ptr13 = inttoptr i64 %add12 to ptr, !dbg !278
  store volatile i64 2, ptr %vstore.ptr13, align 8, !dbg !278
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !278, !tbaa !5
  %add15 = add i64 %shmem_addr14, 2048, !dbg !278
  %add16 = add i64 %add15, 24, !dbg !278
  %raw_len17 = load i64, ptr %raw_len, align 8, !dbg !278, !tbaa !5
  %vstore.ptr18 = inttoptr i64 %add16 to ptr, !dbg !278
  store volatile i64 %raw_len17, ptr %vstore.ptr18, align 8, !dbg !278
  ret i64 0, !dbg !278
}

define i64 @marshal_test_write_batch_header(i64 %0, i64 %1, i64 %2) !dbg !279 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !278
  store i64 %0, ptr %shmem_addr, align 8, !dbg !278
  %count = alloca i64, align 8, !dbg !278
  store i64 %1, ptr %count, align 8, !dbg !278
  %status = alloca i64, align 8, !dbg !278
  store i64 %2, ptr %status, align 8, !dbg !278
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !278, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !278
  %eq.i64 = zext i1 %eq to i64, !dbg !278
  %cond = trunc i64 %eq.i64 to i1, !dbg !278
  br i1 %cond, label %then, label %else, !dbg !278

then:                                             ; preds = %entry
  ret i64 0, !dbg !280

else:                                             ; preds = %entry
  br label %merge, !dbg !280

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !280, !tbaa !5
  %add = add i64 %shmem_addr2, 24, !dbg !280
  %status3 = load i64, ptr %status, align 8, !dbg !280, !tbaa !5
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !280
  store volatile i64 %status3, ptr %vstore.ptr, align 8, !dbg !280
  %shmem_addr4 = load i64, ptr %shmem_addr, align 8, !dbg !280, !tbaa !5
  %add5 = add i64 %shmem_addr4, 2048, !dbg !280
  %vstore.ptr6 = inttoptr i64 %add5 to ptr, !dbg !280
  store volatile i64 6216458703890629444, ptr %vstore.ptr6, align 8, !dbg !280
  %shmem_addr7 = load i64, ptr %shmem_addr, align 8, !dbg !280, !tbaa !5
  %add8 = add i64 %shmem_addr7, 2048, !dbg !280
  %add9 = add i64 %add8, 8, !dbg !280
  %count10 = load i64, ptr %count, align 8, !dbg !280, !tbaa !5
  %vstore.ptr11 = inttoptr i64 %add9 to ptr, !dbg !280
  store volatile i64 %count10, ptr %vstore.ptr11, align 8, !dbg !280
  ret i64 0, !dbg !280
}

define i64 @marshal_test_write_at(i64 %0, i64 %1, i64 %2) !dbg !281 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !280
  store i64 %0, ptr %shmem_addr, align 8, !dbg !280
  %offset = alloca i64, align 8, !dbg !280
  store i64 %1, ptr %offset, align 8, !dbg !280
  %value = alloca i64, align 8, !dbg !280
  store i64 %2, ptr %value, align 8, !dbg !280
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !280, !tbaa !5
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !280
  %eq.i64 = zext i1 %eq to i64, !dbg !280
  %cond = trunc i64 %eq.i64 to i1, !dbg !280
  br i1 %cond, label %then, label %else, !dbg !280

then:                                             ; preds = %entry
  ret i64 0, !dbg !282

else:                                             ; preds = %entry
  br label %merge, !dbg !282

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !282, !tbaa !5
  %offset3 = load i64, ptr %offset, align 8, !dbg !282, !tbaa !5
  %add = add i64 %shmem_addr2, %offset3, !dbg !282
  %value4 = load i64, ptr %value, align 8, !dbg !282, !tbaa !5
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !282
  store volatile i64 %value4, ptr %vstore.ptr, align 8, !dbg !282
  ret i64 0, !dbg !282
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/marshal.vl", directory: ".")
!2 = distinct !DISubprogram(name: "marshal_tag_code", linkageName: "marshal_tag_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 72, column: 31, scope: !2)
!10 = !DILocation(line: 69, column: 31, scope: !2)
!11 = !DILocation(line: 70, column: 31, scope: !2)
!12 = !DILocation(line: 71, column: 31, scope: !2)
!13 = distinct !DISubprogram(name: "marshal_tag_name", linkageName: "marshal_tag_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 81, column: 31, scope: !13)
!15 = !DILocation(line: 78, column: 31, scope: !13)
!16 = !DILocation(line: 79, column: 31, scope: !13)
!17 = !DILocation(line: 80, column: 31, scope: !13)
!18 = distinct !DISubprogram(name: "marshal_arg_u64", linkageName: "marshal_arg_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 101, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "marshal_arg_i64", linkageName: "marshal_arg_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 112, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "marshal_arg_bytes", linkageName: "marshal_arg_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 116, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "marshal_arg_void", linkageName: "marshal_arg_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 120, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "marshal_arg_tag", linkageName: "marshal_arg_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 124, column: 53, scope: !26)
!28 = distinct !DISubprogram(name: "marshal_arg_value", linkageName: "marshal_arg_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 125, column: 53, scope: !28)
!30 = distinct !DISubprogram(name: "marshal_arg_data_len", linkageName: "marshal_arg_data_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 126, column: 53, scope: !30)
!32 = distinct !DISubprogram(name: "marshal_result_ok", linkageName: "marshal_result_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 129, column: 58, scope: !32)
!34 = distinct !DISubprogram(name: "marshal_result_error_code", linkageName: "marshal_result_error_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 130, column: 59, scope: !34)
!36 = distinct !DISubprogram(name: "marshal_result_tag", linkageName: "marshal_result_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 131, column: 58, scope: !36)
!38 = distinct !DISubprogram(name: "marshal_result_value", linkageName: "marshal_result_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 132, column: 58, scope: !38)
!40 = distinct !DISubprogram(name: "marshal_result_data_len", linkageName: "marshal_result_data_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 133, column: 58, scope: !40)
!42 = distinct !DISubprogram(name: "marshal_result_data_byte", linkageName: "marshal_result_data_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 135, column: 28, scope: !42)
!44 = !DILocation(line: 136, column: 5, scope: !42)
!45 = distinct !DISubprogram(name: "marshal_result_err", linkageName: "marshal_result_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 140, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "padded_words", linkageName: "padded_words", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 149, column: 5, scope: !47)
!49 = distinct !DISubprogram(name: "padded_bytes", linkageName: "padded_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 154, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "safe_padded_bytes", linkageName: "safe_padded_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !55}
!53 = !DILocalVariable(name: "high_bit", scope: !51, file: !1, line: 171, type: !54)
!54 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!55 = !DILocalVariable(name: "padded", scope: !51, file: !1, line: 174, type: !54)
!56 = !DILocation(line: 171, column: 5, scope: !51)
!57 = !DILocation(line: 171, scope: !51)
!58 = !DILocation(line: 172, column: 24, scope: !51)
!59 = !DILocation(line: 173, column: 31, scope: !51)
!60 = !DILocation(line: 174, column: 5, scope: !51)
!61 = !DILocation(line: 174, scope: !51)
!62 = !DILocation(line: 175, column: 29, scope: !51)
!63 = !DILocation(line: 176, column: 5, scope: !51)
!64 = distinct !DISubprogram(name: "pack_word", linkageName: "pack_word", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68, !69, !70}
!66 = !DILocalVariable(name: "word", scope: !64, file: !1, line: 182, type: !54)
!67 = !DILocalVariable(name: "i", scope: !64, file: !1, line: 183, type: !54)
!68 = !DILocalVariable(name: "len", scope: !64, file: !1, line: 184, type: !54)
!69 = !DILocalVariable(name: "idx", scope: !64, file: !1, line: 186, type: !54)
!70 = !DILocalVariable(name: "b", scope: !64, file: !1, line: 188, type: !54)
!71 = !DILocation(line: 182, column: 5, scope: !64)
!72 = !DILocation(line: 182, scope: !64)
!73 = !DILocation(line: 183, column: 5, scope: !64)
!74 = !DILocation(line: 183, scope: !64)
!75 = !DILocation(line: 184, column: 5, scope: !64)
!76 = !DILocation(line: 184, scope: !64)
!77 = !DILocation(line: 185, column: 5, scope: !64)
!78 = !DILocation(line: 186, column: 9, scope: !64)
!79 = !DILocation(line: 186, scope: !64)
!80 = !DILocation(line: 193, column: 5, scope: !64)
!81 = !DILocation(line: 188, column: 13, scope: !64)
!82 = !DILocation(line: 188, scope: !64)
!83 = !DILocation(line: 189, column: 18, scope: !64)
!84 = !DILocation(line: 191, column: 11, scope: !64)
!85 = distinct !DISubprogram(name: "encode_one_arg", linkageName: "encode_one_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88, !89, !90, !91, !92}
!87 = !DILocalVariable(name: "off", scope: !85, file: !1, line: 200, type: !54)
!88 = !DILocalVariable(name: "blen", scope: !85, file: !1, line: 216, type: !54)
!89 = !DILocalVariable(name: "pad", scope: !85, file: !1, line: 217, type: !54)
!90 = !DILocalVariable(name: "w", scope: !85, file: !1, line: 219, type: !54)
!91 = !DILocalVariable(name: "wcount", scope: !85, file: !1, line: 220, type: !54)
!92 = !DILocalVariable(name: "word", scope: !85, file: !1, line: 222, type: !54)
!93 = !DILocation(line: 200, column: 5, scope: !85)
!94 = !DILocation(line: 200, scope: !85)
!95 = !DILocation(line: 202, column: 24, scope: !85)
!96 = !DILocation(line: 204, column: 9, scope: !85)
!97 = !DILocation(line: 207, column: 9, scope: !85)
!98 = !DILocation(line: 211, column: 24, scope: !85)
!99 = !DILocation(line: 213, column: 9, scope: !85)
!100 = !DILocation(line: 216, column: 9, scope: !85)
!101 = !DILocation(line: 216, scope: !85)
!102 = !DILocation(line: 217, column: 9, scope: !85)
!103 = !DILocation(line: 217, scope: !85)
!104 = !DILocation(line: 226, column: 13, scope: !85)
!105 = !DILocation(line: 228, column: 5, scope: !85)
!106 = !DILocation(line: 218, column: 30, scope: !85)
!107 = !DILocation(line: 219, column: 9, scope: !85)
!108 = !DILocation(line: 219, scope: !85)
!109 = !DILocation(line: 220, column: 9, scope: !85)
!110 = !DILocation(line: 220, scope: !85)
!111 = !DILocation(line: 221, column: 9, scope: !85)
!112 = !DILocation(line: 222, column: 13, scope: !85)
!113 = !DILocation(line: 222, scope: !85)
!114 = !DILocation(line: 224, column: 15, scope: !85)
!115 = distinct !DISubprogram(name: "marshal_encode", linkageName: "marshal_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117, !118, !119, !120, !121, !122}
!117 = !DILocalVariable(name: "arg_max", scope: !115, file: !1, line: 239, type: !54)
!118 = !DILocalVariable(name: "off", scope: !115, file: !1, line: 256, type: !54)
!119 = !DILocalVariable(name: "i", scope: !115, file: !1, line: 257, type: !54)
!120 = !DILocalVariable(name: "n", scope: !115, file: !1, line: 258, type: !54)
!121 = !DILocalVariable(name: "arg", scope: !115, file: !1, line: 260, type: !54)
!122 = !DILocalVariable(name: "next", scope: !115, file: !1, line: 261, type: !54)
!123 = !DILocation(line: 235, column: 26, scope: !115)
!124 = !DILocation(line: 236, column: 35, scope: !115)
!125 = !DILocation(line: 239, column: 5, scope: !115)
!126 = !DILocation(line: 239, scope: !115)
!127 = !DILocation(line: 241, column: 17, scope: !115)
!128 = !DILocation(line: 243, column: 32, scope: !115)
!129 = !DILocation(line: 256, column: 5, scope: !115)
!130 = !DILocation(line: 256, scope: !115)
!131 = !DILocation(line: 257, column: 5, scope: !115)
!132 = !DILocation(line: 257, scope: !115)
!133 = !DILocation(line: 258, column: 5, scope: !115)
!134 = !DILocation(line: 258, scope: !115)
!135 = !DILocation(line: 259, column: 5, scope: !115)
!136 = !DILocation(line: 260, column: 9, scope: !115)
!137 = !DILocation(line: 260, scope: !115)
!138 = !DILocation(line: 261, column: 9, scope: !115)
!139 = !DILocation(line: 261, scope: !115)
!140 = !DILocation(line: 266, column: 5, scope: !115)
!141 = !DILocation(line: 262, column: 23, scope: !115)
!142 = !DILocation(line: 263, column: 13, scope: !115)
!143 = !DILocation(line: 264, column: 11, scope: !115)
!144 = distinct !DISubprogram(name: "read_bytes", linkageName: "read_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !145)
!145 = !{!146, !147, !148, !149, !150, !151, !152, !153}
!146 = !DILocalVariable(name: "out", scope: !144, file: !1, line: 276, type: !54)
!147 = !DILocalVariable(name: "w", scope: !144, file: !1, line: 277, type: !54)
!148 = !DILocalVariable(name: "wcount", scope: !144, file: !1, line: 278, type: !54)
!149 = !DILocalVariable(name: "word", scope: !144, file: !1, line: 280, type: !54)
!150 = !DILocalVariable(name: "i", scope: !144, file: !1, line: 281, type: !54)
!151 = !DILocalVariable(name: "idx", scope: !144, file: !1, line: 283, type: !54)
!152 = !DILocalVariable(name: "sh", scope: !144, file: !1, line: 285, type: !54)
!153 = !DILocalVariable(name: "b", scope: !144, file: !1, line: 286, type: !54)
!154 = !DILocation(line: 276, column: 5, scope: !144)
!155 = !DILocation(line: 276, scope: !144)
!156 = !DILocation(line: 277, column: 5, scope: !144)
!157 = !DILocation(line: 277, scope: !144)
!158 = !DILocation(line: 278, column: 5, scope: !144)
!159 = !DILocation(line: 278, scope: !144)
!160 = !DILocation(line: 279, column: 5, scope: !144)
!161 = !DILocation(line: 280, column: 9, scope: !144)
!162 = !DILocation(line: 280, scope: !144)
!163 = !DILocation(line: 281, column: 9, scope: !144)
!164 = !DILocation(line: 281, scope: !144)
!165 = !DILocation(line: 282, column: 9, scope: !144)
!166 = !DILocation(line: 293, column: 5, scope: !144)
!167 = !DILocation(line: 283, column: 13, scope: !144)
!168 = !DILocation(line: 283, scope: !144)
!169 = !DILocation(line: 291, column: 11, scope: !144)
!170 = !DILocation(line: 285, column: 17, scope: !144)
!171 = !DILocation(line: 285, scope: !144)
!172 = !DILocation(line: 286, column: 17, scope: !144)
!173 = !DILocation(line: 286, scope: !144)
!174 = !DILocation(line: 289, column: 15, scope: !144)
!175 = distinct !DISubprogram(name: "decode_one_outcome_err", linkageName: "decode_one_outcome_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!176 = !DILocation(line: 318, column: 5, scope: !175)
!177 = distinct !DISubprogram(name: "decode_one_record", linkageName: "decode_one_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !178)
!178 = !{!179, !180, !181, !182, !183, !184}
!179 = !DILocalVariable(name: "tag", scope: !177, file: !1, line: 328, type: !54)
!180 = !DILocalVariable(name: "cursor", scope: !177, file: !1, line: 329, type: !54)
!181 = !DILocalVariable(name: "value", scope: !177, file: !1, line: 341, type: !54)
!182 = !DILocalVariable(name: "data", scope: !177, file: !1, line: 344, type: !54)
!183 = !DILocalVariable(name: "remaining", scope: !177, file: !1, line: 346, type: !54)
!184 = !DILocalVariable(name: "pad", scope: !177, file: !1, line: 347, type: !54)
!185 = !DILocation(line: 327, column: 24, scope: !177)
!186 = !DILocation(line: 328, column: 5, scope: !177)
!187 = !DILocation(line: 328, scope: !177)
!188 = !DILocation(line: 329, column: 5, scope: !177)
!189 = !DILocation(line: 329, scope: !177)
!190 = !DILocation(line: 332, column: 9, scope: !177)
!191 = !DILocation(line: 337, column: 9, scope: !177)
!192 = !DILocation(line: 340, column: 27, scope: !177)
!193 = !DILocation(line: 341, column: 5, scope: !177)
!194 = !DILocation(line: 341, scope: !177)
!195 = !DILocation(line: 342, column: 12, scope: !177)
!196 = !DILocation(line: 344, column: 5, scope: !177)
!197 = !DILocation(line: 344, scope: !177)
!198 = !DILocation(line: 346, column: 9, scope: !177)
!199 = !DILocation(line: 346, scope: !177)
!200 = !DILocation(line: 347, column: 9, scope: !177)
!201 = !DILocation(line: 347, scope: !177)
!202 = !DILocation(line: 350, column: 16, scope: !177)
!203 = !DILocation(line: 352, column: 5, scope: !177)
!204 = !DILocation(line: 348, column: 22, scope: !177)
!205 = !DILocation(line: 349, column: 14, scope: !177)
!206 = distinct !DISubprogram(name: "marshal_decode_result", linkageName: "marshal_decode_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209, !210, !211, !212, !213, !214, !215, !216}
!208 = !DILocalVariable(name: "status", scope: !206, file: !1, line: 370, type: !54)
!209 = !DILocalVariable(name: "reply_magic", scope: !206, file: !1, line: 373, type: !54)
!210 = !DILocalVariable(name: "result_count", scope: !206, file: !1, line: 378, type: !54)
!211 = !DILocalVariable(name: "off", scope: !206, file: !1, line: 383, type: !54)
!212 = !DILocalVariable(name: "tag", scope: !206, file: !1, line: 385, type: !54)
!213 = !DILocalVariable(name: "value", scope: !206, file: !1, line: 396, type: !54)
!214 = !DILocalVariable(name: "data", scope: !206, file: !1, line: 399, type: !54)
!215 = !DILocalVariable(name: "remaining", scope: !206, file: !1, line: 402, type: !54)
!216 = !DILocalVariable(name: "pad_i", scope: !206, file: !1, line: 403, type: !54)
!217 = !DILocation(line: 364, column: 26, scope: !206)
!218 = !DILocation(line: 366, column: 9, scope: !206)
!219 = !DILocation(line: 370, column: 5, scope: !206)
!220 = !DILocation(line: 370, scope: !206)
!221 = !DILocation(line: 371, column: 22, scope: !206)
!222 = !DILocation(line: 373, column: 5, scope: !206)
!223 = !DILocation(line: 373, scope: !206)
!224 = !DILocation(line: 375, column: 9, scope: !206)
!225 = !DILocation(line: 378, column: 5, scope: !206)
!226 = !DILocation(line: 378, scope: !206)
!227 = !DILocation(line: 380, column: 9, scope: !206)
!228 = !DILocation(line: 383, column: 5, scope: !206)
!229 = !DILocation(line: 383, scope: !206)
!230 = !DILocation(line: 384, column: 31, scope: !206)
!231 = !DILocation(line: 385, column: 5, scope: !206)
!232 = !DILocation(line: 385, scope: !206)
!233 = !DILocation(line: 386, column: 9, scope: !206)
!234 = !DILocation(line: 389, column: 9, scope: !206)
!235 = !DILocation(line: 392, column: 9, scope: !206)
!236 = !DILocation(line: 395, column: 31, scope: !206)
!237 = !DILocation(line: 396, column: 5, scope: !206)
!238 = !DILocation(line: 396, scope: !206)
!239 = !DILocation(line: 397, column: 9, scope: !206)
!240 = !DILocation(line: 399, column: 5, scope: !206)
!241 = !DILocation(line: 399, scope: !206)
!242 = !DILocation(line: 402, column: 9, scope: !206)
!243 = !DILocation(line: 402, scope: !206)
!244 = !DILocation(line: 403, column: 9, scope: !206)
!245 = !DILocation(line: 403, scope: !206)
!246 = !DILocation(line: 405, column: 14, scope: !206)
!247 = !DILocation(line: 407, column: 5, scope: !206)
!248 = !DILocation(line: 404, column: 24, scope: !206)
!249 = distinct !DISubprogram(name: "marshal_test_write_u64_reply", linkageName: "marshal_test_write_u64_reply", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!250 = !DILocation(line: 419, column: 26, scope: !249)
!251 = distinct !DISubprogram(name: "marshal_test_write_bytes_reply", linkageName: "marshal_test_write_bytes_reply", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !252)
!252 = !{!253, !254, !255}
!253 = !DILocalVariable(name: "w", scope: !251, file: !1, line: 435, type: !54)
!254 = !DILocalVariable(name: "wcount", scope: !251, file: !1, line: 436, type: !54)
!255 = !DILocalVariable(name: "word", scope: !251, file: !1, line: 438, type: !54)
!256 = !DILocation(line: 429, column: 26, scope: !251)
!257 = !DILocation(line: 435, column: 5, scope: !251)
!258 = !DILocation(line: 435, scope: !251)
!259 = !DILocation(line: 436, column: 5, scope: !251)
!260 = !DILocation(line: 436, scope: !251)
!261 = !DILocation(line: 437, column: 5, scope: !251)
!262 = !DILocation(line: 438, column: 9, scope: !251)
!263 = !{!264, !264, i64 0}
!264 = !{!"vela_ptr", !7, i64 0}
!265 = !DILocation(line: 438, scope: !251)
!266 = !DILocation(line: 440, column: 11, scope: !251)
!267 = distinct !DISubprogram(name: "marshal_test_corrupt_reply_magic", linkageName: "marshal_test_corrupt_reply_magic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!268 = !DILocation(line: 446, column: 26, scope: !267)
!269 = distinct !DISubprogram(name: "marshal_test_read_magic", linkageName: "marshal_test_read_magic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!270 = !DILocation(line: 452, column: 26, scope: !269)
!271 = !DILocation(line: 453, column: 5, scope: !269)
!272 = distinct !DISubprogram(name: "marshal_test_read_u64", linkageName: "marshal_test_read_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!273 = !DILocation(line: 457, column: 26, scope: !272)
!274 = !DILocation(line: 458, column: 5, scope: !272)
!275 = distinct !DISubprogram(name: "marshal_test_write_i64_reply", linkageName: "marshal_test_write_i64_reply", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!276 = !DILocation(line: 464, column: 26, scope: !275)
!277 = distinct !DISubprogram(name: "marshal_test_write_bytes_reply_raw_len", linkageName: "marshal_test_write_bytes_reply_raw_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!278 = !DILocation(line: 475, column: 26, scope: !277)
!279 = distinct !DISubprogram(name: "marshal_test_write_batch_header", linkageName: "marshal_test_write_batch_header", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!280 = !DILocation(line: 486, column: 26, scope: !279)
!281 = distinct !DISubprogram(name: "marshal_test_write_at", linkageName: "marshal_test_write_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!282 = !DILocation(line: 497, column: 26, scope: !281)
