; ModuleID = 'bootstrap/stage2/src/mir/lifetime.vl'
source_filename = "bootstrap/stage2/src/mir/lifetime.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%MirInstr = type { i8, i64 }
%MirTermKind = type { i8, i64 }
%MirRVal = type { i8, i64 }
%MirOp = type { i8, i64 }

@SCOPE_STATIC = constant i64 0
@.vstr = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"arena-allocated value may outlive its arena\00" }>
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"<return>\00" }>
@.vstr.2 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"cannot return arena-allocated value\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arena\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"scratch\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"temp_arena\00" }>
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>

define i64 @LifetimeError.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @LifetimeError.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LifetimeError.__field_get_local_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %local_name = load i64, ptr %f.ptr, align 8
  ret i64 %local_name
}

define i64 @LifetimeError.__field_set_local_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LifetimeError.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @LifetimeError.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LifetimeResult.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @LifetimeResult.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LifetimeResult.__field_get_scope_of(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %scope_of = load i64, ptr %f.ptr, align 8
  ret i64 %scope_of
}

define i64 @LifetimeResult.__field_set_scope_of(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LifetimeResult.__field_get_num_arenas(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %num_arenas = load i64, ptr %f.ptr, align 8
  ret i64 %num_arenas
}

define i64 @LifetimeResult.__field_set_num_arenas(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @check_lifetimes(ptr %0, ptr %1) !dbg !2 {
entry:
  %body = alloca ptr, align 8
  store ptr %0, ptr %body, align 8
  %cfg = alloca ptr, align 8
  store ptr %1, ptr %cfg, align 8
  %errors = alloca i64, align 8, !dbg !19
  %call = call i64 @List.new(), !dbg !19
  store i64 %call, ptr %errors, align 8, !dbg !19
    #dbg_declare(ptr %errors, !6, !DIExpression(), !20)
  %body1 = load i64, ptr %body, align 8, !dbg !21
  %xm.ptr = inttoptr i64 %body1 to ptr, !dbg !21
  %fget = call i64 @MirBody.__field_get_locals(ptr %xm.ptr), !dbg !21
  %call2 = call i64 @List.len(i64 %fget), !dbg !21
  %num_locals = alloca i64, align 8, !dbg !21
  store i64 %call2, ptr %num_locals, align 8, !dbg !21
    #dbg_declare(ptr %num_locals, !8, !DIExpression(), !22)
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !23
  %xm.ptr4 = inttoptr i64 %cfg3 to ptr, !dbg !23
  %fget5 = call i64 @CfgInfo.__field_get_num_blocks(ptr %xm.ptr4), !dbg !23
  %n = alloca i64, align 8, !dbg !23
  store i64 %fget5, ptr %n, align 8, !dbg !23
    #dbg_declare(ptr %n, !9, !DIExpression(), !24)
  %scope_of = alloca i64, align 8, !dbg !25
  %call6 = call i64 @List.new(), !dbg !25
  store i64 %call6, ptr %scope_of, align 8, !dbg !25
    #dbg_declare(ptr %scope_of, !10, !DIExpression(), !26)
  %i = alloca i64, align 8, !dbg !27
  store i64 0, ptr %i, align 8, !dbg !27
  br label %for.cond, !dbg !27

for.cond:                                         ; preds = %for.inc, %entry
  %i7 = load i64, ptr %i, align 8, !dbg !27
  %cmp = icmp slt i64 %i7, %call2, !dbg !27
  br i1 %cmp, label %for.body, label %for.end, !dbg !27

for.body:                                         ; preds = %for.cond
  %scope_of8 = load i64, ptr %scope_of, align 8, !dbg !27
  %call9 = call i64 @List.push(i64 %scope_of8, i64 0), !dbg !27
  br label %for.inc, !dbg !27

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !27
  %i.next = add i64 %i.cur, 1, !dbg !27
  store i64 %i.next, ptr %i, align 8, !dbg !27
  br label %for.cond, !dbg !27

for.end:                                          ; preds = %for.cond
  %num_arenas = alloca i64, align 8, !dbg !28
  store i64 0, ptr %num_arenas, align 8, !dbg !28
    #dbg_declare(ptr %num_arenas, !11, !DIExpression(), !29)
  %i10 = alloca i64, align 8, !dbg !30
  store i64 0, ptr %i10, align 8, !dbg !30
  br label %for.cond11, !dbg !30

for.cond11:                                       ; preds = %for.inc13, %for.end
  %i15 = load i64, ptr %i10, align 8, !dbg !30
  %cmp16 = icmp slt i64 %i15, %call2, !dbg !30
  br i1 %cmp16, label %for.body12, label %for.end14, !dbg !30

for.body12:                                       ; preds = %for.cond11
  %body17 = load i64, ptr %body, align 8, !dbg !31
  %xm.ptr18 = inttoptr i64 %body17 to ptr, !dbg !31
  %fget19 = call i64 @MirBody.__field_get_locals(ptr %xm.ptr18), !dbg !31
  %i20 = load i64, ptr %i10, align 8, !dbg !31
  %idx = call i64 @List.__index(i64 %fget19, i64 %i20), !dbg !31
  %local = alloca i64, align 8, !dbg !31
  store i64 %idx, ptr %local, align 8, !dbg !31
    #dbg_declare(ptr %local, !12, !DIExpression(), !32)
  %call21 = call i64 @MirLocal.__field_get_name(i64 %idx), !dbg !33
  %lname = alloca i64, align 8, !dbg !33
  store i64 %call21, ptr %lname, align 8, !dbg !33
    #dbg_declare(ptr %lname, !13, !DIExpression(), !34)
  %a.ptr = inttoptr i64 %call21 to ptr, !dbg !33
  %call22 = call i1 @is_arena_type(ptr %a.ptr), !dbg !33
  %p.nat = zext i1 %call22 to i64, !dbg !33
  %cond = trunc i64 %p.nat to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

for.inc13:                                        ; preds = %merge
  %i.cur28 = load i64, ptr %i10, align 8, !dbg !35
  %i.next29 = add i64 %i.cur28, 1, !dbg !35
  store i64 %i.next29, ptr %i10, align 8, !dbg !35
  br label %for.cond11, !dbg !35

for.end14:                                        ; preds = %for.cond11
  %eq = icmp eq i64 %fget5, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond30 = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond30, label %then31, label %else32, !dbg !35

then:                                             ; preds = %for.body12
  %num_arenas23 = load i64, ptr %num_arenas, align 8, !dbg !36
  %add = add i64 %num_arenas23, 1, !dbg !36
  store i64 %add, ptr %num_arenas, align 8, !dbg !36
  %scope_of24 = load i64, ptr %scope_of, align 8, !dbg !35
  %i25 = load i64, ptr %i10, align 8, !dbg !35
  %num_arenas26 = load i64, ptr %num_arenas, align 8, !dbg !35
  %call27 = call i64 @set_u64(i64 %scope_of24, i64 %i25, i64 %num_arenas26, i64 %call2), !dbg !35
  store i64 %call27, ptr %scope_of, align 8, !dbg !35
  br label %merge, !dbg !35

else:                                             ; preds = %for.body12
  br label %merge, !dbg !35

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call27, %then ], [ 0, %else ], !dbg !35
  br label %for.inc13, !dbg !35

then31:                                           ; preds = %for.end14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %errors34 = load i64, ptr %errors, align 8, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %errors34, ptr %field, align 8, !dbg !37
  %scope_of35 = load i64, ptr %scope_of, align 8, !dbg !37
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 %scope_of35, ptr %field36, align 8, !dbg !37
  %num_arenas37 = load i64, ptr %num_arenas, align 8, !dbg !37
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 %num_arenas37, ptr %field38, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !37
  ret ptr %ret.ptr, !dbg !37

else32:                                           ; preds = %for.end14
  br label %merge33, !dbg !37

merge33:                                          ; preds = %else32
  %cfg39 = load i64, ptr %cfg, align 8, !dbg !38
  %xm.ptr40 = inttoptr i64 %cfg39 to ptr, !dbg !38
  %fget41 = call i64 @CfgInfo.__field_get_rpo_order(ptr %xm.ptr40), !dbg !38
  %call42 = call i64 @List.len(i64 %fget41), !dbg !38
  %ri = alloca i64, align 8, !dbg !38
  store i64 0, ptr %ri, align 8, !dbg !38
  br label %for.cond43, !dbg !38

for.cond43:                                       ; preds = %for.inc45, %merge33
  %i47 = load i64, ptr %ri, align 8, !dbg !38
  %cmp48 = icmp slt i64 %i47, %call42, !dbg !38
  br i1 %cmp48, label %for.body44, label %for.end46, !dbg !38

for.body44:                                       ; preds = %for.cond43
  %cfg49 = load i64, ptr %cfg, align 8, !dbg !39
  %xm.ptr50 = inttoptr i64 %cfg49 to ptr, !dbg !39
  %fget51 = call i64 @CfgInfo.__field_get_rpo_order(ptr %xm.ptr50), !dbg !39
  %ri52 = load i64, ptr %ri, align 8, !dbg !39
  %idx53 = call i64 @List.__index(i64 %fget51, i64 %ri52), !dbg !39
  %bid = alloca i64, align 8, !dbg !39
  store i64 %idx53, ptr %bid, align 8, !dbg !39
    #dbg_declare(ptr %bid, !14, !DIExpression(), !40)
  %cfg54 = load i64, ptr %cfg, align 8, !dbg !39
  %call55 = call i64 @is_reachable(i64 %cfg54, i64 %idx53), !dbg !39
  %not.cmp = icmp eq i64 %call55, 0, !dbg !39
  %not = zext i1 %not.cmp to i64, !dbg !39
  %cond56 = trunc i64 %not to i1, !dbg !39
  br i1 %cond56, label %then57, label %else58, !dbg !39

for.inc45:                                        ; preds = %for.end70
  %i.cur92 = load i64, ptr %ri, align 8, !dbg !41
  %i.next93 = add i64 %i.cur92, 1, !dbg !41
  store i64 %i.next93, ptr %ri, align 8, !dbg !41
  br label %for.cond43, !dbg !41

for.end46:                                        ; preds = %for.cond43
  %struct94 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %errors95 = load i64, ptr %errors, align 8, !dbg !42
  %field96 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct94, i32 0, i32 0, !dbg !42
  store i64 %errors95, ptr %field96, align 8, !dbg !42
  %scope_of97 = load i64, ptr %scope_of, align 8, !dbg !42
  %field98 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct94, i32 0, i32 1, !dbg !42
  store i64 %scope_of97, ptr %field98, align 8, !dbg !42
  %num_arenas99 = load i64, ptr %num_arenas, align 8, !dbg !42
  %field100 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct94, i32 0, i32 2, !dbg !42
  store i64 %num_arenas99, ptr %field100, align 8, !dbg !42
  %struct.i64101 = ptrtoint ptr %struct94 to i64, !dbg !42
  %ret.ptr102 = inttoptr i64 %struct.i64101 to ptr, !dbg !42
  ret ptr %ret.ptr102, !dbg !42

then57:                                           ; preds = %for.body44
  br label %merge59, !dbg !43

else58:                                           ; preds = %for.body44
  br label %merge59, !dbg !43

merge59:                                          ; preds = %else58, %then57
  %ifval60 = phi i64 [ 0, %then57 ], [ 0, %else58 ], !dbg !43
  %body61 = load i64, ptr %body, align 8, !dbg !44
  %xm.ptr62 = inttoptr i64 %body61 to ptr, !dbg !44
  %fget63 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr62), !dbg !44
  %idx64 = call i64 @List.__index(i64 %fget63, i64 %idx53), !dbg !44
  %blk = alloca i64, align 8, !dbg !44
  store i64 %idx64, ptr %blk, align 8, !dbg !44
    #dbg_declare(ptr %blk, !15, !DIExpression(), !45)
  %call65 = call i64 @MirBlock.__field_get_stmts(i64 %idx64), !dbg !46
  %blk_stmts = alloca i64, align 8, !dbg !46
  store i64 %call65, ptr %blk_stmts, align 8, !dbg !46
    #dbg_declare(ptr %blk_stmts, !16, !DIExpression(), !47)
  %call66 = call i64 @List.len(i64 %call65), !dbg !48
  %si = alloca i64, align 8, !dbg !48
  store i64 0, ptr %si, align 8, !dbg !48
  br label %for.cond67, !dbg !48

for.cond67:                                       ; preds = %for.inc69, %merge59
  %i71 = load i64, ptr %si, align 8, !dbg !48
  %cmp72 = icmp slt i64 %i71, %call66, !dbg !48
  br i1 %cmp72, label %for.body68, label %for.end70, !dbg !48

for.body68:                                       ; preds = %for.cond67
  %si73 = load i64, ptr %si, align 8, !dbg !49
  %idx74 = call i64 @List.__index(i64 %call65, i64 %si73), !dbg !49
  %stmt = alloca i64, align 8, !dbg !49
  store i64 %idx74, ptr %stmt, align 8, !dbg !49
    #dbg_declare(ptr %stmt, !17, !DIExpression(), !50)
  %body75 = load i64, ptr %body, align 8, !dbg !49
  %scope_of76 = load i64, ptr %scope_of, align 8, !dbg !49
  %errors77 = load i64, ptr %errors, align 8, !dbg !49
  %a.ptr78 = inttoptr i64 %idx74 to ptr, !dbg !49
  %a.ptr79 = inttoptr i64 %body75 to ptr, !dbg !49
  %a.ptr80 = inttoptr i64 %scope_of76 to ptr, !dbg !49
  %a.ptr81 = inttoptr i64 %errors77 to ptr, !dbg !49
  call void @check_lifetime_stmt(ptr %a.ptr78, ptr %a.ptr79, ptr %a.ptr80, i64 %call2, ptr %a.ptr81), !dbg !49
  br label %for.inc69, !dbg !49

for.inc69:                                        ; preds = %for.body68
  %i.cur82 = load i64, ptr %si, align 8, !dbg !49
  %i.next83 = add i64 %i.cur82, 1, !dbg !49
  store i64 %i.next83, ptr %si, align 8, !dbg !49
  br label %for.cond67, !dbg !49

for.end70:                                        ; preds = %for.cond67
  %call84 = call i64 @MirBlock.__field_get_terminator(i64 %idx64), !dbg !41
  %blk_term = alloca i64, align 8, !dbg !41
  store i64 %call84, ptr %blk_term, align 8, !dbg !41
    #dbg_declare(ptr %blk_term, !18, !DIExpression(), !51)
  %body85 = load i64, ptr %body, align 8, !dbg !41
  %scope_of86 = load i64, ptr %scope_of, align 8, !dbg !41
  %errors87 = load i64, ptr %errors, align 8, !dbg !41
  %a.ptr88 = inttoptr i64 %call84 to ptr, !dbg !41
  %a.ptr89 = inttoptr i64 %body85 to ptr, !dbg !41
  %a.ptr90 = inttoptr i64 %scope_of86 to ptr, !dbg !41
  %a.ptr91 = inttoptr i64 %errors87 to ptr, !dbg !41
  call void @check_lifetime_term(ptr %a.ptr88, ptr %a.ptr89, ptr %a.ptr90, i64 %call2, ptr %a.ptr91), !dbg !41
  br label %for.inc45, !dbg !41
}

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @MirBody.__field_get_locals(i64)

declare i64 @CfgInfo.__field_get_num_blocks(i64)

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @MirLocal.__field_get_name(i64)

define internal i1 @is_arena_type(ptr %0) !dbg !52 {
entry:
  %name = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %name, align 8, !dbg !53
  %name1 = load ptr, ptr %name, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !53
  %call = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !53
  %cond = trunc i64 %call to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret i1 true, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !55
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !55
  %call4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !55
  %cond5 = trunc i64 %call4 to i1, !dbg !55
  br i1 %cond5, label %then6, label %else7, !dbg !55

then6:                                            ; preds = %merge
  ret i1 true, !dbg !56

else7:                                            ; preds = %merge
  br label %merge8, !dbg !56

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !56
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !56
  %call11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !56
  %cond12 = trunc i64 %call11 to i1, !dbg !56
  br i1 %cond12, label %then13, label %else14, !dbg !56

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !57

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !57

merge15:                                          ; preds = %else14
  ret i1 false, !dbg !58
}

declare i64 @set_u64(i64, i64, i64, i64)

declare noalias ptr @malloc(i32)

declare i64 @CfgInfo.__field_get_rpo_order(i64)

declare i64 @is_reachable(i64, i64)

declare i64 @MirBody.__field_get_blocks(i64)

declare i64 @MirBlock.__field_get_stmts(i64)

define internal void @check_lifetime_stmt(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4) !dbg !59 {
entry:
  %stmt = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %stmt, align 8, !dbg !42
  %body = alloca ptr, align 8, !dbg !42
  store ptr %1, ptr %body, align 8, !dbg !42
  %scope_of = alloca ptr, align 8, !dbg !42
  store ptr %2, ptr %scope_of, align 8, !dbg !42
  %num_locals = alloca i64, align 8, !dbg !42
  store i64 %3, ptr %num_locals, align 8, !dbg !42
  %errors = alloca ptr, align 8, !dbg !42
  store ptr %4, ptr %errors, align 8, !dbg !42
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !42
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !42
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !42
  %match.res = alloca i64, align 8, !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  %is.null = icmp eq i64 %fget, 0, !dbg !42
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !42

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !42
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !42
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !42
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !42
  br label %tag.done, !dbg !42

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !42
  br label %tag.done, !dbg !42

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !42
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !42
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !42
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !42
  %ctag = zext i8 %ctag.i8 to i64, !dbg !42
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !42
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !42

match.end:                                        ; preds = %match.arm45, %match.next41, %match.arm35, %match.arm25, %merge14
  %match.val = load i64, ptr %match.res, align 8, !dbg !65
  ret void, !dbg !65

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !42
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !42
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !42
  %call = call i64 @AssignMirInstr.__field_get_dest(i64 %payload), !dbg !66
  %call2 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !66
  %dest_lid = alloca i64, align 8, !dbg !66
  store i64 %call2, ptr %dest_lid, align 8, !dbg !66
    #dbg_declare(ptr %dest_lid, !61, !DIExpression(), !67)
  %num_locals3 = load i64, ptr %num_locals, align 8, !dbg !66
  %ge = icmp sge i64 %call2, %num_locals3, !dbg !66
  %ge.i64 = zext i1 %ge to i64, !dbg !66
  %cond = trunc i64 %ge.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

match.next:                                       ; preds = %tag.done
  %ctor.ptr26 = call ptr @MirInstr.Call(), !dbg !65
  %ctag.ptr27 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr26, i32 0, i32 0, !dbg !65
  %ctag.i828 = load i8, ptr %ctag.ptr27, align 1, !dbg !65
  %ctag29 = zext i8 %ctag.i828 to i64, !dbg !65
  %match.cmp30 = icmp eq i64 %tag, %ctag29, !dbg !65
  br i1 %match.cmp30, label %match.arm25, label %match.next31, !dbg !65

then:                                             ; preds = %match.arm
  ret void, !dbg !68

else:                                             ; preds = %match.arm
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %scope_of4 = load i64, ptr %scope_of, align 8, !dbg !69
  %idx = call i64 @List.__index(i64 %scope_of4, i64 %call2), !dbg !69
  %dest_scope = alloca i64, align 8, !dbg !69
  store i64 %idx, ptr %dest_scope, align 8, !dbg !69
    #dbg_declare(ptr %dest_scope, !62, !DIExpression(), !70)
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !71
  %fget6 = call i64 @AssignMirInstr.__field_get_value(ptr %xm.ptr5), !dbg !71
  %scope_of7 = load i64, ptr %scope_of, align 8, !dbg !71
  %num_locals8 = load i64, ptr %num_locals, align 8, !dbg !71
  %a.ptr = inttoptr i64 %fget6 to ptr, !dbg !71
  %a.ptr9 = inttoptr i64 %scope_of7 to ptr, !dbg !71
  %call10 = call i64 @rval_scope(ptr %a.ptr, ptr %a.ptr9, i64 %num_locals8), !dbg !71
  %src_scope = alloca i64, align 8, !dbg !71
  store i64 %call10, ptr %src_scope, align 8, !dbg !71
    #dbg_declare(ptr %src_scope, !63, !DIExpression(), !72)
  %gt = icmp sgt i64 %call10, %idx, !dbg !71
  %gt.i64 = zext i1 %gt to i64, !dbg !71
  %and.l = trunc i64 %gt.i64 to i1, !dbg !71
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !71

and.rhs:                                          ; preds = %merge
  %ne = icmp ne i64 %call10, 0, !dbg !71
  %ne.i64 = zext i1 %ne to i64, !dbg !71
  %and.r = trunc i64 %ne.i64 to i1, !dbg !71
  br label %and.merge, !dbg !71

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ne.i64, %and.rhs ], !dbg !71
  %cond11 = trunc i64 %and to i1, !dbg !71
  br i1 %cond11, label %then12, label %else13, !dbg !71

then12:                                           ; preds = %and.merge
  %body15 = load i64, ptr %body, align 8, !dbg !65
  %a.ptr16 = inttoptr i64 %body15 to ptr, !dbg !65
  %call17 = call ptr @local_name(ptr %a.ptr16, i64 %call2), !dbg !65
  %r.nat = ptrtoint ptr %call17 to i64, !dbg !65
  %name = alloca i64, align 8, !dbg !65
  store i64 %r.nat, ptr %name, align 8, !dbg !65
    #dbg_declare(ptr %name, !64, !DIExpression(), !73)
  %errors18 = load i64, ptr %errors, align 8, !dbg !65
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %stmt19 = load i64, ptr %stmt, align 8, !dbg !65
  %xm.ptr20 = inttoptr i64 %stmt19 to ptr, !dbg !65
  %fget21 = call i64 @MirStmt.__field_get_pos(ptr %xm.ptr20), !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !65
  store i64 %fget21, ptr %field, align 8, !dbg !65
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !65
  store i64 %r.nat, ptr %field22, align 8, !dbg !65
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !65
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field23, align 8, !dbg !65
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !65
  %call24 = call i64 @List.push(i64 %errors18, i64 %struct.i64), !dbg !65
  br label %merge14, !dbg !65

else13:                                           ; preds = %and.merge
  br label %merge14, !dbg !65

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %call24, %then12 ], [ 0, %else13 ], !dbg !65
  store i64 %ifval, ptr %match.res, align 8, !dbg !65
  br label %match.end, !dbg !65

match.arm25:                                      ; preds = %match.next
  %subj.ptr232 = inttoptr i64 %fget to ptr, !dbg !65
  %pay.ptr33 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr232, i32 0, i32 1, !dbg !65
  %payload34 = load i64, ptr %pay.ptr33, align 8, !dbg !65
  br label %match.end, !dbg !65

match.next31:                                     ; preds = %match.next
  %ctor.ptr36 = call ptr @MirInstr.Drop(), !dbg !65
  %ctag.ptr37 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr36, i32 0, i32 0, !dbg !65
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !65
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !65
  %match.cmp40 = icmp eq i64 %tag, %ctag39, !dbg !65
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !65

match.arm35:                                      ; preds = %match.next31
  %subj.ptr242 = inttoptr i64 %fget to ptr, !dbg !65
  %pay.ptr43 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr242, i32 0, i32 1, !dbg !65
  %payload44 = load i64, ptr %pay.ptr43, align 8, !dbg !65
  br label %match.end, !dbg !65

match.next41:                                     ; preds = %match.next31
  %ctor.ptr46 = call ptr @MirInstr.Phi(), !dbg !65
  %ctag.ptr47 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr46, i32 0, i32 0, !dbg !65
  %ctag.i848 = load i8, ptr %ctag.ptr47, align 1, !dbg !65
  %ctag49 = zext i8 %ctag.i848 to i64, !dbg !65
  %match.cmp50 = icmp eq i64 %tag, %ctag49, !dbg !65
  br i1 %match.cmp50, label %match.arm45, label %match.end, !dbg !65

match.arm45:                                      ; preds = %match.next41
  %subj.ptr251 = inttoptr i64 %fget to ptr, !dbg !65
  %pay.ptr52 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr251, i32 0, i32 1, !dbg !65
  %payload53 = load i64, ptr %pay.ptr52, align 8, !dbg !65
  br label %match.end, !dbg !65
}

declare i64 @MirBlock.__field_get_terminator(i64)

define internal void @check_lifetime_term(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4) !dbg !74 {
entry:
  %term = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %term, align 8, !dbg !65
  %body = alloca ptr, align 8, !dbg !65
  store ptr %1, ptr %body, align 8, !dbg !65
  %scope_of = alloca ptr, align 8, !dbg !65
  store ptr %2, ptr %scope_of, align 8, !dbg !65
  %num_locals = alloca i64, align 8, !dbg !65
  store i64 %3, ptr %num_locals, align 8, !dbg !65
  %errors = alloca ptr, align 8, !dbg !65
  store ptr %4, ptr %errors, align 8, !dbg !65
  %term1 = load i64, ptr %term, align 8, !dbg !65
  %xm.ptr = inttoptr i64 %term1 to ptr, !dbg !65
  %fget = call i64 @MirTerminator.__field_get_kind(ptr %xm.ptr), !dbg !65
  %match.res = alloca i64, align 8, !dbg !65
  store i64 0, ptr %match.res, align 8, !dbg !65
  %is.null = icmp eq i64 %fget, 0, !dbg !65
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !65

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !65
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !65
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !65
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !65
  br label %tag.done, !dbg !65

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !65
  br label %tag.done, !dbg !65

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !65
  %ctor.ptr = call ptr @MirTermKind.Return(), !dbg !65
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !65
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !65
  %ctag = zext i8 %ctag.i8 to i64, !dbg !65
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !65
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !65

match.end:                                        ; preds = %match.arm53, %match.next49, %match.arm43, %match.arm33, %match.arm23, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !77
  ret void, !dbg !77

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !65
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !65
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !65
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !65
  %fget3 = call i64 @ReturnMirTermKind.__field_get_has_value(ptr %xm.ptr2), !dbg !65
  %cond = trunc i64 %fget3 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

match.next:                                       ; preds = %tag.done
  %ctor.ptr24 = call ptr @MirTermKind.Goto(), !dbg !77
  %ctag.ptr25 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr24, i32 0, i32 0, !dbg !77
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !77
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !77
  %match.cmp28 = icmp eq i64 %tag, %ctag27, !dbg !77
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !77

then:                                             ; preds = %match.arm
  %xm.ptr4 = inttoptr i64 %payload to ptr, !dbg !77
  %fget5 = call i64 @ReturnMirTermKind.__field_get_value(ptr %xm.ptr4), !dbg !77
  %scope_of6 = load i64, ptr %scope_of, align 8, !dbg !77
  %num_locals7 = load i64, ptr %num_locals, align 8, !dbg !77
  %a.ptr = inttoptr i64 %fget5 to ptr, !dbg !77
  %a.ptr8 = inttoptr i64 %scope_of6 to ptr, !dbg !77
  %call = call i64 @op_scope(ptr %a.ptr, ptr %a.ptr8, i64 %num_locals7), !dbg !77
  %scope = alloca i64, align 8, !dbg !77
  store i64 %call, ptr %scope, align 8, !dbg !77
    #dbg_declare(ptr %scope, !76, !DIExpression(), !78)
  %ne = icmp ne i64 %call, 0, !dbg !77
  %ne.i64 = zext i1 %ne to i64, !dbg !77
  %cond9 = trunc i64 %ne.i64 to i1, !dbg !77
  br i1 %cond9, label %then10, label %else11, !dbg !77

else:                                             ; preds = %match.arm
  br label %merge, !dbg !77

merge:                                            ; preds = %else, %merge12
  %ifval22 = phi i64 [ %ifval, %merge12 ], [ 0, %else ], !dbg !77
  store i64 %ifval22, ptr %match.res, align 8, !dbg !77
  br label %match.end, !dbg !77

then10:                                           ; preds = %then
  %errors13 = load i64, ptr %errors, align 8, !dbg !77
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %struct14 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct14, i32 0, i32 0, !dbg !77
  store i64 0, ptr %field, align 8, !dbg !77
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct14, i32 0, i32 1, !dbg !77
  store i64 0, ptr %field15, align 8, !dbg !77
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct14, i32 0, i32 2, !dbg !77
  store i64 0, ptr %field16, align 8, !dbg !77
  %struct.i64 = ptrtoint ptr %struct14 to i64, !dbg !77
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !77
  store i64 %struct.i64, ptr %field17, align 8, !dbg !77
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !77
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !77
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !77
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field19, align 8, !dbg !77
  %struct.i6420 = ptrtoint ptr %struct to i64, !dbg !77
  %call21 = call i64 @List.push(i64 %errors13, i64 %struct.i6420), !dbg !77
  br label %merge12, !dbg !77

else11:                                           ; preds = %then
  br label %merge12, !dbg !77

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call21, %then10 ], [ 0, %else11 ], !dbg !77
  br label %merge, !dbg !77

match.arm23:                                      ; preds = %match.next
  %subj.ptr230 = inttoptr i64 %fget to ptr, !dbg !77
  %pay.ptr31 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr230, i32 0, i32 1, !dbg !77
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !77
  br label %match.end, !dbg !77

match.next29:                                     ; preds = %match.next
  %ctor.ptr34 = call ptr @MirTermKind.Branch(), !dbg !77
  %ctag.ptr35 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr34, i32 0, i32 0, !dbg !77
  %ctag.i836 = load i8, ptr %ctag.ptr35, align 1, !dbg !77
  %ctag37 = zext i8 %ctag.i836 to i64, !dbg !77
  %match.cmp38 = icmp eq i64 %tag, %ctag37, !dbg !77
  br i1 %match.cmp38, label %match.arm33, label %match.next39, !dbg !77

match.arm33:                                      ; preds = %match.next29
  %subj.ptr240 = inttoptr i64 %fget to ptr, !dbg !77
  %pay.ptr41 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr240, i32 0, i32 1, !dbg !77
  %payload42 = load i64, ptr %pay.ptr41, align 8, !dbg !77
  br label %match.end, !dbg !77

match.next39:                                     ; preds = %match.next29
  %ctor.ptr44 = call ptr @MirTermKind.Switch(), !dbg !77
  %ctag.ptr45 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr44, i32 0, i32 0, !dbg !77
  %ctag.i846 = load i8, ptr %ctag.ptr45, align 1, !dbg !77
  %ctag47 = zext i8 %ctag.i846 to i64, !dbg !77
  %match.cmp48 = icmp eq i64 %tag, %ctag47, !dbg !77
  br i1 %match.cmp48, label %match.arm43, label %match.next49, !dbg !77

match.arm43:                                      ; preds = %match.next39
  %subj.ptr250 = inttoptr i64 %fget to ptr, !dbg !77
  %pay.ptr51 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr250, i32 0, i32 1, !dbg !77
  %payload52 = load i64, ptr %pay.ptr51, align 8, !dbg !77
  br label %match.end, !dbg !77

match.next49:                                     ; preds = %match.next39
  %ctor.ptr54 = call ptr @MirTermKind.Unreachable(), !dbg !77
  %ctag.ptr55 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr54, i32 0, i32 0, !dbg !77
  %ctag.i856 = load i8, ptr %ctag.ptr55, align 1, !dbg !77
  %ctag57 = zext i8 %ctag.i856 to i64, !dbg !77
  %match.cmp58 = icmp eq i64 %tag, %ctag57, !dbg !77
  br i1 %match.cmp58, label %match.arm53, label %match.end, !dbg !77

match.arm53:                                      ; preds = %match.next49
  br label %match.end, !dbg !77
}

declare i64 @MirStmt.__field_get_kind(i64)

declare ptr @MirInstr.Assign(i64)

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare i64 @AssignMirInstr.__field_get_dest(i64)

define internal i64 @rval_scope(ptr %0, ptr %1, i64 %2) !dbg !79 {
entry:
  %rv = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %rv, align 8, !dbg !77
  %scope_of = alloca ptr, align 8, !dbg !77
  store ptr %1, ptr %scope_of, align 8, !dbg !77
  %n = alloca i64, align 8, !dbg !77
  store i64 %2, ptr %n, align 8, !dbg !77
  %rv1 = load ptr, ptr %rv, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %rv1 to i64, !dbg !77
  %match.res = alloca i64, align 8, !dbg !77
  store i64 0, ptr %match.res, align 8, !dbg !77
  %is.null = icmp eq i64 %v.i64, 0, !dbg !77
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !77

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %tag.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr, i32 0, i32 0, !dbg !77
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !77
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !77
  br label %tag.done, !dbg !77

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !77
  br label %tag.done, !dbg !77

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !77
  %ctor.ptr = call ptr @MirRVal.Use(), !dbg !77
  %ctag.ptr = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr, i32 0, i32 0, !dbg !77
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !77
  %ctag = zext i8 %ctag.i8 to i64, !dbg !77
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !77
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !77

match.end:                                        ; preds = %match.next67
  %match.val = load i64, ptr %match.res, align 8, !dbg !85
  ret i64 %match.val, !dbg !85

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !77
  %pay.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2, i32 0, i32 1, !dbg !77
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !77
  %scope_of2 = load i64, ptr %scope_of, align 8, !dbg !86
  %n3 = load i64, ptr %n, align 8, !dbg !86
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !86
  %a.ptr4 = inttoptr i64 %scope_of2 to ptr, !dbg !86
  %call = call i64 @op_scope(ptr %a.ptr, ptr %a.ptr4, i64 %n3), !dbg !86
  ret i64 %call, !dbg !86

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @MirRVal.BinaryOp(), !dbg !86
  %ctag.ptr7 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr6, i32 0, i32 0, !dbg !86
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !86
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !86
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !86
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !86

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !86
  %pay.ptr13 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr212, i32 0, i32 1, !dbg !86
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !86
  %xm.ptr = inttoptr i64 %payload14 to ptr, !dbg !87
  %fget = call i64 @BinaryOpMirRVal.__field_get_left(ptr %xm.ptr), !dbg !87
  %scope_of15 = load i64, ptr %scope_of, align 8, !dbg !87
  %n16 = load i64, ptr %n, align 8, !dbg !87
  %a.ptr17 = inttoptr i64 %fget to ptr, !dbg !87
  %a.ptr18 = inttoptr i64 %scope_of15 to ptr, !dbg !87
  %call19 = call i64 @op_scope(ptr %a.ptr17, ptr %a.ptr18, i64 %n16), !dbg !87
  %l = alloca i64, align 8, !dbg !87
  store i64 %call19, ptr %l, align 8, !dbg !87
    #dbg_declare(ptr %l, !81, !DIExpression(), !88)
  %xm.ptr20 = inttoptr i64 %payload14 to ptr, !dbg !89
  %fget21 = call i64 @BinaryOpMirRVal.__field_get_right(ptr %xm.ptr20), !dbg !89
  %scope_of22 = load i64, ptr %scope_of, align 8, !dbg !89
  %n23 = load i64, ptr %n, align 8, !dbg !89
  %a.ptr24 = inttoptr i64 %fget21 to ptr, !dbg !89
  %a.ptr25 = inttoptr i64 %scope_of22 to ptr, !dbg !89
  %call26 = call i64 @op_scope(ptr %a.ptr24, ptr %a.ptr25, i64 %n23), !dbg !89
  %r = alloca i64, align 8, !dbg !89
  store i64 %call26, ptr %r, align 8, !dbg !89
    #dbg_declare(ptr %r, !82, !DIExpression(), !90)
  %gt = icmp sgt i64 %call19, %call26, !dbg !89
  %gt.i64 = zext i1 %gt to i64, !dbg !89
  %cond = trunc i64 %gt.i64 to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

match.next11:                                     ; preds = %match.next
  %ctor.ptr28 = call ptr @MirRVal.UnaryOp(), !dbg !91
  %ctag.ptr29 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr28, i32 0, i32 0, !dbg !91
  %ctag.i830 = load i8, ptr %ctag.ptr29, align 1, !dbg !91
  %ctag31 = zext i8 %ctag.i830 to i64, !dbg !91
  %match.cmp32 = icmp eq i64 %tag, %ctag31, !dbg !91
  br i1 %match.cmp32, label %match.arm27, label %match.next33, !dbg !91

then:                                             ; preds = %match.arm5
  ret i64 %call19, !dbg !92

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  ret i64 %call26, !dbg !91

match.arm27:                                      ; preds = %match.next11
  %subj.ptr234 = inttoptr i64 %v.i64 to ptr, !dbg !91
  %pay.ptr35 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr234, i32 0, i32 1, !dbg !91
  %payload36 = load i64, ptr %pay.ptr35, align 8, !dbg !91
  %xm.ptr37 = inttoptr i64 %payload36 to ptr, !dbg !93
  %fget38 = call i64 @UnaryOpMirRVal.__field_get_operand(ptr %xm.ptr37), !dbg !93
  %scope_of39 = load i64, ptr %scope_of, align 8, !dbg !93
  %n40 = load i64, ptr %n, align 8, !dbg !93
  %a.ptr41 = inttoptr i64 %fget38 to ptr, !dbg !93
  %a.ptr42 = inttoptr i64 %scope_of39 to ptr, !dbg !93
  %call43 = call i64 @op_scope(ptr %a.ptr41, ptr %a.ptr42, i64 %n40), !dbg !93
  ret i64 %call43, !dbg !93

match.next33:                                     ; preds = %match.next11
  %ctor.ptr45 = call ptr @MirRVal.Ref(), !dbg !93
  %ctag.ptr46 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr45, i32 0, i32 0, !dbg !93
  %ctag.i847 = load i8, ptr %ctag.ptr46, align 1, !dbg !93
  %ctag48 = zext i8 %ctag.i847 to i64, !dbg !93
  %match.cmp49 = icmp eq i64 %tag, %ctag48, !dbg !93
  br i1 %match.cmp49, label %match.arm44, label %match.next50, !dbg !93

match.arm44:                                      ; preds = %match.next33
  %subj.ptr251 = inttoptr i64 %v.i64 to ptr, !dbg !93
  %pay.ptr52 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr251, i32 0, i32 1, !dbg !93
  %payload53 = load i64, ptr %pay.ptr52, align 8, !dbg !93
  %xm.ptr54 = inttoptr i64 %payload53 to ptr, !dbg !94
  %fget55 = call i64 @RefMirRVal.__field_get_place(ptr %xm.ptr54), !dbg !94
  %scope_of56 = load i64, ptr %scope_of, align 8, !dbg !94
  %n57 = load i64, ptr %n, align 8, !dbg !94
  %a.ptr58 = inttoptr i64 %fget55 to ptr, !dbg !94
  %a.ptr59 = inttoptr i64 %scope_of56 to ptr, !dbg !94
  %call60 = call i64 @place_scope(ptr %a.ptr58, ptr %a.ptr59, i64 %n57), !dbg !94
  ret i64 %call60, !dbg !94

match.next50:                                     ; preds = %match.next33
  %ctor.ptr62 = call ptr @MirRVal.Aggregate(), !dbg !94
  %ctag.ptr63 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr62, i32 0, i32 0, !dbg !94
  %ctag.i864 = load i8, ptr %ctag.ptr63, align 1, !dbg !94
  %ctag65 = zext i8 %ctag.i864 to i64, !dbg !94
  %match.cmp66 = icmp eq i64 %tag, %ctag65, !dbg !94
  br i1 %match.cmp66, label %match.arm61, label %match.next67, !dbg !94

match.arm61:                                      ; preds = %match.next50
  %subj.ptr268 = inttoptr i64 %v.i64 to ptr, !dbg !94
  %pay.ptr69 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr268, i32 0, i32 1, !dbg !94
  %payload70 = load i64, ptr %pay.ptr69, align 8, !dbg !94
  %max_scope = alloca i64, align 8, !dbg !95
  store i64 0, ptr %max_scope, align 8, !dbg !95
    #dbg_declare(ptr %max_scope, !83, !DIExpression(), !96)
  %xm.ptr71 = inttoptr i64 %payload70 to ptr, !dbg !97
  %fget72 = call i64 @AggregateMirRVal.__field_get_operands(ptr %xm.ptr71), !dbg !97
  %call73 = call i64 @List.len(i64 %fget72), !dbg !97
  %i = alloca i64, align 8, !dbg !97
  store i64 0, ptr %i, align 8, !dbg !97
  br label %for.cond, !dbg !97

match.next67:                                     ; preds = %match.next50
  %ctor.ptr92 = call ptr @MirRVal.Cast(), !dbg !98
  %ctag.ptr93 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr92, i32 0, i32 0, !dbg !98
  %ctag.i894 = load i8, ptr %ctag.ptr93, align 1, !dbg !98
  %ctag95 = zext i8 %ctag.i894 to i64, !dbg !98
  %match.cmp96 = icmp eq i64 %tag, %ctag95, !dbg !98
  br i1 %match.cmp96, label %match.arm91, label %match.end, !dbg !98

for.cond:                                         ; preds = %for.inc, %match.arm61
  %i74 = load i64, ptr %i, align 8, !dbg !97
  %cmp = icmp slt i64 %i74, %call73, !dbg !97
  br i1 %cmp, label %for.body, label %for.end, !dbg !97

for.body:                                         ; preds = %for.cond
  %xm.ptr75 = inttoptr i64 %payload70 to ptr, !dbg !99
  %fget76 = call i64 @AggregateMirRVal.__field_get_operands(ptr %xm.ptr75), !dbg !99
  %i77 = load i64, ptr %i, align 8, !dbg !99
  %idx = call i64 @List.__index(i64 %fget76, i64 %i77), !dbg !99
  %scope_of78 = load i64, ptr %scope_of, align 8, !dbg !99
  %n79 = load i64, ptr %n, align 8, !dbg !99
  %a.ptr80 = inttoptr i64 %idx to ptr, !dbg !99
  %a.ptr81 = inttoptr i64 %scope_of78 to ptr, !dbg !99
  %call82 = call i64 @op_scope(ptr %a.ptr80, ptr %a.ptr81, i64 %n79), !dbg !99
  %s = alloca i64, align 8, !dbg !99
  store i64 %call82, ptr %s, align 8, !dbg !99
    #dbg_declare(ptr %s, !84, !DIExpression(), !100)
  %max_scope83 = load i64, ptr %max_scope, align 8, !dbg !99
  %gt84 = icmp sgt i64 %call82, %max_scope83, !dbg !99
  %gt.i6485 = zext i1 %gt84 to i64, !dbg !99
  %cond86 = trunc i64 %gt.i6485 to i1, !dbg !99
  br i1 %cond86, label %then87, label %else88, !dbg !99

for.inc:                                          ; preds = %merge89
  %i.cur = load i64, ptr %i, align 8, !dbg !101
  %i.next = add i64 %i.cur, 1, !dbg !101
  store i64 %i.next, ptr %i, align 8, !dbg !101
  br label %for.cond, !dbg !101

for.end:                                          ; preds = %for.cond
  %max_scope90 = load i64, ptr %max_scope, align 8, !dbg !98
  ret i64 %max_scope90, !dbg !98

then87:                                           ; preds = %for.body
  store i64 %call82, ptr %max_scope, align 8, !dbg !101
  br label %merge89, !dbg !101

else88:                                           ; preds = %for.body
  br label %merge89, !dbg !101

merge89:                                          ; preds = %else88, %then87
  %ifval = phi i64 [ %call82, %then87 ], [ 0, %else88 ], !dbg !101
  br label %for.inc, !dbg !101

match.arm91:                                      ; preds = %match.next67
  %subj.ptr297 = inttoptr i64 %v.i64 to ptr, !dbg !98
  %pay.ptr98 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr297, i32 0, i32 1, !dbg !98
  %payload99 = load i64, ptr %pay.ptr98, align 8, !dbg !98
  %xm.ptr100 = inttoptr i64 %payload99 to ptr, !dbg !85
  %fget101 = call i64 @CastMirRVal.__field_get_operand(ptr %xm.ptr100), !dbg !85
  %scope_of102 = load i64, ptr %scope_of, align 8, !dbg !85
  %n103 = load i64, ptr %n, align 8, !dbg !85
  %a.ptr104 = inttoptr i64 %fget101 to ptr, !dbg !85
  %a.ptr105 = inttoptr i64 %scope_of102 to ptr, !dbg !85
  %call106 = call i64 @op_scope(ptr %a.ptr104, ptr %a.ptr105, i64 %n103), !dbg !85
  ret i64 %call106, !dbg !85
}

declare i64 @AssignMirInstr.__field_get_value(i64)

define internal ptr @local_name(ptr %0, i64 %1) !dbg !102 {
entry:
  %body = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %body, align 8, !dbg !58
  %lid = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %lid, align 8, !dbg !58
  %body1 = load i64, ptr %body, align 8, !dbg !106
  %call = call i64 @MirBody.__field_get_locals(i64 %body1), !dbg !106
  %locals = alloca i64, align 8, !dbg !106
  store i64 %call, ptr %locals, align 8, !dbg !106
    #dbg_declare(ptr %locals, !104, !DIExpression(), !107)
  %lid2 = load i64, ptr %lid, align 8, !dbg !106
  %call3 = call i64 @List.len(i64 %call), !dbg !106
  %lt = icmp slt i64 %lid2, %call3, !dbg !106
  %lt.i64 = zext i1 %lt to i64, !dbg !106
  %cond = trunc i64 %lt.i64 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

then:                                             ; preds = %entry
  %lid4 = load i64, ptr %lid, align 8, !dbg !108
  %call5 = call i64 @List.__index(i64 %call, i64 %lid4), !dbg !108
  %local = alloca i64, align 8, !dbg !108
  store i64 %call5, ptr %local, align 8, !dbg !108
    #dbg_declare(ptr %local, !105, !DIExpression(), !109)
  %call6 = call i64 @MirLocal.__field_get_name(i64 %call5), !dbg !110
  %ret.ptr = inttoptr i64 %call6 to ptr, !dbg !110
  ret ptr %ret.ptr, !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !111
}

declare i64 @MirStmt.__field_get_pos(i64)

declare ptr @MirInstr.Call(i64)

declare ptr @MirInstr.Drop(i64)

declare ptr @MirInstr.Phi(i64)

declare i64 @MirTerminator.__field_get_kind(i64)

declare ptr @MirTermKind.Return(i64)

declare i64 @ReturnMirTermKind.__field_get_has_value(i64)

define internal i64 @op_scope(ptr %0, ptr %1, i64 %2) !dbg !112 {
entry:
  %op = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %op, align 8, !dbg !85
  %scope_of = alloca ptr, align 8, !dbg !85
  store ptr %1, ptr %scope_of, align 8, !dbg !85
  %n = alloca i64, align 8, !dbg !85
  store i64 %2, ptr %n, align 8, !dbg !85
  %op1 = load ptr, ptr %op, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !85
  %match.res = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res, align 8, !dbg !85
  %is.null = icmp eq i64 %v.i64, 0, !dbg !85
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !85

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %tag.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr, i32 0, i32 0, !dbg !85
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !85
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !85
  br label %tag.done, !dbg !85

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !85
  br label %tag.done, !dbg !85

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !85
  %ctor.ptr = call ptr @MirOp.Place(), !dbg !85
  %ctag.ptr = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr, i32 0, i32 0, !dbg !85
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !85
  %ctag = zext i8 %ctag.i8 to i64, !dbg !85
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !85
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !85

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !113
  ret i64 %match.val, !dbg !113

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !85
  %pay.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr2, i32 0, i32 1, !dbg !85
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !85
  %scope_of2 = load i64, ptr %scope_of, align 8, !dbg !114
  %n3 = load i64, ptr %n, align 8, !dbg !114
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !114
  %a.ptr4 = inttoptr i64 %scope_of2 to ptr, !dbg !114
  %call = call i64 @place_scope(ptr %a.ptr, ptr %a.ptr4, i64 %n3), !dbg !114
  ret i64 %call, !dbg !114

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @MirOp.Constant(), !dbg !114
  %ctag.ptr7 = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr6, i32 0, i32 0, !dbg !114
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !114
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !114
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !114
  br i1 %match.cmp10, label %match.arm5, label %match.end, !dbg !114

match.arm5:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !114
  %pay.ptr12 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr211, i32 0, i32 1, !dbg !114
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !114
  ret i64 0, !dbg !113
}

declare i64 @ReturnMirTermKind.__field_get_value(i64)

declare ptr @MirTermKind.Goto(i64)

declare ptr @MirTermKind.Branch(i64)

declare ptr @MirTermKind.Switch(i64)

declare i64 @MirTermKind.Unreachable()

declare ptr @MirRVal.Use(i64)

declare ptr @MirRVal.BinaryOp(i64)

declare i64 @BinaryOpMirRVal.__field_get_left(i64)

declare i64 @BinaryOpMirRVal.__field_get_right(i64)

declare ptr @MirRVal.UnaryOp(i64)

declare i64 @UnaryOpMirRVal.__field_get_operand(i64)

declare ptr @MirRVal.Ref(i64)

define internal i64 @place_scope(ptr %0, ptr %1, i64 %2) !dbg !54 {
entry:
  %p = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %p, align 8, !dbg !113
  %scope_of = alloca ptr, align 8, !dbg !113
  store ptr %1, ptr %scope_of, align 8, !dbg !113
  %n = alloca i64, align 8, !dbg !113
  store i64 %2, ptr %n, align 8, !dbg !113
  %p1 = load i64, ptr %p, align 8, !dbg !113
  %xm.ptr = inttoptr i64 %p1 to ptr, !dbg !113
  %fget = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr), !dbg !113
  %n2 = load i64, ptr %n, align 8, !dbg !113
  %lt = icmp slt i64 %fget, %n2, !dbg !113
  %lt.i64 = zext i1 %lt to i64, !dbg !113
  %cond = trunc i64 %lt.i64 to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  %scope_of3 = load i64, ptr %scope_of, align 8, !dbg !115
  %p4 = load i64, ptr %p, align 8, !dbg !115
  %xm.ptr5 = inttoptr i64 %p4 to ptr, !dbg !115
  %fget6 = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr5), !dbg !115
  %idx = call i64 @List.__index(i64 %scope_of3, i64 %fget6), !dbg !115
  ret i64 %idx, !dbg !115

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  ret i64 0, !dbg !53
}

declare i64 @RefMirRVal.__field_get_place(i64)

declare ptr @MirRVal.Aggregate(i64)

declare i64 @AggregateMirRVal.__field_get_operands(i64)

declare ptr @MirRVal.Cast(i64)

declare i64 @CastMirRVal.__field_get_operand(i64)

declare ptr @MirOp.Place(i64)

declare ptr @MirOp.Constant(i64)

declare i64 @str_eq(ptr, ptr)

define i1 @has_lifetime_errors(ptr %0) !dbg !116 {
entry:
  %result = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %result, align 8, !dbg !111
  %result1 = load ptr, ptr %result, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !117
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !117
  %errors = load i64, ptr %field, align 8, !dbg !117
  %call = call i64 @List.len(i64 %errors), !dbg !117
  %gt = icmp sgt i64 %call, 0, !dbg !117
  %gt.i64 = zext i1 %gt to i64, !dbg !117
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !117
  ret i1 %r.i1, !dbg !117
}

define i64 @lifetime_error_count(ptr %0) !dbg !118 {
entry:
  %result = alloca ptr, align 8, !dbg !117
  store ptr %0, ptr %result, align 8, !dbg !117
  %result1 = load ptr, ptr %result, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !119
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !119
  %errors = load i64, ptr %field, align 8, !dbg !119
  %call = call i64 @List.len(i64 %errors), !dbg !119
  ret i64 %call, !dbg !119
}

define i64 @get_scope(ptr %0, i64 %1) !dbg !120 {
entry:
  %result = alloca ptr, align 8, !dbg !119
  store ptr %0, ptr %result, align 8, !dbg !119
  %local_id = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %local_id, align 8, !dbg !119
  %local_id1 = load i64, ptr %local_id, align 8, !dbg !119
  %result2 = load ptr, ptr %result, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %result2 to i64, !dbg !119
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !119
  %scope_of = load i64, ptr %field, align 8, !dbg !119
  %call = call i64 @List.len(i64 %scope_of), !dbg !119
  %lt = icmp slt i64 %local_id1, %call, !dbg !119
  %lt.i64 = zext i1 %lt to i64, !dbg !119
  %cond = trunc i64 %lt.i64 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  %result3 = load ptr, ptr %result, align 8, !dbg !121
  %v.i644 = ptrtoint ptr %result3 to i64, !dbg !121
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !121
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !121
  %scope_of7 = load i64, ptr %field6, align 8, !dbg !121
  %local_id8 = load i64, ptr %local_id, align 8, !dbg !121
  %idx = call i64 @List.__index(i64 %scope_of7, i64 %local_id8), !dbg !121
  ret i64 %idx, !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  ret i64 0, !dbg !122
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/lifetime.vl", directory: ".")
!2 = distinct !DISubprogram(name: "check_lifetimes", linkageName: "check_lifetimes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18}
!6 = !DILocalVariable(name: "errors", scope: !2, file: !1, line: 53, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "num_locals", scope: !2, file: !1, line: 54, type: !7)
!9 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 55, type: !7)
!10 = !DILocalVariable(name: "scope_of", scope: !2, file: !1, line: 57, type: !7)
!11 = !DILocalVariable(name: "num_arenas", scope: !2, file: !1, line: 63, type: !7)
!12 = !DILocalVariable(name: "local", scope: !2, file: !1, line: 65, type: !7)
!13 = !DILocalVariable(name: "lname", scope: !2, file: !1, line: 66, type: !7)
!14 = !DILocalVariable(name: "bid", scope: !2, file: !1, line: 82, type: !7)
!15 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 86, type: !7)
!16 = !DILocalVariable(name: "blk_stmts", scope: !2, file: !1, line: 87, type: !7)
!17 = !DILocalVariable(name: "stmt", scope: !2, file: !1, line: 89, type: !7)
!18 = !DILocalVariable(name: "blk_term", scope: !2, file: !1, line: 94, type: !7)
!19 = !DILocation(line: 53, column: 5, scope: !2)
!20 = !DILocation(line: 53, scope: !2)
!21 = !DILocation(line: 54, column: 5, scope: !2)
!22 = !DILocation(line: 54, scope: !2)
!23 = !DILocation(line: 55, column: 5, scope: !2)
!24 = !DILocation(line: 55, scope: !2)
!25 = !DILocation(line: 57, column: 5, scope: !2)
!26 = !DILocation(line: 57, scope: !2)
!27 = !DILocation(line: 58, column: 5, scope: !2)
!28 = !DILocation(line: 63, column: 5, scope: !2)
!29 = !DILocation(line: 63, scope: !2)
!30 = !DILocation(line: 64, column: 5, scope: !2)
!31 = !DILocation(line: 65, column: 9, scope: !2)
!32 = !DILocation(line: 65, scope: !2)
!33 = !DILocation(line: 66, column: 9, scope: !2)
!34 = !DILocation(line: 66, scope: !2)
!35 = !DILocation(line: 70, column: 22, scope: !2)
!36 = !DILocation(line: 68, column: 24, scope: !2)
!37 = !DILocation(line: 74, column: 9, scope: !2)
!38 = !DILocation(line: 81, column: 5, scope: !2)
!39 = !DILocation(line: 82, column: 9, scope: !2)
!40 = !DILocation(line: 82, scope: !2)
!41 = !DILocation(line: 94, column: 9, scope: !2)
!42 = !DILocation(line: 98, column: 5, scope: !2)
!43 = !DILocation(line: 84, column: 13, scope: !2)
!44 = !DILocation(line: 86, column: 9, scope: !2)
!45 = !DILocation(line: 86, scope: !2)
!46 = !DILocation(line: 87, column: 9, scope: !2)
!47 = !DILocation(line: 87, scope: !2)
!48 = !DILocation(line: 88, column: 9, scope: !2)
!49 = !DILocation(line: 89, column: 13, scope: !2)
!50 = !DILocation(line: 89, scope: !2)
!51 = !DILocation(line: 94, scope: !2)
!52 = distinct !DISubprogram(name: "is_arena_type", linkageName: "is_arena_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 205, column: 5, scope: !54)
!54 = distinct !DISubprogram(name: "place_scope", linkageName: "place_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 215, column: 32, scope: !52)
!56 = !DILocation(line: 216, column: 34, scope: !52)
!57 = !DILocation(line: 217, column: 37, scope: !52)
!58 = !DILocation(line: 218, column: 5, scope: !52)
!59 = distinct !DISubprogram(name: "check_lifetime_stmt", linkageName: "check_lifetime_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62, !63, !64}
!61 = !DILocalVariable(name: "dest_lid", scope: !59, file: !1, line: 116, type: !7)
!62 = !DILocalVariable(name: "dest_scope", scope: !59, file: !1, line: 120, type: !7)
!63 = !DILocalVariable(name: "src_scope", scope: !59, file: !1, line: 121, type: !7)
!64 = !DILocalVariable(name: "name", scope: !59, file: !1, line: 123, type: !7)
!65 = !DILocation(line: 123, column: 17, scope: !59)
!66 = !DILocation(line: 116, column: 13, scope: !59)
!67 = !DILocation(line: 116, scope: !59)
!68 = !DILocation(line: 118, column: 17, scope: !59)
!69 = !DILocation(line: 120, column: 13, scope: !59)
!70 = !DILocation(line: 120, scope: !59)
!71 = !DILocation(line: 121, column: 13, scope: !59)
!72 = !DILocation(line: 121, scope: !59)
!73 = !DILocation(line: 123, scope: !59)
!74 = distinct !DISubprogram(name: "check_lifetime_term", linkageName: "check_lifetime_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76}
!76 = !DILocalVariable(name: "scope", scope: !74, file: !1, line: 148, type: !7)
!77 = !DILocation(line: 148, column: 17, scope: !74)
!78 = !DILocation(line: 148, scope: !74)
!79 = distinct !DISubprogram(name: "rval_scope", linkageName: "rval_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83, !84}
!81 = !DILocalVariable(name: "l", scope: !79, file: !1, line: 173, type: !7)
!82 = !DILocalVariable(name: "r", scope: !79, file: !1, line: 174, type: !7)
!83 = !DILocalVariable(name: "max_scope", scope: !79, file: !1, line: 181, type: !7)
!84 = !DILocalVariable(name: "s", scope: !79, file: !1, line: 183, type: !7)
!85 = !DILocation(line: 190, column: 30, scope: !79)
!86 = !DILocation(line: 171, column: 30, scope: !79)
!87 = !DILocation(line: 173, column: 13, scope: !79)
!88 = !DILocation(line: 173, scope: !79)
!89 = !DILocation(line: 174, column: 13, scope: !79)
!90 = !DILocation(line: 174, scope: !79)
!91 = !DILocation(line: 176, column: 13, scope: !79)
!92 = !DILocation(line: 175, column: 24, scope: !79)
!93 = !DILocation(line: 178, column: 33, scope: !79)
!94 = !DILocation(line: 179, column: 29, scope: !79)
!95 = !DILocation(line: 181, column: 13, scope: !79)
!96 = !DILocation(line: 181, scope: !79)
!97 = !DILocation(line: 182, column: 13, scope: !79)
!98 = !DILocation(line: 188, column: 13, scope: !79)
!99 = !DILocation(line: 183, column: 17, scope: !79)
!100 = !DILocation(line: 183, scope: !79)
!101 = !DILocation(line: 185, column: 31, scope: !79)
!102 = distinct !DISubprogram(name: "local_name", linkageName: "local_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105}
!104 = !DILocalVariable(name: "locals", scope: !102, file: !1, line: 222, type: !7)
!105 = !DILocalVariable(name: "local", scope: !102, file: !1, line: 224, type: !7)
!106 = !DILocation(line: 222, column: 5, scope: !102)
!107 = !DILocation(line: 222, scope: !102)
!108 = !DILocation(line: 224, column: 9, scope: !102)
!109 = !DILocation(line: 224, scope: !102)
!110 = !DILocation(line: 225, column: 9, scope: !102)
!111 = !DILocation(line: 227, column: 5, scope: !102)
!112 = distinct !DISubprogram(name: "op_scope", linkageName: "op_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 197, column: 32, scope: !112)
!114 = !DILocation(line: 196, column: 29, scope: !112)
!115 = !DILocation(line: 203, column: 9, scope: !54)
!116 = distinct !DISubprogram(name: "has_lifetime_errors", linkageName: "has_lifetime_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 235, column: 5, scope: !116)
!118 = distinct !DISubprogram(name: "lifetime_error_count", linkageName: "lifetime_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 239, column: 5, scope: !118)
!120 = distinct !DISubprogram(name: "get_scope", linkageName: "get_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 244, column: 9, scope: !120)
!122 = !DILocation(line: 246, column: 5, scope: !120)
