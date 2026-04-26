; ModuleID = 'bootstrap/stage2/src/mir/gen_kill.vl'
source_filename = "bootstrap/stage2/src/mir/gen_kill.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%MirInstr = type { i8, i64 }
%MirRVal = type { i8, i64 }
%MirProj = type { i8, i64 }
%MirOp = type { i8, i64 }
%MirTermKind = type { i8, i64 }

define internal i64 @gk_bit(i64 %0) !dbg !2 {
entry:
  %pos = alloca i64, align 8
  store i64 %0, ptr %pos, align 8
  %one = alloca i64, align 8, !dbg !8
  store i64 1, ptr %one, align 8, !dbg !8
    #dbg_declare(ptr %one, !6, !DIExpression(), !9)
  %pos1 = load i64, ptr %pos, align 8, !dbg !10
  %shl = shl i64 1, %pos1, !dbg !10
  ret i64 %shl, !dbg !10
}

define internal i64 @gk_add_bit(i64 %0, i64 %1) !dbg !11 {
entry:
  %set = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %set, align 8, !dbg !10
  %pos = alloca i64, align 8, !dbg !10
  store i64 %1, ptr %pos, align 8, !dbg !10
  %pos1 = load i64, ptr %pos, align 8, !dbg !10
  %ge = icmp sge i64 %pos1, 64, !dbg !10
  %ge.i64 = zext i1 %ge to i64, !dbg !10
  %cond = trunc i64 %ge.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %set2 = load i64, ptr %set, align 8, !dbg !12
  ret i64 %set2, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !13
  %pos4 = load i64, ptr %pos, align 8, !dbg !13
  %call = call i64 @gk_bit(i64 %pos4), !dbg !13
  %or = or i64 %set3, %call, !dbg !13
  ret i64 %or, !dbg !13
}

define i64 @flat_stmt_reads(i64 %0, i64 %1) !dbg !14 {
entry:
  %stmt = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %stmt, align 8, !dbg !13
  %n = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %n, align 8, !dbg !13
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !13
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !13
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !13
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %is.null = icmp eq i64 %fget, 0, !dbg !13
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !13

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !13
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !13
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !13
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !13
  br label %tag.done, !dbg !13

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !13
  br label %tag.done, !dbg !13

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !13
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !13
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !13
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !13
  %ctag = zext i8 %ctag.i8 to i64, !dbg !13
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next48
  %match.val = load i64, ptr %match.res, align 8, !dbg !18
  ret i64 %match.val, !dbg !18

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !13
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !13
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !13
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !19
  %fget3 = call i64 @AssignMirInstr.__field_get_value(ptr %xm.ptr2), !dbg !19
  %n4 = load i64, ptr %n, align 8, !dbg !19
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !19
  %call = call i64 @flat_rval_reads(ptr %a.ptr, i64 %n4), !dbg !19
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !19
  %fget6 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr5), !dbg !19
  %n7 = load i64, ptr %n, align 8, !dbg !19
  %a.ptr8 = inttoptr i64 %fget6 to ptr, !dbg !19
  %call9 = call i64 @flat_proj_reads(ptr %a.ptr8, i64 %n7), !dbg !19
  %or = or i64 %call, %call9, !dbg !19
  ret i64 %or, !dbg !19

match.next:                                       ; preds = %tag.done
  %ctor.ptr11 = call ptr @MirInstr.Call(), !dbg !19
  %ctag.ptr12 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr11, i32 0, i32 0, !dbg !19
  %ctag.i813 = load i8, ptr %ctag.ptr12, align 1, !dbg !19
  %ctag14 = zext i8 %ctag.i813 to i64, !dbg !19
  %match.cmp15 = icmp eq i64 %tag, %ctag14, !dbg !19
  br i1 %match.cmp15, label %match.arm10, label %match.next16, !dbg !19

match.arm10:                                      ; preds = %match.next
  %subj.ptr217 = inttoptr i64 %fget to ptr, !dbg !19
  %pay.ptr18 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr217, i32 0, i32 1, !dbg !19
  %payload19 = load i64, ptr %pay.ptr18, align 8, !dbg !19
  %result = alloca i64, align 8, !dbg !20
  store i64 0, ptr %result, align 8, !dbg !20
    #dbg_declare(ptr %result, !16, !DIExpression(), !21)
  %xm.ptr20 = inttoptr i64 %payload19 to ptr, !dbg !22
  %fget21 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr20), !dbg !22
  %call22 = call i64 @List.len(i64 %fget21), !dbg !22
  %i = alloca i64, align 8, !dbg !22
  store i64 0, ptr %i, align 8, !dbg !22
  br label %for.cond, !dbg !22

match.next16:                                     ; preds = %match.next
  %ctor.ptr43 = call ptr @MirInstr.Drop(), !dbg !23
  %ctag.ptr44 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr43, i32 0, i32 0, !dbg !23
  %ctag.i845 = load i8, ptr %ctag.ptr44, align 1, !dbg !23
  %ctag46 = zext i8 %ctag.i845 to i64, !dbg !23
  %match.cmp47 = icmp eq i64 %tag, %ctag46, !dbg !23
  br i1 %match.cmp47, label %match.arm42, label %match.next48, !dbg !23

for.cond:                                         ; preds = %for.inc, %match.arm10
  %i23 = load i64, ptr %i, align 8, !dbg !22
  %cmp = icmp slt i64 %i23, %call22, !dbg !22
  br i1 %cmp, label %for.body, label %for.end, !dbg !22

for.body:                                         ; preds = %for.cond
  %result24 = load i64, ptr %result, align 8, !dbg !24
  %xm.ptr25 = inttoptr i64 %payload19 to ptr, !dbg !24
  %fget26 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr25), !dbg !24
  %i27 = load i64, ptr %i, align 8, !dbg !24
  %idx = call i64 @List.__index(i64 %fget26, i64 %i27), !dbg !24
  %n28 = load i64, ptr %n, align 8, !dbg !24
  %a.ptr29 = inttoptr i64 %idx to ptr, !dbg !24
  %call30 = call i64 @flat_op_reads(ptr %a.ptr29, i64 %n28), !dbg !24
  %or31 = or i64 %result24, %call30, !dbg !24
  store i64 %or31, ptr %result, align 8, !dbg !24
  br label %for.inc, !dbg !24

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !24
  %i.next = add i64 %i.cur, 1, !dbg !24
  store i64 %i.next, ptr %i, align 8, !dbg !24
  br label %for.cond, !dbg !24

for.end:                                          ; preds = %for.cond
  %xm.ptr32 = inttoptr i64 %payload19 to ptr, !dbg !24
  %fget33 = call i64 @CallMirInstr.__field_get_has_dest(ptr %xm.ptr32), !dbg !24
  %cond = trunc i64 %fget33 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %for.end
  %result34 = load i64, ptr %result, align 8, !dbg !25
  %xm.ptr35 = inttoptr i64 %payload19 to ptr, !dbg !25
  %fget36 = call i64 @CallMirInstr.__field_get_dest(ptr %xm.ptr35), !dbg !25
  %n37 = load i64, ptr %n, align 8, !dbg !25
  %a.ptr38 = inttoptr i64 %fget36 to ptr, !dbg !25
  %call39 = call i64 @flat_proj_reads(ptr %a.ptr38, i64 %n37), !dbg !25
  %or40 = or i64 %result34, %call39, !dbg !25
  store i64 %or40, ptr %result, align 8, !dbg !25
  br label %merge, !dbg !25

else:                                             ; preds = %for.end
  br label %merge, !dbg !25

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or40, %then ], [ 0, %else ], !dbg !25
  %result41 = load i64, ptr %result, align 8, !dbg !23
  ret i64 %result41, !dbg !23

match.arm42:                                      ; preds = %match.next16
  %subj.ptr249 = inttoptr i64 %fget to ptr, !dbg !23
  %pay.ptr50 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr249, i32 0, i32 1, !dbg !23
  %payload51 = load i64, ptr %pay.ptr50, align 8, !dbg !23
  %xm.ptr52 = inttoptr i64 %payload51 to ptr, !dbg !26
  %fget53 = call i64 @DropMirInstr.__field_get_place(ptr %xm.ptr52), !dbg !26
  %n54 = load i64, ptr %n, align 8, !dbg !26
  %a.ptr55 = inttoptr i64 %fget53 to ptr, !dbg !26
  %call56 = call i64 @flat_place_reads(ptr %a.ptr55, i64 %n54), !dbg !26
  ret i64 %call56, !dbg !26

match.next48:                                     ; preds = %match.next16
  %ctor.ptr58 = call ptr @MirInstr.Phi(), !dbg !26
  %ctag.ptr59 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr58, i32 0, i32 0, !dbg !26
  %ctag.i860 = load i8, ptr %ctag.ptr59, align 1, !dbg !26
  %ctag61 = zext i8 %ctag.i860 to i64, !dbg !26
  %match.cmp62 = icmp eq i64 %tag, %ctag61, !dbg !26
  br i1 %match.cmp62, label %match.arm57, label %match.end, !dbg !26

match.arm57:                                      ; preds = %match.next48
  %subj.ptr263 = inttoptr i64 %fget to ptr, !dbg !26
  %pay.ptr64 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr263, i32 0, i32 1, !dbg !26
  %payload65 = load i64, ptr %pay.ptr64, align 8, !dbg !26
  %result66 = alloca i64, align 8, !dbg !27
  store i64 0, ptr %result66, align 8, !dbg !27
    #dbg_declare(ptr %result66, !17, !DIExpression(), !28)
  %xm.ptr67 = inttoptr i64 %payload65 to ptr, !dbg !29
  %fget68 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr67), !dbg !29
  %call69 = call i64 @List.len(i64 %fget68), !dbg !29
  %i70 = alloca i64, align 8, !dbg !29
  store i64 0, ptr %i70, align 8, !dbg !29
  br label %for.cond71, !dbg !29

for.cond71:                                       ; preds = %for.inc73, %match.arm57
  %i75 = load i64, ptr %i70, align 8, !dbg !29
  %cmp76 = icmp slt i64 %i75, %call69, !dbg !29
  br i1 %cmp76, label %for.body72, label %for.end74, !dbg !29

for.body72:                                       ; preds = %for.cond71
  %result77 = load i64, ptr %result66, align 8, !dbg !30
  %xm.ptr78 = inttoptr i64 %payload65 to ptr, !dbg !30
  %fget79 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr78), !dbg !30
  %i80 = load i64, ptr %i70, align 8, !dbg !30
  %idx81 = call i64 @List.__index(i64 %fget79, i64 %i80), !dbg !30
  %n82 = load i64, ptr %n, align 8, !dbg !30
  %a.ptr83 = inttoptr i64 %idx81 to ptr, !dbg !30
  %call84 = call i64 @flat_phi_source_reads(ptr %a.ptr83, i64 %n82), !dbg !30
  %or85 = or i64 %result77, %call84, !dbg !30
  store i64 %or85, ptr %result66, align 8, !dbg !30
  br label %for.inc73, !dbg !30

for.inc73:                                        ; preds = %for.body72
  %i.cur86 = load i64, ptr %i70, align 8, !dbg !30
  %i.next87 = add i64 %i.cur86, 1, !dbg !30
  store i64 %i.next87, ptr %i70, align 8, !dbg !30
  br label %for.cond71, !dbg !30

for.end74:                                        ; preds = %for.cond71
  %result88 = load i64, ptr %result66, align 8, !dbg !18
  ret i64 %result88, !dbg !18
}

declare i64 @MirStmt.__field_get_kind(i64)

declare ptr @MirInstr.Assign(i64)

define internal i64 @flat_rval_reads(i64 %0, i64 %1) !dbg !31 {
entry:
  %rv = alloca ptr, align 8, !dbg !34
  store i64 %0, ptr %rv, align 8, !dbg !34
  %n = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %n, align 8, !dbg !34
  %rv1 = load ptr, ptr %rv, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %rv1 to i64, !dbg !34
  %match.res = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  %is.null = icmp eq i64 %v.i64, 0, !dbg !34
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !34

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %tag.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr, i32 0, i32 0, !dbg !34
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !34
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !34
  br label %tag.done, !dbg !34

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !34
  br label %tag.done, !dbg !34

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !34
  %ctor.ptr = call ptr @MirRVal.Use(), !dbg !34
  %ctag.ptr = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr, i32 0, i32 0, !dbg !34
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !34
  %ctag = zext i8 %ctag.i8 to i64, !dbg !34
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !34
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !34

match.end:                                        ; preds = %match.next57
  %match.val = load i64, ptr %match.res, align 8, !dbg !36
  ret i64 %match.val, !dbg !36

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !34
  %pay.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2, i32 0, i32 1, !dbg !34
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !34
  %n2 = load i64, ptr %n, align 8, !dbg !37
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !37
  %call = call i64 @flat_op_reads(ptr %a.ptr, i64 %n2), !dbg !37
  ret i64 %call, !dbg !37

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @MirRVal.BinaryOp(), !dbg !37
  %ctag.ptr5 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr4, i32 0, i32 0, !dbg !37
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !37
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !37
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !37
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !37

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !37
  %pay.ptr11 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr210, i32 0, i32 1, !dbg !37
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !37
  %xm.ptr = inttoptr i64 %payload12 to ptr, !dbg !38
  %fget = call i64 @BinaryOpMirRVal.__field_get_left(ptr %xm.ptr), !dbg !38
  %n13 = load i64, ptr %n, align 8, !dbg !38
  %a.ptr14 = inttoptr i64 %fget to ptr, !dbg !38
  %call15 = call i64 @flat_op_reads(ptr %a.ptr14, i64 %n13), !dbg !38
  %xm.ptr16 = inttoptr i64 %payload12 to ptr, !dbg !38
  %fget17 = call i64 @BinaryOpMirRVal.__field_get_right(ptr %xm.ptr16), !dbg !38
  %n18 = load i64, ptr %n, align 8, !dbg !38
  %a.ptr19 = inttoptr i64 %fget17 to ptr, !dbg !38
  %call20 = call i64 @flat_op_reads(ptr %a.ptr19, i64 %n18), !dbg !38
  %or = or i64 %call15, %call20, !dbg !38
  ret i64 %or, !dbg !38

match.next9:                                      ; preds = %match.next
  %ctor.ptr22 = call ptr @MirRVal.UnaryOp(), !dbg !38
  %ctag.ptr23 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr22, i32 0, i32 0, !dbg !38
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !38
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !38
  %match.cmp26 = icmp eq i64 %tag, %ctag25, !dbg !38
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !38

match.arm21:                                      ; preds = %match.next9
  %subj.ptr228 = inttoptr i64 %v.i64 to ptr, !dbg !38
  %pay.ptr29 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr228, i32 0, i32 1, !dbg !38
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !38
  %xm.ptr31 = inttoptr i64 %payload30 to ptr, !dbg !39
  %fget32 = call i64 @UnaryOpMirRVal.__field_get_operand(ptr %xm.ptr31), !dbg !39
  %n33 = load i64, ptr %n, align 8, !dbg !39
  %a.ptr34 = inttoptr i64 %fget32 to ptr, !dbg !39
  %call35 = call i64 @flat_op_reads(ptr %a.ptr34, i64 %n33), !dbg !39
  ret i64 %call35, !dbg !39

match.next27:                                     ; preds = %match.next9
  %ctor.ptr37 = call ptr @MirRVal.Ref(), !dbg !39
  %ctag.ptr38 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr37, i32 0, i32 0, !dbg !39
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !39
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !39
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !39
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !39

match.arm36:                                      ; preds = %match.next27
  %subj.ptr243 = inttoptr i64 %v.i64 to ptr, !dbg !39
  %pay.ptr44 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr243, i32 0, i32 1, !dbg !39
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !39
  %xm.ptr46 = inttoptr i64 %payload45 to ptr, !dbg !40
  %fget47 = call i64 @RefMirRVal.__field_get_place(ptr %xm.ptr46), !dbg !40
  %n48 = load i64, ptr %n, align 8, !dbg !40
  %a.ptr49 = inttoptr i64 %fget47 to ptr, !dbg !40
  %call50 = call i64 @flat_place_reads(ptr %a.ptr49, i64 %n48), !dbg !40
  ret i64 %call50, !dbg !40

match.next42:                                     ; preds = %match.next27
  %ctor.ptr52 = call ptr @MirRVal.Aggregate(), !dbg !40
  %ctag.ptr53 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr52, i32 0, i32 0, !dbg !40
  %ctag.i854 = load i8, ptr %ctag.ptr53, align 1, !dbg !40
  %ctag55 = zext i8 %ctag.i854 to i64, !dbg !40
  %match.cmp56 = icmp eq i64 %tag, %ctag55, !dbg !40
  br i1 %match.cmp56, label %match.arm51, label %match.next57, !dbg !40

match.arm51:                                      ; preds = %match.next42
  %subj.ptr258 = inttoptr i64 %v.i64 to ptr, !dbg !40
  %pay.ptr59 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr258, i32 0, i32 1, !dbg !40
  %payload60 = load i64, ptr %pay.ptr59, align 8, !dbg !40
  %result = alloca i64, align 8, !dbg !41
  store i64 0, ptr %result, align 8, !dbg !41
    #dbg_declare(ptr %result, !33, !DIExpression(), !42)
  %xm.ptr61 = inttoptr i64 %payload60 to ptr, !dbg !43
  %fget62 = call i64 @AggregateMirRVal.__field_get_operands(ptr %xm.ptr61), !dbg !43
  %call63 = call i64 @List.len(i64 %fget62), !dbg !43
  %i = alloca i64, align 8, !dbg !43
  store i64 0, ptr %i, align 8, !dbg !43
  br label %for.cond, !dbg !43

match.next57:                                     ; preds = %match.next42
  %ctor.ptr75 = call ptr @MirRVal.Cast(), !dbg !44
  %ctag.ptr76 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr75, i32 0, i32 0, !dbg !44
  %ctag.i877 = load i8, ptr %ctag.ptr76, align 1, !dbg !44
  %ctag78 = zext i8 %ctag.i877 to i64, !dbg !44
  %match.cmp79 = icmp eq i64 %tag, %ctag78, !dbg !44
  br i1 %match.cmp79, label %match.arm74, label %match.end, !dbg !44

for.cond:                                         ; preds = %for.inc, %match.arm51
  %i64 = load i64, ptr %i, align 8, !dbg !43
  %cmp = icmp slt i64 %i64, %call63, !dbg !43
  br i1 %cmp, label %for.body, label %for.end, !dbg !43

for.body:                                         ; preds = %for.cond
  %result65 = load i64, ptr %result, align 8, !dbg !45
  %xm.ptr66 = inttoptr i64 %payload60 to ptr, !dbg !45
  %fget67 = call i64 @AggregateMirRVal.__field_get_operands(ptr %xm.ptr66), !dbg !45
  %i68 = load i64, ptr %i, align 8, !dbg !45
  %idx = call i64 @List.__index(i64 %fget67, i64 %i68), !dbg !45
  %n69 = load i64, ptr %n, align 8, !dbg !45
  %a.ptr70 = inttoptr i64 %idx to ptr, !dbg !45
  %call71 = call i64 @flat_op_reads(ptr %a.ptr70, i64 %n69), !dbg !45
  %or72 = or i64 %result65, %call71, !dbg !45
  store i64 %or72, ptr %result, align 8, !dbg !45
  br label %for.inc, !dbg !45

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !45
  %i.next = add i64 %i.cur, 1, !dbg !45
  store i64 %i.next, ptr %i, align 8, !dbg !45
  br label %for.cond, !dbg !45

for.end:                                          ; preds = %for.cond
  %result73 = load i64, ptr %result, align 8, !dbg !44
  ret i64 %result73, !dbg !44

match.arm74:                                      ; preds = %match.next57
  %subj.ptr280 = inttoptr i64 %v.i64 to ptr, !dbg !44
  %pay.ptr81 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr280, i32 0, i32 1, !dbg !44
  %payload82 = load i64, ptr %pay.ptr81, align 8, !dbg !44
  %xm.ptr83 = inttoptr i64 %payload82 to ptr, !dbg !36
  %fget84 = call i64 @CastMirRVal.__field_get_operand(ptr %xm.ptr83), !dbg !36
  %n85 = load i64, ptr %n, align 8, !dbg !36
  %a.ptr86 = inttoptr i64 %fget84 to ptr, !dbg !36
  %call87 = call i64 @flat_op_reads(ptr %a.ptr86, i64 %n85), !dbg !36
  ret i64 %call87, !dbg !36
}

declare i64 @AssignMirInstr.__field_get_value(i64)

define internal i64 @flat_proj_reads(i64 %0, i64 %1) !dbg !46 {
entry:
  %p = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %p, align 8, !dbg !49
  %n = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %n, align 8, !dbg !49
  %result = alloca i64, align 8, !dbg !51
  store i64 0, ptr %result, align 8, !dbg !51
    #dbg_declare(ptr %result, !48, !DIExpression(), !52)
  %p1 = load i64, ptr %p, align 8, !dbg !53
  %xm.ptr = inttoptr i64 %p1 to ptr, !dbg !53
  %fget = call i64 @PlaceMirOp.__field_get_projections(ptr %xm.ptr), !dbg !53
  %call = call i64 @List.len(i64 %fget), !dbg !53
  %i = alloca i64, align 8, !dbg !53
  store i64 0, ptr %i, align 8, !dbg !53
  br label %for.cond, !dbg !53

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !53
  %cmp = icmp slt i64 %i2, %call, !dbg !53
  br i1 %cmp, label %for.body, label %for.end, !dbg !53

for.body:                                         ; preds = %for.cond
  %p3 = load i64, ptr %p, align 8, !dbg !53
  %xm.ptr4 = inttoptr i64 %p3 to ptr, !dbg !53
  %fget5 = call i64 @PlaceMirOp.__field_get_projections(ptr %xm.ptr4), !dbg !53
  %i6 = load i64, ptr %i, align 8, !dbg !53
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !53
  %match.res = alloca i64, align 8, !dbg !53
  store i64 0, ptr %match.res, align 8, !dbg !53
  %is.null = icmp eq i64 %idx, 0, !dbg !53
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !53

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !54
  %i.next = add i64 %i.cur, 1, !dbg !54
  store i64 %i.next, ptr %i, align 8, !dbg !54
  br label %for.cond, !dbg !54

for.end:                                          ; preds = %for.cond
  %result27 = load i64, ptr %result, align 8, !dbg !55
  ret i64 %result27, !dbg !55

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !53
  %tag.ptr = getelementptr inbounds nuw %MirProj, ptr %subj.ptr, i32 0, i32 0, !dbg !53
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !53
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !53
  br label %tag.done, !dbg !53

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !53
  br label %tag.done, !dbg !53

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !53
  %ctor.ptr = call ptr @MirProj.Index(), !dbg !53
  %ctag.ptr = getelementptr inbounds nuw %MirProj, ptr %ctor.ptr, i32 0, i32 0, !dbg !53
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !53
  %ctag = zext i8 %ctag.i8 to i64, !dbg !53
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !53
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !53

match.end:                                        ; preds = %match.arm21, %match.next17, %match.arm11, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !54
  br label %for.inc, !dbg !54

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !53
  %pay.ptr = getelementptr inbounds nuw %MirProj, ptr %subj.ptr2, i32 0, i32 1, !dbg !53
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !53
  %result7 = load i64, ptr %result, align 8, !dbg !54
  %xm.ptr8 = inttoptr i64 %payload to ptr, !dbg !54
  %fget9 = call i64 @IndexMirProj.__field_get_index_local(ptr %xm.ptr8), !dbg !54
  %call10 = call i64 @gk_add_bit(i64 %result7, i64 %fget9), !dbg !54
  store i64 %call10, ptr %result, align 8, !dbg !54
  store i64 %call10, ptr %match.res, align 8, !dbg !54
  br label %match.end, !dbg !54

match.next:                                       ; preds = %tag.done
  %ctor.ptr12 = call ptr @MirProj.Field(), !dbg !54
  %ctag.ptr13 = getelementptr inbounds nuw %MirProj, ptr %ctor.ptr12, i32 0, i32 0, !dbg !54
  %ctag.i814 = load i8, ptr %ctag.ptr13, align 1, !dbg !54
  %ctag15 = zext i8 %ctag.i814 to i64, !dbg !54
  %match.cmp16 = icmp eq i64 %tag, %ctag15, !dbg !54
  br i1 %match.cmp16, label %match.arm11, label %match.next17, !dbg !54

match.arm11:                                      ; preds = %match.next
  %subj.ptr218 = inttoptr i64 %idx to ptr, !dbg !54
  %pay.ptr19 = getelementptr inbounds nuw %MirProj, ptr %subj.ptr218, i32 0, i32 1, !dbg !54
  %payload20 = load i64, ptr %pay.ptr19, align 8, !dbg !54
  br label %match.end, !dbg !54

match.next17:                                     ; preds = %match.next
  %ctor.ptr22 = call ptr @MirProj.Deref(), !dbg !54
  %ctag.ptr23 = getelementptr inbounds nuw %MirProj, ptr %ctor.ptr22, i32 0, i32 0, !dbg !54
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !54
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !54
  %match.cmp26 = icmp eq i64 %tag, %ctag25, !dbg !54
  br i1 %match.cmp26, label %match.arm21, label %match.end, !dbg !54

match.arm21:                                      ; preds = %match.next17
  br label %match.end, !dbg !54
}

declare i64 @AssignMirInstr.__field_get_dest(i64)

declare ptr @MirInstr.Call(i64)

declare i64 @List.len(i64)

declare i64 @CallMirInstr.__field_get_args(i64)

define internal i64 @flat_op_reads(i64 %0, i64 %1) !dbg !35 {
entry:
  %op = alloca ptr, align 8, !dbg !56
  store i64 %0, ptr %op, align 8, !dbg !56
  %n = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %n, align 8, !dbg !56
  %op1 = load ptr, ptr %op, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !56
  %match.res = alloca i64, align 8, !dbg !56
  store i64 0, ptr %match.res, align 8, !dbg !56
  %is.null = icmp eq i64 %v.i64, 0, !dbg !56
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !56

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %tag.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr, i32 0, i32 0, !dbg !56
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !56
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !56
  br label %tag.done, !dbg !56

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !56
  br label %tag.done, !dbg !56

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !56
  %ctor.ptr = call ptr @MirOp.Place(), !dbg !56
  %ctag.ptr = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr, i32 0, i32 0, !dbg !56
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !56
  %ctag = zext i8 %ctag.i8 to i64, !dbg !56
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !56
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !56

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !34
  ret i64 %match.val, !dbg !34

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !56
  %pay.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr2, i32 0, i32 1, !dbg !56
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !56
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !58
  %fget = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr), !dbg !58
  %call = call i64 @gk_add_bit(i64 0, i64 %fget), !dbg !58
  %n2 = load i64, ptr %n, align 8, !dbg !58
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !58
  %call3 = call i64 @flat_proj_reads(ptr %a.ptr, i64 %n2), !dbg !58
  %or = or i64 %call, %call3, !dbg !58
  ret i64 %or, !dbg !58

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @MirOp.Constant(), !dbg !58
  %ctag.ptr6 = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr5, i32 0, i32 0, !dbg !58
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !58
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !58
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !58
  br i1 %match.cmp9, label %match.arm4, label %match.end, !dbg !58

match.arm4:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !58
  %pay.ptr11 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr210, i32 0, i32 1, !dbg !58
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !58
  ret i64 0, !dbg !34
}

declare i64 @List.__index(i64, i64)

declare i64 @CallMirInstr.__field_get_has_dest(i64)

declare i64 @CallMirInstr.__field_get_dest(i64)

declare ptr @MirInstr.Drop(i64)

define internal i64 @flat_place_reads(i64 %0, i64 %1) !dbg !50 {
entry:
  %p = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %p, align 8, !dbg !36
  %n = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %n, align 8, !dbg !36
  %p1 = load i64, ptr %p, align 8, !dbg !49
  %xm.ptr = inttoptr i64 %p1 to ptr, !dbg !49
  %fget = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr), !dbg !49
  %call = call i64 @gk_add_bit(i64 0, i64 %fget), !dbg !49
  %p2 = load i64, ptr %p, align 8, !dbg !49
  %n3 = load i64, ptr %n, align 8, !dbg !49
  %a.ptr = inttoptr i64 %p2 to ptr, !dbg !49
  %call4 = call i64 @flat_proj_reads(ptr %a.ptr, i64 %n3), !dbg !49
  %or = or i64 %call, %call4, !dbg !49
  ret i64 %or, !dbg !49
}

declare i64 @DropMirInstr.__field_get_place(i64)

declare ptr @MirInstr.Phi(i64)

declare i64 @PhiMirInstr.__field_get_sources(i64)

define internal i64 @flat_phi_source_reads(i64 %0, i64 %1) !dbg !59 {
entry:
  %src = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %src, align 8, !dbg !60
  %n = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %n, align 8, !dbg !60
  %src1 = load i64, ptr %src, align 8, !dbg !62
  %xm.ptr = inttoptr i64 %src1 to ptr, !dbg !62
  %fget = call i64 @PhiSourceMirInstr.__field_get_operand(ptr %xm.ptr), !dbg !62
  %n2 = load i64, ptr %n, align 8, !dbg !62
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !62
  %call = call i64 @flat_op_reads(ptr %a.ptr, i64 %n2), !dbg !62
  ret i64 %call, !dbg !62
}

define i64 @flat_stmt_writes(i64 %0, i64 %1) !dbg !63 {
entry:
  %stmt = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %stmt, align 8, !dbg !18
  %n = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %n, align 8, !dbg !18
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !18
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !18
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !18
  %match.res = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res, align 8, !dbg !18
  %is.null = icmp eq i64 %fget, 0, !dbg !18
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !18

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !18
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !18
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !18
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !18
  br label %tag.done, !dbg !18

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !18
  br label %tag.done, !dbg !18

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !18
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !18
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !18
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !18
  %ctag = zext i8 %ctag.i8 to i64, !dbg !18
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !18
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !18

match.end:                                        ; preds = %match.next28
  %match.val = load i64, ptr %match.res, align 8, !dbg !64
  ret i64 %match.val, !dbg !64

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !18
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !18
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !18
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !65
  %fget3 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr2), !dbg !65
  %n4 = load i64, ptr %n, align 8, !dbg !65
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !65
  %call = call i64 @flat_place_write(ptr %a.ptr, i64 %n4), !dbg !65
  ret i64 %call, !dbg !65

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @MirInstr.Call(), !dbg !65
  %ctag.ptr7 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !65
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !65
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !65
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !65
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !65

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %fget to ptr, !dbg !65
  %pay.ptr13 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr212, i32 0, i32 1, !dbg !65
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !65
  %xm.ptr15 = inttoptr i64 %payload14 to ptr, !dbg !65
  %fget16 = call i64 @CallMirInstr.__field_get_has_dest(ptr %xm.ptr15), !dbg !65
  %cond = trunc i64 %fget16 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

match.next11:                                     ; preds = %match.next
  %ctor.ptr23 = call ptr @MirInstr.Drop(), !dbg !66
  %ctag.ptr24 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !66
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !66
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !66
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !66
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !66

then:                                             ; preds = %match.arm5
  %xm.ptr17 = inttoptr i64 %payload14 to ptr, !dbg !67
  %fget18 = call i64 @CallMirInstr.__field_get_dest(ptr %xm.ptr17), !dbg !67
  %n19 = load i64, ptr %n, align 8, !dbg !67
  %a.ptr20 = inttoptr i64 %fget18 to ptr, !dbg !67
  %call21 = call i64 @flat_place_write(ptr %a.ptr20, i64 %n19), !dbg !67
  ret i64 %call21, !dbg !67

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  ret i64 0, !dbg !66

match.arm22:                                      ; preds = %match.next11
  %subj.ptr229 = inttoptr i64 %fget to ptr, !dbg !66
  %pay.ptr30 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr229, i32 0, i32 1, !dbg !66
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !66
  ret i64 0, !dbg !68

match.next28:                                     ; preds = %match.next11
  %ctor.ptr33 = call ptr @MirInstr.Phi(), !dbg !68
  %ctag.ptr34 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr33, i32 0, i32 0, !dbg !68
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !68
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !68
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !68
  br i1 %match.cmp37, label %match.arm32, label %match.end, !dbg !68

match.arm32:                                      ; preds = %match.next28
  %subj.ptr238 = inttoptr i64 %fget to ptr, !dbg !68
  %pay.ptr39 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr238, i32 0, i32 1, !dbg !68
  %payload40 = load i64, ptr %pay.ptr39, align 8, !dbg !68
  %xm.ptr41 = inttoptr i64 %payload40 to ptr, !dbg !64
  %fget42 = call i64 @PhiMirInstr.__field_get_dest(ptr %xm.ptr41), !dbg !64
  %n43 = load i64, ptr %n, align 8, !dbg !64
  %a.ptr44 = inttoptr i64 %fget42 to ptr, !dbg !64
  %call45 = call i64 @flat_place_write(ptr %a.ptr44, i64 %n43), !dbg !64
  ret i64 %call45, !dbg !64
}

define internal i64 @flat_place_write(i64 %0, i64 %1) !dbg !61 {
entry:
  %p = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %p, align 8, !dbg !55
  %n = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %n, align 8, !dbg !55
  %p1 = load i64, ptr %p, align 8, !dbg !55
  %xm.ptr = inttoptr i64 %p1 to ptr, !dbg !55
  %fget = call i64 @PlaceMirOp.__field_get_projections(ptr %xm.ptr), !dbg !55
  %call = call i64 @List.len(i64 %fget), !dbg !55
  %eq = icmp eq i64 %call, 0, !dbg !55
  %eq.i64 = zext i1 %eq to i64, !dbg !55
  %cond = trunc i64 %eq.i64 to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  %p2 = load i64, ptr %p, align 8, !dbg !69
  %xm.ptr3 = inttoptr i64 %p2 to ptr, !dbg !69
  %fget4 = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr3), !dbg !69
  %call5 = call i64 @gk_add_bit(i64 0, i64 %fget4), !dbg !69
  ret i64 %call5, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  ret i64 0, !dbg !60
}

declare i64 @PhiMirInstr.__field_get_dest(i64)

define i64 @flat_term_reads(i64 %0, i64 %1) !dbg !57 {
entry:
  %term = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %term, align 8, !dbg !64
  %n = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %n, align 8, !dbg !64
  %term1 = load i64, ptr %term, align 8, !dbg !64
  %xm.ptr = inttoptr i64 %term1 to ptr, !dbg !64
  %fget = call i64 @MirTerminator.__field_get_kind(ptr %xm.ptr), !dbg !64
  %match.res = alloca i64, align 8, !dbg !64
  store i64 0, ptr %match.res, align 8, !dbg !64
  %is.null = icmp eq i64 %fget, 0, !dbg !64
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !64

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !64
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !64
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !64
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !64
  br label %tag.done, !dbg !64

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !64
  br label %tag.done, !dbg !64

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !64
  %ctor.ptr = call ptr @MirTermKind.Branch(), !dbg !64
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !64
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !64
  %ctag = zext i8 %ctag.i8 to i64, !dbg !64
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !64
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !64

match.end:                                        ; preds = %match.next43
  %match.val = load i64, ptr %match.res, align 8, !dbg !56
  ret i64 %match.val, !dbg !56

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !64
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !64
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !64
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !70
  %fget3 = call i64 @BranchMirTermKind.__field_get_cond(ptr %xm.ptr2), !dbg !70
  %n4 = load i64, ptr %n, align 8, !dbg !70
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !70
  %call = call i64 @flat_op_reads(ptr %a.ptr, i64 %n4), !dbg !70
  ret i64 %call, !dbg !70

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @MirTermKind.Return(), !dbg !70
  %ctag.ptr7 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr6, i32 0, i32 0, !dbg !70
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !70
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !70
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !70
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !70

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %fget to ptr, !dbg !70
  %pay.ptr13 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr212, i32 0, i32 1, !dbg !70
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !70
  %xm.ptr15 = inttoptr i64 %payload14 to ptr, !dbg !70
  %fget16 = call i64 @ReturnMirTermKind.__field_get_has_value(ptr %xm.ptr15), !dbg !70
  %cond = trunc i64 %fget16 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

match.next11:                                     ; preds = %match.next
  %ctor.ptr23 = call ptr @MirTermKind.Switch(), !dbg !71
  %ctag.ptr24 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr23, i32 0, i32 0, !dbg !71
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !71
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !71
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !71
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !71

then:                                             ; preds = %match.arm5
  %xm.ptr17 = inttoptr i64 %payload14 to ptr, !dbg !72
  %fget18 = call i64 @ReturnMirTermKind.__field_get_value(ptr %xm.ptr17), !dbg !72
  %n19 = load i64, ptr %n, align 8, !dbg !72
  %a.ptr20 = inttoptr i64 %fget18 to ptr, !dbg !72
  %call21 = call i64 @flat_op_reads(ptr %a.ptr20, i64 %n19), !dbg !72
  ret i64 %call21, !dbg !72

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !72

merge:                                            ; preds = %else
  ret i64 0, !dbg !71

match.arm22:                                      ; preds = %match.next11
  %subj.ptr229 = inttoptr i64 %fget to ptr, !dbg !71
  %pay.ptr30 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr229, i32 0, i32 1, !dbg !71
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !71
  %xm.ptr32 = inttoptr i64 %payload31 to ptr, !dbg !73
  %fget33 = call i64 @SwitchMirTermKind.__field_get_discriminant(ptr %xm.ptr32), !dbg !73
  %n34 = load i64, ptr %n, align 8, !dbg !73
  %a.ptr35 = inttoptr i64 %fget33 to ptr, !dbg !73
  %call36 = call i64 @flat_op_reads(ptr %a.ptr35, i64 %n34), !dbg !73
  ret i64 %call36, !dbg !73

match.next28:                                     ; preds = %match.next11
  %ctor.ptr38 = call ptr @MirTermKind.Goto(), !dbg !73
  %ctag.ptr39 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr38, i32 0, i32 0, !dbg !73
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !73
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !73
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !73
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !73

match.arm37:                                      ; preds = %match.next28
  %subj.ptr244 = inttoptr i64 %fget to ptr, !dbg !73
  %pay.ptr45 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr244, i32 0, i32 1, !dbg !73
  %payload46 = load i64, ptr %pay.ptr45, align 8, !dbg !73
  ret i64 0, !dbg !74

match.next43:                                     ; preds = %match.next28
  %ctor.ptr48 = call ptr @MirTermKind.Unreachable(), !dbg !74
  %ctag.ptr49 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr48, i32 0, i32 0, !dbg !74
  %ctag.i850 = load i8, ptr %ctag.ptr49, align 1, !dbg !74
  %ctag51 = zext i8 %ctag.i850 to i64, !dbg !74
  %match.cmp52 = icmp eq i64 %tag, %ctag51, !dbg !74
  br i1 %match.cmp52, label %match.arm47, label %match.end, !dbg !74

match.arm47:                                      ; preds = %match.next43
  ret i64 0, !dbg !56
}

declare i64 @MirTerminator.__field_get_kind(i64)

declare ptr @MirTermKind.Branch(i64)

declare i64 @BranchMirTermKind.__field_get_cond(i64)

declare ptr @MirTermKind.Return(i64)

declare i64 @ReturnMirTermKind.__field_get_has_value(i64)

declare i64 @ReturnMirTermKind.__field_get_value(i64)

declare ptr @MirTermKind.Switch(i64)

declare i64 @SwitchMirTermKind.__field_get_discriminant(i64)

declare ptr @MirTermKind.Goto(i64)

declare i64 @MirTermKind.Unreachable()

declare ptr @MirOp.Place(i64)

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare ptr @MirOp.Constant(i64)

declare ptr @MirRVal.Use(i64)

declare ptr @MirRVal.BinaryOp(i64)

declare i64 @BinaryOpMirRVal.__field_get_left(i64)

declare i64 @BinaryOpMirRVal.__field_get_right(i64)

declare ptr @MirRVal.UnaryOp(i64)

declare i64 @UnaryOpMirRVal.__field_get_operand(i64)

declare ptr @MirRVal.Ref(i64)

declare i64 @RefMirRVal.__field_get_place(i64)

declare ptr @MirRVal.Aggregate(i64)

declare i64 @AggregateMirRVal.__field_get_operands(i64)

declare ptr @MirRVal.Cast(i64)

declare i64 @CastMirRVal.__field_get_operand(i64)

declare i64 @PlaceMirOp.__field_get_projections(i64)

declare ptr @MirProj.Index(i64)

declare i64 @IndexMirProj.__field_get_index_local(i64)

declare ptr @MirProj.Field(i64)

declare i64 @MirProj.Deref()

declare i64 @PhiSourceMirInstr.__field_get_operand(i64)

define i64 @flat_stmt_borrow_count(i64 %0) !dbg !75 {
entry:
  %stmt = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %stmt, align 8, !dbg !62
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !62
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !62
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !62
  %match.res = alloca i64, align 8, !dbg !62
  store i64 0, ptr %match.res, align 8, !dbg !62
  %is.null = icmp eq i64 %fget, 0, !dbg !62
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !62

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !62
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !62
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !62
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !62
  br label %tag.done, !dbg !62

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !62
  br label %tag.done, !dbg !62

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !62
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !62
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !62
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !62
  %ctag = zext i8 %ctag.i8 to i64, !dbg !62
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !62
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !62

match.end:                                        ; preds = %match.next20
  %match.val = load i64, ptr %match.res, align 8, !dbg !76
  ret i64 %match.val, !dbg !76

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !62
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !62
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !62
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !77
  %fget3 = call i64 @AssignMirInstr.__field_get_value(ptr %xm.ptr2), !dbg !77
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !77
  %call = call i64 @flat_rval_borrow_count(ptr %a.ptr), !dbg !77
  ret i64 %call, !dbg !77

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @MirInstr.Call(), !dbg !77
  %ctag.ptr6 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !77
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !77
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !77
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !77
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !77

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %fget to ptr, !dbg !77
  %pay.ptr12 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr211, i32 0, i32 1, !dbg !77
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !77
  ret i64 0, !dbg !78

match.next10:                                     ; preds = %match.next
  %ctor.ptr15 = call ptr @MirInstr.Drop(), !dbg !78
  %ctag.ptr16 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !78
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !78
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !78
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !78
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !78

match.arm14:                                      ; preds = %match.next10
  %subj.ptr221 = inttoptr i64 %fget to ptr, !dbg !78
  %pay.ptr22 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr221, i32 0, i32 1, !dbg !78
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !78
  ret i64 0, !dbg !79

match.next20:                                     ; preds = %match.next10
  %ctor.ptr25 = call ptr @MirInstr.Phi(), !dbg !79
  %ctag.ptr26 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr25, i32 0, i32 0, !dbg !79
  %ctag.i827 = load i8, ptr %ctag.ptr26, align 1, !dbg !79
  %ctag28 = zext i8 %ctag.i827 to i64, !dbg !79
  %match.cmp29 = icmp eq i64 %tag, %ctag28, !dbg !79
  br i1 %match.cmp29, label %match.arm24, label %match.end, !dbg !79

match.arm24:                                      ; preds = %match.next20
  %subj.ptr230 = inttoptr i64 %fget to ptr, !dbg !79
  %pay.ptr31 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr230, i32 0, i32 1, !dbg !79
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !79
  ret i64 0, !dbg !76
}

define internal i64 @flat_rval_borrow_count(i64 %0) !dbg !80 {
entry:
  %rv = alloca ptr, align 8, !dbg !81
  store i64 %0, ptr %rv, align 8, !dbg !81
  %rv1 = load ptr, ptr %rv, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %rv1 to i64, !dbg !81
  %match.res = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res, align 8, !dbg !81
  %is.null = icmp eq i64 %v.i64, 0, !dbg !81
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !81

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %tag.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr, i32 0, i32 0, !dbg !81
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !81
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !81
  br label %tag.done, !dbg !81

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !81
  br label %tag.done, !dbg !81

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !81
  %ctor.ptr = call ptr @MirRVal.Ref(), !dbg !81
  %ctag.ptr = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr, i32 0, i32 0, !dbg !81
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !81
  %ctag = zext i8 %ctag.i8 to i64, !dbg !81
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !81
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !81

match.end:                                        ; preds = %match.next38
  %match.val = load i64, ptr %match.res, align 8, !dbg !83
  ret i64 %match.val, !dbg !83

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !81
  %pay.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2, i32 0, i32 1, !dbg !81
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !81
  ret i64 1, !dbg !84

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @MirRVal.Use(), !dbg !84
  %ctag.ptr4 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr3, i32 0, i32 0, !dbg !84
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !84
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !84
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !84
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !84

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !84
  %pay.ptr10 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr29, i32 0, i32 1, !dbg !84
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !84
  ret i64 0, !dbg !85

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @MirRVal.BinaryOp(), !dbg !85
  %ctag.ptr14 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr13, i32 0, i32 0, !dbg !85
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !85
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !85
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !85
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !85

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !85
  %pay.ptr20 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr219, i32 0, i32 1, !dbg !85
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !85
  ret i64 0, !dbg !86

match.next18:                                     ; preds = %match.next8
  %ctor.ptr23 = call ptr @MirRVal.UnaryOp(), !dbg !86
  %ctag.ptr24 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr23, i32 0, i32 0, !dbg !86
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !86
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !86
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !86
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !86

match.arm22:                                      ; preds = %match.next18
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !86
  %pay.ptr30 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr229, i32 0, i32 1, !dbg !86
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !86
  ret i64 0, !dbg !87

match.next28:                                     ; preds = %match.next18
  %ctor.ptr33 = call ptr @MirRVal.Aggregate(), !dbg !87
  %ctag.ptr34 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr33, i32 0, i32 0, !dbg !87
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !87
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !87
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !87
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !87

match.arm32:                                      ; preds = %match.next28
  %subj.ptr239 = inttoptr i64 %v.i64 to ptr, !dbg !87
  %pay.ptr40 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr239, i32 0, i32 1, !dbg !87
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !87
  ret i64 0, !dbg !88

match.next38:                                     ; preds = %match.next28
  %ctor.ptr43 = call ptr @MirRVal.Cast(), !dbg !88
  %ctag.ptr44 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr43, i32 0, i32 0, !dbg !88
  %ctag.i845 = load i8, ptr %ctag.ptr44, align 1, !dbg !88
  %ctag46 = zext i8 %ctag.i845 to i64, !dbg !88
  %match.cmp47 = icmp eq i64 %tag, %ctag46, !dbg !88
  br i1 %match.cmp47, label %match.arm42, label %match.end, !dbg !88

match.arm42:                                      ; preds = %match.next38
  %subj.ptr248 = inttoptr i64 %v.i64 to ptr, !dbg !88
  %pay.ptr49 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr248, i32 0, i32 1, !dbg !88
  %payload50 = load i64, ptr %pay.ptr49, align 8, !dbg !88
  ret i64 0, !dbg !83
}

define i64 @flat_stmt_mut_borrow_count(i64 %0) !dbg !82 {
entry:
  %stmt = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %stmt, align 8, !dbg !76
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !76
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !76
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !76
  %match.res = alloca i64, align 8, !dbg !76
  store i64 0, ptr %match.res, align 8, !dbg !76
  %is.null = icmp eq i64 %fget, 0, !dbg !76
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !76

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !76
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !76
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !76
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !76
  br label %tag.done, !dbg !76

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !76
  br label %tag.done, !dbg !76

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !76
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !76
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !76
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !76
  %ctag = zext i8 %ctag.i8 to i64, !dbg !76
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !76
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !76

match.end:                                        ; preds = %match.next20
  %match.val = load i64, ptr %match.res, align 8, !dbg !81
  ret i64 %match.val, !dbg !81

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !76
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !76
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !76
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !89
  %fget3 = call i64 @AssignMirInstr.__field_get_value(ptr %xm.ptr2), !dbg !89
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !89
  %call = call i64 @flat_rval_mut_borrow_count(ptr %a.ptr), !dbg !89
  ret i64 %call, !dbg !89

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @MirInstr.Call(), !dbg !89
  %ctag.ptr6 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !89
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !89
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !89
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !89
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !89

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %fget to ptr, !dbg !89
  %pay.ptr12 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr211, i32 0, i32 1, !dbg !89
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !89
  ret i64 0, !dbg !90

match.next10:                                     ; preds = %match.next
  %ctor.ptr15 = call ptr @MirInstr.Drop(), !dbg !90
  %ctag.ptr16 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !90
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !90
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !90
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !90
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !90

match.arm14:                                      ; preds = %match.next10
  %subj.ptr221 = inttoptr i64 %fget to ptr, !dbg !90
  %pay.ptr22 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr221, i32 0, i32 1, !dbg !90
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !90
  ret i64 0, !dbg !91

match.next20:                                     ; preds = %match.next10
  %ctor.ptr25 = call ptr @MirInstr.Phi(), !dbg !91
  %ctag.ptr26 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr25, i32 0, i32 0, !dbg !91
  %ctag.i827 = load i8, ptr %ctag.ptr26, align 1, !dbg !91
  %ctag28 = zext i8 %ctag.i827 to i64, !dbg !91
  %match.cmp29 = icmp eq i64 %tag, %ctag28, !dbg !91
  br i1 %match.cmp29, label %match.arm24, label %match.end, !dbg !91

match.arm24:                                      ; preds = %match.next20
  %subj.ptr230 = inttoptr i64 %fget to ptr, !dbg !91
  %pay.ptr31 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr230, i32 0, i32 1, !dbg !91
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !91
  ret i64 0, !dbg !81
}

define internal i64 @flat_rval_mut_borrow_count(i64 %0) !dbg !92 {
entry:
  %rv = alloca ptr, align 8, !dbg !83
  store i64 %0, ptr %rv, align 8, !dbg !83
  %rv1 = load ptr, ptr %rv, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %rv1 to i64, !dbg !83
  %match.res = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  %is.null = icmp eq i64 %v.i64, 0, !dbg !83
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !83

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %tag.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr, i32 0, i32 0, !dbg !83
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !83
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !83
  br label %tag.done, !dbg !83

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !83
  br label %tag.done, !dbg !83

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !83
  %ctor.ptr = call ptr @MirRVal.Ref(), !dbg !83
  %ctag.ptr = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr, i32 0, i32 0, !dbg !83
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !83
  %ctag = zext i8 %ctag.i8 to i64, !dbg !83
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !83
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !83

match.end:                                        ; preds = %match.next38
  %match.val = load i64, ptr %match.res, align 8, !dbg !93
  ret i64 %match.val, !dbg !93

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !83
  %pay.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2, i32 0, i32 1, !dbg !83
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !83
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !83
  %fget = call i64 @RefMirRVal.__field_get_mutable(ptr %xm.ptr), !dbg !83
  %cond = trunc i64 %fget to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @MirRVal.Use(), !dbg !94
  %ctag.ptr4 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr3, i32 0, i32 0, !dbg !94
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !94
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !94
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !94
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !94

then:                                             ; preds = %match.arm
  ret i64 1, !dbg !95

else:                                             ; preds = %match.arm
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  ret i64 0, !dbg !94

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !94
  %pay.ptr10 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr29, i32 0, i32 1, !dbg !94
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !94
  ret i64 0, !dbg !96

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @MirRVal.BinaryOp(), !dbg !96
  %ctag.ptr14 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr13, i32 0, i32 0, !dbg !96
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !96
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !96
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !96
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !96

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !96
  %pay.ptr20 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr219, i32 0, i32 1, !dbg !96
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !96
  ret i64 0, !dbg !97

match.next18:                                     ; preds = %match.next8
  %ctor.ptr23 = call ptr @MirRVal.UnaryOp(), !dbg !97
  %ctag.ptr24 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr23, i32 0, i32 0, !dbg !97
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !97
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !97
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !97
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !97

match.arm22:                                      ; preds = %match.next18
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !97
  %pay.ptr30 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr229, i32 0, i32 1, !dbg !97
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !97
  ret i64 0, !dbg !98

match.next28:                                     ; preds = %match.next18
  %ctor.ptr33 = call ptr @MirRVal.Aggregate(), !dbg !98
  %ctag.ptr34 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr33, i32 0, i32 0, !dbg !98
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !98
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !98
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !98
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !98

match.arm32:                                      ; preds = %match.next28
  %subj.ptr239 = inttoptr i64 %v.i64 to ptr, !dbg !98
  %pay.ptr40 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr239, i32 0, i32 1, !dbg !98
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !98
  ret i64 0, !dbg !99

match.next38:                                     ; preds = %match.next28
  %ctor.ptr43 = call ptr @MirRVal.Cast(), !dbg !99
  %ctag.ptr44 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr43, i32 0, i32 0, !dbg !99
  %ctag.i845 = load i8, ptr %ctag.ptr44, align 1, !dbg !99
  %ctag46 = zext i8 %ctag.i845 to i64, !dbg !99
  %match.cmp47 = icmp eq i64 %tag, %ctag46, !dbg !99
  br i1 %match.cmp47, label %match.arm42, label %match.end, !dbg !99

match.arm42:                                      ; preds = %match.next38
  %subj.ptr248 = inttoptr i64 %v.i64 to ptr, !dbg !99
  %pay.ptr49 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr248, i32 0, i32 1, !dbg !99
  %payload50 = load i64, ptr %pay.ptr49, align 8, !dbg !99
  ret i64 0, !dbg !93
}

declare i64 @RefMirRVal.__field_get_mutable(i64)

define i64 @flat_stmt_arg_escapes(i64 %0, i64 %1) !dbg !100 {
entry:
  %stmt = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %stmt, align 8, !dbg !93
  %n = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %n, align 8, !dbg !93
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !93
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !93
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !93
  %match.res = alloca i64, align 8, !dbg !93
  store i64 0, ptr %match.res, align 8, !dbg !93
  %is.null = icmp eq i64 %fget, 0, !dbg !93
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !93

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !93
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !93
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !93
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !93
  br label %tag.done, !dbg !93

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !93
  br label %tag.done, !dbg !93

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !93
  %ctor.ptr = call ptr @MirInstr.Call(), !dbg !93
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !93
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !93
  %ctag = zext i8 %ctag.i8 to i64, !dbg !93
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !93
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !93

match.end:                                        ; preds = %match.next28
  %match.val = load i64, ptr %match.res, align 8, !dbg !103
  ret i64 %match.val, !dbg !103

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !93
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !93
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !93
  %result = alloca i64, align 8, !dbg !104
  store i64 0, ptr %result, align 8, !dbg !104
    #dbg_declare(ptr %result, !102, !DIExpression(), !105)
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !106
  %fget3 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr2), !dbg !106
  %call = call i64 @List.len(i64 %fget3), !dbg !106
  %i = alloca i64, align 8, !dbg !106
  store i64 0, ptr %i, align 8, !dbg !106
  br label %for.cond, !dbg !106

match.next:                                       ; preds = %tag.done
  %ctor.ptr13 = call ptr @MirInstr.Assign(), !dbg !107
  %ctag.ptr14 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !107
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !107
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !107
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !107
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !107

for.cond:                                         ; preds = %for.inc, %match.arm
  %i4 = load i64, ptr %i, align 8, !dbg !106
  %cmp = icmp slt i64 %i4, %call, !dbg !106
  br i1 %cmp, label %for.body, label %for.end, !dbg !106

for.body:                                         ; preds = %for.cond
  %result5 = load i64, ptr %result, align 8, !dbg !108
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !108
  %fget7 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr6), !dbg !108
  %i8 = load i64, ptr %i, align 8, !dbg !108
  %idx = call i64 @List.__index(i64 %fget7, i64 %i8), !dbg !108
  %n9 = load i64, ptr %n, align 8, !dbg !108
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !108
  %call10 = call i64 @flat_op_escape_bits(ptr %a.ptr, i64 %n9), !dbg !108
  %or = or i64 %result5, %call10, !dbg !108
  store i64 %or, ptr %result, align 8, !dbg !108
  br label %for.inc, !dbg !108

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !108
  %i.next = add i64 %i.cur, 1, !dbg !108
  store i64 %i.next, ptr %i, align 8, !dbg !108
  br label %for.cond, !dbg !108

for.end:                                          ; preds = %for.cond
  %result11 = load i64, ptr %result, align 8, !dbg !107
  ret i64 %result11, !dbg !107

match.arm12:                                      ; preds = %match.next
  %subj.ptr219 = inttoptr i64 %fget to ptr, !dbg !107
  %pay.ptr20 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr219, i32 0, i32 1, !dbg !107
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !107
  ret i64 0, !dbg !109

match.next18:                                     ; preds = %match.next
  %ctor.ptr23 = call ptr @MirInstr.Drop(), !dbg !109
  %ctag.ptr24 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !109
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !109
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !109
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !109
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !109

match.arm22:                                      ; preds = %match.next18
  %subj.ptr229 = inttoptr i64 %fget to ptr, !dbg !109
  %pay.ptr30 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr229, i32 0, i32 1, !dbg !109
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !109
  ret i64 0, !dbg !110

match.next28:                                     ; preds = %match.next18
  %ctor.ptr33 = call ptr @MirInstr.Phi(), !dbg !110
  %ctag.ptr34 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr33, i32 0, i32 0, !dbg !110
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !110
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !110
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !110
  br i1 %match.cmp37, label %match.arm32, label %match.end, !dbg !110

match.arm32:                                      ; preds = %match.next28
  %subj.ptr238 = inttoptr i64 %fget to ptr, !dbg !110
  %pay.ptr39 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr238, i32 0, i32 1, !dbg !110
  %payload40 = load i64, ptr %pay.ptr39, align 8, !dbg !110
  ret i64 0, !dbg !103
}

define internal i64 @flat_op_escape_bits(i64 %0, i64 %1) !dbg !111 {
entry:
  %op = alloca ptr, align 8, !dbg !112
  store i64 %0, ptr %op, align 8, !dbg !112
  %n = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %n, align 8, !dbg !112
  %op1 = load ptr, ptr %op, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !112
  %match.res = alloca i64, align 8, !dbg !112
  store i64 0, ptr %match.res, align 8, !dbg !112
  %is.null = icmp eq i64 %v.i64, 0, !dbg !112
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !112

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !112
  %tag.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr, i32 0, i32 0, !dbg !112
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !112
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !112
  br label %tag.done, !dbg !112

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !112
  br label %tag.done, !dbg !112

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !112
  %ctor.ptr = call ptr @MirOp.Place(), !dbg !112
  %ctag.ptr = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr, i32 0, i32 0, !dbg !112
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !112
  %ctag = zext i8 %ctag.i8 to i64, !dbg !112
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !112
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !112

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !114
  ret i64 %match.val, !dbg !114

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !112
  %pay.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr2, i32 0, i32 1, !dbg !112
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !112
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !115
  %fget = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr), !dbg !115
  %call = call i64 @gk_add_bit(i64 0, i64 %fget), !dbg !115
  ret i64 %call, !dbg !115

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @MirOp.Constant(), !dbg !115
  %ctag.ptr4 = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr3, i32 0, i32 0, !dbg !115
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !115
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !115
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !115
  br i1 %match.cmp7, label %match.arm2, label %match.end, !dbg !115

match.arm2:                                       ; preds = %match.next
  %subj.ptr28 = inttoptr i64 %v.i64 to ptr, !dbg !115
  %pay.ptr9 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr28, i32 0, i32 1, !dbg !115
  %payload10 = load i64, ptr %pay.ptr9, align 8, !dbg !115
  ret i64 0, !dbg !114
}

define i64 @flat_term_return_escapes(i64 %0, i64 %1) !dbg !113 {
entry:
  %term = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %term, align 8, !dbg !103
  %n = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %n, align 8, !dbg !103
  %term1 = load i64, ptr %term, align 8, !dbg !103
  %xm.ptr = inttoptr i64 %term1 to ptr, !dbg !103
  %fget = call i64 @MirTerminator.__field_get_kind(ptr %xm.ptr), !dbg !103
  %match.res = alloca i64, align 8, !dbg !103
  store i64 0, ptr %match.res, align 8, !dbg !103
  %is.null = icmp eq i64 %fget, 0, !dbg !103
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !103

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !103
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !103
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !103
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !103
  br label %tag.done, !dbg !103

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !103
  br label %tag.done, !dbg !103

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !103
  %ctor.ptr = call ptr @MirTermKind.Return(), !dbg !103
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !103
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !103
  %ctag = zext i8 %ctag.i8 to i64, !dbg !103
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !103
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !103

match.end:                                        ; preds = %match.next33
  %match.val = load i64, ptr %match.res, align 8, !dbg !112
  ret i64 %match.val, !dbg !112

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !103
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !103
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !103
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !103
  %fget3 = call i64 @ReturnMirTermKind.__field_get_has_value(ptr %xm.ptr2), !dbg !103
  %cond = trunc i64 %fget3 to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

match.next:                                       ; preds = %tag.done
  %ctor.ptr8 = call ptr @MirTermKind.Branch(), !dbg !116
  %ctag.ptr9 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr8, i32 0, i32 0, !dbg !116
  %ctag.i810 = load i8, ptr %ctag.ptr9, align 1, !dbg !116
  %ctag11 = zext i8 %ctag.i810 to i64, !dbg !116
  %match.cmp12 = icmp eq i64 %tag, %ctag11, !dbg !116
  br i1 %match.cmp12, label %match.arm7, label %match.next13, !dbg !116

then:                                             ; preds = %match.arm
  %xm.ptr4 = inttoptr i64 %payload to ptr, !dbg !117
  %fget5 = call i64 @ReturnMirTermKind.__field_get_value(ptr %xm.ptr4), !dbg !117
  %n6 = load i64, ptr %n, align 8, !dbg !117
  %a.ptr = inttoptr i64 %fget5 to ptr, !dbg !117
  %call = call i64 @flat_op_escape_bits(ptr %a.ptr, i64 %n6), !dbg !117
  ret i64 %call, !dbg !117

else:                                             ; preds = %match.arm
  br label %merge, !dbg !117

merge:                                            ; preds = %else
  ret i64 0, !dbg !116

match.arm7:                                       ; preds = %match.next
  %subj.ptr214 = inttoptr i64 %fget to ptr, !dbg !116
  %pay.ptr15 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr214, i32 0, i32 1, !dbg !116
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !116
  ret i64 0, !dbg !118

match.next13:                                     ; preds = %match.next
  %ctor.ptr18 = call ptr @MirTermKind.Switch(), !dbg !118
  %ctag.ptr19 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr18, i32 0, i32 0, !dbg !118
  %ctag.i820 = load i8, ptr %ctag.ptr19, align 1, !dbg !118
  %ctag21 = zext i8 %ctag.i820 to i64, !dbg !118
  %match.cmp22 = icmp eq i64 %tag, %ctag21, !dbg !118
  br i1 %match.cmp22, label %match.arm17, label %match.next23, !dbg !118

match.arm17:                                      ; preds = %match.next13
  %subj.ptr224 = inttoptr i64 %fget to ptr, !dbg !118
  %pay.ptr25 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr224, i32 0, i32 1, !dbg !118
  %payload26 = load i64, ptr %pay.ptr25, align 8, !dbg !118
  ret i64 0, !dbg !119

match.next23:                                     ; preds = %match.next13
  %ctor.ptr28 = call ptr @MirTermKind.Goto(), !dbg !119
  %ctag.ptr29 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr28, i32 0, i32 0, !dbg !119
  %ctag.i830 = load i8, ptr %ctag.ptr29, align 1, !dbg !119
  %ctag31 = zext i8 %ctag.i830 to i64, !dbg !119
  %match.cmp32 = icmp eq i64 %tag, %ctag31, !dbg !119
  br i1 %match.cmp32, label %match.arm27, label %match.next33, !dbg !119

match.arm27:                                      ; preds = %match.next23
  %subj.ptr234 = inttoptr i64 %fget to ptr, !dbg !119
  %pay.ptr35 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr234, i32 0, i32 1, !dbg !119
  %payload36 = load i64, ptr %pay.ptr35, align 8, !dbg !119
  ret i64 0, !dbg !120

match.next33:                                     ; preds = %match.next23
  %ctor.ptr38 = call ptr @MirTermKind.Unreachable(), !dbg !120
  %ctag.ptr39 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr38, i32 0, i32 0, !dbg !120
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !120
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !120
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !120
  br i1 %match.cmp42, label %match.arm37, label %match.end, !dbg !120

match.arm37:                                      ; preds = %match.next33
  ret i64 0, !dbg !112
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/gen_kill.vl", directory: ".")
!2 = distinct !DISubprogram(name: "gk_bit", linkageName: "gk_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "one", scope: !2, file: !1, line: 27, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 27, column: 5, scope: !2)
!9 = !DILocation(line: 27, scope: !2)
!10 = !DILocation(line: 28, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "gk_add_bit", linkageName: "gk_add_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 32, column: 20, scope: !11)
!13 = !DILocation(line: 33, column: 5, scope: !11)
!14 = distinct !DISubprogram(name: "flat_stmt_reads", linkageName: "flat_stmt_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16, !17}
!16 = !DILocalVariable(name: "result", scope: !14, file: !1, line: 46, type: !7)
!17 = !DILocalVariable(name: "result", scope: !14, file: !1, line: 59, type: !7)
!18 = !DILocation(line: 63, column: 13, scope: !14)
!19 = !DILocation(line: 43, column: 13, scope: !14)
!20 = !DILocation(line: 46, column: 13, scope: !14)
!21 = !DILocation(line: 46, scope: !14)
!22 = !DILocation(line: 47, column: 13, scope: !14)
!23 = !DILocation(line: 53, column: 13, scope: !14)
!24 = !DILocation(line: 48, column: 24, scope: !14)
!25 = !DILocation(line: 51, column: 24, scope: !14)
!26 = !DILocation(line: 56, column: 13, scope: !14)
!27 = !DILocation(line: 59, column: 13, scope: !14)
!28 = !DILocation(line: 59, scope: !14)
!29 = !DILocation(line: 60, column: 13, scope: !14)
!30 = !DILocation(line: 61, column: 24, scope: !14)
!31 = distinct !DISubprogram(name: "flat_rval_reads", linkageName: "flat_rval_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33}
!33 = !DILocalVariable(name: "result", scope: !31, file: !1, line: 119, type: !7)
!34 = !DILocation(line: 106, column: 32, scope: !35)
!35 = distinct !DISubprogram(name: "flat_op_reads", linkageName: "flat_op_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 125, column: 30, scope: !31)
!37 = !DILocation(line: 112, column: 30, scope: !31)
!38 = !DILocation(line: 114, column: 13, scope: !31)
!39 = !DILocation(line: 116, column: 33, scope: !31)
!40 = !DILocation(line: 117, column: 29, scope: !31)
!41 = !DILocation(line: 119, column: 13, scope: !31)
!42 = !DILocation(line: 119, scope: !31)
!43 = !DILocation(line: 120, column: 13, scope: !31)
!44 = !DILocation(line: 123, column: 13, scope: !31)
!45 = !DILocation(line: 121, column: 24, scope: !31)
!46 = distinct !DISubprogram(name: "flat_proj_reads", linkageName: "flat_proj_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "result", scope: !46, file: !1, line: 134, type: !7)
!49 = !DILocation(line: 130, column: 5, scope: !50)
!50 = distinct !DISubprogram(name: "flat_place_reads", linkageName: "flat_place_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 134, column: 5, scope: !46)
!52 = !DILocation(line: 134, scope: !46)
!53 = !DILocation(line: 135, column: 5, scope: !46)
!54 = !DILocation(line: 138, column: 24, scope: !46)
!55 = !DILocation(line: 144, column: 5, scope: !46)
!56 = !DILocation(line: 93, column: 38, scope: !57)
!57 = distinct !DISubprogram(name: "flat_term_reads", linkageName: "flat_term_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 104, column: 13, scope: !35)
!59 = distinct !DISubprogram(name: "flat_phi_source_reads", linkageName: "flat_phi_source_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 151, column: 5, scope: !61)
!61 = distinct !DISubprogram(name: "flat_place_write", linkageName: "flat_place_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 157, column: 5, scope: !59)
!63 = distinct !DISubprogram(name: "flat_stmt_writes", linkageName: "flat_stmt_writes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 76, column: 30, scope: !63)
!65 = !DILocation(line: 70, column: 33, scope: !63)
!66 = !DILocation(line: 73, column: 13, scope: !63)
!67 = !DILocation(line: 72, column: 29, scope: !63)
!68 = !DILocation(line: 75, column: 31, scope: !63)
!69 = !DILocation(line: 149, column: 9, scope: !61)
!70 = !DILocation(line: 86, column: 36, scope: !57)
!71 = !DILocation(line: 89, column: 13, scope: !57)
!72 = !DILocation(line: 88, column: 30, scope: !57)
!73 = !DILocation(line: 91, column: 36, scope: !57)
!74 = !DILocation(line: 92, column: 34, scope: !57)
!75 = distinct !DISubprogram(name: "flat_stmt_borrow_count", linkageName: "flat_stmt_borrow_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = !DILocation(line: 170, column: 30, scope: !75)
!77 = !DILocation(line: 167, column: 33, scope: !75)
!78 = !DILocation(line: 168, column: 31, scope: !75)
!79 = !DILocation(line: 169, column: 31, scope: !75)
!80 = distinct !DISubprogram(name: "flat_rval_borrow_count", linkageName: "flat_rval_borrow_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 180, column: 30, scope: !82)
!82 = distinct !DISubprogram(name: "flat_stmt_mut_borrow_count", linkageName: "flat_stmt_mut_borrow_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 191, column: 30, scope: !80)
!84 = !DILocation(line: 186, column: 29, scope: !80)
!85 = !DILocation(line: 187, column: 30, scope: !80)
!86 = !DILocation(line: 188, column: 34, scope: !80)
!87 = !DILocation(line: 189, column: 33, scope: !80)
!88 = !DILocation(line: 190, column: 35, scope: !80)
!89 = !DILocation(line: 177, column: 33, scope: !82)
!90 = !DILocation(line: 178, column: 31, scope: !82)
!91 = !DILocation(line: 179, column: 31, scope: !82)
!92 = distinct !DISubprogram(name: "flat_rval_mut_borrow_count", linkageName: "flat_rval_mut_borrow_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 205, column: 30, scope: !92)
!94 = !DILocation(line: 199, column: 13, scope: !92)
!95 = !DILocation(line: 198, column: 28, scope: !92)
!96 = !DILocation(line: 201, column: 30, scope: !92)
!97 = !DILocation(line: 202, column: 34, scope: !92)
!98 = !DILocation(line: 203, column: 33, scope: !92)
!99 = !DILocation(line: 204, column: 35, scope: !92)
!100 = distinct !DISubprogram(name: "flat_stmt_arg_escapes", linkageName: "flat_stmt_arg_escapes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102}
!102 = !DILocalVariable(name: "result", scope: !100, file: !1, line: 218, type: !7)
!103 = !DILocation(line: 226, column: 30, scope: !100)
!104 = !DILocation(line: 218, column: 13, scope: !100)
!105 = !DILocation(line: 218, scope: !100)
!106 = !DILocation(line: 219, column: 13, scope: !100)
!107 = !DILocation(line: 222, column: 13, scope: !100)
!108 = !DILocation(line: 220, column: 24, scope: !100)
!109 = !DILocation(line: 224, column: 33, scope: !100)
!110 = !DILocation(line: 225, column: 31, scope: !100)
!111 = distinct !DISubprogram(name: "flat_op_escape_bits", linkageName: "flat_op_escape_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!112 = !DILocation(line: 241, column: 38, scope: !113)
!113 = distinct !DISubprogram(name: "flat_term_return_escapes", linkageName: "flat_term_return_escapes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 248, column: 32, scope: !111)
!115 = !DILocation(line: 247, column: 29, scope: !111)
!116 = !DILocation(line: 236, column: 13, scope: !113)
!117 = !DILocation(line: 235, column: 30, scope: !113)
!118 = !DILocation(line: 238, column: 36, scope: !113)
!119 = !DILocation(line: 239, column: 36, scope: !113)
!120 = !DILocation(line: 240, column: 34, scope: !113)
