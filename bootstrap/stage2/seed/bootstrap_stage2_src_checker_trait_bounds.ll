; ModuleID = 'bootstrap/stage2/src/checker/trait_bounds.vl'
source_filename = "bootstrap/stage2/src/checker/trait_bounds.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

define i64 @Checker.check_where_clauses(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %clauses = alloca i64, align 8
  store i64 %1, ptr %clauses, align 8
  %pos = alloca i64, align 8
  store i64 %2, ptr %pos, align 8
  %clauses1 = load i64, ptr %clauses, align 8, !dbg !18, !tbaa !19
  %call = call i64 @List.len(i64 %clauses1), !dbg !18
  %count = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %count, align 8, !dbg !18
    #dbg_declare(ptr %count, !6, !DIExpression(), !23)
  %i = alloca i64, align 8, !dbg !24
  store i64 0, ptr %i, align 8, !dbg !24, !tbaa !19
    #dbg_declare(ptr %i, !8, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %while.end11, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !26, !tbaa !19
  %lt = icmp slt i64 %i2, %call, !dbg !26
  %lt.i64 = zext i1 %lt to i64, !dbg !26
  %cond = trunc i64 %lt.i64 to i1, !dbg !26
  br i1 %cond, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %clauses3 = load i64, ptr %clauses, align 8, !dbg !27, !tbaa !19
  %i4 = load i64, ptr %i, align 8, !dbg !27, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %clauses3, i64 %i4), !dbg !27
  %clause = alloca i64, align 8, !dbg !27
  store i64 %tget, ptr %clause, align 8, !dbg !27
    #dbg_declare(ptr %clause, !9, !DIExpression(), !28)
  %call5 = call i64 @WhereClause.__field_get_type_name(i64 %tget), !dbg !29
  %ctype_name = alloca i64, align 8, !dbg !29
  store i64 %call5, ptr %ctype_name, align 8, !dbg !29
    #dbg_declare(ptr %ctype_name, !10, !DIExpression(), !30)
  %call6 = call i64 @WhereClause.__field_get_bounds(i64 %tget), !dbg !31
  %cbounds = alloca i64, align 8, !dbg !31
  store i64 %call6, ptr %cbounds, align 8, !dbg !31
    #dbg_declare(ptr %cbounds, !11, !DIExpression(), !32)
  %call7 = call i64 @WhereClause.__field_get_pos(i64 %tget), !dbg !33
  %cpos = alloca i64, align 8, !dbg !33
  store i64 %call7, ptr %cpos, align 8, !dbg !33
    #dbg_declare(ptr %cpos, !12, !DIExpression(), !34)
  %call8 = call i64 @List.len(i64 %call6), !dbg !35
  %bcount = alloca i64, align 8, !dbg !35
  store i64 %call8, ptr %bcount, align 8, !dbg !35
    #dbg_declare(ptr %bcount, !13, !DIExpression(), !36)
  %bi = alloca i64, align 8, !dbg !37
  store i64 0, ptr %bi, align 8, !dbg !37, !tbaa !19
    #dbg_declare(ptr %bi, !14, !DIExpression(), !38)
  br label %while.cond9, !dbg !39

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !40

while.cond9:                                      ; preds = %merge, %while.body
  %bi12 = load i64, ptr %bi, align 8, !dbg !39, !tbaa !19
  %lt13 = icmp slt i64 %bi12, %call8, !dbg !39
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !39
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !39
  br i1 %cond15, label %while.body10, label %while.end11, !dbg !39

while.body10:                                     ; preds = %while.cond9
  %bi16 = load i64, ptr %bi, align 8, !dbg !41, !tbaa !19
  %idx = call i64 @List.__index(i64 %call6, i64 %bi16), !dbg !41
  %bound = alloca i64, align 8, !dbg !41
  store i64 %idx, ptr %bound, align 8, !dbg !41
    #dbg_declare(ptr %bound, !15, !DIExpression(), !42)
  %self17 = load i64, ptr %self, align 8, !dbg !43, !tbaa !19
  %call18 = call i64 @Checker.resolve_bound_name(i64 %self17, i64 %idx), !dbg !43
  %trait_name = alloca i64, align 8, !dbg !43
  store i64 %call18, ptr %trait_name, align 8, !dbg !43
    #dbg_declare(ptr %trait_name, !16, !DIExpression(), !44)
  %streq = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !43
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !43
  %strne = zext i1 %strne.cmp to i64, !dbg !43
  %cond19 = trunc i64 %strne to i1, !dbg !43
  br i1 %cond19, label %then, label %else, !dbg !43

while.end11:                                      ; preds = %while.cond9
  %i28 = load i64, ptr %i, align 8, !dbg !40, !tbaa !19
  %add29 = add i64 %i28, 1, !dbg !40
  store i64 %add29, ptr %i, align 8, !dbg !40, !tbaa !19
  br label %while.cond, !dbg !40

then:                                             ; preds = %while.body10
  %self20 = load i64, ptr %self, align 8, !dbg !45, !tbaa !19
  %s.ptr = inttoptr i64 %self20 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !45
  %traits = load i64, ptr %field, align 8, !dbg !45
  %call21 = call i64 @Map.get(i64 %traits, i64 %call18), !dbg !45
  %found = alloca i64, align 8, !dbg !45
  store i64 %call21, ptr %found, align 8, !dbg !45
    #dbg_declare(ptr %found, !17, !DIExpression(), !46)
  %match.res = alloca i64, align 8, !dbg !45
  store i64 0, ptr %match.res, align 8, !dbg !45
  %tag = and i64 %call21, 255, !dbg !45
  %tag.val = call i64 @Option.Some(), !dbg !45
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !45
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !45

else:                                             ; preds = %while.body10
  br label %merge, !dbg !45

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !45
  %bi27 = load i64, ptr %bi, align 8, !dbg !47, !tbaa !19
  %add = add i64 %bi27, 1, !dbg !47
  store i64 %add, ptr %bi, align 8, !dbg !47, !tbaa !19
  br label %while.cond9, !dbg !47

match.end:                                        ; preds = %match.arm22, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !45
  br label %merge, !dbg !45

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call21, 8, !dbg !45
  br label %match.end, !dbg !45

match.next:                                       ; preds = %then
  %tag.val23 = call i64 @Option.None(), !dbg !45
  %match.cmp24 = icmp eq i64 %tag, %tag.val23, !dbg !45
  br i1 %match.cmp24, label %match.arm22, label %match.end, !dbg !45

match.arm22:                                      ; preds = %match.next
  %self25 = load i64, ptr %self, align 8, !dbg !45, !tbaa !19
  %call26 = call i64 @Checker.emit_unknown_trait_where(i64 %self25, i64 %call7, i64 %call18), !dbg !45
  store i64 %call26, ptr %match.res, align 8, !dbg !45
  br label %match.end, !dbg !45
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @WhereClause.__field_get_type_name(i64)

declare i64 @WhereClause.__field_get_bounds(i64)

declare i64 @WhereClause.__field_get_pos(i64)

declare i64 @List.__index(i64, i64)

define i64 @Checker.resolve_bound_name(i64 %0, i64 %1) !dbg !48 {
entry:
  %self = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %self, align 8, !dbg !49
  %te = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %te, align 8, !dbg !49
  %te1 = load i64, ptr %te, align 8, !dbg !49, !tbaa !19
  %match.res = alloca i64, align 8, !dbg !49
  store i64 0, ptr %match.res, align 8, !dbg !49
  %tag = and i64 %te1, 255, !dbg !49
  %match.cmp = icmp eq i64 %tag, 0, !dbg !49
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !49

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !51
  ret i64 %match.val, !dbg !51

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !49
  %call = call i64 @NamedTypeExpr.__field_get_name(i64 %payload), !dbg !52
  ret i64 %call, !dbg !52

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !52

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !51
}

declare i64 @str_eq(i64, i64)

declare i64 @Map.get(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define i64 @Checker.emit_unknown_trait_where(i64 %0, i64 %1, i64 %2) !dbg !53 {
entry:
  %self = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %self, align 8, !dbg !51
  %pos = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %pos, align 8, !dbg !51
  %trait_name = alloca i64, align 8, !dbg !51
  store i64 %2, ptr %trait_name, align 8, !dbg !51
  %self1 = load i64, ptr %self, align 8, !dbg !51, !tbaa !19
  %pos2 = load i64, ptr %pos, align 8, !dbg !51, !tbaa !19
  %trait_name3 = load i64, ptr %trait_name, align 8, !dbg !51, !tbaa !19
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %trait_name3), !dbg !51
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !51
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat4), !dbg !51
  ret i64 %call, !dbg !51
}

define i64 @Checker.check_type_param_bounds(i64 %0, i64 %1, i64 %2) !dbg !54 {
entry:
  %self = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %self, align 8, !dbg !40
  %params = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %params, align 8, !dbg !40
  %pos = alloca i64, align 8, !dbg !40
  store i64 %2, ptr %pos, align 8, !dbg !40
  %params1 = load i64, ptr %params, align 8, !dbg !66, !tbaa !19
  %call = call i64 @List.len(i64 %params1), !dbg !66
  %count = alloca i64, align 8, !dbg !66
  store i64 %call, ptr %count, align 8, !dbg !66
    #dbg_declare(ptr %count, !56, !DIExpression(), !67)
  %i = alloca i64, align 8, !dbg !68
  store i64 0, ptr %i, align 8, !dbg !68, !tbaa !19
    #dbg_declare(ptr %i, !57, !DIExpression(), !69)
  br label %while.cond, !dbg !70

while.cond:                                       ; preds = %while.end10, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !70, !tbaa !19
  %lt = icmp slt i64 %i2, %call, !dbg !70
  %lt.i64 = zext i1 %lt to i64, !dbg !70
  %cond = trunc i64 %lt.i64 to i1, !dbg !70
  br i1 %cond, label %while.body, label %while.end, !dbg !70

while.body:                                       ; preds = %while.cond
  %params3 = load i64, ptr %params, align 8, !dbg !71, !tbaa !19
  %i4 = load i64, ptr %i, align 8, !dbg !71, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %params3, i64 %i4), !dbg !71
  %tp = alloca i64, align 8, !dbg !71
  store i64 %tget, ptr %tp, align 8, !dbg !71
    #dbg_declare(ptr %tp, !58, !DIExpression(), !72)
  %call5 = call i64 @TypeParam.__field_get_bounds(i64 %tget), !dbg !73
  %tp_bounds = alloca i64, align 8, !dbg !73
  store i64 %call5, ptr %tp_bounds, align 8, !dbg !73
    #dbg_declare(ptr %tp_bounds, !59, !DIExpression(), !74)
  %call6 = call i64 @TypeParam.__field_get_pos(i64 %tget), !dbg !75
  %tp_pos = alloca i64, align 8, !dbg !75
  store i64 %call6, ptr %tp_pos, align 8, !dbg !75
    #dbg_declare(ptr %tp_pos, !60, !DIExpression(), !76)
  %call7 = call i64 @List.len(i64 %call5), !dbg !77
  %bcount = alloca i64, align 8, !dbg !77
  store i64 %call7, ptr %bcount, align 8, !dbg !77
    #dbg_declare(ptr %bcount, !61, !DIExpression(), !78)
  %bi = alloca i64, align 8, !dbg !79
  store i64 0, ptr %bi, align 8, !dbg !79, !tbaa !19
    #dbg_declare(ptr %bi, !62, !DIExpression(), !80)
  br label %while.cond8, !dbg !81

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !82

while.cond8:                                      ; preds = %merge, %while.body
  %bi11 = load i64, ptr %bi, align 8, !dbg !81, !tbaa !19
  %lt12 = icmp slt i64 %bi11, %call7, !dbg !81
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !81
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !81
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !81

while.body9:                                      ; preds = %while.cond8
  %bi15 = load i64, ptr %bi, align 8, !dbg !83, !tbaa !19
  %idx = call i64 @List.__index(i64 %call5, i64 %bi15), !dbg !83
  %bound = alloca i64, align 8, !dbg !83
  store i64 %idx, ptr %bound, align 8, !dbg !83
    #dbg_declare(ptr %bound, !63, !DIExpression(), !84)
  %self16 = load i64, ptr %self, align 8, !dbg !85, !tbaa !19
  %call17 = call i64 @Checker.resolve_bound_name(i64 %self16, i64 %idx), !dbg !85
  %trait_name = alloca i64, align 8, !dbg !85
  store i64 %call17, ptr %trait_name, align 8, !dbg !85
    #dbg_declare(ptr %trait_name, !64, !DIExpression(), !86)
  %streq = call i64 @str_eq(i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !85
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !85
  %strne = zext i1 %strne.cmp to i64, !dbg !85
  %cond18 = trunc i64 %strne to i1, !dbg !85
  br i1 %cond18, label %then, label %else, !dbg !85

while.end10:                                      ; preds = %while.cond8
  %i27 = load i64, ptr %i, align 8, !dbg !82, !tbaa !19
  %add28 = add i64 %i27, 1, !dbg !82
  store i64 %add28, ptr %i, align 8, !dbg !82, !tbaa !19
  br label %while.cond, !dbg !82

then:                                             ; preds = %while.body9
  %self19 = load i64, ptr %self, align 8, !dbg !87, !tbaa !19
  %s.ptr = inttoptr i64 %self19 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !87
  %traits = load i64, ptr %field, align 8, !dbg !87
  %call20 = call i64 @Map.get(i64 %traits, i64 %call17), !dbg !87
  %found = alloca i64, align 8, !dbg !87
  store i64 %call20, ptr %found, align 8, !dbg !87
    #dbg_declare(ptr %found, !65, !DIExpression(), !88)
  %match.res = alloca i64, align 8, !dbg !87
  store i64 0, ptr %match.res, align 8, !dbg !87
  %tag = and i64 %call20, 255, !dbg !87
  %tag.val = call i64 @Option.Some(), !dbg !87
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !87
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !87

else:                                             ; preds = %while.body9
  br label %merge, !dbg !87

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !87
  %bi26 = load i64, ptr %bi, align 8, !dbg !89, !tbaa !19
  %add = add i64 %bi26, 1, !dbg !89
  store i64 %add, ptr %bi, align 8, !dbg !89, !tbaa !19
  br label %while.cond8, !dbg !89

match.end:                                        ; preds = %match.arm21, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !87
  br label %merge, !dbg !87

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call20, 8, !dbg !87
  br label %match.end, !dbg !87

match.next:                                       ; preds = %then
  %tag.val22 = call i64 @Option.None(), !dbg !87
  %match.cmp23 = icmp eq i64 %tag, %tag.val22, !dbg !87
  br i1 %match.cmp23, label %match.arm21, label %match.end, !dbg !87

match.arm21:                                      ; preds = %match.next
  %self24 = load i64, ptr %self, align 8, !dbg !87, !tbaa !19
  %call25 = call i64 @Checker.emit_unknown_trait_param(i64 %self24, i64 %call6, i64 %call17), !dbg !87
  store i64 %call25, ptr %match.res, align 8, !dbg !87
  br label %match.end, !dbg !87
}

declare i64 @TypeParam.__field_get_bounds(i64)

declare i64 @TypeParam.__field_get_pos(i64)

define i64 @Checker.emit_unknown_trait_param(i64 %0, i64 %1, i64 %2) !dbg !90 {
entry:
  %self = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %self, align 8, !dbg !51
  %pos = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %pos, align 8, !dbg !51
  %trait_name = alloca i64, align 8, !dbg !51
  store i64 %2, ptr %trait_name, align 8, !dbg !51
  %self1 = load i64, ptr %self, align 8, !dbg !51, !tbaa !19
  %pos2 = load i64, ptr %pos, align 8, !dbg !51, !tbaa !19
  %trait_name3 = load i64, ptr %trait_name, align 8, !dbg !51, !tbaa !19
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %trait_name3), !dbg !51
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !51
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat4), !dbg !51
  ret i64 %call, !dbg !51
}

define i64 @Checker.check_bound_satisfaction(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !91 {
entry:
  %self = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %self, align 8, !dbg !82
  %concrete_type = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %concrete_type, align 8, !dbg !82
  %bounds = alloca i64, align 8, !dbg !82
  store i64 %2, ptr %bounds, align 8, !dbg !82
  %pos = alloca i64, align 8, !dbg !82
  store i64 %3, ptr %pos, align 8, !dbg !82
  %bounds1 = load i64, ptr %bounds, align 8, !dbg !97, !tbaa !19
  %call = call i64 @List.len(i64 %bounds1), !dbg !97
  %bcount = alloca i64, align 8, !dbg !97
  store i64 %call, ptr %bcount, align 8, !dbg !97
    #dbg_declare(ptr %bcount, !93, !DIExpression(), !98)
  %bi = alloca i64, align 8, !dbg !99
  store i64 0, ptr %bi, align 8, !dbg !99, !tbaa !19
    #dbg_declare(ptr %bi, !94, !DIExpression(), !100)
  br label %while.cond, !dbg !101

while.cond:                                       ; preds = %merge, %entry
  %bi2 = load i64, ptr %bi, align 8, !dbg !101, !tbaa !19
  %lt = icmp slt i64 %bi2, %call, !dbg !101
  %lt.i64 = zext i1 %lt to i64, !dbg !101
  %cond = trunc i64 %lt.i64 to i1, !dbg !101
  br i1 %cond, label %while.body, label %while.end, !dbg !101

while.body:                                       ; preds = %while.cond
  %bounds3 = load i64, ptr %bounds, align 8, !dbg !102, !tbaa !19
  %bi4 = load i64, ptr %bi, align 8, !dbg !102, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %bounds3, i64 %bi4), !dbg !102
  %bound_name = alloca i64, align 8, !dbg !102
  store i64 %tget, ptr %bound_name, align 8, !dbg !102
    #dbg_declare(ptr %bound_name, !95, !DIExpression(), !103)
  %self5 = load i64, ptr %self, align 8, !dbg !104, !tbaa !19
  %concrete_type6 = load i64, ptr %concrete_type, align 8, !dbg !104, !tbaa !19
  %call7 = call i64 @Checker.implements_trait(i64 %self5, i64 %concrete_type6, i64 %tget), !dbg !104
  %satisfied = alloca i64, align 8, !dbg !104
  store i64 %call7, ptr %satisfied, align 8, !dbg !104
    #dbg_declare(ptr %satisfied, !96, !DIExpression(), !105)
  %eq = icmp eq i64 %call7, 0, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond8, label %then, label %else, !dbg !104

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !106

then:                                             ; preds = %while.body
  %self9 = load i64, ptr %self, align 8, !dbg !104, !tbaa !19
  %pos10 = load i64, ptr %pos, align 8, !dbg !104, !tbaa !19
  %concrete_type11 = load i64, ptr %concrete_type, align 8, !dbg !104, !tbaa !19
  %call12 = call i64 @Checker.emit_bound_unsatisfied(i64 %self9, i64 %pos10, i64 %concrete_type11, i64 %tget), !dbg !104
  br label %merge, !dbg !104

else:                                             ; preds = %while.body
  br label %merge, !dbg !104

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !104
  %bi13 = load i64, ptr %bi, align 8, !dbg !106, !tbaa !19
  %add = add i64 %bi13, 1, !dbg !106
  store i64 %add, ptr %bi, align 8, !dbg !106, !tbaa !19
  br label %while.cond, !dbg !106
}

declare i64 @Checker.implements_trait(i64, i64, i64)

define i64 @Checker.emit_bound_unsatisfied(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !107 {
entry:
  %self = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %self, align 8, !dbg !51
  %pos = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %pos, align 8, !dbg !51
  %concrete_type = alloca i64, align 8, !dbg !51
  store i64 %2, ptr %concrete_type, align 8, !dbg !51
  %trait_name = alloca i64, align 8, !dbg !51
  store i64 %3, ptr %trait_name, align 8, !dbg !51
  %self1 = load i64, ptr %self, align 8, !dbg !51, !tbaa !19
  %pos2 = load i64, ptr %pos, align 8, !dbg !51, !tbaa !19
  %concrete_type3 = load i64, ptr %concrete_type, align 8, !dbg !51, !tbaa !19
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %concrete_type3), !dbg !51
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !51
  %trait_name5 = load i64, ptr %trait_name, align 8, !dbg !51, !tbaa !19
  %concat6 = call i64 @__vela_string_concat(i64 %concat4, i64 %trait_name5), !dbg !51
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !51
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat7), !dbg !51
  ret i64 %call, !dbg !51
}

define i64 @Checker.check_call_bounds(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !108 {
entry:
  %self = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %self, align 8, !dbg !106
  %func_name = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %func_name, align 8, !dbg !106
  %param_index = alloca i64, align 8, !dbg !106
  store i64 %2, ptr %param_index, align 8, !dbg !106
  %concrete_type = alloca i64, align 8, !dbg !106
  store i64 %3, ptr %concrete_type, align 8, !dbg !106
  %pos = alloca i64, align 8, !dbg !106
  store i64 %4, ptr %pos, align 8, !dbg !106
  %self1 = load i64, ptr %self, align 8, !dbg !117, !tbaa !19
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !117
  %func_bounds = load i64, ptr %field, align 8, !dbg !117
  %call = call i64 @List.len(i64 %func_bounds), !dbg !117
  %count = alloca i64, align 8, !dbg !117
  store i64 %call, ptr %count, align 8, !dbg !117
    #dbg_declare(ptr %count, !110, !DIExpression(), !118)
  %i = alloca i64, align 8, !dbg !119
  store i64 0, ptr %i, align 8, !dbg !119, !tbaa !19
    #dbg_declare(ptr %i, !111, !DIExpression(), !120)
  br label %while.cond, !dbg !121

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !121, !tbaa !19
  %lt = icmp slt i64 %i2, %call, !dbg !121
  %lt.i64 = zext i1 %lt to i64, !dbg !121
  %cond = trunc i64 %lt.i64 to i1, !dbg !121
  br i1 %cond, label %while.body, label %while.end, !dbg !121

while.body:                                       ; preds = %while.cond
  %self3 = load i64, ptr %self, align 8, !dbg !122, !tbaa !19
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !122
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 7, !dbg !122
  %func_bounds6 = load i64, ptr %field5, align 8, !dbg !122
  %i7 = load i64, ptr %i, align 8, !dbg !122, !tbaa !19
  %idx = call i64 @List.__index(i64 %func_bounds6, i64 %i7), !dbg !122
  %rec = alloca i64, align 8, !dbg !122
  store i64 %idx, ptr %rec, align 8, !dbg !122
    #dbg_declare(ptr %rec, !112, !DIExpression(), !123)
  %call8 = call i64 @BoundRecord.__field_get_func_name(i64 %idx), !dbg !124
  %rec_fn = alloca i64, align 8, !dbg !124
  store i64 %call8, ptr %rec_fn, align 8, !dbg !124
    #dbg_declare(ptr %rec_fn, !113, !DIExpression(), !125)
  %func_name9 = load i64, ptr %func_name, align 8, !dbg !124, !tbaa !19
  %call10 = call i64 @str_eq(i64 %call8, i64 %func_name9), !dbg !124
  %cond11 = trunc i64 %call10 to i1, !dbg !124
  br i1 %cond11, label %then, label %else, !dbg !124

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !126

then:                                             ; preds = %while.body
  %call12 = call i64 @BoundRecord.__field_get_param_index(i64 %idx), !dbg !127
  %rec_idx = alloca i64, align 8, !dbg !127
  store i64 %call12, ptr %rec_idx, align 8, !dbg !127
    #dbg_declare(ptr %rec_idx, !114, !DIExpression(), !128)
  %param_index13 = load i64, ptr %param_index, align 8, !dbg !127, !tbaa !19
  %eq = icmp eq i64 %call12, %param_index13, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond14, label %then15, label %else16, !dbg !127

else:                                             ; preds = %while.body
  br label %merge, !dbg !129

merge:                                            ; preds = %else, %merge17
  %ifval33 = phi i64 [ %ifval32, %merge17 ], [ 0, %else ], !dbg !129
  %i34 = load i64, ptr %i, align 8, !dbg !126, !tbaa !19
  %add = add i64 %i34, 1, !dbg !126
  store i64 %add, ptr %i, align 8, !dbg !126, !tbaa !19
  br label %while.cond, !dbg !126

then15:                                           ; preds = %then
  %call18 = call i64 @BoundRecord.__field_get_trait_name(i64 %idx), !dbg !130
  %rec_trait = alloca i64, align 8, !dbg !130
  store i64 %call18, ptr %rec_trait, align 8, !dbg !130
    #dbg_declare(ptr %rec_trait, !115, !DIExpression(), !131)
  %self19 = load i64, ptr %self, align 8, !dbg !129, !tbaa !19
  %concrete_type20 = load i64, ptr %concrete_type, align 8, !dbg !129, !tbaa !19
  %call21 = call i64 @Checker.implements_trait(i64 %self19, i64 %concrete_type20, i64 %call18), !dbg !129
  %satisfied = alloca i64, align 8, !dbg !129
  store i64 %call21, ptr %satisfied, align 8, !dbg !129
    #dbg_declare(ptr %satisfied, !116, !DIExpression(), !132)
  %eq22 = icmp eq i64 %call21, 0, !dbg !129
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !129
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !129
  br i1 %cond24, label %then25, label %else26, !dbg !129

else16:                                           ; preds = %then
  br label %merge17, !dbg !129

merge17:                                          ; preds = %else16, %merge27
  %ifval32 = phi i64 [ %ifval, %merge27 ], [ 0, %else16 ], !dbg !129
  br label %merge, !dbg !129

then25:                                           ; preds = %then15
  %self28 = load i64, ptr %self, align 8, !dbg !129, !tbaa !19
  %pos29 = load i64, ptr %pos, align 8, !dbg !129, !tbaa !19
  %concrete_type30 = load i64, ptr %concrete_type, align 8, !dbg !129, !tbaa !19
  %call31 = call i64 @Checker.emit_bound_unsatisfied(i64 %self28, i64 %pos29, i64 %concrete_type30, i64 %call18), !dbg !129
  br label %merge27, !dbg !129

else26:                                           ; preds = %then15
  br label %merge27, !dbg !129

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ %call31, %then25 ], [ 0, %else26 ], !dbg !129
  br label %merge17, !dbg !129
}

declare i64 @BoundRecord.__field_get_func_name(i64)

declare i64 @BoundRecord.__field_get_param_index(i64)

declare i64 @BoundRecord.__field_get_trait_name(i64)

define i64 @Checker.resolve_type_arg_name(i64 %0, i64 %1) !dbg !50 {
entry:
  %self = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %self, align 8, !dbg !126
  %te = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %te, align 8, !dbg !126
  %te1 = load i64, ptr %te, align 8, !dbg !126, !tbaa !19
  %match.res = alloca i64, align 8, !dbg !126
  store i64 0, ptr %match.res, align 8, !dbg !126
  %tag = and i64 %te1, 255, !dbg !126
  %match.cmp = icmp eq i64 %tag, 0, !dbg !126
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !126

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !49
  ret i64 %match.val, !dbg !49

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !126
  %call = call i64 @NamedTypeExpr.__field_get_name(i64 %payload), !dbg !133
  ret i64 %call, !dbg !133

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !133

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !49
}

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @__vela_string_concat(i64, i64)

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
!19 = !{!20, !20, i64 0}
!20 = !{!"vela_i64", !21, i64 0}
!21 = !{!"omnipotent_char", !22, i64 0}
!22 = !{!"Vela TBAA"}
!23 = !DILocation(line: 14, scope: !2)
!24 = !DILocation(line: 15, column: 9, scope: !2)
!25 = !DILocation(line: 15, scope: !2)
!26 = !DILocation(line: 16, column: 9, scope: !2)
!27 = !DILocation(line: 17, column: 13, scope: !2)
!28 = !DILocation(line: 17, scope: !2)
!29 = !DILocation(line: 18, column: 13, scope: !2)
!30 = !DILocation(line: 18, scope: !2)
!31 = !DILocation(line: 19, column: 13, scope: !2)
!32 = !DILocation(line: 19, scope: !2)
!33 = !DILocation(line: 20, column: 13, scope: !2)
!34 = !DILocation(line: 20, scope: !2)
!35 = !DILocation(line: 21, column: 13, scope: !2)
!36 = !DILocation(line: 21, scope: !2)
!37 = !DILocation(line: 22, column: 13, scope: !2)
!38 = !DILocation(line: 22, scope: !2)
!39 = !DILocation(line: 23, column: 13, scope: !2)
!40 = !DILocation(line: 37, column: 15, scope: !2)
!41 = !DILocation(line: 24, column: 17, scope: !2)
!42 = !DILocation(line: 24, scope: !2)
!43 = !DILocation(line: 25, column: 17, scope: !2)
!44 = !DILocation(line: 25, scope: !2)
!45 = !DILocation(line: 27, column: 21, scope: !2)
!46 = !DILocation(line: 27, scope: !2)
!47 = !DILocation(line: 35, column: 20, scope: !2)
!48 = distinct !DISubprogram(name: "Checker.resolve_bound_name", linkageName: "Checker.resolve_bound_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 114, column: 17, scope: !50)
!50 = distinct !DISubprogram(name: "Checker.resolve_type_arg_name", linkageName: "Checker.resolve_type_arg_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 126, column: 17, scope: !48)
!52 = !DILocation(line: 123, column: 17, scope: !48)
!53 = distinct !DISubprogram(name: "Checker.emit_unknown_trait_where", linkageName: "Checker.emit_unknown_trait_where", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = distinct !DISubprogram(name: "Checker.check_type_param_bounds", linkageName: "Checker.check_type_param_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57, !58, !59, !60, !61, !62, !63, !64, !65}
!56 = !DILocalVariable(name: "count", scope: !54, file: !1, line: 44, type: !7)
!57 = !DILocalVariable(name: "i", scope: !54, file: !1, line: 45, type: !7)
!58 = !DILocalVariable(name: "tp", scope: !54, file: !1, line: 47, type: !7)
!59 = !DILocalVariable(name: "tp_bounds", scope: !54, file: !1, line: 48, type: !7)
!60 = !DILocalVariable(name: "tp_pos", scope: !54, file: !1, line: 49, type: !7)
!61 = !DILocalVariable(name: "bcount", scope: !54, file: !1, line: 50, type: !7)
!62 = !DILocalVariable(name: "bi", scope: !54, file: !1, line: 51, type: !7)
!63 = !DILocalVariable(name: "bound", scope: !54, file: !1, line: 53, type: !7)
!64 = !DILocalVariable(name: "trait_name", scope: !54, file: !1, line: 54, type: !7)
!65 = !DILocalVariable(name: "found", scope: !54, file: !1, line: 56, type: !7)
!66 = !DILocation(line: 44, column: 9, scope: !54)
!67 = !DILocation(line: 44, scope: !54)
!68 = !DILocation(line: 45, column: 9, scope: !54)
!69 = !DILocation(line: 45, scope: !54)
!70 = !DILocation(line: 46, column: 9, scope: !54)
!71 = !DILocation(line: 47, column: 13, scope: !54)
!72 = !DILocation(line: 47, scope: !54)
!73 = !DILocation(line: 48, column: 13, scope: !54)
!74 = !DILocation(line: 48, scope: !54)
!75 = !DILocation(line: 49, column: 13, scope: !54)
!76 = !DILocation(line: 49, scope: !54)
!77 = !DILocation(line: 50, column: 13, scope: !54)
!78 = !DILocation(line: 50, scope: !54)
!79 = !DILocation(line: 51, column: 13, scope: !54)
!80 = !DILocation(line: 51, scope: !54)
!81 = !DILocation(line: 52, column: 13, scope: !54)
!82 = !DILocation(line: 66, column: 15, scope: !54)
!83 = !DILocation(line: 53, column: 17, scope: !54)
!84 = !DILocation(line: 53, scope: !54)
!85 = !DILocation(line: 54, column: 17, scope: !54)
!86 = !DILocation(line: 54, scope: !54)
!87 = !DILocation(line: 56, column: 21, scope: !54)
!88 = !DILocation(line: 56, scope: !54)
!89 = !DILocation(line: 64, column: 20, scope: !54)
!90 = distinct !DISubprogram(name: "Checker.emit_unknown_trait_param", linkageName: "Checker.emit_unknown_trait_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = distinct !DISubprogram(name: "Checker.check_bound_satisfaction", linkageName: "Checker.check_bound_satisfaction", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96}
!93 = !DILocalVariable(name: "bcount", scope: !91, file: !1, line: 73, type: !7)
!94 = !DILocalVariable(name: "bi", scope: !91, file: !1, line: 74, type: !7)
!95 = !DILocalVariable(name: "bound_name", scope: !91, file: !1, line: 76, type: !7)
!96 = !DILocalVariable(name: "satisfied", scope: !91, file: !1, line: 77, type: !7)
!97 = !DILocation(line: 73, column: 9, scope: !91)
!98 = !DILocation(line: 73, scope: !91)
!99 = !DILocation(line: 74, column: 9, scope: !91)
!100 = !DILocation(line: 74, scope: !91)
!101 = !DILocation(line: 75, column: 9, scope: !91)
!102 = !DILocation(line: 76, column: 13, scope: !91)
!103 = !DILocation(line: 76, scope: !91)
!104 = !DILocation(line: 77, column: 13, scope: !91)
!105 = !DILocation(line: 77, scope: !91)
!106 = !DILocation(line: 81, column: 16, scope: !91)
!107 = distinct !DISubprogram(name: "Checker.emit_bound_unsatisfied", linkageName: "Checker.emit_bound_unsatisfied", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!108 = distinct !DISubprogram(name: "Checker.check_call_bounds", linkageName: "Checker.check_call_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111, !112, !113, !114, !115, !116}
!110 = !DILocalVariable(name: "count", scope: !108, file: !1, line: 88, type: !7)
!111 = !DILocalVariable(name: "i", scope: !108, file: !1, line: 89, type: !7)
!112 = !DILocalVariable(name: "rec", scope: !108, file: !1, line: 91, type: !7)
!113 = !DILocalVariable(name: "rec_fn", scope: !108, file: !1, line: 92, type: !7)
!114 = !DILocalVariable(name: "rec_idx", scope: !108, file: !1, line: 94, type: !7)
!115 = !DILocalVariable(name: "rec_trait", scope: !108, file: !1, line: 96, type: !7)
!116 = !DILocalVariable(name: "satisfied", scope: !108, file: !1, line: 97, type: !7)
!117 = !DILocation(line: 88, column: 9, scope: !108)
!118 = !DILocation(line: 88, scope: !108)
!119 = !DILocation(line: 89, column: 9, scope: !108)
!120 = !DILocation(line: 89, scope: !108)
!121 = !DILocation(line: 90, column: 9, scope: !108)
!122 = !DILocation(line: 91, column: 13, scope: !108)
!123 = !DILocation(line: 91, scope: !108)
!124 = !DILocation(line: 92, column: 13, scope: !108)
!125 = !DILocation(line: 92, scope: !108)
!126 = !DILocation(line: 103, column: 15, scope: !108)
!127 = !DILocation(line: 94, column: 17, scope: !108)
!128 = !DILocation(line: 94, scope: !108)
!129 = !DILocation(line: 97, column: 21, scope: !108)
!130 = !DILocation(line: 96, column: 21, scope: !108)
!131 = !DILocation(line: 96, scope: !108)
!132 = !DILocation(line: 97, scope: !108)
!133 = !DILocation(line: 111, column: 17, scope: !50)
