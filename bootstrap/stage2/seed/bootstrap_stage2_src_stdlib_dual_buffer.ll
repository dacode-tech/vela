; ModuleID = 'bootstrap/stage2/src/stdlib/dual_buffer.vl'
source_filename = "bootstrap/stage2/src/stdlib/dual_buffer.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @__vela_malloc(i64)

declare i64 @__vela_free(i64)

declare i64 @__vela_memcpy(i64, i64, i64)

declare i64 @__vela_store_byte(i64, i64, i64)

declare i64 @__vela_load_byte(i64, i64)

declare i64 @__vela_store_i64(i64, i64, i64)

declare i64 @__vela_load_i64(i64, i64)

declare i64 @__vela_raw_cstr(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @println(i64)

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

define i64 @dual_buf_round_up(i64 %0) !dbg !2 {
entry:
  %n = alloca i64, align 8
  store i64 %0, ptr %n, align 8
  %v = alloca i64, align 8, !dbg !8
  %n1 = load i64, ptr %n, align 8, !dbg !8, !tbaa !9
  %sub = sub i64 %n1, 1, !dbg !8
  store i64 %sub, ptr %v, align 8, !dbg !8, !tbaa !9
    #dbg_declare(ptr %v, !6, !DIExpression(), !13)
  %v2 = load i64, ptr %v, align 8, !dbg !14, !tbaa !9
  %v3 = load i64, ptr %v, align 8, !dbg !14, !tbaa !9
  %shr = ashr i64 %v3, 1, !dbg !14
  %or = or i64 %v2, %shr, !dbg !14
  store i64 %or, ptr %v, align 8, !dbg !14, !tbaa !9
  %v4 = load i64, ptr %v, align 8, !dbg !15, !tbaa !9
  %v5 = load i64, ptr %v, align 8, !dbg !15, !tbaa !9
  %shr6 = ashr i64 %v5, 2, !dbg !15
  %or7 = or i64 %v4, %shr6, !dbg !15
  store i64 %or7, ptr %v, align 8, !dbg !15, !tbaa !9
  %v8 = load i64, ptr %v, align 8, !dbg !16, !tbaa !9
  %v9 = load i64, ptr %v, align 8, !dbg !16, !tbaa !9
  %shr10 = ashr i64 %v9, 4, !dbg !16
  %or11 = or i64 %v8, %shr10, !dbg !16
  store i64 %or11, ptr %v, align 8, !dbg !16, !tbaa !9
  %v12 = load i64, ptr %v, align 8, !dbg !17, !tbaa !9
  %v13 = load i64, ptr %v, align 8, !dbg !17, !tbaa !9
  %shr14 = ashr i64 %v13, 8, !dbg !17
  %or15 = or i64 %v12, %shr14, !dbg !17
  store i64 %or15, ptr %v, align 8, !dbg !17, !tbaa !9
  %v16 = load i64, ptr %v, align 8, !dbg !18, !tbaa !9
  %v17 = load i64, ptr %v, align 8, !dbg !18, !tbaa !9
  %shr18 = ashr i64 %v17, 16, !dbg !18
  %or19 = or i64 %v16, %shr18, !dbg !18
  store i64 %or19, ptr %v, align 8, !dbg !18, !tbaa !9
  %v20 = load i64, ptr %v, align 8, !dbg !19, !tbaa !9
  %v21 = load i64, ptr %v, align 8, !dbg !19, !tbaa !9
  %shr22 = ashr i64 %v21, 32, !dbg !19
  %or23 = or i64 %v20, %shr22, !dbg !19
  store i64 %or23, ptr %v, align 8, !dbg !19, !tbaa !9
  %v24 = load i64, ptr %v, align 8, !dbg !20, !tbaa !9
  %add = add i64 %v24, 1, !dbg !20
  ret i64 %add, !dbg !20
}

define i64 @dual_buf_new(i64 %0) !dbg !21 {
entry:
  %initial_capacity = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %initial_capacity, align 8, !dbg !20
  %cap = alloca i64, align 8, !dbg !25
  %initial_capacity1 = load i64, ptr %initial_capacity, align 8, !dbg !25, !tbaa !9
  store i64 %initial_capacity1, ptr %cap, align 8, !dbg !25, !tbaa !9
    #dbg_declare(ptr %cap, !23, !DIExpression(), !26)
  %cap2 = load i64, ptr %cap, align 8, !dbg !25, !tbaa !9
  %lt = icmp slt i64 %cap2, 64, !dbg !25
  %lt.i64 = zext i1 %lt to i64, !dbg !25
  %cond = trunc i64 %lt.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  store i64 64, ptr %cap, align 8, !dbg !27, !tbaa !9
  br label %merge, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 64, %then ], [ 0, %else ], !dbg !27
  %cap3 = load i64, ptr %cap, align 8, !dbg !28, !tbaa !9
  %call = call i64 @dual_buf_round_up(i64 %cap3), !dbg !28
  store i64 %call, ptr %cap, align 8, !dbg !28, !tbaa !9
  %cap4 = load i64, ptr %cap, align 8, !dbg !29, !tbaa !9
  %call5 = call i64 @__vela_malloc(i64 %cap4), !dbg !29
  %ptr = alloca i64, align 8, !dbg !29
  store i64 %call5, ptr %ptr, align 8, !dbg !29
    #dbg_declare(ptr %ptr, !24, !DIExpression(), !30)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !31
  store i64 %call5, ptr %field, align 8, !dbg !31
  %cap6 = load i64, ptr %cap, align 8, !dbg !31, !tbaa !9
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !31
  store i64 %cap6, ptr %field7, align 8, !dbg !31
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !31
  store i64 0, ptr %field8, align 8, !dbg !31
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !31
  store i64 0, ptr %field9, align 8, !dbg !31
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !31
  ret i64 %struct.i64, !dbg !31
}

declare noalias ptr @malloc(i32)

define i64 @dual_buf_reset(i64 %0) !dbg !32 {
entry:
  %buf = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %buf, align 8, !dbg !31
  %buf1 = load i64, ptr %buf, align 8, !dbg !33, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !33
  store i64 0, ptr %field, align 8, !dbg !33
  %buf2 = load i64, ptr %buf, align 8, !dbg !34, !tbaa !9
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !34
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !34
  store i64 0, ptr %field4, align 8, !dbg !34
  ret i64 0, !dbg !35
}

define i64 @dual_buf_free(i64 %0) !dbg !36 {
entry:
  %buf = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %buf, align 8, !dbg !35
  %buf1 = load i64, ptr %buf, align 8, !dbg !35, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !35
  %data = load i64, ptr %field, align 8, !dbg !35
  %ne = icmp ne i64 %data, 0, !dbg !35
  %ne.i64 = zext i1 %ne to i64, !dbg !35
  %cond = trunc i64 %ne.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %buf2 = load i64, ptr %buf, align 8, !dbg !35, !tbaa !9
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !35
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !35
  %data5 = load i64, ptr %field4, align 8, !dbg !35
  %call = call i64 @__vela_free(i64 %data5), !dbg !35
  %buf6 = load i64, ptr %buf, align 8, !dbg !37, !tbaa !9
  %s.ptr7 = inttoptr i64 %buf6 to ptr, !dbg !37
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !37
  store i64 0, ptr %field8, align 8, !dbg !37
  br label %merge, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !37
  %buf9 = load i64, ptr %buf, align 8, !dbg !38, !tbaa !9
  %s.ptr10 = inttoptr i64 %buf9 to ptr, !dbg !38
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !38
  store i64 0, ptr %field11, align 8, !dbg !38
  %buf12 = load i64, ptr %buf, align 8, !dbg !39, !tbaa !9
  %s.ptr13 = inttoptr i64 %buf12 to ptr, !dbg !39
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !39
  store i64 0, ptr %field14, align 8, !dbg !39
  %buf15 = load i64, ptr %buf, align 8, !dbg !40, !tbaa !9
  %s.ptr16 = inttoptr i64 %buf15 to ptr, !dbg !40
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !40
  store i64 0, ptr %field17, align 8, !dbg !40
  ret i64 0, !dbg !41
}

define i64 @dual_buf_ensure(i64 %0, i64 %1) !dbg !42 {
entry:
  %buf = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %buf, align 8, !dbg !41
  %additional = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %additional, align 8, !dbg !41
  %buf1 = load i64, ptr %buf, align 8, !dbg !50, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !50
  %capacity = load i64, ptr %field, align 8, !dbg !50
  %buf2 = load i64, ptr %buf, align 8, !dbg !50, !tbaa !9
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !50
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !50
  %front = load i64, ptr %field4, align 8, !dbg !50
  %sub = sub i64 %capacity, %front, !dbg !50
  %buf5 = load i64, ptr %buf, align 8, !dbg !50, !tbaa !9
  %s.ptr6 = inttoptr i64 %buf5 to ptr, !dbg !50
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !50
  %back = load i64, ptr %field7, align 8, !dbg !50
  %sub8 = sub i64 %sub, %back, !dbg !50
  %free = alloca i64, align 8, !dbg !50
  store i64 %sub8, ptr %free, align 8, !dbg !50
    #dbg_declare(ptr %free, !44, !DIExpression(), !51)
  %additional9 = load i64, ptr %additional, align 8, !dbg !50, !tbaa !9
  %ge = icmp sge i64 %sub8, %additional9, !dbg !50
  %ge.i64 = zext i1 %ge to i64, !dbg !50
  %cond = trunc i64 %ge.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret i64 0, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %new_cap = alloca i64, align 8, !dbg !53
  %buf10 = load i64, ptr %buf, align 8, !dbg !53, !tbaa !9
  %s.ptr11 = inttoptr i64 %buf10 to ptr, !dbg !53
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !53
  %capacity13 = load i64, ptr %field12, align 8, !dbg !53
  %mul = mul i64 %capacity13, 2, !dbg !53
  store i64 %mul, ptr %new_cap, align 8, !dbg !53, !tbaa !9
    #dbg_declare(ptr %new_cap, !45, !DIExpression(), !54)
  %buf14 = load i64, ptr %buf, align 8, !dbg !55, !tbaa !9
  %s.ptr15 = inttoptr i64 %buf14 to ptr, !dbg !55
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !55
  %front17 = load i64, ptr %field16, align 8, !dbg !55
  %buf18 = load i64, ptr %buf, align 8, !dbg !55, !tbaa !9
  %s.ptr19 = inttoptr i64 %buf18 to ptr, !dbg !55
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !55
  %back21 = load i64, ptr %field20, align 8, !dbg !55
  %add = add i64 %front17, %back21, !dbg !55
  %additional22 = load i64, ptr %additional, align 8, !dbg !55, !tbaa !9
  %add23 = add i64 %add, %additional22, !dbg !55
  %needed = alloca i64, align 8, !dbg !55
  store i64 %add23, ptr %needed, align 8, !dbg !55
    #dbg_declare(ptr %needed, !46, !DIExpression(), !56)
  %new_cap24 = load i64, ptr %new_cap, align 8, !dbg !55, !tbaa !9
  %lt = icmp slt i64 %new_cap24, %add23, !dbg !55
  %lt.i64 = zext i1 %lt to i64, !dbg !55
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !55
  br i1 %cond25, label %then26, label %else27, !dbg !55

then26:                                           ; preds = %merge
  %call = call i64 @dual_buf_round_up(i64 %add23), !dbg !57
  store i64 %call, ptr %new_cap, align 8, !dbg !57, !tbaa !9
  br label %merge28, !dbg !57

else27:                                           ; preds = %merge
  br label %merge28, !dbg !57

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %call, %then26 ], [ 0, %else27 ], !dbg !57
  %new_cap29 = load i64, ptr %new_cap, align 8, !dbg !58, !tbaa !9
  %call30 = call i64 @__vela_malloc(i64 %new_cap29), !dbg !58
  %new_data = alloca i64, align 8, !dbg !58
  store i64 %call30, ptr %new_data, align 8, !dbg !58
    #dbg_declare(ptr %new_data, !47, !DIExpression(), !59)
  %buf31 = load i64, ptr %buf, align 8, !dbg !58, !tbaa !9
  %s.ptr32 = inttoptr i64 %buf31 to ptr, !dbg !58
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !58
  %front34 = load i64, ptr %field33, align 8, !dbg !58
  %gt = icmp sgt i64 %front34, 0, !dbg !58
  %gt.i64 = zext i1 %gt to i64, !dbg !58
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !58
  br i1 %cond35, label %then36, label %else37, !dbg !58

then36:                                           ; preds = %merge28
  %buf39 = load i64, ptr %buf, align 8, !dbg !58, !tbaa !9
  %s.ptr40 = inttoptr i64 %buf39 to ptr, !dbg !58
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !58
  %data = load i64, ptr %field41, align 8, !dbg !58
  %buf42 = load i64, ptr %buf, align 8, !dbg !58, !tbaa !9
  %s.ptr43 = inttoptr i64 %buf42 to ptr, !dbg !58
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !58
  %front45 = load i64, ptr %field44, align 8, !dbg !58
  %call46 = call i64 @__vela_memcpy(i64 %call30, i64 %data, i64 %front45), !dbg !58
  br label %merge38, !dbg !58

else37:                                           ; preds = %merge28
  br label %merge38, !dbg !58

merge38:                                          ; preds = %else37, %then36
  %ifval47 = phi i64 [ %call46, %then36 ], [ 0, %else37 ], !dbg !58
  %buf48 = load i64, ptr %buf, align 8, !dbg !58, !tbaa !9
  %s.ptr49 = inttoptr i64 %buf48 to ptr, !dbg !58
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 3, !dbg !58
  %back51 = load i64, ptr %field50, align 8, !dbg !58
  %gt52 = icmp sgt i64 %back51, 0, !dbg !58
  %gt.i6453 = zext i1 %gt52 to i64, !dbg !58
  %cond54 = trunc i64 %gt.i6453 to i1, !dbg !58
  br i1 %cond54, label %then55, label %else56, !dbg !58

then55:                                           ; preds = %merge38
  %buf58 = load i64, ptr %buf, align 8, !dbg !60, !tbaa !9
  %s.ptr59 = inttoptr i64 %buf58 to ptr, !dbg !60
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 0, !dbg !60
  %data61 = load i64, ptr %field60, align 8, !dbg !60
  %buf62 = load i64, ptr %buf, align 8, !dbg !60, !tbaa !9
  %s.ptr63 = inttoptr i64 %buf62 to ptr, !dbg !60
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 1, !dbg !60
  %capacity65 = load i64, ptr %field64, align 8, !dbg !60
  %add66 = add i64 %data61, %capacity65, !dbg !60
  %buf67 = load i64, ptr %buf, align 8, !dbg !60, !tbaa !9
  %s.ptr68 = inttoptr i64 %buf67 to ptr, !dbg !60
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !60
  %back70 = load i64, ptr %field69, align 8, !dbg !60
  %sub71 = sub i64 %add66, %back70, !dbg !60
  %old_back_start = alloca i64, align 8, !dbg !60
  store i64 %sub71, ptr %old_back_start, align 8, !dbg !60
    #dbg_declare(ptr %old_back_start, !48, !DIExpression(), !61)
  %new_cap72 = load i64, ptr %new_cap, align 8, !dbg !62, !tbaa !9
  %add73 = add i64 %call30, %new_cap72, !dbg !62
  %buf74 = load i64, ptr %buf, align 8, !dbg !62, !tbaa !9
  %s.ptr75 = inttoptr i64 %buf74 to ptr, !dbg !62
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 3, !dbg !62
  %back77 = load i64, ptr %field76, align 8, !dbg !62
  %sub78 = sub i64 %add73, %back77, !dbg !62
  %new_back_start = alloca i64, align 8, !dbg !62
  store i64 %sub78, ptr %new_back_start, align 8, !dbg !62
    #dbg_declare(ptr %new_back_start, !49, !DIExpression(), !63)
  %buf79 = load i64, ptr %buf, align 8, !dbg !62, !tbaa !9
  %s.ptr80 = inttoptr i64 %buf79 to ptr, !dbg !62
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 3, !dbg !62
  %back82 = load i64, ptr %field81, align 8, !dbg !62
  %call83 = call i64 @__vela_memcpy(i64 %sub78, i64 %sub71, i64 %back82), !dbg !62
  br label %merge57, !dbg !62

else56:                                           ; preds = %merge38
  br label %merge57, !dbg !62

merge57:                                          ; preds = %else56, %then55
  %ifval84 = phi i64 [ %call83, %then55 ], [ 0, %else56 ], !dbg !62
  %buf85 = load i64, ptr %buf, align 8, !dbg !64, !tbaa !9
  %s.ptr86 = inttoptr i64 %buf85 to ptr, !dbg !64
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 0, !dbg !64
  store i64 %call30, ptr %field87, align 8, !dbg !64
  %new_cap88 = load i64, ptr %new_cap, align 8, !dbg !65, !tbaa !9
  %buf89 = load i64, ptr %buf, align 8, !dbg !65, !tbaa !9
  %s.ptr90 = inttoptr i64 %buf89 to ptr, !dbg !65
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 1, !dbg !65
  store i64 %new_cap88, ptr %field91, align 8, !dbg !65
  ret i64 0, !dbg !66
}

define i64 @dual_buf_write_byte(i64 %0, i64 %1) !dbg !67 {
entry:
  %buf = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %buf, align 8, !dbg !66
  %b = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %b, align 8, !dbg !66
  %buf1 = load i64, ptr %buf, align 8, !dbg !66, !tbaa !9
  %call = call i64 @dual_buf_ensure(i64 %buf1, i64 1), !dbg !66
  %buf2 = load i64, ptr %buf, align 8, !dbg !66, !tbaa !9
  %s.ptr = inttoptr i64 %buf2 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  %data = load i64, ptr %field, align 8, !dbg !66
  %buf3 = load i64, ptr %buf, align 8, !dbg !66, !tbaa !9
  %s.ptr4 = inttoptr i64 %buf3 to ptr, !dbg !66
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !66
  %front = load i64, ptr %field5, align 8, !dbg !66
  %b6 = load i64, ptr %b, align 8, !dbg !66, !tbaa !9
  %call7 = call i64 @__vela_store_byte(i64 %data, i64 %front, i64 %b6), !dbg !66
  %buf8 = load i64, ptr %buf, align 8, !dbg !68, !tbaa !9
  %s.ptr9 = inttoptr i64 %buf8 to ptr, !dbg !68
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !68
  %front11 = load i64, ptr %field10, align 8, !dbg !68
  %add = add i64 %front11, 1, !dbg !68
  %buf12 = load i64, ptr %buf, align 8, !dbg !68, !tbaa !9
  %s.ptr13 = inttoptr i64 %buf12 to ptr, !dbg !68
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !68
  store i64 %add, ptr %field14, align 8, !dbg !68
  ret i64 0, !dbg !69
}

define i64 @dual_buf_write_bytes(i64 %0, i64 %1) !dbg !70 {
entry:
  %buf = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %buf, align 8, !dbg !69
  %src = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %src, align 8, !dbg !69
  %src1 = load i64, ptr %src, align 8, !dbg !74, !tbaa !9
  %call = call i64 @strlen(i64 %src1), !dbg !74
  %len = alloca i64, align 8, !dbg !74
  store i64 %call, ptr %len, align 8, !dbg !74
    #dbg_declare(ptr %len, !72, !DIExpression(), !75)
  %eq = icmp eq i64 %call, 0, !dbg !74
  %eq.i64 = zext i1 %eq to i64, !dbg !74
  %cond = trunc i64 %eq.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  ret i64 0, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %buf2 = load i64, ptr %buf, align 8, !dbg !76, !tbaa !9
  %call3 = call i64 @dual_buf_ensure(i64 %buf2, i64 %call), !dbg !76
  %i = alloca i64, align 8, !dbg !77
  store i64 0, ptr %i, align 8, !dbg !77
  br label %for.cond, !dbg !77

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !77
  %cmp = icmp slt i64 %i4, %call, !dbg !77
  br i1 %cmp, label %for.body, label %for.end, !dbg !77

for.body:                                         ; preds = %for.cond
  %src5 = load i64, ptr %src, align 8, !dbg !78, !tbaa !9
  %i6 = load i64, ptr %i, align 8, !dbg !78, !tbaa !9
  %call7 = call i64 @byte_at(i64 %src5, i64 %i6), !dbg !78
  %b = alloca i64, align 8, !dbg !78
  store i64 %call7, ptr %b, align 8, !dbg !78
    #dbg_declare(ptr %b, !73, !DIExpression(), !79)
  %buf8 = load i64, ptr %buf, align 8, !dbg !78, !tbaa !9
  %s.ptr = inttoptr i64 %buf8 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !78
  %data = load i64, ptr %field, align 8, !dbg !78
  %buf9 = load i64, ptr %buf, align 8, !dbg !78, !tbaa !9
  %s.ptr10 = inttoptr i64 %buf9 to ptr, !dbg !78
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !78
  %front = load i64, ptr %field11, align 8, !dbg !78
  %call12 = call i64 @__vela_store_byte(i64 %data, i64 %front, i64 %call7), !dbg !78
  %buf13 = load i64, ptr %buf, align 8, !dbg !80, !tbaa !9
  %s.ptr14 = inttoptr i64 %buf13 to ptr, !dbg !80
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !80
  %front16 = load i64, ptr %field15, align 8, !dbg !80
  %add = add i64 %front16, 1, !dbg !80
  %buf17 = load i64, ptr %buf, align 8, !dbg !80, !tbaa !9
  %s.ptr18 = inttoptr i64 %buf17 to ptr, !dbg !80
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !80
  store i64 %add, ptr %field19, align 8, !dbg !80
  br label %for.inc, !dbg !80

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !80
  %i.next = add i64 %i.cur, 1, !dbg !80
  store i64 %i.next, ptr %i, align 8, !dbg !80
  br label %for.cond, !dbg !80

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !81
}

define i64 @dual_buf_write_i64(i64 %0, i64 %1) !dbg !82 {
entry:
  %buf = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %buf, align 8, !dbg !81
  %val = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %val, align 8, !dbg !81
  %val1 = load i64, ptr %val, align 8, !dbg !85, !tbaa !9
  %call = call i64 @__vela_i64_to_string(i64 %val1), !dbg !85
  %s = alloca i64, align 8, !dbg !85
  store i64 %call, ptr %s, align 8, !dbg !85
    #dbg_declare(ptr %s, !84, !DIExpression(), !86)
  %buf2 = load i64, ptr %buf, align 8, !dbg !85, !tbaa !9
  %call3 = call i64 @dual_buf_write_bytes(i64 %buf2, i64 %call), !dbg !85
  ret i64 0, !dbg !87
}

define i64 @dual_buf_write_char(i64 %0, i64 %1) !dbg !88 {
entry:
  %buf = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %buf, align 8, !dbg !87
  %ch = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %ch, align 8, !dbg !87
  %ch1 = load i64, ptr %ch, align 8, !dbg !92, !tbaa !9
  %call = call i64 @strlen(i64 %ch1), !dbg !92
  %len = alloca i64, align 8, !dbg !92
  store i64 %call, ptr %len, align 8, !dbg !92
    #dbg_declare(ptr %len, !90, !DIExpression(), !93)
  %eq = icmp eq i64 %call, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  ret i64 0, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %buf2 = load i64, ptr %buf, align 8, !dbg !94, !tbaa !9
  %call3 = call i64 @dual_buf_ensure(i64 %buf2, i64 %call), !dbg !94
  %i = alloca i64, align 8, !dbg !95
  store i64 0, ptr %i, align 8, !dbg !95
  br label %for.cond, !dbg !95

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !95
  %cmp = icmp slt i64 %i4, %call, !dbg !95
  br i1 %cmp, label %for.body, label %for.end, !dbg !95

for.body:                                         ; preds = %for.cond
  %ch5 = load i64, ptr %ch, align 8, !dbg !96, !tbaa !9
  %i6 = load i64, ptr %i, align 8, !dbg !96, !tbaa !9
  %call7 = call i64 @byte_at(i64 %ch5, i64 %i6), !dbg !96
  %b = alloca i64, align 8, !dbg !96
  store i64 %call7, ptr %b, align 8, !dbg !96
    #dbg_declare(ptr %b, !91, !DIExpression(), !97)
  %buf8 = load i64, ptr %buf, align 8, !dbg !96, !tbaa !9
  %s.ptr = inttoptr i64 %buf8 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !96
  %data = load i64, ptr %field, align 8, !dbg !96
  %buf9 = load i64, ptr %buf, align 8, !dbg !96, !tbaa !9
  %s.ptr10 = inttoptr i64 %buf9 to ptr, !dbg !96
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !96
  %front = load i64, ptr %field11, align 8, !dbg !96
  %call12 = call i64 @__vela_store_byte(i64 %data, i64 %front, i64 %call7), !dbg !96
  %buf13 = load i64, ptr %buf, align 8, !dbg !98, !tbaa !9
  %s.ptr14 = inttoptr i64 %buf13 to ptr, !dbg !98
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !98
  %front16 = load i64, ptr %field15, align 8, !dbg !98
  %add = add i64 %front16, 1, !dbg !98
  %buf17 = load i64, ptr %buf, align 8, !dbg !98, !tbaa !9
  %s.ptr18 = inttoptr i64 %buf17 to ptr, !dbg !98
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !98
  store i64 %add, ptr %field19, align 8, !dbg !98
  br label %for.inc, !dbg !98

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !98
  %i.next = add i64 %i.cur, 1, !dbg !98
  store i64 %i.next, ptr %i, align 8, !dbg !98
  br label %for.cond, !dbg !98

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !99
}

define i64 @dual_buf_push_byte(i64 %0, i64 %1) !dbg !100 {
entry:
  %buf = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %buf, align 8, !dbg !99
  %b = alloca i64, align 8, !dbg !99
  store i64 %1, ptr %b, align 8, !dbg !99
  %buf1 = load i64, ptr %buf, align 8, !dbg !99, !tbaa !9
  %call = call i64 @dual_buf_ensure(i64 %buf1, i64 1), !dbg !99
  %buf2 = load i64, ptr %buf, align 8, !dbg !103, !tbaa !9
  %s.ptr = inttoptr i64 %buf2 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !103
  %back = load i64, ptr %field, align 8, !dbg !103
  %add = add i64 %back, 1, !dbg !103
  %buf3 = load i64, ptr %buf, align 8, !dbg !103, !tbaa !9
  %s.ptr4 = inttoptr i64 %buf3 to ptr, !dbg !103
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !103
  store i64 %add, ptr %field5, align 8, !dbg !103
  %buf6 = load i64, ptr %buf, align 8, !dbg !104, !tbaa !9
  %s.ptr7 = inttoptr i64 %buf6 to ptr, !dbg !104
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !104
  %capacity = load i64, ptr %field8, align 8, !dbg !104
  %buf9 = load i64, ptr %buf, align 8, !dbg !104, !tbaa !9
  %s.ptr10 = inttoptr i64 %buf9 to ptr, !dbg !104
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !104
  %back12 = load i64, ptr %field11, align 8, !dbg !104
  %sub = sub i64 %capacity, %back12, !dbg !104
  %offset = alloca i64, align 8, !dbg !104
  store i64 %sub, ptr %offset, align 8, !dbg !104
    #dbg_declare(ptr %offset, !102, !DIExpression(), !105)
  %buf13 = load i64, ptr %buf, align 8, !dbg !104, !tbaa !9
  %s.ptr14 = inttoptr i64 %buf13 to ptr, !dbg !104
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !104
  %data = load i64, ptr %field15, align 8, !dbg !104
  %b16 = load i64, ptr %b, align 8, !dbg !104, !tbaa !9
  %call17 = call i64 @__vela_store_byte(i64 %data, i64 %sub, i64 %b16), !dbg !104
  ret i64 0, !dbg !106
}

define i64 @dual_buf_push_i64(i64 %0, i64 %1) !dbg !107 {
entry:
  %buf = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %buf, align 8, !dbg !106
  %val = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %val, align 8, !dbg !106
  %buf1 = load i64, ptr %buf, align 8, !dbg !106, !tbaa !9
  %call = call i64 @dual_buf_ensure(i64 %buf1, i64 8), !dbg !106
  %buf2 = load i64, ptr %buf, align 8, !dbg !110, !tbaa !9
  %s.ptr = inttoptr i64 %buf2 to ptr, !dbg !110
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !110
  %back = load i64, ptr %field, align 8, !dbg !110
  %add = add i64 %back, 8, !dbg !110
  %buf3 = load i64, ptr %buf, align 8, !dbg !110, !tbaa !9
  %s.ptr4 = inttoptr i64 %buf3 to ptr, !dbg !110
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !110
  store i64 %add, ptr %field5, align 8, !dbg !110
  %buf6 = load i64, ptr %buf, align 8, !dbg !111, !tbaa !9
  %s.ptr7 = inttoptr i64 %buf6 to ptr, !dbg !111
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !111
  %capacity = load i64, ptr %field8, align 8, !dbg !111
  %buf9 = load i64, ptr %buf, align 8, !dbg !111, !tbaa !9
  %s.ptr10 = inttoptr i64 %buf9 to ptr, !dbg !111
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !111
  %back12 = load i64, ptr %field11, align 8, !dbg !111
  %sub = sub i64 %capacity, %back12, !dbg !111
  %offset = alloca i64, align 8, !dbg !111
  store i64 %sub, ptr %offset, align 8, !dbg !111
    #dbg_declare(ptr %offset, !109, !DIExpression(), !112)
  %buf13 = load i64, ptr %buf, align 8, !dbg !111, !tbaa !9
  %s.ptr14 = inttoptr i64 %buf13 to ptr, !dbg !111
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !111
  %data = load i64, ptr %field15, align 8, !dbg !111
  %val16 = load i64, ptr %val, align 8, !dbg !111, !tbaa !9
  %call17 = call i64 @__vela_store_i64(i64 %data, i64 %sub, i64 %val16), !dbg !111
  ret i64 0, !dbg !113
}

define i64 @dual_buf_pop_byte(i64 %0) !dbg !114 {
entry:
  %buf = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %buf, align 8, !dbg !113
  %buf1 = load i64, ptr %buf, align 8, !dbg !113, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !113
  %back = load i64, ptr %field, align 8, !dbg !113
  %eq = icmp eq i64 %back, 0, !dbg !113
  %eq.i64 = zext i1 %eq to i64, !dbg !113
  %cond = trunc i64 %eq.i64 to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  ret i64 0, !dbg !118

else:                                             ; preds = %entry
  br label %merge, !dbg !118

merge:                                            ; preds = %else
  %buf2 = load i64, ptr %buf, align 8, !dbg !119, !tbaa !9
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !119
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !119
  %capacity = load i64, ptr %field4, align 8, !dbg !119
  %buf5 = load i64, ptr %buf, align 8, !dbg !119, !tbaa !9
  %s.ptr6 = inttoptr i64 %buf5 to ptr, !dbg !119
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !119
  %back8 = load i64, ptr %field7, align 8, !dbg !119
  %sub = sub i64 %capacity, %back8, !dbg !119
  %offset = alloca i64, align 8, !dbg !119
  store i64 %sub, ptr %offset, align 8, !dbg !119
    #dbg_declare(ptr %offset, !116, !DIExpression(), !120)
  %buf9 = load i64, ptr %buf, align 8, !dbg !121, !tbaa !9
  %s.ptr10 = inttoptr i64 %buf9 to ptr, !dbg !121
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !121
  %data = load i64, ptr %field11, align 8, !dbg !121
  %call = call i64 @__vela_load_byte(i64 %data, i64 %sub), !dbg !121
  %b = alloca i64, align 8, !dbg !121
  store i64 %call, ptr %b, align 8, !dbg !121
    #dbg_declare(ptr %b, !117, !DIExpression(), !122)
  %buf12 = load i64, ptr %buf, align 8, !dbg !123, !tbaa !9
  %s.ptr13 = inttoptr i64 %buf12 to ptr, !dbg !123
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !123
  %back15 = load i64, ptr %field14, align 8, !dbg !123
  %sub16 = sub i64 %back15, 1, !dbg !123
  %buf17 = load i64, ptr %buf, align 8, !dbg !123, !tbaa !9
  %s.ptr18 = inttoptr i64 %buf17 to ptr, !dbg !123
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !123
  store i64 %sub16, ptr %field19, align 8, !dbg !123
  ret i64 %call, !dbg !124
}

define i64 @dual_buf_pop_i64(i64 %0) !dbg !125 {
entry:
  %buf = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %buf, align 8, !dbg !124
  %buf1 = load i64, ptr %buf, align 8, !dbg !124, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !124
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !124
  %back = load i64, ptr %field, align 8, !dbg !124
  %lt = icmp slt i64 %back, 8, !dbg !124
  %lt.i64 = zext i1 %lt to i64, !dbg !124
  %cond = trunc i64 %lt.i64 to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

then:                                             ; preds = %entry
  ret i64 0, !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %buf2 = load i64, ptr %buf, align 8, !dbg !130, !tbaa !9
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !130
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !130
  %capacity = load i64, ptr %field4, align 8, !dbg !130
  %buf5 = load i64, ptr %buf, align 8, !dbg !130, !tbaa !9
  %s.ptr6 = inttoptr i64 %buf5 to ptr, !dbg !130
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !130
  %back8 = load i64, ptr %field7, align 8, !dbg !130
  %sub = sub i64 %capacity, %back8, !dbg !130
  %offset = alloca i64, align 8, !dbg !130
  store i64 %sub, ptr %offset, align 8, !dbg !130
    #dbg_declare(ptr %offset, !127, !DIExpression(), !131)
  %buf9 = load i64, ptr %buf, align 8, !dbg !132, !tbaa !9
  %s.ptr10 = inttoptr i64 %buf9 to ptr, !dbg !132
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !132
  %data = load i64, ptr %field11, align 8, !dbg !132
  %call = call i64 @__vela_load_i64(i64 %data, i64 %sub), !dbg !132
  %val = alloca i64, align 8, !dbg !132
  store i64 %call, ptr %val, align 8, !dbg !132
    #dbg_declare(ptr %val, !128, !DIExpression(), !133)
  %buf12 = load i64, ptr %buf, align 8, !dbg !134, !tbaa !9
  %s.ptr13 = inttoptr i64 %buf12 to ptr, !dbg !134
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !134
  %back15 = load i64, ptr %field14, align 8, !dbg !134
  %sub16 = sub i64 %back15, 8, !dbg !134
  %buf17 = load i64, ptr %buf, align 8, !dbg !134, !tbaa !9
  %s.ptr18 = inttoptr i64 %buf17 to ptr, !dbg !134
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !134
  store i64 %sub16, ptr %field19, align 8, !dbg !134
  ret i64 %call, !dbg !135
}

define i64 @dual_buf_peek_byte(i64 %0) !dbg !136 {
entry:
  %buf = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %buf, align 8, !dbg !135
  %buf1 = load i64, ptr %buf, align 8, !dbg !135, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !135
  %back = load i64, ptr %field, align 8, !dbg !135
  %eq = icmp eq i64 %back, 0, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %cond = trunc i64 %eq.i64 to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

then:                                             ; preds = %entry
  ret i64 0, !dbg !139

else:                                             ; preds = %entry
  br label %merge, !dbg !139

merge:                                            ; preds = %else
  %buf2 = load i64, ptr %buf, align 8, !dbg !140, !tbaa !9
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !140
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !140
  %capacity = load i64, ptr %field4, align 8, !dbg !140
  %buf5 = load i64, ptr %buf, align 8, !dbg !140, !tbaa !9
  %s.ptr6 = inttoptr i64 %buf5 to ptr, !dbg !140
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !140
  %back8 = load i64, ptr %field7, align 8, !dbg !140
  %sub = sub i64 %capacity, %back8, !dbg !140
  %offset = alloca i64, align 8, !dbg !140
  store i64 %sub, ptr %offset, align 8, !dbg !140
    #dbg_declare(ptr %offset, !138, !DIExpression(), !141)
  %buf9 = load i64, ptr %buf, align 8, !dbg !142, !tbaa !9
  %s.ptr10 = inttoptr i64 %buf9 to ptr, !dbg !142
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !142
  %data = load i64, ptr %field11, align 8, !dbg !142
  %call = call i64 @__vela_load_byte(i64 %data, i64 %sub), !dbg !142
  ret i64 %call, !dbg !142
}

define i64 @dual_buf_capacity(i64 %0) !dbg !143 {
entry:
  %buf = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %buf, align 8, !dbg !142
  %buf1 = load i64, ptr %buf, align 8, !dbg !144, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !144
  %capacity = load i64, ptr %field, align 8, !dbg !144
  ret i64 %capacity, !dbg !144
}

define i64 @dual_buf_front_len(i64 %0) !dbg !145 {
entry:
  %buf = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %buf, align 8, !dbg !144
  %buf1 = load i64, ptr %buf, align 8, !dbg !146, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !146
  %front = load i64, ptr %field, align 8, !dbg !146
  ret i64 %front, !dbg !146
}

define i64 @dual_buf_back_len(i64 %0) !dbg !147 {
entry:
  %buf = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %buf, align 8, !dbg !146
  %buf1 = load i64, ptr %buf, align 8, !dbg !148, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !148
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !148
  %back = load i64, ptr %field, align 8, !dbg !148
  ret i64 %back, !dbg !148
}

define i64 @dual_buf_remaining(i64 %0) !dbg !149 {
entry:
  %buf = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %buf, align 8, !dbg !148
  %buf1 = load i64, ptr %buf, align 8, !dbg !150, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !150
  %capacity = load i64, ptr %field, align 8, !dbg !150
  %buf2 = load i64, ptr %buf, align 8, !dbg !150, !tbaa !9
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !150
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !150
  %front = load i64, ptr %field4, align 8, !dbg !150
  %sub = sub i64 %capacity, %front, !dbg !150
  %buf5 = load i64, ptr %buf, align 8, !dbg !150, !tbaa !9
  %s.ptr6 = inttoptr i64 %buf5 to ptr, !dbg !150
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !150
  %back = load i64, ptr %field7, align 8, !dbg !150
  %sub8 = sub i64 %sub, %back, !dbg !150
  ret i64 %sub8, !dbg !150
}

define i64 @dual_buf_to_string(i64 %0) !dbg !151 {
entry:
  %buf = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %buf, align 8, !dbg !150
  %buf1 = load i64, ptr %buf, align 8, !dbg !155, !tbaa !9
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !155
  %front = load i64, ptr %field, align 8, !dbg !155
  %len = alloca i64, align 8, !dbg !155
  store i64 %front, ptr %len, align 8, !dbg !155
    #dbg_declare(ptr %len, !153, !DIExpression(), !156)
  %add = add i64 %front, 1, !dbg !157
  %call = call i64 @__vela_malloc(i64 %add), !dbg !157
  %result = alloca i64, align 8, !dbg !157
  store i64 %call, ptr %result, align 8, !dbg !157
    #dbg_declare(ptr %result, !154, !DIExpression(), !158)
  %gt = icmp sgt i64 %front, 0, !dbg !157
  %gt.i64 = zext i1 %gt to i64, !dbg !157
  %cond = trunc i64 %gt.i64 to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  %buf2 = load i64, ptr %buf, align 8, !dbg !157, !tbaa !9
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !157
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !157
  %data = load i64, ptr %field4, align 8, !dbg !157
  %call5 = call i64 @__vela_memcpy(i64 %call, i64 %data, i64 %front), !dbg !157
  br label %merge, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !157
  %call6 = call i64 @__vela_store_byte(i64 %call, i64 %front, i64 0), !dbg !157
  %call7 = call i64 @__vela_raw_cstr(i64 %call), !dbg !159
  ret i64 %call7, !dbg !159
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/dual_buffer.vl", directory: ".")
!2 = distinct !DISubprogram(name: "dual_buf_round_up", linkageName: "dual_buf_round_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "v", scope: !2, file: !1, line: 44, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 44, column: 5, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 44, scope: !2)
!14 = !DILocation(line: 45, column: 7, scope: !2)
!15 = !DILocation(line: 46, column: 7, scope: !2)
!16 = !DILocation(line: 47, column: 7, scope: !2)
!17 = !DILocation(line: 48, column: 7, scope: !2)
!18 = !DILocation(line: 49, column: 7, scope: !2)
!19 = !DILocation(line: 50, column: 7, scope: !2)
!20 = !DILocation(line: 51, column: 5, scope: !2)
!21 = distinct !DISubprogram(name: "dual_buf_new", linkageName: "dual_buf_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "cap", scope: !21, file: !1, line: 59, type: !7)
!24 = !DILocalVariable(name: "ptr", scope: !21, file: !1, line: 64, type: !7)
!25 = !DILocation(line: 59, column: 5, scope: !21)
!26 = !DILocation(line: 59, scope: !21)
!27 = !DILocation(line: 61, column: 13, scope: !21)
!28 = !DILocation(line: 63, column: 9, scope: !21)
!29 = !DILocation(line: 64, column: 5, scope: !21)
!30 = !DILocation(line: 64, scope: !21)
!31 = !DILocation(line: 65, column: 5, scope: !21)
!32 = distinct !DISubprogram(name: "dual_buf_reset", linkageName: "dual_buf_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 78, column: 15, scope: !32)
!34 = !DILocation(line: 79, column: 14, scope: !32)
!35 = !DILocation(line: 80, column: 5, scope: !32)
!36 = distinct !DISubprogram(name: "dual_buf_free", linkageName: "dual_buf_free", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 86, column: 18, scope: !36)
!38 = !DILocation(line: 88, column: 18, scope: !36)
!39 = !DILocation(line: 89, column: 15, scope: !36)
!40 = !DILocation(line: 90, column: 14, scope: !36)
!41 = !DILocation(line: 91, column: 5, scope: !36)
!42 = distinct !DISubprogram(name: "dual_buf_ensure", linkageName: "dual_buf_ensure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46, !47, !48, !49}
!44 = !DILocalVariable(name: "free", scope: !42, file: !1, line: 99, type: !7)
!45 = !DILocalVariable(name: "new_cap", scope: !42, file: !1, line: 104, type: !7)
!46 = !DILocalVariable(name: "needed", scope: !42, file: !1, line: 105, type: !7)
!47 = !DILocalVariable(name: "new_data", scope: !42, file: !1, line: 110, type: !7)
!48 = !DILocalVariable(name: "old_back_start", scope: !42, file: !1, line: 117, type: !7)
!49 = !DILocalVariable(name: "new_back_start", scope: !42, file: !1, line: 118, type: !7)
!50 = !DILocation(line: 99, column: 5, scope: !42)
!51 = !DILocation(line: 99, scope: !42)
!52 = !DILocation(line: 101, column: 9, scope: !42)
!53 = !DILocation(line: 104, column: 5, scope: !42)
!54 = !DILocation(line: 104, scope: !42)
!55 = !DILocation(line: 105, column: 5, scope: !42)
!56 = !DILocation(line: 105, scope: !42)
!57 = !DILocation(line: 107, column: 17, scope: !42)
!58 = !DILocation(line: 110, column: 5, scope: !42)
!59 = !DILocation(line: 110, scope: !42)
!60 = !DILocation(line: 117, column: 9, scope: !42)
!61 = !DILocation(line: 117, scope: !42)
!62 = !DILocation(line: 118, column: 9, scope: !42)
!63 = !DILocation(line: 118, scope: !42)
!64 = !DILocation(line: 121, column: 14, scope: !42)
!65 = !DILocation(line: 122, column: 18, scope: !42)
!66 = !DILocation(line: 123, column: 5, scope: !42)
!67 = distinct !DISubprogram(name: "dual_buf_write_byte", linkageName: "dual_buf_write_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 133, column: 15, scope: !67)
!69 = !DILocation(line: 134, column: 5, scope: !67)
!70 = distinct !DISubprogram(name: "dual_buf_write_bytes", linkageName: "dual_buf_write_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73}
!72 = !DILocalVariable(name: "len", scope: !70, file: !1, line: 138, type: !7)
!73 = !DILocalVariable(name: "b", scope: !70, file: !1, line: 144, type: !7)
!74 = !DILocation(line: 138, column: 5, scope: !70)
!75 = !DILocation(line: 138, scope: !70)
!76 = !DILocation(line: 140, column: 9, scope: !70)
!77 = !DILocation(line: 143, column: 5, scope: !70)
!78 = !DILocation(line: 144, column: 9, scope: !70)
!79 = !DILocation(line: 144, scope: !70)
!80 = !DILocation(line: 146, column: 19, scope: !70)
!81 = !DILocation(line: 148, column: 5, scope: !70)
!82 = distinct !DISubprogram(name: "dual_buf_write_i64", linkageName: "dual_buf_write_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84}
!84 = !DILocalVariable(name: "s", scope: !82, file: !1, line: 152, type: !7)
!85 = !DILocation(line: 152, column: 5, scope: !82)
!86 = !DILocation(line: 152, scope: !82)
!87 = !DILocation(line: 154, column: 5, scope: !82)
!88 = distinct !DISubprogram(name: "dual_buf_write_char", linkageName: "dual_buf_write_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91}
!90 = !DILocalVariable(name: "len", scope: !88, file: !1, line: 158, type: !7)
!91 = !DILocalVariable(name: "b", scope: !88, file: !1, line: 164, type: !7)
!92 = !DILocation(line: 158, column: 5, scope: !88)
!93 = !DILocation(line: 158, scope: !88)
!94 = !DILocation(line: 160, column: 9, scope: !88)
!95 = !DILocation(line: 163, column: 5, scope: !88)
!96 = !DILocation(line: 164, column: 9, scope: !88)
!97 = !DILocation(line: 164, scope: !88)
!98 = !DILocation(line: 166, column: 19, scope: !88)
!99 = !DILocation(line: 168, column: 5, scope: !88)
!100 = distinct !DISubprogram(name: "dual_buf_push_byte", linkageName: "dual_buf_push_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102}
!102 = !DILocalVariable(name: "offset", scope: !100, file: !1, line: 178, type: !7)
!103 = !DILocation(line: 177, column: 14, scope: !100)
!104 = !DILocation(line: 178, column: 5, scope: !100)
!105 = !DILocation(line: 178, scope: !100)
!106 = !DILocation(line: 180, column: 5, scope: !100)
!107 = distinct !DISubprogram(name: "dual_buf_push_i64", linkageName: "dual_buf_push_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109}
!109 = !DILocalVariable(name: "offset", scope: !107, file: !1, line: 186, type: !7)
!110 = !DILocation(line: 185, column: 14, scope: !107)
!111 = !DILocation(line: 186, column: 5, scope: !107)
!112 = !DILocation(line: 186, scope: !107)
!113 = !DILocation(line: 188, column: 5, scope: !107)
!114 = distinct !DISubprogram(name: "dual_buf_pop_byte", linkageName: "dual_buf_pop_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117}
!116 = !DILocalVariable(name: "offset", scope: !114, file: !1, line: 195, type: !7)
!117 = !DILocalVariable(name: "b", scope: !114, file: !1, line: 196, type: !7)
!118 = !DILocation(line: 193, column: 9, scope: !114)
!119 = !DILocation(line: 195, column: 5, scope: !114)
!120 = !DILocation(line: 195, scope: !114)
!121 = !DILocation(line: 196, column: 5, scope: !114)
!122 = !DILocation(line: 196, scope: !114)
!123 = !DILocation(line: 197, column: 14, scope: !114)
!124 = !DILocation(line: 198, column: 5, scope: !114)
!125 = distinct !DISubprogram(name: "dual_buf_pop_i64", linkageName: "dual_buf_pop_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127, !128}
!127 = !DILocalVariable(name: "offset", scope: !125, file: !1, line: 205, type: !7)
!128 = !DILocalVariable(name: "val", scope: !125, file: !1, line: 206, type: !7)
!129 = !DILocation(line: 203, column: 9, scope: !125)
!130 = !DILocation(line: 205, column: 5, scope: !125)
!131 = !DILocation(line: 205, scope: !125)
!132 = !DILocation(line: 206, column: 5, scope: !125)
!133 = !DILocation(line: 206, scope: !125)
!134 = !DILocation(line: 207, column: 14, scope: !125)
!135 = !DILocation(line: 208, column: 5, scope: !125)
!136 = distinct !DISubprogram(name: "dual_buf_peek_byte", linkageName: "dual_buf_peek_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !137)
!137 = !{!138}
!138 = !DILocalVariable(name: "offset", scope: !136, file: !1, line: 215, type: !7)
!139 = !DILocation(line: 213, column: 9, scope: !136)
!140 = !DILocation(line: 215, column: 5, scope: !136)
!141 = !DILocation(line: 215, scope: !136)
!142 = !DILocation(line: 216, column: 5, scope: !136)
!143 = distinct !DISubprogram(name: "dual_buf_capacity", linkageName: "dual_buf_capacity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!144 = !DILocation(line: 224, column: 5, scope: !143)
!145 = distinct !DISubprogram(name: "dual_buf_front_len", linkageName: "dual_buf_front_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!146 = !DILocation(line: 228, column: 5, scope: !145)
!147 = distinct !DISubprogram(name: "dual_buf_back_len", linkageName: "dual_buf_back_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 232, column: 5, scope: !147)
!149 = distinct !DISubprogram(name: "dual_buf_remaining", linkageName: "dual_buf_remaining", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = !DILocation(line: 236, column: 5, scope: !149)
!151 = distinct !DISubprogram(name: "dual_buf_to_string", linkageName: "dual_buf_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154}
!153 = !DILocalVariable(name: "len", scope: !151, file: !1, line: 244, type: !7)
!154 = !DILocalVariable(name: "result", scope: !151, file: !1, line: 245, type: !7)
!155 = !DILocation(line: 244, column: 5, scope: !151)
!156 = !DILocation(line: 244, scope: !151)
!157 = !DILocation(line: 245, column: 5, scope: !151)
!158 = !DILocation(line: 245, scope: !151)
!159 = !DILocation(line: 250, column: 5, scope: !151)
