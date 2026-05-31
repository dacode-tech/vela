; ModuleID = 'bootstrap/stage2/src/runtime/arena_bump.vl'
source_filename = "bootstrap/stage2/src/runtime/arena_bump.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ALIGN_1 = constant i64 1
@ALIGN_2 = constant i64 2
@ALIGN_4 = constant i64 4
@ALIGN_8 = constant i64 8
@ALIGN_16 = constant i64 16
@DEFAULT_CHUNK_SIZE = constant i64 65536
@MAX_I64 = constant i64 9223372036854775807
@.vstr = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"arena allocation size must be > 0, got \00" }>
@.vstr.1 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c"arena allocation alignment must be a positive power of two, got \00" }>
@.vstr.2 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"arena allocation alignment must be <= 16, got \00" }>

define i64 @BumpState.__field_get_chunk_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %chunk_size = load i64, ptr %f.ptr, align 8
  ret i64 %chunk_size
}

define i64 @BumpState.__field_set_chunk_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BumpState.__field_get_used(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %used = load i64, ptr %f.ptr, align 8
  ret i64 %used
}

define i64 @BumpState.__field_set_used(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BumpState.__field_get_total_allocated(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %total_allocated = load i64, ptr %f.ptr, align 8
  ret i64 %total_allocated
}

define i64 @BumpState.__field_set_total_allocated(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BumpState.__field_get_chunk_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %chunk_count = load i64, ptr %f.ptr, align 8
  ret i64 %chunk_count
}

define i64 @BumpState.__field_set_chunk_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BumpState.__field_get_is_destroyed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_destroyed = load i64, ptr %f.ptr, align 8
  ret i64 %is_destroyed
}

define i64 @BumpState.__field_set_is_destroyed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_bump_state(i64 %0) !dbg !2 {
entry:
  %chunk_size = alloca i64, align 8
  store i64 %0, ptr %chunk_size, align 8
  %actual_chunk_size = alloca i64, align 8, !dbg !8
  %chunk_size1 = load i64, ptr %chunk_size, align 8, !dbg !8, !tbaa !9
  store i64 %chunk_size1, ptr %actual_chunk_size, align 8, !dbg !8, !tbaa !9
    #dbg_declare(ptr %actual_chunk_size, !6, !DIExpression(), !13)
  %actual_chunk_size2 = load i64, ptr %actual_chunk_size, align 8, !dbg !8, !tbaa !9
  %le = icmp sle i64 %actual_chunk_size2, 0, !dbg !8
  %le.i64 = zext i1 %le to i64, !dbg !8
  %cond = trunc i64 %le.i64 to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  store i64 65536, ptr %actual_chunk_size, align 8, !dbg !14, !tbaa !9
  br label %merge, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 65536, %then ], [ 0, %else ], !dbg !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %actual_chunk_size3 = load i64, ptr %actual_chunk_size, align 8, !dbg !15, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 %actual_chunk_size3, ptr %field, align 8, !dbg !15
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 0, ptr %field4, align 8, !dbg !15
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 0, ptr %field5, align 8, !dbg !15
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !15
  store i64 1, ptr %field6, align 8, !dbg !15
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !15
  store i64 0, ptr %field7, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

declare noalias ptr @malloc(i32)

define i64 @default_bump_state() !dbg !16 {
entry:
  %call = call i64 @new_bump_state(i64 65536), !dbg !17
  ret i64 %call, !dbg !17
}

define i64 @align_up(i64 %0, i64 %1) !dbg !18 {
entry:
  %offset = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %offset, align 8, !dbg !17
  %align = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %align, align 8, !dbg !17
  %align1 = load i64, ptr %align, align 8, !dbg !17, !tbaa !9
  %le = icmp sle i64 %align1, 1, !dbg !17
  %le.i64 = zext i1 %le to i64, !dbg !17
  %cond = trunc i64 %le.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  %offset2 = load i64, ptr %offset, align 8, !dbg !21, !tbaa !9
  ret i64 %offset2, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %offset3 = load i64, ptr %offset, align 8, !dbg !22, !tbaa !9
  %align4 = load i64, ptr %align, align 8, !dbg !22, !tbaa !9
  %rem = srem i64 %offset3, %align4, !dbg !22
  %remainder = alloca i64, align 8, !dbg !22
  store i64 %rem, ptr %remainder, align 8, !dbg !22
    #dbg_declare(ptr %remainder, !20, !DIExpression(), !23)
  %eq = icmp eq i64 %rem, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond5, label %then6, label %else7, !dbg !22

then6:                                            ; preds = %merge
  %offset9 = load i64, ptr %offset, align 8, !dbg !24, !tbaa !9
  ret i64 %offset9, !dbg !24

else7:                                            ; preds = %merge
  br label %merge8, !dbg !24

merge8:                                           ; preds = %else7
  %offset10 = load i64, ptr %offset, align 8, !dbg !25, !tbaa !9
  %align11 = load i64, ptr %align, align 8, !dbg !25, !tbaa !9
  %sub = sub i64 %align11, %rem, !dbg !25
  %add = add i64 %offset10, %sub, !dbg !25
  ret i64 %add, !dbg !25
}

define i64 @is_power_of_two(i64 %0) !dbg !26 {
entry:
  %n = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %n, align 8, !dbg !25
  %n1 = load i64, ptr %n, align 8, !dbg !25, !tbaa !9
  %le = icmp sle i64 %n1, 0, !dbg !25
  %le.i64 = zext i1 %le to i64, !dbg !25
  %cond = trunc i64 %le.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 0, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !28, !tbaa !9
  %n3 = load i64, ptr %n, align 8, !dbg !28, !tbaa !9
  %sub = sub i64 %n3, 1, !dbg !28
  %and = and i64 %n2, %sub, !dbg !28
  %eq = icmp eq i64 %and, 0, !dbg !28
  %eq.i64 = zext i1 %eq to i64, !dbg !28
  ret i64 %eq.i64, !dbg !28
}

define i64 @alloc_size(i64 %0, i64 %1, i64 %2) !dbg !29 {
entry:
  %state = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %state, align 8, !dbg !28
  %size = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %size, align 8, !dbg !28
  %align = alloca i64, align 8, !dbg !28
  store i64 %2, ptr %align, align 8, !dbg !28
  %state1 = load i64, ptr %state, align 8, !dbg !28, !tbaa !9
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !28
  %is_destroyed = load i64, ptr %field, align 8, !dbg !28
  %cond = trunc i64 %is_destroyed to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  ret i64 -1, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %size2 = load i64, ptr %size, align 8, !dbg !33, !tbaa !9
  %le = icmp sle i64 %size2, 0, !dbg !33
  %le.i64 = zext i1 %le to i64, !dbg !33
  %cond3 = trunc i64 %le.i64 to i1, !dbg !33
  br i1 %cond3, label %then4, label %else5, !dbg !33

then4:                                            ; preds = %merge
  ret i64 -1, !dbg !34

else5:                                            ; preds = %merge
  br label %merge6, !dbg !34

merge6:                                           ; preds = %else5
  %align7 = load i64, ptr %align, align 8, !dbg !34, !tbaa !9
  %call = call i64 @is_power_of_two(i64 %align7), !dbg !34
  %not.cmp = icmp eq i64 %call, 0, !dbg !34
  %not = zext i1 %not.cmp to i64, !dbg !34
  %cond8 = trunc i64 %not to i1, !dbg !34
  br i1 %cond8, label %then9, label %else10, !dbg !34

then9:                                            ; preds = %merge6
  ret i64 -1, !dbg !35

else10:                                           ; preds = %merge6
  br label %merge11, !dbg !35

merge11:                                          ; preds = %else10
  %align12 = load i64, ptr %align, align 8, !dbg !35, !tbaa !9
  %gt = icmp sgt i64 %align12, 16, !dbg !35
  %gt.i64 = zext i1 %gt to i64, !dbg !35
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !35
  br i1 %cond13, label %then14, label %else15, !dbg !35

then14:                                           ; preds = %merge11
  ret i64 -1, !dbg !36

else15:                                           ; preds = %merge11
  br label %merge16, !dbg !36

merge16:                                          ; preds = %else15
  %state17 = load i64, ptr %state, align 8, !dbg !36, !tbaa !9
  %s.ptr18 = inttoptr i64 %state17 to ptr, !dbg !36
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !36
  %chunk_size = load i64, ptr %field19, align 8, !dbg !36
  %le20 = icmp sle i64 %chunk_size, 0, !dbg !36
  %le.i6421 = zext i1 %le20 to i64, !dbg !36
  %cond22 = trunc i64 %le.i6421 to i1, !dbg !36
  br i1 %cond22, label %then23, label %else24, !dbg !36

then23:                                           ; preds = %merge16
  ret i64 -1, !dbg !37

else24:                                           ; preds = %merge16
  br label %merge25, !dbg !37

merge25:                                          ; preds = %else24
  %state26 = load i64, ptr %state, align 8, !dbg !37, !tbaa !9
  %s.ptr27 = inttoptr i64 %state26 to ptr, !dbg !37
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !37
  %used = load i64, ptr %field28, align 8, !dbg !37
  %lt = icmp slt i64 %used, 0, !dbg !37
  %lt.i64 = zext i1 %lt to i64, !dbg !37
  %or.l = trunc i64 %lt.i64 to i1, !dbg !37
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !37

or.rhs:                                           ; preds = %merge25
  %state29 = load i64, ptr %state, align 8, !dbg !37, !tbaa !9
  %s.ptr30 = inttoptr i64 %state29 to ptr, !dbg !37
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !37
  %used32 = load i64, ptr %field31, align 8, !dbg !37
  %state33 = load i64, ptr %state, align 8, !dbg !37, !tbaa !9
  %s.ptr34 = inttoptr i64 %state33 to ptr, !dbg !37
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !37
  %chunk_size36 = load i64, ptr %field35, align 8, !dbg !37
  %gt37 = icmp sgt i64 %used32, %chunk_size36, !dbg !37
  %gt.i6438 = zext i1 %gt37 to i64, !dbg !37
  br label %or.merge, !dbg !37

or.merge:                                         ; preds = %or.rhs, %merge25
  %or = phi i64 [ 1, %merge25 ], [ %gt.i6438, %or.rhs ], !dbg !37
  %cond39 = trunc i64 %or to i1, !dbg !37
  br i1 %cond39, label %then40, label %else41, !dbg !37

then40:                                           ; preds = %or.merge
  ret i64 -1, !dbg !38

else41:                                           ; preds = %or.merge
  br label %merge42, !dbg !38

merge42:                                          ; preds = %else41
  %state43 = load i64, ptr %state, align 8, !dbg !39, !tbaa !9
  %s.ptr44 = inttoptr i64 %state43 to ptr, !dbg !39
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !39
  %used46 = load i64, ptr %field45, align 8, !dbg !39
  %align47 = load i64, ptr %align, align 8, !dbg !39, !tbaa !9
  %call48 = call i64 @align_up(i64 %used46, i64 %align47), !dbg !39
  %aligned_offset = alloca i64, align 8, !dbg !39
  store i64 %call48, ptr %aligned_offset, align 8, !dbg !39
    #dbg_declare(ptr %aligned_offset, !31, !DIExpression(), !40)
  %state49 = load i64, ptr %state, align 8, !dbg !39, !tbaa !9
  %s.ptr50 = inttoptr i64 %state49 to ptr, !dbg !39
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !39
  %used52 = load i64, ptr %field51, align 8, !dbg !39
  %lt53 = icmp slt i64 %call48, %used52, !dbg !39
  %lt.i6454 = zext i1 %lt53 to i64, !dbg !39
  %cond55 = trunc i64 %lt.i6454 to i1, !dbg !39
  br i1 %cond55, label %then56, label %else57, !dbg !39

then56:                                           ; preds = %merge42
  ret i64 -1, !dbg !41

else57:                                           ; preds = %merge42
  br label %merge58, !dbg !41

merge58:                                          ; preds = %else57
  %size59 = load i64, ptr %size, align 8, !dbg !41, !tbaa !9
  %sub = sub i64 9223372036854775807, %call48, !dbg !41
  %gt60 = icmp sgt i64 %size59, %sub, !dbg !41
  %gt.i6461 = zext i1 %gt60 to i64, !dbg !41
  %cond62 = trunc i64 %gt.i6461 to i1, !dbg !41
  br i1 %cond62, label %then63, label %else64, !dbg !41

then63:                                           ; preds = %merge58
  ret i64 -1, !dbg !42

else64:                                           ; preds = %merge58
  br label %merge65, !dbg !42

merge65:                                          ; preds = %else64
  %size66 = load i64, ptr %size, align 8, !dbg !43, !tbaa !9
  %add = add i64 %call48, %size66, !dbg !43
  %end_offset = alloca i64, align 8, !dbg !43
  store i64 %add, ptr %end_offset, align 8, !dbg !43
    #dbg_declare(ptr %end_offset, !32, !DIExpression(), !44)
  %state67 = load i64, ptr %state, align 8, !dbg !43, !tbaa !9
  %s.ptr68 = inttoptr i64 %state67 to ptr, !dbg !43
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 0, !dbg !43
  %chunk_size70 = load i64, ptr %field69, align 8, !dbg !43
  %gt71 = icmp sgt i64 %add, %chunk_size70, !dbg !43
  %gt.i6472 = zext i1 %gt71 to i64, !dbg !43
  %cond73 = trunc i64 %gt.i6472 to i1, !dbg !43
  br i1 %cond73, label %then74, label %else75, !dbg !43

then74:                                           ; preds = %merge65
  ret i64 -1, !dbg !45

else75:                                           ; preds = %merge65
  br label %merge76, !dbg !45

merge76:                                          ; preds = %else75
  %state77 = load i64, ptr %state, align 8, !dbg !46, !tbaa !9
  %s.ptr78 = inttoptr i64 %state77 to ptr, !dbg !46
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 1, !dbg !46
  %used80 = load i64, ptr %field79, align 8, !dbg !46
  %sub81 = sub i64 %add, %used80, !dbg !46
  ret i64 %sub81, !dbg !46
}

define i64 @try_bump(i64 %0, i64 %1, i64 %2) !dbg !47 {
entry:
  %state = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %state, align 8, !dbg !46
  %size = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %size, align 8, !dbg !46
  %align = alloca i64, align 8, !dbg !46
  store i64 %2, ptr %align, align 8, !dbg !46
  %state1 = load i64, ptr %state, align 8, !dbg !50, !tbaa !9
  %size2 = load i64, ptr %size, align 8, !dbg !50, !tbaa !9
  %align3 = load i64, ptr %align, align 8, !dbg !50, !tbaa !9
  %call = call i64 @alloc_size(i64 %state1, i64 %size2, i64 %align3), !dbg !50
  %actual_size = alloca i64, align 8, !dbg !50
  store i64 %call, ptr %actual_size, align 8, !dbg !50
    #dbg_declare(ptr %actual_size, !49, !DIExpression(), !51)
  %lt = icmp slt i64 %call, 0, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret i64 -1, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %state4 = load i64, ptr %state, align 8, !dbg !52, !tbaa !9
  %s.ptr = inttoptr i64 %state4 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !52
  %total_allocated = load i64, ptr %field, align 8, !dbg !52
  %sub = sub i64 9223372036854775807, %call, !dbg !52
  %gt = icmp sgt i64 %total_allocated, %sub, !dbg !52
  %gt.i64 = zext i1 %gt to i64, !dbg !52
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !52
  br i1 %cond5, label %then6, label %else7, !dbg !52

then6:                                            ; preds = %merge
  ret i64 -1, !dbg !53

else7:                                            ; preds = %merge
  br label %merge8, !dbg !53

merge8:                                           ; preds = %else7
  %state9 = load i64, ptr %state, align 8, !dbg !54, !tbaa !9
  %s.ptr10 = inttoptr i64 %state9 to ptr, !dbg !54
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !54
  %used = load i64, ptr %field11, align 8, !dbg !54
  %add = add i64 %used, %call, !dbg !54
  %state12 = load i64, ptr %state, align 8, !dbg !54, !tbaa !9
  %s.ptr13 = inttoptr i64 %state12 to ptr, !dbg !54
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !54
  store i64 %add, ptr %field14, align 8, !dbg !54
  %state15 = load i64, ptr %state, align 8, !dbg !55, !tbaa !9
  %s.ptr16 = inttoptr i64 %state15 to ptr, !dbg !55
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !55
  %total_allocated18 = load i64, ptr %field17, align 8, !dbg !55
  %add19 = add i64 %total_allocated18, %call, !dbg !55
  %state20 = load i64, ptr %state, align 8, !dbg !55, !tbaa !9
  %s.ptr21 = inttoptr i64 %state20 to ptr, !dbg !55
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !55
  store i64 %add19, ptr %field22, align 8, !dbg !55
  %state23 = load i64, ptr %state, align 8, !dbg !56, !tbaa !9
  %s.ptr24 = inttoptr i64 %state23 to ptr, !dbg !56
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !56
  %used26 = load i64, ptr %field25, align 8, !dbg !56
  ret i64 %used26, !dbg !56
}

define i64 @needs_new_chunk(i64 %0, i64 %1, i64 %2) !dbg !57 {
entry:
  %state = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %state, align 8, !dbg !56
  %size = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %size, align 8, !dbg !56
  %align = alloca i64, align 8, !dbg !56
  store i64 %2, ptr %align, align 8, !dbg !56
  %state1 = load i64, ptr %state, align 8, !dbg !58, !tbaa !9
  %size2 = load i64, ptr %size, align 8, !dbg !58, !tbaa !9
  %align3 = load i64, ptr %align, align 8, !dbg !58, !tbaa !9
  %call = call i64 @alloc_size(i64 %state1, i64 %size2, i64 %align3), !dbg !58
  %lt = icmp slt i64 %call, 0, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  ret i64 %lt.i64, !dbg !58
}

define i64 @add_chunk(i64 %0, i64 %1) !dbg !59 {
entry:
  %state = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %state, align 8, !dbg !58
  %chunk_size = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %chunk_size, align 8, !dbg !58
  %state1 = load i64, ptr %state, align 8, !dbg !58, !tbaa !9
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !58
  %is_destroyed = load i64, ptr %field, align 8, !dbg !58
  %cond = trunc i64 %is_destroyed to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  ret i64 0, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %actual_chunk_size = alloca i64, align 8, !dbg !63
  %chunk_size2 = load i64, ptr %chunk_size, align 8, !dbg !63, !tbaa !9
  store i64 %chunk_size2, ptr %actual_chunk_size, align 8, !dbg !63, !tbaa !9
    #dbg_declare(ptr %actual_chunk_size, !61, !DIExpression(), !64)
  %actual_chunk_size3 = load i64, ptr %actual_chunk_size, align 8, !dbg !63, !tbaa !9
  %le = icmp sle i64 %actual_chunk_size3, 0, !dbg !63
  %le.i64 = zext i1 %le to i64, !dbg !63
  %cond4 = trunc i64 %le.i64 to i1, !dbg !63
  br i1 %cond4, label %then5, label %else6, !dbg !63

then5:                                            ; preds = %merge
  store i64 65536, ptr %actual_chunk_size, align 8, !dbg !65, !tbaa !9
  br label %merge7, !dbg !65

else6:                                            ; preds = %merge
  br label %merge7, !dbg !65

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ 65536, %then5 ], [ 0, %else6 ], !dbg !65
  %actual_chunk_size8 = load i64, ptr %actual_chunk_size, align 8, !dbg !66, !tbaa !9
  %state9 = load i64, ptr %state, align 8, !dbg !66, !tbaa !9
  %s.ptr10 = inttoptr i64 %state9 to ptr, !dbg !66
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !66
  store i64 %actual_chunk_size8, ptr %field11, align 8, !dbg !66
  %state12 = load i64, ptr %state, align 8, !dbg !67, !tbaa !9
  %s.ptr13 = inttoptr i64 %state12 to ptr, !dbg !67
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !67
  store i64 0, ptr %field14, align 8, !dbg !67
  %state15 = load i64, ptr %state, align 8, !dbg !68, !tbaa !9
  %s.ptr16 = inttoptr i64 %state15 to ptr, !dbg !68
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !68
  %chunk_count = load i64, ptr %field17, align 8, !dbg !68
  %add = add i64 %chunk_count, 1, !dbg !68
  %state18 = load i64, ptr %state, align 8, !dbg !68, !tbaa !9
  %s.ptr19 = inttoptr i64 %state18 to ptr, !dbg !68
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !68
  store i64 %add, ptr %field20, align 8, !dbg !68
  ret i64 %add, !dbg !68
}

define i64 @reset_state(i64 %0) !dbg !69 {
entry:
  %state = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %state, align 8, !dbg !68
  %state1 = load i64, ptr %state, align 8, !dbg !68, !tbaa !9
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !68
  %is_destroyed = load i64, ptr %field, align 8, !dbg !68
  %cond = trunc i64 %is_destroyed to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  ret i64 0, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %state2 = load i64, ptr %state, align 8, !dbg !71, !tbaa !9
  %s.ptr3 = inttoptr i64 %state2 to ptr, !dbg !71
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !71
  store i64 0, ptr %field4, align 8, !dbg !71
  %state5 = load i64, ptr %state, align 8, !dbg !72, !tbaa !9
  %s.ptr6 = inttoptr i64 %state5 to ptr, !dbg !72
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !72
  store i64 0, ptr %field7, align 8, !dbg !72
  %state8 = load i64, ptr %state, align 8, !dbg !73, !tbaa !9
  %s.ptr9 = inttoptr i64 %state8 to ptr, !dbg !73
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !73
  store i64 1, ptr %field10, align 8, !dbg !73
  ret i64 1, !dbg !73
}

define i64 @destroy_state(i64 %0) !dbg !74 {
entry:
  %state = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %state, align 8, !dbg !73
  %state1 = load i64, ptr %state, align 8, !dbg !75, !tbaa !9
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !75
  store i64 1, ptr %field, align 8, !dbg !75
  ret i64 1, !dbg !75
}

define i64 @type_alignment(i64 %0) !dbg !76 {
entry:
  %size = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %size, align 8, !dbg !75
  %size1 = load i64, ptr %size, align 8, !dbg !75, !tbaa !9
  %le = icmp sle i64 %size1, 1, !dbg !75
  %le.i64 = zext i1 %le to i64, !dbg !75
  %cond = trunc i64 %le.i64 to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  ret i64 1, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %size2 = load i64, ptr %size, align 8, !dbg !77, !tbaa !9
  %le3 = icmp sle i64 %size2, 2, !dbg !77
  %le.i644 = zext i1 %le3 to i64, !dbg !77
  %cond5 = trunc i64 %le.i644 to i1, !dbg !77
  br i1 %cond5, label %then6, label %else7, !dbg !77

then6:                                            ; preds = %merge
  ret i64 2, !dbg !78

else7:                                            ; preds = %merge
  br label %merge8, !dbg !78

merge8:                                           ; preds = %else7
  %size9 = load i64, ptr %size, align 8, !dbg !78, !tbaa !9
  %le10 = icmp sle i64 %size9, 4, !dbg !78
  %le.i6411 = zext i1 %le10 to i64, !dbg !78
  %cond12 = trunc i64 %le.i6411 to i1, !dbg !78
  br i1 %cond12, label %then13, label %else14, !dbg !78

then13:                                           ; preds = %merge8
  ret i64 4, !dbg !79

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !79

merge15:                                          ; preds = %else14
  %size16 = load i64, ptr %size, align 8, !dbg !79, !tbaa !9
  %le17 = icmp sle i64 %size16, 8, !dbg !79
  %le.i6418 = zext i1 %le17 to i64, !dbg !79
  %cond19 = trunc i64 %le.i6418 to i1, !dbg !79
  br i1 %cond19, label %then20, label %else21, !dbg !79

then20:                                           ; preds = %merge15
  ret i64 8, !dbg !80

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !80

merge22:                                          ; preds = %else21
  ret i64 16, !dbg !81
}

define i64 @Checker.validate_arena_alloc_params(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !82 {
entry:
  %self = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %self, align 8, !dbg !81
  %pos = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %pos, align 8, !dbg !81
  %size = alloca i64, align 8, !dbg !81
  store i64 %2, ptr %size, align 8, !dbg !81
  %align = alloca i64, align 8, !dbg !81
  store i64 %3, ptr %align, align 8, !dbg !81
  %size1 = load i64, ptr %size, align 8, !dbg !81, !tbaa !9
  %le = icmp sle i64 %size1, 0, !dbg !81
  %le.i64 = zext i1 %le to i64, !dbg !81
  %cond = trunc i64 %le.i64 to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %pos3 = load i64, ptr %pos, align 8, !dbg !81, !tbaa !9
  %size4 = load i64, ptr %size, align 8, !dbg !81, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %size4), !dbg !81
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %istr), !dbg !81
  %call = call i64 @Checker.error(i64 %self2, i64 %pos3, i64 %concat), !dbg !81
  br label %merge, !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !81
  %align5 = load i64, ptr %align, align 8, !dbg !81, !tbaa !9
  %call6 = call i64 @is_power_of_two(i64 %align5), !dbg !81
  %not.cmp = icmp eq i64 %call6, 0, !dbg !81
  %not = zext i1 %not.cmp to i64, !dbg !81
  %cond7 = trunc i64 %not to i1, !dbg !81
  br i1 %cond7, label %then8, label %else9, !dbg !81

then8:                                            ; preds = %merge
  %self11 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %pos12 = load i64, ptr %pos, align 8, !dbg !81, !tbaa !9
  %align13 = load i64, ptr %align, align 8, !dbg !81, !tbaa !9
  %istr14 = call i64 @__vela_i64_to_string(i64 %align13), !dbg !81
  %concat15 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %istr14), !dbg !81
  %call16 = call i64 @Checker.error(i64 %self11, i64 %pos12, i64 %concat15), !dbg !81
  br label %merge10, !dbg !81

else9:                                            ; preds = %merge
  br label %merge10, !dbg !81

merge10:                                          ; preds = %else9, %then8
  %ifval17 = phi i64 [ %call16, %then8 ], [ 0, %else9 ], !dbg !81
  %align18 = load i64, ptr %align, align 8, !dbg !81, !tbaa !9
  %gt = icmp sgt i64 %align18, 16, !dbg !81
  %gt.i64 = zext i1 %gt to i64, !dbg !81
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !81
  br i1 %cond19, label %then20, label %else21, !dbg !81

then20:                                           ; preds = %merge10
  %self23 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %pos24 = load i64, ptr %pos, align 8, !dbg !81, !tbaa !9
  %align25 = load i64, ptr %align, align 8, !dbg !81, !tbaa !9
  %istr26 = call i64 @__vela_i64_to_string(i64 %align25), !dbg !81
  %concat27 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %istr26), !dbg !81
  %call28 = call i64 @Checker.error(i64 %self23, i64 %pos24, i64 %concat27), !dbg !81
  br label %merge22, !dbg !81

else21:                                           ; preds = %merge10
  br label %merge22, !dbg !81

merge22:                                          ; preds = %else21, %then20
  %ifval29 = phi i64 [ %call28, %then20 ], [ 0, %else21 ], !dbg !81
  ret i64 %ifval29, !dbg !81
}

declare i64 @Checker.error(i64, i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/arena_bump.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_bump_state", linkageName: "new_bump_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "actual_chunk_size", scope: !2, file: !1, line: 24, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 24, column: 5, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 24, scope: !2)
!14 = !DILocation(line: 26, column: 27, scope: !2)
!15 = !DILocation(line: 28, column: 5, scope: !2)
!16 = distinct !DISubprogram(name: "default_bump_state", linkageName: "default_bump_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 38, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "align_up", linkageName: "align_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20}
!20 = !DILocalVariable(name: "remainder", scope: !18, file: !1, line: 45, type: !7)
!21 = !DILocation(line: 43, column: 9, scope: !18)
!22 = !DILocation(line: 45, column: 5, scope: !18)
!23 = !DILocation(line: 45, scope: !18)
!24 = !DILocation(line: 47, column: 9, scope: !18)
!25 = !DILocation(line: 49, column: 5, scope: !18)
!26 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "is_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 54, column: 9, scope: !26)
!28 = !DILocation(line: 56, column: 5, scope: !26)
!29 = distinct !DISubprogram(name: "alloc_size", linkageName: "alloc_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32}
!31 = !DILocalVariable(name: "aligned_offset", scope: !29, file: !1, line: 79, type: !7)
!32 = !DILocalVariable(name: "end_offset", scope: !29, file: !1, line: 87, type: !7)
!33 = !DILocation(line: 61, column: 9, scope: !29)
!34 = !DILocation(line: 64, column: 9, scope: !29)
!35 = !DILocation(line: 67, column: 9, scope: !29)
!36 = !DILocation(line: 70, column: 9, scope: !29)
!37 = !DILocation(line: 73, column: 9, scope: !29)
!38 = !DILocation(line: 76, column: 9, scope: !29)
!39 = !DILocation(line: 79, column: 5, scope: !29)
!40 = !DILocation(line: 79, scope: !29)
!41 = !DILocation(line: 81, column: 9, scope: !29)
!42 = !DILocation(line: 84, column: 9, scope: !29)
!43 = !DILocation(line: 87, column: 5, scope: !29)
!44 = !DILocation(line: 87, scope: !29)
!45 = !DILocation(line: 89, column: 9, scope: !29)
!46 = !DILocation(line: 91, column: 5, scope: !29)
!47 = distinct !DISubprogram(name: "try_bump", linkageName: "try_bump", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49}
!49 = !DILocalVariable(name: "actual_size", scope: !47, file: !1, line: 95, type: !7)
!50 = !DILocation(line: 95, column: 5, scope: !47)
!51 = !DILocation(line: 95, scope: !47)
!52 = !DILocation(line: 97, column: 9, scope: !47)
!53 = !DILocation(line: 100, column: 9, scope: !47)
!54 = !DILocation(line: 102, column: 16, scope: !47)
!55 = !DILocation(line: 103, column: 27, scope: !47)
!56 = !DILocation(line: 104, column: 5, scope: !47)
!57 = distinct !DISubprogram(name: "needs_new_chunk", linkageName: "needs_new_chunk", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 108, column: 5, scope: !57)
!59 = distinct !DISubprogram(name: "add_chunk", linkageName: "add_chunk", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "actual_chunk_size", scope: !59, file: !1, line: 116, type: !7)
!62 = !DILocation(line: 113, column: 9, scope: !59)
!63 = !DILocation(line: 116, column: 5, scope: !59)
!64 = !DILocation(line: 116, scope: !59)
!65 = !DILocation(line: 118, column: 27, scope: !59)
!66 = !DILocation(line: 121, column: 22, scope: !59)
!67 = !DILocation(line: 122, column: 16, scope: !59)
!68 = !DILocation(line: 123, column: 23, scope: !59)
!69 = distinct !DISubprogram(name: "reset_state", linkageName: "reset_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 128, column: 9, scope: !69)
!71 = !DILocation(line: 130, column: 16, scope: !69)
!72 = !DILocation(line: 131, column: 27, scope: !69)
!73 = !DILocation(line: 132, column: 23, scope: !69)
!74 = distinct !DISubprogram(name: "destroy_state", linkageName: "destroy_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 136, column: 24, scope: !74)
!76 = distinct !DISubprogram(name: "type_alignment", linkageName: "type_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 141, column: 9, scope: !76)
!78 = !DILocation(line: 144, column: 9, scope: !76)
!79 = !DILocation(line: 147, column: 9, scope: !76)
!80 = !DILocation(line: 150, column: 9, scope: !76)
!81 = !DILocation(line: 152, column: 5, scope: !76)
!82 = distinct !DISubprogram(name: "Checker.validate_arena_alloc_params", linkageName: "Checker.validate_arena_alloc_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
