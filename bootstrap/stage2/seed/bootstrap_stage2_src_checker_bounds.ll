; ModuleID = 'bootstrap/stage2/src/checker/bounds.vl'
source_filename = "bootstrap/stage2/src/checker/bounds.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Type = type { i8, i64 }
%Expr = type { i8, i64 }

@.vstr = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"cannot index into type '\00" }>
@.vstr.1 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"type_name(base_type)}\00" }>
@.vstr.2 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"'; expected array, slice, or string\00" }>
@.vstr.3 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"index must be an integer type, got '\00" }>
@.vstr.4 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"type_name(index_type)}\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.6 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"negative index \00" }>
@.vstr.7 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c" is out of bounds\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"index \00" }>
@.vstr.9 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c" out of bounds for array of size \00" }>
@.vstr.10 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"cannot slice type '\00" }>
@.vstr.11 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"type_name(base_type)}\00" }>
@.vstr.12 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"'; expected array, slice, or string\00" }>
@.vstr.13 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"slice lower bound must be integer, got '\00" }>
@.vstr.14 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"type_name(low_type)}\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.16 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"slice upper bound must be integer, got '\00" }>
@.vstr.17 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"type_name(high_type)}\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.19 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"negative slice lower bound \00" }>
@.vstr.20 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"negative slice upper bound \00" }>
@.vstr.21 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"slice bounds out of order: \00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" > \00" }>
@.vstr.23 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"slice upper bound \00" }>
@.vstr.24 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c" exceeds array size \00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.26 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>

define void @Checker.check_index_bounds(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %idx = alloca ptr, align 8
  store ptr %1, ptr %idx, align 8
  %base_type = alloca ptr, align 8
  store ptr %2, ptr %base_type, align 8
  %index_type = alloca ptr, align 8
  store ptr %3, ptr %index_type, align 8
  %self1 = load i64, ptr %self, align 8
  %base_type2 = load ptr, ptr %base_type, align 8
  %v.i64 = ptrtoint ptr %base_type2 to i64
  %a.ptr = inttoptr i64 %self1 to ptr
  %a.ptr3 = inttoptr i64 %v.i64 to ptr
  %call = call i1 @Checker.is_indexable(ptr %a.ptr, ptr %a.ptr3)
  %p.nat = zext i1 %call to i64
  %not.cmp = icmp eq i64 %p.nat, 0
  %not = zext i1 %not.cmp to i64
  %cond = trunc i64 %not to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8
  %idx5 = load i64, ptr %idx, align 8
  %xm.ptr = inttoptr i64 %idx5 to ptr
  %fget = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64))
  %concat.i64 = ptrtoint ptr %concat to i64
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64))
  %concat.i647 = ptrtoint ptr %concat6 to i64
  %call8 = call i64 @Checker.error(i64 %self4, i64 %fget, i64 %concat.i647)
  ret void, !dbg !8

else:                                             ; preds = %entry
  br label %merge, !dbg !8

merge:                                            ; preds = %else
  %index_type9 = load ptr, ptr %index_type, align 8, !dbg !8
  %v.i6410 = ptrtoint ptr %index_type9 to i64, !dbg !8
  %call11 = call i64 @is_integer(i64 %v.i6410), !dbg !8
  %not.cmp12 = icmp eq i64 %call11, 0, !dbg !8
  %not13 = zext i1 %not.cmp12 to i64, !dbg !8
  %cond14 = trunc i64 %not13 to i1, !dbg !8
  br i1 %cond14, label %then15, label %else16, !dbg !8

then15:                                           ; preds = %merge
  %index_type18 = load ptr, ptr %index_type, align 8, !dbg !8
  %v.i6419 = ptrtoint ptr %index_type18 to i64, !dbg !8
  %match.res = alloca i64, align 8, !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  %is.null = icmp eq i64 %v.i6419, 0, !dbg !8
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !8

else16:                                           ; preds = %merge
  br label %merge17, !dbg !9

merge17:                                          ; preds = %else16
  %self33 = load i64, ptr %self, align 8, !dbg !10
  %idx34 = load i64, ptr %idx, align 8, !dbg !10
  %xm.ptr35 = inttoptr i64 %idx34 to ptr, !dbg !10
  %fget36 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr35), !dbg !10
  %a.ptr37 = inttoptr i64 %self33 to ptr, !dbg !10
  %a.ptr38 = inttoptr i64 %fget36 to ptr, !dbg !10
  %call39 = call ptr @Checker.try_extract_int_literal(ptr %a.ptr37, ptr %a.ptr38), !dbg !10
  %r.nat = ptrtoint ptr %call39 to i64, !dbg !10
  %index_val = alloca i64, align 8, !dbg !10
  store i64 %r.nat, ptr %index_val, align 8, !dbg !10
    #dbg_declare(ptr %index_val, !6, !DIExpression(), !11)
  %match.res40 = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res40, align 8, !dbg !10
  %tag41 = and i64 %r.nat, 255, !dbg !10
  %tag.val = call i64 @Option.Some(), !dbg !10
  %match.cmp44 = icmp eq i64 %tag41, %tag.val, !dbg !10
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !10

tag.gep:                                          ; preds = %then15
  %subj.ptr = inttoptr i64 %v.i6419 to ptr, !dbg !8
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !8
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !8
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !8
  br label %tag.done, !dbg !8

tag.null:                                         ; preds = %then15
  %tag.mask = and i64 %v.i6419, 255, !dbg !8
  br label %tag.done, !dbg !8

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !8
  %ctor.ptr = call ptr @Type.Void(), !dbg !8
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !8
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !8
  %ctag = zext i8 %ctag.i8 to i64, !dbg !8
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !8
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !8

match.end:                                        ; preds = %match.arm23, %match.arm20, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !8
  ret void, !dbg !9

match.arm:                                        ; preds = %tag.done
  br label %match.end, !dbg !8

match.next:                                       ; preds = %tag.done
  %match.cmp21 = icmp eq i64 %tag, -1, !dbg !8
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !8

match.arm20:                                      ; preds = %match.next
  br label %match.end, !dbg !8

match.next22:                                     ; preds = %match.next
  br label %match.arm23, !dbg !8

match.arm23:                                      ; preds = %match.next22
  %self24 = load i64, ptr %self, align 8, !dbg !8
  %idx25 = load i64, ptr %idx, align 8, !dbg !8
  %xm.ptr26 = inttoptr i64 %idx25 to ptr, !dbg !8
  %fget27 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr26), !dbg !8
  %concat28 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !8
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !8
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !8
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !8
  %call32 = call i64 @Checker.error(i64 %self24, i64 %fget27, i64 %concat.i6431), !dbg !8
  store i64 %call32, ptr %match.res, align 8, !dbg !8
  br label %match.end, !dbg !8

match.end42:                                      ; preds = %match.arm104, %match.next45, %match.end72
  %match.val107 = load i64, ptr %match.res40, align 8, !dbg !12
  ret void, !dbg !12

match.arm43:                                      ; preds = %merge17
  %payload = ashr i64 %r.nat, 8, !dbg !10
  %lt = icmp slt i64 %payload, 0, !dbg !10
  %lt.i64 = zext i1 %lt to i64, !dbg !10
  %cond46 = trunc i64 %lt.i64 to i1, !dbg !10
  br i1 %cond46, label %then47, label %else48, !dbg !10

match.next45:                                     ; preds = %merge17
  %tag.val105 = call i64 @Option.None(), !dbg !12
  %match.cmp106 = icmp eq i64 %tag41, %tag.val105, !dbg !12
  br i1 %match.cmp106, label %match.arm104, label %match.end42, !dbg !12

then47:                                           ; preds = %match.arm43
  %self50 = load i64, ptr %self, align 8, !dbg !10
  %idx51 = load i64, ptr %idx, align 8, !dbg !10
  %xm.ptr52 = inttoptr i64 %idx51 to ptr, !dbg !10
  %fget53 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr52), !dbg !10
  %istr = call ptr @__vela_i64_to_string(i64 %payload), !dbg !10
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !10
  %concat54 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !10
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !10
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !10
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !10
  %call58 = call i64 @Checker.error(i64 %self50, i64 %fget53, i64 %concat.i6457), !dbg !10
  ret void, !dbg !12

else48:                                           ; preds = %match.arm43
  br label %merge49, !dbg !12

merge49:                                          ; preds = %else48
  %base_type59 = load ptr, ptr %base_type, align 8, !dbg !12
  %v.i6460 = ptrtoint ptr %base_type59 to i64, !dbg !12
  %match.res61 = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res61, align 8, !dbg !12
  %is.null62 = icmp eq i64 %v.i6460, 0, !dbg !12
  br i1 %is.null62, label %tag.null64, label %tag.gep63, !dbg !12

tag.gep63:                                        ; preds = %merge49
  %subj.ptr66 = inttoptr i64 %v.i6460 to ptr, !dbg !12
  %tag.ptr67 = getelementptr inbounds nuw %Type, ptr %subj.ptr66, i32 0, i32 0, !dbg !12
  %tag.i868 = load i8, ptr %tag.ptr67, align 1, !dbg !12
  %tag.ext69 = zext i8 %tag.i868 to i64, !dbg !12
  br label %tag.done65, !dbg !12

tag.null64:                                       ; preds = %merge49
  %tag.mask70 = and i64 %v.i6460, 255, !dbg !12
  br label %tag.done65, !dbg !12

tag.done65:                                       ; preds = %tag.null64, %tag.gep63
  %tag71 = phi i64 [ %tag.ext69, %tag.gep63 ], [ %tag.mask70, %tag.null64 ], !dbg !12
  %ctor.ptr74 = call ptr @Type.Array(), !dbg !12
  %ctag.ptr75 = getelementptr inbounds nuw %Type, ptr %ctor.ptr74, i32 0, i32 0, !dbg !12
  %ctag.i876 = load i8, ptr %ctag.ptr75, align 1, !dbg !12
  %ctag77 = zext i8 %ctag.i876 to i64, !dbg !12
  %match.cmp78 = icmp eq i64 %tag71, %ctag77, !dbg !12
  br i1 %match.cmp78, label %match.arm73, label %match.next79, !dbg !12

match.end72:                                      ; preds = %match.arm102, %merge86
  %match.val103 = load i64, ptr %match.res61, align 8, !dbg !12
  store i64 %match.val103, ptr %match.res40, align 8, !dbg !12
  br label %match.end42, !dbg !12

match.arm73:                                      ; preds = %tag.done65
  %subj.ptr2 = inttoptr i64 %v.i6460 to ptr, !dbg !12
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !12
  %payload80 = load i64, ptr %pay.ptr, align 8, !dbg !12
  %xm.ptr81 = inttoptr i64 %payload80 to ptr, !dbg !12
  %fget82 = call i64 @ArrayTypeInfo.__field_get_size(ptr %xm.ptr81), !dbg !12
  %ge = icmp sge i64 %payload, %fget82, !dbg !12
  %ge.i64 = zext i1 %ge to i64, !dbg !12
  %cond83 = trunc i64 %ge.i64 to i1, !dbg !12
  br i1 %cond83, label %then84, label %else85, !dbg !12

match.next79:                                     ; preds = %tag.done65
  br label %match.arm102, !dbg !12

then84:                                           ; preds = %match.arm73
  %self87 = load i64, ptr %self, align 8, !dbg !12
  %idx88 = load i64, ptr %idx, align 8, !dbg !12
  %xm.ptr89 = inttoptr i64 %idx88 to ptr, !dbg !12
  %fget90 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr89), !dbg !12
  %istr91 = call ptr @__vela_i64_to_string(i64 %payload), !dbg !12
  %istr.i6492 = ptrtoint ptr %istr91 to i64, !dbg !12
  %concat93 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %istr.i6492), !dbg !12
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !12
  %concat95 = call ptr @__vela_string_concat(i64 %concat.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !12
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !12
  %field = call i64 @ArrayTypeInfo.__field_get_size(i64 %payload80), !dbg !12
  %istr97 = call ptr @__vela_i64_to_string(i64 %field), !dbg !12
  %istr.i6498 = ptrtoint ptr %istr97 to i64, !dbg !12
  %concat99 = call ptr @__vela_string_concat(i64 %concat.i6496, i64 %istr.i6498), !dbg !12
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !12
  %call101 = call i64 @Checker.error(i64 %self87, i64 %fget90, i64 %concat.i64100), !dbg !12
  br label %merge86, !dbg !12

else85:                                           ; preds = %match.arm73
  br label %merge86, !dbg !12

merge86:                                          ; preds = %else85, %then84
  %ifval = phi i64 [ %call101, %then84 ], [ 0, %else85 ], !dbg !12
  store i64 %ifval, ptr %match.res61, align 8, !dbg !12
  br label %match.end72, !dbg !12

match.arm102:                                     ; preds = %match.next79
  br label %match.end72, !dbg !12

match.arm104:                                     ; preds = %match.next45
  br label %match.end42, !dbg !12
}

define i1 @Checker.is_indexable(ptr %0, ptr %1) !dbg !13 {
entry:
  %self = alloca ptr, align 8, !dbg !14
  store ptr %0, ptr %self, align 8, !dbg !14
  %t = alloca ptr, align 8, !dbg !14
  store ptr %1, ptr %t, align 8, !dbg !14
  %t1 = load ptr, ptr %t, align 8, !dbg !14
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !14
  %match.res = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res, align 8, !dbg !14
  %is.null = icmp eq i64 %v.i64, 0, !dbg !14
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !14

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !14
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !14
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !14
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !14
  br label %tag.done, !dbg !14

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !14
  br label %tag.done, !dbg !14

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !14
  %ctor.ptr = call ptr @Type.Array(), !dbg !14
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !14
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !14
  %ctag = zext i8 %ctag.i8 to i64, !dbg !14
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !14
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !14

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  %r.i148 = trunc i64 %match.val to i1, !dbg !19
  ret i1 %r.i148, !dbg !19

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !14
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !14
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !14
  ret i1 true, !dbg !20

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Slice(), !dbg !20
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !20
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !20
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !20
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !20
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !20

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr10 = getelementptr inbounds nuw %Type, ptr %subj.ptr29, i32 0, i32 1, !dbg !20
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !20
  ret i1 true, !dbg !21

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @Type.Prim(), !dbg !21
  %ctag.ptr14 = getelementptr inbounds nuw %Type, ptr %ctor.ptr13, i32 0, i32 0, !dbg !21
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !21
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !21
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !21
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !21

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !21
  %pay.ptr20 = getelementptr inbounds nuw %Type, ptr %subj.ptr219, i32 0, i32 1, !dbg !21
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !21
  %xm.ptr = inttoptr i64 %payload21 to ptr, !dbg !22
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !22
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !22
  %r.i1 = trunc i64 %streq to i1, !dbg !22
  ret i1 %r.i1, !dbg !22

match.next18:                                     ; preds = %match.next8
  %ctor.ptr23 = call ptr @Type.Ref(), !dbg !22
  %ctag.ptr24 = getelementptr inbounds nuw %Type, ptr %ctor.ptr23, i32 0, i32 0, !dbg !22
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !22
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !22
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !22
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !22

match.arm22:                                      ; preds = %match.next18
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !22
  %pay.ptr30 = getelementptr inbounds nuw %Type, ptr %subj.ptr229, i32 0, i32 1, !dbg !22
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !22
  %self32 = load i64, ptr %self, align 8, !dbg !23
  %xm.ptr33 = inttoptr i64 %payload31 to ptr, !dbg !23
  %fget34 = call i64 @RefTypeInfo.__field_get_elem(ptr %xm.ptr33), !dbg !23
  %a.ptr = inttoptr i64 %self32 to ptr, !dbg !23
  %a.ptr35 = inttoptr i64 %fget34 to ptr, !dbg !23
  %call = call i1 @Checker.is_indexable(ptr %a.ptr, ptr %a.ptr35), !dbg !23
  %p.nat = zext i1 %call to i64, !dbg !23
  %r.i136 = trunc i64 %p.nat to i1, !dbg !23
  ret i1 %r.i136, !dbg !23

match.next28:                                     ; preds = %match.next18
  %ctor.ptr38 = call ptr @Type.Void(), !dbg !23
  %ctag.ptr39 = getelementptr inbounds nuw %Type, ptr %ctor.ptr38, i32 0, i32 0, !dbg !23
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !23
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !23
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !23
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !23

match.arm37:                                      ; preds = %match.next28
  ret i1 true, !dbg !24

match.next43:                                     ; preds = %match.next28
  %match.cmp45 = icmp eq i64 %tag, -1, !dbg !24
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !24

match.arm44:                                      ; preds = %match.next43
  ret i1 true, !dbg !25

match.next46:                                     ; preds = %match.next43
  br label %match.arm47, !dbg !25

match.arm47:                                      ; preds = %match.next46
  ret i1 false, !dbg !19
}

declare i64 @Checker.error(i64, i64, i64)

declare i64 @IndexExpr.__field_get_lb_pos(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @is_integer(i64)

declare i64 @Type.Void()

define ptr @Checker.try_extract_int_literal(ptr %0, ptr %1) !dbg !26 {
entry:
  %self = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %self, align 8, !dbg !29
  %e = alloca ptr, align 8, !dbg !29
  store ptr %1, ptr %e, align 8, !dbg !29
  %e1 = load ptr, ptr %e, align 8, !dbg !29
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !29
  %match.res = alloca i64, align 8, !dbg !29
  store i64 0, ptr %match.res, align 8, !dbg !29
  %is.null = icmp eq i64 %v.i64, 0, !dbg !29
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !29

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !29
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !29
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !29
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !29
  br label %tag.done, !dbg !29

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !29
  br label %tag.done, !dbg !29

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !29
  %ctor.ptr = call ptr @Expr.IntLit(), !dbg !29
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !29
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !29
  %ctag = zext i8 %ctag.i8 to i64, !dbg !29
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !29
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !29

match.end:                                        ; preds = %match.end19
  %match.val66 = load i64, ptr %match.res, align 8, !dbg !31
  %ret.ptr67 = inttoptr i64 %match.val66 to ptr, !dbg !31
  ret ptr %ret.ptr67, !dbg !31

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !29
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !29
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !29
  %tag2 = call i64 @Option.Some(), !dbg !32
  %self3 = load i64, ptr %self, align 8, !dbg !32
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !32
  %fget = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr), !dbg !32
  %a.ptr = inttoptr i64 %self3 to ptr, !dbg !32
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !32
  %call = call i64 @Checker.parse_int_value(ptr %a.ptr, ptr %a.ptr4), !dbg !32
  %shl = shl i64 %call, 8, !dbg !32
  %enum = or i64 %shl, %tag2, !dbg !32
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @Expr.Unary(), !dbg !32
  %ctag.ptr7 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !32
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !32
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !32
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !32
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !32

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !32
  %pay.ptr13 = getelementptr inbounds nuw %Expr, ptr %subj.ptr212, i32 0, i32 1, !dbg !32
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !32
  %xm.ptr15 = inttoptr i64 %payload14 to ptr, !dbg !32
  %fget16 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr15), !dbg !32
  %match.res17 = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res17, align 8, !dbg !32
  %tag18 = and i64 %fget16, 255, !dbg !32
  %tag.val = call i64 @TokenKind.Minus(), !dbg !32
  %match.cmp21 = icmp eq i64 %tag18, %tag.val, !dbg !32
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !32

match.next11:                                     ; preds = %match.next
  br label %match.arm63, !dbg !33

match.end19:                                      ; preds = %match.end36
  %match.val62 = load i64, ptr %match.res17, align 8, !dbg !33
  store i64 %match.val62, ptr %match.res, align 8, !dbg !33
  br label %match.end, !dbg !33

match.arm20:                                      ; preds = %match.arm5
  %xm.ptr23 = inttoptr i64 %payload14 to ptr, !dbg !32
  %fget24 = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr23), !dbg !32
  %match.res25 = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res25, align 8, !dbg !32
  %is.null26 = icmp eq i64 %fget24, 0, !dbg !32
  br i1 %is.null26, label %tag.null28, label %tag.gep27, !dbg !32

match.next22:                                     ; preds = %match.arm5
  br label %match.arm59, !dbg !34

tag.gep27:                                        ; preds = %match.arm20
  %subj.ptr30 = inttoptr i64 %fget24 to ptr, !dbg !32
  %tag.ptr31 = getelementptr inbounds nuw %Expr, ptr %subj.ptr30, i32 0, i32 0, !dbg !32
  %tag.i832 = load i8, ptr %tag.ptr31, align 1, !dbg !32
  %tag.ext33 = zext i8 %tag.i832 to i64, !dbg !32
  br label %tag.done29, !dbg !32

tag.null28:                                       ; preds = %match.arm20
  %tag.mask34 = and i64 %fget24, 255, !dbg !32
  br label %tag.done29, !dbg !32

tag.done29:                                       ; preds = %tag.null28, %tag.gep27
  %tag35 = phi i64 [ %tag.ext33, %tag.gep27 ], [ %tag.mask34, %tag.null28 ], !dbg !32
  %ctor.ptr38 = call ptr @Expr.IntLit(), !dbg !32
  %ctag.ptr39 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr38, i32 0, i32 0, !dbg !32
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !32
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !32
  %match.cmp42 = icmp eq i64 %tag35, %ctag41, !dbg !32
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !32

match.end36:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res25, align 8, !dbg !34
  store i64 %match.val, ptr %match.res17, align 8, !dbg !34
  br label %match.end19, !dbg !34

match.arm37:                                      ; preds = %tag.done29
  %subj.ptr244 = inttoptr i64 %fget24 to ptr, !dbg !32
  %pay.ptr45 = getelementptr inbounds nuw %Expr, ptr %subj.ptr244, i32 0, i32 1, !dbg !32
  %payload46 = load i64, ptr %pay.ptr45, align 8, !dbg !32
  %self47 = load i64, ptr %self, align 8, !dbg !35
  %xm.ptr48 = inttoptr i64 %payload46 to ptr, !dbg !35
  %fget49 = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr48), !dbg !35
  %a.ptr50 = inttoptr i64 %self47 to ptr, !dbg !35
  %a.ptr51 = inttoptr i64 %fget49 to ptr, !dbg !35
  %call52 = call i64 @Checker.parse_int_value(ptr %a.ptr50, ptr %a.ptr51), !dbg !35
  %val = alloca i64, align 8, !dbg !35
  store i64 %call52, ptr %val, align 8, !dbg !35
    #dbg_declare(ptr %val, !28, !DIExpression(), !36)
  %tag53 = call i64 @Option.Some(), !dbg !37
  %sub = sub i64 0, %call52, !dbg !37
  %shl54 = shl i64 %sub, 8, !dbg !37
  %enum55 = or i64 %shl54, %tag53, !dbg !37
  %ret.ptr56 = inttoptr i64 %enum55 to ptr, !dbg !37
  ret ptr %ret.ptr56, !dbg !37

match.next43:                                     ; preds = %tag.done29
  br label %match.arm57, !dbg !37

match.arm57:                                      ; preds = %match.next43
  %etag = call i64 @Option.None(), !dbg !34
  %ret.ptr58 = inttoptr i64 %etag to ptr, !dbg !34
  ret ptr %ret.ptr58, !dbg !34

match.arm59:                                      ; preds = %match.next22
  %etag60 = call i64 @Option.None(), !dbg !33
  %ret.ptr61 = inttoptr i64 %etag60 to ptr, !dbg !33
  ret ptr %ret.ptr61, !dbg !33

match.arm63:                                      ; preds = %match.next11
  %etag64 = call i64 @Option.None(), !dbg !31
  %ret.ptr65 = inttoptr i64 %etag64 to ptr, !dbg !31
  ret ptr %ret.ptr65, !dbg !31
}

declare i64 @IndexExpr.__field_get_index(i64)

declare i64 @Option.Some()

declare ptr @__vela_i64_to_string(i64)

declare ptr @Type.Array(i64)

declare i64 @ArrayTypeInfo.__field_get_size(i64)

declare i64 @Option.None()

define void @Checker.check_slice_bounds(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4) !dbg !15 {
entry:
  %self = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %self, align 8, !dbg !12
  %sl = alloca ptr, align 8, !dbg !12
  store ptr %1, ptr %sl, align 8, !dbg !12
  %base_type = alloca ptr, align 8, !dbg !12
  store ptr %2, ptr %base_type, align 8, !dbg !12
  %low_type = alloca ptr, align 8, !dbg !12
  store ptr %3, ptr %low_type, align 8, !dbg !12
  %high_type = alloca ptr, align 8, !dbg !12
  store ptr %4, ptr %high_type, align 8, !dbg !12
  %self1 = load i64, ptr %self, align 8, !dbg !12
  %base_type2 = load ptr, ptr %base_type, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %base_type2 to i64, !dbg !12
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !12
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !12
  %call = call i1 @Checker.is_indexable(ptr %a.ptr, ptr %a.ptr3), !dbg !12
  %p.nat = zext i1 %call to i64, !dbg !12
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !12
  %not = zext i1 %not.cmp to i64, !dbg !12
  %cond = trunc i64 %not to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !12
  %sl5 = load i64, ptr %sl, align 8, !dbg !12
  %xm.ptr = inttoptr i64 %sl5 to ptr, !dbg !12
  %fget = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr), !dbg !12
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !12
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !12
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !12
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !12
  %call8 = call i64 @Checker.error(i64 %self4, i64 %fget, i64 %concat.i647), !dbg !12
  ret void, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %sl9 = load i64, ptr %sl, align 8, !dbg !38
  %xm.ptr10 = inttoptr i64 %sl9 to ptr, !dbg !38
  %fget11 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr10), !dbg !38
  %match.res = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res, align 8, !dbg !38
  %tag = and i64 %fget11, 255, !dbg !38
  %tag.val = call i64 @Option.Some(), !dbg !38
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !38
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !38

match.end:                                        ; preds = %match.arm42, %match.next, %merge20
  %match.val45 = load i64, ptr %match.res, align 8, !dbg !38
  %sl46 = load i64, ptr %sl, align 8, !dbg !38
  %xm.ptr47 = inttoptr i64 %sl46 to ptr, !dbg !38
  %fget48 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr47), !dbg !38
  %match.res49 = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res49, align 8, !dbg !38
  %tag50 = and i64 %fget48, 255, !dbg !38
  %tag.val53 = call i64 @Option.Some(), !dbg !38
  %match.cmp54 = icmp eq i64 %tag50, %tag.val53, !dbg !38
  br i1 %match.cmp54, label %match.arm52, label %match.next55, !dbg !38

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %fget11, 8, !dbg !38
  %low_type12 = load ptr, ptr %low_type, align 8, !dbg !38
  %v.i6413 = ptrtoint ptr %low_type12 to i64, !dbg !38
  %call14 = call i64 @is_integer(i64 %v.i6413), !dbg !38
  %not.cmp15 = icmp eq i64 %call14, 0, !dbg !38
  %not16 = zext i1 %not.cmp15 to i64, !dbg !38
  %cond17 = trunc i64 %not16 to i1, !dbg !38
  br i1 %cond17, label %then18, label %else19, !dbg !38

match.next:                                       ; preds = %merge
  %tag.val43 = call i64 @Option.None(), !dbg !38
  %match.cmp44 = icmp eq i64 %tag, %tag.val43, !dbg !38
  br i1 %match.cmp44, label %match.arm42, label %match.end, !dbg !38

then18:                                           ; preds = %match.arm
  %low_type21 = load ptr, ptr %low_type, align 8, !dbg !38
  %v.i6422 = ptrtoint ptr %low_type21 to i64, !dbg !38
  %match.res23 = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res23, align 8, !dbg !38
  %is.null = icmp eq i64 %v.i6422, 0, !dbg !38
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !38

else19:                                           ; preds = %match.arm
  br label %merge20, !dbg !38

merge20:                                          ; preds = %else19, %match.end25
  %ifval = phi i64 [ %match.val, %match.end25 ], [ 0, %else19 ], !dbg !38
  store i64 %ifval, ptr %match.res, align 8, !dbg !38
  br label %match.end, !dbg !38

tag.gep:                                          ; preds = %then18
  %subj.ptr = inttoptr i64 %v.i6422 to ptr, !dbg !38
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !38
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !38
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !38
  br label %tag.done, !dbg !38

tag.null:                                         ; preds = %then18
  %tag.mask = and i64 %v.i6422, 255, !dbg !38
  br label %tag.done, !dbg !38

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag24 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !38
  %ctor.ptr = call ptr @Type.Void(), !dbg !38
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !38
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !38
  %ctag = zext i8 %ctag.i8 to i64, !dbg !38
  %match.cmp27 = icmp eq i64 %tag24, %ctag, !dbg !38
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !38

match.end25:                                      ; preds = %match.arm32, %match.arm29, %match.arm26
  %match.val = load i64, ptr %match.res23, align 8, !dbg !38
  br label %merge20, !dbg !38

match.arm26:                                      ; preds = %tag.done
  br label %match.end25, !dbg !38

match.next28:                                     ; preds = %tag.done
  %match.cmp30 = icmp eq i64 %tag24, -1, !dbg !38
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !38

match.arm29:                                      ; preds = %match.next28
  br label %match.end25, !dbg !38

match.next31:                                     ; preds = %match.next28
  br label %match.arm32, !dbg !38

match.arm32:                                      ; preds = %match.next31
  %self33 = load i64, ptr %self, align 8, !dbg !38
  %sl34 = load i64, ptr %sl, align 8, !dbg !38
  %xm.ptr35 = inttoptr i64 %sl34 to ptr, !dbg !38
  %fget36 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr35), !dbg !38
  %concat37 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !38
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !38
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !38
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !38
  %call41 = call i64 @Checker.error(i64 %self33, i64 %fget36, i64 %concat.i6440), !dbg !38
  store i64 %call41, ptr %match.res23, align 8, !dbg !38
  br label %match.end25, !dbg !38

match.arm42:                                      ; preds = %match.next
  br label %match.end, !dbg !38

match.end51:                                      ; preds = %match.arm102, %match.next55, %merge65
  %match.val105 = load i64, ptr %match.res49, align 8, !dbg !38
  %low_val = alloca i64, align 8, !dbg !39
  %etag = call i64 @Option.None(), !dbg !39
  store i64 %etag, ptr %low_val, align 8, !dbg !39
    #dbg_declare(ptr %low_val, !17, !DIExpression(), !40)
  %high_val = alloca i64, align 8, !dbg !41
  %etag106 = call i64 @Option.None(), !dbg !41
  store i64 %etag106, ptr %high_val, align 8, !dbg !41
    #dbg_declare(ptr %high_val, !18, !DIExpression(), !42)
  %sl107 = load i64, ptr %sl, align 8, !dbg !41
  %xm.ptr108 = inttoptr i64 %sl107 to ptr, !dbg !41
  %fget109 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr108), !dbg !41
  %match.res110 = alloca i64, align 8, !dbg !41
  store i64 0, ptr %match.res110, align 8, !dbg !41
  %tag111 = and i64 %fget109, 255, !dbg !41
  %tag.val114 = call i64 @Option.Some(), !dbg !41
  %match.cmp115 = icmp eq i64 %tag111, %tag.val114, !dbg !41
  br i1 %match.cmp115, label %match.arm113, label %match.next116, !dbg !41

match.arm52:                                      ; preds = %match.end
  %payload56 = ashr i64 %fget48, 8, !dbg !38
  %high_type57 = load ptr, ptr %high_type, align 8, !dbg !38
  %v.i6458 = ptrtoint ptr %high_type57 to i64, !dbg !38
  %call59 = call i64 @is_integer(i64 %v.i6458), !dbg !38
  %not.cmp60 = icmp eq i64 %call59, 0, !dbg !38
  %not61 = zext i1 %not.cmp60 to i64, !dbg !38
  %cond62 = trunc i64 %not61 to i1, !dbg !38
  br i1 %cond62, label %then63, label %else64, !dbg !38

match.next55:                                     ; preds = %match.end
  %tag.val103 = call i64 @Option.None(), !dbg !38
  %match.cmp104 = icmp eq i64 %tag50, %tag.val103, !dbg !38
  br i1 %match.cmp104, label %match.arm102, label %match.end51, !dbg !38

then63:                                           ; preds = %match.arm52
  %high_type66 = load ptr, ptr %high_type, align 8, !dbg !38
  %v.i6467 = ptrtoint ptr %high_type66 to i64, !dbg !38
  %match.res68 = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res68, align 8, !dbg !38
  %is.null69 = icmp eq i64 %v.i6467, 0, !dbg !38
  br i1 %is.null69, label %tag.null71, label %tag.gep70, !dbg !38

else64:                                           ; preds = %match.arm52
  br label %merge65, !dbg !38

merge65:                                          ; preds = %else64, %match.end79
  %ifval101 = phi i64 [ %match.val100, %match.end79 ], [ 0, %else64 ], !dbg !38
  store i64 %ifval101, ptr %match.res49, align 8, !dbg !38
  br label %match.end51, !dbg !38

tag.gep70:                                        ; preds = %then63
  %subj.ptr73 = inttoptr i64 %v.i6467 to ptr, !dbg !38
  %tag.ptr74 = getelementptr inbounds nuw %Type, ptr %subj.ptr73, i32 0, i32 0, !dbg !38
  %tag.i875 = load i8, ptr %tag.ptr74, align 1, !dbg !38
  %tag.ext76 = zext i8 %tag.i875 to i64, !dbg !38
  br label %tag.done72, !dbg !38

tag.null71:                                       ; preds = %then63
  %tag.mask77 = and i64 %v.i6467, 255, !dbg !38
  br label %tag.done72, !dbg !38

tag.done72:                                       ; preds = %tag.null71, %tag.gep70
  %tag78 = phi i64 [ %tag.ext76, %tag.gep70 ], [ %tag.mask77, %tag.null71 ], !dbg !38
  %ctor.ptr81 = call ptr @Type.Void(), !dbg !38
  %ctag.ptr82 = getelementptr inbounds nuw %Type, ptr %ctor.ptr81, i32 0, i32 0, !dbg !38
  %ctag.i883 = load i8, ptr %ctag.ptr82, align 1, !dbg !38
  %ctag84 = zext i8 %ctag.i883 to i64, !dbg !38
  %match.cmp85 = icmp eq i64 %tag78, %ctag84, !dbg !38
  br i1 %match.cmp85, label %match.arm80, label %match.next86, !dbg !38

match.end79:                                      ; preds = %match.arm90, %match.arm87, %match.arm80
  %match.val100 = load i64, ptr %match.res68, align 8, !dbg !38
  br label %merge65, !dbg !38

match.arm80:                                      ; preds = %tag.done72
  br label %match.end79, !dbg !38

match.next86:                                     ; preds = %tag.done72
  %match.cmp88 = icmp eq i64 %tag78, -1, !dbg !38
  br i1 %match.cmp88, label %match.arm87, label %match.next89, !dbg !38

match.arm87:                                      ; preds = %match.next86
  br label %match.end79, !dbg !38

match.next89:                                     ; preds = %match.next86
  br label %match.arm90, !dbg !38

match.arm90:                                      ; preds = %match.next89
  %self91 = load i64, ptr %self, align 8, !dbg !38
  %sl92 = load i64, ptr %sl, align 8, !dbg !38
  %xm.ptr93 = inttoptr i64 %sl92 to ptr, !dbg !38
  %fget94 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr93), !dbg !38
  %concat95 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !38
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !38
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6496, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !38
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !38
  %call99 = call i64 @Checker.error(i64 %self91, i64 %fget94, i64 %concat.i6498), !dbg !38
  store i64 %call99, ptr %match.res68, align 8, !dbg !38
  br label %match.end79, !dbg !38

match.arm102:                                     ; preds = %match.next55
  br label %match.end51, !dbg !38

match.end112:                                     ; preds = %match.arm147, %match.next116, %match.end125
  %match.val150 = load i64, ptr %match.res110, align 8, !dbg !43
  %sl151 = load i64, ptr %sl, align 8, !dbg !43
  %xm.ptr152 = inttoptr i64 %sl151 to ptr, !dbg !43
  %fget153 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr152), !dbg !43
  %match.res154 = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res154, align 8, !dbg !43
  %tag155 = and i64 %fget153, 255, !dbg !43
  %tag.val158 = call i64 @Option.Some(), !dbg !43
  %match.cmp159 = icmp eq i64 %tag155, %tag.val158, !dbg !43
  br i1 %match.cmp159, label %match.arm157, label %match.next160, !dbg !43

match.arm113:                                     ; preds = %match.end51
  %payload117 = ashr i64 %fget109, 8, !dbg !41
  %self118 = load i64, ptr %self, align 8, !dbg !43
  %a.ptr119 = inttoptr i64 %self118 to ptr, !dbg !43
  %a.ptr120 = inttoptr i64 %payload117 to ptr, !dbg !43
  %call121 = call ptr @Checker.try_extract_int_literal(ptr %a.ptr119, ptr %a.ptr120), !dbg !43
  %r.nat = ptrtoint ptr %call121 to i64, !dbg !43
  store i64 %r.nat, ptr %low_val, align 8, !dbg !43
  %low_val122 = load i64, ptr %low_val, align 8, !dbg !43
  %match.res123 = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res123, align 8, !dbg !43
  %tag124 = and i64 %low_val122, 255, !dbg !43
  %tag.val127 = call i64 @Option.Some(), !dbg !43
  %match.cmp128 = icmp eq i64 %tag124, %tag.val127, !dbg !43
  br i1 %match.cmp128, label %match.arm126, label %match.next129, !dbg !43

match.next116:                                    ; preds = %match.end51
  %tag.val148 = call i64 @Option.None(), !dbg !43
  %match.cmp149 = icmp eq i64 %tag111, %tag.val148, !dbg !43
  br i1 %match.cmp149, label %match.arm147, label %match.end112, !dbg !43

match.end125:                                     ; preds = %match.arm143, %match.next129, %merge134
  %match.val146 = load i64, ptr %match.res123, align 8, !dbg !43
  store i64 %match.val146, ptr %match.res110, align 8, !dbg !43
  br label %match.end112, !dbg !43

match.arm126:                                     ; preds = %match.arm113
  %payload130 = ashr i64 %low_val122, 8, !dbg !43
  %lt = icmp slt i64 %payload130, 0, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond131 = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond131, label %then132, label %else133, !dbg !43

match.next129:                                    ; preds = %match.arm113
  %tag.val144 = call i64 @Option.None(), !dbg !43
  %match.cmp145 = icmp eq i64 %tag124, %tag.val144, !dbg !43
  br i1 %match.cmp145, label %match.arm143, label %match.end125, !dbg !43

then132:                                          ; preds = %match.arm126
  %self135 = load i64, ptr %self, align 8, !dbg !43
  %sl136 = load i64, ptr %sl, align 8, !dbg !43
  %xm.ptr137 = inttoptr i64 %sl136 to ptr, !dbg !43
  %fget138 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr137), !dbg !43
  %istr = call ptr @__vela_i64_to_string(i64 %payload130), !dbg !43
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !43
  %concat139 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !43
  %concat.i64140 = ptrtoint ptr %concat139 to i64, !dbg !43
  %call141 = call i64 @Checker.error(i64 %self135, i64 %fget138, i64 %concat.i64140), !dbg !43
  br label %merge134, !dbg !43

else133:                                          ; preds = %match.arm126
  br label %merge134, !dbg !43

merge134:                                         ; preds = %else133, %then132
  %ifval142 = phi i64 [ %call141, %then132 ], [ 0, %else133 ], !dbg !43
  store i64 %ifval142, ptr %match.res123, align 8, !dbg !43
  br label %match.end125, !dbg !43

match.arm143:                                     ; preds = %match.next129
  br label %match.end125, !dbg !43

match.arm147:                                     ; preds = %match.next116
  br label %match.end112, !dbg !43

match.end156:                                     ; preds = %match.arm196, %match.next160, %match.end170
  %match.val199 = load i64, ptr %match.res154, align 8, !dbg !14
  %low_val200 = load i64, ptr %low_val, align 8, !dbg !14
  %match.res201 = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res201, align 8, !dbg !14
  %tag202 = and i64 %low_val200, 255, !dbg !14
  %tag.val205 = call i64 @Option.Some(), !dbg !14
  %match.cmp206 = icmp eq i64 %tag202, %tag.val205, !dbg !14
  br i1 %match.cmp206, label %match.arm204, label %match.next207, !dbg !14

match.arm157:                                     ; preds = %match.end112
  %payload161 = ashr i64 %fget153, 8, !dbg !43
  %self162 = load i64, ptr %self, align 8, !dbg !14
  %a.ptr163 = inttoptr i64 %self162 to ptr, !dbg !14
  %a.ptr164 = inttoptr i64 %payload161 to ptr, !dbg !14
  %call165 = call ptr @Checker.try_extract_int_literal(ptr %a.ptr163, ptr %a.ptr164), !dbg !14
  %r.nat166 = ptrtoint ptr %call165 to i64, !dbg !14
  store i64 %r.nat166, ptr %high_val, align 8, !dbg !14
  %high_val167 = load i64, ptr %high_val, align 8, !dbg !14
  %match.res168 = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res168, align 8, !dbg !14
  %tag169 = and i64 %high_val167, 255, !dbg !14
  %tag.val172 = call i64 @Option.Some(), !dbg !14
  %match.cmp173 = icmp eq i64 %tag169, %tag.val172, !dbg !14
  br i1 %match.cmp173, label %match.arm171, label %match.next174, !dbg !14

match.next160:                                    ; preds = %match.end112
  %tag.val197 = call i64 @Option.None(), !dbg !14
  %match.cmp198 = icmp eq i64 %tag155, %tag.val197, !dbg !14
  br i1 %match.cmp198, label %match.arm196, label %match.end156, !dbg !14

match.end170:                                     ; preds = %match.arm192, %match.next174, %merge181
  %match.val195 = load i64, ptr %match.res168, align 8, !dbg !14
  store i64 %match.val195, ptr %match.res154, align 8, !dbg !14
  br label %match.end156, !dbg !14

match.arm171:                                     ; preds = %match.arm157
  %payload175 = ashr i64 %high_val167, 8, !dbg !14
  %lt176 = icmp slt i64 %payload175, 0, !dbg !14
  %lt.i64177 = zext i1 %lt176 to i64, !dbg !14
  %cond178 = trunc i64 %lt.i64177 to i1, !dbg !14
  br i1 %cond178, label %then179, label %else180, !dbg !14

match.next174:                                    ; preds = %match.arm157
  %tag.val193 = call i64 @Option.None(), !dbg !14
  %match.cmp194 = icmp eq i64 %tag169, %tag.val193, !dbg !14
  br i1 %match.cmp194, label %match.arm192, label %match.end170, !dbg !14

then179:                                          ; preds = %match.arm171
  %self182 = load i64, ptr %self, align 8, !dbg !14
  %sl183 = load i64, ptr %sl, align 8, !dbg !14
  %xm.ptr184 = inttoptr i64 %sl183 to ptr, !dbg !14
  %fget185 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr184), !dbg !14
  %istr186 = call ptr @__vela_i64_to_string(i64 %payload175), !dbg !14
  %istr.i64187 = ptrtoint ptr %istr186 to i64, !dbg !14
  %concat188 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %istr.i64187), !dbg !14
  %concat.i64189 = ptrtoint ptr %concat188 to i64, !dbg !14
  %call190 = call i64 @Checker.error(i64 %self182, i64 %fget185, i64 %concat.i64189), !dbg !14
  br label %merge181, !dbg !14

else180:                                          ; preds = %match.arm171
  br label %merge181, !dbg !14

merge181:                                         ; preds = %else180, %then179
  %ifval191 = phi i64 [ %call190, %then179 ], [ 0, %else180 ], !dbg !14
  store i64 %ifval191, ptr %match.res168, align 8, !dbg !14
  br label %match.end170, !dbg !14

match.arm192:                                     ; preds = %match.next174
  br label %match.end170, !dbg !14

match.arm196:                                     ; preds = %match.next160
  br label %match.end156, !dbg !14

match.end203:                                     ; preds = %match.arm242, %match.next207, %match.end212
  %match.val245 = load i64, ptr %match.res201, align 8, !dbg !14
  %high_val246 = load i64, ptr %high_val, align 8, !dbg !14
  %match.res247 = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res247, align 8, !dbg !14
  %tag248 = and i64 %high_val246, 255, !dbg !14
  %tag.val251 = call i64 @Option.Some(), !dbg !14
  %match.cmp252 = icmp eq i64 %tag248, %tag.val251, !dbg !14
  br i1 %match.cmp252, label %match.arm250, label %match.next253, !dbg !14

match.arm204:                                     ; preds = %match.end156
  %payload208 = ashr i64 %low_val200, 8, !dbg !14
  %high_val209 = load i64, ptr %high_val, align 8, !dbg !14
  %match.res210 = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res210, align 8, !dbg !14
  %tag211 = and i64 %high_val209, 255, !dbg !14
  %tag.val214 = call i64 @Option.Some(), !dbg !14
  %match.cmp215 = icmp eq i64 %tag211, %tag.val214, !dbg !14
  br i1 %match.cmp215, label %match.arm213, label %match.next216, !dbg !14

match.next207:                                    ; preds = %match.end156
  %tag.val243 = call i64 @Option.None(), !dbg !14
  %match.cmp244 = icmp eq i64 %tag202, %tag.val243, !dbg !14
  br i1 %match.cmp244, label %match.arm242, label %match.end203, !dbg !14

match.end212:                                     ; preds = %match.arm238, %match.next216, %merge221
  %match.val241 = load i64, ptr %match.res210, align 8, !dbg !14
  store i64 %match.val241, ptr %match.res201, align 8, !dbg !14
  br label %match.end203, !dbg !14

match.arm213:                                     ; preds = %match.arm204
  %payload217 = ashr i64 %high_val209, 8, !dbg !14
  %gt = icmp sgt i64 %payload208, %payload217, !dbg !14
  %gt.i64 = zext i1 %gt to i64, !dbg !14
  %cond218 = trunc i64 %gt.i64 to i1, !dbg !14
  br i1 %cond218, label %then219, label %else220, !dbg !14

match.next216:                                    ; preds = %match.arm204
  %tag.val239 = call i64 @Option.None(), !dbg !14
  %match.cmp240 = icmp eq i64 %tag211, %tag.val239, !dbg !14
  br i1 %match.cmp240, label %match.arm238, label %match.end212, !dbg !14

then219:                                          ; preds = %match.arm213
  %self222 = load i64, ptr %self, align 8, !dbg !14
  %sl223 = load i64, ptr %sl, align 8, !dbg !14
  %xm.ptr224 = inttoptr i64 %sl223 to ptr, !dbg !14
  %fget225 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr224), !dbg !14
  %istr226 = call ptr @__vela_i64_to_string(i64 %payload208), !dbg !14
  %istr.i64227 = ptrtoint ptr %istr226 to i64, !dbg !14
  %concat228 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %istr.i64227), !dbg !14
  %concat.i64229 = ptrtoint ptr %concat228 to i64, !dbg !14
  %concat230 = call ptr @__vela_string_concat(i64 %concat.i64229, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !14
  %concat.i64231 = ptrtoint ptr %concat230 to i64, !dbg !14
  %istr232 = call ptr @__vela_i64_to_string(i64 %payload217), !dbg !14
  %istr.i64233 = ptrtoint ptr %istr232 to i64, !dbg !14
  %concat234 = call ptr @__vela_string_concat(i64 %concat.i64231, i64 %istr.i64233), !dbg !14
  %concat.i64235 = ptrtoint ptr %concat234 to i64, !dbg !14
  %call236 = call i64 @Checker.error(i64 %self222, i64 %fget225, i64 %concat.i64235), !dbg !14
  br label %merge221, !dbg !14

else220:                                          ; preds = %match.arm213
  br label %merge221, !dbg !14

merge221:                                         ; preds = %else220, %then219
  %ifval237 = phi i64 [ %call236, %then219 ], [ 0, %else220 ], !dbg !14
  store i64 %ifval237, ptr %match.res210, align 8, !dbg !14
  br label %match.end212, !dbg !14

match.arm238:                                     ; preds = %match.next216
  br label %match.end212, !dbg !14

match.arm242:                                     ; preds = %match.next207
  br label %match.end203, !dbg !14

match.end249:                                     ; preds = %match.arm303, %match.next253, %match.end268
  %match.val306 = load i64, ptr %match.res247, align 8, !dbg !14
  ret void, !dbg !14

match.arm250:                                     ; preds = %match.end203
  %payload254 = ashr i64 %high_val246, 8, !dbg !14
  %base_type255 = load ptr, ptr %base_type, align 8, !dbg !14
  %v.i64256 = ptrtoint ptr %base_type255 to i64, !dbg !14
  %match.res257 = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res257, align 8, !dbg !14
  %is.null258 = icmp eq i64 %v.i64256, 0, !dbg !14
  br i1 %is.null258, label %tag.null260, label %tag.gep259, !dbg !14

match.next253:                                    ; preds = %match.end203
  %tag.val304 = call i64 @Option.None(), !dbg !14
  %match.cmp305 = icmp eq i64 %tag248, %tag.val304, !dbg !14
  br i1 %match.cmp305, label %match.arm303, label %match.end249, !dbg !14

tag.gep259:                                       ; preds = %match.arm250
  %subj.ptr262 = inttoptr i64 %v.i64256 to ptr, !dbg !14
  %tag.ptr263 = getelementptr inbounds nuw %Type, ptr %subj.ptr262, i32 0, i32 0, !dbg !14
  %tag.i8264 = load i8, ptr %tag.ptr263, align 1, !dbg !14
  %tag.ext265 = zext i8 %tag.i8264 to i64, !dbg !14
  br label %tag.done261, !dbg !14

tag.null260:                                      ; preds = %match.arm250
  %tag.mask266 = and i64 %v.i64256, 255, !dbg !14
  br label %tag.done261, !dbg !14

tag.done261:                                      ; preds = %tag.null260, %tag.gep259
  %tag267 = phi i64 [ %tag.ext265, %tag.gep259 ], [ %tag.mask266, %tag.null260 ], !dbg !14
  %ctor.ptr270 = call ptr @Type.Array(), !dbg !14
  %ctag.ptr271 = getelementptr inbounds nuw %Type, ptr %ctor.ptr270, i32 0, i32 0, !dbg !14
  %ctag.i8272 = load i8, ptr %ctag.ptr271, align 1, !dbg !14
  %ctag273 = zext i8 %ctag.i8272 to i64, !dbg !14
  %match.cmp274 = icmp eq i64 %tag267, %ctag273, !dbg !14
  br i1 %match.cmp274, label %match.arm269, label %match.next275, !dbg !14

match.end268:                                     ; preds = %match.arm301, %merge284
  %match.val302 = load i64, ptr %match.res257, align 8, !dbg !14
  store i64 %match.val302, ptr %match.res247, align 8, !dbg !14
  br label %match.end249, !dbg !14

match.arm269:                                     ; preds = %tag.done261
  %subj.ptr2 = inttoptr i64 %v.i64256 to ptr, !dbg !14
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !14
  %payload276 = load i64, ptr %pay.ptr, align 8, !dbg !14
  %xm.ptr277 = inttoptr i64 %payload276 to ptr, !dbg !14
  %fget278 = call i64 @ArrayTypeInfo.__field_get_size(ptr %xm.ptr277), !dbg !14
  %gt279 = icmp sgt i64 %payload254, %fget278, !dbg !14
  %gt.i64280 = zext i1 %gt279 to i64, !dbg !14
  %cond281 = trunc i64 %gt.i64280 to i1, !dbg !14
  br i1 %cond281, label %then282, label %else283, !dbg !14

match.next275:                                    ; preds = %tag.done261
  br label %match.arm301, !dbg !14

then282:                                          ; preds = %match.arm269
  %self285 = load i64, ptr %self, align 8, !dbg !14
  %sl286 = load i64, ptr %sl, align 8, !dbg !14
  %xm.ptr287 = inttoptr i64 %sl286 to ptr, !dbg !14
  %fget288 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr287), !dbg !14
  %istr289 = call ptr @__vela_i64_to_string(i64 %payload254), !dbg !14
  %istr.i64290 = ptrtoint ptr %istr289 to i64, !dbg !14
  %concat291 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %istr.i64290), !dbg !14
  %concat.i64292 = ptrtoint ptr %concat291 to i64, !dbg !14
  %concat293 = call ptr @__vela_string_concat(i64 %concat.i64292, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !14
  %concat.i64294 = ptrtoint ptr %concat293 to i64, !dbg !14
  %field = call i64 @ArrayTypeInfo.__field_get_size(i64 %payload276), !dbg !14
  %istr295 = call ptr @__vela_i64_to_string(i64 %field), !dbg !14
  %istr.i64296 = ptrtoint ptr %istr295 to i64, !dbg !14
  %concat297 = call ptr @__vela_string_concat(i64 %concat.i64294, i64 %istr.i64296), !dbg !14
  %concat.i64298 = ptrtoint ptr %concat297 to i64, !dbg !14
  %call299 = call i64 @Checker.error(i64 %self285, i64 %fget288, i64 %concat.i64298), !dbg !14
  br label %merge284, !dbg !14

else283:                                          ; preds = %match.arm269
  br label %merge284, !dbg !14

merge284:                                         ; preds = %else283, %then282
  %ifval300 = phi i64 [ %call299, %then282 ], [ 0, %else283 ], !dbg !14
  store i64 %ifval300, ptr %match.res257, align 8, !dbg !14
  br label %match.end268, !dbg !14

match.arm301:                                     ; preds = %match.next275
  br label %match.end268, !dbg !14

match.arm303:                                     ; preds = %match.next253
  br label %match.end249, !dbg !14
}

declare i64 @SliceExpr.__field_get_lb_pos(i64)

declare i64 @SliceExpr.__field_get_low(i64)

declare i64 @SliceExpr.__field_get_high(i64)

declare ptr @Type.Slice(i64)

declare ptr @Type.Prim(i64)

declare i64 @PrimType.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

declare ptr @Type.Ref(i64)

declare i64 @RefTypeInfo.__field_get_elem(i64)

define ptr @Checker.element_type(ptr %0, ptr %1) !dbg !30 {
entry:
  %self = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %self, align 8, !dbg !19
  %t = alloca ptr, align 8, !dbg !19
  store ptr %1, ptr %t, align 8, !dbg !19
  %t1 = load ptr, ptr %t, align 8, !dbg !19
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !19
  %match.res = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res, align 8, !dbg !19
  %is.null = icmp eq i64 %v.i64, 0, !dbg !19
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !19

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !19
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !19
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !19
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !19
  br label %tag.done, !dbg !19

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !19
  br label %tag.done, !dbg !19

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !19
  %ctor.ptr = call ptr @Type.Array(), !dbg !19
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !19
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !19
  %ctag = zext i8 %ctag.i8 to i64, !dbg !19
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !19
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !19

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !29
  %ret.ptr49 = inttoptr i64 %match.val to ptr, !dbg !29
  ret ptr %ret.ptr49, !dbg !29

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !19
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !19
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !19
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !44
  %fget = call i64 @ArrayTypeInfo.__field_get_elem(ptr %xm.ptr), !dbg !44
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !44
  ret ptr %ret.ptr, !dbg !44

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Slice(), !dbg !44
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !44
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !44
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !44
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !44
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !44

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !44
  %pay.ptr10 = getelementptr inbounds nuw %Type, ptr %subj.ptr29, i32 0, i32 1, !dbg !44
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !44
  %xm.ptr12 = inttoptr i64 %payload11 to ptr, !dbg !45
  %fget13 = call i64 @SliceTypeInfo.__field_get_elem(ptr %xm.ptr12), !dbg !45
  %ret.ptr14 = inttoptr i64 %fget13 to ptr, !dbg !45
  ret ptr %ret.ptr14, !dbg !45

match.next8:                                      ; preds = %match.next
  %ctor.ptr16 = call ptr @Type.Prim(), !dbg !45
  %ctag.ptr17 = getelementptr inbounds nuw %Type, ptr %ctor.ptr16, i32 0, i32 0, !dbg !45
  %ctag.i818 = load i8, ptr %ctag.ptr17, align 1, !dbg !45
  %ctag19 = zext i8 %ctag.i818 to i64, !dbg !45
  %match.cmp20 = icmp eq i64 %tag, %ctag19, !dbg !45
  br i1 %match.cmp20, label %match.arm15, label %match.next21, !dbg !45

match.arm15:                                      ; preds = %match.next8
  %subj.ptr222 = inttoptr i64 %v.i64 to ptr, !dbg !45
  %pay.ptr23 = getelementptr inbounds nuw %Type, ptr %subj.ptr222, i32 0, i32 1, !dbg !45
  %payload24 = load i64, ptr %pay.ptr23, align 8, !dbg !45
  %xm.ptr25 = inttoptr i64 %payload24 to ptr, !dbg !45
  %fget26 = call i64 @PrimType.__field_get_name(ptr %xm.ptr25), !dbg !45
  %streq = call i64 @str_eq(i64 %fget26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !45
  %cond = trunc i64 %streq to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

match.next21:                                     ; preds = %match.next8
  %ctor.ptr31 = call ptr @Type.Ref(), !dbg !46
  %ctag.ptr32 = getelementptr inbounds nuw %Type, ptr %ctor.ptr31, i32 0, i32 0, !dbg !46
  %ctag.i833 = load i8, ptr %ctag.ptr32, align 1, !dbg !46
  %ctag34 = zext i8 %ctag.i833 to i64, !dbg !46
  %match.cmp35 = icmp eq i64 %tag, %ctag34, !dbg !46
  br i1 %match.cmp35, label %match.arm30, label %match.next36, !dbg !46

then:                                             ; preds = %match.arm15
  %call = call i64 @mk_byte(), !dbg !47
  %ret.ptr27 = inttoptr i64 %call to ptr, !dbg !47
  ret ptr %ret.ptr27, !dbg !47

else:                                             ; preds = %match.arm15
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %call28 = call i64 @mk_void(), !dbg !46
  %ret.ptr29 = inttoptr i64 %call28 to ptr, !dbg !46
  ret ptr %ret.ptr29, !dbg !46

match.arm30:                                      ; preds = %match.next21
  %subj.ptr237 = inttoptr i64 %v.i64 to ptr, !dbg !46
  %pay.ptr38 = getelementptr inbounds nuw %Type, ptr %subj.ptr237, i32 0, i32 1, !dbg !46
  %payload39 = load i64, ptr %pay.ptr38, align 8, !dbg !46
  %self40 = load i64, ptr %self, align 8, !dbg !48
  %xm.ptr41 = inttoptr i64 %payload39 to ptr, !dbg !48
  %fget42 = call i64 @RefTypeInfo.__field_get_elem(ptr %xm.ptr41), !dbg !48
  %a.ptr = inttoptr i64 %self40 to ptr, !dbg !48
  %a.ptr43 = inttoptr i64 %fget42 to ptr, !dbg !48
  %call44 = call ptr @Checker.element_type(ptr %a.ptr, ptr %a.ptr43), !dbg !48
  %r.nat = ptrtoint ptr %call44 to i64, !dbg !48
  %ret.ptr45 = inttoptr i64 %r.nat to ptr, !dbg !48
  ret ptr %ret.ptr45, !dbg !48

match.next36:                                     ; preds = %match.next21
  br label %match.arm46, !dbg !48

match.arm46:                                      ; preds = %match.next36
  %call47 = call i64 @mk_void(), !dbg !29
  %ret.ptr48 = inttoptr i64 %call47 to ptr, !dbg !29
  ret ptr %ret.ptr48, !dbg !29
}

declare i64 @ArrayTypeInfo.__field_get_elem(i64)

declare i64 @SliceTypeInfo.__field_get_elem(i64)

declare i64 @mk_byte()

declare i64 @mk_void()

declare ptr @Expr.IntLit(i64)

define i64 @Checker.parse_int_value(ptr %0, ptr %1) !dbg !49 {
entry:
  %self = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %self, align 8, !dbg !31
  %s = alloca ptr, align 8, !dbg !31
  store ptr %1, ptr %s, align 8, !dbg !31
  %s1 = load ptr, ptr %s, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !55
  %call = call i64 @len(i64 %v.i64), !dbg !55
  %len = alloca i64, align 8, !dbg !55
  store i64 %call, ptr %len, align 8, !dbg !55
    #dbg_declare(ptr %len, !51, !DIExpression(), !56)
  %eq = icmp eq i64 %call, 0, !dbg !55
  %eq.i64 = zext i1 %eq to i64, !dbg !55
  %cond = trunc i64 %eq.i64 to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  ret i64 0, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  %ge = icmp sge i64 %call, 2, !dbg !57
  %ge.i64 = zext i1 %ge to i64, !dbg !57
  %cond2 = trunc i64 %ge.i64 to i1, !dbg !57
  br i1 %cond2, label %then3, label %else4, !dbg !57

then3:                                            ; preds = %merge
  %s6 = load ptr, ptr %s, align 8, !dbg !57
  %v.i647 = ptrtoint ptr %s6 to i64, !dbg !57
  %chr = call i64 @byte_at(i64 %v.i647, i64 0), !dbg !57
  %eq8 = icmp eq i64 %chr, 48, !dbg !57
  %eq.i649 = zext i1 %eq8 to i64, !dbg !57
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !57
  br i1 %cond10, label %then11, label %else12, !dbg !57

else4:                                            ; preds = %merge
  br label %merge5, !dbg !58

merge5:                                           ; preds = %else4, %merge13
  %ifval48 = phi i64 [ %ifval, %merge13 ], [ 0, %else4 ], !dbg !58
  %result = alloca i64, align 8, !dbg !59
  store i64 0, ptr %result, align 8, !dbg !59
    #dbg_declare(ptr %result, !53, !DIExpression(), !60)
  %i = alloca i64, align 8, !dbg !61
  store i64 0, ptr %i, align 8, !dbg !61
  br label %for.cond, !dbg !61

then11:                                           ; preds = %then3
  %s14 = load ptr, ptr %s, align 8, !dbg !62
  %v.i6415 = ptrtoint ptr %s14 to i64, !dbg !62
  %chr16 = call i64 @byte_at(i64 %v.i6415, i64 1), !dbg !62
  %second = alloca i64, align 8, !dbg !62
  store i64 %chr16, ptr %second, align 8, !dbg !62
    #dbg_declare(ptr %second, !52, !DIExpression(), !63)
  %eq17 = icmp eq i64 %chr16, 120, !dbg !62
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !62
  %or.l = trunc i64 %eq.i6418 to i1, !dbg !62
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !62

else12:                                           ; preds = %then3
  br label %merge13, !dbg !58

merge13:                                          ; preds = %else12, %merge41
  %ifval = phi i64 [ 0, %merge41 ], [ 0, %else12 ], !dbg !58
  br label %merge5, !dbg !58

or.rhs:                                           ; preds = %then11
  %eq19 = icmp eq i64 %chr16, 88, !dbg !62
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !62
  br label %or.merge, !dbg !62

or.merge:                                         ; preds = %or.rhs, %then11
  %or = phi i64 [ 1, %then11 ], [ %eq.i6420, %or.rhs ], !dbg !62
  %cond21 = trunc i64 %or to i1, !dbg !62
  br i1 %cond21, label %then22, label %else23, !dbg !62

then22:                                           ; preds = %or.merge
  %self25 = load i64, ptr %self, align 8, !dbg !64
  %s26 = load ptr, ptr %s, align 8, !dbg !64
  %v.i6427 = ptrtoint ptr %s26 to i64, !dbg !64
  %a.ptr = inttoptr i64 %self25 to ptr, !dbg !64
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !64
  %call29 = call i64 @Checker.parse_hex_value(ptr %a.ptr, ptr %a.ptr28, i64 2), !dbg !64
  ret i64 %call29, !dbg !64

else23:                                           ; preds = %or.merge
  br label %merge24, !dbg !64

merge24:                                          ; preds = %else23
  %eq30 = icmp eq i64 %chr16, 98, !dbg !64
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !64
  %or.l32 = trunc i64 %eq.i6431 to i1, !dbg !64
  br i1 %or.l32, label %or.merge34, label %or.rhs33, !dbg !64

or.rhs33:                                         ; preds = %merge24
  %eq35 = icmp eq i64 %chr16, 66, !dbg !64
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !64
  br label %or.merge34, !dbg !64

or.merge34:                                       ; preds = %or.rhs33, %merge24
  %or37 = phi i64 [ 1, %merge24 ], [ %eq.i6436, %or.rhs33 ], !dbg !64
  %cond38 = trunc i64 %or37 to i1, !dbg !64
  br i1 %cond38, label %then39, label %else40, !dbg !64

then39:                                           ; preds = %or.merge34
  %self42 = load i64, ptr %self, align 8, !dbg !58
  %s43 = load ptr, ptr %s, align 8, !dbg !58
  %v.i6444 = ptrtoint ptr %s43 to i64, !dbg !58
  %a.ptr45 = inttoptr i64 %self42 to ptr, !dbg !58
  %a.ptr46 = inttoptr i64 %v.i6444 to ptr, !dbg !58
  %call47 = call i64 @Checker.parse_binary_value(ptr %a.ptr45, ptr %a.ptr46, i64 2), !dbg !58
  ret i64 %call47, !dbg !58

else40:                                           ; preds = %or.merge34
  br label %merge41, !dbg !58

merge41:                                          ; preds = %else40
  br label %merge13, !dbg !58

for.cond:                                         ; preds = %for.inc, %merge5
  %i49 = load i64, ptr %i, align 8, !dbg !61
  %cmp = icmp slt i64 %i49, %call, !dbg !61
  br i1 %cmp, label %for.body, label %for.end, !dbg !61

for.body:                                         ; preds = %for.cond
  %s50 = load ptr, ptr %s, align 8, !dbg !65
  %v.i6451 = ptrtoint ptr %s50 to i64, !dbg !65
  %i52 = load i64, ptr %i, align 8, !dbg !65
  %chr53 = call i64 @byte_at(i64 %v.i6451, i64 %i52), !dbg !65
  %c = alloca i64, align 8, !dbg !65
  store i64 %chr53, ptr %c, align 8, !dbg !65
    #dbg_declare(ptr %c, !54, !DIExpression(), !66)
  %eq54 = icmp eq i64 %chr53, 95, !dbg !65
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !65
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !65
  br i1 %cond56, label %then57, label %else58, !dbg !65

for.inc:                                          ; preds = %merge59
  %i.cur = load i64, ptr %i, align 8, !dbg !67
  %i.next = add i64 %i.cur, 1, !dbg !67
  store i64 %i.next, ptr %i, align 8, !dbg !67
  br label %for.cond, !dbg !67

for.end:                                          ; preds = %for.cond
  %result74 = load i64, ptr %result, align 8, !dbg !68
  ret i64 %result74, !dbg !68

then57:                                           ; preds = %for.body
  br label %merge59, !dbg !65

else58:                                           ; preds = %for.body
  %ge60 = icmp sge i64 %chr53, 48, !dbg !65
  %ge.i6461 = zext i1 %ge60 to i64, !dbg !65
  %cond62 = trunc i64 %ge.i6461 to i1, !dbg !65
  br i1 %cond62, label %then63, label %else64, !dbg !65

merge59:                                          ; preds = %merge65, %then57
  %ifval73 = phi i64 [ 0, %then57 ], [ %ifval72, %merge65 ], !dbg !67
  br label %for.inc, !dbg !67

then63:                                           ; preds = %else58
  %le = icmp sle i64 %chr53, 57, !dbg !65
  %le.i64 = zext i1 %le to i64, !dbg !65
  %cond66 = trunc i64 %le.i64 to i1, !dbg !65
  br i1 %cond66, label %then67, label %else68, !dbg !65

else64:                                           ; preds = %else58
  br label %merge65, !dbg !67

merge65:                                          ; preds = %else64, %merge69
  %ifval72 = phi i64 [ %ifval71, %merge69 ], [ 0, %else64 ], !dbg !67
  br label %merge59, !dbg !67

then67:                                           ; preds = %then63
  %result70 = load i64, ptr %result, align 8, !dbg !67
  %mul = mul i64 %result70, 10, !dbg !67
  %sub = sub i64 %chr53, 48, !dbg !67
  %add = add i64 %mul, %sub, !dbg !67
  store i64 %add, ptr %result, align 8, !dbg !67
  br label %merge69, !dbg !67

else68:                                           ; preds = %then63
  br label %merge69, !dbg !67

merge69:                                          ; preds = %else68, %then67
  %ifval71 = phi i64 [ %add, %then67 ], [ 0, %else68 ], !dbg !67
  br label %merge65, !dbg !67
}

declare i64 @IntLitExpr.__field_get_value(i64)

declare ptr @Expr.Unary(i64)

declare i64 @UnaryExpr.__field_get_op(i64)

declare i64 @TokenKind.Minus()

declare i64 @UnaryExpr.__field_get_x(i64)

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define i64 @Checker.parse_hex_value(ptr %0, ptr %1, i64 %2) !dbg !69 {
entry:
  %self = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %self, align 8, !dbg !68
  %s = alloca ptr, align 8, !dbg !68
  store ptr %1, ptr %s, align 8, !dbg !68
  %start = alloca i64, align 8, !dbg !68
  store i64 %2, ptr %start, align 8, !dbg !68
  %result = alloca i64, align 8, !dbg !73
  store i64 0, ptr %result, align 8, !dbg !73
    #dbg_declare(ptr %result, !71, !DIExpression(), !74)
  %start1 = load i64, ptr %start, align 8, !dbg !75
  %s2 = load ptr, ptr %s, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !75
  %call = call i64 @len(i64 %v.i64), !dbg !75
  %i = alloca i64, align 8, !dbg !75
  store i64 %start1, ptr %i, align 8, !dbg !75
  br label %for.cond, !dbg !75

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !75
  %cmp = icmp slt i64 %i3, %call, !dbg !75
  br i1 %cmp, label %for.body, label %for.end, !dbg !75

for.body:                                         ; preds = %for.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !76
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !76
  %i6 = load i64, ptr %i, align 8, !dbg !76
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !76
  %c = alloca i64, align 8, !dbg !76
  store i64 %chr, ptr %c, align 8, !dbg !76
    #dbg_declare(ptr %c, !72, !DIExpression(), !77)
  %eq = icmp eq i64 %chr, 95, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  %cond = trunc i64 %eq.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !78
  %i.next = add i64 %i.cur, 1, !dbg !78
  store i64 %i.next, ptr %i, align 8, !dbg !78
  br label %for.cond, !dbg !78

for.end:                                          ; preds = %for.cond
  %result49 = load i64, ptr %result, align 8, !dbg !79
  ret i64 %result49, !dbg !79

then:                                             ; preds = %for.body
  br label %merge, !dbg !76

else:                                             ; preds = %for.body
  %ge = icmp sge i64 %chr, 48, !dbg !76
  %ge.i64 = zext i1 %ge to i64, !dbg !76
  %and.l = trunc i64 %ge.i64 to i1, !dbg !76
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !76

merge:                                            ; preds = %merge42, %then
  %ifval48 = phi i64 [ 0, %then ], [ %ifval47, %merge42 ], !dbg !78
  br label %for.inc, !dbg !78

and.rhs:                                          ; preds = %else
  %le = icmp sle i64 %chr, 57, !dbg !76
  %le.i64 = zext i1 %le to i64, !dbg !76
  %and.r = trunc i64 %le.i64 to i1, !dbg !76
  br label %and.merge, !dbg !76

and.merge:                                        ; preds = %and.rhs, %else
  %and = phi i64 [ 0, %else ], [ %le.i64, %and.rhs ], !dbg !76
  %cond7 = trunc i64 %and to i1, !dbg !76
  br i1 %cond7, label %then8, label %else9, !dbg !76

then8:                                            ; preds = %and.merge
  %result11 = load i64, ptr %result, align 8, !dbg !80
  %mul = mul i64 %result11, 16, !dbg !80
  %sub = sub i64 %chr, 48, !dbg !80
  %add = add i64 %mul, %sub, !dbg !80
  store i64 %add, ptr %result, align 8, !dbg !80
  br label %merge10, !dbg !80

else9:                                            ; preds = %and.merge
  br label %merge10, !dbg !80

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %add, %then8 ], [ 0, %else9 ], !dbg !80
  %ge12 = icmp sge i64 %chr, 97, !dbg !80
  %ge.i6413 = zext i1 %ge12 to i64, !dbg !80
  %and.l14 = trunc i64 %ge.i6413 to i1, !dbg !80
  br i1 %and.l14, label %and.rhs15, label %and.merge16, !dbg !80

and.rhs15:                                        ; preds = %merge10
  %le17 = icmp sle i64 %chr, 102, !dbg !80
  %le.i6418 = zext i1 %le17 to i64, !dbg !80
  %and.r19 = trunc i64 %le.i6418 to i1, !dbg !80
  br label %and.merge16, !dbg !80

and.merge16:                                      ; preds = %and.rhs15, %merge10
  %and20 = phi i64 [ 0, %merge10 ], [ %le.i6418, %and.rhs15 ], !dbg !80
  %cond21 = trunc i64 %and20 to i1, !dbg !80
  br i1 %cond21, label %then22, label %else23, !dbg !80

then22:                                           ; preds = %and.merge16
  %result25 = load i64, ptr %result, align 8, !dbg !81
  %mul26 = mul i64 %result25, 16, !dbg !81
  %sub27 = sub i64 %chr, 87, !dbg !81
  %add28 = add i64 %mul26, %sub27, !dbg !81
  store i64 %add28, ptr %result, align 8, !dbg !81
  br label %merge24, !dbg !81

else23:                                           ; preds = %and.merge16
  br label %merge24, !dbg !81

merge24:                                          ; preds = %else23, %then22
  %ifval29 = phi i64 [ %add28, %then22 ], [ 0, %else23 ], !dbg !81
  %ge30 = icmp sge i64 %chr, 65, !dbg !81
  %ge.i6431 = zext i1 %ge30 to i64, !dbg !81
  %and.l32 = trunc i64 %ge.i6431 to i1, !dbg !81
  br i1 %and.l32, label %and.rhs33, label %and.merge34, !dbg !81

and.rhs33:                                        ; preds = %merge24
  %le35 = icmp sle i64 %chr, 70, !dbg !81
  %le.i6436 = zext i1 %le35 to i64, !dbg !81
  %and.r37 = trunc i64 %le.i6436 to i1, !dbg !81
  br label %and.merge34, !dbg !81

and.merge34:                                      ; preds = %and.rhs33, %merge24
  %and38 = phi i64 [ 0, %merge24 ], [ %le.i6436, %and.rhs33 ], !dbg !81
  %cond39 = trunc i64 %and38 to i1, !dbg !81
  br i1 %cond39, label %then40, label %else41, !dbg !81

then40:                                           ; preds = %and.merge34
  %result43 = load i64, ptr %result, align 8, !dbg !78
  %mul44 = mul i64 %result43, 16, !dbg !78
  %sub45 = sub i64 %chr, 55, !dbg !78
  %add46 = add i64 %mul44, %sub45, !dbg !78
  store i64 %add46, ptr %result, align 8, !dbg !78
  br label %merge42, !dbg !78

else41:                                           ; preds = %and.merge34
  br label %merge42, !dbg !78

merge42:                                          ; preds = %else41, %then40
  %ifval47 = phi i64 [ %add46, %then40 ], [ 0, %else41 ], !dbg !78
  br label %merge, !dbg !78
}

define i64 @Checker.parse_binary_value(ptr %0, ptr %1, i64 %2) !dbg !82 {
entry:
  %self = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %self, align 8, !dbg !79
  %s = alloca ptr, align 8, !dbg !79
  store ptr %1, ptr %s, align 8, !dbg !79
  %start = alloca i64, align 8, !dbg !79
  store i64 %2, ptr %start, align 8, !dbg !79
  %result = alloca i64, align 8, !dbg !86
  store i64 0, ptr %result, align 8, !dbg !86
    #dbg_declare(ptr %result, !84, !DIExpression(), !87)
  %start1 = load i64, ptr %start, align 8, !dbg !88
  %s2 = load ptr, ptr %s, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !88
  %call = call i64 @len(i64 %v.i64), !dbg !88
  %i = alloca i64, align 8, !dbg !88
  store i64 %start1, ptr %i, align 8, !dbg !88
  br label %for.cond, !dbg !88

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !88
  %cmp = icmp slt i64 %i3, %call, !dbg !88
  br i1 %cmp, label %for.body, label %for.end, !dbg !88

for.body:                                         ; preds = %for.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !89
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !89
  %i6 = load i64, ptr %i, align 8, !dbg !89
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !89
  %c = alloca i64, align 8, !dbg !89
  store i64 %chr, ptr %c, align 8, !dbg !89
    #dbg_declare(ptr %c, !85, !DIExpression(), !90)
  %eq = icmp eq i64 %chr, 95, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !91
  %i.next = add i64 %i.cur, 1, !dbg !91
  store i64 %i.next, ptr %i, align 8, !dbg !91
  br label %for.cond, !dbg !91

for.end:                                          ; preds = %for.cond
  %result24 = load i64, ptr %result, align 8, !dbg !92
  ret i64 %result24, !dbg !92

then:                                             ; preds = %for.body
  br label %merge, !dbg !89

else:                                             ; preds = %for.body
  %eq7 = icmp eq i64 %chr, 48, !dbg !89
  %eq.i648 = zext i1 %eq7 to i64, !dbg !89
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !89
  br i1 %cond9, label %then10, label %else11, !dbg !89

merge:                                            ; preds = %merge19, %then
  %ifval23 = phi i64 [ 0, %then ], [ %ifval22, %merge19 ], !dbg !91
  br label %for.inc, !dbg !91

then10:                                           ; preds = %else
  %result13 = load i64, ptr %result, align 8, !dbg !93
  %mul = mul i64 %result13, 2, !dbg !93
  store i64 %mul, ptr %result, align 8, !dbg !93
  br label %merge12, !dbg !93

else11:                                           ; preds = %else
  br label %merge12, !dbg !93

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %mul, %then10 ], [ 0, %else11 ], !dbg !93
  %eq14 = icmp eq i64 %chr, 49, !dbg !93
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !93
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !93
  br i1 %cond16, label %then17, label %else18, !dbg !93

then17:                                           ; preds = %merge12
  %result20 = load i64, ptr %result, align 8, !dbg !91
  %mul21 = mul i64 %result20, 2, !dbg !91
  %add = add i64 %mul21, 1, !dbg !91
  store i64 %add, ptr %result, align 8, !dbg !91
  br label %merge19, !dbg !91

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !91

merge19:                                          ; preds = %else18, %then17
  %ifval22 = phi i64 [ %add, %then17 ], [ 0, %else18 ], !dbg !91
  br label %merge, !dbg !91
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/bounds.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.check_index_bounds", linkageName: "Checker.check_index_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "index_val", scope: !2, file: !1, line: 39, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 24, column: 13, scope: !2)
!9 = !DILocation(line: 35, column: 13, scope: !2)
!10 = !DILocation(line: 39, column: 9, scope: !2)
!11 = !DILocation(line: 39, scope: !2)
!12 = !DILocation(line: 44, column: 21, scope: !2)
!13 = distinct !DISubprogram(name: "Checker.is_indexable", linkageName: "Checker.is_indexable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 123, column: 26, scope: !15)
!15 = distinct !DISubprogram(name: "Checker.check_slice_bounds", linkageName: "Checker.check_slice_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17, !18}
!17 = !DILocalVariable(name: "low_val", scope: !15, file: !1, line: 103, type: !7)
!18 = !DILocalVariable(name: "high_val", scope: !15, file: !1, line: 104, type: !7)
!19 = !DILocation(line: 180, column: 20, scope: !13)
!20 = !DILocation(line: 170, column: 32, scope: !13)
!21 = !DILocation(line: 171, column: 32, scope: !13)
!22 = !DILocation(line: 173, column: 17, scope: !13)
!23 = !DILocation(line: 176, column: 17, scope: !13)
!24 = !DILocation(line: 178, column: 28, scope: !13)
!25 = !DILocation(line: 179, column: 29, scope: !13)
!26 = distinct !DISubprogram(name: "Checker.try_extract_int_literal", linkageName: "Checker.try_extract_int_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "val", scope: !26, file: !1, line: 220, type: !7)
!29 = !DILocation(line: 203, column: 17, scope: !30)
!30 = distinct !DISubprogram(name: "Checker.element_type", linkageName: "Checker.element_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 229, column: 20, scope: !26)
!32 = !DILocation(line: 213, column: 17, scope: !26)
!33 = !DILocation(line: 226, column: 28, scope: !26)
!34 = !DILocation(line: 223, column: 36, scope: !26)
!35 = !DILocation(line: 220, column: 33, scope: !26)
!36 = !DILocation(line: 220, scope: !26)
!37 = !DILocation(line: 221, column: 33, scope: !26)
!38 = !DILocation(line: 68, column: 13, scope: !15)
!39 = !DILocation(line: 103, column: 9, scope: !15)
!40 = !DILocation(line: 103, scope: !15)
!41 = !DILocation(line: 104, column: 9, scope: !15)
!42 = !DILocation(line: 104, scope: !15)
!43 = !DILocation(line: 108, column: 25, scope: !15)
!44 = !DILocation(line: 188, column: 17, scope: !30)
!45 = !DILocation(line: 191, column: 17, scope: !30)
!46 = !DILocation(line: 197, column: 17, scope: !30)
!47 = !DILocation(line: 195, column: 21, scope: !30)
!48 = !DILocation(line: 200, column: 17, scope: !30)
!49 = distinct !DISubprogram(name: "Checker.parse_int_value", linkageName: "Checker.parse_int_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54}
!51 = !DILocalVariable(name: "len", scope: !49, file: !1, line: 238, type: !7)
!52 = !DILocalVariable(name: "second", scope: !49, file: !1, line: 246, type: !7)
!53 = !DILocalVariable(name: "result", scope: !49, file: !1, line: 257, type: !7)
!54 = !DILocalVariable(name: "c", scope: !49, file: !1, line: 259, type: !7)
!55 = !DILocation(line: 238, column: 9, scope: !49)
!56 = !DILocation(line: 238, scope: !49)
!57 = !DILocation(line: 240, column: 13, scope: !49)
!58 = !DILocation(line: 253, column: 21, scope: !49)
!59 = !DILocation(line: 257, column: 9, scope: !49)
!60 = !DILocation(line: 257, scope: !49)
!61 = !DILocation(line: 258, column: 9, scope: !49)
!62 = !DILocation(line: 246, column: 17, scope: !49)
!63 = !DILocation(line: 246, scope: !49)
!64 = !DILocation(line: 249, column: 21, scope: !49)
!65 = !DILocation(line: 259, column: 13, scope: !49)
!66 = !DILocation(line: 259, scope: !49)
!67 = !DILocation(line: 265, column: 32, scope: !49)
!68 = !DILocation(line: 270, column: 9, scope: !49)
!69 = distinct !DISubprogram(name: "Checker.parse_hex_value", linkageName: "Checker.parse_hex_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72}
!71 = !DILocalVariable(name: "result", scope: !69, file: !1, line: 274, type: !7)
!72 = !DILocalVariable(name: "c", scope: !69, file: !1, line: 276, type: !7)
!73 = !DILocation(line: 274, column: 9, scope: !69)
!74 = !DILocation(line: 274, scope: !69)
!75 = !DILocation(line: 275, column: 9, scope: !69)
!76 = !DILocation(line: 276, column: 13, scope: !69)
!77 = !DILocation(line: 276, scope: !69)
!78 = !DILocation(line: 287, column: 28, scope: !69)
!79 = !DILocation(line: 291, column: 9, scope: !69)
!80 = !DILocation(line: 281, column: 28, scope: !69)
!81 = !DILocation(line: 284, column: 28, scope: !69)
!82 = distinct !DISubprogram(name: "Checker.parse_binary_value", linkageName: "Checker.parse_binary_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85}
!84 = !DILocalVariable(name: "result", scope: !82, file: !1, line: 295, type: !7)
!85 = !DILocalVariable(name: "c", scope: !82, file: !1, line: 297, type: !7)
!86 = !DILocation(line: 295, column: 9, scope: !82)
!87 = !DILocation(line: 295, scope: !82)
!88 = !DILocation(line: 296, column: 9, scope: !82)
!89 = !DILocation(line: 297, column: 13, scope: !82)
!90 = !DILocation(line: 297, scope: !82)
!91 = !DILocation(line: 305, column: 28, scope: !82)
!92 = !DILocation(line: 309, column: 9, scope: !82)
!93 = !DILocation(line: 302, column: 28, scope: !82)
