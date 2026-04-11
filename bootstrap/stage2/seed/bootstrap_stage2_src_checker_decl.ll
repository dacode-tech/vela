; ModuleID = 'bootstrap/stage2/src/checker/decl.vl'
source_filename = "bootstrap/stage2/src/checker/decl.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unknown type in impl\00" }>
@.vstr.1 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"unknown trait in impl\00" }>
@.vstr.2 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"unknown trait in impl\00" }>
@.vstr.3 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"impl for '\00" }>
@.vstr.4 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"' missing method '\00" }>
@.vstr.5 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"' required by trait '\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"method '\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"' has \00" }>
@.vstr.9 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c" params but trait '\00" }>
@.vstr.10 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"' requires \00" }>

define void @Checker.check_fn_decl(ptr %0, ptr %1) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %d = alloca ptr, align 8
  store ptr %1, ptr %d, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !30
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !30
  %fget = call i64 @Checker.__field_get_locals(ptr %xm.ptr), !dbg !30
  %saved_locals = alloca i64, align 8, !dbg !30
  store i64 %fget, ptr %saved_locals, align 8, !dbg !30
    #dbg_declare(ptr %saved_locals, !6, !DIExpression(), !31)
  %self2 = load i64, ptr %self, align 8, !dbg !32
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !32
  %fget4 = call i64 @Checker.__field_get_mutables(ptr %xm.ptr3), !dbg !32
  %saved_mutables = alloca i64, align 8, !dbg !32
  store i64 %fget4, ptr %saved_mutables, align 8, !dbg !32
    #dbg_declare(ptr %saved_mutables, !8, !DIExpression(), !33)
  %self5 = load i64, ptr %self, align 8, !dbg !34
  %xm.ptr6 = inttoptr i64 %self5 to ptr, !dbg !34
  %fget7 = call i64 @Checker.__field_get_current_fn_effects(ptr %xm.ptr6), !dbg !34
  %saved_effects = alloca i64, align 8, !dbg !34
  store i64 %fget7, ptr %saved_effects, align 8, !dbg !34
    #dbg_declare(ptr %saved_effects, !9, !DIExpression(), !35)
  %call = call i64 @Map.new(), !dbg !36
  %self8 = load i64, ptr %self, align 8, !dbg !36
  %fset = call i64 @Checker.__field_set_locals(i64 %self8, i64 %call), !dbg !36
  %call9 = call i64 @Map.new(), !dbg !37
  %self10 = load i64, ptr %self, align 8, !dbg !37
  %fset11 = call i64 @Checker.__field_set_mutables(i64 %self10, i64 %call9), !dbg !37
  %fn_effects = alloca i64, align 8, !dbg !38
  %call12 = call i64 @List.new(), !dbg !38
  store i64 %call12, ptr %fn_effects, align 8, !dbg !38
    #dbg_declare(ptr %fn_effects, !10, !DIExpression(), !39)
  %d13 = load i64, ptr %d, align 8, !dbg !38
  %xm.ptr14 = inttoptr i64 %d13 to ptr, !dbg !38
  %fget15 = call i64 @FnDecl.__field_get_effect(ptr %xm.ptr14), !dbg !38
  %match.res = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res, align 8, !dbg !38
  %tag = and i64 %fget15, 255, !dbg !38
  %tag.val = call i64 @Option.Some(), !dbg !38
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !38
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !38

match.end:                                        ; preds = %match.arm18, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !38
  %fn_effects21 = load i64, ptr %fn_effects, align 8, !dbg !40
  %self22 = load i64, ptr %self, align 8, !dbg !40
  %fset23 = call i64 @Checker.__field_set_current_fn_effects(i64 %self22, i64 %fn_effects21), !dbg !40
  %d24 = load i64, ptr %d, align 8, !dbg !41
  %call25 = call i64 @FnDecl.__field_get_type_params(i64 %d24), !dbg !41
  %tplist = alloca i64, align 8, !dbg !41
  store i64 %call25, ptr %tplist, align 8, !dbg !41
    #dbg_declare(ptr %tplist, !11, !DIExpression(), !42)
  %call26 = call i64 @List.len(i64 %call25), !dbg !43
  %tpcount = alloca i64, align 8, !dbg !43
  store i64 %call26, ptr %tpcount, align 8, !dbg !43
    #dbg_declare(ptr %tpcount, !12, !DIExpression(), !44)
  %tpi = alloca i64, align 8, !dbg !45
  store i64 0, ptr %tpi, align 8, !dbg !45
    #dbg_declare(ptr %tpi, !13, !DIExpression(), !46)
  br label %while.cond, !dbg !47

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget15, 8, !dbg !38
  %fn_effects16 = load i64, ptr %fn_effects, align 8, !dbg !38
  %call17 = call i64 @List.push(i64 %fn_effects16, i64 %payload), !dbg !38
  store i64 %call17, ptr %match.res, align 8, !dbg !38
  br label %match.end, !dbg !38

match.next:                                       ; preds = %entry
  %tag.val19 = call i64 @Option.None(), !dbg !38
  %match.cmp20 = icmp eq i64 %tag, %tag.val19, !dbg !38
  br i1 %match.cmp20, label %match.arm18, label %match.end, !dbg !38

match.arm18:                                      ; preds = %match.next
  br label %match.end, !dbg !38

while.cond:                                       ; preds = %while.body, %match.end
  %tpi27 = load i64, ptr %tpi, align 8, !dbg !47
  %lt = icmp slt i64 %tpi27, %call26, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond, label %while.body, label %while.end, !dbg !47

while.body:                                       ; preds = %while.cond
  %tpi28 = load i64, ptr %tpi, align 8, !dbg !48
  %idx = call i64 @List.__index(i64 %call25, i64 %tpi28), !dbg !48
  %tp = alloca i64, align 8, !dbg !48
  store i64 %idx, ptr %tp, align 8, !dbg !48
    #dbg_declare(ptr %tp, !14, !DIExpression(), !49)
  %call29 = call i64 @TypeParam.__field_get_name(i64 %idx), !dbg !50
  %tpname = alloca i64, align 8, !dbg !50
  store i64 %call29, ptr %tpname, align 8, !dbg !50
    #dbg_declare(ptr %tpname, !15, !DIExpression(), !51)
  %self30 = load i64, ptr %self, align 8, !dbg !50
  %xm.ptr31 = inttoptr i64 %self30 to ptr, !dbg !50
  %fget32 = call i64 @Checker.__field_get_types(ptr %xm.ptr31), !dbg !50
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !50
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !50
  store i64 %call29, ptr %field, align 8, !dbg !50
  %call33 = call i64 @List.new(), !dbg !50
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !50
  store i64 %call33, ptr %field34, align 8, !dbg !50
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !50
  %enum.ptr = call ptr @Type.TypeParam(i64 %struct.i64), !dbg !50
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !50
  %call35 = call i64 @Map.set(i64 %fget32, i64 %call29, i64 %enum.i64), !dbg !50
  %tpi36 = load i64, ptr %tpi, align 8, !dbg !52
  %add = add i64 %tpi36, 1, !dbg !52
  store i64 %add, ptr %tpi, align 8, !dbg !52
  br label %while.cond, !dbg !52

while.end:                                        ; preds = %while.cond
  %d37 = load i64, ptr %d, align 8, !dbg !53
  %xm.ptr38 = inttoptr i64 %d37 to ptr, !dbg !53
  %fget39 = call i64 @FnDecl.__field_get_params(ptr %xm.ptr38), !dbg !53
  %plist = alloca i64, align 8, !dbg !53
  store i64 %fget39, ptr %plist, align 8, !dbg !53
    #dbg_declare(ptr %plist, !16, !DIExpression(), !54)
  %call40 = call i64 @List.len(i64 %fget39), !dbg !55
  %pcount = alloca i64, align 8, !dbg !55
  store i64 %call40, ptr %pcount, align 8, !dbg !55
    #dbg_declare(ptr %pcount, !17, !DIExpression(), !56)
  %pi = alloca i64, align 8, !dbg !57
  store i64 0, ptr %pi, align 8, !dbg !57
    #dbg_declare(ptr %pi, !18, !DIExpression(), !58)
  br label %while.cond41, !dbg !59

while.cond41:                                     ; preds = %while.body42, %while.end
  %pi44 = load i64, ptr %pi, align 8, !dbg !59
  %lt45 = icmp slt i64 %pi44, %call40, !dbg !59
  %lt.i6446 = zext i1 %lt45 to i64, !dbg !59
  %cond47 = trunc i64 %lt.i6446 to i1, !dbg !59
  br i1 %cond47, label %while.body42, label %while.end43, !dbg !59

while.body42:                                     ; preds = %while.cond41
  %pi48 = load i64, ptr %pi, align 8, !dbg !60
  %idx49 = call i64 @List.__index(i64 %fget39, i64 %pi48), !dbg !60
  %p = alloca i64, align 8, !dbg !60
  store i64 %idx49, ptr %p, align 8, !dbg !60
    #dbg_declare(ptr %p, !19, !DIExpression(), !61)
  %call50 = call i64 @Param.__field_get_name(i64 %idx49), !dbg !62
  %pname = alloca i64, align 8, !dbg !62
  store i64 %call50, ptr %pname, align 8, !dbg !62
    #dbg_declare(ptr %pname, !20, !DIExpression(), !63)
  %call51 = call i64 @Param.__field_get_type_expr(i64 %idx49), !dbg !64
  %pte = alloca i64, align 8, !dbg !64
  store i64 %call51, ptr %pte, align 8, !dbg !64
    #dbg_declare(ptr %pte, !21, !DIExpression(), !65)
  %self52 = load i64, ptr %self, align 8, !dbg !66
  %call53 = call i64 @Checker.resolve_type(i64 %self52, i64 %call51), !dbg !66
  %pt = alloca i64, align 8, !dbg !66
  store i64 %call53, ptr %pt, align 8, !dbg !66
    #dbg_declare(ptr %pt, !22, !DIExpression(), !67)
  %self54 = load i64, ptr %self, align 8, !dbg !66
  %xm.ptr55 = inttoptr i64 %self54 to ptr, !dbg !66
  %fget56 = call i64 @Checker.__field_get_locals(ptr %xm.ptr55), !dbg !66
  %call57 = call i64 @Map.set(i64 %fget56, i64 %call50, i64 %call53), !dbg !66
  %pi58 = load i64, ptr %pi, align 8, !dbg !68
  %add59 = add i64 %pi58, 1, !dbg !68
  store i64 %add59, ptr %pi, align 8, !dbg !68
  br label %while.cond41, !dbg !68

while.end43:                                      ; preds = %while.cond41
  %ret = alloca i64, align 8, !dbg !69
  %call60 = call i64 @mk_void(), !dbg !69
  store i64 %call60, ptr %ret, align 8, !dbg !69
    #dbg_declare(ptr %ret, !23, !DIExpression(), !70)
  %d61 = load i64, ptr %d, align 8, !dbg !69
  %xm.ptr62 = inttoptr i64 %d61 to ptr, !dbg !69
  %fget63 = call i64 @FnDecl.__field_get_ret_type(ptr %xm.ptr62), !dbg !69
  %match.res64 = alloca i64, align 8, !dbg !69
  store i64 0, ptr %match.res64, align 8, !dbg !69
  %tag65 = and i64 %fget63, 255, !dbg !69
  %tag.val68 = call i64 @Option.Some(), !dbg !69
  %match.cmp69 = icmp eq i64 %tag65, %tag.val68, !dbg !69
  br i1 %match.cmp69, label %match.arm67, label %match.next70, !dbg !69

match.end66:                                      ; preds = %match.arm74, %match.next70, %match.arm67
  %match.val77 = load i64, ptr %match.res64, align 8, !dbg !71
  %d78 = load i64, ptr %d, align 8, !dbg !72
  %call79 = call i64 @FnDecl.__field_get_pos(i64 %d78), !dbg !72
  %fn_pos = alloca i64, align 8, !dbg !72
  store i64 %call79, ptr %fn_pos, align 8, !dbg !72
    #dbg_declare(ptr %fn_pos, !24, !DIExpression(), !73)
  %self80 = load i64, ptr %self, align 8, !dbg !72
  %call81 = call i64 @Checker.check_type_param_bounds(i64 %self80, i64 %call25, i64 %call79), !dbg !72
  %d82 = load i64, ptr %d, align 8, !dbg !74
  %call83 = call i64 @FnDecl.__field_get_where_clauses(i64 %d82), !dbg !74
  %wclist = alloca i64, align 8, !dbg !74
  store i64 %call83, ptr %wclist, align 8, !dbg !74
    #dbg_declare(ptr %wclist, !25, !DIExpression(), !75)
  %self84 = load i64, ptr %self, align 8, !dbg !74
  %call85 = call i64 @Checker.check_where_clauses(i64 %self84, i64 %call83, i64 %call79), !dbg !74
  %self86 = load i64, ptr %self, align 8, !dbg !76
  %xm.ptr87 = inttoptr i64 %self86 to ptr, !dbg !76
  %fget88 = call i64 @Checker.__field_get_ret_type(ptr %xm.ptr87), !dbg !76
  %saved_ret = alloca i64, align 8, !dbg !76
  store i64 %fget88, ptr %saved_ret, align 8, !dbg !76
    #dbg_declare(ptr %saved_ret, !26, !DIExpression(), !77)
  %ret89 = load i64, ptr %ret, align 8, !dbg !78
  %self90 = load i64, ptr %self, align 8, !dbg !78
  %fset91 = call i64 @Checker.__field_set_ret_type(i64 %self90, i64 %ret89), !dbg !78
  %self92 = load i64, ptr %self, align 8, !dbg !78
  %d93 = load i64, ptr %d, align 8, !dbg !78
  %xm.ptr94 = inttoptr i64 %d93 to ptr, !dbg !78
  %fget95 = call i64 @FnDecl.__field_get_body_block(ptr %xm.ptr94), !dbg !78
  %call96 = call i64 @Checker.check_block(i64 %self92, i64 %fget95), !dbg !78
  %self97 = load i64, ptr %self, align 8, !dbg !78
  %d98 = load i64, ptr %d, align 8, !dbg !78
  %xm.ptr99 = inttoptr i64 %d98 to ptr, !dbg !78
  %fget100 = call i64 @FnDecl.__field_get_body_block(ptr %xm.ptr99), !dbg !78
  %call101 = call i64 @Checker.check_init(i64 %self97, i64 %fget100), !dbg !78
  %self102 = load i64, ptr %self, align 8, !dbg !79
  %fset103 = call i64 @Checker.__field_set_ret_type(i64 %self102, i64 %fget88), !dbg !79
  %tpj = alloca i64, align 8, !dbg !80
  store i64 0, ptr %tpj, align 8, !dbg !80
    #dbg_declare(ptr %tpj, !27, !DIExpression(), !81)
  br label %while.cond104, !dbg !82

match.arm67:                                      ; preds = %while.end43
  %payload71 = ashr i64 %fget63, 8, !dbg !69
  %self72 = load i64, ptr %self, align 8, !dbg !71
  %call73 = call i64 @Checker.resolve_type(i64 %self72, i64 %payload71), !dbg !71
  store i64 %call73, ptr %ret, align 8, !dbg !71
  store i64 %call73, ptr %match.res64, align 8, !dbg !71
  br label %match.end66, !dbg !71

match.next70:                                     ; preds = %while.end43
  %tag.val75 = call i64 @Option.None(), !dbg !71
  %match.cmp76 = icmp eq i64 %tag65, %tag.val75, !dbg !71
  br i1 %match.cmp76, label %match.arm74, label %match.end66, !dbg !71

match.arm74:                                      ; preds = %match.next70
  br label %match.end66, !dbg !71

while.cond104:                                    ; preds = %while.body105, %match.end66
  %tpj107 = load i64, ptr %tpj, align 8, !dbg !82
  %lt108 = icmp slt i64 %tpj107, %call26, !dbg !82
  %lt.i64109 = zext i1 %lt108 to i64, !dbg !82
  %cond110 = trunc i64 %lt.i64109 to i1, !dbg !82
  br i1 %cond110, label %while.body105, label %while.end106, !dbg !82

while.body105:                                    ; preds = %while.cond104
  %tpj111 = load i64, ptr %tpj, align 8, !dbg !83
  %idx112 = call i64 @List.__index(i64 %call25, i64 %tpj111), !dbg !83
  %tp2 = alloca i64, align 8, !dbg !83
  store i64 %idx112, ptr %tp2, align 8, !dbg !83
    #dbg_declare(ptr %tp2, !28, !DIExpression(), !84)
  %call113 = call i64 @TypeParam.__field_get_name(i64 %idx112), !dbg !85
  %tpn = alloca i64, align 8, !dbg !85
  store i64 %call113, ptr %tpn, align 8, !dbg !85
    #dbg_declare(ptr %tpn, !29, !DIExpression(), !86)
  %self114 = load i64, ptr %self, align 8, !dbg !85
  %xm.ptr115 = inttoptr i64 %self114 to ptr, !dbg !85
  %fget116 = call i64 @Checker.__field_get_types(ptr %xm.ptr115), !dbg !85
  %call117 = call i64 @Map.remove(i64 %fget116, i64 %call113), !dbg !85
  %tpj118 = load i64, ptr %tpj, align 8, !dbg !87
  %add119 = add i64 %tpj118, 1, !dbg !87
  store i64 %add119, ptr %tpj, align 8, !dbg !87
  br label %while.cond104, !dbg !87

while.end106:                                     ; preds = %while.cond104
  %self120 = load i64, ptr %self, align 8, !dbg !88
  %fset121 = call i64 @Checker.__field_set_locals(i64 %self120, i64 %fget), !dbg !88
  %self122 = load i64, ptr %self, align 8, !dbg !89
  %fset123 = call i64 @Checker.__field_set_mutables(i64 %self122, i64 %fget4), !dbg !89
  %self124 = load i64, ptr %self, align 8, !dbg !90
  %fset125 = call i64 @Checker.__field_set_current_fn_effects(i64 %self124, i64 %fget7), !dbg !90
  ret void, !dbg !90
}

declare i64 @Checker.__field_get_locals(i64)

declare i64 @Checker.__field_get_mutables(i64)

declare i64 @Checker.__field_get_current_fn_effects(i64)

declare i64 @Map.new()

declare i64 @Checker.__field_set_locals(i64, i64)

declare i64 @Checker.__field_set_mutables(i64, i64)

declare i64 @List.new()

declare i64 @FnDecl.__field_get_effect(i64)

declare i64 @Option.Some()

declare i64 @List.push(i64, i64)

declare i64 @Option.None()

declare i64 @Checker.__field_set_current_fn_effects(i64, i64)

declare i64 @FnDecl.__field_get_type_params(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @TypeParam.__field_get_name(i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @Checker.__field_get_types(i64)

declare i64 @Type.TypeParam(i64)

declare noalias ptr @malloc(i32)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @Checker.resolve_type(i64, i64)

declare i64 @mk_void()

declare i64 @FnDecl.__field_get_ret_type(i64)

declare i64 @FnDecl.__field_get_pos(i64)

declare i64 @Checker.check_type_param_bounds(i64, i64, i64)

declare i64 @FnDecl.__field_get_where_clauses(i64)

declare i64 @Checker.check_where_clauses(i64, i64, i64)

declare i64 @Checker.__field_get_ret_type(i64)

declare i64 @Checker.__field_set_ret_type(i64, i64)

declare i64 @Checker.check_block(i64, i64)

declare i64 @FnDecl.__field_get_body_block(i64)

declare i64 @Checker.check_init(i64, i64)

declare i64 @Map.remove(i64, i64)

define void @Checker.check_impl_decl(ptr %0, ptr %1) !dbg !91 {
entry:
  %self = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %self, align 8, !dbg !90
  %d = alloca ptr, align 8, !dbg !90
  store ptr %1, ptr %d, align 8, !dbg !90
  %self1 = load i64, ptr %self, align 8, !dbg !105
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !105
  %fget = call i64 @Checker.__field_get_types(ptr %xm.ptr), !dbg !105
  %d2 = load i64, ptr %d, align 8, !dbg !105
  %xm.ptr3 = inttoptr i64 %d2 to ptr, !dbg !105
  %fget4 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr3), !dbg !105
  %call = call i64 @Map.get(i64 %fget, i64 %fget4), !dbg !105
  %found_type = alloca i64, align 8, !dbg !105
  store i64 %call, ptr %found_type, align 8, !dbg !105
    #dbg_declare(ptr %found_type, !93, !DIExpression(), !106)
  %match.res = alloca i64, align 8, !dbg !105
  store i64 0, ptr %match.res, align 8, !dbg !105
  %tag = and i64 %call, 255, !dbg !105
  %tag.val = call i64 @Option.Some(), !dbg !105
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !105
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !105

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !105
  %impl_method_names = alloca i64, align 8, !dbg !107
  %call13 = call i64 @List.new(), !dbg !107
  store i64 %call13, ptr %impl_method_names, align 8, !dbg !107
    #dbg_declare(ptr %impl_method_names, !94, !DIExpression(), !108)
  %d14 = load i64, ptr %d, align 8, !dbg !109
  %xm.ptr15 = inttoptr i64 %d14 to ptr, !dbg !109
  %fget16 = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr15), !dbg !109
  %mlist = alloca i64, align 8, !dbg !109
  store i64 %fget16, ptr %mlist, align 8, !dbg !109
    #dbg_declare(ptr %mlist, !95, !DIExpression(), !110)
  %call17 = call i64 @List.len(i64 %fget16), !dbg !111
  %mcount = alloca i64, align 8, !dbg !111
  store i64 %call17, ptr %mcount, align 8, !dbg !111
    #dbg_declare(ptr %mcount, !96, !DIExpression(), !112)
  %mi = alloca i64, align 8, !dbg !113
  store i64 0, ptr %mi, align 8, !dbg !113
    #dbg_declare(ptr %mi, !97, !DIExpression(), !114)
  br label %while.cond, !dbg !115

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !105
  br label %match.end, !dbg !105

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !105
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !105
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !105

match.arm5:                                       ; preds = %match.next
  %self8 = load i64, ptr %self, align 8, !dbg !105
  %d9 = load i64, ptr %d, align 8, !dbg !105
  %xm.ptr10 = inttoptr i64 %d9 to ptr, !dbg !105
  %fget11 = call i64 @ImplDecl.__field_get_pos(ptr %xm.ptr10), !dbg !105
  %call12 = call i64 @Checker.error(i64 %self8, i64 %fget11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !105
  store i64 %call12, ptr %match.res, align 8, !dbg !105
  br label %match.end, !dbg !105

while.cond:                                       ; preds = %while.body, %match.end
  %mi18 = load i64, ptr %mi, align 8, !dbg !115
  %lt = icmp slt i64 %mi18, %call17, !dbg !115
  %lt.i64 = zext i1 %lt to i64, !dbg !115
  %cond = trunc i64 %lt.i64 to i1, !dbg !115
  br i1 %cond, label %while.body, label %while.end, !dbg !115

while.body:                                       ; preds = %while.cond
  %mi19 = load i64, ptr %mi, align 8, !dbg !116
  %idx = call i64 @List.__index(i64 %fget16, i64 %mi19), !dbg !116
  %method = alloca i64, align 8, !dbg !116
  store i64 %idx, ptr %method, align 8, !dbg !116
    #dbg_declare(ptr %method, !98, !DIExpression(), !117)
  %call20 = call i64 @FnDecl.__field_get_name(i64 %idx), !dbg !118
  %mname = alloca i64, align 8, !dbg !118
  store i64 %call20, ptr %mname, align 8, !dbg !118
    #dbg_declare(ptr %mname, !99, !DIExpression(), !119)
  %impl_method_names21 = load i64, ptr %impl_method_names, align 8, !dbg !118
  %call22 = call i64 @List.push(i64 %impl_method_names21, i64 %call20), !dbg !118
  %mi23 = load i64, ptr %mi, align 8, !dbg !120
  %add = add i64 %mi23, 1, !dbg !120
  store i64 %add, ptr %mi, align 8, !dbg !120
  br label %while.cond, !dbg !120

while.end:                                        ; preds = %while.cond
  %d24 = load i64, ptr %d, align 8, !dbg !120
  %xm.ptr25 = inttoptr i64 %d24 to ptr, !dbg !120
  %fget26 = call i64 @ImplDecl.__field_get_trait_name(ptr %xm.ptr25), !dbg !120
  %match.res27 = alloca i64, align 8, !dbg !120
  store i64 0, ptr %match.res27, align 8, !dbg !120
  %tag28 = and i64 %fget26, 255, !dbg !120
  %tag.val31 = call i64 @Option.Some(), !dbg !120
  %match.cmp32 = icmp eq i64 %tag28, %tag.val31, !dbg !120
  br i1 %match.cmp32, label %match.arm30, label %match.next33, !dbg !120

match.end29:                                      ; preds = %match.arm69, %match.next33, %match.end41
  %match.val72 = load i64, ptr %match.res27, align 8, !dbg !121
  %d73 = load i64, ptr %d, align 8, !dbg !122
  %call74 = call i64 @ImplDecl.__field_get_where_clauses(i64 %d73), !dbg !122
  %wclist = alloca i64, align 8, !dbg !122
  store i64 %call74, ptr %wclist, align 8, !dbg !122
    #dbg_declare(ptr %wclist, !101, !DIExpression(), !123)
  %self75 = load i64, ptr %self, align 8, !dbg !122
  %d76 = load i64, ptr %d, align 8, !dbg !122
  %xm.ptr77 = inttoptr i64 %d76 to ptr, !dbg !122
  %fget78 = call i64 @ImplDecl.__field_get_pos(ptr %xm.ptr77), !dbg !122
  %call79 = call i64 @Checker.check_where_clauses(i64 %self75, i64 %call74, i64 %fget78), !dbg !122
  %self80 = load i64, ptr %self, align 8, !dbg !122
  %xm.ptr81 = inttoptr i64 %self80 to ptr, !dbg !122
  %fget82 = call i64 @Checker.__field_get_impls(ptr %xm.ptr81), !dbg !122
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !122
  %d83 = load i64, ptr %d, align 8, !dbg !122
  %xm.ptr84 = inttoptr i64 %d83 to ptr, !dbg !122
  %fget85 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr84), !dbg !122
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !122
  store i64 %fget85, ptr %field, align 8, !dbg !122
  %d86 = load i64, ptr %d, align 8, !dbg !122
  %xm.ptr87 = inttoptr i64 %d86 to ptr, !dbg !122
  %fget88 = call i64 @ImplDecl.__field_get_trait_name(ptr %xm.ptr87), !dbg !122
  %field89 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !122
  store i64 %fget88, ptr %field89, align 8, !dbg !122
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !122
  %call90 = call i64 @List.push(i64 %fget82, i64 %struct.i64), !dbg !122
  %self91 = load i64, ptr %self, align 8, !dbg !124
  %xm.ptr92 = inttoptr i64 %self91 to ptr, !dbg !124
  %fget93 = call i64 @Checker.__field_get_self_type_name(ptr %xm.ptr92), !dbg !124
  %saved_self_type = alloca i64, align 8, !dbg !124
  store i64 %fget93, ptr %saved_self_type, align 8, !dbg !124
    #dbg_declare(ptr %saved_self_type, !102, !DIExpression(), !125)
  %d94 = load i64, ptr %d, align 8, !dbg !126
  %xm.ptr95 = inttoptr i64 %d94 to ptr, !dbg !126
  %fget96 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr95), !dbg !126
  %self97 = load i64, ptr %self, align 8, !dbg !126
  %fset = call i64 @Checker.__field_set_self_type_name(i64 %self97, i64 %fget96), !dbg !126
  %mi2 = alloca i64, align 8, !dbg !127
  store i64 0, ptr %mi2, align 8, !dbg !127
    #dbg_declare(ptr %mi2, !103, !DIExpression(), !128)
  br label %while.cond98, !dbg !129

match.arm30:                                      ; preds = %while.end
  %payload34 = ashr i64 %fget26, 8, !dbg !120
  %self35 = load i64, ptr %self, align 8, !dbg !121
  %xm.ptr36 = inttoptr i64 %self35 to ptr, !dbg !121
  %fget37 = call i64 @Checker.__field_get_traits(ptr %xm.ptr36), !dbg !121
  %call38 = call i64 @Map.get(i64 %fget37, i64 %payload34), !dbg !121
  %found_trait = alloca i64, align 8, !dbg !121
  store i64 %call38, ptr %found_trait, align 8, !dbg !121
    #dbg_declare(ptr %found_trait, !100, !DIExpression(), !130)
  %match.res39 = alloca i64, align 8, !dbg !121
  store i64 0, ptr %match.res39, align 8, !dbg !121
  %tag40 = and i64 %call38, 255, !dbg !121
  %tag.val43 = call i64 @Option.Some(), !dbg !121
  %match.cmp44 = icmp eq i64 %tag40, %tag.val43, !dbg !121
  br i1 %match.cmp44, label %match.arm42, label %match.next45, !dbg !121

match.next33:                                     ; preds = %while.end
  %tag.val70 = call i64 @Option.None(), !dbg !121
  %match.cmp71 = icmp eq i64 %tag28, %tag.val70, !dbg !121
  br i1 %match.cmp71, label %match.arm69, label %match.end29, !dbg !121

match.end41:                                      ; preds = %match.arm60, %match.next45, %match.arm42
  %match.val68 = load i64, ptr %match.res39, align 8, !dbg !121
  store i64 %match.val68, ptr %match.res27, align 8, !dbg !121
  br label %match.end29, !dbg !121

match.arm42:                                      ; preds = %match.arm30
  %payload46 = ashr i64 %call38, 8, !dbg !121
  %self47 = load i64, ptr %self, align 8, !dbg !121
  %d48 = load i64, ptr %d, align 8, !dbg !121
  %xm.ptr49 = inttoptr i64 %d48 to ptr, !dbg !121
  %fget50 = call i64 @ImplDecl.__field_get_pos(ptr %xm.ptr49), !dbg !121
  %d51 = load i64, ptr %d, align 8, !dbg !121
  %xm.ptr52 = inttoptr i64 %d51 to ptr, !dbg !121
  %fget53 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr52), !dbg !121
  %impl_method_names54 = load i64, ptr %impl_method_names, align 8, !dbg !121
  %a.ptr = inttoptr i64 %self47 to ptr, !dbg !121
  %a.ptr55 = inttoptr i64 %fget50 to ptr, !dbg !121
  %a.ptr56 = inttoptr i64 %fget53 to ptr, !dbg !121
  %a.ptr57 = inttoptr i64 %payload34 to ptr, !dbg !121
  %a.ptr58 = inttoptr i64 %impl_method_names54 to ptr, !dbg !121
  %a.ptr59 = inttoptr i64 %fget16 to ptr, !dbg !121
  call void @Checker.check_trait_conformance(ptr %a.ptr, ptr %a.ptr55, ptr %a.ptr56, ptr %a.ptr57, ptr %a.ptr58, ptr %a.ptr59, i64 %call17), !dbg !121
  store i64 0, ptr %match.res39, align 8, !dbg !121
  br label %match.end41, !dbg !121

match.next45:                                     ; preds = %match.arm30
  %tag.val61 = call i64 @Option.None(), !dbg !121
  %match.cmp62 = icmp eq i64 %tag40, %tag.val61, !dbg !121
  br i1 %match.cmp62, label %match.arm60, label %match.end41, !dbg !121

match.arm60:                                      ; preds = %match.next45
  %self63 = load i64, ptr %self, align 8, !dbg !121
  %d64 = load i64, ptr %d, align 8, !dbg !121
  %xm.ptr65 = inttoptr i64 %d64 to ptr, !dbg !121
  %fget66 = call i64 @ImplDecl.__field_get_pos(ptr %xm.ptr65), !dbg !121
  %call67 = call i64 @Checker.error(i64 %self63, i64 %fget66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !121
  store i64 %call67, ptr %match.res39, align 8, !dbg !121
  br label %match.end41, !dbg !121

match.arm69:                                      ; preds = %match.next33
  br label %match.end29, !dbg !121

while.cond98:                                     ; preds = %while.body99, %match.end29
  %mi2101 = load i64, ptr %mi2, align 8, !dbg !129
  %lt102 = icmp slt i64 %mi2101, %call17, !dbg !129
  %lt.i64103 = zext i1 %lt102 to i64, !dbg !129
  %cond104 = trunc i64 %lt.i64103 to i1, !dbg !129
  br i1 %cond104, label %while.body99, label %while.end100, !dbg !129

while.body99:                                     ; preds = %while.cond98
  %mi2105 = load i64, ptr %mi2, align 8, !dbg !131
  %idx106 = call i64 @List.__index(i64 %fget16, i64 %mi2105), !dbg !131
  %method107 = alloca i64, align 8, !dbg !131
  store i64 %idx106, ptr %method107, align 8, !dbg !131
    #dbg_declare(ptr %method107, !104, !DIExpression(), !132)
  %self108 = load i64, ptr %self, align 8, !dbg !131
  %a.ptr109 = inttoptr i64 %self108 to ptr, !dbg !131
  %a.ptr110 = inttoptr i64 %idx106 to ptr, !dbg !131
  call void @Checker.check_fn_decl(ptr %a.ptr109, ptr %a.ptr110), !dbg !131
  %mi2111 = load i64, ptr %mi2, align 8, !dbg !133
  %add112 = add i64 %mi2111, 1, !dbg !133
  store i64 %add112, ptr %mi2, align 8, !dbg !133
  br label %while.cond98, !dbg !133

while.end100:                                     ; preds = %while.cond98
  %self113 = load i64, ptr %self, align 8, !dbg !134
  %fset114 = call i64 @Checker.__field_set_self_type_name(i64 %self113, i64 %fget93), !dbg !134
  ret void, !dbg !134
}

declare i64 @Map.get(i64, i64)

declare i64 @ImplDecl.__field_get_type_name(i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @ImplDecl.__field_get_pos(i64)

declare i64 @ImplDecl.__field_get_methods(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @ImplDecl.__field_get_trait_name(i64)

declare i64 @Checker.__field_get_traits(i64)

define void @Checker.check_trait_conformance(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4, ptr %5, i64 %6) !dbg !135 {
entry:
  %self = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %self, align 8, !dbg !134
  %pos = alloca i64, align 8, !dbg !134
  store i64 %1, ptr %pos, align 8, !dbg !134
  %impl_type = alloca ptr, align 8, !dbg !134
  store ptr %2, ptr %impl_type, align 8, !dbg !134
  %trait_name = alloca ptr, align 8, !dbg !134
  store ptr %3, ptr %trait_name, align 8, !dbg !134
  %impl_names = alloca ptr, align 8, !dbg !134
  store ptr %4, ptr %impl_names, align 8, !dbg !134
  %impl_methods = alloca ptr, align 8, !dbg !134
  store ptr %5, ptr %impl_methods, align 8, !dbg !134
  %impl_count = alloca i64, align 8, !dbg !134
  store i64 %6, ptr %impl_count, align 8, !dbg !134
  %self1 = load i64, ptr %self, align 8, !dbg !151
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !151
  %fget = call i64 @Checker.__field_get_traits(ptr %xm.ptr), !dbg !151
  %trait_name2 = load ptr, ptr %trait_name, align 8, !dbg !151
  %v.i64 = ptrtoint ptr %trait_name2 to i64, !dbg !151
  %call = call i64 @Map.get(i64 %fget, i64 %v.i64), !dbg !151
  %found_trait = alloca i64, align 8, !dbg !151
  store i64 %call, ptr %found_trait, align 8, !dbg !151
    #dbg_declare(ptr %found_trait, !137, !DIExpression(), !152)
  %match.res = alloca i64, align 8, !dbg !151
  store i64 0, ptr %match.res, align 8, !dbg !151
  %tag = and i64 %call, 255, !dbg !151
  %tag.val = call i64 @Option.Some(), !dbg !151
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !151
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !151

match.end:                                        ; preds = %match.arm60, %match.next, %while.end
  %match.val = load i64, ptr %match.res, align 8, !dbg !153
  ret void, !dbg !153

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !151
  %call3 = call i64 @TraitTypeInfo.__field_get_methods(i64 %payload), !dbg !154
  %req_methods = alloca i64, align 8, !dbg !154
  store i64 %call3, ptr %req_methods, align 8, !dbg !154
    #dbg_declare(ptr %req_methods, !138, !DIExpression(), !155)
  %call4 = call i64 @List.len(i64 %call3), !dbg !156
  %req_count = alloca i64, align 8, !dbg !156
  store i64 %call4, ptr %req_count, align 8, !dbg !156
    #dbg_declare(ptr %req_count, !139, !DIExpression(), !157)
  %ri = alloca i64, align 8, !dbg !158
  store i64 0, ptr %ri, align 8, !dbg !158
    #dbg_declare(ptr %ri, !140, !DIExpression(), !159)
  br label %while.cond, !dbg !160

match.next:                                       ; preds = %entry
  %tag.val61 = call i64 @Option.None(), !dbg !153
  %match.cmp62 = icmp eq i64 %tag, %tag.val61, !dbg !153
  br i1 %match.cmp62, label %match.arm60, label %match.end, !dbg !153

while.cond:                                       ; preds = %merge45, %match.arm
  %ri5 = load i64, ptr %ri, align 8, !dbg !160
  %lt = icmp slt i64 %ri5, %call4, !dbg !160
  %lt.i64 = zext i1 %lt to i64, !dbg !160
  %cond = trunc i64 %lt.i64 to i1, !dbg !160
  br i1 %cond, label %while.body, label %while.end, !dbg !160

while.body:                                       ; preds = %while.cond
  %ri6 = load i64, ptr %ri, align 8, !dbg !161
  %idx = call i64 @List.__index(i64 %call3, i64 %ri6), !dbg !161
  %req = alloca i64, align 8, !dbg !161
  store i64 %idx, ptr %req, align 8, !dbg !161
    #dbg_declare(ptr %req, !141, !DIExpression(), !162)
  %call7 = call i64 @FuncTypeInfo.__field_get_name(i64 %idx), !dbg !163
  %req_name = alloca i64, align 8, !dbg !163
  store i64 %call7, ptr %req_name, align 8, !dbg !163
    #dbg_declare(ptr %req_name, !142, !DIExpression(), !164)
  %call8 = call i64 @FuncTypeInfo.__field_get_params(i64 %idx), !dbg !165
  %req_params = alloca i64, align 8, !dbg !165
  store i64 %call8, ptr %req_params, align 8, !dbg !165
    #dbg_declare(ptr %req_params, !143, !DIExpression(), !166)
  %call9 = call i64 @List.len(i64 %call8), !dbg !167
  %req_param_count = alloca i64, align 8, !dbg !167
  store i64 %call9, ptr %req_param_count, align 8, !dbg !167
    #dbg_declare(ptr %req_param_count, !144, !DIExpression(), !168)
  %found = alloca i64, align 8, !dbg !169
  store i64 0, ptr %found, align 8, !dbg !169
    #dbg_declare(ptr %found, !145, !DIExpression(), !170)
  %ji = alloca i64, align 8, !dbg !171
  store i64 0, ptr %ji, align 8, !dbg !171
    #dbg_declare(ptr %ji, !146, !DIExpression(), !172)
  br label %while.cond10, !dbg !173

while.end:                                        ; preds = %while.cond
  br label %match.end, !dbg !153

while.cond10:                                     ; preds = %merge, %while.body
  %ji13 = load i64, ptr %ji, align 8, !dbg !173
  %impl_count14 = load i64, ptr %impl_count, align 8, !dbg !173
  %lt15 = icmp slt i64 %ji13, %impl_count14, !dbg !173
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !173
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !173
  br i1 %cond17, label %while.body11, label %while.end12, !dbg !173

while.body11:                                     ; preds = %while.cond10
  %impl_names18 = load i64, ptr %impl_names, align 8, !dbg !174
  %ji19 = load i64, ptr %ji, align 8, !dbg !174
  %idx20 = call i64 @List.__index(i64 %impl_names18, i64 %ji19), !dbg !174
  %iname = alloca i64, align 8, !dbg !174
  store i64 %idx20, ptr %iname, align 8, !dbg !174
    #dbg_declare(ptr %iname, !147, !DIExpression(), !175)
  %call21 = call i64 @str_eq(i64 %idx20, i64 %call7), !dbg !174
  %cond22 = trunc i64 %call21 to i1, !dbg !174
  br i1 %cond22, label %then, label %else, !dbg !174

while.end12:                                      ; preds = %while.cond10
  %found41 = load i64, ptr %found, align 8, !dbg !176
  %eq = icmp eq i64 %found41, 0, !dbg !176
  %eq.i64 = zext i1 %eq to i64, !dbg !176
  %cond42 = trunc i64 %eq.i64 to i1, !dbg !176
  br i1 %cond42, label %then43, label %else44, !dbg !176

then:                                             ; preds = %while.body11
  store i64 1, ptr %found, align 8, !dbg !177
  %impl_methods23 = load i64, ptr %impl_methods, align 8, !dbg !178
  %ji24 = load i64, ptr %ji, align 8, !dbg !178
  %idx25 = call i64 @List.__index(i64 %impl_methods23, i64 %ji24), !dbg !178
  %im = alloca i64, align 8, !dbg !178
  store i64 %idx25, ptr %im, align 8, !dbg !178
    #dbg_declare(ptr %im, !148, !DIExpression(), !179)
  %call26 = call i64 @FnDecl.__field_get_params(i64 %idx25), !dbg !180
  %im_params = alloca i64, align 8, !dbg !180
  store i64 %call26, ptr %im_params, align 8, !dbg !180
    #dbg_declare(ptr %im_params, !149, !DIExpression(), !181)
  %call27 = call i64 @List.len(i64 %call26), !dbg !182
  %im_param_count = alloca i64, align 8, !dbg !182
  store i64 %call27, ptr %im_param_count, align 8, !dbg !182
    #dbg_declare(ptr %im_param_count, !150, !DIExpression(), !183)
  %ne = icmp ne i64 %call27, %call9, !dbg !182
  %ne.i64 = zext i1 %ne to i64, !dbg !182
  %cond28 = trunc i64 %ne.i64 to i1, !dbg !182
  br i1 %cond28, label %then29, label %else30, !dbg !182

else:                                             ; preds = %while.body11
  br label %merge, !dbg !182

merge:                                            ; preds = %else, %merge31
  %ifval39 = phi i64 [ %ifval, %merge31 ], [ 0, %else ], !dbg !182
  %ji40 = load i64, ptr %ji, align 8, !dbg !176
  %add = add i64 %ji40, 1, !dbg !176
  store i64 %add, ptr %ji, align 8, !dbg !176
  br label %while.cond10, !dbg !176

then29:                                           ; preds = %then
  %self32 = load i64, ptr %self, align 8, !dbg !182
  %pos33 = load i64, ptr %pos, align 8, !dbg !182
  %trait_name34 = load ptr, ptr %trait_name, align 8, !dbg !182
  %v.i6435 = ptrtoint ptr %trait_name34 to i64, !dbg !182
  %a.ptr = inttoptr i64 %self32 to ptr, !dbg !182
  %a.ptr36 = inttoptr i64 %pos33 to ptr, !dbg !182
  %a.ptr37 = inttoptr i64 %call7 to ptr, !dbg !182
  %a.ptr38 = inttoptr i64 %v.i6435 to ptr, !dbg !182
  call void @Checker.emit_param_count_error(ptr %a.ptr, ptr %a.ptr36, ptr %a.ptr37, i64 %call27, ptr %a.ptr38, i64 %call9), !dbg !182
  br label %merge31, !dbg !182

else30:                                           ; preds = %then
  br label %merge31, !dbg !182

merge31:                                          ; preds = %else30, %then29
  %ifval = phi i64 [ 0, %then29 ], [ 0, %else30 ], !dbg !182
  br label %merge, !dbg !182

then43:                                           ; preds = %while.end12
  %self46 = load i64, ptr %self, align 8, !dbg !176
  %pos47 = load i64, ptr %pos, align 8, !dbg !176
  %impl_type48 = load ptr, ptr %impl_type, align 8, !dbg !176
  %v.i6449 = ptrtoint ptr %impl_type48 to i64, !dbg !176
  %trait_name50 = load ptr, ptr %trait_name, align 8, !dbg !176
  %v.i6451 = ptrtoint ptr %trait_name50 to i64, !dbg !176
  %a.ptr52 = inttoptr i64 %self46 to ptr, !dbg !176
  %a.ptr53 = inttoptr i64 %pos47 to ptr, !dbg !176
  %a.ptr54 = inttoptr i64 %v.i6449 to ptr, !dbg !176
  %a.ptr55 = inttoptr i64 %call7 to ptr, !dbg !176
  %a.ptr56 = inttoptr i64 %v.i6451 to ptr, !dbg !176
  call void @Checker.emit_missing_method_error(ptr %a.ptr52, ptr %a.ptr53, ptr %a.ptr54, ptr %a.ptr55, ptr %a.ptr56), !dbg !176
  br label %merge45, !dbg !176

else44:                                           ; preds = %while.end12
  br label %merge45, !dbg !176

merge45:                                          ; preds = %else44, %then43
  %ifval57 = phi i64 [ 0, %then43 ], [ 0, %else44 ], !dbg !176
  %ri58 = load i64, ptr %ri, align 8, !dbg !153
  %add59 = add i64 %ri58, 1, !dbg !153
  store i64 %add59, ptr %ri, align 8, !dbg !153
  br label %while.cond, !dbg !153

match.arm60:                                      ; preds = %match.next
  %self63 = load i64, ptr %self, align 8, !dbg !153
  %pos64 = load i64, ptr %pos, align 8, !dbg !153
  %call65 = call i64 @Checker.error(i64 %self63, i64 %pos64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !153
  store i64 %call65, ptr %match.res, align 8, !dbg !153
  br label %match.end, !dbg !153
}

declare i64 @ImplDecl.__field_get_where_clauses(i64)

declare i64 @Checker.__field_get_impls(i64)

declare i64 @Checker.__field_get_self_type_name(i64)

declare i64 @Checker.__field_set_self_type_name(i64, i64)

declare i64 @TraitTypeInfo.__field_get_methods(i64)

declare i64 @FuncTypeInfo.__field_get_name(i64)

declare i64 @FuncTypeInfo.__field_get_params(i64)

declare i64 @str_eq(ptr, ptr)

define void @Checker.emit_param_count_error(ptr %0, i64 %1, ptr %2, i64 %3, ptr %4, i64 %5) !dbg !184 {
entry:
  %self = alloca ptr, align 8, !dbg !185
  store ptr %0, ptr %self, align 8, !dbg !185
  %pos = alloca i64, align 8, !dbg !185
  store i64 %1, ptr %pos, align 8, !dbg !185
  %method_name = alloca ptr, align 8, !dbg !185
  store ptr %2, ptr %method_name, align 8, !dbg !185
  %actual = alloca i64, align 8, !dbg !185
  store i64 %3, ptr %actual, align 8, !dbg !185
  %trait_name = alloca ptr, align 8, !dbg !185
  store ptr %4, ptr %trait_name, align 8, !dbg !185
  %expected = alloca i64, align 8, !dbg !185
  store i64 %5, ptr %expected, align 8, !dbg !185
  %self1 = load i64, ptr %self, align 8, !dbg !185
  %pos2 = load i64, ptr %pos, align 8, !dbg !185
  %method_name3 = load ptr, ptr %method_name, align 8, !dbg !185
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %method_name3), !dbg !185
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !185
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !185
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !185
  %actual6 = load i64, ptr %actual, align 8, !dbg !185
  %istr = call ptr @__vela_i64_to_string(i64 %actual6), !dbg !185
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !185
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, i64 %istr.i64), !dbg !185
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !185
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !185
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !185
  %trait_name11 = load ptr, ptr %trait_name, align 8, !dbg !185
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6410, ptr %trait_name11), !dbg !185
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !185
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !185
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !185
  %expected16 = load i64, ptr %expected, align 8, !dbg !185
  %istr17 = call ptr @__vela_i64_to_string(i64 %expected16), !dbg !185
  %istr.i6418 = ptrtoint ptr %istr17 to i64, !dbg !185
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 %istr.i6418), !dbg !185
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !185
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i6420), !dbg !185
  ret void, !dbg !185
}

define void @Checker.emit_missing_method_error(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !191 {
entry:
  %self = alloca ptr, align 8, !dbg !185
  store ptr %0, ptr %self, align 8, !dbg !185
  %pos = alloca i64, align 8, !dbg !185
  store i64 %1, ptr %pos, align 8, !dbg !185
  %impl_type = alloca ptr, align 8, !dbg !185
  store ptr %2, ptr %impl_type, align 8, !dbg !185
  %method_name = alloca ptr, align 8, !dbg !185
  store ptr %3, ptr %method_name, align 8, !dbg !185
  %trait_name = alloca ptr, align 8, !dbg !185
  store ptr %4, ptr %trait_name, align 8, !dbg !185
  %self1 = load i64, ptr %self, align 8, !dbg !185
  %pos2 = load i64, ptr %pos, align 8, !dbg !185
  %impl_type3 = load ptr, ptr %impl_type, align 8, !dbg !185
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %impl_type3), !dbg !185
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !185
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !185
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !185
  %method_name6 = load ptr, ptr %method_name, align 8, !dbg !185
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %method_name6), !dbg !185
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !185
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !185
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !185
  %trait_name11 = load ptr, ptr %trait_name, align 8, !dbg !185
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6410, ptr %trait_name11), !dbg !185
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !185
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !185
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !185
  %call = call i64 @Checker.error(i64 %self1, i64 %pos2, i64 %concat.i6415), !dbg !185
  ret void, !dbg !185
}

define void @Checker.check_test_decl(ptr %0, ptr %1) !dbg !186 {
entry:
  %self = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %self, align 8, !dbg !153
  %d = alloca ptr, align 8, !dbg !153
  store ptr %1, ptr %d, align 8, !dbg !153
  %self1 = load i64, ptr %self, align 8, !dbg !192
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !192
  %fget = call i64 @Checker.__field_get_ret_type(ptr %xm.ptr), !dbg !192
  %saved_ret = alloca i64, align 8, !dbg !192
  store i64 %fget, ptr %saved_ret, align 8, !dbg !192
    #dbg_declare(ptr %saved_ret, !188, !DIExpression(), !193)
  %self2 = load i64, ptr %self, align 8, !dbg !194
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !194
  %fget4 = call i64 @Checker.__field_get_locals(ptr %xm.ptr3), !dbg !194
  %saved_locals = alloca i64, align 8, !dbg !194
  store i64 %fget4, ptr %saved_locals, align 8, !dbg !194
    #dbg_declare(ptr %saved_locals, !189, !DIExpression(), !195)
  %self5 = load i64, ptr %self, align 8, !dbg !196
  %xm.ptr6 = inttoptr i64 %self5 to ptr, !dbg !196
  %fget7 = call i64 @Checker.__field_get_mutables(ptr %xm.ptr6), !dbg !196
  %saved_mutables = alloca i64, align 8, !dbg !196
  store i64 %fget7, ptr %saved_mutables, align 8, !dbg !196
    #dbg_declare(ptr %saved_mutables, !190, !DIExpression(), !197)
  %call = call i64 @mk_void(), !dbg !198
  %self8 = load i64, ptr %self, align 8, !dbg !198
  %fset = call i64 @Checker.__field_set_ret_type(i64 %self8, i64 %call), !dbg !198
  %call9 = call i64 @Map.new(), !dbg !199
  %self10 = load i64, ptr %self, align 8, !dbg !199
  %fset11 = call i64 @Checker.__field_set_locals(i64 %self10, i64 %call9), !dbg !199
  %call12 = call i64 @Map.new(), !dbg !200
  %self13 = load i64, ptr %self, align 8, !dbg !200
  %fset14 = call i64 @Checker.__field_set_mutables(i64 %self13, i64 %call12), !dbg !200
  %self15 = load i64, ptr %self, align 8, !dbg !200
  %d16 = load i64, ptr %d, align 8, !dbg !200
  %xm.ptr17 = inttoptr i64 %d16 to ptr, !dbg !200
  %fget18 = call i64 @TestDecl.__field_get_body(ptr %xm.ptr17), !dbg !200
  %call19 = call i64 @Checker.check_block(i64 %self15, i64 %fget18), !dbg !200
  %self20 = load i64, ptr %self, align 8, !dbg !200
  %d21 = load i64, ptr %d, align 8, !dbg !200
  %xm.ptr22 = inttoptr i64 %d21 to ptr, !dbg !200
  %fget23 = call i64 @TestDecl.__field_get_body(ptr %xm.ptr22), !dbg !200
  %call24 = call i64 @Checker.check_init(i64 %self20, i64 %fget23), !dbg !200
  %self25 = load i64, ptr %self, align 8, !dbg !201
  %fset26 = call i64 @Checker.__field_set_locals(i64 %self25, i64 %fget4), !dbg !201
  %self27 = load i64, ptr %self, align 8, !dbg !202
  %fset28 = call i64 @Checker.__field_set_mutables(i64 %self27, i64 %fget7), !dbg !202
  %self29 = load i64, ptr %self, align 8, !dbg !185
  %fset30 = call i64 @Checker.__field_set_ret_type(i64 %self29, i64 %fget), !dbg !185
  ret void, !dbg !185
}

declare i64 @TestDecl.__field_get_body(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/decl.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.check_fn_decl", linkageName: "Checker.check_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29}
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
!27 = !DILocalVariable(name: "tpj", scope: !2, file: !1, line: 74, type: !7)
!28 = !DILocalVariable(name: "tp2", scope: !2, file: !1, line: 76, type: !7)
!29 = !DILocalVariable(name: "tpn", scope: !2, file: !1, line: 77, type: !7)
!30 = !DILocation(line: 12, column: 9, scope: !2)
!31 = !DILocation(line: 12, scope: !2)
!32 = !DILocation(line: 13, column: 9, scope: !2)
!33 = !DILocation(line: 13, scope: !2)
!34 = !DILocation(line: 14, column: 9, scope: !2)
!35 = !DILocation(line: 14, scope: !2)
!36 = !DILocation(line: 15, column: 21, scope: !2)
!37 = !DILocation(line: 16, column: 23, scope: !2)
!38 = !DILocation(line: 19, column: 9, scope: !2)
!39 = !DILocation(line: 19, scope: !2)
!40 = !DILocation(line: 24, column: 33, scope: !2)
!41 = !DILocation(line: 27, column: 9, scope: !2)
!42 = !DILocation(line: 27, scope: !2)
!43 = !DILocation(line: 28, column: 9, scope: !2)
!44 = !DILocation(line: 28, scope: !2)
!45 = !DILocation(line: 29, column: 9, scope: !2)
!46 = !DILocation(line: 29, scope: !2)
!47 = !DILocation(line: 30, column: 9, scope: !2)
!48 = !DILocation(line: 31, column: 13, scope: !2)
!49 = !DILocation(line: 31, scope: !2)
!50 = !DILocation(line: 32, column: 13, scope: !2)
!51 = !DILocation(line: 32, scope: !2)
!52 = !DILocation(line: 34, column: 17, scope: !2)
!53 = !DILocation(line: 38, column: 9, scope: !2)
!54 = !DILocation(line: 38, scope: !2)
!55 = !DILocation(line: 39, column: 9, scope: !2)
!56 = !DILocation(line: 39, scope: !2)
!57 = !DILocation(line: 40, column: 9, scope: !2)
!58 = !DILocation(line: 40, scope: !2)
!59 = !DILocation(line: 41, column: 9, scope: !2)
!60 = !DILocation(line: 42, column: 13, scope: !2)
!61 = !DILocation(line: 42, scope: !2)
!62 = !DILocation(line: 43, column: 13, scope: !2)
!63 = !DILocation(line: 43, scope: !2)
!64 = !DILocation(line: 44, column: 13, scope: !2)
!65 = !DILocation(line: 44, scope: !2)
!66 = !DILocation(line: 45, column: 13, scope: !2)
!67 = !DILocation(line: 45, scope: !2)
!68 = !DILocation(line: 47, column: 16, scope: !2)
!69 = !DILocation(line: 50, column: 9, scope: !2)
!70 = !DILocation(line: 50, scope: !2)
!71 = !DILocation(line: 53, column: 21, scope: !2)
!72 = !DILocation(line: 59, column: 9, scope: !2)
!73 = !DILocation(line: 59, scope: !2)
!74 = !DILocation(line: 61, column: 9, scope: !2)
!75 = !DILocation(line: 61, scope: !2)
!76 = !DILocation(line: 64, column: 9, scope: !2)
!77 = !DILocation(line: 64, scope: !2)
!78 = !DILocation(line: 65, column: 23, scope: !2)
!79 = !DILocation(line: 71, column: 23, scope: !2)
!80 = !DILocation(line: 74, column: 9, scope: !2)
!81 = !DILocation(line: 74, scope: !2)
!82 = !DILocation(line: 75, column: 9, scope: !2)
!83 = !DILocation(line: 76, column: 13, scope: !2)
!84 = !DILocation(line: 76, scope: !2)
!85 = !DILocation(line: 77, column: 13, scope: !2)
!86 = !DILocation(line: 77, scope: !2)
!87 = !DILocation(line: 79, column: 17, scope: !2)
!88 = !DILocation(line: 83, column: 21, scope: !2)
!89 = !DILocation(line: 84, column: 23, scope: !2)
!90 = !DILocation(line: 85, column: 33, scope: !2)
!91 = distinct !DISubprogram(name: "Checker.check_impl_decl", linkageName: "Checker.check_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104}
!93 = !DILocalVariable(name: "found_type", scope: !91, file: !1, line: 89, type: !7)
!94 = !DILocalVariable(name: "impl_method_names", scope: !91, file: !1, line: 98, type: !7)
!95 = !DILocalVariable(name: "mlist", scope: !91, file: !1, line: 99, type: !7)
!96 = !DILocalVariable(name: "mcount", scope: !91, file: !1, line: 100, type: !7)
!97 = !DILocalVariable(name: "mi", scope: !91, file: !1, line: 101, type: !7)
!98 = !DILocalVariable(name: "method", scope: !91, file: !1, line: 103, type: !7)
!99 = !DILocalVariable(name: "mname", scope: !91, file: !1, line: 104, type: !7)
!100 = !DILocalVariable(name: "found_trait", scope: !91, file: !1, line: 111, type: !7)
!101 = !DILocalVariable(name: "wclist", scope: !91, file: !1, line: 126, type: !7)
!102 = !DILocalVariable(name: "saved_self_type", scope: !91, file: !1, line: 135, type: !7)
!103 = !DILocalVariable(name: "mi2", scope: !91, file: !1, line: 137, type: !7)
!104 = !DILocalVariable(name: "method", scope: !91, file: !1, line: 139, type: !7)
!105 = !DILocation(line: 89, column: 9, scope: !91)
!106 = !DILocation(line: 89, scope: !91)
!107 = !DILocation(line: 98, column: 9, scope: !91)
!108 = !DILocation(line: 98, scope: !91)
!109 = !DILocation(line: 99, column: 9, scope: !91)
!110 = !DILocation(line: 99, scope: !91)
!111 = !DILocation(line: 100, column: 9, scope: !91)
!112 = !DILocation(line: 100, scope: !91)
!113 = !DILocation(line: 101, column: 9, scope: !91)
!114 = !DILocation(line: 101, scope: !91)
!115 = !DILocation(line: 102, column: 9, scope: !91)
!116 = !DILocation(line: 103, column: 13, scope: !91)
!117 = !DILocation(line: 103, scope: !91)
!118 = !DILocation(line: 104, column: 13, scope: !91)
!119 = !DILocation(line: 104, scope: !91)
!120 = !DILocation(line: 106, column: 16, scope: !91)
!121 = !DILocation(line: 111, column: 17, scope: !91)
!122 = !DILocation(line: 126, column: 9, scope: !91)
!123 = !DILocation(line: 126, scope: !91)
!124 = !DILocation(line: 135, column: 9, scope: !91)
!125 = !DILocation(line: 135, scope: !91)
!126 = !DILocation(line: 136, column: 29, scope: !91)
!127 = !DILocation(line: 137, column: 9, scope: !91)
!128 = !DILocation(line: 137, scope: !91)
!129 = !DILocation(line: 138, column: 9, scope: !91)
!130 = !DILocation(line: 111, scope: !91)
!131 = !DILocation(line: 139, column: 13, scope: !91)
!132 = !DILocation(line: 139, scope: !91)
!133 = !DILocation(line: 141, column: 17, scope: !91)
!134 = !DILocation(line: 143, column: 29, scope: !91)
!135 = distinct !DISubprogram(name: "Checker.check_trait_conformance", linkageName: "Checker.check_trait_conformance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150}
!137 = !DILocalVariable(name: "found_trait", scope: !135, file: !1, line: 147, type: !7)
!138 = !DILocalVariable(name: "req_methods", scope: !135, file: !1, line: 151, type: !7)
!139 = !DILocalVariable(name: "req_count", scope: !135, file: !1, line: 152, type: !7)
!140 = !DILocalVariable(name: "ri", scope: !135, file: !1, line: 153, type: !7)
!141 = !DILocalVariable(name: "req", scope: !135, file: !1, line: 155, type: !7)
!142 = !DILocalVariable(name: "req_name", scope: !135, file: !1, line: 156, type: !7)
!143 = !DILocalVariable(name: "req_params", scope: !135, file: !1, line: 157, type: !7)
!144 = !DILocalVariable(name: "req_param_count", scope: !135, file: !1, line: 158, type: !7)
!145 = !DILocalVariable(name: "found", scope: !135, file: !1, line: 162, type: !7)
!146 = !DILocalVariable(name: "ji", scope: !135, file: !1, line: 163, type: !7)
!147 = !DILocalVariable(name: "iname", scope: !135, file: !1, line: 165, type: !7)
!148 = !DILocalVariable(name: "im", scope: !135, file: !1, line: 169, type: !7)
!149 = !DILocalVariable(name: "im_params", scope: !135, file: !1, line: 170, type: !7)
!150 = !DILocalVariable(name: "im_param_count", scope: !135, file: !1, line: 171, type: !7)
!151 = !DILocation(line: 147, column: 9, scope: !135)
!152 = !DILocation(line: 147, scope: !135)
!153 = !DILocation(line: 181, column: 24, scope: !135)
!154 = !DILocation(line: 151, column: 17, scope: !135)
!155 = !DILocation(line: 151, scope: !135)
!156 = !DILocation(line: 152, column: 17, scope: !135)
!157 = !DILocation(line: 152, scope: !135)
!158 = !DILocation(line: 153, column: 17, scope: !135)
!159 = !DILocation(line: 153, scope: !135)
!160 = !DILocation(line: 154, column: 17, scope: !135)
!161 = !DILocation(line: 155, column: 21, scope: !135)
!162 = !DILocation(line: 155, scope: !135)
!163 = !DILocation(line: 156, column: 21, scope: !135)
!164 = !DILocation(line: 156, scope: !135)
!165 = !DILocation(line: 157, column: 21, scope: !135)
!166 = !DILocation(line: 157, scope: !135)
!167 = !DILocation(line: 158, column: 21, scope: !135)
!168 = !DILocation(line: 158, scope: !135)
!169 = !DILocation(line: 162, column: 21, scope: !135)
!170 = !DILocation(line: 162, scope: !135)
!171 = !DILocation(line: 163, column: 21, scope: !135)
!172 = !DILocation(line: 163, scope: !135)
!173 = !DILocation(line: 164, column: 21, scope: !135)
!174 = !DILocation(line: 165, column: 25, scope: !135)
!175 = !DILocation(line: 165, scope: !135)
!176 = !DILocation(line: 176, column: 28, scope: !135)
!177 = !DILocation(line: 167, column: 35, scope: !135)
!178 = !DILocation(line: 169, column: 29, scope: !135)
!179 = !DILocation(line: 169, scope: !135)
!180 = !DILocation(line: 170, column: 29, scope: !135)
!181 = !DILocation(line: 170, scope: !135)
!182 = !DILocation(line: 171, column: 29, scope: !135)
!183 = !DILocation(line: 171, scope: !135)
!184 = distinct !DISubprogram(name: "Checker.emit_param_count_error", linkageName: "Checker.emit_param_count_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!185 = !DILocation(line: 204, column: 23, scope: !186)
!186 = distinct !DISubprogram(name: "Checker.check_test_decl", linkageName: "Checker.check_test_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188, !189, !190}
!188 = !DILocalVariable(name: "saved_ret", scope: !186, file: !1, line: 191, type: !7)
!189 = !DILocalVariable(name: "saved_locals", scope: !186, file: !1, line: 192, type: !7)
!190 = !DILocalVariable(name: "saved_mutables", scope: !186, file: !1, line: 193, type: !7)
!191 = distinct !DISubprogram(name: "Checker.emit_missing_method_error", linkageName: "Checker.emit_missing_method_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!192 = !DILocation(line: 191, column: 9, scope: !186)
!193 = !DILocation(line: 191, scope: !186)
!194 = !DILocation(line: 192, column: 9, scope: !186)
!195 = !DILocation(line: 192, scope: !186)
!196 = !DILocation(line: 193, column: 9, scope: !186)
!197 = !DILocation(line: 193, scope: !186)
!198 = !DILocation(line: 194, column: 23, scope: !186)
!199 = !DILocation(line: 195, column: 21, scope: !186)
!200 = !DILocation(line: 196, column: 23, scope: !186)
!201 = !DILocation(line: 202, column: 21, scope: !186)
!202 = !DILocation(line: 203, column: 23, scope: !186)
