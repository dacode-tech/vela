; ModuleID = 'bootstrap/stage2/src/checker/decl.vl'
source_filename = "bootstrap/stage2/src/checker/decl.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.1 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unknown type in impl\00" }>
@.vstr.2 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"unknown trait in impl\00" }>
@.vstr.3 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"unknown trait in impl\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"impl for '\00" }>
@.vstr.5 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"' missing method '\00" }>
@.vstr.6 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"' required by trait '\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"method '\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"' has \00" }>
@.vstr.10 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c" params but trait '\00" }>
@.vstr.11 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"' requires \00" }>

define i64 @Checker.check_fn_decl(i64 %0, i64 %1) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %d = alloca i64, align 8
  store i64 %1, ptr %d, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !36, !tbaa !37
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !36
  %locals = load i64, ptr %field, align 8, !dbg !36
  %saved_locals = alloca i64, align 8, !dbg !36
  store i64 %locals, ptr %saved_locals, align 8, !dbg !36
    #dbg_declare(ptr %saved_locals, !6, !DIExpression(), !41)
  %self2 = load i64, ptr %self, align 8, !dbg !42, !tbaa !37
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !42
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 12, !dbg !42
  %mutables = load i64, ptr %field4, align 8, !dbg !42
  %saved_mutables = alloca i64, align 8, !dbg !42
  store i64 %mutables, ptr %saved_mutables, align 8, !dbg !42
    #dbg_declare(ptr %saved_mutables, !8, !DIExpression(), !43)
  %self5 = load i64, ptr %self, align 8, !dbg !44, !tbaa !37
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !44
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 15, !dbg !44
  %current_fn_effects = load i64, ptr %field7, align 8, !dbg !44
  %saved_effects = alloca i64, align 8, !dbg !44
  store i64 %current_fn_effects, ptr %saved_effects, align 8, !dbg !44
    #dbg_declare(ptr %saved_effects, !9, !DIExpression(), !45)
  %call = call i64 @Map.new(), !dbg !46
  %self8 = load i64, ptr %self, align 8, !dbg !46, !tbaa !37
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !46
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 11, !dbg !46
  store i64 %call, ptr %field10, align 8, !dbg !46
  %call11 = call i64 @Map.new(), !dbg !47
  %self12 = load i64, ptr %self, align 8, !dbg !47, !tbaa !37
  %s.ptr13 = inttoptr i64 %self12 to ptr, !dbg !47
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 12, !dbg !47
  store i64 %call11, ptr %field14, align 8, !dbg !47
  %fn_effects = alloca i64, align 8, !dbg !48
  %call15 = call i64 @List.new(), !dbg !48
  store i64 %call15, ptr %fn_effects, align 8, !dbg !48, !tbaa !37
    #dbg_declare(ptr %fn_effects, !10, !DIExpression(), !49)
  %d16 = load i64, ptr %d, align 8, !dbg !48, !tbaa !37
  %s.ptr17 = inttoptr i64 %d16 to ptr, !dbg !48
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 10, !dbg !48
  %effect = load i64, ptr %field18, align 8, !dbg !48
  %match.res = alloca i64, align 8, !dbg !48
  store i64 0, ptr %match.res, align 8, !dbg !48
  %tag = and i64 %effect, 255, !dbg !48
  %tag.val = call i64 @Option.Some(), !dbg !48
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !48
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !48

match.end:                                        ; preds = %match.arm21, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !48
  %fn_effects24 = load i64, ptr %fn_effects, align 8, !dbg !50, !tbaa !37
  %self25 = load i64, ptr %self, align 8, !dbg !50, !tbaa !37
  %s.ptr26 = inttoptr i64 %self25 to ptr, !dbg !50
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 15, !dbg !50
  store i64 %fn_effects24, ptr %field27, align 8, !dbg !50
  %d28 = load i64, ptr %d, align 8, !dbg !51, !tbaa !37
  %call29 = call i64 @FnDecl.__field_get_type_params(i64 %d28), !dbg !51
  %tplist = alloca i64, align 8, !dbg !51
  store i64 %call29, ptr %tplist, align 8, !dbg !51
    #dbg_declare(ptr %tplist, !11, !DIExpression(), !52)
  %call30 = call i64 @List.len(i64 %call29), !dbg !53
  %tpcount = alloca i64, align 8, !dbg !53
  store i64 %call30, ptr %tpcount, align 8, !dbg !53
    #dbg_declare(ptr %tpcount, !12, !DIExpression(), !54)
  %tpi = alloca i64, align 8, !dbg !55
  store i64 0, ptr %tpi, align 8, !dbg !55, !tbaa !37
    #dbg_declare(ptr %tpi, !13, !DIExpression(), !56)
  br label %while.cond, !dbg !57

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %effect, 8, !dbg !48
  %fn_effects19 = load i64, ptr %fn_effects, align 8, !dbg !48, !tbaa !37
  %call20 = call i64 @List.push(i64 %fn_effects19, i64 %payload), !dbg !48
  store i64 %call20, ptr %match.res, align 8, !dbg !48
  br label %match.end, !dbg !48

match.next:                                       ; preds = %entry
  %tag.val22 = call i64 @Option.None(), !dbg !48
  %match.cmp23 = icmp eq i64 %tag, %tag.val22, !dbg !48
  br i1 %match.cmp23, label %match.arm21, label %match.end, !dbg !48

match.arm21:                                      ; preds = %match.next
  br label %match.end, !dbg !48

while.cond:                                       ; preds = %while.body, %match.end
  %tpi31 = load i64, ptr %tpi, align 8, !dbg !57, !tbaa !37
  %lt = icmp slt i64 %tpi31, %call30, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %tpi32 = load i64, ptr %tpi, align 8, !dbg !58, !tbaa !37
  %idx = call i64 @List.__index(i64 %call29, i64 %tpi32), !dbg !58
  %tp = alloca i64, align 8, !dbg !58
  store i64 %idx, ptr %tp, align 8, !dbg !58
    #dbg_declare(ptr %tp, !14, !DIExpression(), !59)
  %call33 = call i64 @TypeParam.__field_get_name(i64 %idx), !dbg !60
  %tpname = alloca i64, align 8, !dbg !60
  store i64 %call33, ptr %tpname, align 8, !dbg !60
    #dbg_declare(ptr %tpname, !15, !DIExpression(), !61)
  %self34 = load i64, ptr %self, align 8, !dbg !60, !tbaa !37
  %s.ptr35 = inttoptr i64 %self34 to ptr, !dbg !60
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !60
  %types = load i64, ptr %field36, align 8, !dbg !60
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 %call33, ptr %field37, align 8, !dbg !60
  %call38 = call i64 @List.new(), !dbg !60
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 %call38, ptr %field39, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  %shl = shl i64 %struct.i64, 8, !dbg !60
  %enum = or i64 %shl, 9, !dbg !60
  %call40 = call i64 @Map.set(i64 %types, i64 %call33, i64 %enum), !dbg !60
  %tpi41 = load i64, ptr %tpi, align 8, !dbg !62, !tbaa !37
  %add = add i64 %tpi41, 1, !dbg !62
  store i64 %add, ptr %tpi, align 8, !dbg !62, !tbaa !37
  br label %while.cond, !dbg !62

while.end:                                        ; preds = %while.cond
  %d42 = load i64, ptr %d, align 8, !dbg !63, !tbaa !37
  %s.ptr43 = inttoptr i64 %d42 to ptr, !dbg !63
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 4, !dbg !63
  %params = load i64, ptr %field44, align 8, !dbg !63
  %plist = alloca i64, align 8, !dbg !63
  store i64 %params, ptr %plist, align 8, !dbg !63
    #dbg_declare(ptr %plist, !16, !DIExpression(), !64)
  %call45 = call i64 @List.len(i64 %params), !dbg !65
  %pcount = alloca i64, align 8, !dbg !65
  store i64 %call45, ptr %pcount, align 8, !dbg !65
    #dbg_declare(ptr %pcount, !17, !DIExpression(), !66)
  %pi = alloca i64, align 8, !dbg !67
  store i64 0, ptr %pi, align 8, !dbg !67, !tbaa !37
    #dbg_declare(ptr %pi, !18, !DIExpression(), !68)
  br label %while.cond46, !dbg !69

while.cond46:                                     ; preds = %while.body47, %while.end
  %pi49 = load i64, ptr %pi, align 8, !dbg !69, !tbaa !37
  %lt50 = icmp slt i64 %pi49, %call45, !dbg !69
  %lt.i6451 = zext i1 %lt50 to i64, !dbg !69
  %cond52 = trunc i64 %lt.i6451 to i1, !dbg !69
  br i1 %cond52, label %while.body47, label %while.end48, !dbg !69

while.body47:                                     ; preds = %while.cond46
  %pi53 = load i64, ptr %pi, align 8, !dbg !70, !tbaa !37
  %idx54 = call i64 @List.__index(i64 %params, i64 %pi53), !dbg !70
  %p = alloca i64, align 8, !dbg !70
  store i64 %idx54, ptr %p, align 8, !dbg !70
    #dbg_declare(ptr %p, !19, !DIExpression(), !71)
  %call55 = call i64 @Param.__field_get_name(i64 %idx54), !dbg !72
  %pname = alloca i64, align 8, !dbg !72
  store i64 %call55, ptr %pname, align 8, !dbg !72
    #dbg_declare(ptr %pname, !20, !DIExpression(), !73)
  %call56 = call i64 @Param.__field_get_type_expr(i64 %idx54), !dbg !74
  %pte = alloca i64, align 8, !dbg !74
  store i64 %call56, ptr %pte, align 8, !dbg !74
    #dbg_declare(ptr %pte, !21, !DIExpression(), !75)
  %self57 = load i64, ptr %self, align 8, !dbg !76, !tbaa !37
  %call58 = call i64 @Checker.resolve_type(i64 %self57, i64 %call56), !dbg !76
  %pt = alloca i64, align 8, !dbg !76
  store i64 %call58, ptr %pt, align 8, !dbg !76
    #dbg_declare(ptr %pt, !22, !DIExpression(), !77)
  %self59 = load i64, ptr %self, align 8, !dbg !76, !tbaa !37
  %s.ptr60 = inttoptr i64 %self59 to ptr, !dbg !76
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 11, !dbg !76
  %locals62 = load i64, ptr %field61, align 8, !dbg !76
  %call63 = call i64 @Map.set(i64 %locals62, i64 %call55, i64 %call58), !dbg !76
  %pi64 = load i64, ptr %pi, align 8, !dbg !78, !tbaa !37
  %add65 = add i64 %pi64, 1, !dbg !78
  store i64 %add65, ptr %pi, align 8, !dbg !78, !tbaa !37
  br label %while.cond46, !dbg !78

while.end48:                                      ; preds = %while.cond46
  %ret = alloca i64, align 8, !dbg !79
  %call66 = call i64 @mk_void(), !dbg !79
  store i64 %call66, ptr %ret, align 8, !dbg !79, !tbaa !37
    #dbg_declare(ptr %ret, !23, !DIExpression(), !80)
  %d67 = load i64, ptr %d, align 8, !dbg !79, !tbaa !37
  %s.ptr68 = inttoptr i64 %d67 to ptr, !dbg !79
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 5, !dbg !79
  %ret_type = load i64, ptr %field69, align 8, !dbg !79
  %match.res70 = alloca i64, align 8, !dbg !79
  store i64 0, ptr %match.res70, align 8, !dbg !79
  %tag71 = and i64 %ret_type, 255, !dbg !79
  %tag.val74 = call i64 @Option.Some(), !dbg !79
  %match.cmp75 = icmp eq i64 %tag71, %tag.val74, !dbg !79
  br i1 %match.cmp75, label %match.arm73, label %match.next76, !dbg !79

match.end72:                                      ; preds = %match.arm80, %match.next76, %match.arm73
  %match.val83 = load i64, ptr %match.res70, align 8, !dbg !81
  %d84 = load i64, ptr %d, align 8, !dbg !82, !tbaa !37
  %call85 = call i64 @FnDecl.__field_get_pos(i64 %d84), !dbg !82
  %fn_pos = alloca i64, align 8, !dbg !82
  store i64 %call85, ptr %fn_pos, align 8, !dbg !82
    #dbg_declare(ptr %fn_pos, !24, !DIExpression(), !83)
  %self86 = load i64, ptr %self, align 8, !dbg !82, !tbaa !37
  %call87 = call i64 @Checker.check_type_param_bounds(i64 %self86, i64 %call29, i64 %call85), !dbg !82
  %d88 = load i64, ptr %d, align 8, !dbg !84, !tbaa !37
  %call89 = call i64 @FnDecl.__field_get_where_clauses(i64 %d88), !dbg !84
  %wclist = alloca i64, align 8, !dbg !84
  store i64 %call89, ptr %wclist, align 8, !dbg !84
    #dbg_declare(ptr %wclist, !25, !DIExpression(), !85)
  %self90 = load i64, ptr %self, align 8, !dbg !84, !tbaa !37
  %call91 = call i64 @Checker.check_where_clauses(i64 %self90, i64 %call89, i64 %call85), !dbg !84
  %self92 = load i64, ptr %self, align 8, !dbg !86, !tbaa !37
  %s.ptr93 = inttoptr i64 %self92 to ptr, !dbg !86
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 8, !dbg !86
  %ret_type95 = load i64, ptr %field94, align 8, !dbg !86
  %saved_ret = alloca i64, align 8, !dbg !86
  store i64 %ret_type95, ptr %saved_ret, align 8, !dbg !86
    #dbg_declare(ptr %saved_ret, !26, !DIExpression(), !87)
  %ret96 = load i64, ptr %ret, align 8, !dbg !88, !tbaa !37
  %self97 = load i64, ptr %self, align 8, !dbg !88, !tbaa !37
  %s.ptr98 = inttoptr i64 %self97 to ptr, !dbg !88
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 8, !dbg !88
  store i64 %ret96, ptr %field99, align 8, !dbg !88
  %self100 = load i64, ptr %self, align 8, !dbg !89, !tbaa !37
  %s.ptr101 = inttoptr i64 %self100 to ptr, !dbg !89
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 18, !dbg !89
  %current_fn_is_stackless = load i64, ptr %field102, align 8, !dbg !89
  %saved_stackless = alloca i64, align 8, !dbg !89
  store i64 %current_fn_is_stackless, ptr %saved_stackless, align 8, !dbg !89
    #dbg_declare(ptr %saved_stackless, !27, !DIExpression(), !90)
  %self103 = load i64, ptr %self, align 8, !dbg !91, !tbaa !37
  %s.ptr104 = inttoptr i64 %self103 to ptr, !dbg !91
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 19, !dbg !91
  %stackless_stack_enabled = load i64, ptr %field105, align 8, !dbg !91
  %saved_stack_enabled = alloca i64, align 8, !dbg !91
  store i64 %stackless_stack_enabled, ptr %saved_stack_enabled, align 8, !dbg !91
    #dbg_declare(ptr %saved_stack_enabled, !28, !DIExpression(), !92)
  %self106 = load i64, ptr %self, align 8, !dbg !93, !tbaa !37
  %s.ptr107 = inttoptr i64 %self106 to ptr, !dbg !93
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 18, !dbg !93
  store i64 0, ptr %field108, align 8, !dbg !93
  %self109 = load i64, ptr %self, align 8, !dbg !94, !tbaa !37
  %s.ptr110 = inttoptr i64 %self109 to ptr, !dbg !94
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 19, !dbg !94
  store i64 0, ptr %field111, align 8, !dbg !94
  %d112 = load i64, ptr %d, align 8, !dbg !95, !tbaa !37
  %call113 = call i64 @FnDecl.__field_get_annotations(i64 %d112), !dbg !95
  %ann_list2 = alloca i64, align 8, !dbg !95
  store i64 %call113, ptr %ann_list2, align 8, !dbg !95
    #dbg_declare(ptr %ann_list2, !29, !DIExpression(), !96)
  %call114 = call i64 @List.len(i64 %call113), !dbg !97
  %ann_count2 = alloca i64, align 8, !dbg !97
  store i64 %call114, ptr %ann_count2, align 8, !dbg !97
    #dbg_declare(ptr %ann_count2, !30, !DIExpression(), !98)
  %aj = alloca i64, align 8, !dbg !99
  store i64 0, ptr %aj, align 8, !dbg !99, !tbaa !37
    #dbg_declare(ptr %aj, !31, !DIExpression(), !100)
  br label %while.cond115, !dbg !101

match.arm73:                                      ; preds = %while.end48
  %payload77 = ashr i64 %ret_type, 8, !dbg !79
  %self78 = load i64, ptr %self, align 8, !dbg !81, !tbaa !37
  %call79 = call i64 @Checker.resolve_type(i64 %self78, i64 %payload77), !dbg !81
  store i64 %call79, ptr %ret, align 8, !dbg !81, !tbaa !37
  store i64 %call79, ptr %match.res70, align 8, !dbg !81
  br label %match.end72, !dbg !81

match.next76:                                     ; preds = %while.end48
  %tag.val81 = call i64 @Option.None(), !dbg !81
  %match.cmp82 = icmp eq i64 %tag71, %tag.val81, !dbg !81
  br i1 %match.cmp82, label %match.arm80, label %match.end72, !dbg !81

match.arm80:                                      ; preds = %match.next76
  br label %match.end72, !dbg !81

while.cond115:                                    ; preds = %merge, %match.end72
  %aj118 = load i64, ptr %aj, align 8, !dbg !101, !tbaa !37
  %lt119 = icmp slt i64 %aj118, %call114, !dbg !101
  %lt.i64120 = zext i1 %lt119 to i64, !dbg !101
  %cond121 = trunc i64 %lt.i64120 to i1, !dbg !101
  br i1 %cond121, label %while.body116, label %while.end117, !dbg !101

while.body116:                                    ; preds = %while.cond115
  %aj122 = load i64, ptr %aj, align 8, !dbg !102, !tbaa !37
  %idx123 = call i64 @List.__index(i64 %call113, i64 %aj122), !dbg !102
  %a2 = alloca i64, align 8, !dbg !102
  store i64 %idx123, ptr %a2, align 8, !dbg !102
    #dbg_declare(ptr %a2, !32, !DIExpression(), !103)
  %call124 = call i64 @str_eq(i64 %idx123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !102
  %cond125 = trunc i64 %call124 to i1, !dbg !102
  br i1 %cond125, label %then, label %else, !dbg !102

while.end117:                                     ; preds = %while.cond115
  %self131 = load i64, ptr %self, align 8, !dbg !104, !tbaa !37
  %d132 = load i64, ptr %d, align 8, !dbg !104, !tbaa !37
  %s.ptr133 = inttoptr i64 %d132 to ptr, !dbg !104
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 8, !dbg !104
  %body_block = load i64, ptr %field134, align 8, !dbg !104
  %call135 = call i64 @Checker.check_block(i64 %self131, i64 %body_block), !dbg !104
  %self136 = load i64, ptr %self, align 8, !dbg !104, !tbaa !37
  %d137 = load i64, ptr %d, align 8, !dbg !104, !tbaa !37
  %s.ptr138 = inttoptr i64 %d137 to ptr, !dbg !104
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 8, !dbg !104
  %body_block140 = load i64, ptr %field139, align 8, !dbg !104
  %call141 = call i64 @Checker.check_init(i64 %self136, i64 %body_block140), !dbg !104
  %self142 = load i64, ptr %self, align 8, !dbg !105, !tbaa !37
  %s.ptr143 = inttoptr i64 %self142 to ptr, !dbg !105
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 8, !dbg !105
  store i64 %ret_type95, ptr %field144, align 8, !dbg !105
  %self145 = load i64, ptr %self, align 8, !dbg !106, !tbaa !37
  %s.ptr146 = inttoptr i64 %self145 to ptr, !dbg !106
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 18, !dbg !106
  store i64 %current_fn_is_stackless, ptr %field147, align 8, !dbg !106
  %self148 = load i64, ptr %self, align 8, !dbg !107, !tbaa !37
  %s.ptr149 = inttoptr i64 %self148 to ptr, !dbg !107
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 19, !dbg !107
  store i64 %stackless_stack_enabled, ptr %field150, align 8, !dbg !107
  %tpj = alloca i64, align 8, !dbg !108
  store i64 0, ptr %tpj, align 8, !dbg !108, !tbaa !37
    #dbg_declare(ptr %tpj, !33, !DIExpression(), !109)
  br label %while.cond151, !dbg !110

then:                                             ; preds = %while.body116
  %self126 = load i64, ptr %self, align 8, !dbg !111, !tbaa !37
  %s.ptr127 = inttoptr i64 %self126 to ptr, !dbg !111
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 18, !dbg !111
  store i64 1, ptr %field128, align 8, !dbg !111
  br label %merge, !dbg !111

else:                                             ; preds = %while.body116
  br label %merge, !dbg !111

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !111
  %aj129 = load i64, ptr %aj, align 8, !dbg !104, !tbaa !37
  %add130 = add i64 %aj129, 1, !dbg !104
  store i64 %add130, ptr %aj, align 8, !dbg !104, !tbaa !37
  br label %while.cond115, !dbg !104

while.cond151:                                    ; preds = %while.body152, %while.end117
  %tpj154 = load i64, ptr %tpj, align 8, !dbg !110, !tbaa !37
  %lt155 = icmp slt i64 %tpj154, %call30, !dbg !110
  %lt.i64156 = zext i1 %lt155 to i64, !dbg !110
  %cond157 = trunc i64 %lt.i64156 to i1, !dbg !110
  br i1 %cond157, label %while.body152, label %while.end153, !dbg !110

while.body152:                                    ; preds = %while.cond151
  %tpj158 = load i64, ptr %tpj, align 8, !dbg !112, !tbaa !37
  %idx159 = call i64 @List.__index(i64 %call29, i64 %tpj158), !dbg !112
  %tp2 = alloca i64, align 8, !dbg !112
  store i64 %idx159, ptr %tp2, align 8, !dbg !112
    #dbg_declare(ptr %tp2, !34, !DIExpression(), !113)
  %call160 = call i64 @TypeParam.__field_get_name(i64 %idx159), !dbg !114
  %tpn = alloca i64, align 8, !dbg !114
  store i64 %call160, ptr %tpn, align 8, !dbg !114
    #dbg_declare(ptr %tpn, !35, !DIExpression(), !115)
  %self161 = load i64, ptr %self, align 8, !dbg !114, !tbaa !37
  %s.ptr162 = inttoptr i64 %self161 to ptr, !dbg !114
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 3, !dbg !114
  %types164 = load i64, ptr %field163, align 8, !dbg !114
  %call165 = call i64 @Map.remove(i64 %types164, i64 %call160), !dbg !114
  %tpj166 = load i64, ptr %tpj, align 8, !dbg !116, !tbaa !37
  %add167 = add i64 %tpj166, 1, !dbg !116
  store i64 %add167, ptr %tpj, align 8, !dbg !116, !tbaa !37
  br label %while.cond151, !dbg !116

while.end153:                                     ; preds = %while.cond151
  %self168 = load i64, ptr %self, align 8, !dbg !117, !tbaa !37
  %s.ptr169 = inttoptr i64 %self168 to ptr, !dbg !117
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 11, !dbg !117
  store i64 %locals, ptr %field170, align 8, !dbg !117
  %self171 = load i64, ptr %self, align 8, !dbg !118, !tbaa !37
  %s.ptr172 = inttoptr i64 %self171 to ptr, !dbg !118
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 12, !dbg !118
  store i64 %mutables, ptr %field173, align 8, !dbg !118
  %self174 = load i64, ptr %self, align 8, !dbg !119, !tbaa !37
  %s.ptr175 = inttoptr i64 %self174 to ptr, !dbg !119
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 15, !dbg !119
  store i64 %current_fn_effects, ptr %field176, align 8, !dbg !119
  ret i64 %current_fn_effects, !dbg !119
}

declare i64 @Map.new()

declare i64 @List.new()

declare i64 @Option.Some()

declare i64 @List.push(i64, i64)

declare i64 @Option.None()

declare i64 @FnDecl.__field_get_type_params(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @TypeParam.__field_get_name(i64)

declare i64 @Map.set(i64, i64, i64)

declare noalias ptr @malloc(i32)

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @Checker.resolve_type(i64, i64)

declare i64 @mk_void()

declare i64 @FnDecl.__field_get_pos(i64)

declare i64 @Checker.check_type_param_bounds(i64, i64, i64)

declare i64 @FnDecl.__field_get_where_clauses(i64)

declare i64 @Checker.check_where_clauses(i64, i64, i64)

declare i64 @FnDecl.__field_get_annotations(i64)

declare i64 @str_eq(i64, i64)

declare i64 @Checker.check_block(i64, i64)

declare i64 @Checker.check_init(i64, i64)

declare i64 @Map.remove(i64, i64)

define i64 @Checker.check_impl_decl(i64 %0, i64 %1) !dbg !120 {
entry:
  %self = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %self, align 8, !dbg !119
  %d = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %d, align 8, !dbg !119
  %self1 = load i64, ptr %self, align 8, !dbg !134, !tbaa !37
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !134
  %types = load i64, ptr %field, align 8, !dbg !134
  %d2 = load i64, ptr %d, align 8, !dbg !134, !tbaa !37
  %s.ptr3 = inttoptr i64 %d2 to ptr, !dbg !134
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !134
  %type_name = load i64, ptr %field4, align 8, !dbg !134
  %call = call i64 @Map.get(i64 %types, i64 %type_name), !dbg !134
  %found_type = alloca i64, align 8, !dbg !134
  store i64 %call, ptr %found_type, align 8, !dbg !134
    #dbg_declare(ptr %found_type, !122, !DIExpression(), !135)
  %match.res = alloca i64, align 8, !dbg !134
  store i64 0, ptr %match.res, align 8, !dbg !134
  %tag = and i64 %call, 255, !dbg !134
  %tag.val = call i64 @Option.Some(), !dbg !134
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !134
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !134

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !134
  %impl_method_names = alloca i64, align 8, !dbg !136
  %call13 = call i64 @List.new(), !dbg !136
  store i64 %call13, ptr %impl_method_names, align 8, !dbg !136, !tbaa !37
    #dbg_declare(ptr %impl_method_names, !123, !DIExpression(), !137)
  %d14 = load i64, ptr %d, align 8, !dbg !138, !tbaa !37
  %s.ptr15 = inttoptr i64 %d14 to ptr, !dbg !138
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 5, !dbg !138
  %methods = load i64, ptr %field16, align 8, !dbg !138
  %mlist = alloca i64, align 8, !dbg !138
  store i64 %methods, ptr %mlist, align 8, !dbg !138
    #dbg_declare(ptr %mlist, !124, !DIExpression(), !139)
  %call17 = call i64 @List.len(i64 %methods), !dbg !140
  %mcount = alloca i64, align 8, !dbg !140
  store i64 %call17, ptr %mcount, align 8, !dbg !140
    #dbg_declare(ptr %mcount, !125, !DIExpression(), !141)
  %mi = alloca i64, align 8, !dbg !142
  store i64 0, ptr %mi, align 8, !dbg !142, !tbaa !37
    #dbg_declare(ptr %mi, !126, !DIExpression(), !143)
  br label %while.cond, !dbg !144

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !134
  br label %match.end, !dbg !134

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !134
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !134
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !134

match.arm5:                                       ; preds = %match.next
  %self8 = load i64, ptr %self, align 8, !dbg !134, !tbaa !37
  %d9 = load i64, ptr %d, align 8, !dbg !134, !tbaa !37
  %s.ptr10 = inttoptr i64 %d9 to ptr, !dbg !134
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !134
  %pos = load i64, ptr %field11, align 8, !dbg !134
  %call12 = call i64 @Checker.error(i64 %self8, i64 %pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !134
  store i64 %call12, ptr %match.res, align 8, !dbg !134
  br label %match.end, !dbg !134

while.cond:                                       ; preds = %while.body, %match.end
  %mi18 = load i64, ptr %mi, align 8, !dbg !144, !tbaa !37
  %lt = icmp slt i64 %mi18, %call17, !dbg !144
  %lt.i64 = zext i1 %lt to i64, !dbg !144
  %cond = trunc i64 %lt.i64 to i1, !dbg !144
  br i1 %cond, label %while.body, label %while.end, !dbg !144

while.body:                                       ; preds = %while.cond
  %mi19 = load i64, ptr %mi, align 8, !dbg !145, !tbaa !37
  %idx = call i64 @List.__index(i64 %methods, i64 %mi19), !dbg !145
  %method = alloca i64, align 8, !dbg !145
  store i64 %idx, ptr %method, align 8, !dbg !145
    #dbg_declare(ptr %method, !127, !DIExpression(), !146)
  %call20 = call i64 @FnDecl.__field_get_name(i64 %idx), !dbg !147
  %mname = alloca i64, align 8, !dbg !147
  store i64 %call20, ptr %mname, align 8, !dbg !147
    #dbg_declare(ptr %mname, !128, !DIExpression(), !148)
  %impl_method_names21 = load i64, ptr %impl_method_names, align 8, !dbg !147, !tbaa !37
  %call22 = call i64 @List.push(i64 %impl_method_names21, i64 %call20), !dbg !147
  %mi23 = load i64, ptr %mi, align 8, !dbg !149, !tbaa !37
  %add = add i64 %mi23, 1, !dbg !149
  store i64 %add, ptr %mi, align 8, !dbg !149, !tbaa !37
  br label %while.cond, !dbg !149

while.end:                                        ; preds = %while.cond
  %d24 = load i64, ptr %d, align 8, !dbg !149, !tbaa !37
  %s.ptr25 = inttoptr i64 %d24 to ptr, !dbg !149
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !149
  %trait_name = load i64, ptr %field26, align 8, !dbg !149
  %match.res27 = alloca i64, align 8, !dbg !149
  store i64 0, ptr %match.res27, align 8, !dbg !149
  %tag28 = and i64 %trait_name, 255, !dbg !149
  %tag.val31 = call i64 @Option.Some(), !dbg !149
  %match.cmp32 = icmp eq i64 %tag28, %tag.val31, !dbg !149
  br i1 %match.cmp32, label %match.arm30, label %match.next33, !dbg !149

match.end29:                                      ; preds = %match.arm68, %match.next33, %match.end41
  %match.val71 = load i64, ptr %match.res27, align 8, !dbg !150
  %d72 = load i64, ptr %d, align 8, !dbg !151, !tbaa !37
  %call73 = call i64 @ImplDecl.__field_get_where_clauses(i64 %d72), !dbg !151
  %wclist = alloca i64, align 8, !dbg !151
  store i64 %call73, ptr %wclist, align 8, !dbg !151
    #dbg_declare(ptr %wclist, !130, !DIExpression(), !152)
  %self74 = load i64, ptr %self, align 8, !dbg !151, !tbaa !37
  %d75 = load i64, ptr %d, align 8, !dbg !151, !tbaa !37
  %s.ptr76 = inttoptr i64 %d75 to ptr, !dbg !151
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 0, !dbg !151
  %pos78 = load i64, ptr %field77, align 8, !dbg !151
  %call79 = call i64 @Checker.check_where_clauses(i64 %self74, i64 %call73, i64 %pos78), !dbg !151
  %self80 = load i64, ptr %self, align 8, !dbg !151, !tbaa !37
  %s.ptr81 = inttoptr i64 %self80 to ptr, !dbg !151
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 6, !dbg !151
  %impls = load i64, ptr %field82, align 8, !dbg !151
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !151
  %d83 = load i64, ptr %d, align 8, !dbg !151, !tbaa !37
  %s.ptr84 = inttoptr i64 %d83 to ptr, !dbg !151
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 2, !dbg !151
  %type_name86 = load i64, ptr %field85, align 8, !dbg !151
  %field87 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !151
  store i64 %type_name86, ptr %field87, align 8, !dbg !151
  %d88 = load i64, ptr %d, align 8, !dbg !151, !tbaa !37
  %s.ptr89 = inttoptr i64 %d88 to ptr, !dbg !151
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 1, !dbg !151
  %trait_name91 = load i64, ptr %field90, align 8, !dbg !151
  %field92 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !151
  store i64 %trait_name91, ptr %field92, align 8, !dbg !151
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !151
  %call93 = call i64 @List.push(i64 %impls, i64 %struct.i64), !dbg !151
  %self94 = load i64, ptr %self, align 8, !dbg !153, !tbaa !37
  %s.ptr95 = inttoptr i64 %self94 to ptr, !dbg !153
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 13, !dbg !153
  %self_type_name = load i64, ptr %field96, align 8, !dbg !153
  %saved_self_type = alloca i64, align 8, !dbg !153
  store i64 %self_type_name, ptr %saved_self_type, align 8, !dbg !153
    #dbg_declare(ptr %saved_self_type, !131, !DIExpression(), !154)
  %d97 = load i64, ptr %d, align 8, !dbg !155, !tbaa !37
  %s.ptr98 = inttoptr i64 %d97 to ptr, !dbg !155
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 2, !dbg !155
  %type_name100 = load i64, ptr %field99, align 8, !dbg !155
  %self101 = load i64, ptr %self, align 8, !dbg !155, !tbaa !37
  %s.ptr102 = inttoptr i64 %self101 to ptr, !dbg !155
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 13, !dbg !155
  store i64 %type_name100, ptr %field103, align 8, !dbg !155
  %mi2 = alloca i64, align 8, !dbg !156
  store i64 0, ptr %mi2, align 8, !dbg !156, !tbaa !37
    #dbg_declare(ptr %mi2, !132, !DIExpression(), !157)
  br label %while.cond104, !dbg !158

match.arm30:                                      ; preds = %while.end
  %payload34 = ashr i64 %trait_name, 8, !dbg !149
  %self35 = load i64, ptr %self, align 8, !dbg !150, !tbaa !37
  %s.ptr36 = inttoptr i64 %self35 to ptr, !dbg !150
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 5, !dbg !150
  %traits = load i64, ptr %field37, align 8, !dbg !150
  %call38 = call i64 @Map.get(i64 %traits, i64 %payload34), !dbg !150
  %found_trait = alloca i64, align 8, !dbg !150
  store i64 %call38, ptr %found_trait, align 8, !dbg !150
    #dbg_declare(ptr %found_trait, !129, !DIExpression(), !159)
  %match.res39 = alloca i64, align 8, !dbg !150
  store i64 0, ptr %match.res39, align 8, !dbg !150
  %tag40 = and i64 %call38, 255, !dbg !150
  %tag.val43 = call i64 @Option.Some(), !dbg !150
  %match.cmp44 = icmp eq i64 %tag40, %tag.val43, !dbg !150
  br i1 %match.cmp44, label %match.arm42, label %match.next45, !dbg !150

match.next33:                                     ; preds = %while.end
  %tag.val69 = call i64 @Option.None(), !dbg !150
  %match.cmp70 = icmp eq i64 %tag28, %tag.val69, !dbg !150
  br i1 %match.cmp70, label %match.arm68, label %match.end29, !dbg !150

match.end41:                                      ; preds = %match.arm58, %match.next45, %match.arm42
  %match.val67 = load i64, ptr %match.res39, align 8, !dbg !150
  store i64 %match.val67, ptr %match.res27, align 8, !dbg !150
  br label %match.end29, !dbg !150

match.arm42:                                      ; preds = %match.arm30
  %payload46 = ashr i64 %call38, 8, !dbg !150
  %self47 = load i64, ptr %self, align 8, !dbg !150, !tbaa !37
  %d48 = load i64, ptr %d, align 8, !dbg !150, !tbaa !37
  %s.ptr49 = inttoptr i64 %d48 to ptr, !dbg !150
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !150
  %pos51 = load i64, ptr %field50, align 8, !dbg !150
  %d52 = load i64, ptr %d, align 8, !dbg !150, !tbaa !37
  %s.ptr53 = inttoptr i64 %d52 to ptr, !dbg !150
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 2, !dbg !150
  %type_name55 = load i64, ptr %field54, align 8, !dbg !150
  %impl_method_names56 = load i64, ptr %impl_method_names, align 8, !dbg !150, !tbaa !37
  %ref = load ptr, ptr %impl_method_names, align 8, !dbg !150, !tbaa !160
  %call57 = call i64 @Checker.check_trait_conformance(i64 %self47, i64 %pos51, i64 %type_name55, i64 %payload34, ptr %ref, i64 %methods, i64 %call17), !dbg !150
  store i64 %call57, ptr %match.res39, align 8, !dbg !150
  br label %match.end41, !dbg !150

match.next45:                                     ; preds = %match.arm30
  %tag.val59 = call i64 @Option.None(), !dbg !150
  %match.cmp60 = icmp eq i64 %tag40, %tag.val59, !dbg !150
  br i1 %match.cmp60, label %match.arm58, label %match.end41, !dbg !150

match.arm58:                                      ; preds = %match.next45
  %self61 = load i64, ptr %self, align 8, !dbg !150, !tbaa !37
  %d62 = load i64, ptr %d, align 8, !dbg !150, !tbaa !37
  %s.ptr63 = inttoptr i64 %d62 to ptr, !dbg !150
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 0, !dbg !150
  %pos65 = load i64, ptr %field64, align 8, !dbg !150
  %call66 = call i64 @Checker.error(i64 %self61, i64 %pos65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !150
  store i64 %call66, ptr %match.res39, align 8, !dbg !150
  br label %match.end41, !dbg !150

match.arm68:                                      ; preds = %match.next33
  br label %match.end29, !dbg !150

while.cond104:                                    ; preds = %while.body105, %match.end29
  %mi2107 = load i64, ptr %mi2, align 8, !dbg !158, !tbaa !37
  %lt108 = icmp slt i64 %mi2107, %call17, !dbg !158
  %lt.i64109 = zext i1 %lt108 to i64, !dbg !158
  %cond110 = trunc i64 %lt.i64109 to i1, !dbg !158
  br i1 %cond110, label %while.body105, label %while.end106, !dbg !158

while.body105:                                    ; preds = %while.cond104
  %mi2111 = load i64, ptr %mi2, align 8, !dbg !162, !tbaa !37
  %idx112 = call i64 @List.__index(i64 %methods, i64 %mi2111), !dbg !162
  %method113 = alloca i64, align 8, !dbg !162
  store i64 %idx112, ptr %method113, align 8, !dbg !162
    #dbg_declare(ptr %method113, !133, !DIExpression(), !163)
  %self114 = load i64, ptr %self, align 8, !dbg !162, !tbaa !37
  %call115 = call i64 @Checker.check_fn_decl(i64 %self114, i64 %idx112), !dbg !162
  %mi2116 = load i64, ptr %mi2, align 8, !dbg !164, !tbaa !37
  %add117 = add i64 %mi2116, 1, !dbg !164
  store i64 %add117, ptr %mi2, align 8, !dbg !164, !tbaa !37
  br label %while.cond104, !dbg !164

while.end106:                                     ; preds = %while.cond104
  %self118 = load i64, ptr %self, align 8, !dbg !165, !tbaa !37
  %s.ptr119 = inttoptr i64 %self118 to ptr, !dbg !165
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 13, !dbg !165
  store i64 %self_type_name, ptr %field120, align 8, !dbg !165
  ret i64 %self_type_name, !dbg !165
}

declare i64 @Map.get(i64, i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @FnDecl.__field_get_name(i64)

define i64 @Checker.check_trait_conformance(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !166 {
entry:
  %self = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %self, align 8, !dbg !165
  %pos = alloca i64, align 8, !dbg !165
  store i64 %1, ptr %pos, align 8, !dbg !165
  %impl_type = alloca i64, align 8, !dbg !165
  store i64 %2, ptr %impl_type, align 8, !dbg !165
  %trait_name = alloca i64, align 8, !dbg !165
  store i64 %3, ptr %trait_name, align 8, !dbg !165
  %impl_names = alloca i64, align 8, !dbg !165
  store i64 %4, ptr %impl_names, align 8, !dbg !165
  %impl_methods = alloca i64, align 8, !dbg !165
  store i64 %5, ptr %impl_methods, align 8, !dbg !165
  %impl_count = alloca i64, align 8, !dbg !165
  store i64 %6, ptr %impl_count, align 8, !dbg !165
  %self1 = load i64, ptr %self, align 8, !dbg !182, !tbaa !37
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !182
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !182
  %traits = load i64, ptr %field, align 8, !dbg !182
  %trait_name2 = load i64, ptr %trait_name, align 8, !dbg !182, !tbaa !37
  %call = call i64 @Map.get(i64 %traits, i64 %trait_name2), !dbg !182
  %found_trait = alloca i64, align 8, !dbg !182
  store i64 %call, ptr %found_trait, align 8, !dbg !182
    #dbg_declare(ptr %found_trait, !168, !DIExpression(), !183)
  %match.res = alloca i64, align 8, !dbg !182
  store i64 0, ptr %match.res, align 8, !dbg !182
  %tag = and i64 %call, 255, !dbg !182
  %tag.val = call i64 @Option.Some(), !dbg !182
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !182
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !182

match.end:                                        ; preds = %match.arm50, %match.next, %while.end
  %match.val = load i64, ptr %match.res, align 8, !dbg !184
  ret i64 %match.val, !dbg !184

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !182
  %call3 = call i64 @TraitTypeInfo.__field_get_methods(i64 %payload), !dbg !185
  %req_methods = alloca i64, align 8, !dbg !185
  store i64 %call3, ptr %req_methods, align 8, !dbg !185
    #dbg_declare(ptr %req_methods, !169, !DIExpression(), !186)
  %call4 = call i64 @List.len(i64 %call3), !dbg !187
  %req_count = alloca i64, align 8, !dbg !187
  store i64 %call4, ptr %req_count, align 8, !dbg !187
    #dbg_declare(ptr %req_count, !170, !DIExpression(), !188)
  %ri = alloca i64, align 8, !dbg !189
  store i64 0, ptr %ri, align 8, !dbg !189, !tbaa !37
    #dbg_declare(ptr %ri, !171, !DIExpression(), !190)
  br label %while.cond, !dbg !191

match.next:                                       ; preds = %entry
  %tag.val51 = call i64 @Option.None(), !dbg !184
  %match.cmp52 = icmp eq i64 %tag, %tag.val51, !dbg !184
  br i1 %match.cmp52, label %match.arm50, label %match.end, !dbg !184

while.cond:                                       ; preds = %merge41, %match.arm
  %ri5 = load i64, ptr %ri, align 8, !dbg !191, !tbaa !37
  %lt = icmp slt i64 %ri5, %call4, !dbg !191
  %lt.i64 = zext i1 %lt to i64, !dbg !191
  %cond = trunc i64 %lt.i64 to i1, !dbg !191
  br i1 %cond, label %while.body, label %while.end, !dbg !191

while.body:                                       ; preds = %while.cond
  %ri6 = load i64, ptr %ri, align 8, !dbg !192, !tbaa !37
  %idx = call i64 @List.__index(i64 %call3, i64 %ri6), !dbg !192
  %req = alloca i64, align 8, !dbg !192
  store i64 %idx, ptr %req, align 8, !dbg !192
    #dbg_declare(ptr %req, !172, !DIExpression(), !193)
  %call7 = call i64 @FuncTypeInfo.__field_get_name(i64 %idx), !dbg !194
  %req_name = alloca i64, align 8, !dbg !194
  store i64 %call7, ptr %req_name, align 8, !dbg !194
    #dbg_declare(ptr %req_name, !173, !DIExpression(), !195)
  %call8 = call i64 @FuncTypeInfo.__field_get_params(i64 %idx), !dbg !196
  %req_params = alloca i64, align 8, !dbg !196
  store i64 %call8, ptr %req_params, align 8, !dbg !196
    #dbg_declare(ptr %req_params, !174, !DIExpression(), !197)
  %call9 = call i64 @List.len(i64 %call8), !dbg !198
  %req_param_count = alloca i64, align 8, !dbg !198
  store i64 %call9, ptr %req_param_count, align 8, !dbg !198
    #dbg_declare(ptr %req_param_count, !175, !DIExpression(), !199)
  %found = alloca i64, align 8, !dbg !200
  store i64 0, ptr %found, align 8, !dbg !200, !tbaa !37
    #dbg_declare(ptr %found, !176, !DIExpression(), !201)
  %ji = alloca i64, align 8, !dbg !202
  store i64 0, ptr %ji, align 8, !dbg !202, !tbaa !37
    #dbg_declare(ptr %ji, !177, !DIExpression(), !203)
  br label %while.cond10, !dbg !204

while.end:                                        ; preds = %while.cond
  br label %match.end, !dbg !184

while.cond10:                                     ; preds = %merge, %while.body
  %ji13 = load i64, ptr %ji, align 8, !dbg !204, !tbaa !37
  %impl_count14 = load i64, ptr %impl_count, align 8, !dbg !204, !tbaa !37
  %lt15 = icmp slt i64 %ji13, %impl_count14, !dbg !204
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !204
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !204
  br i1 %cond17, label %while.body11, label %while.end12, !dbg !204

while.body11:                                     ; preds = %while.cond10
  %impl_names18 = load i64, ptr %impl_names, align 8, !dbg !205, !tbaa !37
  %ji19 = load i64, ptr %ji, align 8, !dbg !205, !tbaa !37
  %tget = call i64 @__typed_list_get_8(i64 %impl_names18, i64 %ji19), !dbg !205
  %iname = alloca i64, align 8, !dbg !205
  store i64 %tget, ptr %iname, align 8, !dbg !205
    #dbg_declare(ptr %iname, !178, !DIExpression(), !206)
  %call20 = call i64 @str_eq(i64 %tget, i64 %call7), !dbg !205
  %cond21 = trunc i64 %call20 to i1, !dbg !205
  br i1 %cond21, label %then, label %else, !dbg !205

while.end12:                                      ; preds = %while.cond10
  %found37 = load i64, ptr %found, align 8, !dbg !207, !tbaa !37
  %eq = icmp eq i64 %found37, 0, !dbg !207
  %eq.i64 = zext i1 %eq to i64, !dbg !207
  %cond38 = trunc i64 %eq.i64 to i1, !dbg !207
  br i1 %cond38, label %then39, label %else40, !dbg !207

then:                                             ; preds = %while.body11
  store i64 1, ptr %found, align 8, !dbg !208, !tbaa !37
  %impl_methods22 = load i64, ptr %impl_methods, align 8, !dbg !209, !tbaa !37
  %ji23 = load i64, ptr %ji, align 8, !dbg !209, !tbaa !37
  %tget24 = call i64 @__typed_list_get_8(i64 %impl_methods22, i64 %ji23), !dbg !209
  %im = alloca i64, align 8, !dbg !209
  store i64 %tget24, ptr %im, align 8, !dbg !209
    #dbg_declare(ptr %im, !179, !DIExpression(), !210)
  %call25 = call i64 @FnDecl.__field_get_params(i64 %tget24), !dbg !211
  %im_params = alloca i64, align 8, !dbg !211
  store i64 %call25, ptr %im_params, align 8, !dbg !211
    #dbg_declare(ptr %im_params, !180, !DIExpression(), !212)
  %call26 = call i64 @List.len(i64 %call25), !dbg !213
  %im_param_count = alloca i64, align 8, !dbg !213
  store i64 %call26, ptr %im_param_count, align 8, !dbg !213
    #dbg_declare(ptr %im_param_count, !181, !DIExpression(), !214)
  %ne = icmp ne i64 %call26, %call9, !dbg !213
  %ne.i64 = zext i1 %ne to i64, !dbg !213
  %cond27 = trunc i64 %ne.i64 to i1, !dbg !213
  br i1 %cond27, label %then28, label %else29, !dbg !213

else:                                             ; preds = %while.body11
  br label %merge, !dbg !213

merge:                                            ; preds = %else, %merge30
  %ifval35 = phi i64 [ %ifval, %merge30 ], [ 0, %else ], !dbg !213
  %ji36 = load i64, ptr %ji, align 8, !dbg !207, !tbaa !37
  %add = add i64 %ji36, 1, !dbg !207
  store i64 %add, ptr %ji, align 8, !dbg !207, !tbaa !37
  br label %while.cond10, !dbg !207

then28:                                           ; preds = %then
  %self31 = load i64, ptr %self, align 8, !dbg !213, !tbaa !37
  %pos32 = load i64, ptr %pos, align 8, !dbg !213, !tbaa !37
  %trait_name33 = load i64, ptr %trait_name, align 8, !dbg !213, !tbaa !37
  %call34 = call i64 @Checker.emit_param_count_error(i64 %self31, i64 %pos32, i64 %call7, i64 %call26, i64 %trait_name33, i64 %call9), !dbg !213
  br label %merge30, !dbg !213

else29:                                           ; preds = %then
  br label %merge30, !dbg !213

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ %call34, %then28 ], [ 0, %else29 ], !dbg !213
  br label %merge, !dbg !213

then39:                                           ; preds = %while.end12
  %self42 = load i64, ptr %self, align 8, !dbg !207, !tbaa !37
  %pos43 = load i64, ptr %pos, align 8, !dbg !207, !tbaa !37
  %impl_type44 = load i64, ptr %impl_type, align 8, !dbg !207, !tbaa !37
  %trait_name45 = load i64, ptr %trait_name, align 8, !dbg !207, !tbaa !37
  %call46 = call i64 @Checker.emit_missing_method_error(i64 %self42, i64 %pos43, i64 %impl_type44, i64 %call7, i64 %trait_name45), !dbg !207
  br label %merge41, !dbg !207

else40:                                           ; preds = %while.end12
  br label %merge41, !dbg !207

merge41:                                          ; preds = %else40, %then39
  %ifval47 = phi i64 [ %call46, %then39 ], [ 0, %else40 ], !dbg !207
  %ri48 = load i64, ptr %ri, align 8, !dbg !184, !tbaa !37
  %add49 = add i64 %ri48, 1, !dbg !184
  store i64 %add49, ptr %ri, align 8, !dbg !184, !tbaa !37
  br label %while.cond, !dbg !184

match.arm50:                                      ; preds = %match.next
  %self53 = load i64, ptr %self, align 8, !dbg !184, !tbaa !37
  %pos54 = load i64, ptr %pos, align 8, !dbg !184, !tbaa !37
  %call55 = call i64 @Checker.error(i64 %self53, i64 %pos54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !184
  store i64 %call55, ptr %match.res, align 8, !dbg !184
  br label %match.end, !dbg !184
}

declare i64 @ImplDecl.__field_get_where_clauses(i64)

declare i64 @TraitTypeInfo.__field_get_methods(i64)

declare i64 @FuncTypeInfo.__field_get_name(i64)

declare i64 @FuncTypeInfo.__field_get_params(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @FnDecl.__field_get_params(i64)

define i64 @Checker.emit_param_count_error(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !215 {
entry:
  %self = alloca i64, align 8, !dbg !216
  store i64 %0, ptr %self, align 8, !dbg !216
  %pos = alloca i64, align 8, !dbg !216
  store i64 %1, ptr %pos, align 8, !dbg !216
  %method_name = alloca i64, align 8, !dbg !216
  store i64 %2, ptr %method_name, align 8, !dbg !216
  %actual = alloca i64, align 8, !dbg !216
  store i64 %3, ptr %actual, align 8, !dbg !216
  %trait_name = alloca i64, align 8, !dbg !216
  store i64 %4, ptr %trait_name, align 8, !dbg !216
  %expected = alloca i64, align 8, !dbg !216
  store i64 %5, ptr %expected, align 8, !dbg !216
  %self1 = load i64, ptr %self, align 8, !dbg !216, !tbaa !37
  %pos2 = load i64, ptr %pos, align 8, !dbg !216, !tbaa !37
  %method_name3 = load i64, ptr %method_name, align 8, !dbg !216, !tbaa !37
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %method_name3), !dbg !216
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !216
  %actual5 = load i64, ptr %actual, align 8, !dbg !216, !tbaa !37
  %istr = call i64 @__vela_i64_to_string(i64 %actual5), !dbg !216
  %concat6 = call i64 @__vela_string_concat(i64 %concat4, i64 %istr), !dbg !216
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !216
  %trait_name8 = load i64, ptr %trait_name, align 8, !dbg !216, !tbaa !37
  %concat9 = call i64 @__vela_string_concat(i64 %concat7, i64 %trait_name8), !dbg !216
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !216
  %expected11 = load i64, ptr %expected, align 8, !dbg !216, !tbaa !37
  %istr12 = call i64 @__vela_i64_to_string(i64 %expected11), !dbg !216
  %concat13 = call i64 @__vela_string_concat(i64 %concat10, i64 %istr12), !dbg !216
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat13), !dbg !216
  ret i64 %call, !dbg !216
}

define i64 @Checker.emit_missing_method_error(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !222 {
entry:
  %self = alloca i64, align 8, !dbg !216
  store i64 %0, ptr %self, align 8, !dbg !216
  %pos = alloca i64, align 8, !dbg !216
  store i64 %1, ptr %pos, align 8, !dbg !216
  %impl_type = alloca i64, align 8, !dbg !216
  store i64 %2, ptr %impl_type, align 8, !dbg !216
  %method_name = alloca i64, align 8, !dbg !216
  store i64 %3, ptr %method_name, align 8, !dbg !216
  %trait_name = alloca i64, align 8, !dbg !216
  store i64 %4, ptr %trait_name, align 8, !dbg !216
  %self1 = load i64, ptr %self, align 8, !dbg !216, !tbaa !37
  %pos2 = load i64, ptr %pos, align 8, !dbg !216, !tbaa !37
  %impl_type3 = load i64, ptr %impl_type, align 8, !dbg !216, !tbaa !37
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %impl_type3), !dbg !216
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !216
  %method_name5 = load i64, ptr %method_name, align 8, !dbg !216, !tbaa !37
  %concat6 = call i64 @__vela_string_concat(i64 %concat4, i64 %method_name5), !dbg !216
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !216
  %trait_name8 = load i64, ptr %trait_name, align 8, !dbg !216, !tbaa !37
  %concat9 = call i64 @__vela_string_concat(i64 %concat7, i64 %trait_name8), !dbg !216
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !216
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat10), !dbg !216
  ret i64 %call, !dbg !216
}

define i64 @Checker.check_test_decl(i64 %0, i64 %1) !dbg !217 {
entry:
  %self = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %self, align 8, !dbg !184
  %d = alloca i64, align 8, !dbg !184
  store i64 %1, ptr %d, align 8, !dbg !184
  %self1 = load i64, ptr %self, align 8, !dbg !223, !tbaa !37
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !223
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !223
  %ret_type = load i64, ptr %field, align 8, !dbg !223
  %saved_ret = alloca i64, align 8, !dbg !223
  store i64 %ret_type, ptr %saved_ret, align 8, !dbg !223
    #dbg_declare(ptr %saved_ret, !219, !DIExpression(), !224)
  %self2 = load i64, ptr %self, align 8, !dbg !225, !tbaa !37
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !225
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 11, !dbg !225
  %locals = load i64, ptr %field4, align 8, !dbg !225
  %saved_locals = alloca i64, align 8, !dbg !225
  store i64 %locals, ptr %saved_locals, align 8, !dbg !225
    #dbg_declare(ptr %saved_locals, !220, !DIExpression(), !226)
  %self5 = load i64, ptr %self, align 8, !dbg !227, !tbaa !37
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !227
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 12, !dbg !227
  %mutables = load i64, ptr %field7, align 8, !dbg !227
  %saved_mutables = alloca i64, align 8, !dbg !227
  store i64 %mutables, ptr %saved_mutables, align 8, !dbg !227
    #dbg_declare(ptr %saved_mutables, !221, !DIExpression(), !228)
  %call = call i64 @mk_void(), !dbg !229
  %self8 = load i64, ptr %self, align 8, !dbg !229, !tbaa !37
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !229
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 8, !dbg !229
  store i64 %call, ptr %field10, align 8, !dbg !229
  %call11 = call i64 @Map.new(), !dbg !230
  %self12 = load i64, ptr %self, align 8, !dbg !230, !tbaa !37
  %s.ptr13 = inttoptr i64 %self12 to ptr, !dbg !230
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 11, !dbg !230
  store i64 %call11, ptr %field14, align 8, !dbg !230
  %call15 = call i64 @Map.new(), !dbg !231
  %self16 = load i64, ptr %self, align 8, !dbg !231, !tbaa !37
  %s.ptr17 = inttoptr i64 %self16 to ptr, !dbg !231
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 12, !dbg !231
  store i64 %call15, ptr %field18, align 8, !dbg !231
  %self19 = load i64, ptr %self, align 8, !dbg !231, !tbaa !37
  %d20 = load i64, ptr %d, align 8, !dbg !231, !tbaa !37
  %s.ptr21 = inttoptr i64 %d20 to ptr, !dbg !231
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !231
  %body = load i64, ptr %field22, align 8, !dbg !231
  %call23 = call i64 @Checker.check_block(i64 %self19, i64 %body), !dbg !231
  %self24 = load i64, ptr %self, align 8, !dbg !231, !tbaa !37
  %d25 = load i64, ptr %d, align 8, !dbg !231, !tbaa !37
  %s.ptr26 = inttoptr i64 %d25 to ptr, !dbg !231
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !231
  %body28 = load i64, ptr %field27, align 8, !dbg !231
  %call29 = call i64 @Checker.check_init(i64 %self24, i64 %body28), !dbg !231
  %self30 = load i64, ptr %self, align 8, !dbg !232, !tbaa !37
  %s.ptr31 = inttoptr i64 %self30 to ptr, !dbg !232
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 11, !dbg !232
  store i64 %locals, ptr %field32, align 8, !dbg !232
  %self33 = load i64, ptr %self, align 8, !dbg !233, !tbaa !37
  %s.ptr34 = inttoptr i64 %self33 to ptr, !dbg !233
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 12, !dbg !233
  store i64 %mutables, ptr %field35, align 8, !dbg !233
  %self36 = load i64, ptr %self, align 8, !dbg !216, !tbaa !37
  %s.ptr37 = inttoptr i64 %self36 to ptr, !dbg !216
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 8, !dbg !216
  store i64 %ret_type, ptr %field38, align 8, !dbg !216
  ret i64 %ret_type, !dbg !216
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/decl.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.check_fn_decl", linkageName: "Checker.check_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35}
!6 = !DILocalVariable(name: "saved_locals", scope: !2, file: !1, line: 12, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "saved_mutables", scope: !2, file: !1, line: 13, type: !7)
!9 = !DILocalVariable(name: "saved_effects", scope: !2, file: !1, line: 14, type: !7)
!10 = !DILocalVariable(name: "fn_effects", scope: !2, file: !1, line: 19, type: !7)
!11 = !DILocalVariable(name: "tplist", scope: !2, file: !1, line: 27, type: !7)
!12 = !DILocalVariable(name: "tpcount", scope: !2, file: !1, line: 28, type: !7)
!13 = !DILocalVariable(name: "tpi", scope: !2, file: !1, line: 29, type: !7)
!14 = !DILocalVariable(name: "tp", scope: !2, file: !1, line: 31, type: !7)
!15 = !DILocalVariable(name: "tpname", scope: !2, file: !1, line: 32, type: !7)
!16 = !DILocalVariable(name: "plist", scope: !2, file: !1, line: 38, type: !7)
!17 = !DILocalVariable(name: "pcount", scope: !2, file: !1, line: 39, type: !7)
!18 = !DILocalVariable(name: "pi", scope: !2, file: !1, line: 40, type: !7)
!19 = !DILocalVariable(name: "p", scope: !2, file: !1, line: 42, type: !7)
!20 = !DILocalVariable(name: "pname", scope: !2, file: !1, line: 43, type: !7)
!21 = !DILocalVariable(name: "pte", scope: !2, file: !1, line: 44, type: !7)
!22 = !DILocalVariable(name: "pt", scope: !2, file: !1, line: 45, type: !7)
!23 = !DILocalVariable(name: "ret", scope: !2, file: !1, line: 50, type: !7)
!24 = !DILocalVariable(name: "fn_pos", scope: !2, file: !1, line: 59, type: !7)
!25 = !DILocalVariable(name: "wclist", scope: !2, file: !1, line: 61, type: !7)
!26 = !DILocalVariable(name: "saved_ret", scope: !2, file: !1, line: 64, type: !7)
!27 = !DILocalVariable(name: "saved_stackless", scope: !2, file: !1, line: 68, type: !7)
!28 = !DILocalVariable(name: "saved_stack_enabled", scope: !2, file: !1, line: 69, type: !7)
!29 = !DILocalVariable(name: "ann_list2", scope: !2, file: !1, line: 72, type: !7)
!30 = !DILocalVariable(name: "ann_count2", scope: !2, file: !1, line: 73, type: !7)
!31 = !DILocalVariable(name: "aj", scope: !2, file: !1, line: 74, type: !7)
!32 = !DILocalVariable(name: "a2", scope: !2, file: !1, line: 76, type: !7)
!33 = !DILocalVariable(name: "tpj", scope: !2, file: !1, line: 93, type: !7)
!34 = !DILocalVariable(name: "tp2", scope: !2, file: !1, line: 95, type: !7)
!35 = !DILocalVariable(name: "tpn", scope: !2, file: !1, line: 96, type: !7)
!36 = !DILocation(line: 12, column: 9, scope: !2)
!37 = !{!38, !38, i64 0}
!38 = !{!"vela_i64", !39, i64 0}
!39 = !{!"omnipotent_char", !40, i64 0}
!40 = !{!"Vela TBAA"}
!41 = !DILocation(line: 12, scope: !2)
!42 = !DILocation(line: 13, column: 9, scope: !2)
!43 = !DILocation(line: 13, scope: !2)
!44 = !DILocation(line: 14, column: 9, scope: !2)
!45 = !DILocation(line: 14, scope: !2)
!46 = !DILocation(line: 15, column: 21, scope: !2)
!47 = !DILocation(line: 16, column: 23, scope: !2)
!48 = !DILocation(line: 19, column: 9, scope: !2)
!49 = !DILocation(line: 19, scope: !2)
!50 = !DILocation(line: 24, column: 33, scope: !2)
!51 = !DILocation(line: 27, column: 9, scope: !2)
!52 = !DILocation(line: 27, scope: !2)
!53 = !DILocation(line: 28, column: 9, scope: !2)
!54 = !DILocation(line: 28, scope: !2)
!55 = !DILocation(line: 29, column: 9, scope: !2)
!56 = !DILocation(line: 29, scope: !2)
!57 = !DILocation(line: 30, column: 9, scope: !2)
!58 = !DILocation(line: 31, column: 13, scope: !2)
!59 = !DILocation(line: 31, scope: !2)
!60 = !DILocation(line: 32, column: 13, scope: !2)
!61 = !DILocation(line: 32, scope: !2)
!62 = !DILocation(line: 34, column: 17, scope: !2)
!63 = !DILocation(line: 38, column: 9, scope: !2)
!64 = !DILocation(line: 38, scope: !2)
!65 = !DILocation(line: 39, column: 9, scope: !2)
!66 = !DILocation(line: 39, scope: !2)
!67 = !DILocation(line: 40, column: 9, scope: !2)
!68 = !DILocation(line: 40, scope: !2)
!69 = !DILocation(line: 41, column: 9, scope: !2)
!70 = !DILocation(line: 42, column: 13, scope: !2)
!71 = !DILocation(line: 42, scope: !2)
!72 = !DILocation(line: 43, column: 13, scope: !2)
!73 = !DILocation(line: 43, scope: !2)
!74 = !DILocation(line: 44, column: 13, scope: !2)
!75 = !DILocation(line: 44, scope: !2)
!76 = !DILocation(line: 45, column: 13, scope: !2)
!77 = !DILocation(line: 45, scope: !2)
!78 = !DILocation(line: 47, column: 16, scope: !2)
!79 = !DILocation(line: 50, column: 9, scope: !2)
!80 = !DILocation(line: 50, scope: !2)
!81 = !DILocation(line: 53, column: 21, scope: !2)
!82 = !DILocation(line: 59, column: 9, scope: !2)
!83 = !DILocation(line: 59, scope: !2)
!84 = !DILocation(line: 61, column: 9, scope: !2)
!85 = !DILocation(line: 61, scope: !2)
!86 = !DILocation(line: 64, column: 9, scope: !2)
!87 = !DILocation(line: 64, scope: !2)
!88 = !DILocation(line: 65, column: 23, scope: !2)
!89 = !DILocation(line: 68, column: 9, scope: !2)
!90 = !DILocation(line: 68, scope: !2)
!91 = !DILocation(line: 69, column: 9, scope: !2)
!92 = !DILocation(line: 69, scope: !2)
!93 = !DILocation(line: 70, column: 38, scope: !2)
!94 = !DILocation(line: 71, column: 38, scope: !2)
!95 = !DILocation(line: 72, column: 9, scope: !2)
!96 = !DILocation(line: 72, scope: !2)
!97 = !DILocation(line: 73, column: 9, scope: !2)
!98 = !DILocation(line: 73, scope: !2)
!99 = !DILocation(line: 74, column: 9, scope: !2)
!100 = !DILocation(line: 74, scope: !2)
!101 = !DILocation(line: 75, column: 9, scope: !2)
!102 = !DILocation(line: 76, column: 13, scope: !2)
!103 = !DILocation(line: 76, scope: !2)
!104 = !DILocation(line: 80, column: 16, scope: !2)
!105 = !DILocation(line: 88, column: 23, scope: !2)
!106 = !DILocation(line: 89, column: 38, scope: !2)
!107 = !DILocation(line: 90, column: 38, scope: !2)
!108 = !DILocation(line: 93, column: 9, scope: !2)
!109 = !DILocation(line: 93, scope: !2)
!110 = !DILocation(line: 94, column: 9, scope: !2)
!111 = !DILocation(line: 78, column: 46, scope: !2)
!112 = !DILocation(line: 95, column: 13, scope: !2)
!113 = !DILocation(line: 95, scope: !2)
!114 = !DILocation(line: 96, column: 13, scope: !2)
!115 = !DILocation(line: 96, scope: !2)
!116 = !DILocation(line: 98, column: 17, scope: !2)
!117 = !DILocation(line: 102, column: 21, scope: !2)
!118 = !DILocation(line: 103, column: 23, scope: !2)
!119 = !DILocation(line: 104, column: 33, scope: !2)
!120 = distinct !DISubprogram(name: "Checker.check_impl_decl", linkageName: "Checker.check_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133}
!122 = !DILocalVariable(name: "found_type", scope: !120, file: !1, line: 108, type: !7)
!123 = !DILocalVariable(name: "impl_method_names", scope: !120, file: !1, line: 117, type: !7)
!124 = !DILocalVariable(name: "mlist", scope: !120, file: !1, line: 118, type: !7)
!125 = !DILocalVariable(name: "mcount", scope: !120, file: !1, line: 119, type: !7)
!126 = !DILocalVariable(name: "mi", scope: !120, file: !1, line: 120, type: !7)
!127 = !DILocalVariable(name: "method", scope: !120, file: !1, line: 122, type: !7)
!128 = !DILocalVariable(name: "mname", scope: !120, file: !1, line: 123, type: !7)
!129 = !DILocalVariable(name: "found_trait", scope: !120, file: !1, line: 130, type: !7)
!130 = !DILocalVariable(name: "wclist", scope: !120, file: !1, line: 145, type: !7)
!131 = !DILocalVariable(name: "saved_self_type", scope: !120, file: !1, line: 154, type: !7)
!132 = !DILocalVariable(name: "mi2", scope: !120, file: !1, line: 156, type: !7)
!133 = !DILocalVariable(name: "method", scope: !120, file: !1, line: 158, type: !7)
!134 = !DILocation(line: 108, column: 9, scope: !120)
!135 = !DILocation(line: 108, scope: !120)
!136 = !DILocation(line: 117, column: 9, scope: !120)
!137 = !DILocation(line: 117, scope: !120)
!138 = !DILocation(line: 118, column: 9, scope: !120)
!139 = !DILocation(line: 118, scope: !120)
!140 = !DILocation(line: 119, column: 9, scope: !120)
!141 = !DILocation(line: 119, scope: !120)
!142 = !DILocation(line: 120, column: 9, scope: !120)
!143 = !DILocation(line: 120, scope: !120)
!144 = !DILocation(line: 121, column: 9, scope: !120)
!145 = !DILocation(line: 122, column: 13, scope: !120)
!146 = !DILocation(line: 122, scope: !120)
!147 = !DILocation(line: 123, column: 13, scope: !120)
!148 = !DILocation(line: 123, scope: !120)
!149 = !DILocation(line: 125, column: 16, scope: !120)
!150 = !DILocation(line: 130, column: 17, scope: !120)
!151 = !DILocation(line: 145, column: 9, scope: !120)
!152 = !DILocation(line: 145, scope: !120)
!153 = !DILocation(line: 154, column: 9, scope: !120)
!154 = !DILocation(line: 154, scope: !120)
!155 = !DILocation(line: 155, column: 29, scope: !120)
!156 = !DILocation(line: 156, column: 9, scope: !120)
!157 = !DILocation(line: 156, scope: !120)
!158 = !DILocation(line: 157, column: 9, scope: !120)
!159 = !DILocation(line: 130, scope: !120)
!160 = !{!161, !161, i64 0}
!161 = !{!"vela_ptr", !39, i64 0}
!162 = !DILocation(line: 158, column: 13, scope: !120)
!163 = !DILocation(line: 158, scope: !120)
!164 = !DILocation(line: 160, column: 17, scope: !120)
!165 = !DILocation(line: 162, column: 29, scope: !120)
!166 = distinct !DISubprogram(name: "Checker.check_trait_conformance", linkageName: "Checker.check_trait_conformance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181}
!168 = !DILocalVariable(name: "found_trait", scope: !166, file: !1, line: 166, type: !7)
!169 = !DILocalVariable(name: "req_methods", scope: !166, file: !1, line: 170, type: !7)
!170 = !DILocalVariable(name: "req_count", scope: !166, file: !1, line: 171, type: !7)
!171 = !DILocalVariable(name: "ri", scope: !166, file: !1, line: 172, type: !7)
!172 = !DILocalVariable(name: "req", scope: !166, file: !1, line: 174, type: !7)
!173 = !DILocalVariable(name: "req_name", scope: !166, file: !1, line: 175, type: !7)
!174 = !DILocalVariable(name: "req_params", scope: !166, file: !1, line: 176, type: !7)
!175 = !DILocalVariable(name: "req_param_count", scope: !166, file: !1, line: 177, type: !7)
!176 = !DILocalVariable(name: "found", scope: !166, file: !1, line: 181, type: !7)
!177 = !DILocalVariable(name: "ji", scope: !166, file: !1, line: 182, type: !7)
!178 = !DILocalVariable(name: "iname", scope: !166, file: !1, line: 184, type: !7)
!179 = !DILocalVariable(name: "im", scope: !166, file: !1, line: 188, type: !7)
!180 = !DILocalVariable(name: "im_params", scope: !166, file: !1, line: 189, type: !7)
!181 = !DILocalVariable(name: "im_param_count", scope: !166, file: !1, line: 190, type: !7)
!182 = !DILocation(line: 166, column: 9, scope: !166)
!183 = !DILocation(line: 166, scope: !166)
!184 = !DILocation(line: 200, column: 24, scope: !166)
!185 = !DILocation(line: 170, column: 17, scope: !166)
!186 = !DILocation(line: 170, scope: !166)
!187 = !DILocation(line: 171, column: 17, scope: !166)
!188 = !DILocation(line: 171, scope: !166)
!189 = !DILocation(line: 172, column: 17, scope: !166)
!190 = !DILocation(line: 172, scope: !166)
!191 = !DILocation(line: 173, column: 17, scope: !166)
!192 = !DILocation(line: 174, column: 21, scope: !166)
!193 = !DILocation(line: 174, scope: !166)
!194 = !DILocation(line: 175, column: 21, scope: !166)
!195 = !DILocation(line: 175, scope: !166)
!196 = !DILocation(line: 176, column: 21, scope: !166)
!197 = !DILocation(line: 176, scope: !166)
!198 = !DILocation(line: 177, column: 21, scope: !166)
!199 = !DILocation(line: 177, scope: !166)
!200 = !DILocation(line: 181, column: 21, scope: !166)
!201 = !DILocation(line: 181, scope: !166)
!202 = !DILocation(line: 182, column: 21, scope: !166)
!203 = !DILocation(line: 182, scope: !166)
!204 = !DILocation(line: 183, column: 21, scope: !166)
!205 = !DILocation(line: 184, column: 25, scope: !166)
!206 = !DILocation(line: 184, scope: !166)
!207 = !DILocation(line: 195, column: 28, scope: !166)
!208 = !DILocation(line: 186, column: 35, scope: !166)
!209 = !DILocation(line: 188, column: 29, scope: !166)
!210 = !DILocation(line: 188, scope: !166)
!211 = !DILocation(line: 189, column: 29, scope: !166)
!212 = !DILocation(line: 189, scope: !166)
!213 = !DILocation(line: 190, column: 29, scope: !166)
!214 = !DILocation(line: 190, scope: !166)
!215 = distinct !DISubprogram(name: "Checker.emit_param_count_error", linkageName: "Checker.emit_param_count_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!216 = !DILocation(line: 223, column: 23, scope: !217)
!217 = distinct !DISubprogram(name: "Checker.check_test_decl", linkageName: "Checker.check_test_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !218)
!218 = !{!219, !220, !221}
!219 = !DILocalVariable(name: "saved_ret", scope: !217, file: !1, line: 210, type: !7)
!220 = !DILocalVariable(name: "saved_locals", scope: !217, file: !1, line: 211, type: !7)
!221 = !DILocalVariable(name: "saved_mutables", scope: !217, file: !1, line: 212, type: !7)
!222 = distinct !DISubprogram(name: "Checker.emit_missing_method_error", linkageName: "Checker.emit_missing_method_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!223 = !DILocation(line: 210, column: 9, scope: !217)
!224 = !DILocation(line: 210, scope: !217)
!225 = !DILocation(line: 211, column: 9, scope: !217)
!226 = !DILocation(line: 211, scope: !217)
!227 = !DILocation(line: 212, column: 9, scope: !217)
!228 = !DILocation(line: 212, scope: !217)
!229 = !DILocation(line: 213, column: 23, scope: !217)
!230 = !DILocation(line: 214, column: 21, scope: !217)
!231 = !DILocation(line: 215, column: 23, scope: !217)
!232 = !DILocation(line: 221, column: 21, scope: !217)
!233 = !DILocation(line: 222, column: 23, scope: !217)
