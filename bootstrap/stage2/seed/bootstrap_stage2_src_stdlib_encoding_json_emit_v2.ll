; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/emit_v2.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/emit_v2.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_f64_to_string(i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @json_escape_string(i64)

declare i64 @dual_buf_new(i64)

declare i64 @dual_buf_reset(i64)

declare i64 @dual_buf_free(i64)

declare i64 @dual_buf_ensure(i64, i64)

declare i64 @dual_buf_write_byte(i64, i64)

declare i64 @dual_buf_write_bytes(i64, i64)

declare i64 @dual_buf_write_i64(i64, i64)

declare i64 @dual_buf_push_byte(i64, i64)

declare i64 @dual_buf_pop_byte(i64)

declare i64 @dual_buf_peek_byte(i64)

declare i64 @dual_buf_front_len(i64)

declare i64 @dual_buf_back_len(i64)

declare i64 @dual_buf_to_string(i64)

define i64 @DualBuffer.__field_get_data(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %data = load i64, ptr %f.ptr, align 8
  ret i64 %data
}

define i64 @DualBuffer.__field_set_data(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DualBuffer.__field_get_capacity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %capacity = load i64, ptr %f.ptr, align 8
  ret i64 %capacity
}

define i64 @DualBuffer.__field_set_capacity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DualBuffer.__field_get_front(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %front = load i64, ptr %f.ptr, align 8
  ret i64 %front
}

define i64 @DualBuffer.__field_set_front(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DualBuffer.__field_get_back(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %back = load i64, ptr %f.ptr, align 8
  ret i64 %back
}

define i64 @DualBuffer.__field_set_back(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @json2_needs_comma(i64 %0) !dbg !2 {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 8
  %buf1 = load i64, ptr %buf, align 8, !tbaa !8
  %call = call i64 @dual_buf_back_len(i64 %buf1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %buf2 = load i64, ptr %buf, align 8, !dbg !13, !tbaa !8
  %call3 = call i64 @dual_buf_peek_byte(i64 %buf2), !dbg !13
  %flag = alloca i64, align 8, !dbg !13
  store i64 %call3, ptr %flag, align 8, !dbg !13
    #dbg_declare(ptr %flag, !6, !DIExpression(), !14)
  %eq4 = icmp eq i64 %call3, 1, !dbg !15
  %eq.i645 = zext i1 %eq4 to i64, !dbg !15
  ret i64 %eq.i645, !dbg !15
}

define internal i64 @json2_set_comma(i64 %0, i64 %1) !dbg !16 {
entry:
  %buf = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %buf, align 8, !dbg !15
  %val = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %val, align 8, !dbg !15
  %buf1 = load i64, ptr %buf, align 8, !dbg !15, !tbaa !8
  %call = call i64 @dual_buf_back_len(i64 %buf1), !dbg !15
  %eq = icmp eq i64 %call, 0, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i64 0, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %buf2 = load i64, ptr %buf, align 8, !dbg !17, !tbaa !8
  %call3 = call i64 @dual_buf_pop_byte(i64 %buf2), !dbg !17
  %buf4 = load i64, ptr %buf, align 8, !dbg !17, !tbaa !8
  %val5 = load i64, ptr %val, align 8, !dbg !17, !tbaa !8
  %call6 = call i64 @dual_buf_push_byte(i64 %buf4, i64 %val5), !dbg !17
  ret i64 0, !dbg !18
}

define internal i64 @json2_emit_comma(i64 %0) !dbg !19 {
entry:
  %buf = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %buf, align 8, !dbg !18
  %buf1 = load i64, ptr %buf, align 8, !dbg !18, !tbaa !8
  %call = call i64 @json2_needs_comma(i64 %buf1), !dbg !18
  %cond = trunc i64 %call to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  %buf2 = load i64, ptr %buf, align 8, !dbg !18, !tbaa !8
  %call3 = call i64 @dual_buf_write_byte(i64 %buf2, i64 44), !dbg !18
  br label %merge, !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !18
  ret i64 0, !dbg !20
}

define internal i64 @json2_write_quoted(i64 %0, i64 %1) !dbg !21 {
entry:
  %buf = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %buf, align 8, !dbg !20
  %val = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %val, align 8, !dbg !20
  %buf1 = load i64, ptr %buf, align 8, !dbg !20, !tbaa !8
  %call = call i64 @dual_buf_write_byte(i64 %buf1, i64 34), !dbg !20
  %val2 = load i64, ptr %val, align 8, !dbg !24, !tbaa !8
  %call3 = call i64 @json_escape_string(i64 %val2), !dbg !24
  %escaped = alloca i64, align 8, !dbg !24
  store i64 %call3, ptr %escaped, align 8, !dbg !24
    #dbg_declare(ptr %escaped, !23, !DIExpression(), !25)
  %buf4 = load i64, ptr %buf, align 8, !dbg !24, !tbaa !8
  %call5 = call i64 @dual_buf_write_bytes(i64 %buf4, i64 %call3), !dbg !24
  %buf6 = load i64, ptr %buf, align 8, !dbg !24, !tbaa !8
  %call7 = call i64 @dual_buf_write_byte(i64 %buf6, i64 34), !dbg !24
  ret i64 0, !dbg !26
}

define i64 @json_build2_init(i64 %0) !dbg !27 {
entry:
  %buf = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %buf, align 8, !dbg !26
  %buf1 = load i64, ptr %buf, align 8, !dbg !26, !tbaa !8
  %call = call i64 @dual_buf_reset(i64 %buf1), !dbg !26
  %buf2 = load i64, ptr %buf, align 8, !dbg !26, !tbaa !8
  %call3 = call i64 @dual_buf_push_byte(i64 %buf2, i64 0), !dbg !26
  ret i64 0, !dbg !28
}

define i64 @json_build2_object_open(i64 %0) !dbg !29 {
entry:
  %buf = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %buf, align 8, !dbg !28
  %buf1 = load i64, ptr %buf, align 8, !dbg !28, !tbaa !8
  %call = call i64 @json2_emit_comma(i64 %buf1), !dbg !28
  %buf2 = load i64, ptr %buf, align 8, !dbg !28, !tbaa !8
  %call3 = call i64 @dual_buf_write_byte(i64 %buf2, i64 123), !dbg !28
  %buf4 = load i64, ptr %buf, align 8, !dbg !28, !tbaa !8
  %call5 = call i64 @json2_set_comma(i64 %buf4, i64 1), !dbg !28
  %buf6 = load i64, ptr %buf, align 8, !dbg !28, !tbaa !8
  %call7 = call i64 @dual_buf_push_byte(i64 %buf6, i64 0), !dbg !28
  ret i64 0, !dbg !30
}

define i64 @json_build2_object_close(i64 %0) !dbg !31 {
entry:
  %buf = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %buf, align 8, !dbg !30
  %buf1 = load i64, ptr %buf, align 8, !dbg !30, !tbaa !8
  %call = call i64 @dual_buf_write_byte(i64 %buf1, i64 125), !dbg !30
  %buf2 = load i64, ptr %buf, align 8, !dbg !30, !tbaa !8
  %call3 = call i64 @dual_buf_pop_byte(i64 %buf2), !dbg !30
  ret i64 0, !dbg !32
}

define i64 @json_build2_array_open(i64 %0) !dbg !33 {
entry:
  %buf = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %buf, align 8, !dbg !32
  %buf1 = load i64, ptr %buf, align 8, !dbg !32, !tbaa !8
  %call = call i64 @json2_emit_comma(i64 %buf1), !dbg !32
  %buf2 = load i64, ptr %buf, align 8, !dbg !32, !tbaa !8
  %call3 = call i64 @dual_buf_write_byte(i64 %buf2, i64 91), !dbg !32
  %buf4 = load i64, ptr %buf, align 8, !dbg !32, !tbaa !8
  %call5 = call i64 @json2_set_comma(i64 %buf4, i64 1), !dbg !32
  %buf6 = load i64, ptr %buf, align 8, !dbg !32, !tbaa !8
  %call7 = call i64 @dual_buf_push_byte(i64 %buf6, i64 0), !dbg !32
  ret i64 0, !dbg !34
}

define i64 @json_build2_array_close(i64 %0) !dbg !35 {
entry:
  %buf = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %buf, align 8, !dbg !34
  %buf1 = load i64, ptr %buf, align 8, !dbg !34, !tbaa !8
  %call = call i64 @dual_buf_write_byte(i64 %buf1, i64 93), !dbg !34
  %buf2 = load i64, ptr %buf, align 8, !dbg !34, !tbaa !8
  %call3 = call i64 @dual_buf_pop_byte(i64 %buf2), !dbg !34
  ret i64 0, !dbg !36
}

define i64 @json_build2_key(i64 %0, i64 %1) !dbg !37 {
entry:
  %buf = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %buf, align 8, !dbg !36
  %key = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %key, align 8, !dbg !36
  %buf1 = load i64, ptr %buf, align 8, !dbg !36, !tbaa !8
  %call = call i64 @json2_emit_comma(i64 %buf1), !dbg !36
  %buf2 = load i64, ptr %buf, align 8, !dbg !36, !tbaa !8
  %key3 = load i64, ptr %key, align 8, !dbg !36, !tbaa !8
  %call4 = call i64 @json2_write_quoted(i64 %buf2, i64 %key3), !dbg !36
  %buf5 = load i64, ptr %buf, align 8, !dbg !36, !tbaa !8
  %call6 = call i64 @dual_buf_write_byte(i64 %buf5, i64 58), !dbg !36
  %buf7 = load i64, ptr %buf, align 8, !dbg !36, !tbaa !8
  %call8 = call i64 @json2_set_comma(i64 %buf7, i64 0), !dbg !36
  ret i64 0, !dbg !38
}

define i64 @json_build2_string(i64 %0, i64 %1) !dbg !39 {
entry:
  %buf = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %buf, align 8, !dbg !38
  %val = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %val, align 8, !dbg !38
  %buf1 = load i64, ptr %buf, align 8, !dbg !38, !tbaa !8
  %call = call i64 @json2_emit_comma(i64 %buf1), !dbg !38
  %buf2 = load i64, ptr %buf, align 8, !dbg !38, !tbaa !8
  %val3 = load i64, ptr %val, align 8, !dbg !38, !tbaa !8
  %call4 = call i64 @json2_write_quoted(i64 %buf2, i64 %val3), !dbg !38
  %buf5 = load i64, ptr %buf, align 8, !dbg !38, !tbaa !8
  %call6 = call i64 @json2_set_comma(i64 %buf5, i64 1), !dbg !38
  ret i64 0, !dbg !40
}

define i64 @json_build2_number(i64 %0, i64 %1) !dbg !41 {
entry:
  %buf = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %buf, align 8, !dbg !40
  %val = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %val, align 8, !dbg !40
  %buf1 = load i64, ptr %buf, align 8, !dbg !40, !tbaa !8
  %call = call i64 @json2_emit_comma(i64 %buf1), !dbg !40
  %val2 = load i64, ptr %val, align 8, !dbg !44, !tbaa !8
  %call3 = call i64 @__vela_i64_to_string(i64 %val2), !dbg !44
  %s = alloca i64, align 8, !dbg !44
  store i64 %call3, ptr %s, align 8, !dbg !44
    #dbg_declare(ptr %s, !43, !DIExpression(), !45)
  %buf4 = load i64, ptr %buf, align 8, !dbg !44, !tbaa !8
  %call5 = call i64 @dual_buf_write_bytes(i64 %buf4, i64 %call3), !dbg !44
  %buf6 = load i64, ptr %buf, align 8, !dbg !44, !tbaa !8
  %call7 = call i64 @json2_set_comma(i64 %buf6, i64 1), !dbg !44
  ret i64 0, !dbg !46
}

define i64 @json_build2_float(i64 %0, i64 %1) !dbg !47 {
entry:
  %buf = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %buf, align 8, !dbg !46
  %val = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %val, align 8, !dbg !46
  %buf1 = load i64, ptr %buf, align 8, !dbg !46, !tbaa !8
  %call = call i64 @json2_emit_comma(i64 %buf1), !dbg !46
  %val2 = load i64, ptr %val, align 8, !dbg !50, !tbaa !8
  %call3 = call i64 @__vela_f64_to_string(i64 %val2), !dbg !50
  %s = alloca i64, align 8, !dbg !50
  store i64 %call3, ptr %s, align 8, !dbg !50
    #dbg_declare(ptr %s, !49, !DIExpression(), !51)
  %buf4 = load i64, ptr %buf, align 8, !dbg !50, !tbaa !8
  %call5 = call i64 @dual_buf_write_bytes(i64 %buf4, i64 %call3), !dbg !50
  %buf6 = load i64, ptr %buf, align 8, !dbg !50, !tbaa !8
  %call7 = call i64 @json2_set_comma(i64 %buf6, i64 1), !dbg !50
  ret i64 0, !dbg !52
}

define i64 @json_build2_bool(i64 %0, i64 %1) !dbg !53 {
entry:
  %buf = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %buf, align 8, !dbg !52
  %val = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %val, align 8, !dbg !52
  %buf1 = load i64, ptr %buf, align 8, !dbg !52, !tbaa !8
  %call = call i64 @json2_emit_comma(i64 %buf1), !dbg !52
  %val2 = load i64, ptr %val, align 8, !dbg !52, !tbaa !8
  %cond = trunc i64 %val2 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  %buf3 = load i64, ptr %buf, align 8, !dbg !52, !tbaa !8
  %call4 = call i64 @dual_buf_write_bytes(i64 %buf3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !52
  br label %merge, !dbg !52

else:                                             ; preds = %entry
  %buf5 = load i64, ptr %buf, align 8, !dbg !52, !tbaa !8
  %call6 = call i64 @dual_buf_write_bytes(i64 %buf5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !52
  br label %merge, !dbg !52

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ %call6, %else ], !dbg !52
  %buf7 = load i64, ptr %buf, align 8, !dbg !52, !tbaa !8
  %call8 = call i64 @json2_set_comma(i64 %buf7, i64 1), !dbg !52
  ret i64 0, !dbg !54
}

define i64 @json_build2_null(i64 %0) !dbg !55 {
entry:
  %buf = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %buf, align 8, !dbg !54
  %buf1 = load i64, ptr %buf, align 8, !dbg !54, !tbaa !8
  %call = call i64 @json2_emit_comma(i64 %buf1), !dbg !54
  %buf2 = load i64, ptr %buf, align 8, !dbg !54, !tbaa !8
  %call3 = call i64 @dual_buf_write_bytes(i64 %buf2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !54
  %buf4 = load i64, ptr %buf, align 8, !dbg !54, !tbaa !8
  %call5 = call i64 @json2_set_comma(i64 %buf4, i64 1), !dbg !54
  ret i64 0, !dbg !56
}

define i64 @json_build2_raw(i64 %0, i64 %1) !dbg !57 {
entry:
  %buf = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %buf, align 8, !dbg !56
  %json = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %json, align 8, !dbg !56
  %buf1 = load i64, ptr %buf, align 8, !dbg !56, !tbaa !8
  %call = call i64 @json2_emit_comma(i64 %buf1), !dbg !56
  %buf2 = load i64, ptr %buf, align 8, !dbg !56, !tbaa !8
  %json3 = load i64, ptr %json, align 8, !dbg !56, !tbaa !8
  %call4 = call i64 @dual_buf_write_bytes(i64 %buf2, i64 %json3), !dbg !56
  %buf5 = load i64, ptr %buf, align 8, !dbg !56, !tbaa !8
  %call6 = call i64 @json2_set_comma(i64 %buf5, i64 1), !dbg !56
  ret i64 0, !dbg !58
}

define i64 @json_build2_finish(i64 %0) !dbg !59 {
entry:
  %buf = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %buf, align 8, !dbg !58
  %buf1 = load i64, ptr %buf, align 8, !dbg !60, !tbaa !8
  %call = call i64 @dual_buf_to_string(i64 %buf1), !dbg !60
  ret i64 %call, !dbg !60
}

declare i64 @__vela_malloc(i64)

declare i64 @__vela_free(i64)

declare i64 @__vela_store_i64(i64, i64, i64)

declare i64 @__vela_store_byte(i64, i64, i64)

declare i64 @__vela_load_i64(i64, i64)

declare i64 @dual_buf_round_up(i64)

define i64 @json_buf_alloc(i64 %0) !dbg !61 {
entry:
  %capacity = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %capacity, align 8, !dbg !60
  %call = call i64 @__vela_malloc(i64 32), !dbg !66
  %buf_ptr = alloca i64, align 8, !dbg !66
  store i64 %call, ptr %buf_ptr, align 8, !dbg !66
    #dbg_declare(ptr %buf_ptr, !63, !DIExpression(), !67)
  %cap = alloca i64, align 8, !dbg !68
  %capacity1 = load i64, ptr %capacity, align 8, !dbg !68, !tbaa !8
  store i64 %capacity1, ptr %cap, align 8, !dbg !68, !tbaa !8
    #dbg_declare(ptr %cap, !64, !DIExpression(), !69)
  %cap2 = load i64, ptr %cap, align 8, !dbg !68, !tbaa !8
  %lt = icmp slt i64 %cap2, 64, !dbg !68
  %lt.i64 = zext i1 %lt to i64, !dbg !68
  %cond = trunc i64 %lt.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  store i64 64, ptr %cap, align 8, !dbg !70, !tbaa !8
  br label %merge, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 64, %then ], [ 0, %else ], !dbg !70
  %cap3 = load i64, ptr %cap, align 8, !dbg !71, !tbaa !8
  %call4 = call i64 @dual_buf_round_up(i64 %cap3), !dbg !71
  store i64 %call4, ptr %cap, align 8, !dbg !71, !tbaa !8
  %cap5 = load i64, ptr %cap, align 8, !dbg !72, !tbaa !8
  %call6 = call i64 @__vela_malloc(i64 %cap5), !dbg !72
  %data_ptr = alloca i64, align 8, !dbg !72
  store i64 %call6, ptr %data_ptr, align 8, !dbg !72
    #dbg_declare(ptr %data_ptr, !65, !DIExpression(), !73)
  %call7 = call i64 @__vela_store_i64(i64 %call, i64 0, i64 %call6), !dbg !72
  %cap8 = load i64, ptr %cap, align 8, !dbg !72, !tbaa !8
  %call9 = call i64 @__vela_store_i64(i64 %call, i64 8, i64 %cap8), !dbg !72
  %call10 = call i64 @__vela_store_i64(i64 %call, i64 16, i64 0), !dbg !72
  %call11 = call i64 @__vela_store_i64(i64 %call, i64 24, i64 0), !dbg !72
  %call12 = call i64 @__vela_store_i64(i64 %call, i64 24, i64 1), !dbg !72
  %cap13 = load i64, ptr %cap, align 8, !dbg !72, !tbaa !8
  %sub = sub i64 %cap13, 1, !dbg !72
  %call14 = call i64 @__vela_store_byte(i64 %call6, i64 %sub, i64 0), !dbg !72
  ret i64 %call, !dbg !74
}

define i64 @json_buf_dealloc(i64 %0) !dbg !75 {
entry:
  %buf_ptr = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %buf_ptr, align 8, !dbg !74
  %buf_ptr1 = load i64, ptr %buf_ptr, align 8, !dbg !78, !tbaa !8
  %call = call i64 @__vela_load_i64(i64 %buf_ptr1, i64 0), !dbg !78
  %data_ptr = alloca i64, align 8, !dbg !78
  store i64 %call, ptr %data_ptr, align 8, !dbg !78
    #dbg_declare(ptr %data_ptr, !77, !DIExpression(), !79)
  %ne = icmp ne i64 %call, 0, !dbg !78
  %ne.i64 = zext i1 %ne to i64, !dbg !78
  %cond = trunc i64 %ne.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  %call2 = call i64 @__vela_free(i64 %call), !dbg !78
  br label %merge, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call2, %then ], [ 0, %else ], !dbg !78
  %buf_ptr3 = load i64, ptr %buf_ptr, align 8, !dbg !78, !tbaa !8
  %call4 = call i64 @__vela_free(i64 %buf_ptr3), !dbg !78
  ret i64 0, !dbg !80
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/json/emit_v2.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json2_needs_comma", linkageName: "json2_needs_comma", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "flag", scope: !2, file: !1, line: 46, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = !DILocation(line: 44, column: 9, scope: !2)
!13 = !DILocation(line: 46, column: 5, scope: !2)
!14 = !DILocation(line: 46, scope: !2)
!15 = !DILocation(line: 47, column: 5, scope: !2)
!16 = distinct !DISubprogram(name: "json2_set_comma", linkageName: "json2_set_comma", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 52, column: 9, scope: !16)
!18 = !DILocation(line: 57, column: 5, scope: !16)
!19 = distinct !DISubprogram(name: "json2_emit_comma", linkageName: "json2_emit_comma", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 64, column: 5, scope: !19)
!21 = distinct !DISubprogram(name: "json2_write_quoted", linkageName: "json2_write_quoted", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23}
!23 = !DILocalVariable(name: "escaped", scope: !21, file: !1, line: 70, type: !7)
!24 = !DILocation(line: 70, column: 5, scope: !21)
!25 = !DILocation(line: 70, scope: !21)
!26 = !DILocation(line: 73, column: 5, scope: !21)
!27 = distinct !DISubprogram(name: "json_build2_init", linkageName: "json_build2_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 83, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "json_build2_object_open", linkageName: "json_build2_object_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 92, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "json_build2_object_close", linkageName: "json_build2_object_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 99, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "json_build2_array_open", linkageName: "json_build2_array_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 107, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "json_build2_array_close", linkageName: "json_build2_array_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 113, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "json_build2_key", linkageName: "json_build2_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 122, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "json_build2_string", linkageName: "json_build2_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 129, column: 5, scope: !39)
!41 = distinct !DISubprogram(name: "json_build2_number", linkageName: "json_build2_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "s", scope: !41, file: !1, line: 134, type: !7)
!44 = !DILocation(line: 134, column: 5, scope: !41)
!45 = !DILocation(line: 134, scope: !41)
!46 = !DILocation(line: 137, column: 5, scope: !41)
!47 = distinct !DISubprogram(name: "json_build2_float", linkageName: "json_build2_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49}
!49 = !DILocalVariable(name: "s", scope: !47, file: !1, line: 142, type: !7)
!50 = !DILocation(line: 142, column: 5, scope: !47)
!51 = !DILocation(line: 142, scope: !47)
!52 = !DILocation(line: 145, column: 5, scope: !47)
!53 = distinct !DISubprogram(name: "json_build2_bool", linkageName: "json_build2_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 156, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "json_build2_null", linkageName: "json_build2_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 163, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "json_build2_raw", linkageName: "json_build2_raw", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 170, column: 5, scope: !57)
!59 = distinct !DISubprogram(name: "json_build2_finish", linkageName: "json_build2_finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 174, column: 5, scope: !59)
!61 = distinct !DISubprogram(name: "json_buf_alloc", linkageName: "json_buf_alloc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65}
!63 = !DILocalVariable(name: "buf_ptr", scope: !61, file: !1, line: 193, type: !7)
!64 = !DILocalVariable(name: "cap", scope: !61, file: !1, line: 195, type: !7)
!65 = !DILocalVariable(name: "data_ptr", scope: !61, file: !1, line: 200, type: !7)
!66 = !DILocation(line: 193, column: 5, scope: !61)
!67 = !DILocation(line: 193, scope: !61)
!68 = !DILocation(line: 195, column: 5, scope: !61)
!69 = !DILocation(line: 195, scope: !61)
!70 = !DILocation(line: 197, column: 13, scope: !61)
!71 = !DILocation(line: 199, column: 9, scope: !61)
!72 = !DILocation(line: 200, column: 5, scope: !61)
!73 = !DILocation(line: 200, scope: !61)
!74 = !DILocation(line: 209, column: 5, scope: !61)
!75 = distinct !DISubprogram(name: "json_buf_dealloc", linkageName: "json_buf_dealloc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77}
!77 = !DILocalVariable(name: "data_ptr", scope: !75, file: !1, line: 214, type: !7)
!78 = !DILocation(line: 214, column: 5, scope: !75)
!79 = !DILocation(line: 214, scope: !75)
!80 = !DILocation(line: 219, column: 5, scope: !75)
