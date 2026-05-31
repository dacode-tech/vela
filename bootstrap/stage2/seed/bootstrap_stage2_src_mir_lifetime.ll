; ModuleID = 'bootstrap/stage2/src/mir/lifetime.vl'
source_filename = "bootstrap/stage2/src/mir/lifetime.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@SCOPE_STATIC = constant i64 0
@.vstr = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"arena-allocated value may outlive its arena\00" }>
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"<return>\00" }>
@.vstr.2 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"cannot return arena-allocated value\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arena\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"scratch\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"temp_arena\00" }>
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>

define i64 @LifetimeError.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @LifetimeError.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LifetimeError.__field_get_local_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %local_name = load i64, ptr %f.ptr, align 8
  ret i64 %local_name
}

define i64 @LifetimeError.__field_set_local_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LifetimeError.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @LifetimeError.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LifetimeResult.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @LifetimeResult.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LifetimeResult.__field_get_scope_of(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %scope_of = load i64, ptr %f.ptr, align 8
  ret i64 %scope_of
}

define i64 @LifetimeResult.__field_set_scope_of(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LifetimeResult.__field_get_num_arenas(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %num_arenas = load i64, ptr %f.ptr, align 8
  ret i64 %num_arenas
}

define i64 @LifetimeResult.__field_set_num_arenas(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @check_lifetimes(i64 %0, i64 %1) !dbg !2 {
entry:
  %body = alloca i64, align 8
  store i64 %0, ptr %body, align 8
  %cfg = alloca i64, align 8
  store i64 %1, ptr %cfg, align 8
  %errors = alloca i64, align 8, !dbg !19
  %call = call i64 @List.new(), !dbg !19
  store i64 %call, ptr %errors, align 8, !dbg !19, !tbaa !20
    #dbg_declare(ptr %errors, !6, !DIExpression(), !24)
  %body1 = load i64, ptr %body, align 8, !dbg !25, !tbaa !20
  %s.ptr = inttoptr i64 %body1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  %locals = load i64, ptr %field, align 8, !dbg !25
  %call2 = call i64 @List.len(i64 %locals), !dbg !25
  %num_locals = alloca i64, align 8, !dbg !25
  store i64 %call2, ptr %num_locals, align 8, !dbg !25
    #dbg_declare(ptr %num_locals, !8, !DIExpression(), !26)
  %cfg3 = load i64, ptr %cfg, align 8, !dbg !27, !tbaa !20
  %s.ptr4 = inttoptr i64 %cfg3 to ptr, !dbg !27
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !27
  %num_blocks = load i64, ptr %field5, align 8, !dbg !27
  %n = alloca i64, align 8, !dbg !27
  store i64 %num_blocks, ptr %n, align 8, !dbg !27
    #dbg_declare(ptr %n, !9, !DIExpression(), !28)
  %scope_of = alloca i64, align 8, !dbg !29
  %call6 = call i64 @List.new(), !dbg !29
  store i64 %call6, ptr %scope_of, align 8, !dbg !29, !tbaa !20
    #dbg_declare(ptr %scope_of, !10, !DIExpression(), !30)
  %i = alloca i64, align 8, !dbg !31
  store i64 0, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.cond:                                         ; preds = %for.inc, %entry
  %i7 = load i64, ptr %i, align 8, !dbg !31
  %cmp = icmp slt i64 %i7, %call2, !dbg !31
  br i1 %cmp, label %for.body, label %for.end, !dbg !31

for.body:                                         ; preds = %for.cond
  %scope_of8 = load i64, ptr %scope_of, align 8, !dbg !31, !tbaa !20
  %call9 = call i64 @List.push(i64 %scope_of8, i64 0), !dbg !31
  br label %for.inc, !dbg !31

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !31
  %i.next = add i64 %i.cur, 1, !dbg !31
  store i64 %i.next, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.end:                                          ; preds = %for.cond
  %num_arenas = alloca i64, align 8, !dbg !32
  store i64 0, ptr %num_arenas, align 8, !dbg !32, !tbaa !20
    #dbg_declare(ptr %num_arenas, !11, !DIExpression(), !33)
  %i10 = alloca i64, align 8, !dbg !34
  store i64 0, ptr %i10, align 8, !dbg !34
  br label %for.cond11, !dbg !34

for.cond11:                                       ; preds = %for.inc13, %for.end
  %i15 = load i64, ptr %i10, align 8, !dbg !34
  %cmp16 = icmp slt i64 %i15, %call2, !dbg !34
  br i1 %cmp16, label %for.body12, label %for.end14, !dbg !34

for.body12:                                       ; preds = %for.cond11
  %body17 = load i64, ptr %body, align 8, !dbg !35, !tbaa !20
  %s.ptr18 = inttoptr i64 %body17 to ptr, !dbg !35
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !35
  %locals20 = load i64, ptr %field19, align 8, !dbg !35
  %i21 = load i64, ptr %i10, align 8, !dbg !35, !tbaa !20
  %idx = call i64 @List.__index(i64 %locals20, i64 %i21), !dbg !35
  %local = alloca i64, align 8, !dbg !35
  store i64 %idx, ptr %local, align 8, !dbg !35
    #dbg_declare(ptr %local, !12, !DIExpression(), !36)
  %call22 = call i64 @MirLocal.__field_get_name(i64 %idx), !dbg !37
  %lname = alloca i64, align 8, !dbg !37
  store i64 %call22, ptr %lname, align 8, !dbg !37
    #dbg_declare(ptr %lname, !13, !DIExpression(), !38)
  %call23 = call i64 @is_arena_type(i64 %call22), !dbg !37
  %cond = trunc i64 %call23 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

for.inc13:                                        ; preds = %merge
  %i.cur29 = load i64, ptr %i10, align 8, !dbg !39
  %i.next30 = add i64 %i.cur29, 1, !dbg !39
  store i64 %i.next30, ptr %i10, align 8, !dbg !39
  br label %for.cond11, !dbg !39

for.end14:                                        ; preds = %for.cond11
  %eq = icmp eq i64 %num_blocks, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond31 = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond31, label %then32, label %else33, !dbg !39

then:                                             ; preds = %for.body12
  %num_arenas24 = load i64, ptr %num_arenas, align 8, !dbg !40, !tbaa !20
  %add = add i64 %num_arenas24, 1, !dbg !40
  store i64 %add, ptr %num_arenas, align 8, !dbg !40, !tbaa !20
  %scope_of25 = load i64, ptr %scope_of, align 8, !dbg !39, !tbaa !20
  %i26 = load i64, ptr %i10, align 8, !dbg !39, !tbaa !20
  %num_arenas27 = load i64, ptr %num_arenas, align 8, !dbg !39, !tbaa !20
  %call28 = call i64 @set_u64(i64 %scope_of25, i64 %i26, i64 %num_arenas27, i64 %call2), !dbg !39
  store i64 %call28, ptr %scope_of, align 8, !dbg !39, !tbaa !20
  br label %merge, !dbg !39

else:                                             ; preds = %for.body12
  br label %merge, !dbg !39

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call28, %then ], [ 0, %else ], !dbg !39
  br label %for.inc13, !dbg !39

then32:                                           ; preds = %for.end14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %errors35 = load i64, ptr %errors, align 8, !dbg !41, !tbaa !20
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %errors35, ptr %field36, align 8, !dbg !41
  %scope_of37 = load i64, ptr %scope_of, align 8, !dbg !41, !tbaa !20
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %scope_of37, ptr %field38, align 8, !dbg !41
  %num_arenas39 = load i64, ptr %num_arenas, align 8, !dbg !41, !tbaa !20
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %num_arenas39, ptr %field40, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  ret i64 %struct.i64, !dbg !41

else33:                                           ; preds = %for.end14
  br label %merge34, !dbg !41

merge34:                                          ; preds = %else33
  %cfg41 = load i64, ptr %cfg, align 8, !dbg !42, !tbaa !20
  %s.ptr42 = inttoptr i64 %cfg41 to ptr, !dbg !42
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 8, !dbg !42
  %rpo_order = load i64, ptr %field43, align 8, !dbg !42
  %call44 = call i64 @List.len(i64 %rpo_order), !dbg !42
  %ri = alloca i64, align 8, !dbg !42
  store i64 0, ptr %ri, align 8, !dbg !42
  br label %for.cond45, !dbg !42

for.cond45:                                       ; preds = %for.inc47, %merge34
  %i49 = load i64, ptr %ri, align 8, !dbg !42
  %cmp50 = icmp slt i64 %i49, %call44, !dbg !42
  br i1 %cmp50, label %for.body46, label %for.end48, !dbg !42

for.body46:                                       ; preds = %for.cond45
  %cfg51 = load i64, ptr %cfg, align 8, !dbg !43, !tbaa !20
  %s.ptr52 = inttoptr i64 %cfg51 to ptr, !dbg !43
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 8, !dbg !43
  %rpo_order54 = load i64, ptr %field53, align 8, !dbg !43
  %ri55 = load i64, ptr %ri, align 8, !dbg !43, !tbaa !20
  %idx56 = call i64 @List.__index(i64 %rpo_order54, i64 %ri55), !dbg !43
  %bid = alloca i64, align 8, !dbg !43
  store i64 %idx56, ptr %bid, align 8, !dbg !43
    #dbg_declare(ptr %bid, !14, !DIExpression(), !44)
  %cfg57 = load i64, ptr %cfg, align 8, !dbg !43, !tbaa !20
  %call58 = call i64 @is_reachable(i64 %cfg57, i64 %idx56), !dbg !43
  %not.cmp = icmp eq i64 %call58, 0, !dbg !43
  %not = zext i1 %not.cmp to i64, !dbg !43
  %cond59 = trunc i64 %not to i1, !dbg !43
  br i1 %cond59, label %then60, label %else61, !dbg !43

for.inc47:                                        ; preds = %for.end73
  %i.cur92 = load i64, ptr %ri, align 8, !dbg !45
  %i.next93 = add i64 %i.cur92, 1, !dbg !45
  store i64 %i.next93, ptr %ri, align 8, !dbg !45
  br label %for.cond45, !dbg !45

for.end48:                                        ; preds = %for.cond45
  %struct94 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !46
  %errors95 = load i64, ptr %errors, align 8, !dbg !46, !tbaa !20
  %field96 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct94, i32 0, i32 0, !dbg !46
  store i64 %errors95, ptr %field96, align 8, !dbg !46
  %scope_of97 = load i64, ptr %scope_of, align 8, !dbg !46, !tbaa !20
  %field98 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct94, i32 0, i32 1, !dbg !46
  store i64 %scope_of97, ptr %field98, align 8, !dbg !46
  %num_arenas99 = load i64, ptr %num_arenas, align 8, !dbg !46, !tbaa !20
  %field100 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct94, i32 0, i32 2, !dbg !46
  store i64 %num_arenas99, ptr %field100, align 8, !dbg !46
  %struct.i64101 = ptrtoint ptr %struct94 to i64, !dbg !46
  ret i64 %struct.i64101, !dbg !46

then60:                                           ; preds = %for.body46
  br label %merge62, !dbg !47

else61:                                           ; preds = %for.body46
  br label %merge62, !dbg !47

merge62:                                          ; preds = %else61, %then60
  %ifval63 = phi i64 [ 0, %then60 ], [ 0, %else61 ], !dbg !47
  %body64 = load i64, ptr %body, align 8, !dbg !48, !tbaa !20
  %s.ptr65 = inttoptr i64 %body64 to ptr, !dbg !48
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 4, !dbg !48
  %blocks = load i64, ptr %field66, align 8, !dbg !48
  %idx67 = call i64 @List.__index(i64 %blocks, i64 %idx56), !dbg !48
  %blk = alloca i64, align 8, !dbg !48
  store i64 %idx67, ptr %blk, align 8, !dbg !48
    #dbg_declare(ptr %blk, !15, !DIExpression(), !49)
  %call68 = call i64 @MirBlock.__field_get_stmts(i64 %idx67), !dbg !50
  %blk_stmts = alloca i64, align 8, !dbg !50
  store i64 %call68, ptr %blk_stmts, align 8, !dbg !50
    #dbg_declare(ptr %blk_stmts, !16, !DIExpression(), !51)
  %call69 = call i64 @List.len(i64 %call68), !dbg !52
  %si = alloca i64, align 8, !dbg !52
  store i64 0, ptr %si, align 8, !dbg !52
  br label %for.cond70, !dbg !52

for.cond70:                                       ; preds = %for.inc72, %merge62
  %i74 = load i64, ptr %si, align 8, !dbg !52
  %cmp75 = icmp slt i64 %i74, %call69, !dbg !52
  br i1 %cmp75, label %for.body71, label %for.end73, !dbg !52

for.body71:                                       ; preds = %for.cond70
  %si76 = load i64, ptr %si, align 8, !dbg !53, !tbaa !20
  %idx77 = call i64 @List.__index(i64 %call68, i64 %si76), !dbg !53
  %stmt = alloca i64, align 8, !dbg !53
  store i64 %idx77, ptr %stmt, align 8, !dbg !53
    #dbg_declare(ptr %stmt, !17, !DIExpression(), !54)
  %body78 = load i64, ptr %body, align 8, !dbg !53, !tbaa !20
  %scope_of79 = load i64, ptr %scope_of, align 8, !dbg !53, !tbaa !20
  %ref = load ptr, ptr %scope_of, align 8, !dbg !53, !tbaa !55
  %errors80 = load i64, ptr %errors, align 8, !dbg !53, !tbaa !20
  %ref81 = load ptr, ptr %errors, align 8, !dbg !53, !tbaa !55
  %call82 = call i64 @check_lifetime_stmt(i64 %idx77, i64 %body78, ptr %ref, i64 %call2, ptr %ref81), !dbg !53
  br label %for.inc72, !dbg !53

for.inc72:                                        ; preds = %for.body71
  %i.cur83 = load i64, ptr %si, align 8, !dbg !53
  %i.next84 = add i64 %i.cur83, 1, !dbg !53
  store i64 %i.next84, ptr %si, align 8, !dbg !53
  br label %for.cond70, !dbg !53

for.end73:                                        ; preds = %for.cond70
  %call85 = call i64 @MirBlock.__field_get_terminator(i64 %idx67), !dbg !45
  %blk_term = alloca i64, align 8, !dbg !45
  store i64 %call85, ptr %blk_term, align 8, !dbg !45
    #dbg_declare(ptr %blk_term, !18, !DIExpression(), !57)
  %body86 = load i64, ptr %body, align 8, !dbg !45, !tbaa !20
  %scope_of87 = load i64, ptr %scope_of, align 8, !dbg !45, !tbaa !20
  %ref88 = load ptr, ptr %scope_of, align 8, !dbg !45, !tbaa !55
  %errors89 = load i64, ptr %errors, align 8, !dbg !45, !tbaa !20
  %ref90 = load ptr, ptr %errors, align 8, !dbg !45, !tbaa !55
  %call91 = call i64 @check_lifetime_term(i64 %call85, i64 %body86, ptr %ref88, i64 %call2, ptr %ref90), !dbg !45
  br label %for.inc47, !dbg !45
}

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @MirLocal.__field_get_name(i64)

define internal i64 @is_arena_type(i64 %0) !dbg !58 {
entry:
  %name = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %name, align 8, !dbg !59
  %name1 = load i64, ptr %name, align 8, !dbg !59, !tbaa !20
  %call = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !59
  %cond = trunc i64 %call to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret i64 1, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !61, !tbaa !20
  %call3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !61
  %cond4 = trunc i64 %call3 to i1, !dbg !61
  br i1 %cond4, label %then5, label %else6, !dbg !61

then5:                                            ; preds = %merge
  ret i64 1, !dbg !62

else6:                                            ; preds = %merge
  br label %merge7, !dbg !62

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !62, !tbaa !20
  %call9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !62
  %cond10 = trunc i64 %call9 to i1, !dbg !62
  br i1 %cond10, label %then11, label %else12, !dbg !62

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !63

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !63

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !64
}

declare i64 @set_u64(i64, i64, i64, i64)

declare noalias ptr @malloc(i32)

declare i64 @is_reachable(i64, i64)

declare i64 @MirBlock.__field_get_stmts(i64)

define internal i64 @check_lifetime_stmt(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !65 {
entry:
  %stmt = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %stmt, align 8, !dbg !46
  %body = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %body, align 8, !dbg !46
  %scope_of = alloca i64, align 8, !dbg !46
  store i64 %2, ptr %scope_of, align 8, !dbg !46
  %num_locals = alloca i64, align 8, !dbg !46
  store i64 %3, ptr %num_locals, align 8, !dbg !46
  %errors = alloca i64, align 8, !dbg !46
  store i64 %4, ptr %errors, align 8, !dbg !46
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !46, !tbaa !20
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !46
  %kind = load i64, ptr %field, align 8, !dbg !46
  %match.res = alloca i64, align 8, !dbg !46
  store i64 0, ptr %match.res, align 8, !dbg !46
  %tag = and i64 %kind, 255, !dbg !46
  %match.cmp = icmp eq i64 %tag, 0, !dbg !46
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !46

match.end:                                        ; preds = %match.arm31, %match.next29, %match.arm27, %match.arm23, %merge13
  %match.val = load i64, ptr %match.res, align 8, !dbg !71
  ret i64 %match.val, !dbg !71

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !46
  %call = call i64 @AssignMirInstr.__field_get_dest(i64 %payload), !dbg !72
  %call2 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !72
  %dest_lid = alloca i64, align 8, !dbg !72
  store i64 %call2, ptr %dest_lid, align 8, !dbg !72
    #dbg_declare(ptr %dest_lid, !67, !DIExpression(), !73)
  %num_locals3 = load i64, ptr %num_locals, align 8, !dbg !72, !tbaa !20
  %ge = icmp sge i64 %call2, %num_locals3, !dbg !72
  %ge.i64 = zext i1 %ge to i64, !dbg !72
  %cond = trunc i64 %ge.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

match.next:                                       ; preds = %entry
  %match.cmp24 = icmp eq i64 %tag, 1, !dbg !71
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !71

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !74

else:                                             ; preds = %match.arm
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %scope_of4 = load i64, ptr %scope_of, align 8, !dbg !75, !tbaa !20
  %tget = call i64 @__typed_list_get_8(i64 %scope_of4, i64 %call2), !dbg !75
  %dest_scope = alloca i64, align 8, !dbg !75
  store i64 %tget, ptr %dest_scope, align 8, !dbg !75
    #dbg_declare(ptr %dest_scope, !68, !DIExpression(), !76)
  %s.ptr5 = inttoptr i64 %payload to ptr, !dbg !77
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !77
  %value = load i64, ptr %field6, align 8, !dbg !77
  %scope_of7 = load i64, ptr %scope_of, align 8, !dbg !77, !tbaa !20
  %num_locals8 = load i64, ptr %num_locals, align 8, !dbg !77, !tbaa !20
  %call9 = call i64 @rval_scope(i64 %value, i64 %scope_of7, i64 %num_locals8), !dbg !77
  %src_scope = alloca i64, align 8, !dbg !77
  store i64 %call9, ptr %src_scope, align 8, !dbg !77
    #dbg_declare(ptr %src_scope, !69, !DIExpression(), !78)
  %gt = icmp sgt i64 %call9, %tget, !dbg !77
  %gt.i64 = zext i1 %gt to i64, !dbg !77
  %and.l = trunc i64 %gt.i64 to i1, !dbg !77
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !77

and.rhs:                                          ; preds = %merge
  %ne = icmp ne i64 %call9, 0, !dbg !77
  %ne.i64 = zext i1 %ne to i64, !dbg !77
  %and.r = trunc i64 %ne.i64 to i1, !dbg !77
  br label %and.merge, !dbg !77

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ne.i64, %and.rhs ], !dbg !77
  %cond10 = trunc i64 %and to i1, !dbg !77
  br i1 %cond10, label %then11, label %else12, !dbg !77

then11:                                           ; preds = %and.merge
  %body14 = load i64, ptr %body, align 8, !dbg !71, !tbaa !20
  %call15 = call i64 @local_name(i64 %body14, i64 %call2), !dbg !71
  %name = alloca i64, align 8, !dbg !71
  store i64 %call15, ptr %name, align 8, !dbg !71
    #dbg_declare(ptr %name, !70, !DIExpression(), !79)
  %errors16 = load i64, ptr %errors, align 8, !dbg !71, !tbaa !20
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %stmt17 = load i64, ptr %stmt, align 8, !dbg !71, !tbaa !20
  %s.ptr18 = inttoptr i64 %stmt17 to ptr, !dbg !71
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !71
  %pos = load i64, ptr %field19, align 8, !dbg !71
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !71
  store i64 %pos, ptr %field20, align 8, !dbg !71
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !71
  store i64 %call15, ptr %field21, align 8, !dbg !71
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !71
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !71
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !71
  %5 = call i64 @__typed_list_push_8(i64 %errors16, i64 %struct.i64), !dbg !71
  br label %merge13, !dbg !71

else12:                                           ; preds = %and.merge
  br label %merge13, !dbg !71

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %5, %then11 ], [ 0, %else12 ], !dbg !71
  store i64 %ifval, ptr %match.res, align 8, !dbg !71
  br label %match.end, !dbg !71

match.arm23:                                      ; preds = %match.next
  %payload26 = ashr i64 %kind, 8, !dbg !71
  br label %match.end, !dbg !71

match.next25:                                     ; preds = %match.next
  %match.cmp28 = icmp eq i64 %tag, 2, !dbg !71
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !71

match.arm27:                                      ; preds = %match.next25
  %payload30 = ashr i64 %kind, 8, !dbg !71
  br label %match.end, !dbg !71

match.next29:                                     ; preds = %match.next25
  %match.cmp32 = icmp eq i64 %tag, 3, !dbg !71
  br i1 %match.cmp32, label %match.arm31, label %match.end, !dbg !71

match.arm31:                                      ; preds = %match.next29
  %payload33 = ashr i64 %kind, 8, !dbg !71
  br label %match.end, !dbg !71
}

declare i64 @MirBlock.__field_get_terminator(i64)

define internal i64 @check_lifetime_term(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !80 {
entry:
  %term = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %term, align 8, !dbg !71
  %body = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %body, align 8, !dbg !71
  %scope_of = alloca i64, align 8, !dbg !71
  store i64 %2, ptr %scope_of, align 8, !dbg !71
  %num_locals = alloca i64, align 8, !dbg !71
  store i64 %3, ptr %num_locals, align 8, !dbg !71
  %errors = alloca i64, align 8, !dbg !71
  store i64 %4, ptr %errors, align 8, !dbg !71
  %term1 = load i64, ptr %term, align 8, !dbg !71, !tbaa !20
  %s.ptr = inttoptr i64 %term1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  %kind = load i64, ptr %field, align 8, !dbg !71
  %match.res = alloca i64, align 8, !dbg !71
  store i64 0, ptr %match.res, align 8, !dbg !71
  %tag = and i64 %kind, 255, !dbg !71
  %match.cmp = icmp eq i64 %tag, 3, !dbg !71
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !71

match.end:                                        ; preds = %match.arm34, %match.next32, %match.arm30, %match.arm26, %match.arm22, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !83
  ret i64 %match.val, !dbg !83

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !71
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !71
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !71
  %has_value = load i64, ptr %field3, align 8, !dbg !71
  %cond = trunc i64 %has_value to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

match.next:                                       ; preds = %entry
  %match.cmp23 = icmp eq i64 %tag, 1, !dbg !83
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !83

then:                                             ; preds = %match.arm
  %s.ptr4 = inttoptr i64 %payload to ptr, !dbg !83
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !83
  %value = load i64, ptr %field5, align 8, !dbg !83
  %scope_of6 = load i64, ptr %scope_of, align 8, !dbg !83, !tbaa !20
  %num_locals7 = load i64, ptr %num_locals, align 8, !dbg !83, !tbaa !20
  %call = call i64 @op_scope(i64 %value, i64 %scope_of6, i64 %num_locals7), !dbg !83
  %scope = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %scope, align 8, !dbg !83
    #dbg_declare(ptr %scope, !82, !DIExpression(), !84)
  %ne = icmp ne i64 %call, 0, !dbg !83
  %ne.i64 = zext i1 %ne to i64, !dbg !83
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !83
  br i1 %cond8, label %then9, label %else10, !dbg !83

else:                                             ; preds = %match.arm
  br label %merge, !dbg !83

merge:                                            ; preds = %else, %merge11
  %ifval21 = phi i64 [ %ifval, %merge11 ], [ 0, %else ], !dbg !83
  store i64 %ifval21, ptr %match.res, align 8, !dbg !83
  br label %match.end, !dbg !83

then9:                                            ; preds = %then
  %errors12 = load i64, ptr %errors, align 8, !dbg !83, !tbaa !20
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !83
  store i64 0, ptr %field14, align 8, !dbg !83
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 2, !dbg !83
  store i64 0, ptr %field15, align 8, !dbg !83
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 3, !dbg !83
  store i64 0, ptr %field16, align 8, !dbg !83
  %struct.i64 = ptrtoint ptr %struct13 to i64, !dbg !83
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !83
  store i64 %struct.i64, ptr %field17, align 8, !dbg !83
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !83
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field19, align 8, !dbg !83
  %struct.i6420 = ptrtoint ptr %struct to i64, !dbg !83
  %5 = call i64 @__typed_list_push_8(i64 %errors12, i64 %struct.i6420), !dbg !83
  br label %merge11, !dbg !83

else10:                                           ; preds = %then
  br label %merge11, !dbg !83

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %5, %then9 ], [ 0, %else10 ], !dbg !83
  br label %merge, !dbg !83

match.arm22:                                      ; preds = %match.next
  %payload25 = ashr i64 %kind, 8, !dbg !83
  br label %match.end, !dbg !83

match.next24:                                     ; preds = %match.next
  %match.cmp27 = icmp eq i64 %tag, 2, !dbg !83
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !83

match.arm26:                                      ; preds = %match.next24
  %payload29 = ashr i64 %kind, 8, !dbg !83
  br label %match.end, !dbg !83

match.next28:                                     ; preds = %match.next24
  %match.cmp31 = icmp eq i64 %tag, 4, !dbg !83
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !83

match.arm30:                                      ; preds = %match.next28
  %payload33 = ashr i64 %kind, 8, !dbg !83
  br label %match.end, !dbg !83

match.next32:                                     ; preds = %match.next28
  %match.cmp35 = icmp eq i64 %tag, 0, !dbg !83
  br i1 %match.cmp35, label %match.arm34, label %match.end, !dbg !83

match.arm34:                                      ; preds = %match.next32
  br label %match.end, !dbg !83
}

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare i64 @AssignMirInstr.__field_get_dest(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @rval_scope(i64 %0, i64 %1, i64 %2) !dbg !85 {
entry:
  %rv = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %rv, align 8, !dbg !83
  %scope_of = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %scope_of, align 8, !dbg !83
  %n = alloca i64, align 8, !dbg !83
  store i64 %2, ptr %n, align 8, !dbg !83
  %rv1 = load i64, ptr %rv, align 8, !dbg !83, !tbaa !20
  %match.res = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  %tag = and i64 %rv1, 255, !dbg !83
  %match.cmp = icmp eq i64 %tag, 0, !dbg !83
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !83

match.end:                                        ; preds = %match.next36
  %match.val = load i64, ptr %match.res, align 8, !dbg !91
  ret i64 %match.val, !dbg !91

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %rv1, 8, !dbg !83
  %scope_of2 = load i64, ptr %scope_of, align 8, !dbg !92, !tbaa !20
  %n3 = load i64, ptr %n, align 8, !dbg !92, !tbaa !20
  %call = call i64 @op_scope(i64 %payload, i64 %scope_of2, i64 %n3), !dbg !92
  ret i64 %call, !dbg !92

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !92
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !92

match.arm4:                                       ; preds = %match.next
  %payload7 = ashr i64 %rv1, 8, !dbg !92
  %s.ptr = inttoptr i64 %payload7 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !93
  %left = load i64, ptr %field, align 8, !dbg !93
  %scope_of8 = load i64, ptr %scope_of, align 8, !dbg !93, !tbaa !20
  %n9 = load i64, ptr %n, align 8, !dbg !93, !tbaa !20
  %call10 = call i64 @op_scope(i64 %left, i64 %scope_of8, i64 %n9), !dbg !93
  %l = alloca i64, align 8, !dbg !93
  store i64 %call10, ptr %l, align 8, !dbg !93
    #dbg_declare(ptr %l, !87, !DIExpression(), !94)
  %s.ptr11 = inttoptr i64 %payload7 to ptr, !dbg !95
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !95
  %right = load i64, ptr %field12, align 8, !dbg !95
  %scope_of13 = load i64, ptr %scope_of, align 8, !dbg !95, !tbaa !20
  %n14 = load i64, ptr %n, align 8, !dbg !95, !tbaa !20
  %call15 = call i64 @op_scope(i64 %right, i64 %scope_of13, i64 %n14), !dbg !95
  %r = alloca i64, align 8, !dbg !95
  store i64 %call15, ptr %r, align 8, !dbg !95
    #dbg_declare(ptr %r, !88, !DIExpression(), !96)
  %gt = icmp sgt i64 %call10, %call15, !dbg !95
  %gt.i64 = zext i1 %gt to i64, !dbg !95
  %cond = trunc i64 %gt.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

match.next6:                                      ; preds = %match.next
  %match.cmp17 = icmp eq i64 %tag, 2, !dbg !97
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !97

then:                                             ; preds = %match.arm4
  ret i64 %call10, !dbg !98

else:                                             ; preds = %match.arm4
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  ret i64 %call15, !dbg !97

match.arm16:                                      ; preds = %match.next6
  %payload19 = ashr i64 %rv1, 8, !dbg !97
  %s.ptr20 = inttoptr i64 %payload19 to ptr, !dbg !99
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !99
  %operand = load i64, ptr %field21, align 8, !dbg !99
  %scope_of22 = load i64, ptr %scope_of, align 8, !dbg !99, !tbaa !20
  %n23 = load i64, ptr %n, align 8, !dbg !99, !tbaa !20
  %call24 = call i64 @op_scope(i64 %operand, i64 %scope_of22, i64 %n23), !dbg !99
  ret i64 %call24, !dbg !99

match.next18:                                     ; preds = %match.next6
  %match.cmp26 = icmp eq i64 %tag, 3, !dbg !99
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !99

match.arm25:                                      ; preds = %match.next18
  %payload28 = ashr i64 %rv1, 8, !dbg !99
  %s.ptr29 = inttoptr i64 %payload28 to ptr, !dbg !100
  %field30 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !100
  %place = load i64, ptr %field30, align 8, !dbg !100
  %scope_of31 = load i64, ptr %scope_of, align 8, !dbg !100, !tbaa !20
  %n32 = load i64, ptr %n, align 8, !dbg !100, !tbaa !20
  %call33 = call i64 @place_scope(i64 %place, i64 %scope_of31, i64 %n32), !dbg !100
  ret i64 %call33, !dbg !100

match.next27:                                     ; preds = %match.next18
  %match.cmp35 = icmp eq i64 %tag, 4, !dbg !100
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !100

match.arm34:                                      ; preds = %match.next27
  %payload37 = ashr i64 %rv1, 8, !dbg !100
  %max_scope = alloca i64, align 8, !dbg !101
  store i64 0, ptr %max_scope, align 8, !dbg !101, !tbaa !20
    #dbg_declare(ptr %max_scope, !89, !DIExpression(), !102)
  %s.ptr38 = inttoptr i64 %payload37 to ptr, !dbg !103
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !103
  %operands = load i64, ptr %field39, align 8, !dbg !103
  %call40 = call i64 @List.len(i64 %operands), !dbg !103
  %i = alloca i64, align 8, !dbg !103
  store i64 0, ptr %i, align 8, !dbg !103
  br label %for.cond, !dbg !103

match.next36:                                     ; preds = %match.next27
  %match.cmp58 = icmp eq i64 %tag, 5, !dbg !104
  br i1 %match.cmp58, label %match.arm57, label %match.end, !dbg !104

for.cond:                                         ; preds = %for.inc, %match.arm34
  %i41 = load i64, ptr %i, align 8, !dbg !103
  %cmp = icmp slt i64 %i41, %call40, !dbg !103
  br i1 %cmp, label %for.body, label %for.end, !dbg !103

for.body:                                         ; preds = %for.cond
  %s.ptr42 = inttoptr i64 %payload37 to ptr, !dbg !105
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !105
  %operands44 = load i64, ptr %field43, align 8, !dbg !105
  %i45 = load i64, ptr %i, align 8, !dbg !105, !tbaa !20
  %idx = call i64 @List.__index(i64 %operands44, i64 %i45), !dbg !105
  %scope_of46 = load i64, ptr %scope_of, align 8, !dbg !105, !tbaa !20
  %n47 = load i64, ptr %n, align 8, !dbg !105, !tbaa !20
  %call48 = call i64 @op_scope(i64 %idx, i64 %scope_of46, i64 %n47), !dbg !105
  %s = alloca i64, align 8, !dbg !105
  store i64 %call48, ptr %s, align 8, !dbg !105
    #dbg_declare(ptr %s, !90, !DIExpression(), !106)
  %max_scope49 = load i64, ptr %max_scope, align 8, !dbg !105, !tbaa !20
  %gt50 = icmp sgt i64 %call48, %max_scope49, !dbg !105
  %gt.i6451 = zext i1 %gt50 to i64, !dbg !105
  %cond52 = trunc i64 %gt.i6451 to i1, !dbg !105
  br i1 %cond52, label %then53, label %else54, !dbg !105

for.inc:                                          ; preds = %merge55
  %i.cur = load i64, ptr %i, align 8, !dbg !107
  %i.next = add i64 %i.cur, 1, !dbg !107
  store i64 %i.next, ptr %i, align 8, !dbg !107
  br label %for.cond, !dbg !107

for.end:                                          ; preds = %for.cond
  %max_scope56 = load i64, ptr %max_scope, align 8, !dbg !104, !tbaa !20
  ret i64 %max_scope56, !dbg !104

then53:                                           ; preds = %for.body
  store i64 %call48, ptr %max_scope, align 8, !dbg !107, !tbaa !20
  br label %merge55, !dbg !107

else54:                                           ; preds = %for.body
  br label %merge55, !dbg !107

merge55:                                          ; preds = %else54, %then53
  %ifval = phi i64 [ %call48, %then53 ], [ 0, %else54 ], !dbg !107
  br label %for.inc, !dbg !107

match.arm57:                                      ; preds = %match.next36
  %payload59 = ashr i64 %rv1, 8, !dbg !104
  %s.ptr60 = inttoptr i64 %payload59 to ptr, !dbg !91
  %field61 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !91
  %operand62 = load i64, ptr %field61, align 8, !dbg !91
  %scope_of63 = load i64, ptr %scope_of, align 8, !dbg !91, !tbaa !20
  %n64 = load i64, ptr %n, align 8, !dbg !91, !tbaa !20
  %call65 = call i64 @op_scope(i64 %operand62, i64 %scope_of63, i64 %n64), !dbg !91
  ret i64 %call65, !dbg !91
}

define internal i64 @local_name(i64 %0, i64 %1) !dbg !108 {
entry:
  %body = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %body, align 8, !dbg !64
  %lid = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %lid, align 8, !dbg !64
  %body1 = load i64, ptr %body, align 8, !dbg !112, !tbaa !20
  %call = call i64 @MirBody.__field_get_locals(i64 %body1), !dbg !112
  %locals = alloca i64, align 8, !dbg !112
  store i64 %call, ptr %locals, align 8, !dbg !112
    #dbg_declare(ptr %locals, !110, !DIExpression(), !113)
  %lid2 = load i64, ptr %lid, align 8, !dbg !112, !tbaa !20
  %call3 = call i64 @List.len(i64 %call), !dbg !112
  %lt = icmp slt i64 %lid2, %call3, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

then:                                             ; preds = %entry
  %lid4 = load i64, ptr %lid, align 8, !dbg !114, !tbaa !20
  %call5 = call i64 @List.__index(i64 %call, i64 %lid4), !dbg !114
  %local = alloca i64, align 8, !dbg !114
  store i64 %call5, ptr %local, align 8, !dbg !114
    #dbg_declare(ptr %local, !111, !DIExpression(), !115)
  %call6 = call i64 @MirLocal.__field_get_name(i64 %call5), !dbg !116
  ret i64 %call6, !dbg !116

else:                                             ; preds = %entry
  br label %merge, !dbg !116

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !117
}

declare i64 @__typed_list_push_8(i64, i64)

define internal i64 @op_scope(i64 %0, i64 %1, i64 %2) !dbg !118 {
entry:
  %op = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %op, align 8, !dbg !91
  %scope_of = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %scope_of, align 8, !dbg !91
  %n = alloca i64, align 8, !dbg !91
  store i64 %2, ptr %n, align 8, !dbg !91
  %op1 = load i64, ptr %op, align 8, !dbg !91, !tbaa !20
  %match.res = alloca i64, align 8, !dbg !91
  store i64 0, ptr %match.res, align 8, !dbg !91
  %tag = and i64 %op1, 255, !dbg !91
  %match.cmp = icmp eq i64 %tag, 1, !dbg !91
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !91

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !119
  ret i64 %match.val, !dbg !119

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %op1, 8, !dbg !91
  %scope_of2 = load i64, ptr %scope_of, align 8, !dbg !120, !tbaa !20
  %n3 = load i64, ptr %n, align 8, !dbg !120, !tbaa !20
  %call = call i64 @place_scope(i64 %payload, i64 %scope_of2, i64 %n3), !dbg !120
  ret i64 %call, !dbg !120

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 0, !dbg !120
  br i1 %match.cmp5, label %match.arm4, label %match.end, !dbg !120

match.arm4:                                       ; preds = %match.next
  %payload6 = ashr i64 %op1, 8, !dbg !120
  ret i64 0, !dbg !119
}

define internal i64 @place_scope(i64 %0, i64 %1, i64 %2) !dbg !60 {
entry:
  %p = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %p, align 8, !dbg !119
  %scope_of = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %scope_of, align 8, !dbg !119
  %n = alloca i64, align 8, !dbg !119
  store i64 %2, ptr %n, align 8, !dbg !119
  %p1 = load i64, ptr %p, align 8, !dbg !119, !tbaa !20
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !119
  %local_id = load i64, ptr %field, align 8, !dbg !119
  %n2 = load i64, ptr %n, align 8, !dbg !119, !tbaa !20
  %lt = icmp slt i64 %local_id, %n2, !dbg !119
  %lt.i64 = zext i1 %lt to i64, !dbg !119
  %cond = trunc i64 %lt.i64 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  %scope_of3 = load i64, ptr %scope_of, align 8, !dbg !121, !tbaa !20
  %p4 = load i64, ptr %p, align 8, !dbg !121, !tbaa !20
  %s.ptr5 = inttoptr i64 %p4 to ptr, !dbg !121
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !121
  %local_id7 = load i64, ptr %field6, align 8, !dbg !121
  %tget = call i64 @__typed_list_get_8(i64 %scope_of3, i64 %local_id7), !dbg !121
  ret i64 %tget, !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  ret i64 0, !dbg !59
}

declare i64 @str_eq(i64, i64)

declare i64 @MirBody.__field_get_locals(i64)

define i64 @has_lifetime_errors(i64 %0) !dbg !122 {
entry:
  %result = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %result, align 8, !dbg !117
  %result1 = load i64, ptr %result, align 8, !dbg !123, !tbaa !20
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !123
  %errors = load i64, ptr %field, align 8, !dbg !123
  %call = call i64 @List.len(i64 %errors), !dbg !123
  %gt = icmp sgt i64 %call, 0, !dbg !123
  %gt.i64 = zext i1 %gt to i64, !dbg !123
  ret i64 %gt.i64, !dbg !123
}

define i64 @lifetime_error_count(i64 %0) !dbg !124 {
entry:
  %result = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %result, align 8, !dbg !123
  %result1 = load i64, ptr %result, align 8, !dbg !125, !tbaa !20
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !125
  %errors = load i64, ptr %field, align 8, !dbg !125
  %call = call i64 @List.len(i64 %errors), !dbg !125
  ret i64 %call, !dbg !125
}

define i64 @get_scope(i64 %0, i64 %1) !dbg !126 {
entry:
  %result = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %result, align 8, !dbg !125
  %local_id = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %local_id, align 8, !dbg !125
  %local_id1 = load i64, ptr %local_id, align 8, !dbg !125, !tbaa !20
  %result2 = load i64, ptr %result, align 8, !dbg !125, !tbaa !20
  %s.ptr = inttoptr i64 %result2 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !125
  %scope_of = load i64, ptr %field, align 8, !dbg !125
  %call = call i64 @List.len(i64 %scope_of), !dbg !125
  %lt = icmp slt i64 %local_id1, %call, !dbg !125
  %lt.i64 = zext i1 %lt to i64, !dbg !125
  %cond = trunc i64 %lt.i64 to i1, !dbg !125
  br i1 %cond, label %then, label %else, !dbg !125

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !127, !tbaa !20
  %s.ptr4 = inttoptr i64 %result3 to ptr, !dbg !127
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !127
  %scope_of6 = load i64, ptr %field5, align 8, !dbg !127
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !127, !tbaa !20
  %tget = call i64 @__typed_list_get_8(i64 %scope_of6, i64 %local_id7), !dbg !127
  ret i64 %tget, !dbg !127

else:                                             ; preds = %entry
  br label %merge, !dbg !127

merge:                                            ; preds = %else
  ret i64 0, !dbg !128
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
!20 = !{!21, !21, i64 0}
!21 = !{!"vela_i64", !22, i64 0}
!22 = !{!"omnipotent_char", !23, i64 0}
!23 = !{!"Vela TBAA"}
!24 = !DILocation(line: 53, scope: !2)
!25 = !DILocation(line: 54, column: 5, scope: !2)
!26 = !DILocation(line: 54, scope: !2)
!27 = !DILocation(line: 55, column: 5, scope: !2)
!28 = !DILocation(line: 55, scope: !2)
!29 = !DILocation(line: 57, column: 5, scope: !2)
!30 = !DILocation(line: 57, scope: !2)
!31 = !DILocation(line: 58, column: 5, scope: !2)
!32 = !DILocation(line: 63, column: 5, scope: !2)
!33 = !DILocation(line: 63, scope: !2)
!34 = !DILocation(line: 64, column: 5, scope: !2)
!35 = !DILocation(line: 65, column: 9, scope: !2)
!36 = !DILocation(line: 65, scope: !2)
!37 = !DILocation(line: 66, column: 9, scope: !2)
!38 = !DILocation(line: 66, scope: !2)
!39 = !DILocation(line: 70, column: 22, scope: !2)
!40 = !DILocation(line: 68, column: 24, scope: !2)
!41 = !DILocation(line: 74, column: 9, scope: !2)
!42 = !DILocation(line: 81, column: 5, scope: !2)
!43 = !DILocation(line: 82, column: 9, scope: !2)
!44 = !DILocation(line: 82, scope: !2)
!45 = !DILocation(line: 94, column: 9, scope: !2)
!46 = !DILocation(line: 98, column: 5, scope: !2)
!47 = !DILocation(line: 84, column: 13, scope: !2)
!48 = !DILocation(line: 86, column: 9, scope: !2)
!49 = !DILocation(line: 86, scope: !2)
!50 = !DILocation(line: 87, column: 9, scope: !2)
!51 = !DILocation(line: 87, scope: !2)
!52 = !DILocation(line: 88, column: 9, scope: !2)
!53 = !DILocation(line: 89, column: 13, scope: !2)
!54 = !DILocation(line: 89, scope: !2)
!55 = !{!56, !56, i64 0}
!56 = !{!"vela_ptr", !22, i64 0}
!57 = !DILocation(line: 94, scope: !2)
!58 = distinct !DISubprogram(name: "is_arena_type", linkageName: "is_arena_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 205, column: 5, scope: !60)
!60 = distinct !DISubprogram(name: "place_scope", linkageName: "place_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 215, column: 32, scope: !58)
!62 = !DILocation(line: 216, column: 34, scope: !58)
!63 = !DILocation(line: 217, column: 37, scope: !58)
!64 = !DILocation(line: 218, column: 5, scope: !58)
!65 = distinct !DISubprogram(name: "check_lifetime_stmt", linkageName: "check_lifetime_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69, !70}
!67 = !DILocalVariable(name: "dest_lid", scope: !65, file: !1, line: 116, type: !7)
!68 = !DILocalVariable(name: "dest_scope", scope: !65, file: !1, line: 120, type: !7)
!69 = !DILocalVariable(name: "src_scope", scope: !65, file: !1, line: 121, type: !7)
!70 = !DILocalVariable(name: "name", scope: !65, file: !1, line: 123, type: !7)
!71 = !DILocation(line: 123, column: 17, scope: !65)
!72 = !DILocation(line: 116, column: 13, scope: !65)
!73 = !DILocation(line: 116, scope: !65)
!74 = !DILocation(line: 118, column: 17, scope: !65)
!75 = !DILocation(line: 120, column: 13, scope: !65)
!76 = !DILocation(line: 120, scope: !65)
!77 = !DILocation(line: 121, column: 13, scope: !65)
!78 = !DILocation(line: 121, scope: !65)
!79 = !DILocation(line: 123, scope: !65)
!80 = distinct !DISubprogram(name: "check_lifetime_term", linkageName: "check_lifetime_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82}
!82 = !DILocalVariable(name: "scope", scope: !80, file: !1, line: 148, type: !7)
!83 = !DILocation(line: 148, column: 17, scope: !80)
!84 = !DILocation(line: 148, scope: !80)
!85 = distinct !DISubprogram(name: "rval_scope", linkageName: "rval_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88, !89, !90}
!87 = !DILocalVariable(name: "l", scope: !85, file: !1, line: 173, type: !7)
!88 = !DILocalVariable(name: "r", scope: !85, file: !1, line: 174, type: !7)
!89 = !DILocalVariable(name: "max_scope", scope: !85, file: !1, line: 181, type: !7)
!90 = !DILocalVariable(name: "s", scope: !85, file: !1, line: 183, type: !7)
!91 = !DILocation(line: 190, column: 30, scope: !85)
!92 = !DILocation(line: 171, column: 30, scope: !85)
!93 = !DILocation(line: 173, column: 13, scope: !85)
!94 = !DILocation(line: 173, scope: !85)
!95 = !DILocation(line: 174, column: 13, scope: !85)
!96 = !DILocation(line: 174, scope: !85)
!97 = !DILocation(line: 176, column: 13, scope: !85)
!98 = !DILocation(line: 175, column: 24, scope: !85)
!99 = !DILocation(line: 178, column: 33, scope: !85)
!100 = !DILocation(line: 179, column: 29, scope: !85)
!101 = !DILocation(line: 181, column: 13, scope: !85)
!102 = !DILocation(line: 181, scope: !85)
!103 = !DILocation(line: 182, column: 13, scope: !85)
!104 = !DILocation(line: 188, column: 13, scope: !85)
!105 = !DILocation(line: 183, column: 17, scope: !85)
!106 = !DILocation(line: 183, scope: !85)
!107 = !DILocation(line: 185, column: 31, scope: !85)
!108 = distinct !DISubprogram(name: "local_name", linkageName: "local_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111}
!110 = !DILocalVariable(name: "locals", scope: !108, file: !1, line: 222, type: !7)
!111 = !DILocalVariable(name: "local", scope: !108, file: !1, line: 224, type: !7)
!112 = !DILocation(line: 222, column: 5, scope: !108)
!113 = !DILocation(line: 222, scope: !108)
!114 = !DILocation(line: 224, column: 9, scope: !108)
!115 = !DILocation(line: 224, scope: !108)
!116 = !DILocation(line: 225, column: 9, scope: !108)
!117 = !DILocation(line: 227, column: 5, scope: !108)
!118 = distinct !DISubprogram(name: "op_scope", linkageName: "op_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 197, column: 32, scope: !118)
!120 = !DILocation(line: 196, column: 29, scope: !118)
!121 = !DILocation(line: 203, column: 9, scope: !60)
!122 = distinct !DISubprogram(name: "has_lifetime_errors", linkageName: "has_lifetime_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 235, column: 5, scope: !122)
!124 = distinct !DISubprogram(name: "lifetime_error_count", linkageName: "lifetime_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 239, column: 5, scope: !124)
!126 = distinct !DISubprogram(name: "get_scope", linkageName: "get_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 244, column: 9, scope: !126)
!128 = !DILocation(line: 246, column: 5, scope: !126)
