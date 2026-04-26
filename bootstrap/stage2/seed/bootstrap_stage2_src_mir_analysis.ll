; ModuleID = 'bootstrap/stage2/src/mir/analysis.vl'
source_filename = "bootstrap/stage2/src/mir/analysis.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%MirInstr = type { i8, i64 }
%MirTermKind = type { i8, i64 }
%MirRVal = type { i8, i64 }
%MirProj = type { i8, i64 }
%MirOp = type { i8, i64 }

define internal i64 @bit(i64 %0) !dbg !2 {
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

define i1 @has_bit(i64 %0, i64 %1) !dbg !11 {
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
  ret i1 false, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %set2 = load i64, ptr %set, align 8, !dbg !13
  %pos3 = load i64, ptr %pos, align 8, !dbg !13
  %call = call i64 @bit(i64 %pos3), !dbg !13
  %and = and i64 %set2, %call, !dbg !13
  %ne = icmp ne i64 %and, 0, !dbg !13
  %ne.i64 = zext i1 %ne to i64, !dbg !13
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !13
  ret i1 %r.i1, !dbg !13
}

define internal i64 @add_bit(i64 %0, i64 %1) !dbg !14 {
entry:
  %set = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %set, align 8, !dbg !13
  %pos = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %pos, align 8, !dbg !13
  %pos1 = load i64, ptr %pos, align 8, !dbg !13
  %ge = icmp sge i64 %pos1, 64, !dbg !13
  %ge.i64 = zext i1 %ge to i64, !dbg !13
  %cond = trunc i64 %ge.i64 to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

then:                                             ; preds = %entry
  %set2 = load i64, ptr %set, align 8, !dbg !15
  ret i64 %set2, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !16
  %pos4 = load i64, ptr %pos, align 8, !dbg !16
  %call = call i64 @bit(i64 %pos4), !dbg !16
  %or = or i64 %set3, %call, !dbg !16
  ret i64 %or, !dbg !16
}

define i64 @LivenessInfo.__field_get_num_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !16
  %num_blocks = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %num_blocks, !dbg !16
}

define i64 @LivenessInfo.__field_set_num_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @LivenessInfo.__field_get_num_locals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !16
  %num_locals = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %num_locals, !dbg !16
}

define i64 @LivenessInfo.__field_set_num_locals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @LivenessInfo.__field_get_gen(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !16
  %gen = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %gen, !dbg !16
}

define i64 @LivenessInfo.__field_set_gen(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @LivenessInfo.__field_get_kill(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !16
  %kill = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %kill, !dbg !16
}

define i64 @LivenessInfo.__field_set_kill(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @LivenessInfo.__field_get_live_in(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !16
  %live_in = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %live_in, !dbg !16
}

define i64 @LivenessInfo.__field_set_live_in(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @LivenessInfo.__field_get_live_out(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !16
  %live_out = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %live_out, !dbg !16
}

define i64 @LivenessInfo.__field_set_live_out(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define ptr @compute_liveness(ptr %0, ptr %1) !dbg !17 {
entry:
  %body = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %body, align 8, !dbg !16
  %cfg = alloca ptr, align 8, !dbg !16
  store ptr %1, ptr %cfg, align 8, !dbg !16
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !37
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !37
  %fget = call i64 @CfgInfo.__field_get_num_blocks(ptr %xm.ptr), !dbg !37
  %n = alloca i64, align 8, !dbg !37
  store i64 %fget, ptr %n, align 8, !dbg !37
    #dbg_declare(ptr %n, !19, !DIExpression(), !38)
  %body2 = load i64, ptr %body, align 8, !dbg !39
  %xm.ptr3 = inttoptr i64 %body2 to ptr, !dbg !39
  %fget4 = call i64 @MirBody.__field_get_locals(ptr %xm.ptr3), !dbg !39
  %call = call i64 @List.len(i64 %fget4), !dbg !39
  %num_locals = alloca i64, align 8, !dbg !39
  store i64 %call, ptr %num_locals, align 8, !dbg !39
    #dbg_declare(ptr %num_locals, !20, !DIExpression(), !40)
  %eq = icmp eq i64 %fget, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 0, ptr %field, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %call, ptr %field5, align 8, !dbg !41
  %call6 = call i64 @List.new(), !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %call6, ptr %field7, align 8, !dbg !41
  %call8 = call i64 @List.new(), !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 %call8, ptr %field9, align 8, !dbg !41
  %call10 = call i64 @List.new(), !dbg !41
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 %call10, ptr %field11, align 8, !dbg !41
  %call12 = call i64 @List.new(), !dbg !41
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 %call12, ptr %field13, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %gen = alloca i64, align 8, !dbg !42
  %call14 = call i64 @List.new(), !dbg !42
  store i64 %call14, ptr %gen, align 8, !dbg !42
    #dbg_declare(ptr %gen, !21, !DIExpression(), !43)
  %kill = alloca i64, align 8, !dbg !44
  %call15 = call i64 @List.new(), !dbg !44
  store i64 %call15, ptr %kill, align 8, !dbg !44
    #dbg_declare(ptr %kill, !22, !DIExpression(), !45)
  %bid = alloca i64, align 8, !dbg !46
  store i64 0, ptr %bid, align 8, !dbg !46
  br label %for.cond, !dbg !46

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %bid, align 8, !dbg !46
  %cmp = icmp slt i64 %i, %fget, !dbg !46
  br i1 %cmp, label %for.body, label %for.end, !dbg !46

for.body:                                         ; preds = %for.cond
  %body16 = load i64, ptr %body, align 8, !dbg !47
  %xm.ptr17 = inttoptr i64 %body16 to ptr, !dbg !47
  %fget18 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr17), !dbg !47
  %bid19 = load i64, ptr %bid, align 8, !dbg !47
  %idx = call i64 @List.__index(i64 %fget18, i64 %bid19), !dbg !47
  %blk = alloca i64, align 8, !dbg !47
  store i64 %idx, ptr %blk, align 8, !dbg !47
    #dbg_declare(ptr %blk, !23, !DIExpression(), !48)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !49
  %call20 = call i64 @block_gen_kill(ptr %a.ptr, i64 %call), !dbg !49
  %gk = alloca i64, align 8, !dbg !49
  store i64 %call20, ptr %gk, align 8, !dbg !49
    #dbg_declare(ptr %gk, !24, !DIExpression(), !50)
  %gen21 = load i64, ptr %gen, align 8, !dbg !49
  %xm.ptr22 = inttoptr i64 %call20 to ptr, !dbg !49
  %fget23 = call i64 @GenKill.__field_get_gen(ptr %xm.ptr22), !dbg !49
  %call24 = call i64 @List.push(i64 %gen21, i64 %fget23), !dbg !49
  %kill25 = load i64, ptr %kill, align 8, !dbg !49
  %xm.ptr26 = inttoptr i64 %call20 to ptr, !dbg !49
  %fget27 = call i64 @GenKill.__field_get_kill(ptr %xm.ptr26), !dbg !49
  %call28 = call i64 @List.push(i64 %kill25, i64 %fget27), !dbg !49
  br label %for.inc, !dbg !49

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %bid, align 8, !dbg !49
  %i.next = add i64 %i.cur, 1, !dbg !49
  store i64 %i.next, ptr %bid, align 8, !dbg !49
  br label %for.cond, !dbg !49

for.end:                                          ; preds = %for.cond
  %live_in = alloca i64, align 8, !dbg !51
  %call29 = call i64 @List.new(), !dbg !51
  store i64 %call29, ptr %live_in, align 8, !dbg !51
    #dbg_declare(ptr %live_in, !25, !DIExpression(), !52)
  %live_out = alloca i64, align 8, !dbg !53
  %call30 = call i64 @List.new(), !dbg !53
  store i64 %call30, ptr %live_out, align 8, !dbg !53
    #dbg_declare(ptr %live_out, !26, !DIExpression(), !54)
  %bid31 = alloca i64, align 8, !dbg !55
  store i64 0, ptr %bid31, align 8, !dbg !55
  br label %for.cond32, !dbg !55

for.cond32:                                       ; preds = %for.inc34, %for.end
  %i36 = load i64, ptr %bid31, align 8, !dbg !55
  %cmp37 = icmp slt i64 %i36, %fget, !dbg !55
  br i1 %cmp37, label %for.body33, label %for.end35, !dbg !55

for.body33:                                       ; preds = %for.cond32
  %live_in38 = load i64, ptr %live_in, align 8, !dbg !55
  %call39 = call i64 @List.push(i64 %live_in38, i64 0), !dbg !55
  %live_out40 = load i64, ptr %live_out, align 8, !dbg !55
  %call41 = call i64 @List.push(i64 %live_out40, i64 0), !dbg !55
  br label %for.inc34, !dbg !55

for.inc34:                                        ; preds = %for.body33
  %i.cur42 = load i64, ptr %bid31, align 8, !dbg !55
  %i.next43 = add i64 %i.cur42, 1, !dbg !55
  store i64 %i.next43, ptr %bid31, align 8, !dbg !55
  br label %for.cond32, !dbg !55

for.end35:                                        ; preds = %for.cond32
  %changed = alloca i64, align 8, !dbg !56
  store i64 1, ptr %changed, align 8, !dbg !56
    #dbg_declare(ptr %changed, !27, !DIExpression(), !57)
  %iters = alloca i64, align 8, !dbg !58
  store i64 0, ptr %iters, align 8, !dbg !58
    #dbg_declare(ptr %iters, !28, !DIExpression(), !59)
  br label %while.cond, !dbg !60

while.cond:                                       ; preds = %for.end59, %for.end35
  %changed44 = load i64, ptr %changed, align 8, !dbg !60
  %cond45 = trunc i64 %changed44 to i1, !dbg !60
  br i1 %cond45, label %while.body, label %while.end, !dbg !60

while.body:                                       ; preds = %while.cond
  %iters46 = load i64, ptr %iters, align 8, !dbg !60
  %gt = icmp sgt i64 %iters46, 1000, !dbg !60
  %gt.i64 = zext i1 %gt to i64, !dbg !60
  %cond47 = trunc i64 %gt.i64 to i1, !dbg !60
  br i1 %cond47, label %then48, label %else49, !dbg !60

while.end:                                        ; preds = %then48, %while.cond
  %struct124 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !61
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 0, !dbg !61
  store i64 %fget, ptr %field125, align 8, !dbg !61
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 1, !dbg !61
  store i64 %call, ptr %field126, align 8, !dbg !61
  %gen127 = load i64, ptr %gen, align 8, !dbg !61
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 2, !dbg !61
  store i64 %gen127, ptr %field128, align 8, !dbg !61
  %kill129 = load i64, ptr %kill, align 8, !dbg !61
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 3, !dbg !61
  store i64 %kill129, ptr %field130, align 8, !dbg !61
  %live_in131 = load i64, ptr %live_in, align 8, !dbg !61
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 4, !dbg !61
  store i64 %live_in131, ptr %field132, align 8, !dbg !61
  %live_out133 = load i64, ptr %live_out, align 8, !dbg !61
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 5, !dbg !61
  store i64 %live_out133, ptr %field134, align 8, !dbg !61
  %struct.i64135 = ptrtoint ptr %struct124 to i64, !dbg !61
  %ret.ptr136 = inttoptr i64 %struct.i64135 to ptr, !dbg !61
  ret ptr %ret.ptr136, !dbg !61

then48:                                           ; preds = %while.body
  br label %while.end, !dbg !62

else49:                                           ; preds = %while.body
  br label %merge50, !dbg !62

merge50:                                          ; preds = %else49, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else49 ], !dbg !62
  %iters51 = load i64, ptr %iters, align 8, !dbg !63
  %add = add i64 %iters51, 1, !dbg !63
  store i64 %add, ptr %iters, align 8, !dbg !63
  store i64 0, ptr %changed, align 8, !dbg !64
  %cfg52 = load i64, ptr %cfg, align 8, !dbg !65
  %xm.ptr53 = inttoptr i64 %cfg52 to ptr, !dbg !65
  %fget54 = call i64 @CfgInfo.__field_get_rpo_order(ptr %xm.ptr53), !dbg !65
  %call55 = call i64 @List.len(i64 %fget54), !dbg !65
  %rpo_len = alloca i64, align 8, !dbg !65
  store i64 %call55, ptr %rpo_len, align 8, !dbg !65
    #dbg_declare(ptr %rpo_len, !29, !DIExpression(), !66)
  %ri_plus = alloca i64, align 8, !dbg !67
  store i64 0, ptr %ri_plus, align 8, !dbg !67
  br label %for.cond56, !dbg !67

post.break:                                       ; No predecessors!
  br label %merge50, !dbg !62

for.cond56:                                       ; preds = %for.inc58, %merge50
  %i60 = load i64, ptr %ri_plus, align 8, !dbg !67
  %cmp61 = icmp slt i64 %i60, %call55, !dbg !67
  br i1 %cmp61, label %for.body57, label %for.end59, !dbg !67

for.body57:                                       ; preds = %for.cond56
  %sub = sub i64 %call55, 1, !dbg !68
  %ri_plus62 = load i64, ptr %ri_plus, align 8, !dbg !68
  %sub63 = sub i64 %sub, %ri_plus62, !dbg !68
  %ri = alloca i64, align 8, !dbg !68
  store i64 %sub63, ptr %ri, align 8, !dbg !68
    #dbg_declare(ptr %ri, !30, !DIExpression(), !69)
  %cfg64 = load i64, ptr %cfg, align 8, !dbg !70
  %xm.ptr65 = inttoptr i64 %cfg64 to ptr, !dbg !70
  %fget66 = call i64 @CfgInfo.__field_get_rpo_order(ptr %xm.ptr65), !dbg !70
  %idx67 = call i64 @List.__index(i64 %fget66, i64 %sub63), !dbg !70
  %bid68 = alloca i64, align 8, !dbg !70
  store i64 %idx67, ptr %bid68, align 8, !dbg !70
    #dbg_declare(ptr %bid68, !31, !DIExpression(), !71)
  %new_out = alloca i64, align 8, !dbg !72
  store i64 0, ptr %new_out, align 8, !dbg !72
    #dbg_declare(ptr %new_out, !32, !DIExpression(), !73)
  %cfg69 = load i64, ptr %cfg, align 8, !dbg !74
  %call70 = call i64 @get_succs(i64 %cfg69, i64 %idx67), !dbg !74
  %succs = alloca i64, align 8, !dbg !74
  store i64 %call70, ptr %succs, align 8, !dbg !74
    #dbg_declare(ptr %succs, !33, !DIExpression(), !75)
  %call71 = call i64 @List.len(i64 %call70), !dbg !76
  %si = alloca i64, align 8, !dbg !76
  store i64 0, ptr %si, align 8, !dbg !76
  br label %for.cond72, !dbg !76

for.inc58:                                        ; preds = %merge115
  %i.cur122 = load i64, ptr %ri_plus, align 8, !dbg !77
  %i.next123 = add i64 %i.cur122, 1, !dbg !77
  store i64 %i.next123, ptr %ri_plus, align 8, !dbg !77
  br label %for.cond56, !dbg !77

for.end59:                                        ; preds = %for.cond56
  br label %while.cond, !dbg !77

for.cond72:                                       ; preds = %for.inc74, %for.body57
  %i76 = load i64, ptr %si, align 8, !dbg !76
  %cmp77 = icmp slt i64 %i76, %call71, !dbg !76
  br i1 %cmp77, label %for.body73, label %for.end75, !dbg !76

for.body73:                                       ; preds = %for.cond72
  %si78 = load i64, ptr %si, align 8, !dbg !78
  %idx79 = call i64 @List.__index(i64 %call70, i64 %si78), !dbg !78
  %succ = alloca i64, align 8, !dbg !78
  store i64 %idx79, ptr %succ, align 8, !dbg !78
    #dbg_declare(ptr %succ, !34, !DIExpression(), !79)
  %lt = icmp slt i64 %idx79, %fget, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond80 = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond80, label %then81, label %else82, !dbg !78

for.inc74:                                        ; preds = %merge83
  %i.cur88 = load i64, ptr %si, align 8, !dbg !80
  %i.next89 = add i64 %i.cur88, 1, !dbg !80
  store i64 %i.next89, ptr %si, align 8, !dbg !80
  br label %for.cond72, !dbg !80

for.end75:                                        ; preds = %for.cond72
  %new_out90 = load i64, ptr %new_out, align 8, !dbg !81
  %new_out91 = load i64, ptr %new_out, align 8, !dbg !81
  %kill92 = load i64, ptr %kill, align 8, !dbg !81
  %idx93 = call i64 @List.__index(i64 %kill92, i64 %idx67), !dbg !81
  %and = and i64 %new_out91, %idx93, !dbg !81
  %xor = xor i64 %new_out90, %and, !dbg !81
  %diff = alloca i64, align 8, !dbg !81
  store i64 %xor, ptr %diff, align 8, !dbg !81
    #dbg_declare(ptr %diff, !35, !DIExpression(), !82)
  %gen94 = load i64, ptr %gen, align 8, !dbg !83
  %idx95 = call i64 @List.__index(i64 %gen94, i64 %idx67), !dbg !83
  %or96 = or i64 %idx95, %xor, !dbg !83
  %new_in = alloca i64, align 8, !dbg !83
  store i64 %or96, ptr %new_in, align 8, !dbg !83
    #dbg_declare(ptr %new_in, !36, !DIExpression(), !84)
  %live_in97 = load i64, ptr %live_in, align 8, !dbg !83
  %idx98 = call i64 @List.__index(i64 %live_in97, i64 %idx67), !dbg !83
  %ne = icmp ne i64 %or96, %idx98, !dbg !83
  %ne.i64 = zext i1 %ne to i64, !dbg !83
  %cond99 = trunc i64 %ne.i64 to i1, !dbg !83
  br i1 %cond99, label %then100, label %else101, !dbg !83

then81:                                           ; preds = %for.body73
  %new_out84 = load i64, ptr %new_out, align 8, !dbg !80
  %live_in85 = load i64, ptr %live_in, align 8, !dbg !80
  %idx86 = call i64 @List.__index(i64 %live_in85, i64 %idx79), !dbg !80
  %or = or i64 %new_out84, %idx86, !dbg !80
  store i64 %or, ptr %new_out, align 8, !dbg !80
  br label %merge83, !dbg !80

else82:                                           ; preds = %for.body73
  br label %merge83, !dbg !80

merge83:                                          ; preds = %else82, %then81
  %ifval87 = phi i64 [ %or, %then81 ], [ 0, %else82 ], !dbg !80
  br label %for.inc74, !dbg !80

then100:                                          ; preds = %for.end75
  %live_in103 = load i64, ptr %live_in, align 8, !dbg !85
  %a.ptr104 = inttoptr i64 %live_in103 to ptr, !dbg !85
  %call105 = call ptr @set_u64(ptr %a.ptr104, i64 %idx67, i64 %or96, i64 %fget), !dbg !85
  %r.nat = ptrtoint ptr %call105 to i64, !dbg !85
  store i64 %r.nat, ptr %live_in, align 8, !dbg !85
  store i64 1, ptr %changed, align 8, !dbg !86
  br label %merge102, !dbg !86

else101:                                          ; preds = %for.end75
  br label %merge102, !dbg !86

merge102:                                         ; preds = %else101, %then100
  %ifval106 = phi i64 [ 1, %then100 ], [ 0, %else101 ], !dbg !86
  %new_out107 = load i64, ptr %new_out, align 8, !dbg !86
  %live_out108 = load i64, ptr %live_out, align 8, !dbg !86
  %idx109 = call i64 @List.__index(i64 %live_out108, i64 %idx67), !dbg !86
  %ne110 = icmp ne i64 %new_out107, %idx109, !dbg !86
  %ne.i64111 = zext i1 %ne110 to i64, !dbg !86
  %cond112 = trunc i64 %ne.i64111 to i1, !dbg !86
  br i1 %cond112, label %then113, label %else114, !dbg !86

then113:                                          ; preds = %merge102
  %live_out116 = load i64, ptr %live_out, align 8, !dbg !87
  %new_out117 = load i64, ptr %new_out, align 8, !dbg !87
  %a.ptr118 = inttoptr i64 %live_out116 to ptr, !dbg !87
  %call119 = call ptr @set_u64(ptr %a.ptr118, i64 %idx67, i64 %new_out117, i64 %fget), !dbg !87
  %r.nat120 = ptrtoint ptr %call119 to i64, !dbg !87
  store i64 %r.nat120, ptr %live_out, align 8, !dbg !87
  store i64 1, ptr %changed, align 8, !dbg !77
  br label %merge115, !dbg !77

else114:                                          ; preds = %merge102
  br label %merge115, !dbg !77

merge115:                                         ; preds = %else114, %then113
  %ifval121 = phi i64 [ 1, %then113 ], [ 0, %else114 ], !dbg !77
  br label %for.inc58, !dbg !77
}

declare i64 @CfgInfo.__field_get_num_blocks(i64)

declare i64 @List.len(i64)

declare i64 @MirBody.__field_get_locals(i64)

declare noalias ptr @malloc(i32)

declare i64 @List.new()

declare i64 @MirBody.__field_get_blocks(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @block_gen_kill(ptr %0, i64 %1) !dbg !88 {
entry:
  %blk = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %blk, align 8, !dbg !61
  %num_locals = alloca i64, align 8, !dbg !61
  store i64 %1, ptr %num_locals, align 8, !dbg !61
  %gen = alloca i64, align 8, !dbg !97
  store i64 0, ptr %gen, align 8, !dbg !97
    #dbg_declare(ptr %gen, !90, !DIExpression(), !98)
  %kill = alloca i64, align 8, !dbg !99
  store i64 0, ptr %kill, align 8, !dbg !99
    #dbg_declare(ptr %kill, !91, !DIExpression(), !100)
  %blk1 = load i64, ptr %blk, align 8, !dbg !101
  %call = call i64 @MirBlock.__field_get_stmts(i64 %blk1), !dbg !101
  %blk_stmts = alloca i64, align 8, !dbg !101
  store i64 %call, ptr %blk_stmts, align 8, !dbg !101
    #dbg_declare(ptr %blk_stmts, !92, !DIExpression(), !102)
  %call2 = call i64 @List.len(i64 %call), !dbg !103
  %si = alloca i64, align 8, !dbg !103
  store i64 0, ptr %si, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %si, align 8, !dbg !103
  %cmp = icmp slt i64 %i, %call2, !dbg !103
  br i1 %cmp, label %for.body, label %for.end, !dbg !103

for.body:                                         ; preds = %for.cond
  %si3 = load i64, ptr %si, align 8, !dbg !104
  %idx = call i64 @List.__index(i64 %call, i64 %si3), !dbg !104
  %stmt = alloca i64, align 8, !dbg !104
  store i64 %idx, ptr %stmt, align 8, !dbg !104
    #dbg_declare(ptr %stmt, !93, !DIExpression(), !105)
  %num_locals4 = load i64, ptr %num_locals, align 8, !dbg !106
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !106
  %call5 = call i64 @stmt_gen_kill(ptr %a.ptr, i64 %num_locals4), !dbg !106
  %gk = alloca i64, align 8, !dbg !106
  store i64 %call5, ptr %gk, align 8, !dbg !106
    #dbg_declare(ptr %gk, !94, !DIExpression(), !107)
  %gen6 = load i64, ptr %gen, align 8, !dbg !108
  %s.ptr = inttoptr i64 %call5 to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !108
  %gen7 = load i64, ptr %field, align 8, !dbg !108
  %s.ptr8 = inttoptr i64 %call5 to ptr, !dbg !108
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !108
  %gen10 = load i64, ptr %field9, align 8, !dbg !108
  %kill11 = load i64, ptr %kill, align 8, !dbg !108
  %and = and i64 %gen10, %kill11, !dbg !108
  %xor = xor i64 %gen7, %and, !dbg !108
  %or = or i64 %gen6, %xor, !dbg !108
  store i64 %or, ptr %gen, align 8, !dbg !108
  %kill12 = load i64, ptr %kill, align 8, !dbg !109
  %s.ptr13 = inttoptr i64 %call5 to ptr, !dbg !109
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !109
  %kill15 = load i64, ptr %field14, align 8, !dbg !109
  %or16 = or i64 %kill12, %kill15, !dbg !109
  store i64 %or16, ptr %kill, align 8, !dbg !109
  br label %for.inc, !dbg !109

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %si, align 8, !dbg !109
  %i.next = add i64 %i.cur, 1, !dbg !109
  store i64 %i.next, ptr %si, align 8, !dbg !109
  br label %for.cond, !dbg !109

for.end:                                          ; preds = %for.cond
  %blk17 = load i64, ptr %blk, align 8, !dbg !110
  %call18 = call i64 @MirBlock.__field_get_terminator(i64 %blk17), !dbg !110
  %blk_term = alloca i64, align 8, !dbg !110
  store i64 %call18, ptr %blk_term, align 8, !dbg !110
    #dbg_declare(ptr %blk_term, !95, !DIExpression(), !111)
  %num_locals19 = load i64, ptr %num_locals, align 8, !dbg !112
  %a.ptr20 = inttoptr i64 %call18 to ptr, !dbg !112
  %call21 = call i64 @term_gen_kill(ptr %a.ptr20, i64 %num_locals19), !dbg !112
  %tgk = alloca i64, align 8, !dbg !112
  store i64 %call21, ptr %tgk, align 8, !dbg !112
    #dbg_declare(ptr %tgk, !96, !DIExpression(), !113)
  %gen22 = load i64, ptr %gen, align 8, !dbg !114
  %s.ptr23 = inttoptr i64 %call21 to ptr, !dbg !114
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !114
  %gen25 = load i64, ptr %field24, align 8, !dbg !114
  %s.ptr26 = inttoptr i64 %call21 to ptr, !dbg !114
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !114
  %gen28 = load i64, ptr %field27, align 8, !dbg !114
  %kill29 = load i64, ptr %kill, align 8, !dbg !114
  %and30 = and i64 %gen28, %kill29, !dbg !114
  %xor31 = xor i64 %gen25, %and30, !dbg !114
  %or32 = or i64 %gen22, %xor31, !dbg !114
  store i64 %or32, ptr %gen, align 8, !dbg !114
  %kill33 = load i64, ptr %kill, align 8, !dbg !115
  %s.ptr34 = inttoptr i64 %call21 to ptr, !dbg !115
  %field35 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !115
  %kill36 = load i64, ptr %field35, align 8, !dbg !115
  %or37 = or i64 %kill33, %kill36, !dbg !115
  store i64 %or37, ptr %kill, align 8, !dbg !115
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !116
  %gen38 = load i64, ptr %gen, align 8, !dbg !116
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !116
  store i64 %gen38, ptr %field39, align 8, !dbg !116
  %kill40 = load i64, ptr %kill, align 8, !dbg !116
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !116
  store i64 %kill40, ptr %field41, align 8, !dbg !116
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !116
  ret i64 %struct.i64, !dbg !116
}

declare i64 @List.push(i64, i64)

define i64 @GenKill.__field_get_gen(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !61
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %gen = load i64, ptr %f.ptr, align 8, !dbg !61
  ret i64 %gen, !dbg !61
}

define i64 @GenKill.__field_get_kill(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !61
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !61
  %kill = load i64, ptr %f.ptr, align 8, !dbg !61
  ret i64 %kill, !dbg !61
}

declare i64 @CfgInfo.__field_get_rpo_order(i64)

declare i64 @get_succs(i64, i64)

define ptr @set_u64(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !117 {
entry:
  %list = alloca i64, align 8, !dbg !120
  store ptr %0, ptr %list, align 8, !dbg !120
  %idx = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %idx, align 8, !dbg !120
  %val = alloca i64, align 8, !dbg !120
  store i64 %2, ptr %val, align 8, !dbg !120
  %len = alloca i64, align 8, !dbg !120
  store i64 %3, ptr %len, align 8, !dbg !120
  %result = alloca i64, align 8, !dbg !122
  %call = call i64 @List.new(), !dbg !122
  store i64 %call, ptr %result, align 8, !dbg !122
    #dbg_declare(ptr %result, !119, !DIExpression(), !123)
  %len1 = load i64, ptr %len, align 8, !dbg !124
  %i = alloca i64, align 8, !dbg !124
  store i64 0, ptr %i, align 8, !dbg !124
  br label %for.cond, !dbg !124

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !124
  %cmp = icmp slt i64 %i2, %len1, !dbg !124
  br i1 %cmp, label %for.body, label %for.end, !dbg !124

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !124
  %idx4 = load i64, ptr %idx, align 8, !dbg !124
  %eq = icmp eq i64 %i3, %idx4, !dbg !124
  %eq.i64 = zext i1 %eq to i64, !dbg !124
  %cond = trunc i64 %eq.i64 to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !124
  %i.next = add i64 %i.cur, 1, !dbg !124
  store i64 %i.next, ptr %i, align 8, !dbg !124
  br label %for.cond, !dbg !124

for.end:                                          ; preds = %for.cond
  %result13 = load i64, ptr %result, align 8, !dbg !125
  %ret.ptr = inttoptr i64 %result13 to ptr, !dbg !125
  ret ptr %ret.ptr, !dbg !125

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !124
  %val6 = load i64, ptr %val, align 8, !dbg !124
  %call7 = call i64 @List.push(i64 %result5, i64 %val6), !dbg !124
  br label %merge, !dbg !124

else:                                             ; preds = %for.body
  %result8 = load i64, ptr %result, align 8, !dbg !124
  %list9 = load i64, ptr %list, align 8, !dbg !124
  %i10 = load i64, ptr %i, align 8, !dbg !124
  %idx11 = call i64 @List.__index(i64 %list9, i64 %i10), !dbg !124
  %call12 = call i64 @List.push(i64 %result8, i64 %idx11), !dbg !124
  br label %merge, !dbg !124

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call12, %else ], !dbg !124
  br label %for.inc, !dbg !124
}

define i64 @GenKill.__field_set_gen(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !61
  store i64 %1, ptr %f.ptr, align 8, !dbg !61
  ret i64 0, !dbg !61
}

define i64 @GenKill.__field_set_kill(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !61
  store i64 %1, ptr %f.ptr, align 8, !dbg !61
  ret i64 0, !dbg !61
}

declare i64 @MirBlock.__field_get_stmts(i64)

define internal i64 @stmt_gen_kill(ptr %0, i64 %1) !dbg !126 {
entry:
  %stmt = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %stmt, align 8, !dbg !116
  %num_locals = alloca i64, align 8, !dbg !116
  store i64 %1, ptr %num_locals, align 8, !dbg !116
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !116
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !116
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !116
  %match.res = alloca i64, align 8, !dbg !116
  store i64 0, ptr %match.res, align 8, !dbg !116
  %is.null = icmp eq i64 %fget, 0, !dbg !116
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !116

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !116
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !116
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !116
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !116
  br label %tag.done, !dbg !116

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !116
  br label %tag.done, !dbg !116

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !116
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !116
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !116
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !116
  %ctag = zext i8 %ctag.i8 to i64, !dbg !116
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !116
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !116

match.end:                                        ; preds = %match.next68
  %match.val = load i64, ptr %match.res, align 8, !dbg !136
  ret i64 %match.val, !dbg !136

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !116
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !116
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !116
  %gen = alloca i64, align 8, !dbg !137
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !137
  %fget3 = call i64 @AssignMirInstr.__field_get_value(ptr %xm.ptr2), !dbg !137
  %num_locals4 = load i64, ptr %num_locals, align 8, !dbg !137
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !137
  %call = call i64 @rval_reads(ptr %a.ptr, i64 %num_locals4), !dbg !137
  store i64 %call, ptr %gen, align 8, !dbg !137
    #dbg_declare(ptr %gen, !128, !DIExpression(), !138)
  %gen5 = load i64, ptr %gen, align 8, !dbg !139
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !139
  %fget7 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr6), !dbg !139
  %num_locals8 = load i64, ptr %num_locals, align 8, !dbg !139
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !139
  %call10 = call i64 @proj_reads(ptr %a.ptr9, i64 %num_locals8), !dbg !139
  %or = or i64 %gen5, %call10, !dbg !139
  store i64 %or, ptr %gen, align 8, !dbg !139
  %xm.ptr11 = inttoptr i64 %payload to ptr, !dbg !140
  %fget12 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr11), !dbg !140
  %num_locals13 = load i64, ptr %num_locals, align 8, !dbg !140
  %a.ptr14 = inttoptr i64 %fget12 to ptr, !dbg !140
  %call15 = call i64 @place_write(ptr %a.ptr14, i64 %num_locals13), !dbg !140
  %kill = alloca i64, align 8, !dbg !140
  store i64 %call15, ptr %kill, align 8, !dbg !140
    #dbg_declare(ptr %kill, !129, !DIExpression(), !141)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !142
  %gen16 = load i64, ptr %gen, align 8, !dbg !142
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !142
  store i64 %gen16, ptr %field, align 8, !dbg !142
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !142
  store i64 %call15, ptr %field17, align 8, !dbg !142
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !142
  ret i64 %struct.i64, !dbg !142

match.next:                                       ; preds = %tag.done
  %ctor.ptr19 = call ptr @MirInstr.Call(), !dbg !142
  %ctag.ptr20 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr19, i32 0, i32 0, !dbg !142
  %ctag.i821 = load i8, ptr %ctag.ptr20, align 1, !dbg !142
  %ctag22 = zext i8 %ctag.i821 to i64, !dbg !142
  %match.cmp23 = icmp eq i64 %tag, %ctag22, !dbg !142
  br i1 %match.cmp23, label %match.arm18, label %match.next24, !dbg !142

match.arm18:                                      ; preds = %match.next
  %subj.ptr225 = inttoptr i64 %fget to ptr, !dbg !142
  %pay.ptr26 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr225, i32 0, i32 1, !dbg !142
  %payload27 = load i64, ptr %pay.ptr26, align 8, !dbg !142
  %gen28 = alloca i64, align 8, !dbg !143
  store i64 0, ptr %gen28, align 8, !dbg !143
    #dbg_declare(ptr %gen28, !130, !DIExpression(), !144)
  %xm.ptr29 = inttoptr i64 %payload27 to ptr, !dbg !145
  %fget30 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr29), !dbg !145
  %call31 = call i64 @List.len(i64 %fget30), !dbg !145
  %i = alloca i64, align 8, !dbg !145
  store i64 0, ptr %i, align 8, !dbg !145
  br label %for.cond, !dbg !145

match.next24:                                     ; preds = %match.next
  %ctor.ptr63 = call ptr @MirInstr.Drop(), !dbg !146
  %ctag.ptr64 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr63, i32 0, i32 0, !dbg !146
  %ctag.i865 = load i8, ptr %ctag.ptr64, align 1, !dbg !146
  %ctag66 = zext i8 %ctag.i865 to i64, !dbg !146
  %match.cmp67 = icmp eq i64 %tag, %ctag66, !dbg !146
  br i1 %match.cmp67, label %match.arm62, label %match.next68, !dbg !146

for.cond:                                         ; preds = %for.inc, %match.arm18
  %i32 = load i64, ptr %i, align 8, !dbg !145
  %cmp = icmp slt i64 %i32, %call31, !dbg !145
  br i1 %cmp, label %for.body, label %for.end, !dbg !145

for.body:                                         ; preds = %for.cond
  %gen33 = load i64, ptr %gen28, align 8, !dbg !147
  %xm.ptr34 = inttoptr i64 %payload27 to ptr, !dbg !147
  %fget35 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr34), !dbg !147
  %i36 = load i64, ptr %i, align 8, !dbg !147
  %idx = call i64 @List.__index(i64 %fget35, i64 %i36), !dbg !147
  %num_locals37 = load i64, ptr %num_locals, align 8, !dbg !147
  %a.ptr38 = inttoptr i64 %idx to ptr, !dbg !147
  %call39 = call i64 @op_reads(ptr %a.ptr38, i64 %num_locals37), !dbg !147
  %or40 = or i64 %gen33, %call39, !dbg !147
  store i64 %or40, ptr %gen28, align 8, !dbg !147
  br label %for.inc, !dbg !147

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !147
  %i.next = add i64 %i.cur, 1, !dbg !147
  store i64 %i.next, ptr %i, align 8, !dbg !147
  br label %for.cond, !dbg !147

for.end:                                          ; preds = %for.cond
  %kill41 = alloca i64, align 8, !dbg !148
  store i64 0, ptr %kill41, align 8, !dbg !148
    #dbg_declare(ptr %kill41, !131, !DIExpression(), !149)
  %xm.ptr42 = inttoptr i64 %payload27 to ptr, !dbg !148
  %fget43 = call i64 @CallMirInstr.__field_get_has_dest(ptr %xm.ptr42), !dbg !148
  %cond = trunc i64 %fget43 to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

then:                                             ; preds = %for.end
  %xm.ptr44 = inttoptr i64 %payload27 to ptr, !dbg !150
  %fget45 = call i64 @CallMirInstr.__field_get_dest(ptr %xm.ptr44), !dbg !150
  %num_locals46 = load i64, ptr %num_locals, align 8, !dbg !150
  %a.ptr47 = inttoptr i64 %fget45 to ptr, !dbg !150
  %call48 = call i64 @place_write(ptr %a.ptr47, i64 %num_locals46), !dbg !150
  store i64 %call48, ptr %kill41, align 8, !dbg !150
  %gen49 = load i64, ptr %gen28, align 8, !dbg !151
  %xm.ptr50 = inttoptr i64 %payload27 to ptr, !dbg !151
  %fget51 = call i64 @CallMirInstr.__field_get_dest(ptr %xm.ptr50), !dbg !151
  %num_locals52 = load i64, ptr %num_locals, align 8, !dbg !151
  %a.ptr53 = inttoptr i64 %fget51 to ptr, !dbg !151
  %call54 = call i64 @proj_reads(ptr %a.ptr53, i64 %num_locals52), !dbg !151
  %or55 = or i64 %gen49, %call54, !dbg !151
  store i64 %or55, ptr %gen28, align 8, !dbg !151
  br label %merge, !dbg !151

else:                                             ; preds = %for.end
  br label %merge, !dbg !151

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or55, %then ], [ 0, %else ], !dbg !151
  %struct56 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %gen57 = load i64, ptr %gen28, align 8, !dbg !146
  %field58 = getelementptr inbounds nuw { i64, i64 }, ptr %struct56, i32 0, i32 0, !dbg !146
  store i64 %gen57, ptr %field58, align 8, !dbg !146
  %kill59 = load i64, ptr %kill41, align 8, !dbg !146
  %field60 = getelementptr inbounds nuw { i64, i64 }, ptr %struct56, i32 0, i32 1, !dbg !146
  store i64 %kill59, ptr %field60, align 8, !dbg !146
  %struct.i6461 = ptrtoint ptr %struct56 to i64, !dbg !146
  ret i64 %struct.i6461, !dbg !146

match.arm62:                                      ; preds = %match.next24
  %subj.ptr269 = inttoptr i64 %fget to ptr, !dbg !146
  %pay.ptr70 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr269, i32 0, i32 1, !dbg !146
  %payload71 = load i64, ptr %pay.ptr70, align 8, !dbg !146
  %xm.ptr72 = inttoptr i64 %payload71 to ptr, !dbg !152
  %fget73 = call i64 @DropMirInstr.__field_get_place(ptr %xm.ptr72), !dbg !152
  %num_locals74 = load i64, ptr %num_locals, align 8, !dbg !152
  %a.ptr75 = inttoptr i64 %fget73 to ptr, !dbg !152
  %call76 = call i64 @op_reads_place(ptr %a.ptr75, i64 %num_locals74), !dbg !152
  %gen77 = alloca i64, align 8, !dbg !152
  store i64 %call76, ptr %gen77, align 8, !dbg !152
    #dbg_declare(ptr %gen77, !132, !DIExpression(), !153)
  %struct78 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !154
  %field79 = getelementptr inbounds nuw { i64, i64 }, ptr %struct78, i32 0, i32 0, !dbg !154
  store i64 %call76, ptr %field79, align 8, !dbg !154
  %field80 = getelementptr inbounds nuw { i64, i64 }, ptr %struct78, i32 0, i32 1, !dbg !154
  store i64 0, ptr %field80, align 8, !dbg !154
  %struct.i6481 = ptrtoint ptr %struct78 to i64, !dbg !154
  ret i64 %struct.i6481, !dbg !154

match.next68:                                     ; preds = %match.next24
  %ctor.ptr83 = call ptr @MirInstr.Phi(), !dbg !154
  %ctag.ptr84 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr83, i32 0, i32 0, !dbg !154
  %ctag.i885 = load i8, ptr %ctag.ptr84, align 1, !dbg !154
  %ctag86 = zext i8 %ctag.i885 to i64, !dbg !154
  %match.cmp87 = icmp eq i64 %tag, %ctag86, !dbg !154
  br i1 %match.cmp87, label %match.arm82, label %match.end, !dbg !154

match.arm82:                                      ; preds = %match.next68
  %subj.ptr288 = inttoptr i64 %fget to ptr, !dbg !154
  %pay.ptr89 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr288, i32 0, i32 1, !dbg !154
  %payload90 = load i64, ptr %pay.ptr89, align 8, !dbg !154
  %gen91 = alloca i64, align 8, !dbg !155
  store i64 0, ptr %gen91, align 8, !dbg !155
    #dbg_declare(ptr %gen91, !133, !DIExpression(), !156)
  %xm.ptr92 = inttoptr i64 %payload90 to ptr, !dbg !157
  %fget93 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr92), !dbg !157
  %call94 = call i64 @List.len(i64 %fget93), !dbg !157
  %i95 = alloca i64, align 8, !dbg !157
  store i64 0, ptr %i95, align 8, !dbg !157
  br label %for.cond96, !dbg !157

for.cond96:                                       ; preds = %for.inc98, %match.arm82
  %i100 = load i64, ptr %i95, align 8, !dbg !157
  %cmp101 = icmp slt i64 %i100, %call94, !dbg !157
  br i1 %cmp101, label %for.body97, label %for.end99, !dbg !157

for.body97:                                       ; preds = %for.cond96
  %xm.ptr102 = inttoptr i64 %payload90 to ptr, !dbg !158
  %fget103 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr102), !dbg !158
  %i104 = load i64, ptr %i95, align 8, !dbg !158
  %idx105 = call i64 @List.__index(i64 %fget103, i64 %i104), !dbg !158
  %src = alloca i64, align 8, !dbg !158
  store i64 %idx105, ptr %src, align 8, !dbg !158
    #dbg_declare(ptr %src, !134, !DIExpression(), !159)
  %gen106 = load i64, ptr %gen91, align 8, !dbg !160
  %call107 = call i64 @PhiSourceMirInstr.__field_get_operand(i64 %idx105), !dbg !160
  %num_locals108 = load i64, ptr %num_locals, align 8, !dbg !160
  %a.ptr109 = inttoptr i64 %call107 to ptr, !dbg !160
  %call110 = call i64 @op_reads(ptr %a.ptr109, i64 %num_locals108), !dbg !160
  %or111 = or i64 %gen106, %call110, !dbg !160
  store i64 %or111, ptr %gen91, align 8, !dbg !160
  br label %for.inc98, !dbg !160

for.inc98:                                        ; preds = %for.body97
  %i.cur112 = load i64, ptr %i95, align 8, !dbg !160
  %i.next113 = add i64 %i.cur112, 1, !dbg !160
  store i64 %i.next113, ptr %i95, align 8, !dbg !160
  br label %for.cond96, !dbg !160

for.end99:                                        ; preds = %for.cond96
  %xm.ptr114 = inttoptr i64 %payload90 to ptr, !dbg !161
  %fget115 = call i64 @PhiMirInstr.__field_get_dest(ptr %xm.ptr114), !dbg !161
  %num_locals116 = load i64, ptr %num_locals, align 8, !dbg !161
  %a.ptr117 = inttoptr i64 %fget115 to ptr, !dbg !161
  %call118 = call i64 @place_write(ptr %a.ptr117, i64 %num_locals116), !dbg !161
  %kill119 = alloca i64, align 8, !dbg !161
  store i64 %call118, ptr %kill119, align 8, !dbg !161
    #dbg_declare(ptr %kill119, !135, !DIExpression(), !162)
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !136
  %gen121 = load i64, ptr %gen91, align 8, !dbg !136
  %field122 = getelementptr inbounds nuw { i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !136
  store i64 %gen121, ptr %field122, align 8, !dbg !136
  %field123 = getelementptr inbounds nuw { i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !136
  store i64 %call118, ptr %field123, align 8, !dbg !136
  %struct.i64124 = ptrtoint ptr %struct120 to i64, !dbg !136
  ret i64 %struct.i64124, !dbg !136
}

declare i64 @MirBlock.__field_get_terminator(i64)

define internal i64 @term_gen_kill(ptr %0, i64 %1) !dbg !163 {
entry:
  %term = alloca ptr, align 8, !dbg !136
  store ptr %0, ptr %term, align 8, !dbg !136
  %num_locals = alloca i64, align 8, !dbg !136
  store i64 %1, ptr %num_locals, align 8, !dbg !136
  %term1 = load i64, ptr %term, align 8, !dbg !136
  %xm.ptr = inttoptr i64 %term1 to ptr, !dbg !136
  %fget = call i64 @MirTerminator.__field_get_kind(ptr %xm.ptr), !dbg !136
  %match.res = alloca i64, align 8, !dbg !136
  store i64 0, ptr %match.res, align 8, !dbg !136
  %is.null = icmp eq i64 %fget, 0, !dbg !136
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !136

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !136
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !136
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !136
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !136
  br label %tag.done, !dbg !136

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !136
  br label %tag.done, !dbg !136

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !136
  %ctor.ptr = call ptr @MirTermKind.Branch(), !dbg !136
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !136
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !136
  %ctag = zext i8 %ctag.i8 to i64, !dbg !136
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !136
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !136

match.end:                                        ; preds = %match.next53
  %match.val = load i64, ptr %match.res, align 8, !dbg !166
  ret i64 %match.val, !dbg !166

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !136
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !136
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !136
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !167
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !167
  %fget3 = call i64 @BranchMirTermKind.__field_get_cond(ptr %xm.ptr2), !dbg !167
  %num_locals4 = load i64, ptr %num_locals, align 8, !dbg !167
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !167
  %call = call i64 @op_reads(ptr %a.ptr, i64 %num_locals4), !dbg !167
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !167
  store i64 %call, ptr %field, align 8, !dbg !167
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !167
  store i64 0, ptr %field5, align 8, !dbg !167
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !167
  ret i64 %struct.i64, !dbg !167

match.next:                                       ; preds = %tag.done
  %ctor.ptr7 = call ptr @MirTermKind.Return(), !dbg !167
  %ctag.ptr8 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr7, i32 0, i32 0, !dbg !167
  %ctag.i89 = load i8, ptr %ctag.ptr8, align 1, !dbg !167
  %ctag10 = zext i8 %ctag.i89 to i64, !dbg !167
  %match.cmp11 = icmp eq i64 %tag, %ctag10, !dbg !167
  br i1 %match.cmp11, label %match.arm6, label %match.next12, !dbg !167

match.arm6:                                       ; preds = %match.next
  %subj.ptr213 = inttoptr i64 %fget to ptr, !dbg !167
  %pay.ptr14 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr213, i32 0, i32 1, !dbg !167
  %payload15 = load i64, ptr %pay.ptr14, align 8, !dbg !167
  %gen = alloca i64, align 8, !dbg !168
  store i64 0, ptr %gen, align 8, !dbg !168
    #dbg_declare(ptr %gen, !165, !DIExpression(), !169)
  %xm.ptr16 = inttoptr i64 %payload15 to ptr, !dbg !168
  %fget17 = call i64 @ReturnMirTermKind.__field_get_has_value(ptr %xm.ptr16), !dbg !168
  %cond = trunc i64 %fget17 to i1, !dbg !168
  br i1 %cond, label %then, label %else, !dbg !168

match.next12:                                     ; preds = %match.next
  %ctor.ptr29 = call ptr @MirTermKind.Switch(), !dbg !170
  %ctag.ptr30 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr29, i32 0, i32 0, !dbg !170
  %ctag.i831 = load i8, ptr %ctag.ptr30, align 1, !dbg !170
  %ctag32 = zext i8 %ctag.i831 to i64, !dbg !170
  %match.cmp33 = icmp eq i64 %tag, %ctag32, !dbg !170
  br i1 %match.cmp33, label %match.arm28, label %match.next34, !dbg !170

then:                                             ; preds = %match.arm6
  %xm.ptr18 = inttoptr i64 %payload15 to ptr, !dbg !171
  %fget19 = call i64 @ReturnMirTermKind.__field_get_value(ptr %xm.ptr18), !dbg !171
  %num_locals20 = load i64, ptr %num_locals, align 8, !dbg !171
  %a.ptr21 = inttoptr i64 %fget19 to ptr, !dbg !171
  %call22 = call i64 @op_reads(ptr %a.ptr21, i64 %num_locals20), !dbg !171
  store i64 %call22, ptr %gen, align 8, !dbg !171
  br label %merge, !dbg !171

else:                                             ; preds = %match.arm6
  br label %merge, !dbg !171

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call22, %then ], [ 0, %else ], !dbg !171
  %struct23 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !170
  %gen24 = load i64, ptr %gen, align 8, !dbg !170
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %struct23, i32 0, i32 0, !dbg !170
  store i64 %gen24, ptr %field25, align 8, !dbg !170
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %struct23, i32 0, i32 1, !dbg !170
  store i64 0, ptr %field26, align 8, !dbg !170
  %struct.i6427 = ptrtoint ptr %struct23 to i64, !dbg !170
  ret i64 %struct.i6427, !dbg !170

match.arm28:                                      ; preds = %match.next12
  %subj.ptr235 = inttoptr i64 %fget to ptr, !dbg !170
  %pay.ptr36 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr235, i32 0, i32 1, !dbg !170
  %payload37 = load i64, ptr %pay.ptr36, align 8, !dbg !170
  %struct38 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !172
  %xm.ptr39 = inttoptr i64 %payload37 to ptr, !dbg !172
  %fget40 = call i64 @SwitchMirTermKind.__field_get_discriminant(ptr %xm.ptr39), !dbg !172
  %num_locals41 = load i64, ptr %num_locals, align 8, !dbg !172
  %a.ptr42 = inttoptr i64 %fget40 to ptr, !dbg !172
  %call43 = call i64 @op_reads(ptr %a.ptr42, i64 %num_locals41), !dbg !172
  %field44 = getelementptr inbounds nuw { i64, i64 }, ptr %struct38, i32 0, i32 0, !dbg !172
  store i64 %call43, ptr %field44, align 8, !dbg !172
  %field45 = getelementptr inbounds nuw { i64, i64 }, ptr %struct38, i32 0, i32 1, !dbg !172
  store i64 0, ptr %field45, align 8, !dbg !172
  %struct.i6446 = ptrtoint ptr %struct38 to i64, !dbg !172
  ret i64 %struct.i6446, !dbg !172

match.next34:                                     ; preds = %match.next12
  %ctor.ptr48 = call ptr @MirTermKind.Goto(), !dbg !172
  %ctag.ptr49 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr48, i32 0, i32 0, !dbg !172
  %ctag.i850 = load i8, ptr %ctag.ptr49, align 1, !dbg !172
  %ctag51 = zext i8 %ctag.i850 to i64, !dbg !172
  %match.cmp52 = icmp eq i64 %tag, %ctag51, !dbg !172
  br i1 %match.cmp52, label %match.arm47, label %match.next53, !dbg !172

match.arm47:                                      ; preds = %match.next34
  %subj.ptr254 = inttoptr i64 %fget to ptr, !dbg !172
  %pay.ptr55 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr254, i32 0, i32 1, !dbg !172
  %payload56 = load i64, ptr %pay.ptr55, align 8, !dbg !172
  %struct57 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !173
  %field58 = getelementptr inbounds nuw { i64, i64 }, ptr %struct57, i32 0, i32 0, !dbg !173
  store i64 0, ptr %field58, align 8, !dbg !173
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %struct57, i32 0, i32 1, !dbg !173
  store i64 0, ptr %field59, align 8, !dbg !173
  %struct.i6460 = ptrtoint ptr %struct57 to i64, !dbg !173
  ret i64 %struct.i6460, !dbg !173

match.next53:                                     ; preds = %match.next34
  %ctor.ptr62 = call ptr @MirTermKind.Unreachable(), !dbg !173
  %ctag.ptr63 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr62, i32 0, i32 0, !dbg !173
  %ctag.i864 = load i8, ptr %ctag.ptr63, align 1, !dbg !173
  %ctag65 = zext i8 %ctag.i864 to i64, !dbg !173
  %match.cmp66 = icmp eq i64 %tag, %ctag65, !dbg !173
  br i1 %match.cmp66, label %match.arm61, label %match.end, !dbg !173

match.arm61:                                      ; preds = %match.next53
  %struct67 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !166
  %field68 = getelementptr inbounds nuw { i64, i64 }, ptr %struct67, i32 0, i32 0, !dbg !166
  store i64 0, ptr %field68, align 8, !dbg !166
  %field69 = getelementptr inbounds nuw { i64, i64 }, ptr %struct67, i32 0, i32 1, !dbg !166
  store i64 0, ptr %field69, align 8, !dbg !166
  %struct.i6470 = ptrtoint ptr %struct67 to i64, !dbg !166
  ret i64 %struct.i6470, !dbg !166
}

declare i64 @MirStmt.__field_get_kind(i64)

declare ptr @MirInstr.Assign(i64)

define internal i64 @rval_reads(ptr %0, i64 %1) !dbg !174 {
entry:
  %rv = alloca ptr, align 8, !dbg !177
  store ptr %0, ptr %rv, align 8, !dbg !177
  %n = alloca i64, align 8, !dbg !177
  store i64 %1, ptr %n, align 8, !dbg !177
  %rv1 = load ptr, ptr %rv, align 8, !dbg !177
  %v.i64 = ptrtoint ptr %rv1 to i64, !dbg !177
  %match.res = alloca i64, align 8, !dbg !177
  store i64 0, ptr %match.res, align 8, !dbg !177
  %is.null = icmp eq i64 %v.i64, 0, !dbg !177
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !177

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !177
  %tag.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr, i32 0, i32 0, !dbg !177
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !177
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !177
  br label %tag.done, !dbg !177

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !177
  br label %tag.done, !dbg !177

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !177
  %ctor.ptr = call ptr @MirRVal.Use(), !dbg !177
  %ctag.ptr = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr, i32 0, i32 0, !dbg !177
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !177
  %ctag = zext i8 %ctag.i8 to i64, !dbg !177
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !177
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !177

match.end:                                        ; preds = %match.next57
  %match.val = load i64, ptr %match.res, align 8, !dbg !179
  ret i64 %match.val, !dbg !179

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !177
  %pay.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2, i32 0, i32 1, !dbg !177
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !177
  %n2 = load i64, ptr %n, align 8, !dbg !180
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !180
  %call = call i64 @op_reads(ptr %a.ptr, i64 %n2), !dbg !180
  ret i64 %call, !dbg !180

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @MirRVal.BinaryOp(), !dbg !180
  %ctag.ptr5 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr4, i32 0, i32 0, !dbg !180
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !180
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !180
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !180
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !180

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !180
  %pay.ptr11 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr210, i32 0, i32 1, !dbg !180
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !180
  %xm.ptr = inttoptr i64 %payload12 to ptr, !dbg !181
  %fget = call i64 @BinaryOpMirRVal.__field_get_left(ptr %xm.ptr), !dbg !181
  %n13 = load i64, ptr %n, align 8, !dbg !181
  %a.ptr14 = inttoptr i64 %fget to ptr, !dbg !181
  %call15 = call i64 @op_reads(ptr %a.ptr14, i64 %n13), !dbg !181
  %xm.ptr16 = inttoptr i64 %payload12 to ptr, !dbg !181
  %fget17 = call i64 @BinaryOpMirRVal.__field_get_right(ptr %xm.ptr16), !dbg !181
  %n18 = load i64, ptr %n, align 8, !dbg !181
  %a.ptr19 = inttoptr i64 %fget17 to ptr, !dbg !181
  %call20 = call i64 @op_reads(ptr %a.ptr19, i64 %n18), !dbg !181
  %or = or i64 %call15, %call20, !dbg !181
  ret i64 %or, !dbg !181

match.next9:                                      ; preds = %match.next
  %ctor.ptr22 = call ptr @MirRVal.UnaryOp(), !dbg !181
  %ctag.ptr23 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr22, i32 0, i32 0, !dbg !181
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !181
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !181
  %match.cmp26 = icmp eq i64 %tag, %ctag25, !dbg !181
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !181

match.arm21:                                      ; preds = %match.next9
  %subj.ptr228 = inttoptr i64 %v.i64 to ptr, !dbg !181
  %pay.ptr29 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr228, i32 0, i32 1, !dbg !181
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !181
  %xm.ptr31 = inttoptr i64 %payload30 to ptr, !dbg !182
  %fget32 = call i64 @UnaryOpMirRVal.__field_get_operand(ptr %xm.ptr31), !dbg !182
  %n33 = load i64, ptr %n, align 8, !dbg !182
  %a.ptr34 = inttoptr i64 %fget32 to ptr, !dbg !182
  %call35 = call i64 @op_reads(ptr %a.ptr34, i64 %n33), !dbg !182
  ret i64 %call35, !dbg !182

match.next27:                                     ; preds = %match.next9
  %ctor.ptr37 = call ptr @MirRVal.Ref(), !dbg !182
  %ctag.ptr38 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr37, i32 0, i32 0, !dbg !182
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !182
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !182
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !182
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !182

match.arm36:                                      ; preds = %match.next27
  %subj.ptr243 = inttoptr i64 %v.i64 to ptr, !dbg !182
  %pay.ptr44 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr243, i32 0, i32 1, !dbg !182
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !182
  %xm.ptr46 = inttoptr i64 %payload45 to ptr, !dbg !183
  %fget47 = call i64 @RefMirRVal.__field_get_place(ptr %xm.ptr46), !dbg !183
  %n48 = load i64, ptr %n, align 8, !dbg !183
  %a.ptr49 = inttoptr i64 %fget47 to ptr, !dbg !183
  %call50 = call i64 @op_reads_place(ptr %a.ptr49, i64 %n48), !dbg !183
  ret i64 %call50, !dbg !183

match.next42:                                     ; preds = %match.next27
  %ctor.ptr52 = call ptr @MirRVal.Aggregate(), !dbg !183
  %ctag.ptr53 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr52, i32 0, i32 0, !dbg !183
  %ctag.i854 = load i8, ptr %ctag.ptr53, align 1, !dbg !183
  %ctag55 = zext i8 %ctag.i854 to i64, !dbg !183
  %match.cmp56 = icmp eq i64 %tag, %ctag55, !dbg !183
  br i1 %match.cmp56, label %match.arm51, label %match.next57, !dbg !183

match.arm51:                                      ; preds = %match.next42
  %subj.ptr258 = inttoptr i64 %v.i64 to ptr, !dbg !183
  %pay.ptr59 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr258, i32 0, i32 1, !dbg !183
  %payload60 = load i64, ptr %pay.ptr59, align 8, !dbg !183
  %result = alloca i64, align 8, !dbg !184
  store i64 0, ptr %result, align 8, !dbg !184
    #dbg_declare(ptr %result, !176, !DIExpression(), !185)
  %xm.ptr61 = inttoptr i64 %payload60 to ptr, !dbg !186
  %fget62 = call i64 @AggregateMirRVal.__field_get_operands(ptr %xm.ptr61), !dbg !186
  %call63 = call i64 @List.len(i64 %fget62), !dbg !186
  %i = alloca i64, align 8, !dbg !186
  store i64 0, ptr %i, align 8, !dbg !186
  br label %for.cond, !dbg !186

match.next57:                                     ; preds = %match.next42
  %ctor.ptr75 = call ptr @MirRVal.Cast(), !dbg !187
  %ctag.ptr76 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr75, i32 0, i32 0, !dbg !187
  %ctag.i877 = load i8, ptr %ctag.ptr76, align 1, !dbg !187
  %ctag78 = zext i8 %ctag.i877 to i64, !dbg !187
  %match.cmp79 = icmp eq i64 %tag, %ctag78, !dbg !187
  br i1 %match.cmp79, label %match.arm74, label %match.end, !dbg !187

for.cond:                                         ; preds = %for.inc, %match.arm51
  %i64 = load i64, ptr %i, align 8, !dbg !186
  %cmp = icmp slt i64 %i64, %call63, !dbg !186
  br i1 %cmp, label %for.body, label %for.end, !dbg !186

for.body:                                         ; preds = %for.cond
  %result65 = load i64, ptr %result, align 8, !dbg !188
  %xm.ptr66 = inttoptr i64 %payload60 to ptr, !dbg !188
  %fget67 = call i64 @AggregateMirRVal.__field_get_operands(ptr %xm.ptr66), !dbg !188
  %i68 = load i64, ptr %i, align 8, !dbg !188
  %idx = call i64 @List.__index(i64 %fget67, i64 %i68), !dbg !188
  %n69 = load i64, ptr %n, align 8, !dbg !188
  %a.ptr70 = inttoptr i64 %idx to ptr, !dbg !188
  %call71 = call i64 @op_reads(ptr %a.ptr70, i64 %n69), !dbg !188
  %or72 = or i64 %result65, %call71, !dbg !188
  store i64 %or72, ptr %result, align 8, !dbg !188
  br label %for.inc, !dbg !188

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !188
  %i.next = add i64 %i.cur, 1, !dbg !188
  store i64 %i.next, ptr %i, align 8, !dbg !188
  br label %for.cond, !dbg !188

for.end:                                          ; preds = %for.cond
  %result73 = load i64, ptr %result, align 8, !dbg !187
  ret i64 %result73, !dbg !187

match.arm74:                                      ; preds = %match.next57
  %subj.ptr280 = inttoptr i64 %v.i64 to ptr, !dbg !187
  %pay.ptr81 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr280, i32 0, i32 1, !dbg !187
  %payload82 = load i64, ptr %pay.ptr81, align 8, !dbg !187
  %xm.ptr83 = inttoptr i64 %payload82 to ptr, !dbg !179
  %fget84 = call i64 @CastMirRVal.__field_get_operand(ptr %xm.ptr83), !dbg !179
  %n85 = load i64, ptr %n, align 8, !dbg !179
  %a.ptr86 = inttoptr i64 %fget84 to ptr, !dbg !179
  %call87 = call i64 @op_reads(ptr %a.ptr86, i64 %n85), !dbg !179
  ret i64 %call87, !dbg !179
}

declare i64 @AssignMirInstr.__field_get_value(i64)

define internal i64 @proj_reads(ptr %0, i64 %1) !dbg !189 {
entry:
  %p = alloca ptr, align 8, !dbg !192
  store ptr %0, ptr %p, align 8, !dbg !192
  %n = alloca i64, align 8, !dbg !192
  store i64 %1, ptr %n, align 8, !dbg !192
  %result = alloca i64, align 8, !dbg !196
  store i64 0, ptr %result, align 8, !dbg !196
    #dbg_declare(ptr %result, !191, !DIExpression(), !197)
  %p1 = load i64, ptr %p, align 8, !dbg !198
  %xm.ptr = inttoptr i64 %p1 to ptr, !dbg !198
  %fget = call i64 @PlaceMirOp.__field_get_projections(ptr %xm.ptr), !dbg !198
  %call = call i64 @List.len(i64 %fget), !dbg !198
  %i = alloca i64, align 8, !dbg !198
  store i64 0, ptr %i, align 8, !dbg !198
  br label %for.cond, !dbg !198

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !198
  %cmp = icmp slt i64 %i2, %call, !dbg !198
  br i1 %cmp, label %for.body, label %for.end, !dbg !198

for.body:                                         ; preds = %for.cond
  %p3 = load i64, ptr %p, align 8, !dbg !198
  %xm.ptr4 = inttoptr i64 %p3 to ptr, !dbg !198
  %fget5 = call i64 @PlaceMirOp.__field_get_projections(ptr %xm.ptr4), !dbg !198
  %i6 = load i64, ptr %i, align 8, !dbg !198
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !198
  %match.res = alloca i64, align 8, !dbg !198
  store i64 0, ptr %match.res, align 8, !dbg !198
  %is.null = icmp eq i64 %idx, 0, !dbg !198
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !198

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !199
  %i.next = add i64 %i.cur, 1, !dbg !199
  store i64 %i.next, ptr %i, align 8, !dbg !199
  br label %for.cond, !dbg !199

for.end:                                          ; preds = %for.cond
  %result27 = load i64, ptr %result, align 8, !dbg !200
  ret i64 %result27, !dbg !200

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !198
  %tag.ptr = getelementptr inbounds nuw %MirProj, ptr %subj.ptr, i32 0, i32 0, !dbg !198
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !198
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !198
  br label %tag.done, !dbg !198

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !198
  br label %tag.done, !dbg !198

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !198
  %ctor.ptr = call ptr @MirProj.Index(), !dbg !198
  %ctag.ptr = getelementptr inbounds nuw %MirProj, ptr %ctor.ptr, i32 0, i32 0, !dbg !198
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !198
  %ctag = zext i8 %ctag.i8 to i64, !dbg !198
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !198
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !198

match.end:                                        ; preds = %match.arm21, %match.next17, %match.arm11, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !199
  br label %for.inc, !dbg !199

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !198
  %pay.ptr = getelementptr inbounds nuw %MirProj, ptr %subj.ptr2, i32 0, i32 1, !dbg !198
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !198
  %result7 = load i64, ptr %result, align 8, !dbg !199
  %xm.ptr8 = inttoptr i64 %payload to ptr, !dbg !199
  %fget9 = call i64 @IndexMirProj.__field_get_index_local(ptr %xm.ptr8), !dbg !199
  %call10 = call i64 @add_bit(i64 %result7, i64 %fget9), !dbg !199
  store i64 %call10, ptr %result, align 8, !dbg !199
  store i64 %call10, ptr %match.res, align 8, !dbg !199
  br label %match.end, !dbg !199

match.next:                                       ; preds = %tag.done
  %ctor.ptr12 = call ptr @MirProj.Field(), !dbg !199
  %ctag.ptr13 = getelementptr inbounds nuw %MirProj, ptr %ctor.ptr12, i32 0, i32 0, !dbg !199
  %ctag.i814 = load i8, ptr %ctag.ptr13, align 1, !dbg !199
  %ctag15 = zext i8 %ctag.i814 to i64, !dbg !199
  %match.cmp16 = icmp eq i64 %tag, %ctag15, !dbg !199
  br i1 %match.cmp16, label %match.arm11, label %match.next17, !dbg !199

match.arm11:                                      ; preds = %match.next
  %subj.ptr218 = inttoptr i64 %idx to ptr, !dbg !199
  %pay.ptr19 = getelementptr inbounds nuw %MirProj, ptr %subj.ptr218, i32 0, i32 1, !dbg !199
  %payload20 = load i64, ptr %pay.ptr19, align 8, !dbg !199
  br label %match.end, !dbg !199

match.next17:                                     ; preds = %match.next
  %ctor.ptr22 = call ptr @MirProj.Deref(), !dbg !199
  %ctag.ptr23 = getelementptr inbounds nuw %MirProj, ptr %ctor.ptr22, i32 0, i32 0, !dbg !199
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !199
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !199
  %match.cmp26 = icmp eq i64 %tag, %ctag25, !dbg !199
  br i1 %match.cmp26, label %match.arm21, label %match.end, !dbg !199

match.arm21:                                      ; preds = %match.next17
  br label %match.end, !dbg !199
}

declare i64 @AssignMirInstr.__field_get_dest(i64)

define internal i64 @place_write(ptr %0, i64 %1) !dbg !178 {
entry:
  %p = alloca ptr, align 8, !dbg !200
  store ptr %0, ptr %p, align 8, !dbg !200
  %n = alloca i64, align 8, !dbg !200
  store i64 %1, ptr %n, align 8, !dbg !200
  %p1 = load i64, ptr %p, align 8, !dbg !200
  %xm.ptr = inttoptr i64 %p1 to ptr, !dbg !200
  %fget = call i64 @PlaceMirOp.__field_get_projections(ptr %xm.ptr), !dbg !200
  %call = call i64 @List.len(i64 %fget), !dbg !200
  %eq = icmp eq i64 %call, 0, !dbg !200
  %eq.i64 = zext i1 %eq to i64, !dbg !200
  %cond = trunc i64 %eq.i64 to i1, !dbg !200
  br i1 %cond, label %then, label %else, !dbg !200

then:                                             ; preds = %entry
  %p2 = load i64, ptr %p, align 8, !dbg !201
  %xm.ptr3 = inttoptr i64 %p2 to ptr, !dbg !201
  %fget4 = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr3), !dbg !201
  %call5 = call i64 @add_bit(i64 0, i64 %fget4), !dbg !201
  ret i64 %call5, !dbg !201

else:                                             ; preds = %entry
  br label %merge, !dbg !201

merge:                                            ; preds = %else
  ret i64 0, !dbg !177
}

declare ptr @MirInstr.Call(i64)

declare i64 @CallMirInstr.__field_get_args(i64)

define internal i64 @op_reads(ptr %0, i64 %1) !dbg !202 {
entry:
  %op = alloca ptr, align 8, !dbg !166
  store ptr %0, ptr %op, align 8, !dbg !166
  %n = alloca i64, align 8, !dbg !166
  store i64 %1, ptr %n, align 8, !dbg !166
  %op1 = load ptr, ptr %op, align 8, !dbg !166
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !166
  %match.res = alloca i64, align 8, !dbg !166
  store i64 0, ptr %match.res, align 8, !dbg !166
  %is.null = icmp eq i64 %v.i64, 0, !dbg !166
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !166

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !166
  %tag.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr, i32 0, i32 0, !dbg !166
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !166
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !166
  br label %tag.done, !dbg !166

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !166
  br label %tag.done, !dbg !166

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !166
  %ctor.ptr = call ptr @MirOp.Place(), !dbg !166
  %ctag.ptr = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr, i32 0, i32 0, !dbg !166
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !166
  %ctag = zext i8 %ctag.i8 to i64, !dbg !166
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !166
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !166

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !203
  ret i64 %match.val, !dbg !203

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !166
  %pay.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr2, i32 0, i32 1, !dbg !166
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !166
  %n2 = load i64, ptr %n, align 8, !dbg !204
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !204
  %call = call i64 @op_reads_place(ptr %a.ptr, i64 %n2), !dbg !204
  ret i64 %call, !dbg !204

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @MirOp.Constant(), !dbg !204
  %ctag.ptr5 = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr4, i32 0, i32 0, !dbg !204
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !204
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !204
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !204
  br i1 %match.cmp8, label %match.arm3, label %match.end, !dbg !204

match.arm3:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !204
  %pay.ptr10 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr29, i32 0, i32 1, !dbg !204
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !204
  ret i64 0, !dbg !203
}

declare i64 @CallMirInstr.__field_get_has_dest(i64)

declare i64 @CallMirInstr.__field_get_dest(i64)

declare ptr @MirInstr.Drop(i64)

define internal i64 @op_reads_place(ptr %0, i64 %1) !dbg !193 {
entry:
  %p = alloca ptr, align 8, !dbg !203
  store ptr %0, ptr %p, align 8, !dbg !203
  %n = alloca i64, align 8, !dbg !203
  store i64 %1, ptr %n, align 8, !dbg !203
  %result = alloca i64, align 8, !dbg !205
  %p1 = load i64, ptr %p, align 8, !dbg !205
  %xm.ptr = inttoptr i64 %p1 to ptr, !dbg !205
  %fget = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr), !dbg !205
  %call = call i64 @add_bit(i64 0, i64 %fget), !dbg !205
  store i64 %call, ptr %result, align 8, !dbg !205
    #dbg_declare(ptr %result, !195, !DIExpression(), !206)
  %result2 = load i64, ptr %result, align 8, !dbg !207
  %p3 = load i64, ptr %p, align 8, !dbg !207
  %n4 = load i64, ptr %n, align 8, !dbg !207
  %a.ptr = inttoptr i64 %p3 to ptr, !dbg !207
  %call5 = call i64 @proj_reads(ptr %a.ptr, i64 %n4), !dbg !207
  %or = or i64 %result2, %call5, !dbg !207
  store i64 %or, ptr %result, align 8, !dbg !207
  %result6 = load i64, ptr %result, align 8, !dbg !192
  ret i64 %result6, !dbg !192
}

declare i64 @DropMirInstr.__field_get_place(i64)

declare ptr @MirInstr.Phi(i64)

declare i64 @PhiMirInstr.__field_get_sources(i64)

declare i64 @PhiSourceMirInstr.__field_get_operand(i64)

declare i64 @PhiMirInstr.__field_get_dest(i64)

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

declare ptr @MirOp.Constant(i64)

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare i64 @PlaceMirOp.__field_get_projections(i64)

declare ptr @MirProj.Index(i64)

declare i64 @IndexMirProj.__field_get_index_local(i64)

declare ptr @MirProj.Field(i64)

declare i64 @MirProj.Deref()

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

define i64 @UseDefInfo.__field_get_num_locals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !179
  %num_locals = load i64, ptr %f.ptr, align 8, !dbg !179
  ret i64 %num_locals, !dbg !179
}

define i64 @UseDefInfo.__field_set_num_locals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !179
  store i64 %1, ptr %f.ptr, align 8, !dbg !179
  ret i64 0, !dbg !179
}

define i64 @UseDefInfo.__field_get_def_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !179
  %def_block = load i64, ptr %f.ptr, align 8, !dbg !179
  ret i64 %def_block, !dbg !179
}

define i64 @UseDefInfo.__field_set_def_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !179
  store i64 %1, ptr %f.ptr, align 8, !dbg !179
  ret i64 0, !dbg !179
}

define i64 @UseDefInfo.__field_get_def_stmt(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !179
  %def_stmt = load i64, ptr %f.ptr, align 8, !dbg !179
  ret i64 %def_stmt, !dbg !179
}

define i64 @UseDefInfo.__field_set_def_stmt(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !179
  store i64 %1, ptr %f.ptr, align 8, !dbg !179
  ret i64 0, !dbg !179
}

define i64 @UseDefInfo.__field_get_use_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !179
  %use_count = load i64, ptr %f.ptr, align 8, !dbg !179
  ret i64 %use_count, !dbg !179
}

define i64 @UseDefInfo.__field_set_use_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !179
  store i64 %1, ptr %f.ptr, align 8, !dbg !179
  ret i64 0, !dbg !179
}

define ptr @compute_use_def(ptr %0) !dbg !208 {
entry:
  %body = alloca ptr, align 8, !dbg !179
  store ptr %0, ptr %body, align 8, !dbg !179
  %body1 = load i64, ptr %body, align 8, !dbg !222
  %xm.ptr = inttoptr i64 %body1 to ptr, !dbg !222
  %fget = call i64 @MirBody.__field_get_locals(ptr %xm.ptr), !dbg !222
  %call = call i64 @List.len(i64 %fget), !dbg !222
  %num_locals = alloca i64, align 8, !dbg !222
  store i64 %call, ptr %num_locals, align 8, !dbg !222
    #dbg_declare(ptr %num_locals, !210, !DIExpression(), !223)
  %body2 = load i64, ptr %body, align 8, !dbg !224
  %xm.ptr3 = inttoptr i64 %body2 to ptr, !dbg !224
  %fget4 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr3), !dbg !224
  %call5 = call i64 @List.len(i64 %fget4), !dbg !224
  %sentinel = alloca i64, align 8, !dbg !224
  store i64 %call5, ptr %sentinel, align 8, !dbg !224
    #dbg_declare(ptr %sentinel, !211, !DIExpression(), !225)
  %def_block = alloca i64, align 8, !dbg !226
  %call6 = call i64 @List.new(), !dbg !226
  store i64 %call6, ptr %def_block, align 8, !dbg !226
    #dbg_declare(ptr %def_block, !212, !DIExpression(), !227)
  %def_stmt = alloca i64, align 8, !dbg !228
  %call7 = call i64 @List.new(), !dbg !228
  store i64 %call7, ptr %def_stmt, align 8, !dbg !228
    #dbg_declare(ptr %def_stmt, !213, !DIExpression(), !229)
  %use_count = alloca i64, align 8, !dbg !230
  %call8 = call i64 @List.new(), !dbg !230
  store i64 %call8, ptr %use_count, align 8, !dbg !230
    #dbg_declare(ptr %use_count, !214, !DIExpression(), !231)
  %i = alloca i64, align 8, !dbg !232
  store i64 0, ptr %i, align 8, !dbg !232
  br label %for.cond, !dbg !232

for.cond:                                         ; preds = %for.inc, %entry
  %i9 = load i64, ptr %i, align 8, !dbg !232
  %cmp = icmp slt i64 %i9, %call, !dbg !232
  br i1 %cmp, label %for.body, label %for.end, !dbg !232

for.body:                                         ; preds = %for.cond
  %def_block10 = load i64, ptr %def_block, align 8, !dbg !232
  %call11 = call i64 @List.push(i64 %def_block10, i64 %call5), !dbg !232
  %def_stmt12 = load i64, ptr %def_stmt, align 8, !dbg !232
  %call13 = call i64 @List.push(i64 %def_stmt12, i64 0), !dbg !232
  %use_count14 = load i64, ptr %use_count, align 8, !dbg !232
  %call15 = call i64 @List.push(i64 %use_count14, i64 0), !dbg !232
  br label %for.inc, !dbg !232

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !232
  %i.next = add i64 %i.cur, 1, !dbg !232
  store i64 %i.next, ptr %i, align 8, !dbg !232
  br label %for.cond, !dbg !232

for.end:                                          ; preds = %for.cond
  %body16 = load i64, ptr %body, align 8, !dbg !233
  %xm.ptr17 = inttoptr i64 %body16 to ptr, !dbg !233
  %fget18 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr17), !dbg !233
  %call19 = call i64 @List.len(i64 %fget18), !dbg !233
  %bid = alloca i64, align 8, !dbg !233
  store i64 0, ptr %bid, align 8, !dbg !233
  br label %for.cond20, !dbg !233

for.cond20:                                       ; preds = %for.inc22, %for.end
  %i24 = load i64, ptr %bid, align 8, !dbg !233
  %cmp25 = icmp slt i64 %i24, %call19, !dbg !233
  br i1 %cmp25, label %for.body21, label %for.end23, !dbg !233

for.body21:                                       ; preds = %for.cond20
  %body26 = load i64, ptr %body, align 8, !dbg !234
  %xm.ptr27 = inttoptr i64 %body26 to ptr, !dbg !234
  %fget28 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr27), !dbg !234
  %bid29 = load i64, ptr %bid, align 8, !dbg !234
  %idx = call i64 @List.__index(i64 %fget28, i64 %bid29), !dbg !234
  %blk = alloca i64, align 8, !dbg !234
  store i64 %idx, ptr %blk, align 8, !dbg !234
    #dbg_declare(ptr %blk, !215, !DIExpression(), !235)
  %call30 = call i64 @MirBlock.__field_get_stmts(i64 %idx), !dbg !236
  %blk_stmts = alloca i64, align 8, !dbg !236
  store i64 %call30, ptr %blk_stmts, align 8, !dbg !236
    #dbg_declare(ptr %blk_stmts, !216, !DIExpression(), !237)
  %call31 = call i64 @List.len(i64 %call30), !dbg !238
  %si = alloca i64, align 8, !dbg !238
  store i64 0, ptr %si, align 8, !dbg !238
  br label %for.cond32, !dbg !238

for.inc22:                                        ; preds = %for.end106
  %i.cur128 = load i64, ptr %bid, align 8, !dbg !239
  %i.next129 = add i64 %i.cur128, 1, !dbg !239
  store i64 %i.next129, ptr %bid, align 8, !dbg !239
  br label %for.cond20, !dbg !239

for.end23:                                        ; preds = %for.cond20
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !240
  store i64 %call, ptr %field, align 8, !dbg !240
  %def_block130 = load i64, ptr %def_block, align 8, !dbg !240
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !240
  store i64 %def_block130, ptr %field131, align 8, !dbg !240
  %def_stmt132 = load i64, ptr %def_stmt, align 8, !dbg !240
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !240
  store i64 %def_stmt132, ptr %field133, align 8, !dbg !240
  %use_count134 = load i64, ptr %use_count, align 8, !dbg !240
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !240
  store i64 %use_count134, ptr %field135, align 8, !dbg !240
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !240
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !240
  ret ptr %ret.ptr, !dbg !240

for.cond32:                                       ; preds = %for.inc34, %for.body21
  %i36 = load i64, ptr %si, align 8, !dbg !238
  %cmp37 = icmp slt i64 %i36, %call31, !dbg !238
  br i1 %cmp37, label %for.body33, label %for.end35, !dbg !238

for.body33:                                       ; preds = %for.cond32
  %si38 = load i64, ptr %si, align 8, !dbg !241
  %idx39 = call i64 @List.__index(i64 %call30, i64 %si38), !dbg !241
  %stmt = alloca i64, align 8, !dbg !241
  store i64 %idx39, ptr %stmt, align 8, !dbg !241
    #dbg_declare(ptr %stmt, !217, !DIExpression(), !242)
  %a.ptr = inttoptr i64 %idx39 to ptr, !dbg !243
  %call40 = call i64 @stmt_defs(ptr %a.ptr), !dbg !243
  %kill = alloca i64, align 8, !dbg !243
  store i64 %call40, ptr %kill, align 8, !dbg !243
    #dbg_declare(ptr %kill, !218, !DIExpression(), !244)
  %lid = alloca i64, align 8, !dbg !245
  store i64 0, ptr %lid, align 8, !dbg !245
  br label %for.cond41, !dbg !245

for.inc34:                                        ; preds = %for.end76
  %i.cur97 = load i64, ptr %si, align 8, !dbg !246
  %i.next98 = add i64 %i.cur97, 1, !dbg !246
  store i64 %i.next98, ptr %si, align 8, !dbg !246
  br label %for.cond32, !dbg !246

for.end35:                                        ; preds = %for.cond32
  %call99 = call i64 @MirBlock.__field_get_terminator(i64 %idx), !dbg !247
  %blk_term = alloca i64, align 8, !dbg !247
  store i64 %call99, ptr %blk_term, align 8, !dbg !247
    #dbg_declare(ptr %blk_term, !220, !DIExpression(), !248)
  %a.ptr100 = inttoptr i64 %call99 to ptr, !dbg !249
  %call101 = call i64 @term_uses(ptr %a.ptr100, i64 %call), !dbg !249
  %tgen = alloca i64, align 8, !dbg !249
  store i64 %call101, ptr %tgen, align 8, !dbg !249
    #dbg_declare(ptr %tgen, !221, !DIExpression(), !250)
  %lid102 = alloca i64, align 8, !dbg !251
  store i64 0, ptr %lid102, align 8, !dbg !251
  br label %for.cond103, !dbg !251

for.cond41:                                       ; preds = %for.inc43, %for.body33
  %i45 = load i64, ptr %lid, align 8, !dbg !245
  %cmp46 = icmp slt i64 %i45, %call, !dbg !245
  br i1 %cmp46, label %for.body42, label %for.end44, !dbg !245

for.body42:                                       ; preds = %for.cond41
  %lid47 = load i64, ptr %lid, align 8, !dbg !245
  %call48 = call i1 @has_bit(i64 %call40, i64 %lid47), !dbg !245
  %p.nat = zext i1 %call48 to i64, !dbg !245
  %cond = trunc i64 %p.nat to i1, !dbg !245
  br i1 %cond, label %then, label %else, !dbg !245

for.inc43:                                        ; preds = %merge
  %i.cur68 = load i64, ptr %lid, align 8, !dbg !252
  %i.next69 = add i64 %i.cur68, 1, !dbg !252
  store i64 %i.next69, ptr %lid, align 8, !dbg !252
  br label %for.cond41, !dbg !252

for.end44:                                        ; preds = %for.cond41
  %a.ptr70 = inttoptr i64 %idx39 to ptr, !dbg !253
  %call71 = call i64 @stmt_uses(ptr %a.ptr70, i64 %call), !dbg !253
  %gen = alloca i64, align 8, !dbg !253
  store i64 %call71, ptr %gen, align 8, !dbg !253
    #dbg_declare(ptr %gen, !219, !DIExpression(), !254)
  %lid72 = alloca i64, align 8, !dbg !255
  store i64 0, ptr %lid72, align 8, !dbg !255
  br label %for.cond73, !dbg !255

then:                                             ; preds = %for.body42
  %def_block49 = load i64, ptr %def_block, align 8, !dbg !245
  %lid50 = load i64, ptr %lid, align 8, !dbg !245
  %idx51 = call i64 @List.__index(i64 %def_block49, i64 %lid50), !dbg !245
  %eq = icmp eq i64 %idx51, %call5, !dbg !245
  %eq.i64 = zext i1 %eq to i64, !dbg !245
  %cond52 = trunc i64 %eq.i64 to i1, !dbg !245
  br i1 %cond52, label %then53, label %else54, !dbg !245

else:                                             ; preds = %for.body42
  br label %merge, !dbg !252

merge:                                            ; preds = %else, %merge55
  %ifval67 = phi i64 [ %ifval, %merge55 ], [ 0, %else ], !dbg !252
  br label %for.inc43, !dbg !252

then53:                                           ; preds = %then
  %def_block56 = load i64, ptr %def_block, align 8, !dbg !256
  %lid57 = load i64, ptr %lid, align 8, !dbg !256
  %bid58 = load i64, ptr %bid, align 8, !dbg !256
  %a.ptr59 = inttoptr i64 %def_block56 to ptr, !dbg !256
  %call60 = call ptr @set_u64(ptr %a.ptr59, i64 %lid57, i64 %bid58, i64 %call), !dbg !256
  %r.nat = ptrtoint ptr %call60 to i64, !dbg !256
  store i64 %r.nat, ptr %def_block, align 8, !dbg !256
  %def_stmt61 = load i64, ptr %def_stmt, align 8, !dbg !252
  %lid62 = load i64, ptr %lid, align 8, !dbg !252
  %si63 = load i64, ptr %si, align 8, !dbg !252
  %a.ptr64 = inttoptr i64 %def_stmt61 to ptr, !dbg !252
  %call65 = call ptr @set_u64(ptr %a.ptr64, i64 %lid62, i64 %si63, i64 %call), !dbg !252
  %r.nat66 = ptrtoint ptr %call65 to i64, !dbg !252
  store i64 %r.nat66, ptr %def_stmt, align 8, !dbg !252
  br label %merge55, !dbg !252

else54:                                           ; preds = %then
  br label %merge55, !dbg !252

merge55:                                          ; preds = %else54, %then53
  %ifval = phi i64 [ %r.nat66, %then53 ], [ 0, %else54 ], !dbg !252
  br label %merge, !dbg !252

for.cond73:                                       ; preds = %for.inc75, %for.end44
  %i77 = load i64, ptr %lid72, align 8, !dbg !255
  %cmp78 = icmp slt i64 %i77, %call, !dbg !255
  br i1 %cmp78, label %for.body74, label %for.end76, !dbg !255

for.body74:                                       ; preds = %for.cond73
  %lid79 = load i64, ptr %lid72, align 8, !dbg !255
  %call80 = call i1 @has_bit(i64 %call71, i64 %lid79), !dbg !255
  %p.nat81 = zext i1 %call80 to i64, !dbg !255
  %cond82 = trunc i64 %p.nat81 to i1, !dbg !255
  br i1 %cond82, label %then83, label %else84, !dbg !255

for.inc75:                                        ; preds = %merge85
  %i.cur95 = load i64, ptr %lid72, align 8, !dbg !246
  %i.next96 = add i64 %i.cur95, 1, !dbg !246
  store i64 %i.next96, ptr %lid72, align 8, !dbg !246
  br label %for.cond73, !dbg !246

for.end76:                                        ; preds = %for.cond73
  br label %for.inc34, !dbg !246

then83:                                           ; preds = %for.body74
  %use_count86 = load i64, ptr %use_count, align 8, !dbg !246
  %lid87 = load i64, ptr %lid72, align 8, !dbg !246
  %use_count88 = load i64, ptr %use_count, align 8, !dbg !246
  %lid89 = load i64, ptr %lid72, align 8, !dbg !246
  %idx90 = call i64 @List.__index(i64 %use_count88, i64 %lid89), !dbg !246
  %add = add i64 %idx90, 1, !dbg !246
  %a.ptr91 = inttoptr i64 %use_count86 to ptr, !dbg !246
  %call92 = call ptr @set_u64(ptr %a.ptr91, i64 %lid87, i64 %add, i64 %call), !dbg !246
  %r.nat93 = ptrtoint ptr %call92 to i64, !dbg !246
  store i64 %r.nat93, ptr %use_count, align 8, !dbg !246
  br label %merge85, !dbg !246

else84:                                           ; preds = %for.body74
  br label %merge85, !dbg !246

merge85:                                          ; preds = %else84, %then83
  %ifval94 = phi i64 [ %r.nat93, %then83 ], [ 0, %else84 ], !dbg !246
  br label %for.inc75, !dbg !246

for.cond103:                                      ; preds = %for.inc105, %for.end35
  %i107 = load i64, ptr %lid102, align 8, !dbg !251
  %cmp108 = icmp slt i64 %i107, %call, !dbg !251
  br i1 %cmp108, label %for.body104, label %for.end106, !dbg !251

for.body104:                                      ; preds = %for.cond103
  %lid109 = load i64, ptr %lid102, align 8, !dbg !251
  %call110 = call i1 @has_bit(i64 %call101, i64 %lid109), !dbg !251
  %p.nat111 = zext i1 %call110 to i64, !dbg !251
  %cond112 = trunc i64 %p.nat111 to i1, !dbg !251
  br i1 %cond112, label %then113, label %else114, !dbg !251

for.inc105:                                       ; preds = %merge115
  %i.cur126 = load i64, ptr %lid102, align 8, !dbg !239
  %i.next127 = add i64 %i.cur126, 1, !dbg !239
  store i64 %i.next127, ptr %lid102, align 8, !dbg !239
  br label %for.cond103, !dbg !239

for.end106:                                       ; preds = %for.cond103
  br label %for.inc22, !dbg !239

then113:                                          ; preds = %for.body104
  %use_count116 = load i64, ptr %use_count, align 8, !dbg !239
  %lid117 = load i64, ptr %lid102, align 8, !dbg !239
  %use_count118 = load i64, ptr %use_count, align 8, !dbg !239
  %lid119 = load i64, ptr %lid102, align 8, !dbg !239
  %idx120 = call i64 @List.__index(i64 %use_count118, i64 %lid119), !dbg !239
  %add121 = add i64 %idx120, 1, !dbg !239
  %a.ptr122 = inttoptr i64 %use_count116 to ptr, !dbg !239
  %call123 = call ptr @set_u64(ptr %a.ptr122, i64 %lid117, i64 %add121, i64 %call), !dbg !239
  %r.nat124 = ptrtoint ptr %call123 to i64, !dbg !239
  store i64 %r.nat124, ptr %use_count, align 8, !dbg !239
  br label %merge115, !dbg !239

else114:                                          ; preds = %for.body104
  br label %merge115, !dbg !239

merge115:                                         ; preds = %else114, %then113
  %ifval125 = phi i64 [ %r.nat124, %then113 ], [ 0, %else114 ], !dbg !239
  br label %for.inc105, !dbg !239
}

define internal i64 @stmt_defs(ptr %0) !dbg !257 {
entry:
  %stmt = alloca ptr, align 8, !dbg !240
  store ptr %0, ptr %stmt, align 8, !dbg !240
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !240
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !240
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !240
  %match.res = alloca i64, align 8, !dbg !240
  store i64 0, ptr %match.res, align 8, !dbg !240
  %is.null = icmp eq i64 %fget, 0, !dbg !240
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !240

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !240
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !240
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !240
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !240
  br label %tag.done, !dbg !240

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !240
  br label %tag.done, !dbg !240

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !240
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !240
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !240
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !240
  %ctag = zext i8 %ctag.i8 to i64, !dbg !240
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !240
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !240

match.end:                                        ; preds = %match.next26
  %match.val = load i64, ptr %match.res, align 8, !dbg !258
  ret i64 %match.val, !dbg !258

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !240
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !240
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !240
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !259
  %fget3 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr2), !dbg !259
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !259
  %call = call i64 @place_write(ptr %a.ptr, i64 64), !dbg !259
  ret i64 %call, !dbg !259

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @MirInstr.Call(), !dbg !259
  %ctag.ptr6 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !259
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !259
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !259
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !259
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !259

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %fget to ptr, !dbg !259
  %pay.ptr12 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr211, i32 0, i32 1, !dbg !259
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !259
  %xm.ptr14 = inttoptr i64 %payload13 to ptr, !dbg !259
  %fget15 = call i64 @CallMirInstr.__field_get_has_dest(ptr %xm.ptr14), !dbg !259
  %cond = trunc i64 %fget15 to i1, !dbg !259
  br i1 %cond, label %then, label %else, !dbg !259

match.next10:                                     ; preds = %match.next
  %ctor.ptr21 = call ptr @MirInstr.Drop(), !dbg !260
  %ctag.ptr22 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr21, i32 0, i32 0, !dbg !260
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !260
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !260
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !260
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !260

then:                                             ; preds = %match.arm4
  %xm.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !261
  %fget17 = call i64 @CallMirInstr.__field_get_dest(ptr %xm.ptr16), !dbg !261
  %a.ptr18 = inttoptr i64 %fget17 to ptr, !dbg !261
  %call19 = call i64 @place_write(ptr %a.ptr18, i64 64), !dbg !261
  ret i64 %call19, !dbg !261

else:                                             ; preds = %match.arm4
  br label %merge, !dbg !261

merge:                                            ; preds = %else
  ret i64 0, !dbg !260

match.arm20:                                      ; preds = %match.next10
  %subj.ptr227 = inttoptr i64 %fget to ptr, !dbg !260
  %pay.ptr28 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr227, i32 0, i32 1, !dbg !260
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !260
  ret i64 0, !dbg !262

match.next26:                                     ; preds = %match.next10
  %ctor.ptr31 = call ptr @MirInstr.Phi(), !dbg !262
  %ctag.ptr32 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr31, i32 0, i32 0, !dbg !262
  %ctag.i833 = load i8, ptr %ctag.ptr32, align 1, !dbg !262
  %ctag34 = zext i8 %ctag.i833 to i64, !dbg !262
  %match.cmp35 = icmp eq i64 %tag, %ctag34, !dbg !262
  br i1 %match.cmp35, label %match.arm30, label %match.end, !dbg !262

match.arm30:                                      ; preds = %match.next26
  %subj.ptr236 = inttoptr i64 %fget to ptr, !dbg !262
  %pay.ptr37 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr236, i32 0, i32 1, !dbg !262
  %payload38 = load i64, ptr %pay.ptr37, align 8, !dbg !262
  %xm.ptr39 = inttoptr i64 %payload38 to ptr, !dbg !258
  %fget40 = call i64 @PhiMirInstr.__field_get_dest(ptr %xm.ptr39), !dbg !258
  %a.ptr41 = inttoptr i64 %fget40 to ptr, !dbg !258
  %call42 = call i64 @place_write(ptr %a.ptr41, i64 64), !dbg !258
  ret i64 %call42, !dbg !258
}

define i64 @stmt_uses(ptr %0, i64 %1) !dbg !263 {
entry:
  %stmt = alloca ptr, align 8, !dbg !258
  store ptr %0, ptr %stmt, align 8, !dbg !258
  %n = alloca i64, align 8, !dbg !258
  store i64 %1, ptr %n, align 8, !dbg !258
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !258
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !258
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !258
  %match.res = alloca i64, align 8, !dbg !258
  store i64 0, ptr %match.res, align 8, !dbg !258
  %is.null = icmp eq i64 %fget, 0, !dbg !258
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !258

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !258
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !258
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !258
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !258
  br label %tag.done, !dbg !258

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !258
  br label %tag.done, !dbg !258

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !258
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !258
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !258
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !258
  %ctag = zext i8 %ctag.i8 to i64, !dbg !258
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !258
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !258

match.end:                                        ; preds = %match.next48
  %match.val = load i64, ptr %match.res, align 8, !dbg !268
  ret i64 %match.val, !dbg !268

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !258
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !258
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !258
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !269
  %fget3 = call i64 @AssignMirInstr.__field_get_value(ptr %xm.ptr2), !dbg !269
  %n4 = load i64, ptr %n, align 8, !dbg !269
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !269
  %call = call i64 @rval_reads(ptr %a.ptr, i64 %n4), !dbg !269
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !269
  %fget6 = call i64 @AssignMirInstr.__field_get_dest(ptr %xm.ptr5), !dbg !269
  %n7 = load i64, ptr %n, align 8, !dbg !269
  %a.ptr8 = inttoptr i64 %fget6 to ptr, !dbg !269
  %call9 = call i64 @proj_reads(ptr %a.ptr8, i64 %n7), !dbg !269
  %or = or i64 %call, %call9, !dbg !269
  ret i64 %or, !dbg !269

match.next:                                       ; preds = %tag.done
  %ctor.ptr11 = call ptr @MirInstr.Call(), !dbg !269
  %ctag.ptr12 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr11, i32 0, i32 0, !dbg !269
  %ctag.i813 = load i8, ptr %ctag.ptr12, align 1, !dbg !269
  %ctag14 = zext i8 %ctag.i813 to i64, !dbg !269
  %match.cmp15 = icmp eq i64 %tag, %ctag14, !dbg !269
  br i1 %match.cmp15, label %match.arm10, label %match.next16, !dbg !269

match.arm10:                                      ; preds = %match.next
  %subj.ptr217 = inttoptr i64 %fget to ptr, !dbg !269
  %pay.ptr18 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr217, i32 0, i32 1, !dbg !269
  %payload19 = load i64, ptr %pay.ptr18, align 8, !dbg !269
  %result = alloca i64, align 8, !dbg !270
  store i64 0, ptr %result, align 8, !dbg !270
    #dbg_declare(ptr %result, !265, !DIExpression(), !271)
  %xm.ptr20 = inttoptr i64 %payload19 to ptr, !dbg !272
  %fget21 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr20), !dbg !272
  %call22 = call i64 @List.len(i64 %fget21), !dbg !272
  %i = alloca i64, align 8, !dbg !272
  store i64 0, ptr %i, align 8, !dbg !272
  br label %for.cond, !dbg !272

match.next16:                                     ; preds = %match.next
  %ctor.ptr43 = call ptr @MirInstr.Drop(), !dbg !273
  %ctag.ptr44 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr43, i32 0, i32 0, !dbg !273
  %ctag.i845 = load i8, ptr %ctag.ptr44, align 1, !dbg !273
  %ctag46 = zext i8 %ctag.i845 to i64, !dbg !273
  %match.cmp47 = icmp eq i64 %tag, %ctag46, !dbg !273
  br i1 %match.cmp47, label %match.arm42, label %match.next48, !dbg !273

for.cond:                                         ; preds = %for.inc, %match.arm10
  %i23 = load i64, ptr %i, align 8, !dbg !272
  %cmp = icmp slt i64 %i23, %call22, !dbg !272
  br i1 %cmp, label %for.body, label %for.end, !dbg !272

for.body:                                         ; preds = %for.cond
  %result24 = load i64, ptr %result, align 8, !dbg !274
  %xm.ptr25 = inttoptr i64 %payload19 to ptr, !dbg !274
  %fget26 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr25), !dbg !274
  %i27 = load i64, ptr %i, align 8, !dbg !274
  %idx = call i64 @List.__index(i64 %fget26, i64 %i27), !dbg !274
  %n28 = load i64, ptr %n, align 8, !dbg !274
  %a.ptr29 = inttoptr i64 %idx to ptr, !dbg !274
  %call30 = call i64 @op_reads(ptr %a.ptr29, i64 %n28), !dbg !274
  %or31 = or i64 %result24, %call30, !dbg !274
  store i64 %or31, ptr %result, align 8, !dbg !274
  br label %for.inc, !dbg !274

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !274
  %i.next = add i64 %i.cur, 1, !dbg !274
  store i64 %i.next, ptr %i, align 8, !dbg !274
  br label %for.cond, !dbg !274

for.end:                                          ; preds = %for.cond
  %xm.ptr32 = inttoptr i64 %payload19 to ptr, !dbg !274
  %fget33 = call i64 @CallMirInstr.__field_get_has_dest(ptr %xm.ptr32), !dbg !274
  %cond = trunc i64 %fget33 to i1, !dbg !274
  br i1 %cond, label %then, label %else, !dbg !274

then:                                             ; preds = %for.end
  %result34 = load i64, ptr %result, align 8, !dbg !275
  %xm.ptr35 = inttoptr i64 %payload19 to ptr, !dbg !275
  %fget36 = call i64 @CallMirInstr.__field_get_dest(ptr %xm.ptr35), !dbg !275
  %n37 = load i64, ptr %n, align 8, !dbg !275
  %a.ptr38 = inttoptr i64 %fget36 to ptr, !dbg !275
  %call39 = call i64 @proj_reads(ptr %a.ptr38, i64 %n37), !dbg !275
  %or40 = or i64 %result34, %call39, !dbg !275
  store i64 %or40, ptr %result, align 8, !dbg !275
  br label %merge, !dbg !275

else:                                             ; preds = %for.end
  br label %merge, !dbg !275

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or40, %then ], [ 0, %else ], !dbg !275
  %result41 = load i64, ptr %result, align 8, !dbg !273
  ret i64 %result41, !dbg !273

match.arm42:                                      ; preds = %match.next16
  %subj.ptr249 = inttoptr i64 %fget to ptr, !dbg !273
  %pay.ptr50 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr249, i32 0, i32 1, !dbg !273
  %payload51 = load i64, ptr %pay.ptr50, align 8, !dbg !273
  %xm.ptr52 = inttoptr i64 %payload51 to ptr, !dbg !276
  %fget53 = call i64 @DropMirInstr.__field_get_place(ptr %xm.ptr52), !dbg !276
  %n54 = load i64, ptr %n, align 8, !dbg !276
  %a.ptr55 = inttoptr i64 %fget53 to ptr, !dbg !276
  %call56 = call i64 @op_reads_place(ptr %a.ptr55, i64 %n54), !dbg !276
  ret i64 %call56, !dbg !276

match.next48:                                     ; preds = %match.next16
  %ctor.ptr58 = call ptr @MirInstr.Phi(), !dbg !276
  %ctag.ptr59 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr58, i32 0, i32 0, !dbg !276
  %ctag.i860 = load i8, ptr %ctag.ptr59, align 1, !dbg !276
  %ctag61 = zext i8 %ctag.i860 to i64, !dbg !276
  %match.cmp62 = icmp eq i64 %tag, %ctag61, !dbg !276
  br i1 %match.cmp62, label %match.arm57, label %match.end, !dbg !276

match.arm57:                                      ; preds = %match.next48
  %subj.ptr263 = inttoptr i64 %fget to ptr, !dbg !276
  %pay.ptr64 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr263, i32 0, i32 1, !dbg !276
  %payload65 = load i64, ptr %pay.ptr64, align 8, !dbg !276
  %result66 = alloca i64, align 8, !dbg !277
  store i64 0, ptr %result66, align 8, !dbg !277
    #dbg_declare(ptr %result66, !266, !DIExpression(), !278)
  %xm.ptr67 = inttoptr i64 %payload65 to ptr, !dbg !279
  %fget68 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr67), !dbg !279
  %call69 = call i64 @List.len(i64 %fget68), !dbg !279
  %i70 = alloca i64, align 8, !dbg !279
  store i64 0, ptr %i70, align 8, !dbg !279
  br label %for.cond71, !dbg !279

for.cond71:                                       ; preds = %for.inc73, %match.arm57
  %i75 = load i64, ptr %i70, align 8, !dbg !279
  %cmp76 = icmp slt i64 %i75, %call69, !dbg !279
  br i1 %cmp76, label %for.body72, label %for.end74, !dbg !279

for.body72:                                       ; preds = %for.cond71
  %xm.ptr77 = inttoptr i64 %payload65 to ptr, !dbg !280
  %fget78 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr77), !dbg !280
  %i79 = load i64, ptr %i70, align 8, !dbg !280
  %idx80 = call i64 @List.__index(i64 %fget78, i64 %i79), !dbg !280
  %src = alloca i64, align 8, !dbg !280
  store i64 %idx80, ptr %src, align 8, !dbg !280
    #dbg_declare(ptr %src, !267, !DIExpression(), !281)
  %result81 = load i64, ptr %result66, align 8, !dbg !282
  %call82 = call i64 @PhiSourceMirInstr.__field_get_operand(i64 %idx80), !dbg !282
  %n83 = load i64, ptr %n, align 8, !dbg !282
  %a.ptr84 = inttoptr i64 %call82 to ptr, !dbg !282
  %call85 = call i64 @op_reads(ptr %a.ptr84, i64 %n83), !dbg !282
  %or86 = or i64 %result81, %call85, !dbg !282
  store i64 %or86, ptr %result66, align 8, !dbg !282
  br label %for.inc73, !dbg !282

for.inc73:                                        ; preds = %for.body72
  %i.cur87 = load i64, ptr %i70, align 8, !dbg !282
  %i.next88 = add i64 %i.cur87, 1, !dbg !282
  store i64 %i.next88, ptr %i70, align 8, !dbg !282
  br label %for.cond71, !dbg !282

for.end74:                                        ; preds = %for.cond71
  %result89 = load i64, ptr %result66, align 8, !dbg !268
  ret i64 %result89, !dbg !268
}

define i64 @term_uses(ptr %0, i64 %1) !dbg !283 {
entry:
  %term = alloca ptr, align 8, !dbg !268
  store ptr %0, ptr %term, align 8, !dbg !268
  %n = alloca i64, align 8, !dbg !268
  store i64 %1, ptr %n, align 8, !dbg !268
  %term1 = load i64, ptr %term, align 8, !dbg !268
  %xm.ptr = inttoptr i64 %term1 to ptr, !dbg !268
  %fget = call i64 @MirTerminator.__field_get_kind(ptr %xm.ptr), !dbg !268
  %match.res = alloca i64, align 8, !dbg !268
  store i64 0, ptr %match.res, align 8, !dbg !268
  %is.null = icmp eq i64 %fget, 0, !dbg !268
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !268

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !268
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !268
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !268
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !268
  br label %tag.done, !dbg !268

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !268
  br label %tag.done, !dbg !268

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !268
  %ctor.ptr = call ptr @MirTermKind.Branch(), !dbg !268
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !268
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !268
  %ctag = zext i8 %ctag.i8 to i64, !dbg !268
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !268
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !268

match.end:                                        ; preds = %match.next43
  %match.val = load i64, ptr %match.res, align 8, !dbg !284
  ret i64 %match.val, !dbg !284

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !268
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !268
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !268
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !285
  %fget3 = call i64 @BranchMirTermKind.__field_get_cond(ptr %xm.ptr2), !dbg !285
  %n4 = load i64, ptr %n, align 8, !dbg !285
  %a.ptr = inttoptr i64 %fget3 to ptr, !dbg !285
  %call = call i64 @op_reads(ptr %a.ptr, i64 %n4), !dbg !285
  ret i64 %call, !dbg !285

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @MirTermKind.Return(), !dbg !285
  %ctag.ptr7 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr6, i32 0, i32 0, !dbg !285
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !285
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !285
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !285
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !285

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %fget to ptr, !dbg !285
  %pay.ptr13 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr212, i32 0, i32 1, !dbg !285
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !285
  %xm.ptr15 = inttoptr i64 %payload14 to ptr, !dbg !285
  %fget16 = call i64 @ReturnMirTermKind.__field_get_has_value(ptr %xm.ptr15), !dbg !285
  %cond = trunc i64 %fget16 to i1, !dbg !285
  br i1 %cond, label %then, label %else, !dbg !285

match.next11:                                     ; preds = %match.next
  %ctor.ptr23 = call ptr @MirTermKind.Switch(), !dbg !286
  %ctag.ptr24 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr23, i32 0, i32 0, !dbg !286
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !286
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !286
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !286
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !286

then:                                             ; preds = %match.arm5
  %xm.ptr17 = inttoptr i64 %payload14 to ptr, !dbg !287
  %fget18 = call i64 @ReturnMirTermKind.__field_get_value(ptr %xm.ptr17), !dbg !287
  %n19 = load i64, ptr %n, align 8, !dbg !287
  %a.ptr20 = inttoptr i64 %fget18 to ptr, !dbg !287
  %call21 = call i64 @op_reads(ptr %a.ptr20, i64 %n19), !dbg !287
  ret i64 %call21, !dbg !287

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !287

merge:                                            ; preds = %else
  ret i64 0, !dbg !286

match.arm22:                                      ; preds = %match.next11
  %subj.ptr229 = inttoptr i64 %fget to ptr, !dbg !286
  %pay.ptr30 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr229, i32 0, i32 1, !dbg !286
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !286
  %xm.ptr32 = inttoptr i64 %payload31 to ptr, !dbg !288
  %fget33 = call i64 @SwitchMirTermKind.__field_get_discriminant(ptr %xm.ptr32), !dbg !288
  %n34 = load i64, ptr %n, align 8, !dbg !288
  %a.ptr35 = inttoptr i64 %fget33 to ptr, !dbg !288
  %call36 = call i64 @op_reads(ptr %a.ptr35, i64 %n34), !dbg !288
  ret i64 %call36, !dbg !288

match.next28:                                     ; preds = %match.next11
  %ctor.ptr38 = call ptr @MirTermKind.Goto(), !dbg !288
  %ctag.ptr39 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr38, i32 0, i32 0, !dbg !288
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !288
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !288
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !288
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !288

match.arm37:                                      ; preds = %match.next28
  %subj.ptr244 = inttoptr i64 %fget to ptr, !dbg !288
  %pay.ptr45 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr244, i32 0, i32 1, !dbg !288
  %payload46 = load i64, ptr %pay.ptr45, align 8, !dbg !288
  ret i64 0, !dbg !289

match.next43:                                     ; preds = %match.next28
  %ctor.ptr48 = call ptr @MirTermKind.Unreachable(), !dbg !289
  %ctag.ptr49 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr48, i32 0, i32 0, !dbg !289
  %ctag.i850 = load i8, ptr %ctag.ptr49, align 1, !dbg !289
  %ctag51 = zext i8 %ctag.i850 to i64, !dbg !289
  %match.cmp52 = icmp eq i64 %tag, %ctag51, !dbg !289
  br i1 %match.cmp52, label %match.arm47, label %match.end, !dbg !289

match.arm47:                                      ; preds = %match.next43
  ret i64 0, !dbg !284
}

define i1 @is_live_at_exit(ptr %0, i64 %1, i64 %2) !dbg !290 {
entry:
  %info = alloca ptr, align 8, !dbg !284
  store ptr %0, ptr %info, align 8, !dbg !284
  %block_id = alloca i64, align 8, !dbg !284
  store i64 %1, ptr %block_id, align 8, !dbg !284
  %local_id = alloca i64, align 8, !dbg !284
  store i64 %2, ptr %local_id, align 8, !dbg !284
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !284
  %info2 = load ptr, ptr %info, align 8, !dbg !284
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !284
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !284
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !284
  %num_blocks = load i64, ptr %field, align 8, !dbg !284
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !284
  %ge.i64 = zext i1 %ge to i64, !dbg !284
  %cond = trunc i64 %ge.i64 to i1, !dbg !284
  br i1 %cond, label %then, label %else, !dbg !284

then:                                             ; preds = %entry
  ret i1 false, !dbg !291

else:                                             ; preds = %entry
  br label %merge, !dbg !291

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !292
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !292
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !292
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 5, !dbg !292
  %live_out = load i64, ptr %field6, align 8, !dbg !292
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !292
  %idx = call i64 @List.__index(i64 %live_out, i64 %block_id7), !dbg !292
  %local_id8 = load i64, ptr %local_id, align 8, !dbg !292
  %call = call i1 @has_bit(i64 %idx, i64 %local_id8), !dbg !292
  %p.nat = zext i1 %call to i64, !dbg !292
  %r.i1 = trunc i64 %p.nat to i1, !dbg !292
  ret i1 %r.i1, !dbg !292
}

define i1 @is_live_at_entry(ptr %0, i64 %1, i64 %2) !dbg !293 {
entry:
  %info = alloca ptr, align 8, !dbg !292
  store ptr %0, ptr %info, align 8, !dbg !292
  %block_id = alloca i64, align 8, !dbg !292
  store i64 %1, ptr %block_id, align 8, !dbg !292
  %local_id = alloca i64, align 8, !dbg !292
  store i64 %2, ptr %local_id, align 8, !dbg !292
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !292
  %info2 = load ptr, ptr %info, align 8, !dbg !292
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !292
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !292
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !292
  %num_blocks = load i64, ptr %field, align 8, !dbg !292
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !292
  %ge.i64 = zext i1 %ge to i64, !dbg !292
  %cond = trunc i64 %ge.i64 to i1, !dbg !292
  br i1 %cond, label %then, label %else, !dbg !292

then:                                             ; preds = %entry
  ret i1 false, !dbg !294

else:                                             ; preds = %entry
  br label %merge, !dbg !294

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !295
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !295
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !295
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !295
  %live_in = load i64, ptr %field6, align 8, !dbg !295
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !295
  %idx = call i64 @List.__index(i64 %live_in, i64 %block_id7), !dbg !295
  %local_id8 = load i64, ptr %local_id, align 8, !dbg !295
  %call = call i1 @has_bit(i64 %idx, i64 %local_id8), !dbg !295
  %p.nat = zext i1 %call to i64, !dbg !295
  %r.i1 = trunc i64 %p.nat to i1, !dbg !295
  ret i1 %r.i1, !dbg !295
}

define i1 @is_generated(ptr %0, i64 %1, i64 %2) !dbg !296 {
entry:
  %info = alloca ptr, align 8, !dbg !295
  store ptr %0, ptr %info, align 8, !dbg !295
  %block_id = alloca i64, align 8, !dbg !295
  store i64 %1, ptr %block_id, align 8, !dbg !295
  %local_id = alloca i64, align 8, !dbg !295
  store i64 %2, ptr %local_id, align 8, !dbg !295
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !295
  %info2 = load ptr, ptr %info, align 8, !dbg !295
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !295
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !295
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !295
  %num_blocks = load i64, ptr %field, align 8, !dbg !295
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !295
  %ge.i64 = zext i1 %ge to i64, !dbg !295
  %cond = trunc i64 %ge.i64 to i1, !dbg !295
  br i1 %cond, label %then, label %else, !dbg !295

then:                                             ; preds = %entry
  ret i1 false, !dbg !297

else:                                             ; preds = %entry
  br label %merge, !dbg !297

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !298
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !298
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !298
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !298
  %gen = load i64, ptr %field6, align 8, !dbg !298
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !298
  %idx = call i64 @List.__index(i64 %gen, i64 %block_id7), !dbg !298
  %local_id8 = load i64, ptr %local_id, align 8, !dbg !298
  %call = call i1 @has_bit(i64 %idx, i64 %local_id8), !dbg !298
  %p.nat = zext i1 %call to i64, !dbg !298
  %r.i1 = trunc i64 %p.nat to i1, !dbg !298
  ret i1 %r.i1, !dbg !298
}

define i1 @is_killed(ptr %0, i64 %1, i64 %2) !dbg !299 {
entry:
  %info = alloca ptr, align 8, !dbg !298
  store ptr %0, ptr %info, align 8, !dbg !298
  %block_id = alloca i64, align 8, !dbg !298
  store i64 %1, ptr %block_id, align 8, !dbg !298
  %local_id = alloca i64, align 8, !dbg !298
  store i64 %2, ptr %local_id, align 8, !dbg !298
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !298
  %info2 = load ptr, ptr %info, align 8, !dbg !298
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !298
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !298
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !298
  %num_blocks = load i64, ptr %field, align 8, !dbg !298
  %ge = icmp sge i64 %block_id1, %num_blocks, !dbg !298
  %ge.i64 = zext i1 %ge to i64, !dbg !298
  %cond = trunc i64 %ge.i64 to i1, !dbg !298
  br i1 %cond, label %then, label %else, !dbg !298

then:                                             ; preds = %entry
  ret i1 false, !dbg !300

else:                                             ; preds = %entry
  br label %merge, !dbg !300

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !301
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !301
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !301
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !301
  %kill = load i64, ptr %field6, align 8, !dbg !301
  %block_id7 = load i64, ptr %block_id, align 8, !dbg !301
  %idx = call i64 @List.__index(i64 %kill, i64 %block_id7), !dbg !301
  %local_id8 = load i64, ptr %local_id, align 8, !dbg !301
  %call = call i1 @has_bit(i64 %idx, i64 %local_id8), !dbg !301
  %p.nat = zext i1 %call to i64, !dbg !301
  %r.i1 = trunc i64 %p.nat to i1, !dbg !301
  ret i1 %r.i1, !dbg !301
}

define i1 @has_uses(ptr %0, i64 %1) !dbg !302 {
entry:
  %info = alloca ptr, align 8, !dbg !301
  store ptr %0, ptr %info, align 8, !dbg !301
  %local_id = alloca i64, align 8, !dbg !301
  store i64 %1, ptr %local_id, align 8, !dbg !301
  %local_id1 = load i64, ptr %local_id, align 8, !dbg !301
  %info2 = load ptr, ptr %info, align 8, !dbg !301
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !301
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !301
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !301
  %num_locals = load i64, ptr %field, align 8, !dbg !301
  %ge = icmp sge i64 %local_id1, %num_locals, !dbg !301
  %ge.i64 = zext i1 %ge to i64, !dbg !301
  %cond = trunc i64 %ge.i64 to i1, !dbg !301
  br i1 %cond, label %then, label %else, !dbg !301

then:                                             ; preds = %entry
  ret i1 false, !dbg !303

else:                                             ; preds = %entry
  br label %merge, !dbg !303

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !304
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !304
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !304
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !304
  %use_count = load i64, ptr %field6, align 8, !dbg !304
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !304
  %idx = call i64 @List.__index(i64 %use_count, i64 %local_id7), !dbg !304
  %gt = icmp sgt i64 %idx, 0, !dbg !304
  %gt.i64 = zext i1 %gt to i64, !dbg !304
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !304
  ret i1 %r.i1, !dbg !304
}

define i64 @get_use_count(ptr %0, i64 %1) !dbg !305 {
entry:
  %info = alloca ptr, align 8, !dbg !304
  store ptr %0, ptr %info, align 8, !dbg !304
  %local_id = alloca i64, align 8, !dbg !304
  store i64 %1, ptr %local_id, align 8, !dbg !304
  %local_id1 = load i64, ptr %local_id, align 8, !dbg !304
  %info2 = load ptr, ptr %info, align 8, !dbg !304
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !304
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !304
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !304
  %num_locals = load i64, ptr %field, align 8, !dbg !304
  %ge = icmp sge i64 %local_id1, %num_locals, !dbg !304
  %ge.i64 = zext i1 %ge to i64, !dbg !304
  %cond = trunc i64 %ge.i64 to i1, !dbg !304
  br i1 %cond, label %then, label %else, !dbg !304

then:                                             ; preds = %entry
  ret i64 0, !dbg !306

else:                                             ; preds = %entry
  br label %merge, !dbg !306

merge:                                            ; preds = %else
  %info3 = load ptr, ptr %info, align 8, !dbg !307
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !307
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !307
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !307
  %use_count = load i64, ptr %field6, align 8, !dbg !307
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !307
  %idx = call i64 @List.__index(i64 %use_count, i64 %local_id7), !dbg !307
  ret i64 %idx, !dbg !307
}

define i1 @is_pure_assign(ptr %0) !dbg !121 {
entry:
  %stmt = alloca ptr, align 8, !dbg !307
  store ptr %0, ptr %stmt, align 8, !dbg !307
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !307
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !307
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !307
  %match.res = alloca i64, align 8, !dbg !307
  store i64 0, ptr %match.res, align 8, !dbg !307
  %is.null = icmp eq i64 %fget, 0, !dbg !307
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !307

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !307
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !307
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !307
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !307
  br label %tag.done, !dbg !307

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !307
  br label %tag.done, !dbg !307

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !307
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !307
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !307
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !307
  %ctag = zext i8 %ctag.i8 to i64, !dbg !307
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !307
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !307

match.end:                                        ; preds = %match.next18
  %match.val = load i64, ptr %match.res, align 8, !dbg !120
  %r.i1 = trunc i64 %match.val to i1, !dbg !120
  ret i1 %r.i1, !dbg !120

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !307
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !307
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !307
  ret i1 true, !dbg !308

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @MirInstr.Call(), !dbg !308
  %ctag.ptr4 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !308
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !308
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !308
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !308
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !308

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %fget to ptr, !dbg !308
  %pay.ptr10 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr29, i32 0, i32 1, !dbg !308
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !308
  ret i1 false, !dbg !309

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @MirInstr.Drop(), !dbg !309
  %ctag.ptr14 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !309
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !309
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !309
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !309
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !309

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %fget to ptr, !dbg !309
  %pay.ptr20 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr219, i32 0, i32 1, !dbg !309
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !309
  ret i1 false, !dbg !310

match.next18:                                     ; preds = %match.next8
  %ctor.ptr23 = call ptr @MirInstr.Phi(), !dbg !310
  %ctag.ptr24 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !310
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !310
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !310
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !310
  br i1 %match.cmp27, label %match.arm22, label %match.end, !dbg !310

match.arm22:                                      ; preds = %match.next18
  %subj.ptr228 = inttoptr i64 %fget to ptr, !dbg !310
  %pay.ptr29 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr228, i32 0, i32 1, !dbg !310
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !310
  ret i1 true, !dbg !120
}

define ptr @set_bool(ptr %0, i64 %1, i1 %2, i64 %3) !dbg !311 {
entry:
  %list = alloca i64, align 8, !dbg !125
  store ptr %0, ptr %list, align 8, !dbg !125
  %idx = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %idx, align 8, !dbg !125
  %val = alloca i64, align 8, !dbg !125
  %p.nat = zext i1 %2 to i64, !dbg !125
  store i64 %p.nat, ptr %val, align 8, !dbg !125
  %len = alloca i64, align 8, !dbg !125
  store i64 %3, ptr %len, align 8, !dbg !125
  %result = alloca i64, align 8, !dbg !314
  %call = call i64 @List.new(), !dbg !314
  store i64 %call, ptr %result, align 8, !dbg !314
    #dbg_declare(ptr %result, !313, !DIExpression(), !315)
  %len1 = load i64, ptr %len, align 8, !dbg !316
  %i = alloca i64, align 8, !dbg !316
  store i64 0, ptr %i, align 8, !dbg !316
  br label %for.cond, !dbg !316

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !316
  %cmp = icmp slt i64 %i2, %len1, !dbg !316
  br i1 %cmp, label %for.body, label %for.end, !dbg !316

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !316
  %idx4 = load i64, ptr %idx, align 8, !dbg !316
  %eq = icmp eq i64 %i3, %idx4, !dbg !316
  %eq.i64 = zext i1 %eq to i64, !dbg !316
  %cond = trunc i64 %eq.i64 to i1, !dbg !316
  br i1 %cond, label %then, label %else, !dbg !316

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !316
  %i.next = add i64 %i.cur, 1, !dbg !316
  store i64 %i.next, ptr %i, align 8, !dbg !316
  br label %for.cond, !dbg !316

for.end:                                          ; preds = %for.cond
  %result13 = load i64, ptr %result, align 8, !dbg !317
  %ret.ptr = inttoptr i64 %result13 to ptr, !dbg !317
  ret ptr %ret.ptr, !dbg !317

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !316
  %val6 = load i64, ptr %val, align 8, !dbg !316
  %call7 = call i64 @List.push(i64 %result5, i64 %val6), !dbg !316
  br label %merge, !dbg !316

else:                                             ; preds = %for.body
  %result8 = load i64, ptr %result, align 8, !dbg !316
  %list9 = load i64, ptr %list, align 8, !dbg !316
  %i10 = load i64, ptr %i, align 8, !dbg !316
  %idx11 = call i64 @List.__index(i64 %list9, i64 %i10), !dbg !316
  %call12 = call i64 @List.push(i64 %result8, i64 %idx11), !dbg !316
  br label %merge, !dbg !316

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call12, %else ], !dbg !316
  br label %for.inc, !dbg !316
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/analysis.vl", directory: ".")
!2 = distinct !DISubprogram(name: "bit", linkageName: "bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "one", scope: !2, file: !1, line: 27, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 27, column: 5, scope: !2)
!9 = !DILocation(line: 27, scope: !2)
!10 = !DILocation(line: 28, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "has_bit", linkageName: "has_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 33, column: 9, scope: !11)
!13 = !DILocation(line: 35, column: 5, scope: !11)
!14 = distinct !DISubprogram(name: "add_bit", linkageName: "add_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 40, column: 9, scope: !14)
!16 = !DILocation(line: 42, column: 5, scope: !14)
!17 = distinct !DISubprogram(name: "compute_liveness", linkageName: "compute_liveness", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36}
!19 = !DILocalVariable(name: "n", scope: !17, file: !1, line: 59, type: !7)
!20 = !DILocalVariable(name: "num_locals", scope: !17, file: !1, line: 60, type: !7)
!21 = !DILocalVariable(name: "gen", scope: !17, file: !1, line: 69, type: !7)
!22 = !DILocalVariable(name: "kill", scope: !17, file: !1, line: 70, type: !7)
!23 = !DILocalVariable(name: "blk", scope: !17, file: !1, line: 72, type: !7)
!24 = !DILocalVariable(name: "gk", scope: !17, file: !1, line: 73, type: !7)
!25 = !DILocalVariable(name: "live_in", scope: !17, file: !1, line: 78, type: !7)
!26 = !DILocalVariable(name: "live_out", scope: !17, file: !1, line: 79, type: !7)
!27 = !DILocalVariable(name: "changed", scope: !17, file: !1, line: 85, type: !7)
!28 = !DILocalVariable(name: "iters", scope: !17, file: !1, line: 86, type: !7)
!29 = !DILocalVariable(name: "rpo_len", scope: !17, file: !1, line: 94, type: !7)
!30 = !DILocalVariable(name: "ri", scope: !17, file: !1, line: 96, type: !7)
!31 = !DILocalVariable(name: "bid", scope: !17, file: !1, line: 97, type: !7)
!32 = !DILocalVariable(name: "new_out", scope: !17, file: !1, line: 99, type: !7)
!33 = !DILocalVariable(name: "succs", scope: !17, file: !1, line: 100, type: !7)
!34 = !DILocalVariable(name: "succ", scope: !17, file: !1, line: 102, type: !7)
!35 = !DILocalVariable(name: "diff", scope: !17, file: !1, line: 109, type: !7)
!36 = !DILocalVariable(name: "new_in", scope: !17, file: !1, line: 110, type: !7)
!37 = !DILocation(line: 59, column: 5, scope: !17)
!38 = !DILocation(line: 59, scope: !17)
!39 = !DILocation(line: 60, column: 5, scope: !17)
!40 = !DILocation(line: 60, scope: !17)
!41 = !DILocation(line: 62, column: 9, scope: !17)
!42 = !DILocation(line: 69, column: 5, scope: !17)
!43 = !DILocation(line: 69, scope: !17)
!44 = !DILocation(line: 70, column: 5, scope: !17)
!45 = !DILocation(line: 70, scope: !17)
!46 = !DILocation(line: 71, column: 5, scope: !17)
!47 = !DILocation(line: 72, column: 9, scope: !17)
!48 = !DILocation(line: 72, scope: !17)
!49 = !DILocation(line: 73, column: 9, scope: !17)
!50 = !DILocation(line: 73, scope: !17)
!51 = !DILocation(line: 78, column: 5, scope: !17)
!52 = !DILocation(line: 78, scope: !17)
!53 = !DILocation(line: 79, column: 5, scope: !17)
!54 = !DILocation(line: 79, scope: !17)
!55 = !DILocation(line: 80, column: 5, scope: !17)
!56 = !DILocation(line: 85, column: 5, scope: !17)
!57 = !DILocation(line: 85, scope: !17)
!58 = !DILocation(line: 86, column: 5, scope: !17)
!59 = !DILocation(line: 86, scope: !17)
!60 = !DILocation(line: 87, column: 5, scope: !17)
!61 = !DILocation(line: 121, column: 5, scope: !17)
!62 = !DILocation(line: 89, column: 13, scope: !17)
!63 = !DILocation(line: 91, column: 15, scope: !17)
!64 = !DILocation(line: 92, column: 17, scope: !17)
!65 = !DILocation(line: 94, column: 9, scope: !17)
!66 = !DILocation(line: 94, scope: !17)
!67 = !DILocation(line: 95, column: 9, scope: !17)
!68 = !DILocation(line: 96, column: 13, scope: !17)
!69 = !DILocation(line: 96, scope: !17)
!70 = !DILocation(line: 97, column: 13, scope: !17)
!71 = !DILocation(line: 97, scope: !17)
!72 = !DILocation(line: 99, column: 13, scope: !17)
!73 = !DILocation(line: 99, scope: !17)
!74 = !DILocation(line: 100, column: 13, scope: !17)
!75 = !DILocation(line: 100, scope: !17)
!76 = !DILocation(line: 101, column: 13, scope: !17)
!77 = !DILocation(line: 117, column: 25, scope: !17)
!78 = !DILocation(line: 102, column: 17, scope: !17)
!79 = !DILocation(line: 102, scope: !17)
!80 = !DILocation(line: 104, column: 29, scope: !17)
!81 = !DILocation(line: 109, column: 13, scope: !17)
!82 = !DILocation(line: 109, scope: !17)
!83 = !DILocation(line: 110, column: 13, scope: !17)
!84 = !DILocation(line: 110, scope: !17)
!85 = !DILocation(line: 112, column: 25, scope: !17)
!86 = !DILocation(line: 113, column: 25, scope: !17)
!87 = !DILocation(line: 116, column: 26, scope: !17)
!88 = distinct !DISubprogram(name: "block_gen_kill", linkageName: "block_gen_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92, !93, !94, !95, !96}
!90 = !DILocalVariable(name: "gen", scope: !88, file: !1, line: 141, type: !7)
!91 = !DILocalVariable(name: "kill", scope: !88, file: !1, line: 142, type: !7)
!92 = !DILocalVariable(name: "blk_stmts", scope: !88, file: !1, line: 145, type: !7)
!93 = !DILocalVariable(name: "stmt", scope: !88, file: !1, line: 147, type: !7)
!94 = !DILocalVariable(name: "gk", scope: !88, file: !1, line: 148, type: !7)
!95 = !DILocalVariable(name: "blk_term", scope: !88, file: !1, line: 154, type: !7)
!96 = !DILocalVariable(name: "tgk", scope: !88, file: !1, line: 155, type: !7)
!97 = !DILocation(line: 141, column: 5, scope: !88)
!98 = !DILocation(line: 141, scope: !88)
!99 = !DILocation(line: 142, column: 5, scope: !88)
!100 = !DILocation(line: 142, scope: !88)
!101 = !DILocation(line: 145, column: 5, scope: !88)
!102 = !DILocation(line: 145, scope: !88)
!103 = !DILocation(line: 146, column: 5, scope: !88)
!104 = !DILocation(line: 147, column: 9, scope: !88)
!105 = !DILocation(line: 147, scope: !88)
!106 = !DILocation(line: 148, column: 9, scope: !88)
!107 = !DILocation(line: 148, scope: !88)
!108 = !DILocation(line: 150, column: 13, scope: !88)
!109 = !DILocation(line: 151, column: 14, scope: !88)
!110 = !DILocation(line: 154, column: 5, scope: !88)
!111 = !DILocation(line: 154, scope: !88)
!112 = !DILocation(line: 155, column: 5, scope: !88)
!113 = !DILocation(line: 155, scope: !88)
!114 = !DILocation(line: 156, column: 9, scope: !88)
!115 = !DILocation(line: 157, column: 10, scope: !88)
!116 = !DILocation(line: 158, column: 5, scope: !88)
!117 = distinct !DISubprogram(name: "set_u64", linkageName: "set_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119}
!119 = !DILocalVariable(name: "result", scope: !117, file: !1, line: 490, type: !7)
!120 = !DILocation(line: 481, column: 30, scope: !121)
!121 = distinct !DISubprogram(name: "is_pure_assign", linkageName: "is_pure_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!122 = !DILocation(line: 490, column: 5, scope: !117)
!123 = !DILocation(line: 490, scope: !117)
!124 = !DILocation(line: 491, column: 5, scope: !117)
!125 = !DILocation(line: 498, column: 5, scope: !117)
!126 = distinct !DISubprogram(name: "stmt_gen_kill", linkageName: "stmt_gen_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130, !131, !132, !133, !134, !135}
!128 = !DILocalVariable(name: "gen", scope: !126, file: !1, line: 164, type: !7)
!129 = !DILocalVariable(name: "kill", scope: !126, file: !1, line: 167, type: !7)
!130 = !DILocalVariable(name: "gen", scope: !126, file: !1, line: 171, type: !7)
!131 = !DILocalVariable(name: "kill", scope: !126, file: !1, line: 175, type: !7)
!132 = !DILocalVariable(name: "gen", scope: !126, file: !1, line: 183, type: !7)
!133 = !DILocalVariable(name: "gen", scope: !126, file: !1, line: 187, type: !7)
!134 = !DILocalVariable(name: "src", scope: !126, file: !1, line: 190, type: !7)
!135 = !DILocalVariable(name: "kill", scope: !126, file: !1, line: 193, type: !7)
!136 = !DILocation(line: 194, column: 13, scope: !126)
!137 = !DILocation(line: 164, column: 13, scope: !126)
!138 = !DILocation(line: 164, scope: !126)
!139 = !DILocation(line: 166, column: 17, scope: !126)
!140 = !DILocation(line: 167, column: 13, scope: !126)
!141 = !DILocation(line: 167, scope: !126)
!142 = !DILocation(line: 168, column: 13, scope: !126)
!143 = !DILocation(line: 171, column: 13, scope: !126)
!144 = !DILocation(line: 171, scope: !126)
!145 = !DILocation(line: 172, column: 13, scope: !126)
!146 = !DILocation(line: 180, column: 13, scope: !126)
!147 = !DILocation(line: 173, column: 21, scope: !126)
!148 = !DILocation(line: 175, column: 13, scope: !126)
!149 = !DILocation(line: 175, scope: !126)
!150 = !DILocation(line: 177, column: 22, scope: !126)
!151 = !DILocation(line: 178, column: 21, scope: !126)
!152 = !DILocation(line: 183, column: 13, scope: !126)
!153 = !DILocation(line: 183, scope: !126)
!154 = !DILocation(line: 184, column: 13, scope: !126)
!155 = !DILocation(line: 187, column: 13, scope: !126)
!156 = !DILocation(line: 187, scope: !126)
!157 = !DILocation(line: 188, column: 13, scope: !126)
!158 = !DILocation(line: 190, column: 17, scope: !126)
!159 = !DILocation(line: 190, scope: !126)
!160 = !DILocation(line: 191, column: 21, scope: !126)
!161 = !DILocation(line: 193, column: 13, scope: !126)
!162 = !DILocation(line: 193, scope: !126)
!163 = distinct !DISubprogram(name: "term_gen_kill", linkageName: "term_gen_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165}
!165 = !DILocalVariable(name: "gen", scope: !163, file: !1, line: 205, type: !7)
!166 = !DILocation(line: 218, column: 13, scope: !163)
!167 = !DILocation(line: 202, column: 13, scope: !163)
!168 = !DILocation(line: 205, column: 13, scope: !163)
!169 = !DILocation(line: 205, scope: !163)
!170 = !DILocation(line: 209, column: 13, scope: !163)
!171 = !DILocation(line: 207, column: 21, scope: !163)
!172 = !DILocation(line: 212, column: 13, scope: !163)
!173 = !DILocation(line: 215, column: 13, scope: !163)
!174 = distinct !DISubprogram(name: "rval_reads", linkageName: "rval_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176}
!176 = !DILocalVariable(name: "result", scope: !174, file: !1, line: 282, type: !7)
!177 = !DILocation(line: 264, column: 5, scope: !178)
!178 = distinct !DISubprogram(name: "place_write", linkageName: "place_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!179 = !DILocation(line: 289, column: 13, scope: !174)
!180 = !DILocation(line: 270, column: 13, scope: !174)
!181 = !DILocation(line: 273, column: 13, scope: !174)
!182 = !DILocation(line: 276, column: 13, scope: !174)
!183 = !DILocation(line: 279, column: 13, scope: !174)
!184 = !DILocation(line: 282, column: 13, scope: !174)
!185 = !DILocation(line: 282, scope: !174)
!186 = !DILocation(line: 283, column: 13, scope: !174)
!187 = !DILocation(line: 286, column: 13, scope: !174)
!188 = !DILocation(line: 284, column: 24, scope: !174)
!189 = distinct !DISubprogram(name: "proj_reads", linkageName: "proj_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191}
!191 = !DILocalVariable(name: "result", scope: !189, file: !1, line: 245, type: !7)
!192 = !DILocation(line: 241, column: 5, scope: !193)
!193 = distinct !DISubprogram(name: "op_reads_place", linkageName: "op_reads_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195}
!195 = !DILocalVariable(name: "result", scope: !193, file: !1, line: 239, type: !7)
!196 = !DILocation(line: 245, column: 5, scope: !189)
!197 = !DILocation(line: 245, scope: !189)
!198 = !DILocation(line: 246, column: 5, scope: !189)
!199 = !DILocation(line: 249, column: 24, scope: !189)
!200 = !DILocation(line: 255, column: 5, scope: !189)
!201 = !DILocation(line: 262, column: 9, scope: !178)
!202 = distinct !DISubprogram(name: "op_reads", linkageName: "op_reads", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!203 = !DILocation(line: 233, column: 13, scope: !202)
!204 = !DILocation(line: 230, column: 13, scope: !202)
!205 = !DILocation(line: 239, column: 5, scope: !193)
!206 = !DILocation(line: 239, scope: !193)
!207 = !DILocation(line: 240, column: 12, scope: !193)
!208 = distinct !DISubprogram(name: "compute_use_def", linkageName: "compute_use_def", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !209)
!209 = !{!210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221}
!210 = !DILocalVariable(name: "num_locals", scope: !208, file: !1, line: 308, type: !7)
!211 = !DILocalVariable(name: "sentinel", scope: !208, file: !1, line: 309, type: !7)
!212 = !DILocalVariable(name: "def_block", scope: !208, file: !1, line: 310, type: !7)
!213 = !DILocalVariable(name: "def_stmt", scope: !208, file: !1, line: 311, type: !7)
!214 = !DILocalVariable(name: "use_count", scope: !208, file: !1, line: 312, type: !7)
!215 = !DILocalVariable(name: "blk", scope: !208, file: !1, line: 319, type: !7)
!216 = !DILocalVariable(name: "blk_stmts", scope: !208, file: !1, line: 321, type: !7)
!217 = !DILocalVariable(name: "stmt", scope: !208, file: !1, line: 323, type: !7)
!218 = !DILocalVariable(name: "kill", scope: !208, file: !1, line: 325, type: !7)
!219 = !DILocalVariable(name: "gen", scope: !208, file: !1, line: 335, type: !7)
!220 = !DILocalVariable(name: "blk_term", scope: !208, file: !1, line: 344, type: !7)
!221 = !DILocalVariable(name: "tgen", scope: !208, file: !1, line: 345, type: !7)
!222 = !DILocation(line: 308, column: 5, scope: !208)
!223 = !DILocation(line: 308, scope: !208)
!224 = !DILocation(line: 309, column: 5, scope: !208)
!225 = !DILocation(line: 309, scope: !208)
!226 = !DILocation(line: 310, column: 5, scope: !208)
!227 = !DILocation(line: 310, scope: !208)
!228 = !DILocation(line: 311, column: 5, scope: !208)
!229 = !DILocation(line: 311, scope: !208)
!230 = !DILocation(line: 312, column: 5, scope: !208)
!231 = !DILocation(line: 312, scope: !208)
!232 = !DILocation(line: 313, column: 5, scope: !208)
!233 = !DILocation(line: 318, column: 5, scope: !208)
!234 = !DILocation(line: 319, column: 9, scope: !208)
!235 = !DILocation(line: 319, scope: !208)
!236 = !DILocation(line: 321, column: 9, scope: !208)
!237 = !DILocation(line: 321, scope: !208)
!238 = !DILocation(line: 322, column: 9, scope: !208)
!239 = !DILocation(line: 348, column: 27, scope: !208)
!240 = !DILocation(line: 353, column: 5, scope: !208)
!241 = !DILocation(line: 323, column: 13, scope: !208)
!242 = !DILocation(line: 323, scope: !208)
!243 = !DILocation(line: 325, column: 13, scope: !208)
!244 = !DILocation(line: 325, scope: !208)
!245 = !DILocation(line: 326, column: 13, scope: !208)
!246 = !DILocation(line: 338, column: 31, scope: !208)
!247 = !DILocation(line: 344, column: 9, scope: !208)
!248 = !DILocation(line: 344, scope: !208)
!249 = !DILocation(line: 345, column: 9, scope: !208)
!250 = !DILocation(line: 345, scope: !208)
!251 = !DILocation(line: 346, column: 9, scope: !208)
!252 = !DILocation(line: 330, column: 34, scope: !208)
!253 = !DILocation(line: 335, column: 13, scope: !208)
!254 = !DILocation(line: 335, scope: !208)
!255 = !DILocation(line: 336, column: 13, scope: !208)
!256 = !DILocation(line: 329, column: 35, scope: !208)
!257 = distinct !DISubprogram(name: "stmt_defs", linkageName: "stmt_defs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!258 = !DILocation(line: 376, column: 13, scope: !257)
!259 = !DILocation(line: 364, column: 13, scope: !257)
!260 = !DILocation(line: 370, column: 13, scope: !257)
!261 = !DILocation(line: 368, column: 17, scope: !257)
!262 = !DILocation(line: 373, column: 13, scope: !257)
!263 = distinct !DISubprogram(name: "stmt_uses", linkageName: "stmt_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !264)
!264 = !{!265, !266, !267}
!265 = !DILocalVariable(name: "result", scope: !263, file: !1, line: 387, type: !7)
!266 = !DILocalVariable(name: "result", scope: !263, file: !1, line: 400, type: !7)
!267 = !DILocalVariable(name: "src", scope: !263, file: !1, line: 402, type: !7)
!268 = !DILocation(line: 405, column: 13, scope: !263)
!269 = !DILocation(line: 384, column: 13, scope: !263)
!270 = !DILocation(line: 387, column: 13, scope: !263)
!271 = !DILocation(line: 387, scope: !263)
!272 = !DILocation(line: 388, column: 13, scope: !263)
!273 = !DILocation(line: 394, column: 13, scope: !263)
!274 = !DILocation(line: 389, column: 24, scope: !263)
!275 = !DILocation(line: 392, column: 24, scope: !263)
!276 = !DILocation(line: 397, column: 13, scope: !263)
!277 = !DILocation(line: 400, column: 13, scope: !263)
!278 = !DILocation(line: 400, scope: !263)
!279 = !DILocation(line: 401, column: 13, scope: !263)
!280 = !DILocation(line: 402, column: 17, scope: !263)
!281 = !DILocation(line: 402, scope: !263)
!282 = !DILocation(line: 403, column: 24, scope: !263)
!283 = distinct !DISubprogram(name: "term_uses", linkageName: "term_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!284 = !DILocation(line: 425, column: 38, scope: !283)
!285 = !DILocation(line: 413, column: 13, scope: !283)
!286 = !DILocation(line: 419, column: 13, scope: !283)
!287 = !DILocation(line: 417, column: 17, scope: !283)
!288 = !DILocation(line: 422, column: 13, scope: !283)
!289 = !DILocation(line: 424, column: 34, scope: !283)
!290 = distinct !DISubprogram(name: "is_live_at_exit", linkageName: "is_live_at_exit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!291 = !DILocation(line: 435, column: 9, scope: !290)
!292 = !DILocation(line: 437, column: 5, scope: !290)
!293 = distinct !DISubprogram(name: "is_live_at_entry", linkageName: "is_live_at_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!294 = !DILocation(line: 442, column: 9, scope: !293)
!295 = !DILocation(line: 444, column: 5, scope: !293)
!296 = distinct !DISubprogram(name: "is_generated", linkageName: "is_generated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!297 = !DILocation(line: 449, column: 9, scope: !296)
!298 = !DILocation(line: 451, column: 5, scope: !296)
!299 = distinct !DISubprogram(name: "is_killed", linkageName: "is_killed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!300 = !DILocation(line: 456, column: 9, scope: !299)
!301 = !DILocation(line: 458, column: 5, scope: !299)
!302 = distinct !DISubprogram(name: "has_uses", linkageName: "has_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!303 = !DILocation(line: 463, column: 9, scope: !302)
!304 = !DILocation(line: 465, column: 5, scope: !302)
!305 = distinct !DISubprogram(name: "get_use_count", linkageName: "get_use_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!306 = !DILocation(line: 470, column: 9, scope: !305)
!307 = !DILocation(line: 472, column: 5, scope: !305)
!308 = !DILocation(line: 478, column: 33, scope: !121)
!309 = !DILocation(line: 479, column: 31, scope: !121)
!310 = !DILocation(line: 480, column: 31, scope: !121)
!311 = distinct !DISubprogram(name: "set_bool", linkageName: "set_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !312)
!312 = !{!313}
!313 = !DILocalVariable(name: "result", scope: !311, file: !1, line: 502, type: !7)
!314 = !DILocation(line: 502, column: 5, scope: !311)
!315 = !DILocation(line: 502, scope: !311)
!316 = !DILocation(line: 503, column: 5, scope: !311)
!317 = !DILocation(line: 510, column: 5, scope: !311)
