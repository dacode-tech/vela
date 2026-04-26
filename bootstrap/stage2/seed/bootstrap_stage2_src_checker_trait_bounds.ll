; ModuleID = 'bootstrap/stage2/src/checker/trait_bounds.vl'
source_filename = "bootstrap/stage2/src/checker/trait_bounds.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"unknown trait '\00" }>
@.vstr.5 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' in where clause\00" }>
@.vstr.6 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"unknown trait '\00" }>
@.vstr.7 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"' in type param bound\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"type '\00" }>
@.vstr.9 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"' does not implement trait '\00" }>
@.vstr.10 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"' required by bound\00" }>

define void @Checker.check_where_clauses(ptr %0, ptr %1, i64 %2) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %clauses = alloca ptr, align 8
  store ptr %1, ptr %clauses, align 8
  %pos = alloca i64, align 8
  store i64 %2, ptr %pos, align 8
  %clauses1 = load i64, ptr %clauses, align 8, !dbg !18
  %call = call i64 @List.len(i64 %clauses1), !dbg !18
  %count = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %count, align 8, !dbg !18
    #dbg_declare(ptr %count, !6, !DIExpression(), !19)
  %i = alloca i64, align 8, !dbg !20
  store i64 0, ptr %i, align 8, !dbg !20
    #dbg_declare(ptr %i, !8, !DIExpression(), !21)
  br label %while.cond, !dbg !22

while.cond:                                       ; preds = %while.end11, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !22
  %lt = icmp slt i64 %i2, %call, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond, label %while.body, label %while.end, !dbg !22

while.body:                                       ; preds = %while.cond
  %clauses3 = load i64, ptr %clauses, align 8, !dbg !23
  %i4 = load i64, ptr %i, align 8, !dbg !23
  %idx = call i64 @List.__index(i64 %clauses3, i64 %i4), !dbg !23
  %clause = alloca i64, align 8, !dbg !23
  store i64 %idx, ptr %clause, align 8, !dbg !23
    #dbg_declare(ptr %clause, !9, !DIExpression(), !24)
  %call5 = call i64 @WhereClause.__field_get_type_name(i64 %idx), !dbg !25
  %ctype_name = alloca i64, align 8, !dbg !25
  store i64 %call5, ptr %ctype_name, align 8, !dbg !25
    #dbg_declare(ptr %ctype_name, !10, !DIExpression(), !26)
  %call6 = call i64 @WhereClause.__field_get_bounds(i64 %idx), !dbg !27
  %cbounds = alloca i64, align 8, !dbg !27
  store i64 %call6, ptr %cbounds, align 8, !dbg !27
    #dbg_declare(ptr %cbounds, !11, !DIExpression(), !28)
  %call7 = call i64 @WhereClause.__field_get_pos(i64 %idx), !dbg !29
  %cpos = alloca i64, align 8, !dbg !29
  store i64 %call7, ptr %cpos, align 8, !dbg !29
    #dbg_declare(ptr %cpos, !12, !DIExpression(), !30)
  %call8 = call i64 @List.len(i64 %call6), !dbg !31
  %bcount = alloca i64, align 8, !dbg !31
  store i64 %call8, ptr %bcount, align 8, !dbg !31
    #dbg_declare(ptr %bcount, !13, !DIExpression(), !32)
  %bi = alloca i64, align 8, !dbg !33
  store i64 0, ptr %bi, align 8, !dbg !33
    #dbg_declare(ptr %bi, !14, !DIExpression(), !34)
  br label %while.cond9, !dbg !35

while.end:                                        ; preds = %while.cond
  ret void, !dbg !36

while.cond9:                                      ; preds = %merge, %while.body
  %bi12 = load i64, ptr %bi, align 8, !dbg !35
  %lt13 = icmp slt i64 %bi12, %call8, !dbg !35
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !35
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !35
  br i1 %cond15, label %while.body10, label %while.end11, !dbg !35

while.body10:                                     ; preds = %while.cond9
  %bi16 = load i64, ptr %bi, align 8, !dbg !37
  %idx17 = call i64 @List.__index(i64 %call6, i64 %bi16), !dbg !37
  %bound = alloca i64, align 8, !dbg !37
  store i64 %idx17, ptr %bound, align 8, !dbg !37
    #dbg_declare(ptr %bound, !15, !DIExpression(), !38)
  %self18 = load i64, ptr %self, align 8, !dbg !39
  %a.ptr = inttoptr i64 %self18 to ptr, !dbg !39
  %a.ptr19 = inttoptr i64 %idx17 to ptr, !dbg !39
  %call20 = call ptr @Checker.resolve_bound_name(ptr %a.ptr, ptr %a.ptr19), !dbg !39
  %r.nat = ptrtoint ptr %call20 to i64, !dbg !39
  %trait_name = alloca i64, align 8, !dbg !39
  store i64 %r.nat, ptr %trait_name, align 8, !dbg !39
    #dbg_declare(ptr %trait_name, !16, !DIExpression(), !40)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !39
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !39
  %strne = zext i1 %strne.cmp to i64, !dbg !39
  %cond21 = trunc i64 %strne to i1, !dbg !39
  br i1 %cond21, label %then, label %else, !dbg !39

while.end11:                                      ; preds = %while.cond9
  %i32 = load i64, ptr %i, align 8, !dbg !36
  %add33 = add i64 %i32, 1, !dbg !36
  store i64 %add33, ptr %i, align 8, !dbg !36
  br label %while.cond, !dbg !36

then:                                             ; preds = %while.body10
  %self22 = load i64, ptr %self, align 8, !dbg !41
  %xm.ptr = inttoptr i64 %self22 to ptr, !dbg !41
  %fget = call i64 @Checker.__field_get_traits(ptr %xm.ptr), !dbg !41
  %call23 = call i64 @Map.get(i64 %fget, i64 %r.nat), !dbg !41
  %found = alloca i64, align 8, !dbg !41
  store i64 %call23, ptr %found, align 8, !dbg !41
    #dbg_declare(ptr %found, !17, !DIExpression(), !42)
  %match.res = alloca i64, align 8, !dbg !41
  store i64 0, ptr %match.res, align 8, !dbg !41
  %tag = and i64 %call23, 255, !dbg !41
  %tag.val = call i64 @Option.Some(), !dbg !41
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !41
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !41

else:                                             ; preds = %while.body10
  br label %merge, !dbg !41

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !41
  %bi31 = load i64, ptr %bi, align 8, !dbg !43
  %add = add i64 %bi31, 1, !dbg !43
  store i64 %add, ptr %bi, align 8, !dbg !43
  br label %while.cond9, !dbg !43

match.end:                                        ; preds = %match.arm24, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !41
  br label %merge, !dbg !41

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call23, 8, !dbg !41
  br label %match.end, !dbg !41

match.next:                                       ; preds = %then
  %tag.val25 = call i64 @Option.None(), !dbg !41
  %match.cmp26 = icmp eq i64 %tag, %tag.val25, !dbg !41
  br i1 %match.cmp26, label %match.arm24, label %match.end, !dbg !41

match.arm24:                                      ; preds = %match.next
  %self27 = load i64, ptr %self, align 8, !dbg !41
  %a.ptr28 = inttoptr i64 %self27 to ptr, !dbg !41
  %a.ptr29 = inttoptr i64 %call7 to ptr, !dbg !41
  %a.ptr30 = inttoptr i64 %r.nat to ptr, !dbg !41
  call void @Checker.emit_unknown_trait_where(ptr %a.ptr28, ptr %a.ptr29, ptr %a.ptr30), !dbg !41
  store i64 0, ptr %match.res, align 8, !dbg !41
  br label %match.end, !dbg !41
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @WhereClause.__field_get_type_name(i64)

declare i64 @WhereClause.__field_get_bounds(i64)

declare i64 @WhereClause.__field_get_pos(i64)

define ptr @Checker.resolve_bound_name(ptr %0, ptr %1) !dbg !44 {
entry:
  %self = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %self, align 8, !dbg !45
  %te = alloca ptr, align 8, !dbg !45
  store ptr %1, ptr %te, align 8, !dbg !45
  %te1 = load ptr, ptr %te, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !45
  %match.res = alloca i64, align 8, !dbg !45
  store i64 0, ptr %match.res, align 8, !dbg !45
  %is.null = icmp eq i64 %v.i64, 0, !dbg !45
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !45

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !45
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !45
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !45
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !45
  br label %tag.done, !dbg !45

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !45
  br label %tag.done, !dbg !45

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !45
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !45
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !45
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !45
  %ctag = zext i8 %ctag.i8 to i64, !dbg !45
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !45
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !45

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !47
  %ret.ptr3 = inttoptr i64 %match.val to ptr, !dbg !47
  ret ptr %ret.ptr3, !dbg !47

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !45
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !45
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !45
  %call = call i64 @NamedTypeExpr.__field_get_name(i64 %payload), !dbg !48
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !48
  ret ptr %ret.ptr, !dbg !48

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !48

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !47
}

declare i64 @str_eq(ptr, ptr)

declare i64 @Map.get(i64, i64)

declare i64 @Checker.__field_get_traits(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define void @Checker.emit_unknown_trait_where(ptr %0, i64 %1, ptr %2) !dbg !49 {
entry:
  %self = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %self, align 8, !dbg !47
  %pos = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %pos, align 8, !dbg !47
  %trait_name = alloca ptr, align 8, !dbg !47
  store ptr %2, ptr %trait_name, align 8, !dbg !47
  %self1 = load i64, ptr %self, align 8, !dbg !47
  %pos2 = load i64, ptr %pos, align 8, !dbg !47
  %trait_name3 = load ptr, ptr %trait_name, align 8, !dbg !47
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %trait_name3), !dbg !47
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !47
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !47
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !47
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i645), !dbg !47
  ret void, !dbg !47
}

define void @Checker.check_type_param_bounds(ptr %0, ptr %1, i64 %2) !dbg !50 {
entry:
  %self = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %self, align 8, !dbg !36
  %params = alloca ptr, align 8, !dbg !36
  store ptr %1, ptr %params, align 8, !dbg !36
  %pos = alloca i64, align 8, !dbg !36
  store i64 %2, ptr %pos, align 8, !dbg !36
  %params1 = load i64, ptr %params, align 8, !dbg !62
  %call = call i64 @List.len(i64 %params1), !dbg !62
  %count = alloca i64, align 8, !dbg !62
  store i64 %call, ptr %count, align 8, !dbg !62
    #dbg_declare(ptr %count, !52, !DIExpression(), !63)
  %i = alloca i64, align 8, !dbg !64
  store i64 0, ptr %i, align 8, !dbg !64
    #dbg_declare(ptr %i, !53, !DIExpression(), !65)
  br label %while.cond, !dbg !66

while.cond:                                       ; preds = %while.end10, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !66
  %lt = icmp slt i64 %i2, %call, !dbg !66
  %lt.i64 = zext i1 %lt to i64, !dbg !66
  %cond = trunc i64 %lt.i64 to i1, !dbg !66
  br i1 %cond, label %while.body, label %while.end, !dbg !66

while.body:                                       ; preds = %while.cond
  %params3 = load i64, ptr %params, align 8, !dbg !67
  %i4 = load i64, ptr %i, align 8, !dbg !67
  %idx = call i64 @List.__index(i64 %params3, i64 %i4), !dbg !67
  %tp = alloca i64, align 8, !dbg !67
  store i64 %idx, ptr %tp, align 8, !dbg !67
    #dbg_declare(ptr %tp, !54, !DIExpression(), !68)
  %call5 = call i64 @TypeParam.__field_get_bounds(i64 %idx), !dbg !69
  %tp_bounds = alloca i64, align 8, !dbg !69
  store i64 %call5, ptr %tp_bounds, align 8, !dbg !69
    #dbg_declare(ptr %tp_bounds, !55, !DIExpression(), !70)
  %call6 = call i64 @TypeParam.__field_get_pos(i64 %idx), !dbg !71
  %tp_pos = alloca i64, align 8, !dbg !71
  store i64 %call6, ptr %tp_pos, align 8, !dbg !71
    #dbg_declare(ptr %tp_pos, !56, !DIExpression(), !72)
  %call7 = call i64 @List.len(i64 %call5), !dbg !73
  %bcount = alloca i64, align 8, !dbg !73
  store i64 %call7, ptr %bcount, align 8, !dbg !73
    #dbg_declare(ptr %bcount, !57, !DIExpression(), !74)
  %bi = alloca i64, align 8, !dbg !75
  store i64 0, ptr %bi, align 8, !dbg !75
    #dbg_declare(ptr %bi, !58, !DIExpression(), !76)
  br label %while.cond8, !dbg !77

while.end:                                        ; preds = %while.cond
  ret void, !dbg !78

while.cond8:                                      ; preds = %merge, %while.body
  %bi11 = load i64, ptr %bi, align 8, !dbg !77
  %lt12 = icmp slt i64 %bi11, %call7, !dbg !77
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !77
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !77
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !77

while.body9:                                      ; preds = %while.cond8
  %bi15 = load i64, ptr %bi, align 8, !dbg !79
  %idx16 = call i64 @List.__index(i64 %call5, i64 %bi15), !dbg !79
  %bound = alloca i64, align 8, !dbg !79
  store i64 %idx16, ptr %bound, align 8, !dbg !79
    #dbg_declare(ptr %bound, !59, !DIExpression(), !80)
  %self17 = load i64, ptr %self, align 8, !dbg !81
  %a.ptr = inttoptr i64 %self17 to ptr, !dbg !81
  %a.ptr18 = inttoptr i64 %idx16 to ptr, !dbg !81
  %call19 = call ptr @Checker.resolve_bound_name(ptr %a.ptr, ptr %a.ptr18), !dbg !81
  %r.nat = ptrtoint ptr %call19 to i64, !dbg !81
  %trait_name = alloca i64, align 8, !dbg !81
  store i64 %r.nat, ptr %trait_name, align 8, !dbg !81
    #dbg_declare(ptr %trait_name, !60, !DIExpression(), !82)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !81
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !81
  %strne = zext i1 %strne.cmp to i64, !dbg !81
  %cond20 = trunc i64 %strne to i1, !dbg !81
  br i1 %cond20, label %then, label %else, !dbg !81

while.end10:                                      ; preds = %while.cond8
  %i31 = load i64, ptr %i, align 8, !dbg !78
  %add32 = add i64 %i31, 1, !dbg !78
  store i64 %add32, ptr %i, align 8, !dbg !78
  br label %while.cond, !dbg !78

then:                                             ; preds = %while.body9
  %self21 = load i64, ptr %self, align 8, !dbg !83
  %xm.ptr = inttoptr i64 %self21 to ptr, !dbg !83
  %fget = call i64 @Checker.__field_get_traits(ptr %xm.ptr), !dbg !83
  %call22 = call i64 @Map.get(i64 %fget, i64 %r.nat), !dbg !83
  %found = alloca i64, align 8, !dbg !83
  store i64 %call22, ptr %found, align 8, !dbg !83
    #dbg_declare(ptr %found, !61, !DIExpression(), !84)
  %match.res = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  %tag = and i64 %call22, 255, !dbg !83
  %tag.val = call i64 @Option.Some(), !dbg !83
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !83
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !83

else:                                             ; preds = %while.body9
  br label %merge, !dbg !83

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !83
  %bi30 = load i64, ptr %bi, align 8, !dbg !85
  %add = add i64 %bi30, 1, !dbg !85
  store i64 %add, ptr %bi, align 8, !dbg !85
  br label %while.cond8, !dbg !85

match.end:                                        ; preds = %match.arm23, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !83
  br label %merge, !dbg !83

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call22, 8, !dbg !83
  br label %match.end, !dbg !83

match.next:                                       ; preds = %then
  %tag.val24 = call i64 @Option.None(), !dbg !83
  %match.cmp25 = icmp eq i64 %tag, %tag.val24, !dbg !83
  br i1 %match.cmp25, label %match.arm23, label %match.end, !dbg !83

match.arm23:                                      ; preds = %match.next
  %self26 = load i64, ptr %self, align 8, !dbg !83
  %a.ptr27 = inttoptr i64 %self26 to ptr, !dbg !83
  %a.ptr28 = inttoptr i64 %call6 to ptr, !dbg !83
  %a.ptr29 = inttoptr i64 %r.nat to ptr, !dbg !83
  call void @Checker.emit_unknown_trait_param(ptr %a.ptr27, ptr %a.ptr28, ptr %a.ptr29), !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  br label %match.end, !dbg !83
}

declare i64 @TypeParam.__field_get_bounds(i64)

declare i64 @TypeParam.__field_get_pos(i64)

define void @Checker.emit_unknown_trait_param(ptr %0, i64 %1, ptr %2) !dbg !86 {
entry:
  %self = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %self, align 8, !dbg !47
  %pos = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %pos, align 8, !dbg !47
  %trait_name = alloca ptr, align 8, !dbg !47
  store ptr %2, ptr %trait_name, align 8, !dbg !47
  %self1 = load i64, ptr %self, align 8, !dbg !47
  %pos2 = load i64, ptr %pos, align 8, !dbg !47
  %trait_name3 = load ptr, ptr %trait_name, align 8, !dbg !47
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %trait_name3), !dbg !47
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !47
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !47
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !47
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i645), !dbg !47
  ret void, !dbg !47
}

define void @Checker.check_bound_satisfaction(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !87 {
entry:
  %self = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %self, align 8, !dbg !78
  %concrete_type = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %concrete_type, align 8, !dbg !78
  %bounds = alloca ptr, align 8, !dbg !78
  store ptr %2, ptr %bounds, align 8, !dbg !78
  %pos = alloca i64, align 8, !dbg !78
  store i64 %3, ptr %pos, align 8, !dbg !78
  %bounds1 = load i64, ptr %bounds, align 8, !dbg !93
  %call = call i64 @List.len(i64 %bounds1), !dbg !93
  %bcount = alloca i64, align 8, !dbg !93
  store i64 %call, ptr %bcount, align 8, !dbg !93
    #dbg_declare(ptr %bcount, !89, !DIExpression(), !94)
  %bi = alloca i64, align 8, !dbg !95
  store i64 0, ptr %bi, align 8, !dbg !95
    #dbg_declare(ptr %bi, !90, !DIExpression(), !96)
  br label %while.cond, !dbg !97

while.cond:                                       ; preds = %merge, %entry
  %bi2 = load i64, ptr %bi, align 8, !dbg !97
  %lt = icmp slt i64 %bi2, %call, !dbg !97
  %lt.i64 = zext i1 %lt to i64, !dbg !97
  %cond = trunc i64 %lt.i64 to i1, !dbg !97
  br i1 %cond, label %while.body, label %while.end, !dbg !97

while.body:                                       ; preds = %while.cond
  %bounds3 = load i64, ptr %bounds, align 8, !dbg !98
  %bi4 = load i64, ptr %bi, align 8, !dbg !98
  %idx = call i64 @List.__index(i64 %bounds3, i64 %bi4), !dbg !98
  %bound_name = alloca i64, align 8, !dbg !98
  store i64 %idx, ptr %bound_name, align 8, !dbg !98
    #dbg_declare(ptr %bound_name, !91, !DIExpression(), !99)
  %self5 = load i64, ptr %self, align 8, !dbg !100
  %concrete_type6 = load ptr, ptr %concrete_type, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %concrete_type6 to i64, !dbg !100
  %call7 = call i64 @Checker.implements_trait(i64 %self5, i64 %v.i64, i64 %idx), !dbg !100
  %satisfied = alloca i64, align 8, !dbg !100
  store i64 %call7, ptr %satisfied, align 8, !dbg !100
    #dbg_declare(ptr %satisfied, !92, !DIExpression(), !101)
  %eq = icmp eq i64 %call7, 0, !dbg !100
  %eq.i64 = zext i1 %eq to i64, !dbg !100
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !100
  br i1 %cond8, label %then, label %else, !dbg !100

while.end:                                        ; preds = %while.cond
  ret void, !dbg !102

then:                                             ; preds = %while.body
  %self9 = load i64, ptr %self, align 8, !dbg !100
  %pos10 = load i64, ptr %pos, align 8, !dbg !100
  %concrete_type11 = load ptr, ptr %concrete_type, align 8, !dbg !100
  %v.i6412 = ptrtoint ptr %concrete_type11 to i64, !dbg !100
  %a.ptr = inttoptr i64 %self9 to ptr, !dbg !100
  %a.ptr13 = inttoptr i64 %pos10 to ptr, !dbg !100
  %a.ptr14 = inttoptr i64 %v.i6412 to ptr, !dbg !100
  %a.ptr15 = inttoptr i64 %idx to ptr, !dbg !100
  call void @Checker.emit_bound_unsatisfied(ptr %a.ptr, ptr %a.ptr13, ptr %a.ptr14, ptr %a.ptr15), !dbg !100
  br label %merge, !dbg !100

else:                                             ; preds = %while.body
  br label %merge, !dbg !100

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !100
  %bi16 = load i64, ptr %bi, align 8, !dbg !102
  %add = add i64 %bi16, 1, !dbg !102
  store i64 %add, ptr %bi, align 8, !dbg !102
  br label %while.cond, !dbg !102
}

declare i64 @Checker.implements_trait(i64, i64, i64)

define void @Checker.emit_bound_unsatisfied(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !103 {
entry:
  %self = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %self, align 8, !dbg !47
  %pos = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %pos, align 8, !dbg !47
  %concrete_type = alloca ptr, align 8, !dbg !47
  store ptr %2, ptr %concrete_type, align 8, !dbg !47
  %trait_name = alloca ptr, align 8, !dbg !47
  store ptr %3, ptr %trait_name, align 8, !dbg !47
  %self1 = load i64, ptr %self, align 8, !dbg !47
  %pos2 = load i64, ptr %pos, align 8, !dbg !47
  %concrete_type3 = load ptr, ptr %concrete_type, align 8, !dbg !47
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %concrete_type3), !dbg !47
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !47
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !47
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !47
  %trait_name6 = load ptr, ptr %trait_name, align 8, !dbg !47
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %trait_name6), !dbg !47
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !47
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !47
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i6410), !dbg !47
  ret void, !dbg !47
}

define void @Checker.check_call_bounds(ptr %0, ptr %1, i64 %2, ptr %3, i64 %4) !dbg !104 {
entry:
  %self = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %self, align 8, !dbg !102
  %func_name = alloca ptr, align 8, !dbg !102
  store ptr %1, ptr %func_name, align 8, !dbg !102
  %param_index = alloca i64, align 8, !dbg !102
  store i64 %2, ptr %param_index, align 8, !dbg !102
  %concrete_type = alloca ptr, align 8, !dbg !102
  store ptr %3, ptr %concrete_type, align 8, !dbg !102
  %pos = alloca i64, align 8, !dbg !102
  store i64 %4, ptr %pos, align 8, !dbg !102
  %self1 = load i64, ptr %self, align 8, !dbg !113
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !113
  %fget = call i64 @Checker.__field_get_func_bounds(ptr %xm.ptr), !dbg !113
  %call = call i64 @List.len(i64 %fget), !dbg !113
  %count = alloca i64, align 8, !dbg !113
  store i64 %call, ptr %count, align 8, !dbg !113
    #dbg_declare(ptr %count, !106, !DIExpression(), !114)
  %i = alloca i64, align 8, !dbg !115
  store i64 0, ptr %i, align 8, !dbg !115
    #dbg_declare(ptr %i, !107, !DIExpression(), !116)
  br label %while.cond, !dbg !117

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !117
  %lt = icmp slt i64 %i2, %call, !dbg !117
  %lt.i64 = zext i1 %lt to i64, !dbg !117
  %cond = trunc i64 %lt.i64 to i1, !dbg !117
  br i1 %cond, label %while.body, label %while.end, !dbg !117

while.body:                                       ; preds = %while.cond
  %self3 = load i64, ptr %self, align 8, !dbg !118
  %xm.ptr4 = inttoptr i64 %self3 to ptr, !dbg !118
  %fget5 = call i64 @Checker.__field_get_func_bounds(ptr %xm.ptr4), !dbg !118
  %i6 = load i64, ptr %i, align 8, !dbg !118
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !118
  %rec = alloca i64, align 8, !dbg !118
  store i64 %idx, ptr %rec, align 8, !dbg !118
    #dbg_declare(ptr %rec, !108, !DIExpression(), !119)
  %call7 = call i64 @BoundRecord.__field_get_func_name(i64 %idx), !dbg !120
  %rec_fn = alloca i64, align 8, !dbg !120
  store i64 %call7, ptr %rec_fn, align 8, !dbg !120
    #dbg_declare(ptr %rec_fn, !109, !DIExpression(), !121)
  %func_name8 = load ptr, ptr %func_name, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %func_name8 to i64, !dbg !120
  %call9 = call i64 @str_eq(i64 %call7, i64 %v.i64), !dbg !120
  %cond10 = trunc i64 %call9 to i1, !dbg !120
  br i1 %cond10, label %then, label %else, !dbg !120

while.end:                                        ; preds = %while.cond
  ret void, !dbg !122

then:                                             ; preds = %while.body
  %call11 = call i64 @BoundRecord.__field_get_param_index(i64 %idx), !dbg !123
  %rec_idx = alloca i64, align 8, !dbg !123
  store i64 %call11, ptr %rec_idx, align 8, !dbg !123
    #dbg_declare(ptr %rec_idx, !110, !DIExpression(), !124)
  %param_index12 = load i64, ptr %param_index, align 8, !dbg !123
  %eq = icmp eq i64 %call11, %param_index12, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond13, label %then14, label %else15, !dbg !123

else:                                             ; preds = %while.body
  br label %merge, !dbg !125

merge:                                            ; preds = %else, %merge16
  %ifval36 = phi i64 [ %ifval35, %merge16 ], [ 0, %else ], !dbg !125
  %i37 = load i64, ptr %i, align 8, !dbg !122
  %add = add i64 %i37, 1, !dbg !122
  store i64 %add, ptr %i, align 8, !dbg !122
  br label %while.cond, !dbg !122

then14:                                           ; preds = %then
  %call17 = call i64 @BoundRecord.__field_get_trait_name(i64 %idx), !dbg !126
  %rec_trait = alloca i64, align 8, !dbg !126
  store i64 %call17, ptr %rec_trait, align 8, !dbg !126
    #dbg_declare(ptr %rec_trait, !111, !DIExpression(), !127)
  %self18 = load i64, ptr %self, align 8, !dbg !125
  %concrete_type19 = load ptr, ptr %concrete_type, align 8, !dbg !125
  %v.i6420 = ptrtoint ptr %concrete_type19 to i64, !dbg !125
  %call21 = call i64 @Checker.implements_trait(i64 %self18, i64 %v.i6420, i64 %call17), !dbg !125
  %satisfied = alloca i64, align 8, !dbg !125
  store i64 %call21, ptr %satisfied, align 8, !dbg !125
    #dbg_declare(ptr %satisfied, !112, !DIExpression(), !128)
  %eq22 = icmp eq i64 %call21, 0, !dbg !125
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !125
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !125
  br i1 %cond24, label %then25, label %else26, !dbg !125

else15:                                           ; preds = %then
  br label %merge16, !dbg !125

merge16:                                          ; preds = %else15, %merge27
  %ifval35 = phi i64 [ %ifval, %merge27 ], [ 0, %else15 ], !dbg !125
  br label %merge, !dbg !125

then25:                                           ; preds = %then14
  %self28 = load i64, ptr %self, align 8, !dbg !125
  %pos29 = load i64, ptr %pos, align 8, !dbg !125
  %concrete_type30 = load ptr, ptr %concrete_type, align 8, !dbg !125
  %v.i6431 = ptrtoint ptr %concrete_type30 to i64, !dbg !125
  %a.ptr = inttoptr i64 %self28 to ptr, !dbg !125
  %a.ptr32 = inttoptr i64 %pos29 to ptr, !dbg !125
  %a.ptr33 = inttoptr i64 %v.i6431 to ptr, !dbg !125
  %a.ptr34 = inttoptr i64 %call17 to ptr, !dbg !125
  call void @Checker.emit_bound_unsatisfied(ptr %a.ptr, ptr %a.ptr32, ptr %a.ptr33, ptr %a.ptr34), !dbg !125
  br label %merge27, !dbg !125

else26:                                           ; preds = %then14
  br label %merge27, !dbg !125

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ 0, %then25 ], [ 0, %else26 ], !dbg !125
  br label %merge16, !dbg !125
}

declare i64 @Checker.__field_get_func_bounds(i64)

declare i64 @BoundRecord.__field_get_func_name(i64)

declare i64 @BoundRecord.__field_get_param_index(i64)

declare i64 @BoundRecord.__field_get_trait_name(i64)

define ptr @Checker.resolve_type_arg_name(ptr %0, ptr %1) !dbg !46 {
entry:
  %self = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %self, align 8, !dbg !122
  %te = alloca ptr, align 8, !dbg !122
  store ptr %1, ptr %te, align 8, !dbg !122
  %te1 = load ptr, ptr %te, align 8, !dbg !122
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !122
  %match.res = alloca i64, align 8, !dbg !122
  store i64 0, ptr %match.res, align 8, !dbg !122
  %is.null = icmp eq i64 %v.i64, 0, !dbg !122
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !122

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !122
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !122
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !122
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !122
  br label %tag.done, !dbg !122

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !122
  br label %tag.done, !dbg !122

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !122
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !122
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !122
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !122
  %ctag = zext i8 %ctag.i8 to i64, !dbg !122
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !122
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !122

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !45
  %ret.ptr3 = inttoptr i64 %match.val to ptr, !dbg !45
  ret ptr %ret.ptr3, !dbg !45

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !122
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !122
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !122
  %call = call i64 @NamedTypeExpr.__field_get_name(i64 %payload), !dbg !129
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !129
  ret ptr %ret.ptr, !dbg !129

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !129

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !45
}

declare ptr @TypeExpr.Named(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @Checker.error(i64, i64, i64)

declare ptr @__vela_string_concat(ptr, ptr)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/trait_bounds.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.check_where_clauses", linkageName: "Checker.check_where_clauses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17}
!6 = !DILocalVariable(name: "count", scope: !2, file: !1, line: 14, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 15, type: !7)
!9 = !DILocalVariable(name: "clause", scope: !2, file: !1, line: 17, type: !7)
!10 = !DILocalVariable(name: "ctype_name", scope: !2, file: !1, line: 18, type: !7)
!11 = !DILocalVariable(name: "cbounds", scope: !2, file: !1, line: 19, type: !7)
!12 = !DILocalVariable(name: "cpos", scope: !2, file: !1, line: 20, type: !7)
!13 = !DILocalVariable(name: "bcount", scope: !2, file: !1, line: 21, type: !7)
!14 = !DILocalVariable(name: "bi", scope: !2, file: !1, line: 22, type: !7)
!15 = !DILocalVariable(name: "bound", scope: !2, file: !1, line: 24, type: !7)
!16 = !DILocalVariable(name: "trait_name", scope: !2, file: !1, line: 25, type: !7)
!17 = !DILocalVariable(name: "found", scope: !2, file: !1, line: 27, type: !7)
!18 = !DILocation(line: 14, column: 9, scope: !2)
!19 = !DILocation(line: 14, scope: !2)
!20 = !DILocation(line: 15, column: 9, scope: !2)
!21 = !DILocation(line: 15, scope: !2)
!22 = !DILocation(line: 16, column: 9, scope: !2)
!23 = !DILocation(line: 17, column: 13, scope: !2)
!24 = !DILocation(line: 17, scope: !2)
!25 = !DILocation(line: 18, column: 13, scope: !2)
!26 = !DILocation(line: 18, scope: !2)
!27 = !DILocation(line: 19, column: 13, scope: !2)
!28 = !DILocation(line: 19, scope: !2)
!29 = !DILocation(line: 20, column: 13, scope: !2)
!30 = !DILocation(line: 20, scope: !2)
!31 = !DILocation(line: 21, column: 13, scope: !2)
!32 = !DILocation(line: 21, scope: !2)
!33 = !DILocation(line: 22, column: 13, scope: !2)
!34 = !DILocation(line: 22, scope: !2)
!35 = !DILocation(line: 23, column: 13, scope: !2)
!36 = !DILocation(line: 37, column: 15, scope: !2)
!37 = !DILocation(line: 24, column: 17, scope: !2)
!38 = !DILocation(line: 24, scope: !2)
!39 = !DILocation(line: 25, column: 17, scope: !2)
!40 = !DILocation(line: 25, scope: !2)
!41 = !DILocation(line: 27, column: 21, scope: !2)
!42 = !DILocation(line: 27, scope: !2)
!43 = !DILocation(line: 35, column: 20, scope: !2)
!44 = distinct !DISubprogram(name: "Checker.resolve_bound_name", linkageName: "Checker.resolve_bound_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 114, column: 17, scope: !46)
!46 = distinct !DISubprogram(name: "Checker.resolve_type_arg_name", linkageName: "Checker.resolve_type_arg_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 126, column: 17, scope: !44)
!48 = !DILocation(line: 123, column: 17, scope: !44)
!49 = distinct !DISubprogram(name: "Checker.emit_unknown_trait_where", linkageName: "Checker.emit_unknown_trait_where", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = distinct !DISubprogram(name: "Checker.check_type_param_bounds", linkageName: "Checker.check_type_param_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55, !56, !57, !58, !59, !60, !61}
!52 = !DILocalVariable(name: "count", scope: !50, file: !1, line: 44, type: !7)
!53 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 45, type: !7)
!54 = !DILocalVariable(name: "tp", scope: !50, file: !1, line: 47, type: !7)
!55 = !DILocalVariable(name: "tp_bounds", scope: !50, file: !1, line: 48, type: !7)
!56 = !DILocalVariable(name: "tp_pos", scope: !50, file: !1, line: 49, type: !7)
!57 = !DILocalVariable(name: "bcount", scope: !50, file: !1, line: 50, type: !7)
!58 = !DILocalVariable(name: "bi", scope: !50, file: !1, line: 51, type: !7)
!59 = !DILocalVariable(name: "bound", scope: !50, file: !1, line: 53, type: !7)
!60 = !DILocalVariable(name: "trait_name", scope: !50, file: !1, line: 54, type: !7)
!61 = !DILocalVariable(name: "found", scope: !50, file: !1, line: 56, type: !7)
!62 = !DILocation(line: 44, column: 9, scope: !50)
!63 = !DILocation(line: 44, scope: !50)
!64 = !DILocation(line: 45, column: 9, scope: !50)
!65 = !DILocation(line: 45, scope: !50)
!66 = !DILocation(line: 46, column: 9, scope: !50)
!67 = !DILocation(line: 47, column: 13, scope: !50)
!68 = !DILocation(line: 47, scope: !50)
!69 = !DILocation(line: 48, column: 13, scope: !50)
!70 = !DILocation(line: 48, scope: !50)
!71 = !DILocation(line: 49, column: 13, scope: !50)
!72 = !DILocation(line: 49, scope: !50)
!73 = !DILocation(line: 50, column: 13, scope: !50)
!74 = !DILocation(line: 50, scope: !50)
!75 = !DILocation(line: 51, column: 13, scope: !50)
!76 = !DILocation(line: 51, scope: !50)
!77 = !DILocation(line: 52, column: 13, scope: !50)
!78 = !DILocation(line: 66, column: 15, scope: !50)
!79 = !DILocation(line: 53, column: 17, scope: !50)
!80 = !DILocation(line: 53, scope: !50)
!81 = !DILocation(line: 54, column: 17, scope: !50)
!82 = !DILocation(line: 54, scope: !50)
!83 = !DILocation(line: 56, column: 21, scope: !50)
!84 = !DILocation(line: 56, scope: !50)
!85 = !DILocation(line: 64, column: 20, scope: !50)
!86 = distinct !DISubprogram(name: "Checker.emit_unknown_trait_param", linkageName: "Checker.emit_unknown_trait_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = distinct !DISubprogram(name: "Checker.check_bound_satisfaction", linkageName: "Checker.check_bound_satisfaction", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91, !92}
!89 = !DILocalVariable(name: "bcount", scope: !87, file: !1, line: 73, type: !7)
!90 = !DILocalVariable(name: "bi", scope: !87, file: !1, line: 74, type: !7)
!91 = !DILocalVariable(name: "bound_name", scope: !87, file: !1, line: 76, type: !7)
!92 = !DILocalVariable(name: "satisfied", scope: !87, file: !1, line: 77, type: !7)
!93 = !DILocation(line: 73, column: 9, scope: !87)
!94 = !DILocation(line: 73, scope: !87)
!95 = !DILocation(line: 74, column: 9, scope: !87)
!96 = !DILocation(line: 74, scope: !87)
!97 = !DILocation(line: 75, column: 9, scope: !87)
!98 = !DILocation(line: 76, column: 13, scope: !87)
!99 = !DILocation(line: 76, scope: !87)
!100 = !DILocation(line: 77, column: 13, scope: !87)
!101 = !DILocation(line: 77, scope: !87)
!102 = !DILocation(line: 81, column: 16, scope: !87)
!103 = distinct !DISubprogram(name: "Checker.emit_bound_unsatisfied", linkageName: "Checker.emit_bound_unsatisfied", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = distinct !DISubprogram(name: "Checker.check_call_bounds", linkageName: "Checker.check_call_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107, !108, !109, !110, !111, !112}
!106 = !DILocalVariable(name: "count", scope: !104, file: !1, line: 88, type: !7)
!107 = !DILocalVariable(name: "i", scope: !104, file: !1, line: 89, type: !7)
!108 = !DILocalVariable(name: "rec", scope: !104, file: !1, line: 91, type: !7)
!109 = !DILocalVariable(name: "rec_fn", scope: !104, file: !1, line: 92, type: !7)
!110 = !DILocalVariable(name: "rec_idx", scope: !104, file: !1, line: 94, type: !7)
!111 = !DILocalVariable(name: "rec_trait", scope: !104, file: !1, line: 96, type: !7)
!112 = !DILocalVariable(name: "satisfied", scope: !104, file: !1, line: 97, type: !7)
!113 = !DILocation(line: 88, column: 9, scope: !104)
!114 = !DILocation(line: 88, scope: !104)
!115 = !DILocation(line: 89, column: 9, scope: !104)
!116 = !DILocation(line: 89, scope: !104)
!117 = !DILocation(line: 90, column: 9, scope: !104)
!118 = !DILocation(line: 91, column: 13, scope: !104)
!119 = !DILocation(line: 91, scope: !104)
!120 = !DILocation(line: 92, column: 13, scope: !104)
!121 = !DILocation(line: 92, scope: !104)
!122 = !DILocation(line: 103, column: 15, scope: !104)
!123 = !DILocation(line: 94, column: 17, scope: !104)
!124 = !DILocation(line: 94, scope: !104)
!125 = !DILocation(line: 97, column: 21, scope: !104)
!126 = !DILocation(line: 96, column: 21, scope: !104)
!127 = !DILocation(line: 96, scope: !104)
!128 = !DILocation(line: 97, scope: !104)
!129 = !DILocation(line: 111, column: 17, scope: !46)
