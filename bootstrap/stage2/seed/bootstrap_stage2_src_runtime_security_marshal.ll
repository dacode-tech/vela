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
  %t1 = load i64, ptr %t, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %t1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i64 %match.val, !dbg !5

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !5
}

define ptr @marshal_tag_name(i64 %0) !dbg !9 {
entry:
  %t = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %t, align 8, !dbg !5
  %t1 = load i64, ptr %t, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %t1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !10
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !10
}

define i64 @MarshalArg.__field_get_tag(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !10
  %tag = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %tag, !dbg !10
}

define i64 @MarshalArg.__field_set_tag(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MarshalArg.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !10
  %value = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %value, !dbg !10
}

define i64 @MarshalArg.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MarshalArg.__field_get_data(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !10
  %data = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %data, !dbg !10
}

define i64 @MarshalArg.__field_set_data(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MarshalResult.__field_get_error_code(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !10
  %error_code = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %error_code, !dbg !10
}

define i64 @MarshalResult.__field_set_error_code(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MarshalResult.__field_get_tag(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !10
  %tag = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %tag, !dbg !10
}

define i64 @MarshalResult.__field_set_tag(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MarshalResult.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !10
  %value = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %value, !dbg !10
}

define i64 @MarshalResult.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MarshalResult.__field_get_data(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !10
  %data = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %data, !dbg !10
}

define i64 @MarshalResult.__field_set_data(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define ptr @marshal_arg_u64(i64 %0) !dbg !14 {
entry:
  %v = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %v, align 8, !dbg !10
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 0, ptr %field, align 8, !dbg !15
  %v1 = load i64, ptr %v, align 8, !dbg !15
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 %v1, ptr %field2, align 8, !dbg !15
  %call = call i64 @List.new(), !dbg !15
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 %call, ptr %field3, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

declare i64 @__vela_i64_to_u64_bits(i64)

define ptr @marshal_arg_i64(i64 %0) !dbg !16 {
entry:
  %v = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %v, align 8, !dbg !15
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 1, ptr %field, align 8, !dbg !17
  %v1 = load i64, ptr %v, align 8, !dbg !17
  %call = call i64 @__vela_i64_to_u64_bits(i64 %v1), !dbg !17
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !17
  store i64 %call, ptr %field2, align 8, !dbg !17
  %call3 = call i64 @List.new(), !dbg !17
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !17
  store i64 %call3, ptr %field4, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17
}

define ptr @marshal_arg_bytes(ptr %0) !dbg !18 {
entry:
  %b = alloca i64, align 8, !dbg !17
  store ptr %0, ptr %b, align 8, !dbg !17
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 2, ptr %field, align 8, !dbg !19
  %b1 = load i64, ptr %b, align 8, !dbg !19
  %call = call i64 @List.len(i64 %b1), !dbg !19
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 %call, ptr %field2, align 8, !dbg !19
  %b3 = load i64, ptr %b, align 8, !dbg !19
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 %b3, ptr %field4, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !19
  ret ptr %ret.ptr, !dbg !19
}

declare i64 @List.len(i64)

define ptr @marshal_arg_void() !dbg !20 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 3, ptr %field, align 8, !dbg !21
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !21
  store i64 0, ptr %field1, align 8, !dbg !21
  %call = call i64 @List.new(), !dbg !21
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !21
  store i64 %call, ptr %field2, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21
}

define i64 @marshal_arg_tag(ptr %0) !dbg !22 {
entry:
  %a = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %a, align 8, !dbg !21
  %a1 = load ptr, ptr %a, align 8, !dbg !23
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !23
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !23
  %tag = load i64, ptr %field, align 8, !dbg !23
  ret i64 %tag, !dbg !23
}

define i64 @marshal_arg_value(ptr %0) !dbg !24 {
entry:
  %a = alloca ptr, align 8, !dbg !23
  store ptr %0, ptr %a, align 8, !dbg !23
  %a1 = load ptr, ptr %a, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !25
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %value = load i64, ptr %field, align 8, !dbg !25
  ret i64 %value, !dbg !25
}

define i64 @marshal_arg_data_len(ptr %0) !dbg !26 {
entry:
  %a = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %a, align 8, !dbg !25
  %a1 = load ptr, ptr %a, align 8, !dbg !27
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !27
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  %data = load i64, ptr %field, align 8, !dbg !27
  %call = call i64 @List.len(i64 %data), !dbg !27
  ret i64 %call, !dbg !27
}

define i1 @marshal_result_ok(ptr %0) !dbg !28 {
entry:
  %r = alloca ptr, align 8, !dbg !27
  store ptr %0, ptr %r, align 8, !dbg !27
  %r1 = load ptr, ptr %r, align 8, !dbg !29
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !29
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !29
  %error_code = load i64, ptr %field, align 8, !dbg !29
  %eq = icmp eq i64 %error_code, 0, !dbg !29
  %eq.i64 = zext i1 %eq to i64, !dbg !29
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !29
  ret i1 %r.i1, !dbg !29
}

define i64 @marshal_result_error_code(ptr %0) !dbg !30 {
entry:
  %r = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %r, align 8, !dbg !29
  %r1 = load ptr, ptr %r, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !31
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %error_code = load i64, ptr %field, align 8, !dbg !31
  ret i64 %error_code, !dbg !31
}

define i64 @marshal_result_tag(ptr %0) !dbg !32 {
entry:
  %r = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %r, align 8, !dbg !31
  %r1 = load ptr, ptr %r, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !33
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !33
  %tag = load i64, ptr %field, align 8, !dbg !33
  ret i64 %tag, !dbg !33
}

define i64 @marshal_result_value(ptr %0) !dbg !34 {
entry:
  %r = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %r, align 8, !dbg !33
  %r1 = load ptr, ptr %r, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !35
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !35
  %value = load i64, ptr %field, align 8, !dbg !35
  ret i64 %value, !dbg !35
}

define i64 @marshal_result_data_len(ptr %0) !dbg !36 {
entry:
  %r = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %r, align 8, !dbg !35
  %r1 = load ptr, ptr %r, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !37
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  %data = load i64, ptr %field, align 8, !dbg !37
  %call = call i64 @List.len(i64 %data), !dbg !37
  ret i64 %call, !dbg !37
}

define i64 @marshal_result_data_byte(ptr %0, i64 %1) !dbg !38 {
entry:
  %r = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %r, align 8, !dbg !37
  %i = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %i, align 8, !dbg !37
  %i1 = load i64, ptr %i, align 8, !dbg !37
  %r2 = load ptr, ptr %r, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %r2 to i64, !dbg !37
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  %data = load i64, ptr %field, align 8, !dbg !37
  %call = call i64 @List.len(i64 %data), !dbg !37
  %ge = icmp sge i64 %i1, %call, !dbg !37
  %ge.i64 = zext i1 %ge to i64, !dbg !37
  %cond = trunc i64 %ge.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret i64 0, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %r3 = load ptr, ptr %r, align 8, !dbg !40
  %v.i644 = ptrtoint ptr %r3 to i64, !dbg !40
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !40
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !40
  %data7 = load i64, ptr %field6, align 8, !dbg !40
  %i8 = load i64, ptr %i, align 8, !dbg !40
  %idx = call i64 @List.__index(i64 %data7, i64 %i8), !dbg !40
  ret i64 %idx, !dbg !40
}

declare i64 @List.__index(i64, i64)

define internal ptr @marshal_result_err(i64 %0) !dbg !41 {
entry:
  %code = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %code, align 8, !dbg !40
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %code1 = load i64, ptr %code, align 8, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !42
  store i64 %code1, ptr %field, align 8, !dbg !42
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !42
  store i64 3, ptr %field2, align 8, !dbg !42
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !42
  store i64 0, ptr %field3, align 8, !dbg !42
  %call = call i64 @List.new(), !dbg !42
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !42
  store i64 %call, ptr %field4, align 8, !dbg !42
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !42
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !42
  ret ptr %ret.ptr, !dbg !42
}

define i64 @padded_words(i64 %0) !dbg !43 {
entry:
  %byte_len = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %byte_len, align 8, !dbg !42
  %byte_len1 = load i64, ptr %byte_len, align 8, !dbg !44
  %add = add i64 %byte_len1, 7, !dbg !44
  %div = sdiv i64 %add, 8, !dbg !44
  ret i64 %div, !dbg !44
}

define i64 @padded_bytes(i64 %0) !dbg !45 {
entry:
  %byte_len = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %byte_len, align 8, !dbg !44
  %byte_len1 = load i64, ptr %byte_len, align 8, !dbg !46
  %call = call i64 @padded_words(i64 %byte_len1), !dbg !46
  %mul = mul i64 %call, 8, !dbg !46
  ret i64 %mul, !dbg !46
}

define i64 @safe_padded_bytes(i64 %0, i64 %1) !dbg !47 {
entry:
  %byte_len = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %byte_len, align 8, !dbg !46
  %remaining = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %remaining, align 8, !dbg !46
  %byte_len1 = load i64, ptr %byte_len, align 8, !dbg !52
  %and = and i64 %byte_len1, -9223372036854775808, !dbg !52
  %high_bit = alloca i64, align 8, !dbg !52
  store i64 %and, ptr %high_bit, align 8, !dbg !52
    #dbg_declare(ptr %high_bit, !49, !DIExpression(), !53)
  %ne = icmp ne i64 %and, 0, !dbg !52
  %ne.i64 = zext i1 %ne to i64, !dbg !52
  %cond = trunc i64 %ne.i64 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i64 -11, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %byte_len2 = load i64, ptr %byte_len, align 8, !dbg !54
  %remaining3 = load i64, ptr %remaining, align 8, !dbg !54
  %gt = icmp sgt i64 %byte_len2, %remaining3, !dbg !54
  %gt.i64 = zext i1 %gt to i64, !dbg !54
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !54
  br i1 %cond4, label %then5, label %else6, !dbg !54

then5:                                            ; preds = %merge
  ret i64 -11, !dbg !55

else6:                                            ; preds = %merge
  br label %merge7, !dbg !55

merge7:                                           ; preds = %else6
  %byte_len8 = load i64, ptr %byte_len, align 8, !dbg !56
  %call = call i64 @padded_bytes(i64 %byte_len8), !dbg !56
  %padded = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %padded, align 8, !dbg !56
    #dbg_declare(ptr %padded, !51, !DIExpression(), !57)
  %remaining9 = load i64, ptr %remaining, align 8, !dbg !56
  %gt10 = icmp sgt i64 %call, %remaining9, !dbg !56
  %gt.i6411 = zext i1 %gt10 to i64, !dbg !56
  %cond12 = trunc i64 %gt.i6411 to i1, !dbg !56
  br i1 %cond12, label %then13, label %else14, !dbg !56

then13:                                           ; preds = %merge7
  ret i64 -11, !dbg !58

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !58

merge15:                                          ; preds = %else14
  ret i64 %call, !dbg !59
}

define internal i64 @pack_word(ptr %0, i64 %1) !dbg !60 {
entry:
  %data = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %data, align 8, !dbg !59
  %start = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %start, align 8, !dbg !59
  %word = alloca i64, align 8, !dbg !67
  store i64 0, ptr %word, align 8, !dbg !67
    #dbg_declare(ptr %word, !62, !DIExpression(), !68)
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69
    #dbg_declare(ptr %i, !63, !DIExpression(), !70)
  %data1 = load i64, ptr %data, align 8, !dbg !71
  %call = call i64 @List.len(i64 %data1), !dbg !71
  %len = alloca i64, align 8, !dbg !71
  store i64 %call, ptr %len, align 8, !dbg !71
    #dbg_declare(ptr %len, !64, !DIExpression(), !72)
  br label %while.cond, !dbg !73

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !73
  %lt = icmp slt i64 %i2, 8, !dbg !73
  %lt.i64 = zext i1 %lt to i64, !dbg !73
  %cond = trunc i64 %lt.i64 to i1, !dbg !73
  br i1 %cond, label %while.body, label %while.end, !dbg !73

while.body:                                       ; preds = %while.cond
  %start3 = load i64, ptr %start, align 8, !dbg !74
  %i4 = load i64, ptr %i, align 8, !dbg !74
  %add = add i64 %start3, %i4, !dbg !74
  %idx = alloca i64, align 8, !dbg !74
  store i64 %add, ptr %idx, align 8, !dbg !74
    #dbg_declare(ptr %idx, !65, !DIExpression(), !75)
  %lt5 = icmp slt i64 %add, %call, !dbg !74
  %lt.i646 = zext i1 %lt5 to i64, !dbg !74
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !74
  br i1 %cond7, label %then, label %else, !dbg !74

while.end:                                        ; preds = %while.cond
  %word14 = load i64, ptr %word, align 8, !dbg !76
  ret i64 %word14, !dbg !76

then:                                             ; preds = %while.body
  %data8 = load i64, ptr %data, align 8, !dbg !77
  %idx9 = call i64 @List.__index(i64 %data8, i64 %add), !dbg !77
  %and = and i64 %idx9, 255, !dbg !77
  %b = alloca i64, align 8, !dbg !77
  store i64 %and, ptr %b, align 8, !dbg !77
    #dbg_declare(ptr %b, !66, !DIExpression(), !78)
  %word10 = load i64, ptr %word, align 8, !dbg !79
  %i11 = load i64, ptr %i, align 8, !dbg !79
  %mul = mul i64 %i11, 8, !dbg !79
  %shl = shl i64 %and, %mul, !dbg !79
  %or = or i64 %word10, %shl, !dbg !79
  store i64 %or, ptr %word, align 8, !dbg !79
  br label %merge, !dbg !79

else:                                             ; preds = %while.body
  br label %merge, !dbg !79

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or, %then ], [ 0, %else ], !dbg !79
  %i12 = load i64, ptr %i, align 8, !dbg !80
  %add13 = add i64 %i12, 1, !dbg !80
  store i64 %add13, ptr %i, align 8, !dbg !80
  br label %while.cond, !dbg !80
}

define i64 @encode_one_arg(i64 %0, i64 %1, i64 %2, ptr %3) !dbg !81 {
entry:
  %shmem = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %shmem, align 8, !dbg !76
  %max = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %max, align 8, !dbg !76
  %offset = alloca i64, align 8, !dbg !76
  store i64 %2, ptr %offset, align 8, !dbg !76
  %arg = alloca ptr, align 8, !dbg !76
  store ptr %3, ptr %arg, align 8, !dbg !76
  %off = alloca i64, align 8, !dbg !89
  %offset1 = load i64, ptr %offset, align 8, !dbg !89
  store i64 %offset1, ptr %off, align 8, !dbg !89
    #dbg_declare(ptr %off, !83, !DIExpression(), !90)
  %off2 = load i64, ptr %off, align 8, !dbg !89
  %add = add i64 %off2, 8, !dbg !89
  %max3 = load i64, ptr %max, align 8, !dbg !89
  %gt = icmp sgt i64 %add, %max3, !dbg !89
  %gt.i64 = zext i1 %gt to i64, !dbg !89
  %cond = trunc i64 %gt.i64 to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  ret i64 -1, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !91
  %off5 = load i64, ptr %off, align 8, !dbg !91
  %add6 = add i64 %shmem4, %off5, !dbg !91
  %arg7 = load ptr, ptr %arg, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %arg7 to i64, !dbg !91
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  %tag = load i64, ptr %field, align 8, !dbg !91
  %vstore.ptr = inttoptr i64 %add6 to ptr, !dbg !91
  store volatile i64 %tag, ptr %vstore.ptr, align 8, !dbg !91
  %off8 = load i64, ptr %off, align 8, !dbg !92
  %add9 = add i64 %off8, 8, !dbg !92
  store i64 %add9, ptr %off, align 8, !dbg !92
  %arg10 = load ptr, ptr %arg, align 8, !dbg !92
  %v.i6411 = ptrtoint ptr %arg10 to i64, !dbg !92
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !92
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !92
  %tag14 = load i64, ptr %field13, align 8, !dbg !92
  %eq = icmp eq i64 %tag14, 3, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond15, label %then16, label %else17, !dbg !92

then16:                                           ; preds = %merge
  %off19 = load i64, ptr %off, align 8, !dbg !93
  ret i64 %off19, !dbg !93

else17:                                           ; preds = %merge
  br label %merge18, !dbg !93

merge18:                                          ; preds = %else17
  %off20 = load i64, ptr %off, align 8, !dbg !93
  %add21 = add i64 %off20, 8, !dbg !93
  %max22 = load i64, ptr %max, align 8, !dbg !93
  %gt23 = icmp sgt i64 %add21, %max22, !dbg !93
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !93
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !93
  br i1 %cond25, label %then26, label %else27, !dbg !93

then26:                                           ; preds = %merge18
  ret i64 -1, !dbg !94

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !94

merge28:                                          ; preds = %else27
  %shmem29 = load i64, ptr %shmem, align 8, !dbg !94
  %off30 = load i64, ptr %off, align 8, !dbg !94
  %add31 = add i64 %shmem29, %off30, !dbg !94
  %arg32 = load ptr, ptr %arg, align 8, !dbg !94
  %v.i6433 = ptrtoint ptr %arg32 to i64, !dbg !94
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !94
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !94
  %value = load i64, ptr %field35, align 8, !dbg !94
  %vstore.ptr36 = inttoptr i64 %add31 to ptr, !dbg !94
  store volatile i64 %value, ptr %vstore.ptr36, align 8, !dbg !94
  %off37 = load i64, ptr %off, align 8, !dbg !95
  %add38 = add i64 %off37, 8, !dbg !95
  store i64 %add38, ptr %off, align 8, !dbg !95
  %arg39 = load ptr, ptr %arg, align 8, !dbg !95
  %v.i6440 = ptrtoint ptr %arg39 to i64, !dbg !95
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !95
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !95
  %tag43 = load i64, ptr %field42, align 8, !dbg !95
  %eq44 = icmp eq i64 %tag43, 2, !dbg !95
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !95
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !95
  br i1 %cond46, label %then47, label %else48, !dbg !95

then47:                                           ; preds = %merge28
  %arg50 = load ptr, ptr %arg, align 8, !dbg !96
  %v.i6451 = ptrtoint ptr %arg50 to i64, !dbg !96
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !96
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 2, !dbg !96
  %data = load i64, ptr %field53, align 8, !dbg !96
  %call = call i64 @List.len(i64 %data), !dbg !96
  %blen = alloca i64, align 8, !dbg !96
  store i64 %call, ptr %blen, align 8, !dbg !96
    #dbg_declare(ptr %blen, !84, !DIExpression(), !97)
  %call54 = call i64 @padded_bytes(i64 %call), !dbg !98
  %pad = alloca i64, align 8, !dbg !98
  store i64 %call54, ptr %pad, align 8, !dbg !98
    #dbg_declare(ptr %pad, !85, !DIExpression(), !99)
  %off55 = load i64, ptr %off, align 8, !dbg !98
  %add56 = add i64 %off55, %call54, !dbg !98
  %max57 = load i64, ptr %max, align 8, !dbg !98
  %gt58 = icmp sgt i64 %add56, %max57, !dbg !98
  %gt.i6459 = zext i1 %gt58 to i64, !dbg !98
  %cond60 = trunc i64 %gt.i6459 to i1, !dbg !98
  br i1 %cond60, label %then61, label %else62, !dbg !98

else48:                                           ; preds = %merge28
  br label %merge49, !dbg !100

merge49:                                          ; preds = %else48, %while.end
  %ifval = phi i64 [ %add84, %while.end ], [ 0, %else48 ], !dbg !100
  %off85 = load i64, ptr %off, align 8, !dbg !101
  ret i64 %off85, !dbg !101

then61:                                           ; preds = %then47
  ret i64 -1, !dbg !102

else62:                                           ; preds = %then47
  br label %merge63, !dbg !102

merge63:                                          ; preds = %else62
  %w = alloca i64, align 8, !dbg !103
  store i64 0, ptr %w, align 8, !dbg !103
    #dbg_declare(ptr %w, !86, !DIExpression(), !104)
  %call64 = call i64 @padded_words(i64 %call), !dbg !105
  %wcount = alloca i64, align 8, !dbg !105
  store i64 %call64, ptr %wcount, align 8, !dbg !105
    #dbg_declare(ptr %wcount, !87, !DIExpression(), !106)
  br label %while.cond, !dbg !107

while.cond:                                       ; preds = %while.body, %merge63
  %w65 = load i64, ptr %w, align 8, !dbg !107
  %lt = icmp slt i64 %w65, %call64, !dbg !107
  %lt.i64 = zext i1 %lt to i64, !dbg !107
  %cond66 = trunc i64 %lt.i64 to i1, !dbg !107
  br i1 %cond66, label %while.body, label %while.end, !dbg !107

while.body:                                       ; preds = %while.cond
  %arg67 = load ptr, ptr %arg, align 8, !dbg !108
  %v.i6468 = ptrtoint ptr %arg67 to i64, !dbg !108
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !108
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 2, !dbg !108
  %data71 = load i64, ptr %field70, align 8, !dbg !108
  %w72 = load i64, ptr %w, align 8, !dbg !108
  %mul = mul i64 %w72, 8, !dbg !108
  %a.ptr = inttoptr i64 %data71 to ptr, !dbg !108
  %call73 = call i64 @pack_word(ptr %a.ptr, i64 %mul), !dbg !108
  %word = alloca i64, align 8, !dbg !108
  store i64 %call73, ptr %word, align 8, !dbg !108
    #dbg_declare(ptr %word, !88, !DIExpression(), !109)
  %shmem74 = load i64, ptr %shmem, align 8, !dbg !108
  %off75 = load i64, ptr %off, align 8, !dbg !108
  %add76 = add i64 %shmem74, %off75, !dbg !108
  %w77 = load i64, ptr %w, align 8, !dbg !108
  %mul78 = mul i64 %w77, 8, !dbg !108
  %add79 = add i64 %add76, %mul78, !dbg !108
  %vstore.ptr80 = inttoptr i64 %add79 to ptr, !dbg !108
  store volatile i64 %call73, ptr %vstore.ptr80, align 8, !dbg !108
  %w81 = load i64, ptr %w, align 8, !dbg !110
  %add82 = add i64 %w81, 1, !dbg !110
  store i64 %add82, ptr %w, align 8, !dbg !110
  br label %while.cond, !dbg !110

while.end:                                        ; preds = %while.cond
  %off83 = load i64, ptr %off, align 8, !dbg !100
  %add84 = add i64 %off83, %call54, !dbg !100
  store i64 %add84, ptr %off, align 8, !dbg !100
  br label %merge49, !dbg !100
}

define i64 @marshal_encode(i64 %0, i64 %1, i64 %2, ptr %3) !dbg !111 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %shmem_addr, align 8, !dbg !101
  %shmem_size = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %shmem_size, align 8, !dbg !101
  %fn_id = alloca i64, align 8, !dbg !101
  store i64 %2, ptr %fn_id, align 8, !dbg !101
  %args = alloca ptr, align 8, !dbg !101
  store ptr %3, ptr %args, align 8, !dbg !101
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !101
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret i64 -6, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %shmem_size2 = load i64, ptr %shmem_size, align 8, !dbg !119
  %lt = icmp slt i64 %shmem_size2, 32, !dbg !119
  %lt.i64 = zext i1 %lt to i64, !dbg !119
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !119
  br i1 %cond3, label %then4, label %else5, !dbg !119

then4:                                            ; preds = %merge
  ret i64 -1, !dbg !120

else5:                                            ; preds = %merge
  br label %merge6, !dbg !120

merge6:                                           ; preds = %else5
  %arg_max = alloca i64, align 8, !dbg !121
  %shmem_size7 = load i64, ptr %shmem_size, align 8, !dbg !121
  store i64 %shmem_size7, ptr %arg_max, align 8, !dbg !121
    #dbg_declare(ptr %arg_max, !113, !DIExpression(), !122)
  %shmem_size8 = load i64, ptr %shmem_size, align 8, !dbg !121
  %lt9 = icmp slt i64 2048, %shmem_size8, !dbg !121
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !121
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !121
  br i1 %cond11, label %then12, label %else13, !dbg !121

then12:                                           ; preds = %merge6
  store i64 2048, ptr %arg_max, align 8, !dbg !123
  br label %merge14, !dbg !123

else13:                                           ; preds = %merge6
  br label %merge14, !dbg !123

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ 2048, %then12 ], [ 0, %else13 ], !dbg !123
  %arg_max15 = load i64, ptr %arg_max, align 8, !dbg !123
  %lt16 = icmp slt i64 %arg_max15, 32, !dbg !123
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !123
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !123
  br i1 %cond18, label %then19, label %else20, !dbg !123

then19:                                           ; preds = %merge14
  ret i64 -1, !dbg !124

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !124

merge21:                                          ; preds = %else20
  %shmem_addr22 = load i64, ptr %shmem_addr, align 8, !dbg !124
  %add = add i64 %shmem_addr22, 0, !dbg !124
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !124
  store volatile i64 6216458703890629443, ptr %vstore.ptr, align 8, !dbg !124
  %shmem_addr23 = load i64, ptr %shmem_addr, align 8, !dbg !124
  %add24 = add i64 %shmem_addr23, 8, !dbg !124
  %fn_id25 = load i64, ptr %fn_id, align 8, !dbg !124
  %vstore.ptr26 = inttoptr i64 %add24 to ptr, !dbg !124
  store volatile i64 %fn_id25, ptr %vstore.ptr26, align 8, !dbg !124
  %shmem_addr27 = load i64, ptr %shmem_addr, align 8, !dbg !124
  %add28 = add i64 %shmem_addr27, 16, !dbg !124
  %args29 = load i64, ptr %args, align 8, !dbg !124
  %call = call i64 @List.len(i64 %args29), !dbg !124
  %vstore.ptr30 = inttoptr i64 %add28 to ptr, !dbg !124
  store volatile i64 %call, ptr %vstore.ptr30, align 8, !dbg !124
  %shmem_addr31 = load i64, ptr %shmem_addr, align 8, !dbg !124
  %add32 = add i64 %shmem_addr31, 24, !dbg !124
  %vstore.ptr33 = inttoptr i64 %add32 to ptr, !dbg !124
  store volatile i64 0, ptr %vstore.ptr33, align 8, !dbg !124
  %shmem_size34 = load i64, ptr %shmem_size, align 8, !dbg !124
  %le = icmp sle i64 2056, %shmem_size34, !dbg !124
  %le.i64 = zext i1 %le to i64, !dbg !124
  %cond35 = trunc i64 %le.i64 to i1, !dbg !124
  br i1 %cond35, label %then36, label %else37, !dbg !124

then36:                                           ; preds = %merge21
  %shmem_addr39 = load i64, ptr %shmem_addr, align 8, !dbg !124
  %add40 = add i64 %shmem_addr39, 2048, !dbg !124
  %vstore.ptr41 = inttoptr i64 %add40 to ptr, !dbg !124
  store volatile i64 0, ptr %vstore.ptr41, align 8, !dbg !124
  br label %merge38, !dbg !124

else37:                                           ; preds = %merge21
  br label %merge38, !dbg !124

merge38:                                          ; preds = %else37, %then36
  %ifval42 = phi i64 [ 0, %then36 ], [ 0, %else37 ], !dbg !124
  %off = alloca i64, align 8, !dbg !125
  store i64 32, ptr %off, align 8, !dbg !125
    #dbg_declare(ptr %off, !114, !DIExpression(), !126)
  %i = alloca i64, align 8, !dbg !127
  store i64 0, ptr %i, align 8, !dbg !127
    #dbg_declare(ptr %i, !115, !DIExpression(), !128)
  %args43 = load i64, ptr %args, align 8, !dbg !129
  %call44 = call i64 @List.len(i64 %args43), !dbg !129
  %n = alloca i64, align 8, !dbg !129
  store i64 %call44, ptr %n, align 8, !dbg !129
    #dbg_declare(ptr %n, !116, !DIExpression(), !130)
  br label %while.cond, !dbg !131

while.cond:                                       ; preds = %merge60, %merge38
  %i45 = load i64, ptr %i, align 8, !dbg !131
  %lt46 = icmp slt i64 %i45, %call44, !dbg !131
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !131
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !131
  br i1 %cond48, label %while.body, label %while.end, !dbg !131

while.body:                                       ; preds = %while.cond
  %args49 = load i64, ptr %args, align 8, !dbg !132
  %i50 = load i64, ptr %i, align 8, !dbg !132
  %idx = call i64 @List.__index(i64 %args49, i64 %i50), !dbg !132
  %arg = alloca i64, align 8, !dbg !132
  store i64 %idx, ptr %arg, align 8, !dbg !132
    #dbg_declare(ptr %arg, !117, !DIExpression(), !133)
  %shmem_addr51 = load i64, ptr %shmem_addr, align 8, !dbg !134
  %arg_max52 = load i64, ptr %arg_max, align 8, !dbg !134
  %off53 = load i64, ptr %off, align 8, !dbg !134
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !134
  %call54 = call i64 @encode_one_arg(i64 %shmem_addr51, i64 %arg_max52, i64 %off53, ptr %a.ptr), !dbg !134
  %next = alloca i64, align 8, !dbg !134
  store i64 %call54, ptr %next, align 8, !dbg !134
    #dbg_declare(ptr %next, !118, !DIExpression(), !135)
  %lt55 = icmp slt i64 %call54, 0, !dbg !134
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !134
  %cond57 = trunc i64 %lt.i6456 to i1, !dbg !134
  br i1 %cond57, label %then58, label %else59, !dbg !134

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !136

then58:                                           ; preds = %while.body
  ret i64 %call54, !dbg !137

else59:                                           ; preds = %while.body
  br label %merge60, !dbg !137

merge60:                                          ; preds = %else59
  store i64 %call54, ptr %off, align 8, !dbg !138
  %i61 = load i64, ptr %i, align 8, !dbg !139
  %add62 = add i64 %i61, 1, !dbg !139
  store i64 %add62, ptr %i, align 8, !dbg !139
  br label %while.cond, !dbg !139
}

define ptr @read_bytes(i64 %0, i64 %1, i64 %2) !dbg !140 {
entry:
  %shmem = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %shmem, align 8, !dbg !136
  %offset = alloca i64, align 8, !dbg !136
  store i64 %1, ptr %offset, align 8, !dbg !136
  %byte_len = alloca i64, align 8, !dbg !136
  store i64 %2, ptr %byte_len, align 8, !dbg !136
  %out = alloca i64, align 8, !dbg !150
  %call = call i64 @List.new(), !dbg !150
  store i64 %call, ptr %out, align 8, !dbg !150
    #dbg_declare(ptr %out, !142, !DIExpression(), !151)
  %w = alloca i64, align 8, !dbg !152
  store i64 0, ptr %w, align 8, !dbg !152
    #dbg_declare(ptr %w, !143, !DIExpression(), !153)
  %byte_len1 = load i64, ptr %byte_len, align 8, !dbg !154
  %call2 = call i64 @padded_words(i64 %byte_len1), !dbg !154
  %wcount = alloca i64, align 8, !dbg !154
  store i64 %call2, ptr %wcount, align 8, !dbg !154
    #dbg_declare(ptr %wcount, !144, !DIExpression(), !155)
  br label %while.cond, !dbg !156

while.cond:                                       ; preds = %while.end10, %entry
  %w3 = load i64, ptr %w, align 8, !dbg !156
  %lt = icmp slt i64 %w3, %call2, !dbg !156
  %lt.i64 = zext i1 %lt to i64, !dbg !156
  %cond = trunc i64 %lt.i64 to i1, !dbg !156
  br i1 %cond, label %while.body, label %while.end, !dbg !156

while.body:                                       ; preds = %while.cond
  %shmem4 = load i64, ptr %shmem, align 8, !dbg !157
  %offset5 = load i64, ptr %offset, align 8, !dbg !157
  %add = add i64 %shmem4, %offset5, !dbg !157
  %w6 = load i64, ptr %w, align 8, !dbg !157
  %mul = mul i64 %w6, 8, !dbg !157
  %add7 = add i64 %add, %mul, !dbg !157
  %vload.ptr = inttoptr i64 %add7 to ptr, !dbg !157
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !157
  %word = alloca i64, align 8, !dbg !157
  store i64 %vload, ptr %word, align 8, !dbg !157
    #dbg_declare(ptr %word, !145, !DIExpression(), !158)
  %i = alloca i64, align 8, !dbg !159
  store i64 0, ptr %i, align 8, !dbg !159
    #dbg_declare(ptr %i, !146, !DIExpression(), !160)
  br label %while.cond8, !dbg !161

while.end:                                        ; preds = %while.cond
  %out31 = load i64, ptr %out, align 8, !dbg !162
  %ret.ptr = inttoptr i64 %out31 to ptr, !dbg !162
  ret ptr %ret.ptr, !dbg !162

while.cond8:                                      ; preds = %merge, %while.body
  %i11 = load i64, ptr %i, align 8, !dbg !161
  %lt12 = icmp slt i64 %i11, 8, !dbg !161
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !161
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !161
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !161

while.body9:                                      ; preds = %while.cond8
  %w15 = load i64, ptr %w, align 8, !dbg !163
  %mul16 = mul i64 %w15, 8, !dbg !163
  %i17 = load i64, ptr %i, align 8, !dbg !163
  %add18 = add i64 %mul16, %i17, !dbg !163
  %idx = alloca i64, align 8, !dbg !163
  store i64 %add18, ptr %idx, align 8, !dbg !163
    #dbg_declare(ptr %idx, !147, !DIExpression(), !164)
  %byte_len19 = load i64, ptr %byte_len, align 8, !dbg !163
  %lt20 = icmp slt i64 %add18, %byte_len19, !dbg !163
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !163
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !163
  br i1 %cond22, label %then, label %else, !dbg !163

while.end10:                                      ; preds = %while.cond8
  %w29 = load i64, ptr %w, align 8, !dbg !165
  %add30 = add i64 %w29, 1, !dbg !165
  store i64 %add30, ptr %w, align 8, !dbg !165
  br label %while.cond, !dbg !165

then:                                             ; preds = %while.body9
  %i23 = load i64, ptr %i, align 8, !dbg !166
  %mul24 = mul i64 %i23, 8, !dbg !166
  %sh = alloca i64, align 8, !dbg !166
  store i64 %mul24, ptr %sh, align 8, !dbg !166
    #dbg_declare(ptr %sh, !148, !DIExpression(), !167)
  %shr = ashr i64 %vload, %mul24, !dbg !168
  %and = and i64 %shr, 255, !dbg !168
  %b = alloca i64, align 8, !dbg !168
  store i64 %and, ptr %b, align 8, !dbg !168
    #dbg_declare(ptr %b, !149, !DIExpression(), !169)
  %out25 = load i64, ptr %out, align 8, !dbg !168
  %call26 = call i64 @List.push(i64 %out25, i64 %and), !dbg !168
  br label %merge, !dbg !168

else:                                             ; preds = %while.body9
  br label %merge, !dbg !168

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call26, %then ], [ 0, %else ], !dbg !168
  %i27 = load i64, ptr %i, align 8, !dbg !170
  %add28 = add i64 %i27, 1, !dbg !170
  store i64 %add28, ptr %i, align 8, !dbg !170
  br label %while.cond8, !dbg !170
}

declare i64 @List.push(i64, i64)

define i64 @DecodeOneOutcome.__field_get_error_code(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !162
  %error_code = load i64, ptr %f.ptr, align 8, !dbg !162
  ret i64 %error_code, !dbg !162
}

define i64 @DecodeOneOutcome.__field_set_error_code(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !162
  store i64 %1, ptr %f.ptr, align 8, !dbg !162
  ret i64 0, !dbg !162
}

define i64 @DecodeOneOutcome.__field_get_tag(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !162
  %tag = load i64, ptr %f.ptr, align 8, !dbg !162
  ret i64 %tag, !dbg !162
}

define i64 @DecodeOneOutcome.__field_set_tag(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !162
  store i64 %1, ptr %f.ptr, align 8, !dbg !162
  ret i64 0, !dbg !162
}

define i64 @DecodeOneOutcome.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !162
  %value = load i64, ptr %f.ptr, align 8, !dbg !162
  ret i64 %value, !dbg !162
}

define i64 @DecodeOneOutcome.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !162
  store i64 %1, ptr %f.ptr, align 8, !dbg !162
  ret i64 0, !dbg !162
}

define i64 @DecodeOneOutcome.__field_get_data(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !162
  %data = load i64, ptr %f.ptr, align 8, !dbg !162
  ret i64 %data, !dbg !162
}

define i64 @DecodeOneOutcome.__field_set_data(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !162
  store i64 %1, ptr %f.ptr, align 8, !dbg !162
  ret i64 0, !dbg !162
}

define i64 @DecodeOneOutcome.__field_get_new_offset(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !162
  %new_offset = load i64, ptr %f.ptr, align 8, !dbg !162
  ret i64 %new_offset, !dbg !162
}

define i64 @DecodeOneOutcome.__field_set_new_offset(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !162
  store i64 %1, ptr %f.ptr, align 8, !dbg !162
  ret i64 0, !dbg !162
}

define ptr @decode_one_outcome_err(i64 %0) !dbg !171 {
entry:
  %code = alloca i64, align 8, !dbg !162
  store i64 %0, ptr %code, align 8, !dbg !162
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !172
  %code1 = load i64, ptr %code, align 8, !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !172
  store i64 %code1, ptr %field, align 8, !dbg !172
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !172
  store i64 3, ptr %field2, align 8, !dbg !172
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !172
  store i64 0, ptr %field3, align 8, !dbg !172
  %call = call i64 @List.new(), !dbg !172
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !172
  store i64 %call, ptr %field4, align 8, !dbg !172
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !172
  store i64 0, ptr %field5, align 8, !dbg !172
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !172
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !172
  ret ptr %ret.ptr, !dbg !172
}

define ptr @decode_one_record(i64 %0, i64 %1, i64 %2) !dbg !173 {
entry:
  %shmem = alloca i64, align 8, !dbg !172
  store i64 %0, ptr %shmem, align 8, !dbg !172
  %max = alloca i64, align 8, !dbg !172
  store i64 %1, ptr %max, align 8, !dbg !172
  %off = alloca i64, align 8, !dbg !172
  store i64 %2, ptr %off, align 8, !dbg !172
  %off1 = load i64, ptr %off, align 8, !dbg !172
  %add = add i64 %off1, 8, !dbg !172
  %max2 = load i64, ptr %max, align 8, !dbg !172
  %gt = icmp sgt i64 %add, %max2, !dbg !172
  %gt.i64 = zext i1 %gt to i64, !dbg !172
  %cond = trunc i64 %gt.i64 to i1, !dbg !172
  br i1 %cond, label %then, label %else, !dbg !172

then:                                             ; preds = %entry
  %call = call ptr @decode_one_outcome_err(i64 -1), !dbg !181
  %r.nat = ptrtoint ptr %call to i64, !dbg !181
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !181
  ret ptr %ret.ptr, !dbg !181

else:                                             ; preds = %entry
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %shmem3 = load i64, ptr %shmem, align 8, !dbg !182
  %off4 = load i64, ptr %off, align 8, !dbg !182
  %add5 = add i64 %shmem3, %off4, !dbg !182
  %vload.ptr = inttoptr i64 %add5 to ptr, !dbg !182
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !182
  %tag = alloca i64, align 8, !dbg !182
  store i64 %vload, ptr %tag, align 8, !dbg !182
    #dbg_declare(ptr %tag, !175, !DIExpression(), !183)
  %cursor = alloca i64, align 8, !dbg !184
  %off6 = load i64, ptr %off, align 8, !dbg !184
  %add7 = add i64 %off6, 8, !dbg !184
  store i64 %add7, ptr %cursor, align 8, !dbg !184
    #dbg_declare(ptr %cursor, !176, !DIExpression(), !185)
  %eq = icmp eq i64 %vload, 3, !dbg !184
  %eq.i64 = zext i1 %eq to i64, !dbg !184
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !184
  br i1 %cond8, label %then9, label %else10, !dbg !184

then9:                                            ; preds = %merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !186
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !186
  store i64 0, ptr %field, align 8, !dbg !186
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !186
  store i64 3, ptr %field12, align 8, !dbg !186
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !186
  store i64 0, ptr %field13, align 8, !dbg !186
  %call14 = call i64 @List.new(), !dbg !186
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !186
  store i64 %call14, ptr %field15, align 8, !dbg !186
  %cursor16 = load i64, ptr %cursor, align 8, !dbg !186
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !186
  store i64 %cursor16, ptr %field17, align 8, !dbg !186
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !186
  %ret.ptr18 = inttoptr i64 %struct.i64 to ptr, !dbg !186
  ret ptr %ret.ptr18, !dbg !186

else10:                                           ; preds = %merge
  br label %merge11, !dbg !186

merge11:                                          ; preds = %else10
  %ne = icmp ne i64 %vload, 0, !dbg !186
  %ne.i64 = zext i1 %ne to i64, !dbg !186
  %and.l = trunc i64 %ne.i64 to i1, !dbg !186
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !186

and.rhs:                                          ; preds = %merge11
  %ne19 = icmp ne i64 %vload, 1, !dbg !186
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !186
  %and.r = trunc i64 %ne.i6420 to i1, !dbg !186
  br label %and.merge, !dbg !186

and.merge:                                        ; preds = %and.rhs, %merge11
  %and = phi i64 [ 0, %merge11 ], [ %ne.i6420, %and.rhs ], !dbg !186
  %and.l21 = trunc i64 %and to i1, !dbg !186
  br i1 %and.l21, label %and.rhs22, label %and.merge23, !dbg !186

and.rhs22:                                        ; preds = %and.merge
  %ne24 = icmp ne i64 %vload, 2, !dbg !186
  %ne.i6425 = zext i1 %ne24 to i64, !dbg !186
  %and.r26 = trunc i64 %ne.i6425 to i1, !dbg !186
  br label %and.merge23, !dbg !186

and.merge23:                                      ; preds = %and.rhs22, %and.merge
  %and27 = phi i64 [ 0, %and.merge ], [ %ne.i6425, %and.rhs22 ], !dbg !186
  %cond28 = trunc i64 %and27 to i1, !dbg !186
  br i1 %cond28, label %then29, label %else30, !dbg !186

then29:                                           ; preds = %and.merge23
  %call32 = call ptr @decode_one_outcome_err(i64 -3), !dbg !187
  %r.nat33 = ptrtoint ptr %call32 to i64, !dbg !187
  %ret.ptr34 = inttoptr i64 %r.nat33 to ptr, !dbg !187
  ret ptr %ret.ptr34, !dbg !187

else30:                                           ; preds = %and.merge23
  br label %merge31, !dbg !187

merge31:                                          ; preds = %else30
  %cursor35 = load i64, ptr %cursor, align 8, !dbg !187
  %add36 = add i64 %cursor35, 8, !dbg !187
  %max37 = load i64, ptr %max, align 8, !dbg !187
  %gt38 = icmp sgt i64 %add36, %max37, !dbg !187
  %gt.i6439 = zext i1 %gt38 to i64, !dbg !187
  %cond40 = trunc i64 %gt.i6439 to i1, !dbg !187
  br i1 %cond40, label %then41, label %else42, !dbg !187

then41:                                           ; preds = %merge31
  %call44 = call ptr @decode_one_outcome_err(i64 -1), !dbg !188
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !188
  %ret.ptr46 = inttoptr i64 %r.nat45 to ptr, !dbg !188
  ret ptr %ret.ptr46, !dbg !188

else42:                                           ; preds = %merge31
  br label %merge43, !dbg !188

merge43:                                          ; preds = %else42
  %shmem47 = load i64, ptr %shmem, align 8, !dbg !189
  %cursor48 = load i64, ptr %cursor, align 8, !dbg !189
  %add49 = add i64 %shmem47, %cursor48, !dbg !189
  %vload.ptr50 = inttoptr i64 %add49 to ptr, !dbg !189
  %vload51 = load volatile i64, ptr %vload.ptr50, align 8, !dbg !189
  %value = alloca i64, align 8, !dbg !189
  store i64 %vload51, ptr %value, align 8, !dbg !189
    #dbg_declare(ptr %value, !177, !DIExpression(), !190)
  %cursor52 = load i64, ptr %cursor, align 8, !dbg !191
  %add53 = add i64 %cursor52, 8, !dbg !191
  store i64 %add53, ptr %cursor, align 8, !dbg !191
  %data = alloca i64, align 8, !dbg !192
  %call54 = call i64 @List.new(), !dbg !192
  store i64 %call54, ptr %data, align 8, !dbg !192
    #dbg_declare(ptr %data, !178, !DIExpression(), !193)
  %eq55 = icmp eq i64 %vload, 2, !dbg !192
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !192
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !192
  br i1 %cond57, label %then58, label %else59, !dbg !192

then58:                                           ; preds = %merge43
  %max61 = load i64, ptr %max, align 8, !dbg !194
  %cursor62 = load i64, ptr %cursor, align 8, !dbg !194
  %sub = sub i64 %max61, %cursor62, !dbg !194
  %remaining = alloca i64, align 8, !dbg !194
  store i64 %sub, ptr %remaining, align 8, !dbg !194
    #dbg_declare(ptr %remaining, !179, !DIExpression(), !195)
  %call63 = call i64 @safe_padded_bytes(i64 %vload51, i64 %sub), !dbg !196
  %pad = alloca i64, align 8, !dbg !196
  store i64 %call63, ptr %pad, align 8, !dbg !196
    #dbg_declare(ptr %pad, !180, !DIExpression(), !197)
  %lt = icmp slt i64 %call63, 0, !dbg !196
  %lt.i64 = zext i1 %lt to i64, !dbg !196
  %cond64 = trunc i64 %lt.i64 to i1, !dbg !196
  br i1 %cond64, label %then65, label %else66, !dbg !196

else59:                                           ; preds = %merge43
  br label %merge60, !dbg !198

merge60:                                          ; preds = %else59, %merge67
  %ifval = phi i64 [ %add76, %merge67 ], [ 0, %else59 ], !dbg !198
  %struct77 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !199
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 0, !dbg !199
  store i64 0, ptr %field78, align 8, !dbg !199
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 1, !dbg !199
  store i64 %vload, ptr %field79, align 8, !dbg !199
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 2, !dbg !199
  store i64 %vload51, ptr %field80, align 8, !dbg !199
  %data81 = load i64, ptr %data, align 8, !dbg !199
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 3, !dbg !199
  store i64 %data81, ptr %field82, align 8, !dbg !199
  %cursor83 = load i64, ptr %cursor, align 8, !dbg !199
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 4, !dbg !199
  store i64 %cursor83, ptr %field84, align 8, !dbg !199
  %struct.i6485 = ptrtoint ptr %struct77 to i64, !dbg !199
  %ret.ptr86 = inttoptr i64 %struct.i6485 to ptr, !dbg !199
  ret ptr %ret.ptr86, !dbg !199

then65:                                           ; preds = %then58
  %call68 = call ptr @decode_one_outcome_err(i64 %call63), !dbg !200
  %r.nat69 = ptrtoint ptr %call68 to i64, !dbg !200
  %ret.ptr70 = inttoptr i64 %r.nat69 to ptr, !dbg !200
  ret ptr %ret.ptr70, !dbg !200

else66:                                           ; preds = %then58
  br label %merge67, !dbg !200

merge67:                                          ; preds = %else66
  %shmem71 = load i64, ptr %shmem, align 8, !dbg !201
  %cursor72 = load i64, ptr %cursor, align 8, !dbg !201
  %call73 = call ptr @read_bytes(i64 %shmem71, i64 %cursor72, i64 %vload51), !dbg !201
  %r.nat74 = ptrtoint ptr %call73 to i64, !dbg !201
  store i64 %r.nat74, ptr %data, align 8, !dbg !201
  %cursor75 = load i64, ptr %cursor, align 8, !dbg !198
  %add76 = add i64 %cursor75, %call63, !dbg !198
  store i64 %add76, ptr %cursor, align 8, !dbg !198
  br label %merge60, !dbg !198
}

define ptr @marshal_decode_result(i64 %0, i64 %1) !dbg !202 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !199
  store i64 %0, ptr %shmem_addr, align 8, !dbg !199
  %shmem_size = alloca i64, align 8, !dbg !199
  store i64 %1, ptr %shmem_size, align 8, !dbg !199
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !199
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !199
  %eq.i64 = zext i1 %eq to i64, !dbg !199
  %cond = trunc i64 %eq.i64 to i1, !dbg !199
  br i1 %cond, label %then, label %else, !dbg !199

then:                                             ; preds = %entry
  %call = call ptr @marshal_result_err(i64 -6), !dbg !213
  %r.nat = ptrtoint ptr %call to i64, !dbg !213
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !213
  ret ptr %ret.ptr, !dbg !213

else:                                             ; preds = %entry
  br label %merge, !dbg !213

merge:                                            ; preds = %else
  %shmem_size2 = load i64, ptr %shmem_size, align 8, !dbg !213
  %lt = icmp slt i64 %shmem_size2, 2072, !dbg !213
  %lt.i64 = zext i1 %lt to i64, !dbg !213
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !213
  br i1 %cond3, label %then4, label %else5, !dbg !213

then4:                                            ; preds = %merge
  %call7 = call ptr @marshal_result_err(i64 -1), !dbg !214
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !214
  %ret.ptr9 = inttoptr i64 %r.nat8 to ptr, !dbg !214
  ret ptr %ret.ptr9, !dbg !214

else5:                                            ; preds = %merge
  br label %merge6, !dbg !214

merge6:                                           ; preds = %else5
  %shmem_addr10 = load i64, ptr %shmem_addr, align 8, !dbg !215
  %add = add i64 %shmem_addr10, 24, !dbg !215
  %vload.ptr = inttoptr i64 %add to ptr, !dbg !215
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !215
  %status = alloca i64, align 8, !dbg !215
  store i64 %vload, ptr %status, align 8, !dbg !215
    #dbg_declare(ptr %status, !204, !DIExpression(), !216)
  %ne = icmp ne i64 %vload, 0, !dbg !215
  %ne.i64 = zext i1 %ne to i64, !dbg !215
  %cond11 = trunc i64 %ne.i64 to i1, !dbg !215
  br i1 %cond11, label %then12, label %else13, !dbg !215

then12:                                           ; preds = %merge6
  %call15 = call ptr @marshal_result_err(i64 -4), !dbg !217
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !217
  %ret.ptr17 = inttoptr i64 %r.nat16 to ptr, !dbg !217
  ret ptr %ret.ptr17, !dbg !217

else13:                                           ; preds = %merge6
  br label %merge14, !dbg !217

merge14:                                          ; preds = %else13
  %shmem_addr18 = load i64, ptr %shmem_addr, align 8, !dbg !218
  %add19 = add i64 %shmem_addr18, 2048, !dbg !218
  %vload.ptr20 = inttoptr i64 %add19 to ptr, !dbg !218
  %vload21 = load volatile i64, ptr %vload.ptr20, align 8, !dbg !218
  %reply_magic = alloca i64, align 8, !dbg !218
  store i64 %vload21, ptr %reply_magic, align 8, !dbg !218
    #dbg_declare(ptr %reply_magic, !205, !DIExpression(), !219)
  %ne22 = icmp ne i64 %vload21, 6216458703890629444, !dbg !218
  %ne.i6423 = zext i1 %ne22 to i64, !dbg !218
  %cond24 = trunc i64 %ne.i6423 to i1, !dbg !218
  br i1 %cond24, label %then25, label %else26, !dbg !218

then25:                                           ; preds = %merge14
  %call28 = call ptr @marshal_result_err(i64 -5), !dbg !220
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !220
  %ret.ptr30 = inttoptr i64 %r.nat29 to ptr, !dbg !220
  ret ptr %ret.ptr30, !dbg !220

else26:                                           ; preds = %merge14
  br label %merge27, !dbg !220

merge27:                                          ; preds = %else26
  %shmem_addr31 = load i64, ptr %shmem_addr, align 8, !dbg !221
  %add32 = add i64 %shmem_addr31, 2048, !dbg !221
  %add33 = add i64 %add32, 8, !dbg !221
  %vload.ptr34 = inttoptr i64 %add33 to ptr, !dbg !221
  %vload35 = load volatile i64, ptr %vload.ptr34, align 8, !dbg !221
  %result_count = alloca i64, align 8, !dbg !221
  store i64 %vload35, ptr %result_count, align 8, !dbg !221
    #dbg_declare(ptr %result_count, !206, !DIExpression(), !222)
  %eq36 = icmp eq i64 %vload35, 0, !dbg !221
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !221
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !221
  br i1 %cond38, label %then39, label %else40, !dbg !221

then39:                                           ; preds = %merge27
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !223
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !223
  store i64 0, ptr %field, align 8, !dbg !223
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !223
  store i64 3, ptr %field42, align 8, !dbg !223
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !223
  store i64 0, ptr %field43, align 8, !dbg !223
  %call44 = call i64 @List.new(), !dbg !223
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !223
  store i64 %call44, ptr %field45, align 8, !dbg !223
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !223
  %ret.ptr46 = inttoptr i64 %struct.i64 to ptr, !dbg !223
  ret ptr %ret.ptr46, !dbg !223

else40:                                           ; preds = %merge27
  br label %merge41, !dbg !223

merge41:                                          ; preds = %else40
  %off = alloca i64, align 8, !dbg !224
  store i64 2064, ptr %off, align 8, !dbg !224
    #dbg_declare(ptr %off, !207, !DIExpression(), !225)
  %off47 = load i64, ptr %off, align 8, !dbg !224
  %add48 = add i64 %off47, 8, !dbg !224
  %shmem_size49 = load i64, ptr %shmem_size, align 8, !dbg !224
  %gt = icmp sgt i64 %add48, %shmem_size49, !dbg !224
  %gt.i64 = zext i1 %gt to i64, !dbg !224
  %cond50 = trunc i64 %gt.i64 to i1, !dbg !224
  br i1 %cond50, label %then51, label %else52, !dbg !224

then51:                                           ; preds = %merge41
  %call54 = call ptr @marshal_result_err(i64 -1), !dbg !226
  %r.nat55 = ptrtoint ptr %call54 to i64, !dbg !226
  %ret.ptr56 = inttoptr i64 %r.nat55 to ptr, !dbg !226
  ret ptr %ret.ptr56, !dbg !226

else52:                                           ; preds = %merge41
  br label %merge53, !dbg !226

merge53:                                          ; preds = %else52
  %shmem_addr57 = load i64, ptr %shmem_addr, align 8, !dbg !227
  %off58 = load i64, ptr %off, align 8, !dbg !227
  %add59 = add i64 %shmem_addr57, %off58, !dbg !227
  %vload.ptr60 = inttoptr i64 %add59 to ptr, !dbg !227
  %vload61 = load volatile i64, ptr %vload.ptr60, align 8, !dbg !227
  %tag = alloca i64, align 8, !dbg !227
  store i64 %vload61, ptr %tag, align 8, !dbg !227
    #dbg_declare(ptr %tag, !208, !DIExpression(), !228)
  %off62 = load i64, ptr %off, align 8, !dbg !229
  %add63 = add i64 %off62, 8, !dbg !229
  store i64 %add63, ptr %off, align 8, !dbg !229
  %eq64 = icmp eq i64 %vload61, 3, !dbg !229
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !229
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !229
  br i1 %cond66, label %then67, label %else68, !dbg !229

then67:                                           ; preds = %merge53
  %struct70 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !230
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 0, !dbg !230
  store i64 0, ptr %field71, align 8, !dbg !230
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 1, !dbg !230
  store i64 3, ptr %field72, align 8, !dbg !230
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 2, !dbg !230
  store i64 0, ptr %field73, align 8, !dbg !230
  %call74 = call i64 @List.new(), !dbg !230
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 3, !dbg !230
  store i64 %call74, ptr %field75, align 8, !dbg !230
  %struct.i6476 = ptrtoint ptr %struct70 to i64, !dbg !230
  %ret.ptr77 = inttoptr i64 %struct.i6476 to ptr, !dbg !230
  ret ptr %ret.ptr77, !dbg !230

else68:                                           ; preds = %merge53
  br label %merge69, !dbg !230

merge69:                                          ; preds = %else68
  %ne78 = icmp ne i64 %vload61, 0, !dbg !230
  %ne.i6479 = zext i1 %ne78 to i64, !dbg !230
  %and.l = trunc i64 %ne.i6479 to i1, !dbg !230
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !230

and.rhs:                                          ; preds = %merge69
  %ne80 = icmp ne i64 %vload61, 1, !dbg !230
  %ne.i6481 = zext i1 %ne80 to i64, !dbg !230
  %and.r = trunc i64 %ne.i6481 to i1, !dbg !230
  br label %and.merge, !dbg !230

and.merge:                                        ; preds = %and.rhs, %merge69
  %and = phi i64 [ 0, %merge69 ], [ %ne.i6481, %and.rhs ], !dbg !230
  %and.l82 = trunc i64 %and to i1, !dbg !230
  br i1 %and.l82, label %and.rhs83, label %and.merge84, !dbg !230

and.rhs83:                                        ; preds = %and.merge
  %ne85 = icmp ne i64 %vload61, 2, !dbg !230
  %ne.i6486 = zext i1 %ne85 to i64, !dbg !230
  %and.r87 = trunc i64 %ne.i6486 to i1, !dbg !230
  br label %and.merge84, !dbg !230

and.merge84:                                      ; preds = %and.rhs83, %and.merge
  %and88 = phi i64 [ 0, %and.merge ], [ %ne.i6486, %and.rhs83 ], !dbg !230
  %cond89 = trunc i64 %and88 to i1, !dbg !230
  br i1 %cond89, label %then90, label %else91, !dbg !230

then90:                                           ; preds = %and.merge84
  %call93 = call ptr @marshal_result_err(i64 -3), !dbg !231
  %r.nat94 = ptrtoint ptr %call93 to i64, !dbg !231
  %ret.ptr95 = inttoptr i64 %r.nat94 to ptr, !dbg !231
  ret ptr %ret.ptr95, !dbg !231

else91:                                           ; preds = %and.merge84
  br label %merge92, !dbg !231

merge92:                                          ; preds = %else91
  %off96 = load i64, ptr %off, align 8, !dbg !231
  %add97 = add i64 %off96, 8, !dbg !231
  %shmem_size98 = load i64, ptr %shmem_size, align 8, !dbg !231
  %gt99 = icmp sgt i64 %add97, %shmem_size98, !dbg !231
  %gt.i64100 = zext i1 %gt99 to i64, !dbg !231
  %cond101 = trunc i64 %gt.i64100 to i1, !dbg !231
  br i1 %cond101, label %then102, label %else103, !dbg !231

then102:                                          ; preds = %merge92
  %call105 = call ptr @marshal_result_err(i64 -1), !dbg !232
  %r.nat106 = ptrtoint ptr %call105 to i64, !dbg !232
  %ret.ptr107 = inttoptr i64 %r.nat106 to ptr, !dbg !232
  ret ptr %ret.ptr107, !dbg !232

else103:                                          ; preds = %merge92
  br label %merge104, !dbg !232

merge104:                                         ; preds = %else103
  %shmem_addr108 = load i64, ptr %shmem_addr, align 8, !dbg !233
  %off109 = load i64, ptr %off, align 8, !dbg !233
  %add110 = add i64 %shmem_addr108, %off109, !dbg !233
  %vload.ptr111 = inttoptr i64 %add110 to ptr, !dbg !233
  %vload112 = load volatile i64, ptr %vload.ptr111, align 8, !dbg !233
  %value = alloca i64, align 8, !dbg !233
  store i64 %vload112, ptr %value, align 8, !dbg !233
    #dbg_declare(ptr %value, !209, !DIExpression(), !234)
  %off113 = load i64, ptr %off, align 8, !dbg !235
  %add114 = add i64 %off113, 8, !dbg !235
  store i64 %add114, ptr %off, align 8, !dbg !235
  %data = alloca i64, align 8, !dbg !236
  %call115 = call i64 @List.new(), !dbg !236
  store i64 %call115, ptr %data, align 8, !dbg !236
    #dbg_declare(ptr %data, !210, !DIExpression(), !237)
  %eq116 = icmp eq i64 %vload61, 2, !dbg !236
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !236
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !236
  br i1 %cond118, label %then119, label %else120, !dbg !236

then119:                                          ; preds = %merge104
  %shmem_size122 = load i64, ptr %shmem_size, align 8, !dbg !238
  %off123 = load i64, ptr %off, align 8, !dbg !238
  %sub = sub i64 %shmem_size122, %off123, !dbg !238
  %remaining = alloca i64, align 8, !dbg !238
  store i64 %sub, ptr %remaining, align 8, !dbg !238
    #dbg_declare(ptr %remaining, !211, !DIExpression(), !239)
  %call124 = call i64 @safe_padded_bytes(i64 %vload112, i64 %sub), !dbg !240
  %pad_i = alloca i64, align 8, !dbg !240
  store i64 %call124, ptr %pad_i, align 8, !dbg !240
    #dbg_declare(ptr %pad_i, !212, !DIExpression(), !241)
  %lt125 = icmp slt i64 %call124, 0, !dbg !240
  %lt.i64126 = zext i1 %lt125 to i64, !dbg !240
  %cond127 = trunc i64 %lt.i64126 to i1, !dbg !240
  br i1 %cond127, label %then128, label %else129, !dbg !240

else120:                                          ; preds = %merge104
  br label %merge121, !dbg !242

merge121:                                         ; preds = %else120, %merge130
  %ifval = phi i64 [ %r.nat137, %merge130 ], [ 0, %else120 ], !dbg !242
  %struct138 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !243
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct138, i32 0, i32 0, !dbg !243
  store i64 0, ptr %field139, align 8, !dbg !243
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct138, i32 0, i32 1, !dbg !243
  store i64 %vload61, ptr %field140, align 8, !dbg !243
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct138, i32 0, i32 2, !dbg !243
  store i64 %vload112, ptr %field141, align 8, !dbg !243
  %data142 = load i64, ptr %data, align 8, !dbg !243
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct138, i32 0, i32 3, !dbg !243
  store i64 %data142, ptr %field143, align 8, !dbg !243
  %struct.i64144 = ptrtoint ptr %struct138 to i64, !dbg !243
  %ret.ptr145 = inttoptr i64 %struct.i64144 to ptr, !dbg !243
  ret ptr %ret.ptr145, !dbg !243

then128:                                          ; preds = %then119
  %call131 = call ptr @marshal_result_err(i64 %call124), !dbg !244
  %r.nat132 = ptrtoint ptr %call131 to i64, !dbg !244
  %ret.ptr133 = inttoptr i64 %r.nat132 to ptr, !dbg !244
  ret ptr %ret.ptr133, !dbg !244

else129:                                          ; preds = %then119
  br label %merge130, !dbg !244

merge130:                                         ; preds = %else129
  %shmem_addr134 = load i64, ptr %shmem_addr, align 8, !dbg !242
  %off135 = load i64, ptr %off, align 8, !dbg !242
  %call136 = call ptr @read_bytes(i64 %shmem_addr134, i64 %off135, i64 %vload112), !dbg !242
  %r.nat137 = ptrtoint ptr %call136 to i64, !dbg !242
  store i64 %r.nat137, ptr %data, align 8, !dbg !242
  br label %merge121, !dbg !242
}

define void @marshal_test_write_u64_reply(i64 %0, i64 %1) !dbg !245 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !243
  store i64 %0, ptr %shmem_addr, align 8, !dbg !243
  %value = alloca i64, align 8, !dbg !243
  store i64 %1, ptr %value, align 8, !dbg !243
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !243
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !243
  %eq.i64 = zext i1 %eq to i64, !dbg !243
  %cond = trunc i64 %eq.i64 to i1, !dbg !243
  br i1 %cond, label %then, label %else, !dbg !243

then:                                             ; preds = %entry
  ret void, !dbg !246

else:                                             ; preds = %entry
  br label %merge, !dbg !246

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !246
  %add = add i64 %shmem_addr2, 24, !dbg !246
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !246
  store volatile i64 0, ptr %vstore.ptr, align 8, !dbg !246
  %shmem_addr3 = load i64, ptr %shmem_addr, align 8, !dbg !246
  %add4 = add i64 %shmem_addr3, 2048, !dbg !246
  %vstore.ptr5 = inttoptr i64 %add4 to ptr, !dbg !246
  store volatile i64 6216458703890629444, ptr %vstore.ptr5, align 8, !dbg !246
  %shmem_addr6 = load i64, ptr %shmem_addr, align 8, !dbg !246
  %add7 = add i64 %shmem_addr6, 2048, !dbg !246
  %add8 = add i64 %add7, 8, !dbg !246
  %vstore.ptr9 = inttoptr i64 %add8 to ptr, !dbg !246
  store volatile i64 1, ptr %vstore.ptr9, align 8, !dbg !246
  %shmem_addr10 = load i64, ptr %shmem_addr, align 8, !dbg !246
  %add11 = add i64 %shmem_addr10, 2048, !dbg !246
  %add12 = add i64 %add11, 16, !dbg !246
  %vstore.ptr13 = inttoptr i64 %add12 to ptr, !dbg !246
  store volatile i64 0, ptr %vstore.ptr13, align 8, !dbg !246
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !246
  %add15 = add i64 %shmem_addr14, 2048, !dbg !246
  %add16 = add i64 %add15, 24, !dbg !246
  %value17 = load i64, ptr %value, align 8, !dbg !246
  %vstore.ptr18 = inttoptr i64 %add16 to ptr, !dbg !246
  store volatile i64 %value17, ptr %vstore.ptr18, align 8, !dbg !246
  ret void, !dbg !246
}

define void @marshal_test_write_bytes_reply(i64 %0, ptr %1) !dbg !247 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !246
  store i64 %0, ptr %shmem_addr, align 8, !dbg !246
  %data = alloca i64, align 8, !dbg !246
  store ptr %1, ptr %data, align 8, !dbg !246
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !246
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !246
  %eq.i64 = zext i1 %eq to i64, !dbg !246
  %cond = trunc i64 %eq.i64 to i1, !dbg !246
  br i1 %cond, label %then, label %else, !dbg !246

then:                                             ; preds = %entry
  ret void, !dbg !252

else:                                             ; preds = %entry
  br label %merge, !dbg !252

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !252
  %add = add i64 %shmem_addr2, 24, !dbg !252
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !252
  store volatile i64 0, ptr %vstore.ptr, align 8, !dbg !252
  %shmem_addr3 = load i64, ptr %shmem_addr, align 8, !dbg !252
  %add4 = add i64 %shmem_addr3, 2048, !dbg !252
  %vstore.ptr5 = inttoptr i64 %add4 to ptr, !dbg !252
  store volatile i64 6216458703890629444, ptr %vstore.ptr5, align 8, !dbg !252
  %shmem_addr6 = load i64, ptr %shmem_addr, align 8, !dbg !252
  %add7 = add i64 %shmem_addr6, 2048, !dbg !252
  %add8 = add i64 %add7, 8, !dbg !252
  %vstore.ptr9 = inttoptr i64 %add8 to ptr, !dbg !252
  store volatile i64 1, ptr %vstore.ptr9, align 8, !dbg !252
  %shmem_addr10 = load i64, ptr %shmem_addr, align 8, !dbg !252
  %add11 = add i64 %shmem_addr10, 2048, !dbg !252
  %add12 = add i64 %add11, 16, !dbg !252
  %vstore.ptr13 = inttoptr i64 %add12 to ptr, !dbg !252
  store volatile i64 2, ptr %vstore.ptr13, align 8, !dbg !252
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !252
  %add15 = add i64 %shmem_addr14, 2048, !dbg !252
  %add16 = add i64 %add15, 24, !dbg !252
  %data17 = load i64, ptr %data, align 8, !dbg !252
  %call = call i64 @List.len(i64 %data17), !dbg !252
  %vstore.ptr18 = inttoptr i64 %add16 to ptr, !dbg !252
  store volatile i64 %call, ptr %vstore.ptr18, align 8, !dbg !252
  %w = alloca i64, align 8, !dbg !253
  store i64 0, ptr %w, align 8, !dbg !253
    #dbg_declare(ptr %w, !249, !DIExpression(), !254)
  %data19 = load i64, ptr %data, align 8, !dbg !255
  %call20 = call i64 @List.len(i64 %data19), !dbg !255
  %call21 = call i64 @padded_words(i64 %call20), !dbg !255
  %wcount = alloca i64, align 8, !dbg !255
  store i64 %call21, ptr %wcount, align 8, !dbg !255
    #dbg_declare(ptr %wcount, !250, !DIExpression(), !256)
  br label %while.cond, !dbg !257

while.cond:                                       ; preds = %while.body, %merge
  %w22 = load i64, ptr %w, align 8, !dbg !257
  %lt = icmp slt i64 %w22, %call21, !dbg !257
  %lt.i64 = zext i1 %lt to i64, !dbg !257
  %cond23 = trunc i64 %lt.i64 to i1, !dbg !257
  br i1 %cond23, label %while.body, label %while.end, !dbg !257

while.body:                                       ; preds = %while.cond
  %data24 = load i64, ptr %data, align 8, !dbg !258
  %w25 = load i64, ptr %w, align 8, !dbg !258
  %mul = mul i64 %w25, 8, !dbg !258
  %a.ptr = inttoptr i64 %data24 to ptr, !dbg !258
  %call26 = call i64 @pack_word(ptr %a.ptr, i64 %mul), !dbg !258
  %word = alloca i64, align 8, !dbg !258
  store i64 %call26, ptr %word, align 8, !dbg !258
    #dbg_declare(ptr %word, !251, !DIExpression(), !259)
  %shmem_addr27 = load i64, ptr %shmem_addr, align 8, !dbg !258
  %add28 = add i64 %shmem_addr27, 2048, !dbg !258
  %add29 = add i64 %add28, 32, !dbg !258
  %w30 = load i64, ptr %w, align 8, !dbg !258
  %mul31 = mul i64 %w30, 8, !dbg !258
  %add32 = add i64 %add29, %mul31, !dbg !258
  %vstore.ptr33 = inttoptr i64 %add32 to ptr, !dbg !258
  store volatile i64 %call26, ptr %vstore.ptr33, align 8, !dbg !258
  %w34 = load i64, ptr %w, align 8, !dbg !260
  %add35 = add i64 %w34, 1, !dbg !260
  store i64 %add35, ptr %w, align 8, !dbg !260
  br label %while.cond, !dbg !260

while.end:                                        ; preds = %while.cond
  ret void, !dbg !260
}

define void @marshal_test_corrupt_reply_magic(i64 %0) !dbg !261 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !260
  store i64 %0, ptr %shmem_addr, align 8, !dbg !260
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !260
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !260
  %eq.i64 = zext i1 %eq to i64, !dbg !260
  %cond = trunc i64 %eq.i64 to i1, !dbg !260
  br i1 %cond, label %then, label %else, !dbg !260

then:                                             ; preds = %entry
  ret void, !dbg !262

else:                                             ; preds = %entry
  br label %merge, !dbg !262

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !262
  %add = add i64 %shmem_addr2, 2048, !dbg !262
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !262
  store volatile i64 3735928559, ptr %vstore.ptr, align 8, !dbg !262
  ret void, !dbg !262
}

define i64 @marshal_test_read_magic(i64 %0) !dbg !263 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !262
  store i64 %0, ptr %shmem_addr, align 8, !dbg !262
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !262
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !262
  %eq.i64 = zext i1 %eq to i64, !dbg !262
  %cond = trunc i64 %eq.i64 to i1, !dbg !262
  br i1 %cond, label %then, label %else, !dbg !262

then:                                             ; preds = %entry
  ret i64 0, !dbg !264

else:                                             ; preds = %entry
  br label %merge, !dbg !264

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !265
  %vload.ptr = inttoptr i64 %shmem_addr2 to ptr, !dbg !265
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !265
  ret i64 %vload, !dbg !265
}

define i64 @marshal_test_read_u64(i64 %0, i64 %1) !dbg !266 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !265
  store i64 %0, ptr %shmem_addr, align 8, !dbg !265
  %offset = alloca i64, align 8, !dbg !265
  store i64 %1, ptr %offset, align 8, !dbg !265
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !265
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !265
  %eq.i64 = zext i1 %eq to i64, !dbg !265
  %cond = trunc i64 %eq.i64 to i1, !dbg !265
  br i1 %cond, label %then, label %else, !dbg !265

then:                                             ; preds = %entry
  ret i64 0, !dbg !267

else:                                             ; preds = %entry
  br label %merge, !dbg !267

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !268
  %offset3 = load i64, ptr %offset, align 8, !dbg !268
  %add = add i64 %shmem_addr2, %offset3, !dbg !268
  %vload.ptr = inttoptr i64 %add to ptr, !dbg !268
  %vload = load volatile i64, ptr %vload.ptr, align 8, !dbg !268
  ret i64 %vload, !dbg !268
}

define void @marshal_test_write_i64_reply(i64 %0, i64 %1) !dbg !269 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !268
  store i64 %0, ptr %shmem_addr, align 8, !dbg !268
  %raw = alloca i64, align 8, !dbg !268
  store i64 %1, ptr %raw, align 8, !dbg !268
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !268
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !268
  %eq.i64 = zext i1 %eq to i64, !dbg !268
  %cond = trunc i64 %eq.i64 to i1, !dbg !268
  br i1 %cond, label %then, label %else, !dbg !268

then:                                             ; preds = %entry
  ret void, !dbg !270

else:                                             ; preds = %entry
  br label %merge, !dbg !270

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !270
  %add = add i64 %shmem_addr2, 24, !dbg !270
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !270
  store volatile i64 0, ptr %vstore.ptr, align 8, !dbg !270
  %shmem_addr3 = load i64, ptr %shmem_addr, align 8, !dbg !270
  %add4 = add i64 %shmem_addr3, 2048, !dbg !270
  %vstore.ptr5 = inttoptr i64 %add4 to ptr, !dbg !270
  store volatile i64 6216458703890629444, ptr %vstore.ptr5, align 8, !dbg !270
  %shmem_addr6 = load i64, ptr %shmem_addr, align 8, !dbg !270
  %add7 = add i64 %shmem_addr6, 2048, !dbg !270
  %add8 = add i64 %add7, 8, !dbg !270
  %vstore.ptr9 = inttoptr i64 %add8 to ptr, !dbg !270
  store volatile i64 1, ptr %vstore.ptr9, align 8, !dbg !270
  %shmem_addr10 = load i64, ptr %shmem_addr, align 8, !dbg !270
  %add11 = add i64 %shmem_addr10, 2048, !dbg !270
  %add12 = add i64 %add11, 16, !dbg !270
  %vstore.ptr13 = inttoptr i64 %add12 to ptr, !dbg !270
  store volatile i64 1, ptr %vstore.ptr13, align 8, !dbg !270
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !270
  %add15 = add i64 %shmem_addr14, 2048, !dbg !270
  %add16 = add i64 %add15, 24, !dbg !270
  %raw17 = load i64, ptr %raw, align 8, !dbg !270
  %vstore.ptr18 = inttoptr i64 %add16 to ptr, !dbg !270
  store volatile i64 %raw17, ptr %vstore.ptr18, align 8, !dbg !270
  ret void, !dbg !270
}

define void @marshal_test_write_bytes_reply_raw_len(i64 %0, i64 %1) !dbg !271 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !270
  store i64 %0, ptr %shmem_addr, align 8, !dbg !270
  %raw_len = alloca i64, align 8, !dbg !270
  store i64 %1, ptr %raw_len, align 8, !dbg !270
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !270
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !270
  %eq.i64 = zext i1 %eq to i64, !dbg !270
  %cond = trunc i64 %eq.i64 to i1, !dbg !270
  br i1 %cond, label %then, label %else, !dbg !270

then:                                             ; preds = %entry
  ret void, !dbg !272

else:                                             ; preds = %entry
  br label %merge, !dbg !272

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !272
  %add = add i64 %shmem_addr2, 24, !dbg !272
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !272
  store volatile i64 0, ptr %vstore.ptr, align 8, !dbg !272
  %shmem_addr3 = load i64, ptr %shmem_addr, align 8, !dbg !272
  %add4 = add i64 %shmem_addr3, 2048, !dbg !272
  %vstore.ptr5 = inttoptr i64 %add4 to ptr, !dbg !272
  store volatile i64 6216458703890629444, ptr %vstore.ptr5, align 8, !dbg !272
  %shmem_addr6 = load i64, ptr %shmem_addr, align 8, !dbg !272
  %add7 = add i64 %shmem_addr6, 2048, !dbg !272
  %add8 = add i64 %add7, 8, !dbg !272
  %vstore.ptr9 = inttoptr i64 %add8 to ptr, !dbg !272
  store volatile i64 1, ptr %vstore.ptr9, align 8, !dbg !272
  %shmem_addr10 = load i64, ptr %shmem_addr, align 8, !dbg !272
  %add11 = add i64 %shmem_addr10, 2048, !dbg !272
  %add12 = add i64 %add11, 16, !dbg !272
  %vstore.ptr13 = inttoptr i64 %add12 to ptr, !dbg !272
  store volatile i64 2, ptr %vstore.ptr13, align 8, !dbg !272
  %shmem_addr14 = load i64, ptr %shmem_addr, align 8, !dbg !272
  %add15 = add i64 %shmem_addr14, 2048, !dbg !272
  %add16 = add i64 %add15, 24, !dbg !272
  %raw_len17 = load i64, ptr %raw_len, align 8, !dbg !272
  %vstore.ptr18 = inttoptr i64 %add16 to ptr, !dbg !272
  store volatile i64 %raw_len17, ptr %vstore.ptr18, align 8, !dbg !272
  ret void, !dbg !272
}

define void @marshal_test_write_batch_header(i64 %0, i64 %1, i64 %2) !dbg !273 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !272
  store i64 %0, ptr %shmem_addr, align 8, !dbg !272
  %count = alloca i64, align 8, !dbg !272
  store i64 %1, ptr %count, align 8, !dbg !272
  %status = alloca i64, align 8, !dbg !272
  store i64 %2, ptr %status, align 8, !dbg !272
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !272
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !272
  %eq.i64 = zext i1 %eq to i64, !dbg !272
  %cond = trunc i64 %eq.i64 to i1, !dbg !272
  br i1 %cond, label %then, label %else, !dbg !272

then:                                             ; preds = %entry
  ret void, !dbg !274

else:                                             ; preds = %entry
  br label %merge, !dbg !274

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !274
  %add = add i64 %shmem_addr2, 24, !dbg !274
  %status3 = load i64, ptr %status, align 8, !dbg !274
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !274
  store volatile i64 %status3, ptr %vstore.ptr, align 8, !dbg !274
  %shmem_addr4 = load i64, ptr %shmem_addr, align 8, !dbg !274
  %add5 = add i64 %shmem_addr4, 2048, !dbg !274
  %vstore.ptr6 = inttoptr i64 %add5 to ptr, !dbg !274
  store volatile i64 6216458703890629444, ptr %vstore.ptr6, align 8, !dbg !274
  %shmem_addr7 = load i64, ptr %shmem_addr, align 8, !dbg !274
  %add8 = add i64 %shmem_addr7, 2048, !dbg !274
  %add9 = add i64 %add8, 8, !dbg !274
  %count10 = load i64, ptr %count, align 8, !dbg !274
  %vstore.ptr11 = inttoptr i64 %add9 to ptr, !dbg !274
  store volatile i64 %count10, ptr %vstore.ptr11, align 8, !dbg !274
  ret void, !dbg !274
}

define void @marshal_test_write_at(i64 %0, i64 %1, i64 %2) !dbg !275 {
entry:
  %shmem_addr = alloca i64, align 8, !dbg !274
  store i64 %0, ptr %shmem_addr, align 8, !dbg !274
  %offset = alloca i64, align 8, !dbg !274
  store i64 %1, ptr %offset, align 8, !dbg !274
  %value = alloca i64, align 8, !dbg !274
  store i64 %2, ptr %value, align 8, !dbg !274
  %shmem_addr1 = load i64, ptr %shmem_addr, align 8, !dbg !274
  %eq = icmp eq i64 %shmem_addr1, 0, !dbg !274
  %eq.i64 = zext i1 %eq to i64, !dbg !274
  %cond = trunc i64 %eq.i64 to i1, !dbg !274
  br i1 %cond, label %then, label %else, !dbg !274

then:                                             ; preds = %entry
  ret void, !dbg !276

else:                                             ; preds = %entry
  br label %merge, !dbg !276

merge:                                            ; preds = %else
  %shmem_addr2 = load i64, ptr %shmem_addr, align 8, !dbg !276
  %offset3 = load i64, ptr %offset, align 8, !dbg !276
  %add = add i64 %shmem_addr2, %offset3, !dbg !276
  %value4 = load i64, ptr %value, align 8, !dbg !276
  %vstore.ptr = inttoptr i64 %add to ptr, !dbg !276
  store volatile i64 %value4, ptr %vstore.ptr, align 8, !dbg !276
  ret void, !dbg !276
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/marshal.vl", directory: ".")
!2 = distinct !DISubprogram(name: "marshal_tag_code", linkageName: "marshal_tag_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 72, column: 31, scope: !2)
!6 = !DILocation(line: 69, column: 31, scope: !2)
!7 = !DILocation(line: 70, column: 31, scope: !2)
!8 = !DILocation(line: 71, column: 31, scope: !2)
!9 = distinct !DISubprogram(name: "marshal_tag_name", linkageName: "marshal_tag_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = !DILocation(line: 81, column: 31, scope: !9)
!11 = !DILocation(line: 78, column: 31, scope: !9)
!12 = !DILocation(line: 79, column: 31, scope: !9)
!13 = !DILocation(line: 80, column: 31, scope: !9)
!14 = distinct !DISubprogram(name: "marshal_arg_u64", linkageName: "marshal_arg_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 101, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "marshal_arg_i64", linkageName: "marshal_arg_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 112, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "marshal_arg_bytes", linkageName: "marshal_arg_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 116, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "marshal_arg_void", linkageName: "marshal_arg_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 120, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "marshal_arg_tag", linkageName: "marshal_arg_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 124, column: 53, scope: !22)
!24 = distinct !DISubprogram(name: "marshal_arg_value", linkageName: "marshal_arg_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 125, column: 53, scope: !24)
!26 = distinct !DISubprogram(name: "marshal_arg_data_len", linkageName: "marshal_arg_data_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 126, column: 53, scope: !26)
!28 = distinct !DISubprogram(name: "marshal_result_ok", linkageName: "marshal_result_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 129, column: 58, scope: !28)
!30 = distinct !DISubprogram(name: "marshal_result_error_code", linkageName: "marshal_result_error_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 130, column: 59, scope: !30)
!32 = distinct !DISubprogram(name: "marshal_result_tag", linkageName: "marshal_result_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 131, column: 58, scope: !32)
!34 = distinct !DISubprogram(name: "marshal_result_value", linkageName: "marshal_result_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 132, column: 58, scope: !34)
!36 = distinct !DISubprogram(name: "marshal_result_data_len", linkageName: "marshal_result_data_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 133, column: 58, scope: !36)
!38 = distinct !DISubprogram(name: "marshal_result_data_byte", linkageName: "marshal_result_data_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 135, column: 28, scope: !38)
!40 = !DILocation(line: 136, column: 5, scope: !38)
!41 = distinct !DISubprogram(name: "marshal_result_err", linkageName: "marshal_result_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 140, column: 5, scope: !41)
!43 = distinct !DISubprogram(name: "padded_words", linkageName: "padded_words", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 149, column: 5, scope: !43)
!45 = distinct !DISubprogram(name: "padded_bytes", linkageName: "padded_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 154, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "safe_padded_bytes", linkageName: "safe_padded_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !51}
!49 = !DILocalVariable(name: "high_bit", scope: !47, file: !1, line: 171, type: !50)
!50 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!51 = !DILocalVariable(name: "padded", scope: !47, file: !1, line: 174, type: !50)
!52 = !DILocation(line: 171, column: 5, scope: !47)
!53 = !DILocation(line: 171, scope: !47)
!54 = !DILocation(line: 172, column: 24, scope: !47)
!55 = !DILocation(line: 173, column: 31, scope: !47)
!56 = !DILocation(line: 174, column: 5, scope: !47)
!57 = !DILocation(line: 174, scope: !47)
!58 = !DILocation(line: 175, column: 29, scope: !47)
!59 = !DILocation(line: 176, column: 5, scope: !47)
!60 = distinct !DISubprogram(name: "pack_word", linkageName: "pack_word", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66}
!62 = !DILocalVariable(name: "word", scope: !60, file: !1, line: 182, type: !50)
!63 = !DILocalVariable(name: "i", scope: !60, file: !1, line: 183, type: !50)
!64 = !DILocalVariable(name: "len", scope: !60, file: !1, line: 184, type: !50)
!65 = !DILocalVariable(name: "idx", scope: !60, file: !1, line: 186, type: !50)
!66 = !DILocalVariable(name: "b", scope: !60, file: !1, line: 188, type: !50)
!67 = !DILocation(line: 182, column: 5, scope: !60)
!68 = !DILocation(line: 182, scope: !60)
!69 = !DILocation(line: 183, column: 5, scope: !60)
!70 = !DILocation(line: 183, scope: !60)
!71 = !DILocation(line: 184, column: 5, scope: !60)
!72 = !DILocation(line: 184, scope: !60)
!73 = !DILocation(line: 185, column: 5, scope: !60)
!74 = !DILocation(line: 186, column: 9, scope: !60)
!75 = !DILocation(line: 186, scope: !60)
!76 = !DILocation(line: 193, column: 5, scope: !60)
!77 = !DILocation(line: 188, column: 13, scope: !60)
!78 = !DILocation(line: 188, scope: !60)
!79 = !DILocation(line: 189, column: 18, scope: !60)
!80 = !DILocation(line: 191, column: 11, scope: !60)
!81 = distinct !DISubprogram(name: "encode_one_arg", linkageName: "encode_one_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85, !86, !87, !88}
!83 = !DILocalVariable(name: "off", scope: !81, file: !1, line: 200, type: !50)
!84 = !DILocalVariable(name: "blen", scope: !81, file: !1, line: 216, type: !50)
!85 = !DILocalVariable(name: "pad", scope: !81, file: !1, line: 217, type: !50)
!86 = !DILocalVariable(name: "w", scope: !81, file: !1, line: 219, type: !50)
!87 = !DILocalVariable(name: "wcount", scope: !81, file: !1, line: 220, type: !50)
!88 = !DILocalVariable(name: "word", scope: !81, file: !1, line: 222, type: !50)
!89 = !DILocation(line: 200, column: 5, scope: !81)
!90 = !DILocation(line: 200, scope: !81)
!91 = !DILocation(line: 202, column: 24, scope: !81)
!92 = !DILocation(line: 204, column: 9, scope: !81)
!93 = !DILocation(line: 207, column: 9, scope: !81)
!94 = !DILocation(line: 211, column: 24, scope: !81)
!95 = !DILocation(line: 213, column: 9, scope: !81)
!96 = !DILocation(line: 216, column: 9, scope: !81)
!97 = !DILocation(line: 216, scope: !81)
!98 = !DILocation(line: 217, column: 9, scope: !81)
!99 = !DILocation(line: 217, scope: !81)
!100 = !DILocation(line: 226, column: 13, scope: !81)
!101 = !DILocation(line: 228, column: 5, scope: !81)
!102 = !DILocation(line: 218, column: 30, scope: !81)
!103 = !DILocation(line: 219, column: 9, scope: !81)
!104 = !DILocation(line: 219, scope: !81)
!105 = !DILocation(line: 220, column: 9, scope: !81)
!106 = !DILocation(line: 220, scope: !81)
!107 = !DILocation(line: 221, column: 9, scope: !81)
!108 = !DILocation(line: 222, column: 13, scope: !81)
!109 = !DILocation(line: 222, scope: !81)
!110 = !DILocation(line: 224, column: 15, scope: !81)
!111 = distinct !DISubprogram(name: "marshal_encode", linkageName: "marshal_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113, !114, !115, !116, !117, !118}
!113 = !DILocalVariable(name: "arg_max", scope: !111, file: !1, line: 239, type: !50)
!114 = !DILocalVariable(name: "off", scope: !111, file: !1, line: 256, type: !50)
!115 = !DILocalVariable(name: "i", scope: !111, file: !1, line: 257, type: !50)
!116 = !DILocalVariable(name: "n", scope: !111, file: !1, line: 258, type: !50)
!117 = !DILocalVariable(name: "arg", scope: !111, file: !1, line: 260, type: !50)
!118 = !DILocalVariable(name: "next", scope: !111, file: !1, line: 261, type: !50)
!119 = !DILocation(line: 235, column: 26, scope: !111)
!120 = !DILocation(line: 236, column: 35, scope: !111)
!121 = !DILocation(line: 239, column: 5, scope: !111)
!122 = !DILocation(line: 239, scope: !111)
!123 = !DILocation(line: 241, column: 17, scope: !111)
!124 = !DILocation(line: 243, column: 32, scope: !111)
!125 = !DILocation(line: 256, column: 5, scope: !111)
!126 = !DILocation(line: 256, scope: !111)
!127 = !DILocation(line: 257, column: 5, scope: !111)
!128 = !DILocation(line: 257, scope: !111)
!129 = !DILocation(line: 258, column: 5, scope: !111)
!130 = !DILocation(line: 258, scope: !111)
!131 = !DILocation(line: 259, column: 5, scope: !111)
!132 = !DILocation(line: 260, column: 9, scope: !111)
!133 = !DILocation(line: 260, scope: !111)
!134 = !DILocation(line: 261, column: 9, scope: !111)
!135 = !DILocation(line: 261, scope: !111)
!136 = !DILocation(line: 266, column: 5, scope: !111)
!137 = !DILocation(line: 262, column: 23, scope: !111)
!138 = !DILocation(line: 263, column: 13, scope: !111)
!139 = !DILocation(line: 264, column: 11, scope: !111)
!140 = distinct !DISubprogram(name: "read_bytes", linkageName: "read_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !148, !149}
!142 = !DILocalVariable(name: "out", scope: !140, file: !1, line: 276, type: !50)
!143 = !DILocalVariable(name: "w", scope: !140, file: !1, line: 277, type: !50)
!144 = !DILocalVariable(name: "wcount", scope: !140, file: !1, line: 278, type: !50)
!145 = !DILocalVariable(name: "word", scope: !140, file: !1, line: 280, type: !50)
!146 = !DILocalVariable(name: "i", scope: !140, file: !1, line: 281, type: !50)
!147 = !DILocalVariable(name: "idx", scope: !140, file: !1, line: 283, type: !50)
!148 = !DILocalVariable(name: "sh", scope: !140, file: !1, line: 285, type: !50)
!149 = !DILocalVariable(name: "b", scope: !140, file: !1, line: 286, type: !50)
!150 = !DILocation(line: 276, column: 5, scope: !140)
!151 = !DILocation(line: 276, scope: !140)
!152 = !DILocation(line: 277, column: 5, scope: !140)
!153 = !DILocation(line: 277, scope: !140)
!154 = !DILocation(line: 278, column: 5, scope: !140)
!155 = !DILocation(line: 278, scope: !140)
!156 = !DILocation(line: 279, column: 5, scope: !140)
!157 = !DILocation(line: 280, column: 9, scope: !140)
!158 = !DILocation(line: 280, scope: !140)
!159 = !DILocation(line: 281, column: 9, scope: !140)
!160 = !DILocation(line: 281, scope: !140)
!161 = !DILocation(line: 282, column: 9, scope: !140)
!162 = !DILocation(line: 293, column: 5, scope: !140)
!163 = !DILocation(line: 283, column: 13, scope: !140)
!164 = !DILocation(line: 283, scope: !140)
!165 = !DILocation(line: 291, column: 11, scope: !140)
!166 = !DILocation(line: 285, column: 17, scope: !140)
!167 = !DILocation(line: 285, scope: !140)
!168 = !DILocation(line: 286, column: 17, scope: !140)
!169 = !DILocation(line: 286, scope: !140)
!170 = !DILocation(line: 289, column: 15, scope: !140)
!171 = distinct !DISubprogram(name: "decode_one_outcome_err", linkageName: "decode_one_outcome_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!172 = !DILocation(line: 318, column: 5, scope: !171)
!173 = distinct !DISubprogram(name: "decode_one_record", linkageName: "decode_one_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !174)
!174 = !{!175, !176, !177, !178, !179, !180}
!175 = !DILocalVariable(name: "tag", scope: !173, file: !1, line: 328, type: !50)
!176 = !DILocalVariable(name: "cursor", scope: !173, file: !1, line: 329, type: !50)
!177 = !DILocalVariable(name: "value", scope: !173, file: !1, line: 341, type: !50)
!178 = !DILocalVariable(name: "data", scope: !173, file: !1, line: 344, type: !50)
!179 = !DILocalVariable(name: "remaining", scope: !173, file: !1, line: 346, type: !50)
!180 = !DILocalVariable(name: "pad", scope: !173, file: !1, line: 347, type: !50)
!181 = !DILocation(line: 327, column: 24, scope: !173)
!182 = !DILocation(line: 328, column: 5, scope: !173)
!183 = !DILocation(line: 328, scope: !173)
!184 = !DILocation(line: 329, column: 5, scope: !173)
!185 = !DILocation(line: 329, scope: !173)
!186 = !DILocation(line: 332, column: 9, scope: !173)
!187 = !DILocation(line: 337, column: 9, scope: !173)
!188 = !DILocation(line: 340, column: 27, scope: !173)
!189 = !DILocation(line: 341, column: 5, scope: !173)
!190 = !DILocation(line: 341, scope: !173)
!191 = !DILocation(line: 342, column: 12, scope: !173)
!192 = !DILocation(line: 344, column: 5, scope: !173)
!193 = !DILocation(line: 344, scope: !173)
!194 = !DILocation(line: 346, column: 9, scope: !173)
!195 = !DILocation(line: 346, scope: !173)
!196 = !DILocation(line: 347, column: 9, scope: !173)
!197 = !DILocation(line: 347, scope: !173)
!198 = !DILocation(line: 350, column: 16, scope: !173)
!199 = !DILocation(line: 352, column: 5, scope: !173)
!200 = !DILocation(line: 348, column: 22, scope: !173)
!201 = !DILocation(line: 349, column: 14, scope: !173)
!202 = distinct !DISubprogram(name: "marshal_decode_result", linkageName: "marshal_decode_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204, !205, !206, !207, !208, !209, !210, !211, !212}
!204 = !DILocalVariable(name: "status", scope: !202, file: !1, line: 370, type: !50)
!205 = !DILocalVariable(name: "reply_magic", scope: !202, file: !1, line: 373, type: !50)
!206 = !DILocalVariable(name: "result_count", scope: !202, file: !1, line: 378, type: !50)
!207 = !DILocalVariable(name: "off", scope: !202, file: !1, line: 383, type: !50)
!208 = !DILocalVariable(name: "tag", scope: !202, file: !1, line: 385, type: !50)
!209 = !DILocalVariable(name: "value", scope: !202, file: !1, line: 396, type: !50)
!210 = !DILocalVariable(name: "data", scope: !202, file: !1, line: 399, type: !50)
!211 = !DILocalVariable(name: "remaining", scope: !202, file: !1, line: 402, type: !50)
!212 = !DILocalVariable(name: "pad_i", scope: !202, file: !1, line: 403, type: !50)
!213 = !DILocation(line: 364, column: 26, scope: !202)
!214 = !DILocation(line: 366, column: 9, scope: !202)
!215 = !DILocation(line: 370, column: 5, scope: !202)
!216 = !DILocation(line: 370, scope: !202)
!217 = !DILocation(line: 371, column: 22, scope: !202)
!218 = !DILocation(line: 373, column: 5, scope: !202)
!219 = !DILocation(line: 373, scope: !202)
!220 = !DILocation(line: 375, column: 9, scope: !202)
!221 = !DILocation(line: 378, column: 5, scope: !202)
!222 = !DILocation(line: 378, scope: !202)
!223 = !DILocation(line: 380, column: 9, scope: !202)
!224 = !DILocation(line: 383, column: 5, scope: !202)
!225 = !DILocation(line: 383, scope: !202)
!226 = !DILocation(line: 384, column: 31, scope: !202)
!227 = !DILocation(line: 385, column: 5, scope: !202)
!228 = !DILocation(line: 385, scope: !202)
!229 = !DILocation(line: 386, column: 9, scope: !202)
!230 = !DILocation(line: 389, column: 9, scope: !202)
!231 = !DILocation(line: 392, column: 9, scope: !202)
!232 = !DILocation(line: 395, column: 31, scope: !202)
!233 = !DILocation(line: 396, column: 5, scope: !202)
!234 = !DILocation(line: 396, scope: !202)
!235 = !DILocation(line: 397, column: 9, scope: !202)
!236 = !DILocation(line: 399, column: 5, scope: !202)
!237 = !DILocation(line: 399, scope: !202)
!238 = !DILocation(line: 402, column: 9, scope: !202)
!239 = !DILocation(line: 402, scope: !202)
!240 = !DILocation(line: 403, column: 9, scope: !202)
!241 = !DILocation(line: 403, scope: !202)
!242 = !DILocation(line: 405, column: 14, scope: !202)
!243 = !DILocation(line: 407, column: 5, scope: !202)
!244 = !DILocation(line: 404, column: 24, scope: !202)
!245 = distinct !DISubprogram(name: "marshal_test_write_u64_reply", linkageName: "marshal_test_write_u64_reply", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!246 = !DILocation(line: 419, column: 26, scope: !245)
!247 = distinct !DISubprogram(name: "marshal_test_write_bytes_reply", linkageName: "marshal_test_write_bytes_reply", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250, !251}
!249 = !DILocalVariable(name: "w", scope: !247, file: !1, line: 435, type: !50)
!250 = !DILocalVariable(name: "wcount", scope: !247, file: !1, line: 436, type: !50)
!251 = !DILocalVariable(name: "word", scope: !247, file: !1, line: 438, type: !50)
!252 = !DILocation(line: 429, column: 26, scope: !247)
!253 = !DILocation(line: 435, column: 5, scope: !247)
!254 = !DILocation(line: 435, scope: !247)
!255 = !DILocation(line: 436, column: 5, scope: !247)
!256 = !DILocation(line: 436, scope: !247)
!257 = !DILocation(line: 437, column: 5, scope: !247)
!258 = !DILocation(line: 438, column: 9, scope: !247)
!259 = !DILocation(line: 438, scope: !247)
!260 = !DILocation(line: 440, column: 11, scope: !247)
!261 = distinct !DISubprogram(name: "marshal_test_corrupt_reply_magic", linkageName: "marshal_test_corrupt_reply_magic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!262 = !DILocation(line: 446, column: 26, scope: !261)
!263 = distinct !DISubprogram(name: "marshal_test_read_magic", linkageName: "marshal_test_read_magic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!264 = !DILocation(line: 452, column: 26, scope: !263)
!265 = !DILocation(line: 453, column: 5, scope: !263)
!266 = distinct !DISubprogram(name: "marshal_test_read_u64", linkageName: "marshal_test_read_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!267 = !DILocation(line: 457, column: 26, scope: !266)
!268 = !DILocation(line: 458, column: 5, scope: !266)
!269 = distinct !DISubprogram(name: "marshal_test_write_i64_reply", linkageName: "marshal_test_write_i64_reply", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!270 = !DILocation(line: 464, column: 26, scope: !269)
!271 = distinct !DISubprogram(name: "marshal_test_write_bytes_reply_raw_len", linkageName: "marshal_test_write_bytes_reply_raw_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!272 = !DILocation(line: 475, column: 26, scope: !271)
!273 = distinct !DISubprogram(name: "marshal_test_write_batch_header", linkageName: "marshal_test_write_batch_header", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!274 = !DILocation(line: 486, column: 26, scope: !273)
!275 = distinct !DISubprogram(name: "marshal_test_write_at", linkageName: "marshal_test_write_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!276 = !DILocation(line: 497, column: 26, scope: !275)
