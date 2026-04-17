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

define i64 @BumpState.__field_get_chunk_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %chunk_size = load i64, ptr %f.ptr, align 8
  ret i64 %chunk_size
}

define i64 @BumpState.__field_set_chunk_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BumpState.__field_get_used(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %used = load i64, ptr %f.ptr, align 8
  ret i64 %used
}

define i64 @BumpState.__field_set_used(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BumpState.__field_get_total_allocated(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %total_allocated = load i64, ptr %f.ptr, align 8
  ret i64 %total_allocated
}

define i64 @BumpState.__field_set_total_allocated(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BumpState.__field_get_chunk_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %chunk_count = load i64, ptr %f.ptr, align 8
  ret i64 %chunk_count
}

define i64 @BumpState.__field_set_chunk_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BumpState.__field_get_is_destroyed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_destroyed = load i64, ptr %f.ptr, align 8
  ret i64 %is_destroyed
}

define i64 @BumpState.__field_set_is_destroyed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_bump_state(i64 %0) !dbg !2 {
entry:
  %chunk_size = alloca i64, align 8
  store i64 %0, ptr %chunk_size, align 8
  %actual_chunk_size = alloca i64, align 8, !dbg !8
  %chunk_size1 = load i64, ptr %chunk_size, align 8, !dbg !8
  store i64 %chunk_size1, ptr %actual_chunk_size, align 8, !dbg !8
    #dbg_declare(ptr %actual_chunk_size, !6, !DIExpression(), !9)
  %actual_chunk_size2 = load i64, ptr %actual_chunk_size, align 8, !dbg !8
  %le = icmp sle i64 %actual_chunk_size2, 0, !dbg !8
  %le.i64 = zext i1 %le to i64, !dbg !8
  %cond = trunc i64 %le.i64 to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  store i64 65536, ptr %actual_chunk_size, align 8, !dbg !10
  br label %merge, !dbg !10

else:                                             ; preds = %entry
  br label %merge, !dbg !10

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 65536, %then ], [ 0, %else ], !dbg !10
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %actual_chunk_size3 = load i64, ptr %actual_chunk_size, align 8, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %actual_chunk_size3, ptr %field, align 8, !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 0, ptr %field4, align 8, !dbg !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 0, ptr %field5, align 8, !dbg !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 1, ptr %field6, align 8, !dbg !11
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 0, ptr %field7, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

declare noalias ptr @malloc(i32)

define ptr @default_bump_state() !dbg !12 {
entry:
  %call = call ptr @new_bump_state(i64 65536), !dbg !13
  %r.nat = ptrtoint ptr %call to i64, !dbg !13
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13
}

define i64 @align_up(i64 %0, i64 %1) !dbg !14 {
entry:
  %offset = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %offset, align 8, !dbg !13
  %align = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %align, align 8, !dbg !13
  %align1 = load i64, ptr %align, align 8, !dbg !13
  %le = icmp sle i64 %align1, 1, !dbg !13
  %le.i64 = zext i1 %le to i64, !dbg !13
  %cond = trunc i64 %le.i64 to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

then:                                             ; preds = %entry
  %offset2 = load i64, ptr %offset, align 8, !dbg !17
  ret i64 %offset2, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %offset3 = load i64, ptr %offset, align 8, !dbg !18
  %align4 = load i64, ptr %align, align 8, !dbg !18
  %rem = srem i64 %offset3, %align4, !dbg !18
  %remainder = alloca i64, align 8, !dbg !18
  store i64 %rem, ptr %remainder, align 8, !dbg !18
    #dbg_declare(ptr %remainder, !16, !DIExpression(), !19)
  %eq = icmp eq i64 %rem, 0, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !18
  br i1 %cond5, label %then6, label %else7, !dbg !18

then6:                                            ; preds = %merge
  %offset9 = load i64, ptr %offset, align 8, !dbg !20
  ret i64 %offset9, !dbg !20

else7:                                            ; preds = %merge
  br label %merge8, !dbg !20

merge8:                                           ; preds = %else7
  %offset10 = load i64, ptr %offset, align 8, !dbg !21
  %align11 = load i64, ptr %align, align 8, !dbg !21
  %sub = sub i64 %align11, %rem, !dbg !21
  %add = add i64 %offset10, %sub, !dbg !21
  ret i64 %add, !dbg !21
}

define i1 @is_power_of_two(i64 %0) !dbg !22 {
entry:
  %n = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %n, align 8, !dbg !21
  %n1 = load i64, ptr %n, align 8, !dbg !21
  %le = icmp sle i64 %n1, 0, !dbg !21
  %le.i64 = zext i1 %le to i64, !dbg !21
  %cond = trunc i64 %le.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i1 false, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !24
  %n3 = load i64, ptr %n, align 8, !dbg !24
  %sub = sub i64 %n3, 1, !dbg !24
  %and = and i64 %n2, %sub, !dbg !24
  %eq = icmp eq i64 %and, 0, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !24
  ret i1 %r.i1, !dbg !24
}

define i64 @alloc_size(ptr %0, i64 %1, i64 %2) !dbg !25 {
entry:
  %state = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %state, align 8, !dbg !24
  %size = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %size, align 8, !dbg !24
  %align = alloca i64, align 8, !dbg !24
  store i64 %2, ptr %align, align 8, !dbg !24
  %state1 = load ptr, ptr %state, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !24
  %is_destroyed = load i64, ptr %field, align 8, !dbg !24
  %cond = trunc i64 %is_destroyed to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret i64 -1, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %size2 = load i64, ptr %size, align 8, !dbg !29
  %le = icmp sle i64 %size2, 0, !dbg !29
  %le.i64 = zext i1 %le to i64, !dbg !29
  %cond3 = trunc i64 %le.i64 to i1, !dbg !29
  br i1 %cond3, label %then4, label %else5, !dbg !29

then4:                                            ; preds = %merge
  ret i64 -1, !dbg !30

else5:                                            ; preds = %merge
  br label %merge6, !dbg !30

merge6:                                           ; preds = %else5
  %align7 = load i64, ptr %align, align 8, !dbg !30
  %call = call i1 @is_power_of_two(i64 %align7), !dbg !30
  %p.nat = zext i1 %call to i64, !dbg !30
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !30
  %not = zext i1 %not.cmp to i64, !dbg !30
  %cond8 = trunc i64 %not to i1, !dbg !30
  br i1 %cond8, label %then9, label %else10, !dbg !30

then9:                                            ; preds = %merge6
  ret i64 -1, !dbg !31

else10:                                           ; preds = %merge6
  br label %merge11, !dbg !31

merge11:                                          ; preds = %else10
  %align12 = load i64, ptr %align, align 8, !dbg !31
  %gt = icmp sgt i64 %align12, 16, !dbg !31
  %gt.i64 = zext i1 %gt to i64, !dbg !31
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !31
  br i1 %cond13, label %then14, label %else15, !dbg !31

then14:                                           ; preds = %merge11
  ret i64 -1, !dbg !32

else15:                                           ; preds = %merge11
  br label %merge16, !dbg !32

merge16:                                          ; preds = %else15
  %state17 = load ptr, ptr %state, align 8, !dbg !32
  %v.i6418 = ptrtoint ptr %state17 to i64, !dbg !32
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !32
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !32
  %chunk_size = load i64, ptr %field20, align 8, !dbg !32
  %le21 = icmp sle i64 %chunk_size, 0, !dbg !32
  %le.i6422 = zext i1 %le21 to i64, !dbg !32
  %cond23 = trunc i64 %le.i6422 to i1, !dbg !32
  br i1 %cond23, label %then24, label %else25, !dbg !32

then24:                                           ; preds = %merge16
  ret i64 -1, !dbg !33

else25:                                           ; preds = %merge16
  br label %merge26, !dbg !33

merge26:                                          ; preds = %else25
  %state27 = load ptr, ptr %state, align 8, !dbg !33
  %v.i6428 = ptrtoint ptr %state27 to i64, !dbg !33
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !33
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !33
  %used = load i64, ptr %field30, align 8, !dbg !33
  %lt = icmp slt i64 %used, 0, !dbg !33
  %lt.i64 = zext i1 %lt to i64, !dbg !33
  %or.l = trunc i64 %lt.i64 to i1, !dbg !33
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !33

or.rhs:                                           ; preds = %merge26
  %state31 = load ptr, ptr %state, align 8, !dbg !33
  %v.i6432 = ptrtoint ptr %state31 to i64, !dbg !33
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !33
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !33
  %used35 = load i64, ptr %field34, align 8, !dbg !33
  %state36 = load ptr, ptr %state, align 8, !dbg !33
  %v.i6437 = ptrtoint ptr %state36 to i64, !dbg !33
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !33
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !33
  %chunk_size40 = load i64, ptr %field39, align 8, !dbg !33
  %gt41 = icmp sgt i64 %used35, %chunk_size40, !dbg !33
  %gt.i6442 = zext i1 %gt41 to i64, !dbg !33
  br label %or.merge, !dbg !33

or.merge:                                         ; preds = %or.rhs, %merge26
  %or = phi i64 [ 1, %merge26 ], [ %gt.i6442, %or.rhs ], !dbg !33
  %cond43 = trunc i64 %or to i1, !dbg !33
  br i1 %cond43, label %then44, label %else45, !dbg !33

then44:                                           ; preds = %or.merge
  ret i64 -1, !dbg !34

else45:                                           ; preds = %or.merge
  br label %merge46, !dbg !34

merge46:                                          ; preds = %else45
  %state47 = load ptr, ptr %state, align 8, !dbg !35
  %v.i6448 = ptrtoint ptr %state47 to i64, !dbg !35
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !35
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 1, !dbg !35
  %used51 = load i64, ptr %field50, align 8, !dbg !35
  %align52 = load i64, ptr %align, align 8, !dbg !35
  %call53 = call i64 @align_up(i64 %used51, i64 %align52), !dbg !35
  %aligned_offset = alloca i64, align 8, !dbg !35
  store i64 %call53, ptr %aligned_offset, align 8, !dbg !35
    #dbg_declare(ptr %aligned_offset, !27, !DIExpression(), !36)
  %state54 = load ptr, ptr %state, align 8, !dbg !35
  %v.i6455 = ptrtoint ptr %state54 to i64, !dbg !35
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !35
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !35
  %used58 = load i64, ptr %field57, align 8, !dbg !35
  %lt59 = icmp slt i64 %call53, %used58, !dbg !35
  %lt.i6460 = zext i1 %lt59 to i64, !dbg !35
  %cond61 = trunc i64 %lt.i6460 to i1, !dbg !35
  br i1 %cond61, label %then62, label %else63, !dbg !35

then62:                                           ; preds = %merge46
  ret i64 -1, !dbg !37

else63:                                           ; preds = %merge46
  br label %merge64, !dbg !37

merge64:                                          ; preds = %else63
  %size65 = load i64, ptr %size, align 8, !dbg !37
  %sub = sub i64 9223372036854775807, %call53, !dbg !37
  %gt66 = icmp sgt i64 %size65, %sub, !dbg !37
  %gt.i6467 = zext i1 %gt66 to i64, !dbg !37
  %cond68 = trunc i64 %gt.i6467 to i1, !dbg !37
  br i1 %cond68, label %then69, label %else70, !dbg !37

then69:                                           ; preds = %merge64
  ret i64 -1, !dbg !38

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !38

merge71:                                          ; preds = %else70
  %size72 = load i64, ptr %size, align 8, !dbg !39
  %add = add i64 %call53, %size72, !dbg !39
  %end_offset = alloca i64, align 8, !dbg !39
  store i64 %add, ptr %end_offset, align 8, !dbg !39
    #dbg_declare(ptr %end_offset, !28, !DIExpression(), !40)
  %state73 = load ptr, ptr %state, align 8, !dbg !39
  %v.i6474 = ptrtoint ptr %state73 to i64, !dbg !39
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !39
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 0, !dbg !39
  %chunk_size77 = load i64, ptr %field76, align 8, !dbg !39
  %gt78 = icmp sgt i64 %add, %chunk_size77, !dbg !39
  %gt.i6479 = zext i1 %gt78 to i64, !dbg !39
  %cond80 = trunc i64 %gt.i6479 to i1, !dbg !39
  br i1 %cond80, label %then81, label %else82, !dbg !39

then81:                                           ; preds = %merge71
  ret i64 -1, !dbg !41

else82:                                           ; preds = %merge71
  br label %merge83, !dbg !41

merge83:                                          ; preds = %else82
  %state84 = load ptr, ptr %state, align 8, !dbg !42
  %v.i6485 = ptrtoint ptr %state84 to i64, !dbg !42
  %s.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !42
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 1, !dbg !42
  %used88 = load i64, ptr %field87, align 8, !dbg !42
  %sub89 = sub i64 %add, %used88, !dbg !42
  ret i64 %sub89, !dbg !42
}

define i64 @try_bump(ptr %0, i64 %1, i64 %2) !dbg !43 {
entry:
  %state = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %state, align 8, !dbg !42
  %size = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %size, align 8, !dbg !42
  %align = alloca i64, align 8, !dbg !42
  store i64 %2, ptr %align, align 8, !dbg !42
  %state1 = load ptr, ptr %state, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !46
  %size2 = load i64, ptr %size, align 8, !dbg !46
  %align3 = load i64, ptr %align, align 8, !dbg !46
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !46
  %call = call i64 @alloc_size(ptr %a.ptr, i64 %size2, i64 %align3), !dbg !46
  %actual_size = alloca i64, align 8, !dbg !46
  store i64 %call, ptr %actual_size, align 8, !dbg !46
    #dbg_declare(ptr %actual_size, !45, !DIExpression(), !47)
  %lt = icmp slt i64 %call, 0, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret i64 -1, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %state4 = load ptr, ptr %state, align 8, !dbg !48
  %v.i645 = ptrtoint ptr %state4 to i64, !dbg !48
  %s.ptr = inttoptr i64 %v.i645 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  %total_allocated = load i64, ptr %field, align 8, !dbg !48
  %sub = sub i64 9223372036854775807, %call, !dbg !48
  %gt = icmp sgt i64 %total_allocated, %sub, !dbg !48
  %gt.i64 = zext i1 %gt to i64, !dbg !48
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !48
  br i1 %cond6, label %then7, label %else8, !dbg !48

then7:                                            ; preds = %merge
  ret i64 -1, !dbg !49

else8:                                            ; preds = %merge
  br label %merge9, !dbg !49

merge9:                                           ; preds = %else8
  %state10 = load ptr, ptr %state, align 8, !dbg !50
  %v.i6411 = ptrtoint ptr %state10 to i64, !dbg !50
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !50
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !50
  %used = load i64, ptr %field13, align 8, !dbg !50
  %add = add i64 %used, %call, !dbg !50
  %state14 = load ptr, ptr %state, align 8, !dbg !50
  %v.i6415 = ptrtoint ptr %state14 to i64, !dbg !50
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !50
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !50
  store i64 %add, ptr %field17, align 8, !dbg !50
  %state18 = load ptr, ptr %state, align 8, !dbg !51
  %v.i6419 = ptrtoint ptr %state18 to i64, !dbg !51
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !51
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !51
  %total_allocated22 = load i64, ptr %field21, align 8, !dbg !51
  %add23 = add i64 %total_allocated22, %call, !dbg !51
  %state24 = load ptr, ptr %state, align 8, !dbg !51
  %v.i6425 = ptrtoint ptr %state24 to i64, !dbg !51
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !51
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !51
  store i64 %add23, ptr %field27, align 8, !dbg !51
  %state28 = load ptr, ptr %state, align 8, !dbg !52
  %v.i6429 = ptrtoint ptr %state28 to i64, !dbg !52
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !52
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !52
  %used32 = load i64, ptr %field31, align 8, !dbg !52
  ret i64 %used32, !dbg !52
}

define i1 @needs_new_chunk(ptr %0, i64 %1, i64 %2) !dbg !53 {
entry:
  %state = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %state, align 8, !dbg !52
  %size = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %size, align 8, !dbg !52
  %align = alloca i64, align 8, !dbg !52
  store i64 %2, ptr %align, align 8, !dbg !52
  %state1 = load ptr, ptr %state, align 8, !dbg !54
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !54
  %size2 = load i64, ptr %size, align 8, !dbg !54
  %align3 = load i64, ptr %align, align 8, !dbg !54
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !54
  %call = call i64 @alloc_size(ptr %a.ptr, i64 %size2, i64 %align3), !dbg !54
  %lt = icmp slt i64 %call, 0, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %r.i1 = trunc i64 %lt.i64 to i1, !dbg !54
  ret i1 %r.i1, !dbg !54
}

define void @add_chunk(ptr %0, i64 %1) !dbg !55 {
entry:
  %state = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %state, align 8, !dbg !54
  %chunk_size = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %chunk_size, align 8, !dbg !54
  %state1 = load ptr, ptr %state, align 8, !dbg !54
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !54
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !54
  %is_destroyed = load i64, ptr %field, align 8, !dbg !54
  %cond = trunc i64 %is_destroyed to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  ret void, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %actual_chunk_size = alloca i64, align 8, !dbg !59
  %chunk_size2 = load i64, ptr %chunk_size, align 8, !dbg !59
  store i64 %chunk_size2, ptr %actual_chunk_size, align 8, !dbg !59
    #dbg_declare(ptr %actual_chunk_size, !57, !DIExpression(), !60)
  %actual_chunk_size3 = load i64, ptr %actual_chunk_size, align 8, !dbg !59
  %le = icmp sle i64 %actual_chunk_size3, 0, !dbg !59
  %le.i64 = zext i1 %le to i64, !dbg !59
  %cond4 = trunc i64 %le.i64 to i1, !dbg !59
  br i1 %cond4, label %then5, label %else6, !dbg !59

then5:                                            ; preds = %merge
  store i64 65536, ptr %actual_chunk_size, align 8, !dbg !61
  br label %merge7, !dbg !61

else6:                                            ; preds = %merge
  br label %merge7, !dbg !61

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ 65536, %then5 ], [ 0, %else6 ], !dbg !61
  %actual_chunk_size8 = load i64, ptr %actual_chunk_size, align 8, !dbg !62
  %state9 = load ptr, ptr %state, align 8, !dbg !62
  %v.i6410 = ptrtoint ptr %state9 to i64, !dbg !62
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !62
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !62
  store i64 %actual_chunk_size8, ptr %field12, align 8, !dbg !62
  %state13 = load ptr, ptr %state, align 8, !dbg !63
  %v.i6414 = ptrtoint ptr %state13 to i64, !dbg !63
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !63
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !63
  store i64 0, ptr %field16, align 8, !dbg !63
  %state17 = load ptr, ptr %state, align 8, !dbg !64
  %v.i6418 = ptrtoint ptr %state17 to i64, !dbg !64
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !64
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !64
  %chunk_count = load i64, ptr %field20, align 8, !dbg !64
  %add = add i64 %chunk_count, 1, !dbg !64
  %state21 = load ptr, ptr %state, align 8, !dbg !64
  %v.i6422 = ptrtoint ptr %state21 to i64, !dbg !64
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !64
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !64
  store i64 %add, ptr %field24, align 8, !dbg !64
  ret void, !dbg !64
}

define void @reset_state(ptr %0) !dbg !65 {
entry:
  %state = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %state, align 8, !dbg !64
  %state1 = load ptr, ptr %state, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !64
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !64
  %is_destroyed = load i64, ptr %field, align 8, !dbg !64
  %cond = trunc i64 %is_destroyed to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  ret void, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %state2 = load ptr, ptr %state, align 8, !dbg !67
  %v.i643 = ptrtoint ptr %state2 to i64, !dbg !67
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !67
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !67
  store i64 0, ptr %field5, align 8, !dbg !67
  %state6 = load ptr, ptr %state, align 8, !dbg !68
  %v.i647 = ptrtoint ptr %state6 to i64, !dbg !68
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !68
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !68
  store i64 0, ptr %field9, align 8, !dbg !68
  %state10 = load ptr, ptr %state, align 8, !dbg !69
  %v.i6411 = ptrtoint ptr %state10 to i64, !dbg !69
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !69
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !69
  store i64 1, ptr %field13, align 8, !dbg !69
  ret void, !dbg !69
}

define void @destroy_state(ptr %0) !dbg !70 {
entry:
  %state = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %state, align 8, !dbg !69
  %state1 = load ptr, ptr %state, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !71
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !71
  store i64 1, ptr %field, align 8, !dbg !71
  ret void, !dbg !71
}

define i64 @type_alignment(i64 %0) !dbg !72 {
entry:
  %size = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %size, align 8, !dbg !71
  %size1 = load i64, ptr %size, align 8, !dbg !71
  %le = icmp sle i64 %size1, 1, !dbg !71
  %le.i64 = zext i1 %le to i64, !dbg !71
  %cond = trunc i64 %le.i64 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

then:                                             ; preds = %entry
  ret i64 1, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %size2 = load i64, ptr %size, align 8, !dbg !73
  %le3 = icmp sle i64 %size2, 2, !dbg !73
  %le.i644 = zext i1 %le3 to i64, !dbg !73
  %cond5 = trunc i64 %le.i644 to i1, !dbg !73
  br i1 %cond5, label %then6, label %else7, !dbg !73

then6:                                            ; preds = %merge
  ret i64 2, !dbg !74

else7:                                            ; preds = %merge
  br label %merge8, !dbg !74

merge8:                                           ; preds = %else7
  %size9 = load i64, ptr %size, align 8, !dbg !74
  %le10 = icmp sle i64 %size9, 4, !dbg !74
  %le.i6411 = zext i1 %le10 to i64, !dbg !74
  %cond12 = trunc i64 %le.i6411 to i1, !dbg !74
  br i1 %cond12, label %then13, label %else14, !dbg !74

then13:                                           ; preds = %merge8
  ret i64 4, !dbg !75

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !75

merge15:                                          ; preds = %else14
  %size16 = load i64, ptr %size, align 8, !dbg !75
  %le17 = icmp sle i64 %size16, 8, !dbg !75
  %le.i6418 = zext i1 %le17 to i64, !dbg !75
  %cond19 = trunc i64 %le.i6418 to i1, !dbg !75
  br i1 %cond19, label %then20, label %else21, !dbg !75

then20:                                           ; preds = %merge15
  ret i64 8, !dbg !76

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !76

merge22:                                          ; preds = %else21
  ret i64 16, !dbg !77
}

define void @Checker.validate_arena_alloc_params(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !78 {
entry:
  %self = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %self, align 8, !dbg !77
  %pos = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %pos, align 8, !dbg !77
  %size = alloca i64, align 8, !dbg !77
  store i64 %2, ptr %size, align 8, !dbg !77
  %align = alloca i64, align 8, !dbg !77
  store i64 %3, ptr %align, align 8, !dbg !77
  %size1 = load i64, ptr %size, align 8, !dbg !77
  %le = icmp sle i64 %size1, 0, !dbg !77
  %le.i64 = zext i1 %le to i64, !dbg !77
  %cond = trunc i64 %le.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !77
  %pos3 = load i64, ptr %pos, align 8, !dbg !77
  %size4 = load i64, ptr %size, align 8, !dbg !77
  %istr = call ptr @__vela_i64_to_string(i64 %size4), !dbg !77
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !77
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !77
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !77
  %call = call i64 @Checker.error(i64 %self2, i64 %pos3, i64 %concat.i64), !dbg !77
  br label %merge, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !77
  %align5 = load i64, ptr %align, align 8, !dbg !77
  %call6 = call i1 @is_power_of_two(i64 %align5), !dbg !77
  %p.nat = zext i1 %call6 to i64, !dbg !77
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !77
  %not = zext i1 %not.cmp to i64, !dbg !77
  %cond7 = trunc i64 %not to i1, !dbg !77
  br i1 %cond7, label %then8, label %else9, !dbg !77

then8:                                            ; preds = %merge
  %self11 = load i64, ptr %self, align 8, !dbg !77
  %pos12 = load i64, ptr %pos, align 8, !dbg !77
  %align13 = load i64, ptr %align, align 8, !dbg !77
  %istr14 = call ptr @__vela_i64_to_string(i64 %align13), !dbg !77
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !77
  %concat16 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %istr.i6415), !dbg !77
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !77
  %call18 = call i64 @Checker.error(i64 %self11, i64 %pos12, i64 %concat.i6417), !dbg !77
  br label %merge10, !dbg !77

else9:                                            ; preds = %merge
  br label %merge10, !dbg !77

merge10:                                          ; preds = %else9, %then8
  %ifval19 = phi i64 [ %call18, %then8 ], [ 0, %else9 ], !dbg !77
  %align20 = load i64, ptr %align, align 8, !dbg !77
  %gt = icmp sgt i64 %align20, 16, !dbg !77
  %gt.i64 = zext i1 %gt to i64, !dbg !77
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !77
  br i1 %cond21, label %then22, label %else23, !dbg !77

then22:                                           ; preds = %merge10
  %self25 = load i64, ptr %self, align 8, !dbg !77
  %pos26 = load i64, ptr %pos, align 8, !dbg !77
  %align27 = load i64, ptr %align, align 8, !dbg !77
  %istr28 = call ptr @__vela_i64_to_string(i64 %align27), !dbg !77
  %istr.i6429 = ptrtoint ptr %istr28 to i64, !dbg !77
  %concat30 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %istr.i6429), !dbg !77
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !77
  %call32 = call i64 @Checker.error(i64 %self25, i64 %pos26, i64 %concat.i6431), !dbg !77
  br label %merge24, !dbg !77

else23:                                           ; preds = %merge10
  br label %merge24, !dbg !77

merge24:                                          ; preds = %else23, %then22
  %ifval33 = phi i64 [ %call32, %then22 ], [ 0, %else23 ], !dbg !77
  ret void, !dbg !77
}

declare i64 @Checker.error(i64, i64, i64)

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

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
!9 = !DILocation(line: 24, scope: !2)
!10 = !DILocation(line: 26, column: 27, scope: !2)
!11 = !DILocation(line: 28, column: 5, scope: !2)
!12 = distinct !DISubprogram(name: "default_bump_state", linkageName: "default_bump_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 38, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "align_up", linkageName: "align_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16}
!16 = !DILocalVariable(name: "remainder", scope: !14, file: !1, line: 45, type: !7)
!17 = !DILocation(line: 43, column: 9, scope: !14)
!18 = !DILocation(line: 45, column: 5, scope: !14)
!19 = !DILocation(line: 45, scope: !14)
!20 = !DILocation(line: 47, column: 9, scope: !14)
!21 = !DILocation(line: 49, column: 5, scope: !14)
!22 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "is_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 54, column: 9, scope: !22)
!24 = !DILocation(line: 56, column: 5, scope: !22)
!25 = distinct !DISubprogram(name: "alloc_size", linkageName: "alloc_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28}
!27 = !DILocalVariable(name: "aligned_offset", scope: !25, file: !1, line: 79, type: !7)
!28 = !DILocalVariable(name: "end_offset", scope: !25, file: !1, line: 87, type: !7)
!29 = !DILocation(line: 61, column: 9, scope: !25)
!30 = !DILocation(line: 64, column: 9, scope: !25)
!31 = !DILocation(line: 67, column: 9, scope: !25)
!32 = !DILocation(line: 70, column: 9, scope: !25)
!33 = !DILocation(line: 73, column: 9, scope: !25)
!34 = !DILocation(line: 76, column: 9, scope: !25)
!35 = !DILocation(line: 79, column: 5, scope: !25)
!36 = !DILocation(line: 79, scope: !25)
!37 = !DILocation(line: 81, column: 9, scope: !25)
!38 = !DILocation(line: 84, column: 9, scope: !25)
!39 = !DILocation(line: 87, column: 5, scope: !25)
!40 = !DILocation(line: 87, scope: !25)
!41 = !DILocation(line: 89, column: 9, scope: !25)
!42 = !DILocation(line: 91, column: 5, scope: !25)
!43 = distinct !DISubprogram(name: "try_bump", linkageName: "try_bump", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45}
!45 = !DILocalVariable(name: "actual_size", scope: !43, file: !1, line: 95, type: !7)
!46 = !DILocation(line: 95, column: 5, scope: !43)
!47 = !DILocation(line: 95, scope: !43)
!48 = !DILocation(line: 97, column: 9, scope: !43)
!49 = !DILocation(line: 100, column: 9, scope: !43)
!50 = !DILocation(line: 102, column: 16, scope: !43)
!51 = !DILocation(line: 103, column: 27, scope: !43)
!52 = !DILocation(line: 104, column: 5, scope: !43)
!53 = distinct !DISubprogram(name: "needs_new_chunk", linkageName: "needs_new_chunk", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 108, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "add_chunk", linkageName: "add_chunk", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57}
!57 = !DILocalVariable(name: "actual_chunk_size", scope: !55, file: !1, line: 116, type: !7)
!58 = !DILocation(line: 113, column: 9, scope: !55)
!59 = !DILocation(line: 116, column: 5, scope: !55)
!60 = !DILocation(line: 116, scope: !55)
!61 = !DILocation(line: 118, column: 27, scope: !55)
!62 = !DILocation(line: 121, column: 22, scope: !55)
!63 = !DILocation(line: 122, column: 16, scope: !55)
!64 = !DILocation(line: 123, column: 23, scope: !55)
!65 = distinct !DISubprogram(name: "reset_state", linkageName: "reset_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 128, column: 9, scope: !65)
!67 = !DILocation(line: 130, column: 16, scope: !65)
!68 = !DILocation(line: 131, column: 27, scope: !65)
!69 = !DILocation(line: 132, column: 23, scope: !65)
!70 = distinct !DISubprogram(name: "destroy_state", linkageName: "destroy_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 136, column: 24, scope: !70)
!72 = distinct !DISubprogram(name: "type_alignment", linkageName: "type_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 141, column: 9, scope: !72)
!74 = !DILocation(line: 144, column: 9, scope: !72)
!75 = !DILocation(line: 147, column: 9, scope: !72)
!76 = !DILocation(line: 150, column: 9, scope: !72)
!77 = !DILocation(line: 152, column: 5, scope: !72)
!78 = distinct !DISubprogram(name: "Checker.validate_arena_alloc_params", linkageName: "Checker.validate_arena_alloc_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
