; ModuleID = 'bootstrap/stage2/src/mir/builder_expr.vl'
source_filename = "bootstrap/stage2/src/mir/builder_expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TYPE_VOID = external global i64
@TYPE_I64 = external global i64
@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_F64 = external global i64
@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"and_rhs\00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"and_merge\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"and_false\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"or_rhs\00" }>
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"or_merge\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"or_true\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"if_then\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"if_else\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"if_merge\00" }>
@.vstr.9 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"match_merge\00" }>
@.vstr.10 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match_arm\00" }>
@.vstr.11 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"match_next\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.13 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @__vela_i64_to_string(i64)

define internal i64 @safe_const_int(i64 %0) !dbg !2 {
entry:
  %value = alloca i64, align 8
  store i64 %0, ptr %value, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !8
  %value1 = load i64, ptr %value, align 8, !dbg !8, !tbaa !9
  %shl = shl i64 %value1, 8, !dbg !8
  %enum = or i64 %shl, 0, !dbg !8
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !8
  store i64 %enum, ptr %field, align 8, !dbg !8
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !8, !tbaa !9
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !8
  store i64 %TYPE_I64, ptr %field2, align 8, !dbg !8
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !8
  %c = alloca i64, align 8, !dbg !8
  store i64 %struct.i64, ptr %c, align 8, !dbg !8
    #dbg_declare(ptr %c, !6, !DIExpression(), !13)
  %shl3 = shl i64 %struct.i64, 8, !dbg !14
  %enum4 = or i64 %shl3, 0, !dbg !14
  ret i64 %enum4, !dbg !14
}

declare noalias ptr @malloc(i32)

define internal i64 @safe_const_bool(i64 %0) !dbg !15 {
entry:
  %value = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %value, align 8, !dbg !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !18
  %value1 = load i64, ptr %value, align 8, !dbg !18, !tbaa !9
  %shl = shl i64 %value1, 8, !dbg !18
  %enum = or i64 %shl, 2, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !18
  store i64 %enum, ptr %field, align 8, !dbg !18
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !18, !tbaa !9
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !18
  store i64 %TYPE_BOOL, ptr %field2, align 8, !dbg !18
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !18
  %c = alloca i64, align 8, !dbg !18
  store i64 %struct.i64, ptr %c, align 8, !dbg !18
    #dbg_declare(ptr %c, !17, !DIExpression(), !19)
  %shl3 = shl i64 %struct.i64, 8, !dbg !20
  %enum4 = or i64 %shl3, 0, !dbg !20
  ret i64 %enum4, !dbg !20
}

define internal i64 @safe_const_string(i64 %0) !dbg !21 {
entry:
  %value = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %value, align 8, !dbg !20
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %value1 = load i64, ptr %value, align 8, !dbg !24, !tbaa !9
  %shl = shl i64 %value1, 8, !dbg !24
  %enum = or i64 %shl, 3, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 %enum, ptr %field, align 8, !dbg !24
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !24, !tbaa !9
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 %TYPE_STRING, ptr %field2, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  %c = alloca i64, align 8, !dbg !24
  store i64 %struct.i64, ptr %c, align 8, !dbg !24
    #dbg_declare(ptr %c, !23, !DIExpression(), !25)
  %shl3 = shl i64 %struct.i64, 8, !dbg !26
  %enum4 = or i64 %shl3, 0, !dbg !26
  ret i64 %enum4, !dbg !26
}

define internal i64 @safe_const_float(i64 %0) !dbg !27 {
entry:
  %value = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %value, align 8, !dbg !26
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %value1 = load i64, ptr %value, align 8, !dbg !30, !tbaa !9
  %shl = shl i64 %value1, 8, !dbg !30
  %enum = or i64 %shl, 1, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 %enum, ptr %field, align 8, !dbg !30
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !30, !tbaa !9
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 %TYPE_F64, ptr %field2, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  %c = alloca i64, align 8, !dbg !30
  store i64 %struct.i64, ptr %c, align 8, !dbg !30
    #dbg_declare(ptr %c, !29, !DIExpression(), !31)
  %shl3 = shl i64 %struct.i64, 8, !dbg !32
  %enum4 = or i64 %shl3, 0, !dbg !32
  ret i64 %enum4, !dbg !32
}

define internal i64 @safe_const_unit() !dbg !33 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 4, ptr %field, align 8, !dbg !36
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !36, !tbaa !9
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 %TYPE_VOID, ptr %field1, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  %c = alloca i64, align 8, !dbg !36
  store i64 %struct.i64, ptr %c, align 8, !dbg !36
    #dbg_declare(ptr %c, !35, !DIExpression(), !37)
  %shl = shl i64 %struct.i64, 8, !dbg !38
  %enum = or i64 %shl, 0, !dbg !38
  ret i64 %enum, !dbg !38
}

define i64 @MirBuilder.build_expr(i64 %0, i64 %1) !dbg !39 {
entry:
  %self = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %self, align 8, !dbg !38
  %e = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %e, align 8, !dbg !38
  %e1 = load i64, ptr %e, align 8, !dbg !38, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res, align 8, !dbg !38
  %tag = and i64 %e1, 255, !dbg !38
  %match.cmp = icmp eq i64 %tag, 1, !dbg !38
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !38

match.end:                                        ; preds = %match.next83
  %match.val = load i64, ptr %match.res, align 8, !dbg !40
  ret i64 %match.val, !dbg !40

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !38
  %self2 = load i64, ptr %self, align 8, !dbg !41, !tbaa !9
  %call = call i64 @MirBuilder.build_int_lit(i64 %self2, i64 %payload), !dbg !41
  ret i64 %call, !dbg !41

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 2, !dbg !41
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !41

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %e1, 8, !dbg !41
  %self7 = load i64, ptr %self, align 8, !dbg !42, !tbaa !9
  %call8 = call i64 @MirBuilder.build_float_lit(i64 %self7, i64 %payload6), !dbg !42
  ret i64 %call8, !dbg !42

match.next5:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 3, !dbg !42
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !42

match.arm9:                                       ; preds = %match.next5
  %payload12 = ashr i64 %e1, 8, !dbg !42
  %self13 = load i64, ptr %self, align 8, !dbg !43, !tbaa !9
  %call14 = call i64 @MirBuilder.build_string_lit(i64 %self13, i64 %payload12), !dbg !43
  ret i64 %call14, !dbg !43

match.next11:                                     ; preds = %match.next5
  %match.cmp16 = icmp eq i64 %tag, 4, !dbg !43
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !43

match.arm15:                                      ; preds = %match.next11
  %payload18 = ashr i64 %e1, 8, !dbg !43
  %self19 = load i64, ptr %self, align 8, !dbg !44, !tbaa !9
  %call20 = call i64 @MirBuilder.build_bool_lit(i64 %self19, i64 %payload18), !dbg !44
  ret i64 %call20, !dbg !44

match.next17:                                     ; preds = %match.next11
  %match.cmp22 = icmp eq i64 %tag, 0, !dbg !44
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !44

match.arm21:                                      ; preds = %match.next17
  %payload24 = ashr i64 %e1, 8, !dbg !44
  %self25 = load i64, ptr %self, align 8, !dbg !45, !tbaa !9
  %call26 = call i64 @MirBuilder.build_ident(i64 %self25, i64 %payload24), !dbg !45
  ret i64 %call26, !dbg !45

match.next23:                                     ; preds = %match.next17
  %match.cmp28 = icmp eq i64 %tag, 5, !dbg !45
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !45

match.arm27:                                      ; preds = %match.next23
  %payload30 = ashr i64 %e1, 8, !dbg !45
  %self31 = load i64, ptr %self, align 8, !dbg !46, !tbaa !9
  %call32 = call i64 @MirBuilder.build_binary(i64 %self31, i64 %payload30), !dbg !46
  ret i64 %call32, !dbg !46

match.next29:                                     ; preds = %match.next23
  %match.cmp34 = icmp eq i64 %tag, 6, !dbg !46
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !46

match.arm33:                                      ; preds = %match.next29
  %payload36 = ashr i64 %e1, 8, !dbg !46
  %self37 = load i64, ptr %self, align 8, !dbg !47, !tbaa !9
  %call38 = call i64 @MirBuilder.build_unary(i64 %self37, i64 %payload36), !dbg !47
  ret i64 %call38, !dbg !47

match.next35:                                     ; preds = %match.next29
  %match.cmp40 = icmp eq i64 %tag, 7, !dbg !47
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !47

match.arm39:                                      ; preds = %match.next35
  %payload42 = ashr i64 %e1, 8, !dbg !47
  %self43 = load i64, ptr %self, align 8, !dbg !48, !tbaa !9
  %call44 = call i64 @MirBuilder.build_call_expr(i64 %self43, i64 %payload42), !dbg !48
  ret i64 %call44, !dbg !48

match.next41:                                     ; preds = %match.next35
  %match.cmp46 = icmp eq i64 %tag, 8, !dbg !48
  br i1 %match.cmp46, label %match.arm45, label %match.next47, !dbg !48

match.arm45:                                      ; preds = %match.next41
  %payload48 = ashr i64 %e1, 8, !dbg !48
  %self49 = load i64, ptr %self, align 8, !dbg !49, !tbaa !9
  %call50 = call i64 @MirBuilder.build_field_access(i64 %self49, i64 %payload48), !dbg !49
  ret i64 %call50, !dbg !49

match.next47:                                     ; preds = %match.next41
  %match.cmp52 = icmp eq i64 %tag, 9, !dbg !49
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !49

match.arm51:                                      ; preds = %match.next47
  %payload54 = ashr i64 %e1, 8, !dbg !49
  %self55 = load i64, ptr %self, align 8, !dbg !50, !tbaa !9
  %call56 = call i64 @MirBuilder.build_index_expr(i64 %self55, i64 %payload54), !dbg !50
  ret i64 %call56, !dbg !50

match.next53:                                     ; preds = %match.next47
  %match.cmp58 = icmp eq i64 %tag, 10, !dbg !50
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !50

match.arm57:                                      ; preds = %match.next53
  %payload60 = ashr i64 %e1, 8, !dbg !50
  %self61 = load i64, ptr %self, align 8, !dbg !51, !tbaa !9
  %call62 = call i64 @MirBuilder.build_struct_lit(i64 %self61, i64 %payload60), !dbg !51
  ret i64 %call62, !dbg !51

match.next59:                                     ; preds = %match.next53
  %match.cmp64 = icmp eq i64 %tag, 11, !dbg !51
  br i1 %match.cmp64, label %match.arm63, label %match.next65, !dbg !51

match.arm63:                                      ; preds = %match.next59
  %payload66 = ashr i64 %e1, 8, !dbg !51
  %self67 = load i64, ptr %self, align 8, !dbg !52, !tbaa !9
  %call68 = call i64 @MirBuilder.build_array_lit(i64 %self67, i64 %payload66), !dbg !52
  ret i64 %call68, !dbg !52

match.next65:                                     ; preds = %match.next59
  %match.cmp70 = icmp eq i64 %tag, 12, !dbg !52
  br i1 %match.cmp70, label %match.arm69, label %match.next71, !dbg !52

match.arm69:                                      ; preds = %match.next65
  %payload72 = ashr i64 %e1, 8, !dbg !52
  %self73 = load i64, ptr %self, align 8, !dbg !53, !tbaa !9
  %call74 = call i64 @MirBuilder.build_if_expr(i64 %self73, i64 %payload72), !dbg !53
  ret i64 %call74, !dbg !53

match.next71:                                     ; preds = %match.next65
  %match.cmp76 = icmp eq i64 %tag, 13, !dbg !53
  br i1 %match.cmp76, label %match.arm75, label %match.next77, !dbg !53

match.arm75:                                      ; preds = %match.next71
  %payload78 = ashr i64 %e1, 8, !dbg !53
  %self79 = load i64, ptr %self, align 8, !dbg !54, !tbaa !9
  %call80 = call i64 @MirBuilder.build_match_expr(i64 %self79, i64 %payload78), !dbg !54
  ret i64 %call80, !dbg !54

match.next77:                                     ; preds = %match.next71
  %match.cmp82 = icmp eq i64 %tag, 14, !dbg !54
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !54

match.arm81:                                      ; preds = %match.next77
  %payload84 = ashr i64 %e1, 8, !dbg !54
  %self85 = load i64, ptr %self, align 8, !dbg !55, !tbaa !9
  %call86 = call i64 @MirBuilder.build_block_expr(i64 %self85, i64 %payload84), !dbg !55
  ret i64 %call86, !dbg !55

match.next83:                                     ; preds = %match.next77
  %match.cmp88 = icmp eq i64 %tag, 15, !dbg !55
  br i1 %match.cmp88, label %match.arm87, label %match.end, !dbg !55

match.arm87:                                      ; preds = %match.next83
  %payload89 = ashr i64 %e1, 8, !dbg !55
  %call90 = call i64 @safe_const_unit(), !dbg !40
  ret i64 %call90, !dbg !40
}

define i64 @MirBuilder.build_int_lit(i64 %0, i64 %1) !dbg !56 {
entry:
  %self = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %self, align 8, !dbg !40
  %e = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %e, align 8, !dbg !40
  %e1 = load i64, ptr %e, align 8, !dbg !57, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %value = load i64, ptr %field, align 8, !dbg !57
  %call = call i64 @safe_const_int(i64 %value), !dbg !57
  ret i64 %call, !dbg !57
}

define i64 @MirBuilder.build_float_lit(i64 %0, i64 %1) !dbg !58 {
entry:
  %self = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %self, align 8, !dbg !57
  %e = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %e, align 8, !dbg !57
  %e1 = load i64, ptr %e, align 8, !dbg !61, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %value = load i64, ptr %field, align 8, !dbg !61
  %istr = call i64 @__vela_i64_to_string(i64 %value), !dbg !61
  %s = alloca i64, align 8, !dbg !61
  store i64 %istr, ptr %s, align 8, !dbg !61
    #dbg_declare(ptr %s, !60, !DIExpression(), !62)
  %call = call i64 @safe_const_float(i64 %istr), !dbg !63
  ret i64 %call, !dbg !63
}

define i64 @MirBuilder.build_string_lit(i64 %0, i64 %1) !dbg !64 {
entry:
  %self = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %self, align 8, !dbg !63
  %e = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %e, align 8, !dbg !63
  %e1 = load i64, ptr %e, align 8, !dbg !65, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !65
  %value = load i64, ptr %field, align 8, !dbg !65
  %call = call i64 @safe_const_string(i64 %value), !dbg !65
  ret i64 %call, !dbg !65
}

define i64 @MirBuilder.build_bool_lit(i64 %0, i64 %1) !dbg !66 {
entry:
  %self = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %self, align 8, !dbg !65
  %e = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %e, align 8, !dbg !65
  %e1 = load i64, ptr %e, align 8, !dbg !67, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  %value = load i64, ptr %field, align 8, !dbg !67
  %call = call i64 @safe_const_bool(i64 %value), !dbg !67
  ret i64 %call, !dbg !67
}

define i64 @MirBuilder.build_ident(i64 %0, i64 %1) !dbg !68 {
entry:
  %self = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %self, align 8, !dbg !67
  %e = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %e, align 8, !dbg !67
  %self1 = load i64, ptr %self, align 8, !dbg !71, !tbaa !9
  %e2 = load i64, ptr %e, align 8, !dbg !71, !tbaa !9
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !71
  %id = load i64, ptr %field, align 8, !dbg !71
  %call = call i64 @MirBuilder.resolve_binding(i64 %self1, i64 %id), !dbg !71
  %lid = alloca i64, align 8, !dbg !71
  store i64 %call, ptr %lid, align 8, !dbg !71
    #dbg_declare(ptr %lid, !70, !DIExpression(), !72)
  %call3 = call i64 @local_place(i64 %call), !dbg !73
  %call4 = call i64 @place_operand(i64 %call3), !dbg !73
  ret i64 %call4, !dbg !73
}

define i64 @MirBuilder.build_binary(i64 %0, i64 %1) !dbg !74 {
entry:
  %self = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %self, align 8, !dbg !73
  %e = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %e, align 8, !dbg !73
  %e1 = load i64, ptr %e, align 8, !dbg !73, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !73
  %op = load i64, ptr %field, align 8, !dbg !73
  %eq = icmp eq i64 %op, 30, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !80, !tbaa !9
  %e3 = load i64, ptr %e, align 8, !dbg !80, !tbaa !9
  %call = call i64 @MirBuilder.build_short_circuit_and(i64 %self2, i64 %e3), !dbg !80
  ret i64 %call, !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %e4 = load i64, ptr %e, align 8, !dbg !80, !tbaa !9
  %s.ptr5 = inttoptr i64 %e4 to ptr, !dbg !80
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !80
  %op7 = load i64, ptr %field6, align 8, !dbg !80
  %eq8 = icmp eq i64 %op7, 31, !dbg !80
  %eq.i649 = zext i1 %eq8 to i64, !dbg !80
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !80
  br i1 %cond10, label %then11, label %else12, !dbg !80

then11:                                           ; preds = %merge
  %self14 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %e15 = load i64, ptr %e, align 8, !dbg !81, !tbaa !9
  %call16 = call i64 @MirBuilder.build_short_circuit_or(i64 %self14, i64 %e15), !dbg !81
  ret i64 %call16, !dbg !81

else12:                                           ; preds = %merge
  br label %merge13, !dbg !81

merge13:                                          ; preds = %else12
  %self17 = load i64, ptr %self, align 8, !dbg !82, !tbaa !9
  %e18 = load i64, ptr %e, align 8, !dbg !82, !tbaa !9
  %s.ptr19 = inttoptr i64 %e18 to ptr, !dbg !82
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !82
  %left = load i64, ptr %field20, align 8, !dbg !82
  %call21 = call i64 @MirBuilder.build_expr(i64 %self17, i64 %left), !dbg !82
  %left22 = alloca i64, align 8, !dbg !82
  store i64 %call21, ptr %left22, align 8, !dbg !82
    #dbg_declare(ptr %left22, !76, !DIExpression(), !83)
  %self23 = load i64, ptr %self, align 8, !dbg !84, !tbaa !9
  %e24 = load i64, ptr %e, align 8, !dbg !84, !tbaa !9
  %s.ptr25 = inttoptr i64 %e24 to ptr, !dbg !84
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !84
  %right = load i64, ptr %field26, align 8, !dbg !84
  %call27 = call i64 @MirBuilder.build_expr(i64 %self23, i64 %right), !dbg !84
  %right28 = alloca i64, align 8, !dbg !84
  store i64 %call27, ptr %right28, align 8, !dbg !84
    #dbg_declare(ptr %right28, !77, !DIExpression(), !85)
  %self29 = load i64, ptr %self, align 8, !dbg !86, !tbaa !9
  %e30 = load i64, ptr %e, align 8, !dbg !86, !tbaa !9
  %s.ptr31 = inttoptr i64 %e30 to ptr, !dbg !86
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !86
  %typ = load i64, ptr %field32, align 8, !dbg !86
  %call33 = call i64 @MirBuilder.new_temp(i64 %self29, i64 %typ), !dbg !86
  %tmp = alloca i64, align 8, !dbg !86
  store i64 %call33, ptr %tmp, align 8, !dbg !86
    #dbg_declare(ptr %tmp, !78, !DIExpression(), !87)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !88
  %e34 = load i64, ptr %e, align 8, !dbg !88, !tbaa !9
  %s.ptr35 = inttoptr i64 %e34 to ptr, !dbg !88
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !88
  %op37 = load i64, ptr %field36, align 8, !dbg !88
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !88
  store i64 %op37, ptr %field38, align 8, !dbg !88
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !88
  store i64 %call21, ptr %field39, align 8, !dbg !88
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !88
  store i64 %call27, ptr %field40, align 8, !dbg !88
  %e41 = load i64, ptr %e, align 8, !dbg !88, !tbaa !9
  %s.ptr42 = inttoptr i64 %e41 to ptr, !dbg !88
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 4, !dbg !88
  %typ44 = load i64, ptr %field43, align 8, !dbg !88
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !88
  store i64 %typ44, ptr %field45, align 8, !dbg !88
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !88
  %shl = shl i64 %struct.i64, 8, !dbg !88
  %enum = or i64 %shl, 1, !dbg !88
  %rval = alloca i64, align 8, !dbg !88
  store i64 %enum, ptr %rval, align 8, !dbg !88
    #dbg_declare(ptr %rval, !79, !DIExpression(), !89)
  %self46 = load i64, ptr %self, align 8, !dbg !88, !tbaa !9
  %call47 = call i64 @local_place(i64 %call33), !dbg !88
  %e48 = load i64, ptr %e, align 8, !dbg !88, !tbaa !9
  %s.ptr49 = inttoptr i64 %e48 to ptr, !dbg !88
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !88
  %pos = load i64, ptr %field50, align 8, !dbg !88
  %call51 = call i64 @MirBuilder.emit_assign(i64 %self46, i64 %call47, i64 %enum, i64 %pos), !dbg !88
  %call52 = call i64 @local_place(i64 %call33), !dbg !90
  %call53 = call i64 @place_operand(i64 %call52), !dbg !90
  ret i64 %call53, !dbg !90
}

define i64 @MirBuilder.build_unary(i64 %0, i64 %1) !dbg !91 {
entry:
  %self = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %self, align 8, !dbg !96
  %e = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %e, align 8, !dbg !96
  %self1 = load i64, ptr %self, align 8, !dbg !105, !tbaa !9
  %e2 = load i64, ptr %e, align 8, !dbg !105, !tbaa !9
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !105
  %operand = load i64, ptr %field, align 8, !dbg !105
  %call = call i64 @MirBuilder.build_expr(i64 %self1, i64 %operand), !dbg !105
  %operand3 = alloca i64, align 8, !dbg !105
  store i64 %call, ptr %operand3, align 8, !dbg !105
    #dbg_declare(ptr %operand3, !93, !DIExpression(), !106)
  %self4 = load i64, ptr %self, align 8, !dbg !107, !tbaa !9
  %e5 = load i64, ptr %e, align 8, !dbg !107, !tbaa !9
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !107
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !107
  %typ = load i64, ptr %field7, align 8, !dbg !107
  %call8 = call i64 @MirBuilder.new_temp(i64 %self4, i64 %typ), !dbg !107
  %tmp = alloca i64, align 8, !dbg !107
  store i64 %call8, ptr %tmp, align 8, !dbg !107
    #dbg_declare(ptr %tmp, !94, !DIExpression(), !108)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !109
  %e9 = load i64, ptr %e, align 8, !dbg !109, !tbaa !9
  %s.ptr10 = inttoptr i64 %e9 to ptr, !dbg !109
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !109
  %op = load i64, ptr %field11, align 8, !dbg !109
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !109
  store i64 %op, ptr %field12, align 8, !dbg !109
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !109
  store i64 %call, ptr %field13, align 8, !dbg !109
  %e14 = load i64, ptr %e, align 8, !dbg !109, !tbaa !9
  %s.ptr15 = inttoptr i64 %e14 to ptr, !dbg !109
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !109
  %typ17 = load i64, ptr %field16, align 8, !dbg !109
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !109
  store i64 %typ17, ptr %field18, align 8, !dbg !109
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !109
  %shl = shl i64 %struct.i64, 8, !dbg !109
  %enum = or i64 %shl, 2, !dbg !109
  %rval = alloca i64, align 8, !dbg !109
  store i64 %enum, ptr %rval, align 8, !dbg !109
    #dbg_declare(ptr %rval, !95, !DIExpression(), !110)
  %self19 = load i64, ptr %self, align 8, !dbg !109, !tbaa !9
  %call20 = call i64 @local_place(i64 %call8), !dbg !109
  %e21 = load i64, ptr %e, align 8, !dbg !109, !tbaa !9
  %s.ptr22 = inttoptr i64 %e21 to ptr, !dbg !109
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !109
  %pos = load i64, ptr %field23, align 8, !dbg !109
  %call24 = call i64 @MirBuilder.emit_assign(i64 %self19, i64 %call20, i64 %enum, i64 %pos), !dbg !109
  %call25 = call i64 @local_place(i64 %call8), !dbg !111
  %call26 = call i64 @place_operand(i64 %call25), !dbg !111
  ret i64 %call26, !dbg !111
}

define i64 @MirBuilder.build_call_expr(i64 %0, i64 %1) !dbg !112 {
entry:
  %self = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %self, align 8, !dbg !111
  %e = alloca i64, align 8, !dbg !111
  store i64 %1, ptr %e, align 8, !dbg !111
  %e1 = load i64, ptr %e, align 8, !dbg !120, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !120
  %func = load i64, ptr %field, align 8, !dbg !120
  %call = call i64 @extract_func_name(i64 %func), !dbg !120
  %func_name = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %func_name, align 8, !dbg !120
    #dbg_declare(ptr %func_name, !114, !DIExpression(), !121)
  %args = alloca i64, align 8, !dbg !122
  %call2 = call i64 @List.new(), !dbg !122
  store i64 %call2, ptr %args, align 8, !dbg !122, !tbaa !9
    #dbg_declare(ptr %args, !115, !DIExpression(), !123)
  %e3 = load i64, ptr %e, align 8, !dbg !124, !tbaa !9
  %s.ptr4 = inttoptr i64 %e3 to ptr, !dbg !124
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !124
  %args6 = load i64, ptr %field5, align 8, !dbg !124
  %call7 = call i64 @List.len(i64 %args6), !dbg !124
  %i = alloca i64, align 8, !dbg !124
  store i64 0, ptr %i, align 8, !dbg !124
  br label %for.cond, !dbg !124

for.cond:                                         ; preds = %for.inc, %entry
  %i8 = load i64, ptr %i, align 8, !dbg !124
  %cmp = icmp slt i64 %i8, %call7, !dbg !124
  br i1 %cmp, label %for.body, label %for.end, !dbg !124

for.body:                                         ; preds = %for.cond
  %e9 = load i64, ptr %e, align 8, !dbg !125, !tbaa !9
  %s.ptr10 = inttoptr i64 %e9 to ptr, !dbg !125
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !125
  %args12 = load i64, ptr %field11, align 8, !dbg !125
  %i13 = load i64, ptr %i, align 8, !dbg !125, !tbaa !9
  %idx = call i64 @List.__index(i64 %args12, i64 %i13), !dbg !125
  %arg = alloca i64, align 8, !dbg !125
  store i64 %idx, ptr %arg, align 8, !dbg !125
    #dbg_declare(ptr %arg, !116, !DIExpression(), !126)
  %self14 = load i64, ptr %self, align 8, !dbg !127, !tbaa !9
  %call15 = call i64 @MirBuilder.build_expr(i64 %self14, i64 %idx), !dbg !127
  %arg_op = alloca i64, align 8, !dbg !127
  store i64 %call15, ptr %arg_op, align 8, !dbg !127
    #dbg_declare(ptr %arg_op, !117, !DIExpression(), !128)
  %args16 = load i64, ptr %args, align 8, !dbg !127, !tbaa !9
  %call17 = call i64 @List.push(i64 %args16, i64 %call15), !dbg !127
  br label %for.inc, !dbg !127

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !127
  %i.next = add i64 %i.cur, 1, !dbg !127
  store i64 %i.next, ptr %i, align 8, !dbg !127
  br label %for.cond, !dbg !127

for.end:                                          ; preds = %for.cond
  %e18 = load i64, ptr %e, align 8, !dbg !129, !tbaa !9
  %s.ptr19 = inttoptr i64 %e18 to ptr, !dbg !129
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !129
  %typ = load i64, ptr %field20, align 8, !dbg !129
  %ret_type = alloca i64, align 8, !dbg !129
  store i64 %typ, ptr %ret_type, align 8, !dbg !129
    #dbg_declare(ptr %ret_type, !118, !DIExpression(), !130)
  %match.res = alloca i64, align 8, !dbg !129
  store i64 0, ptr %match.res, align 8, !dbg !129
  %tag = and i64 %typ, 255, !dbg !129
  %match.cmp = icmp eq i64 %tag, 1, !dbg !129
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !129

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !131
  ret i64 %match.val, !dbg !131

match.arm:                                        ; preds = %for.end
  %self21 = load i64, ptr %self, align 8, !dbg !129, !tbaa !9
  %args22 = load i64, ptr %args, align 8, !dbg !129, !tbaa !9
  %e23 = load i64, ptr %e, align 8, !dbg !129, !tbaa !9
  %s.ptr24 = inttoptr i64 %e23 to ptr, !dbg !129
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !129
  %pos = load i64, ptr %field25, align 8, !dbg !129
  %call26 = call i64 @MirBuilder.emit_void_call(i64 %self21, i64 %call, i64 %args22, i64 %pos), !dbg !129
  %call27 = call i64 @safe_const_unit(), !dbg !132
  ret i64 %call27, !dbg !132

match.next:                                       ; preds = %for.end
  br label %match.arm28, !dbg !132

match.arm28:                                      ; preds = %match.next
  %self29 = load i64, ptr %self, align 8, !dbg !133, !tbaa !9
  %call30 = call i64 @MirBuilder.new_temp(i64 %self29, i64 %typ), !dbg !133
  %tmp = alloca i64, align 8, !dbg !133
  store i64 %call30, ptr %tmp, align 8, !dbg !133
    #dbg_declare(ptr %tmp, !119, !DIExpression(), !134)
  %self31 = load i64, ptr %self, align 8, !dbg !133, !tbaa !9
  %call32 = call i64 @local_place(i64 %call30), !dbg !133
  %args33 = load i64, ptr %args, align 8, !dbg !133, !tbaa !9
  %e34 = load i64, ptr %e, align 8, !dbg !133, !tbaa !9
  %s.ptr35 = inttoptr i64 %e34 to ptr, !dbg !133
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !133
  %pos37 = load i64, ptr %field36, align 8, !dbg !133
  %call38 = call i64 @MirBuilder.emit_call(i64 %self31, i64 %call32, i64 %call, i64 %args33, i64 %typ, i64 %pos37), !dbg !133
  %call39 = call i64 @local_place(i64 %call30), !dbg !131
  %call40 = call i64 @place_operand(i64 %call39), !dbg !131
  ret i64 %call40, !dbg !131
}

define i64 @MirBuilder.build_field_access(i64 %0, i64 %1) !dbg !135 {
entry:
  %self = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %self, align 8, !dbg !131
  %e = alloca i64, align 8, !dbg !131
  store i64 %1, ptr %e, align 8, !dbg !131
  %self1 = load i64, ptr %self, align 8, !dbg !141, !tbaa !9
  %e2 = load i64, ptr %e, align 8, !dbg !141, !tbaa !9
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !141
  %object = load i64, ptr %field, align 8, !dbg !141
  %call = call i64 @MirBuilder.build_place(i64 %self1, i64 %object), !dbg !141
  %base = alloca i64, align 8, !dbg !141
  store i64 %call, ptr %base, align 8, !dbg !141
    #dbg_declare(ptr %base, !137, !DIExpression(), !142)
  %projs = alloca i64, align 8, !dbg !143
  %call3 = call i64 @List.new(), !dbg !143
  store i64 %call3, ptr %projs, align 8, !dbg !143, !tbaa !9
    #dbg_declare(ptr %projs, !138, !DIExpression(), !144)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !145
  %e4 = load i64, ptr %e, align 8, !dbg !145, !tbaa !9
  %s.ptr5 = inttoptr i64 %e4 to ptr, !dbg !145
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !145
  %field_index = load i64, ptr %field6, align 8, !dbg !145
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !145
  store i64 %field_index, ptr %field7, align 8, !dbg !145
  %e8 = load i64, ptr %e, align 8, !dbg !145, !tbaa !9
  %s.ptr9 = inttoptr i64 %e8 to ptr, !dbg !145
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !145
  %field_name = load i64, ptr %field10, align 8, !dbg !145
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !145
  store i64 %field_name, ptr %field11, align 8, !dbg !145
  %e12 = load i64, ptr %e, align 8, !dbg !145, !tbaa !9
  %s.ptr13 = inttoptr i64 %e12 to ptr, !dbg !145
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !145
  %typ = load i64, ptr %field14, align 8, !dbg !145
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !145
  store i64 %typ, ptr %field15, align 8, !dbg !145
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !145
  %shl = shl i64 %struct.i64, 8, !dbg !145
  %enum = or i64 %shl, 1, !dbg !145
  %fp = alloca i64, align 8, !dbg !145
  store i64 %enum, ptr %fp, align 8, !dbg !145
    #dbg_declare(ptr %fp, !139, !DIExpression(), !146)
  %projs16 = load i64, ptr %projs, align 8, !dbg !145, !tbaa !9
  %call17 = call i64 @List.push(i64 %projs16, i64 %enum), !dbg !145
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %call19 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !147
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !147
  store i64 %call19, ptr %field20, align 8, !dbg !147
  %projs21 = load i64, ptr %projs, align 8, !dbg !147, !tbaa !9
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !147
  store i64 %projs21, ptr %field22, align 8, !dbg !147
  %struct.i6423 = ptrtoint ptr %struct18 to i64, !dbg !147
  %place = alloca i64, align 8, !dbg !147
  store i64 %struct.i6423, ptr %place, align 8, !dbg !147
    #dbg_declare(ptr %place, !140, !DIExpression(), !148)
  %call24 = call i64 @place_operand(i64 %struct.i6423), !dbg !149
  ret i64 %call24, !dbg !149
}

define i64 @MirBuilder.build_index_expr(i64 %0, i64 %1) !dbg !150 {
entry:
  %self = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %self, align 8, !dbg !149
  %e = alloca i64, align 8, !dbg !149
  store i64 %1, ptr %e, align 8, !dbg !149
  %self1 = load i64, ptr %self, align 8, !dbg !159, !tbaa !9
  %e2 = load i64, ptr %e, align 8, !dbg !159, !tbaa !9
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !159
  %object = load i64, ptr %field, align 8, !dbg !159
  %call = call i64 @MirBuilder.build_place(i64 %self1, i64 %object), !dbg !159
  %base = alloca i64, align 8, !dbg !159
  store i64 %call, ptr %base, align 8, !dbg !159
    #dbg_declare(ptr %base, !152, !DIExpression(), !160)
  %self3 = load i64, ptr %self, align 8, !dbg !161, !tbaa !9
  %e4 = load i64, ptr %e, align 8, !dbg !161, !tbaa !9
  %s.ptr5 = inttoptr i64 %e4 to ptr, !dbg !161
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !161
  %index = load i64, ptr %field6, align 8, !dbg !161
  %call7 = call i64 @MirBuilder.build_expr(i64 %self3, i64 %index), !dbg !161
  %index_op = alloca i64, align 8, !dbg !161
  store i64 %call7, ptr %index_op, align 8, !dbg !161
    #dbg_declare(ptr %index_op, !153, !DIExpression(), !162)
  %self8 = load i64, ptr %self, align 8, !dbg !163, !tbaa !9
  %e9 = load i64, ptr %e, align 8, !dbg !163, !tbaa !9
  %s.ptr10 = inttoptr i64 %e9 to ptr, !dbg !163
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !163
  %index12 = load i64, ptr %field11, align 8, !dbg !163
  %call13 = call i64 @hir_expr_type(i64 %index12), !dbg !163
  %call14 = call i64 @MirBuilder.new_temp(i64 %self8, i64 %call13), !dbg !163
  %index_local = alloca i64, align 8, !dbg !163
  store i64 %call14, ptr %index_local, align 8, !dbg !163
    #dbg_declare(ptr %index_local, !154, !DIExpression(), !164)
  %e15 = load i64, ptr %e, align 8, !dbg !165, !tbaa !9
  %s.ptr16 = inttoptr i64 %e15 to ptr, !dbg !165
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !165
  %index18 = load i64, ptr %field17, align 8, !dbg !165
  %call19 = call i64 @hir_expr_pos(i64 %index18), !dbg !165
  %pos = alloca i64, align 8, !dbg !165
  store i64 %call19, ptr %pos, align 8, !dbg !165
    #dbg_declare(ptr %pos, !155, !DIExpression(), !166)
  %self20 = load i64, ptr %self, align 8, !dbg !165, !tbaa !9
  %call21 = call i64 @local_place(i64 %call14), !dbg !165
  %call22 = call i64 @use_operand(i64 %call7), !dbg !165
  %call23 = call i64 @MirBuilder.emit_assign(i64 %self20, i64 %call21, i64 %call22, i64 %call19), !dbg !165
  %projs = alloca i64, align 8, !dbg !167
  %call24 = call i64 @List.new(), !dbg !167
  store i64 %call24, ptr %projs, align 8, !dbg !167, !tbaa !9
    #dbg_declare(ptr %projs, !156, !DIExpression(), !168)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !169
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !169
  store i64 %call14, ptr %field25, align 8, !dbg !169
  %e26 = load i64, ptr %e, align 8, !dbg !169, !tbaa !9
  %s.ptr27 = inttoptr i64 %e26 to ptr, !dbg !169
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !169
  %typ = load i64, ptr %field28, align 8, !dbg !169
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !169
  store i64 %typ, ptr %field29, align 8, !dbg !169
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !169
  %shl = shl i64 %struct.i64, 8, !dbg !169
  %enum = or i64 %shl, 2, !dbg !169
  %ip = alloca i64, align 8, !dbg !169
  store i64 %enum, ptr %ip, align 8, !dbg !169
    #dbg_declare(ptr %ip, !157, !DIExpression(), !170)
  %projs30 = load i64, ptr %projs, align 8, !dbg !169, !tbaa !9
  %call31 = call i64 @List.push(i64 %projs30, i64 %enum), !dbg !169
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !171
  %call33 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !171
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !171
  store i64 %call33, ptr %field34, align 8, !dbg !171
  %projs35 = load i64, ptr %projs, align 8, !dbg !171, !tbaa !9
  %field36 = getelementptr inbounds nuw { i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !171
  store i64 %projs35, ptr %field36, align 8, !dbg !171
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !171
  %place = alloca i64, align 8, !dbg !171
  store i64 %struct.i6437, ptr %place, align 8, !dbg !171
    #dbg_declare(ptr %place, !158, !DIExpression(), !172)
  %call38 = call i64 @place_operand(i64 %struct.i6437), !dbg !173
  ret i64 %call38, !dbg !173
}

define i64 @MirBuilder.build_struct_lit(i64 %0, i64 %1) !dbg !174 {
entry:
  %self = alloca i64, align 8, !dbg !173
  store i64 %0, ptr %self, align 8, !dbg !173
  %e = alloca i64, align 8, !dbg !173
  store i64 %1, ptr %e, align 8, !dbg !173
  %fields = alloca i64, align 8, !dbg !181
  %call = call i64 @List.new(), !dbg !181
  store i64 %call, ptr %fields, align 8, !dbg !181, !tbaa !9
    #dbg_declare(ptr %fields, !176, !DIExpression(), !182)
  %e1 = load i64, ptr %e, align 8, !dbg !183, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !183
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !183
  %fields2 = load i64, ptr %field, align 8, !dbg !183
  %call3 = call i64 @List.len(i64 %fields2), !dbg !183
  %i = alloca i64, align 8, !dbg !183
  store i64 0, ptr %i, align 8, !dbg !183
  br label %for.cond, !dbg !183

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !183
  %cmp = icmp slt i64 %i4, %call3, !dbg !183
  br i1 %cmp, label %for.body, label %for.end, !dbg !183

for.body:                                         ; preds = %for.cond
  %e5 = load i64, ptr %e, align 8, !dbg !184, !tbaa !9
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !184
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !184
  %fields8 = load i64, ptr %field7, align 8, !dbg !184
  %i9 = load i64, ptr %i, align 8, !dbg !184, !tbaa !9
  %idx = call i64 @List.__index(i64 %fields8, i64 %i9), !dbg !184
  %field10 = alloca i64, align 8, !dbg !184
  store i64 %idx, ptr %field10, align 8, !dbg !184
    #dbg_declare(ptr %field10, !177, !DIExpression(), !185)
  %self11 = load i64, ptr %self, align 8, !dbg !186, !tbaa !9
  %call12 = call i64 @HirFieldInit.__field_get_value(i64 %idx), !dbg !186
  %call13 = call i64 @MirBuilder.build_expr(i64 %self11, i64 %call12), !dbg !186
  %val = alloca i64, align 8, !dbg !186
  store i64 %call13, ptr %val, align 8, !dbg !186
    #dbg_declare(ptr %val, !178, !DIExpression(), !187)
  %fields14 = load i64, ptr %fields, align 8, !dbg !186, !tbaa !9
  %call15 = call i64 @List.push(i64 %fields14, i64 %call13), !dbg !186
  br label %for.inc, !dbg !186

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !186
  %i.next = add i64 %i.cur, 1, !dbg !186
  store i64 %i.next, ptr %i, align 8, !dbg !186
  br label %for.cond, !dbg !186

for.end:                                          ; preds = %for.cond
  %self16 = load i64, ptr %self, align 8, !dbg !188, !tbaa !9
  %e17 = load i64, ptr %e, align 8, !dbg !188, !tbaa !9
  %s.ptr18 = inttoptr i64 %e17 to ptr, !dbg !188
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !188
  %typ = load i64, ptr %field19, align 8, !dbg !188
  %call20 = call i64 @MirBuilder.new_temp(i64 %self16, i64 %typ), !dbg !188
  %tmp = alloca i64, align 8, !dbg !188
  store i64 %call20, ptr %tmp, align 8, !dbg !188
    #dbg_declare(ptr %tmp, !179, !DIExpression(), !189)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !190
  %e21 = load i64, ptr %e, align 8, !dbg !190, !tbaa !9
  %s.ptr22 = inttoptr i64 %e21 to ptr, !dbg !190
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !190
  %name = load i64, ptr %field23, align 8, !dbg !190
  %shl = shl i64 %name, 8, !dbg !190
  %enum = or i64 %shl, 0, !dbg !190
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !190
  store i64 %enum, ptr %field24, align 8, !dbg !190
  %fields25 = load i64, ptr %fields, align 8, !dbg !190, !tbaa !9
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !190
  store i64 %fields25, ptr %field26, align 8, !dbg !190
  %e27 = load i64, ptr %e, align 8, !dbg !190, !tbaa !9
  %s.ptr28 = inttoptr i64 %e27 to ptr, !dbg !190
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !190
  %typ30 = load i64, ptr %field29, align 8, !dbg !190
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !190
  store i64 %typ30, ptr %field31, align 8, !dbg !190
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !190
  %shl32 = shl i64 %struct.i64, 8, !dbg !190
  %enum33 = or i64 %shl32, 4, !dbg !190
  %rval = alloca i64, align 8, !dbg !190
  store i64 %enum33, ptr %rval, align 8, !dbg !190
    #dbg_declare(ptr %rval, !180, !DIExpression(), !191)
  %self34 = load i64, ptr %self, align 8, !dbg !190, !tbaa !9
  %call35 = call i64 @local_place(i64 %call20), !dbg !190
  %e36 = load i64, ptr %e, align 8, !dbg !190, !tbaa !9
  %s.ptr37 = inttoptr i64 %e36 to ptr, !dbg !190
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !190
  %pos = load i64, ptr %field38, align 8, !dbg !190
  %call39 = call i64 @MirBuilder.emit_assign(i64 %self34, i64 %call35, i64 %enum33, i64 %pos), !dbg !190
  %call40 = call i64 @local_place(i64 %call20), !dbg !192
  %call41 = call i64 @place_operand(i64 %call40), !dbg !192
  ret i64 %call41, !dbg !192
}

define i64 @MirBuilder.build_array_lit(i64 %0, i64 %1) !dbg !193 {
entry:
  %self = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %self, align 8, !dbg !192
  %e = alloca i64, align 8, !dbg !192
  store i64 %1, ptr %e, align 8, !dbg !192
  %elems = alloca i64, align 8, !dbg !200
  %call = call i64 @List.new(), !dbg !200
  store i64 %call, ptr %elems, align 8, !dbg !200, !tbaa !9
    #dbg_declare(ptr %elems, !195, !DIExpression(), !201)
  %e1 = load i64, ptr %e, align 8, !dbg !202, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !202
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !202
  %elems2 = load i64, ptr %field, align 8, !dbg !202
  %call3 = call i64 @List.len(i64 %elems2), !dbg !202
  %i = alloca i64, align 8, !dbg !202
  store i64 0, ptr %i, align 8, !dbg !202
  br label %for.cond, !dbg !202

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !202
  %cmp = icmp slt i64 %i4, %call3, !dbg !202
  br i1 %cmp, label %for.body, label %for.end, !dbg !202

for.body:                                         ; preds = %for.cond
  %e5 = load i64, ptr %e, align 8, !dbg !203, !tbaa !9
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !203
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !203
  %elems8 = load i64, ptr %field7, align 8, !dbg !203
  %i9 = load i64, ptr %i, align 8, !dbg !203, !tbaa !9
  %idx = call i64 @List.__index(i64 %elems8, i64 %i9), !dbg !203
  %elem = alloca i64, align 8, !dbg !203
  store i64 %idx, ptr %elem, align 8, !dbg !203
    #dbg_declare(ptr %elem, !196, !DIExpression(), !204)
  %self10 = load i64, ptr %self, align 8, !dbg !205, !tbaa !9
  %call11 = call i64 @MirBuilder.build_expr(i64 %self10, i64 %idx), !dbg !205
  %val = alloca i64, align 8, !dbg !205
  store i64 %call11, ptr %val, align 8, !dbg !205
    #dbg_declare(ptr %val, !197, !DIExpression(), !206)
  %elems12 = load i64, ptr %elems, align 8, !dbg !205, !tbaa !9
  %call13 = call i64 @List.push(i64 %elems12, i64 %call11), !dbg !205
  br label %for.inc, !dbg !205

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !205
  %i.next = add i64 %i.cur, 1, !dbg !205
  store i64 %i.next, ptr %i, align 8, !dbg !205
  br label %for.cond, !dbg !205

for.end:                                          ; preds = %for.cond
  %self14 = load i64, ptr %self, align 8, !dbg !207, !tbaa !9
  %e15 = load i64, ptr %e, align 8, !dbg !207, !tbaa !9
  %s.ptr16 = inttoptr i64 %e15 to ptr, !dbg !207
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !207
  %typ = load i64, ptr %field17, align 8, !dbg !207
  %call18 = call i64 @MirBuilder.new_temp(i64 %self14, i64 %typ), !dbg !207
  %tmp = alloca i64, align 8, !dbg !207
  store i64 %call18, ptr %tmp, align 8, !dbg !207
    #dbg_declare(ptr %tmp, !198, !DIExpression(), !208)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !209
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !209
  store i64 1, ptr %field19, align 8, !dbg !209
  %elems20 = load i64, ptr %elems, align 8, !dbg !209, !tbaa !9
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !209
  store i64 %elems20, ptr %field21, align 8, !dbg !209
  %e22 = load i64, ptr %e, align 8, !dbg !209, !tbaa !9
  %s.ptr23 = inttoptr i64 %e22 to ptr, !dbg !209
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !209
  %typ25 = load i64, ptr %field24, align 8, !dbg !209
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !209
  store i64 %typ25, ptr %field26, align 8, !dbg !209
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !209
  %shl = shl i64 %struct.i64, 8, !dbg !209
  %enum = or i64 %shl, 4, !dbg !209
  %rval = alloca i64, align 8, !dbg !209
  store i64 %enum, ptr %rval, align 8, !dbg !209
    #dbg_declare(ptr %rval, !199, !DIExpression(), !210)
  %self27 = load i64, ptr %self, align 8, !dbg !209, !tbaa !9
  %call28 = call i64 @local_place(i64 %call18), !dbg !209
  %e29 = load i64, ptr %e, align 8, !dbg !209, !tbaa !9
  %s.ptr30 = inttoptr i64 %e29 to ptr, !dbg !209
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !209
  %pos = load i64, ptr %field31, align 8, !dbg !209
  %call32 = call i64 @MirBuilder.emit_assign(i64 %self27, i64 %call28, i64 %enum, i64 %pos), !dbg !209
  %call33 = call i64 @local_place(i64 %call18), !dbg !211
  %call34 = call i64 @place_operand(i64 %call33), !dbg !211
  ret i64 %call34, !dbg !211
}

define i64 @MirBuilder.build_if_expr(i64 %0, i64 %1) !dbg !212 {
entry:
  %self = alloca i64, align 8, !dbg !211
  store i64 %0, ptr %self, align 8, !dbg !211
  %e = alloca i64, align 8, !dbg !211
  store i64 %1, ptr %e, align 8, !dbg !211
  %self1 = load i64, ptr %self, align 8, !dbg !226, !tbaa !9
  %e2 = load i64, ptr %e, align 8, !dbg !226, !tbaa !9
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !226
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !226
  %cond = load i64, ptr %field, align 8, !dbg !226
  %call = call i64 @MirBuilder.build_expr(i64 %self1, i64 %cond), !dbg !226
  %cond_op = alloca i64, align 8, !dbg !226
  store i64 %call, ptr %cond_op, align 8, !dbg !226
    #dbg_declare(ptr %cond_op, !214, !DIExpression(), !227)
  %self3 = load i64, ptr %self, align 8, !dbg !228, !tbaa !9
  %call4 = call i64 @MirBuilder.create_block(i64 %self3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !228
  %then_bb = alloca i64, align 8, !dbg !228
  store i64 %call4, ptr %then_bb, align 8, !dbg !228
    #dbg_declare(ptr %then_bb, !215, !DIExpression(), !229)
  %self5 = load i64, ptr %self, align 8, !dbg !230, !tbaa !9
  %call6 = call i64 @MirBuilder.create_block(i64 %self5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !230
  %else_bb = alloca i64, align 8, !dbg !230
  store i64 %call6, ptr %else_bb, align 8, !dbg !230
    #dbg_declare(ptr %else_bb, !216, !DIExpression(), !231)
  %self7 = load i64, ptr %self, align 8, !dbg !232, !tbaa !9
  %call8 = call i64 @MirBuilder.create_block(i64 %self7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !232
  %merge_bb = alloca i64, align 8, !dbg !232
  store i64 %call8, ptr %merge_bb, align 8, !dbg !232
    #dbg_declare(ptr %merge_bb, !217, !DIExpression(), !233)
  %e9 = load i64, ptr %e, align 8, !dbg !234, !tbaa !9
  %s.ptr10 = inttoptr i64 %e9 to ptr, !dbg !234
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !234
  %typ = load i64, ptr %field11, align 8, !dbg !234
  %result_type = alloca i64, align 8, !dbg !234
  store i64 %typ, ptr %result_type, align 8, !dbg !234
    #dbg_declare(ptr %result_type, !218, !DIExpression(), !235)
  %has_result = alloca i64, align 8, !dbg !236
  store i64 0, ptr %has_result, align 8, !dbg !236, !tbaa !9
    #dbg_declare(ptr %has_result, !219, !DIExpression(), !237)
  %result_local = alloca i64, align 8, !dbg !238
  store i64 0, ptr %result_local, align 8, !dbg !238, !tbaa !9
    #dbg_declare(ptr %result_local, !220, !DIExpression(), !239)
  %match.res = alloca i64, align 8, !dbg !238
  store i64 0, ptr %match.res, align 8, !dbg !238
  %tag = and i64 %typ, 255, !dbg !238
  %match.cmp = icmp eq i64 %tag, 1, !dbg !238
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !238

match.end:                                        ; preds = %match.arm12, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !240
  %self15 = load i64, ptr %self, align 8, !dbg !240, !tbaa !9
  %call16 = call i64 @MirBuilder.emit_branch(i64 %self15, i64 %call, i64 %call4, i64 %call6), !dbg !240
  %self17 = load i64, ptr %self, align 8, !dbg !240, !tbaa !9
  %call18 = call i64 @MirBuilder.switch_to_block(i64 %self17, i64 %call4), !dbg !240
  %self19 = load i64, ptr %self, align 8, !dbg !240, !tbaa !9
  %e20 = load i64, ptr %e, align 8, !dbg !240, !tbaa !9
  %s.ptr21 = inttoptr i64 %e20 to ptr, !dbg !240
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !240
  %then_block = load i64, ptr %field22, align 8, !dbg !240
  %call23 = call i64 @MirBuilder.build_block_stmts(i64 %self19, i64 %then_block), !dbg !240
  %e24 = load i64, ptr %e, align 8, !dbg !241, !tbaa !9
  %call25 = call i64 @IfHirExpr.__field_get_then_block(i64 %e24), !dbg !241
  %then_blk = alloca i64, align 8, !dbg !241
  store i64 %call25, ptr %then_blk, align 8, !dbg !241
    #dbg_declare(ptr %then_blk, !221, !DIExpression(), !242)
  %call26 = call i64 @BlockHirExpr.__field_get_result(i64 %call25), !dbg !241
  %match.res27 = alloca i64, align 8, !dbg !241
  store i64 0, ptr %match.res27, align 8, !dbg !241
  %tag28 = and i64 %call26, 255, !dbg !241
  %tag.val = call i64 @Option.Some(), !dbg !241
  %match.cmp31 = icmp eq i64 %tag28, %tag.val, !dbg !241
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !241

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !238

match.next:                                       ; preds = %entry
  br label %match.arm12, !dbg !238

match.arm12:                                      ; preds = %match.next
  store i64 1, ptr %has_result, align 8, !dbg !243, !tbaa !9
  %self13 = load i64, ptr %self, align 8, !dbg !240, !tbaa !9
  %call14 = call i64 @MirBuilder.new_temp(i64 %self13, i64 %typ), !dbg !240
  store i64 %call14, ptr %result_local, align 8, !dbg !240, !tbaa !9
  store i64 %call14, ptr %match.res, align 8, !dbg !240
  br label %match.end, !dbg !240

match.end29:                                      ; preds = %match.arm45, %match.next32, %merge
  %match.val48 = load i64, ptr %match.res27, align 8, !dbg !244
  %self49 = load i64, ptr %self, align 8, !dbg !244, !tbaa !9
  %call50 = call i64 @MirBuilder.current_block_terminated(i64 %self49), !dbg !244
  %not.cmp = icmp eq i64 %call50, 0, !dbg !244
  %not = zext i1 %not.cmp to i64, !dbg !244
  %cond51 = trunc i64 %not to i1, !dbg !244
  br i1 %cond51, label %then52, label %else53, !dbg !244

match.arm30:                                      ; preds = %match.end
  %payload = ashr i64 %call26, 8, !dbg !241
  %has_result33 = load i64, ptr %has_result, align 8, !dbg !241, !tbaa !9
  %cond34 = trunc i64 %has_result33 to i1, !dbg !241
  br i1 %cond34, label %then, label %else, !dbg !241

match.next32:                                     ; preds = %match.end
  %tag.val46 = call i64 @Option.None(), !dbg !244
  %match.cmp47 = icmp eq i64 %tag28, %tag.val46, !dbg !244
  br i1 %match.cmp47, label %match.arm45, label %match.end29, !dbg !244

then:                                             ; preds = %match.arm30
  %self35 = load i64, ptr %self, align 8, !dbg !244, !tbaa !9
  %call36 = call i64 @MirBuilder.build_expr(i64 %self35, i64 %payload), !dbg !244
  %then_val = alloca i64, align 8, !dbg !244
  store i64 %call36, ptr %then_val, align 8, !dbg !244
    #dbg_declare(ptr %then_val, !222, !DIExpression(), !245)
  %self37 = load i64, ptr %self, align 8, !dbg !244, !tbaa !9
  %result_local38 = load i64, ptr %result_local, align 8, !dbg !244, !tbaa !9
  %call39 = call i64 @local_place(i64 %result_local38), !dbg !244
  %call40 = call i64 @use_operand(i64 %call36), !dbg !244
  %e41 = load i64, ptr %e, align 8, !dbg !244, !tbaa !9
  %s.ptr42 = inttoptr i64 %e41 to ptr, !dbg !244
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !244
  %pos = load i64, ptr %field43, align 8, !dbg !244
  %call44 = call i64 @MirBuilder.emit_assign(i64 %self37, i64 %call39, i64 %call40, i64 %pos), !dbg !244
  br label %merge, !dbg !244

else:                                             ; preds = %match.arm30
  br label %merge, !dbg !244

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call44, %then ], [ 0, %else ], !dbg !244
  store i64 %ifval, ptr %match.res27, align 8, !dbg !244
  br label %match.end29, !dbg !244

match.arm45:                                      ; preds = %match.next32
  br label %match.end29, !dbg !244

then52:                                           ; preds = %match.end29
  %self55 = load i64, ptr %self, align 8, !dbg !244, !tbaa !9
  %call56 = call i64 @MirBuilder.emit_goto(i64 %self55, i64 %call8), !dbg !244
  br label %merge54, !dbg !244

else53:                                           ; preds = %match.end29
  br label %merge54, !dbg !244

merge54:                                          ; preds = %else53, %then52
  %ifval57 = phi i64 [ %call56, %then52 ], [ 0, %else53 ], !dbg !244
  %self58 = load i64, ptr %self, align 8, !dbg !244, !tbaa !9
  %call59 = call i64 @MirBuilder.switch_to_block(i64 %self58, i64 %call6), !dbg !244
  %e60 = load i64, ptr %e, align 8, !dbg !244, !tbaa !9
  %s.ptr61 = inttoptr i64 %e60 to ptr, !dbg !244
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 3, !dbg !244
  %else_branch = load i64, ptr %field62, align 8, !dbg !244
  %match.res63 = alloca i64, align 8, !dbg !244
  store i64 0, ptr %match.res63, align 8, !dbg !244
  %tag64 = and i64 %else_branch, 255, !dbg !244
  %tag.val67 = call i64 @Option.Some(), !dbg !244
  %match.cmp68 = icmp eq i64 %tag64, %tag.val67, !dbg !244
  br i1 %match.cmp68, label %match.arm66, label %match.next69, !dbg !244

match.end65:                                      ; preds = %match.arm152, %match.next69, %match.end73
  %match.val155 = load i64, ptr %match.res63, align 8, !dbg !246
  %self156 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call157 = call i64 @MirBuilder.current_block_terminated(i64 %self156), !dbg !246
  %not.cmp158 = icmp eq i64 %call157, 0, !dbg !246
  %not159 = zext i1 %not.cmp158 to i64, !dbg !246
  %cond160 = trunc i64 %not159 to i1, !dbg !246
  br i1 %cond160, label %then161, label %else162, !dbg !246

match.arm66:                                      ; preds = %merge54
  %payload70 = ashr i64 %else_branch, 8, !dbg !244
  %match.res71 = alloca i64, align 8, !dbg !244
  store i64 0, ptr %match.res71, align 8, !dbg !244
  %tag72 = and i64 %payload70, 255, !dbg !244
  %match.cmp75 = icmp eq i64 %tag72, 14, !dbg !244
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !244

match.next69:                                     ; preds = %merge54
  %tag.val153 = call i64 @Option.None(), !dbg !246
  %match.cmp154 = icmp eq i64 %tag64, %tag.val153, !dbg !246
  br i1 %match.cmp154, label %match.arm152, label %match.end65, !dbg !246

match.end73:                                      ; preds = %merge140, %merge121, %match.end84
  %match.val151 = load i64, ptr %match.res71, align 8, !dbg !246
  store i64 %match.val151, ptr %match.res63, align 8, !dbg !246
  br label %match.end65, !dbg !246

match.arm74:                                      ; preds = %match.arm66
  %payload77 = ashr i64 %payload70, 8, !dbg !244
  %self78 = load i64, ptr %self, align 8, !dbg !244, !tbaa !9
  %call79 = call i64 @MirBuilder.build_block_stmts(i64 %self78, i64 %payload77), !dbg !244
  %s.ptr80 = inttoptr i64 %payload77 to ptr, !dbg !244
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 2, !dbg !244
  %result = load i64, ptr %field81, align 8, !dbg !244
  %match.res82 = alloca i64, align 8, !dbg !244
  store i64 0, ptr %match.res82, align 8, !dbg !244
  %tag83 = and i64 %result, 255, !dbg !244
  %tag.val86 = call i64 @Option.Some(), !dbg !244
  %match.cmp87 = icmp eq i64 %tag83, %tag.val86, !dbg !244
  br i1 %match.cmp87, label %match.arm85, label %match.next88, !dbg !244

match.next76:                                     ; preds = %match.arm66
  %match.cmp112 = icmp eq i64 %tag72, 12, !dbg !247
  br i1 %match.cmp112, label %match.arm111, label %match.next113, !dbg !247

match.end84:                                      ; preds = %match.arm107, %match.next88, %merge94
  %match.val110 = load i64, ptr %match.res82, align 8, !dbg !247
  store i64 %match.val110, ptr %match.res71, align 8, !dbg !247
  br label %match.end73, !dbg !247

match.arm85:                                      ; preds = %match.arm74
  %payload89 = ashr i64 %result, 8, !dbg !244
  %has_result90 = load i64, ptr %has_result, align 8, !dbg !244, !tbaa !9
  %cond91 = trunc i64 %has_result90 to i1, !dbg !244
  br i1 %cond91, label %then92, label %else93, !dbg !244

match.next88:                                     ; preds = %match.arm74
  %tag.val108 = call i64 @Option.None(), !dbg !247
  %match.cmp109 = icmp eq i64 %tag83, %tag.val108, !dbg !247
  br i1 %match.cmp109, label %match.arm107, label %match.end84, !dbg !247

then92:                                           ; preds = %match.arm85
  %self95 = load i64, ptr %self, align 8, !dbg !247, !tbaa !9
  %call96 = call i64 @MirBuilder.build_expr(i64 %self95, i64 %payload89), !dbg !247
  %else_val = alloca i64, align 8, !dbg !247
  store i64 %call96, ptr %else_val, align 8, !dbg !247
    #dbg_declare(ptr %else_val, !223, !DIExpression(), !248)
  %self97 = load i64, ptr %self, align 8, !dbg !247, !tbaa !9
  %result_local98 = load i64, ptr %result_local, align 8, !dbg !247, !tbaa !9
  %call99 = call i64 @local_place(i64 %result_local98), !dbg !247
  %call100 = call i64 @use_operand(i64 %call96), !dbg !247
  %e101 = load i64, ptr %e, align 8, !dbg !247, !tbaa !9
  %s.ptr102 = inttoptr i64 %e101 to ptr, !dbg !247
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 0, !dbg !247
  %pos104 = load i64, ptr %field103, align 8, !dbg !247
  %call105 = call i64 @MirBuilder.emit_assign(i64 %self97, i64 %call99, i64 %call100, i64 %pos104), !dbg !247
  br label %merge94, !dbg !247

else93:                                           ; preds = %match.arm85
  br label %merge94, !dbg !247

merge94:                                          ; preds = %else93, %then92
  %ifval106 = phi i64 [ %call105, %then92 ], [ 0, %else93 ], !dbg !247
  store i64 %ifval106, ptr %match.res82, align 8, !dbg !247
  br label %match.end84, !dbg !247

match.arm107:                                     ; preds = %match.next88
  br label %match.end84, !dbg !247

match.arm111:                                     ; preds = %match.next76
  %payload114 = ashr i64 %payload70, 8, !dbg !247
  %self115 = load i64, ptr %self, align 8, !dbg !249, !tbaa !9
  %call116 = call i64 @MirBuilder.build_if_expr(i64 %self115, i64 %payload114), !dbg !249
  %nested_val = alloca i64, align 8, !dbg !249
  store i64 %call116, ptr %nested_val, align 8, !dbg !249
    #dbg_declare(ptr %nested_val, !224, !DIExpression(), !250)
  %has_result117 = load i64, ptr %has_result, align 8, !dbg !249, !tbaa !9
  %cond118 = trunc i64 %has_result117 to i1, !dbg !249
  br i1 %cond118, label %then119, label %else120, !dbg !249

match.next113:                                    ; preds = %match.next76
  br label %match.arm132, !dbg !249

then119:                                          ; preds = %match.arm111
  %self122 = load i64, ptr %self, align 8, !dbg !249, !tbaa !9
  %result_local123 = load i64, ptr %result_local, align 8, !dbg !249, !tbaa !9
  %call124 = call i64 @local_place(i64 %result_local123), !dbg !249
  %call125 = call i64 @use_operand(i64 %call116), !dbg !249
  %e126 = load i64, ptr %e, align 8, !dbg !249, !tbaa !9
  %s.ptr127 = inttoptr i64 %e126 to ptr, !dbg !249
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 0, !dbg !249
  %pos129 = load i64, ptr %field128, align 8, !dbg !249
  %call130 = call i64 @MirBuilder.emit_assign(i64 %self122, i64 %call124, i64 %call125, i64 %pos129), !dbg !249
  br label %merge121, !dbg !249

else120:                                          ; preds = %match.arm111
  br label %merge121, !dbg !249

merge121:                                         ; preds = %else120, %then119
  %ifval131 = phi i64 [ %call130, %then119 ], [ 0, %else120 ], !dbg !249
  store i64 %ifval131, ptr %match.res71, align 8, !dbg !249
  br label %match.end73, !dbg !249

match.arm132:                                     ; preds = %match.next113
  %self133 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call134 = call i64 @MirBuilder.build_expr(i64 %self133, i64 %payload70), !dbg !246
  %else_val135 = alloca i64, align 8, !dbg !246
  store i64 %call134, ptr %else_val135, align 8, !dbg !246
    #dbg_declare(ptr %else_val135, !225, !DIExpression(), !251)
  %has_result136 = load i64, ptr %has_result, align 8, !dbg !246, !tbaa !9
  %cond137 = trunc i64 %has_result136 to i1, !dbg !246
  br i1 %cond137, label %then138, label %else139, !dbg !246

then138:                                          ; preds = %match.arm132
  %self141 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %result_local142 = load i64, ptr %result_local, align 8, !dbg !246, !tbaa !9
  %call143 = call i64 @local_place(i64 %result_local142), !dbg !246
  %call144 = call i64 @use_operand(i64 %call134), !dbg !246
  %e145 = load i64, ptr %e, align 8, !dbg !246, !tbaa !9
  %s.ptr146 = inttoptr i64 %e145 to ptr, !dbg !246
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 0, !dbg !246
  %pos148 = load i64, ptr %field147, align 8, !dbg !246
  %call149 = call i64 @MirBuilder.emit_assign(i64 %self141, i64 %call143, i64 %call144, i64 %pos148), !dbg !246
  br label %merge140, !dbg !246

else139:                                          ; preds = %match.arm132
  br label %merge140, !dbg !246

merge140:                                         ; preds = %else139, %then138
  %ifval150 = phi i64 [ %call149, %then138 ], [ 0, %else139 ], !dbg !246
  store i64 %ifval150, ptr %match.res71, align 8, !dbg !246
  br label %match.end73, !dbg !246

match.arm152:                                     ; preds = %match.next69
  br label %match.end65, !dbg !246

then161:                                          ; preds = %match.end65
  %self164 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call165 = call i64 @MirBuilder.emit_goto(i64 %self164, i64 %call8), !dbg !246
  br label %merge163, !dbg !246

else162:                                          ; preds = %match.end65
  br label %merge163, !dbg !246

merge163:                                         ; preds = %else162, %then161
  %ifval166 = phi i64 [ %call165, %then161 ], [ 0, %else162 ], !dbg !246
  %self167 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call168 = call i64 @MirBuilder.switch_to_block(i64 %self167, i64 %call8), !dbg !246
  %has_result169 = load i64, ptr %has_result, align 8, !dbg !246, !tbaa !9
  %cond170 = trunc i64 %has_result169 to i1, !dbg !246
  br i1 %cond170, label %then171, label %else172, !dbg !246

then171:                                          ; preds = %merge163
  %result_local174 = load i64, ptr %result_local, align 8, !dbg !252, !tbaa !9
  %call175 = call i64 @local_place(i64 %result_local174), !dbg !252
  %call176 = call i64 @place_operand(i64 %call175), !dbg !252
  ret i64 %call176, !dbg !252

else172:                                          ; preds = %merge163
  br label %merge173, !dbg !252

merge173:                                         ; preds = %else172
  %call177 = call i64 @safe_const_unit(), !dbg !253
  ret i64 %call177, !dbg !253
}

define i64 @MirBuilder.build_match_expr(i64 %0, i64 %1) !dbg !254 {
entry:
  %self = alloca i64, align 8, !dbg !253
  store i64 %0, ptr %self, align 8, !dbg !253
  %e = alloca i64, align 8, !dbg !253
  store i64 %1, ptr %e, align 8, !dbg !253
  %self1 = load i64, ptr %self, align 8, !dbg !270, !tbaa !9
  %e2 = load i64, ptr %e, align 8, !dbg !270, !tbaa !9
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !270
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !270
  %subject = load i64, ptr %field, align 8, !dbg !270
  %call = call i64 @MirBuilder.build_expr(i64 %self1, i64 %subject), !dbg !270
  %subject_op = alloca i64, align 8, !dbg !270
  store i64 %call, ptr %subject_op, align 8, !dbg !270
    #dbg_declare(ptr %subject_op, !256, !DIExpression(), !271)
  %self3 = load i64, ptr %self, align 8, !dbg !272, !tbaa !9
  %call4 = call i64 @MirBuilder.create_block(i64 %self3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !272
  %merge_bb = alloca i64, align 8, !dbg !272
  store i64 %call4, ptr %merge_bb, align 8, !dbg !272
    #dbg_declare(ptr %merge_bb, !257, !DIExpression(), !273)
  %e5 = load i64, ptr %e, align 8, !dbg !274, !tbaa !9
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !274
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !274
  %typ = load i64, ptr %field7, align 8, !dbg !274
  %result_type = alloca i64, align 8, !dbg !274
  store i64 %typ, ptr %result_type, align 8, !dbg !274
    #dbg_declare(ptr %result_type, !258, !DIExpression(), !275)
  %has_result = alloca i64, align 8, !dbg !276
  store i64 0, ptr %has_result, align 8, !dbg !276, !tbaa !9
    #dbg_declare(ptr %has_result, !259, !DIExpression(), !277)
  %result_local = alloca i64, align 8, !dbg !278
  store i64 0, ptr %result_local, align 8, !dbg !278, !tbaa !9
    #dbg_declare(ptr %result_local, !260, !DIExpression(), !279)
  %match.res = alloca i64, align 8, !dbg !278
  store i64 0, ptr %match.res, align 8, !dbg !278
  %tag = and i64 %typ, 255, !dbg !278
  %match.cmp = icmp eq i64 %tag, 1, !dbg !278
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !278

match.end:                                        ; preds = %match.arm8, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !280
  %e11 = load i64, ptr %e, align 8, !dbg !281, !tbaa !9
  %s.ptr12 = inttoptr i64 %e11 to ptr, !dbg !281
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !281
  %arms = load i64, ptr %field13, align 8, !dbg !281
  %call14 = call i64 @List.len(i64 %arms), !dbg !281
  %num_arms = alloca i64, align 8, !dbg !281
  store i64 %call14, ptr %num_arms, align 8, !dbg !281
    #dbg_declare(ptr %num_arms, !261, !DIExpression(), !282)
  %i = alloca i64, align 8, !dbg !283
  store i64 0, ptr %i, align 8, !dbg !283
  br label %for.cond, !dbg !283

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !278

match.next:                                       ; preds = %entry
  br label %match.arm8, !dbg !278

match.arm8:                                       ; preds = %match.next
  store i64 1, ptr %has_result, align 8, !dbg !284, !tbaa !9
  %self9 = load i64, ptr %self, align 8, !dbg !280, !tbaa !9
  %call10 = call i64 @MirBuilder.new_temp(i64 %self9, i64 %typ), !dbg !280
  store i64 %call10, ptr %result_local, align 8, !dbg !280, !tbaa !9
  store i64 %call10, ptr %match.res, align 8, !dbg !280
  br label %match.end, !dbg !280

for.cond:                                         ; preds = %for.inc, %match.end
  %i15 = load i64, ptr %i, align 8, !dbg !283
  %cmp = icmp slt i64 %i15, %call14, !dbg !283
  br i1 %cmp, label %for.body, label %for.end, !dbg !283

for.body:                                         ; preds = %for.cond
  %e16 = load i64, ptr %e, align 8, !dbg !285, !tbaa !9
  %s.ptr17 = inttoptr i64 %e16 to ptr, !dbg !285
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !285
  %arms19 = load i64, ptr %field18, align 8, !dbg !285
  %i20 = load i64, ptr %i, align 8, !dbg !285, !tbaa !9
  %idx = call i64 @List.__index(i64 %arms19, i64 %i20), !dbg !285
  %arm = alloca i64, align 8, !dbg !285
  store i64 %idx, ptr %arm, align 8, !dbg !285
    #dbg_declare(ptr %arm, !262, !DIExpression(), !286)
  %call21 = call i64 @HirMatchArm.__field_get_pattern(i64 %idx), !dbg !287
  %arm_pat = alloca i64, align 8, !dbg !287
  store i64 %call21, ptr %arm_pat, align 8, !dbg !287
    #dbg_declare(ptr %arm_pat, !263, !DIExpression(), !288)
  %call22 = call i64 @HirMatchArm.__field_get_pos(i64 %idx), !dbg !289
  %arm_pos = alloca i64, align 8, !dbg !289
  store i64 %call22, ptr %arm_pos, align 8, !dbg !289
    #dbg_declare(ptr %arm_pos, !264, !DIExpression(), !290)
  %call23 = call i64 @HirMatchArm.__field_get_body(i64 %idx), !dbg !291
  %arm_body = alloca i64, align 8, !dbg !291
  store i64 %call23, ptr %arm_body, align 8, !dbg !291
    #dbg_declare(ptr %arm_body, !265, !DIExpression(), !292)
  %self24 = load i64, ptr %self, align 8, !dbg !293, !tbaa !9
  %call25 = call i64 @MirBuilder.create_block(i64 %self24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !293
  %body_bb = alloca i64, align 8, !dbg !293
  store i64 %call25, ptr %body_bb, align 8, !dbg !293
    #dbg_declare(ptr %body_bb, !266, !DIExpression(), !294)
  %next_bb = alloca i64, align 8, !dbg !295
  store i64 %call4, ptr %next_bb, align 8, !dbg !295, !tbaa !9
    #dbg_declare(ptr %next_bb, !267, !DIExpression(), !296)
  %i26 = load i64, ptr %i, align 8, !dbg !295, !tbaa !9
  %add = add i64 %i26, 1, !dbg !295
  %lt = icmp slt i64 %add, %call14, !dbg !295
  %lt.i64 = zext i1 %lt to i64, !dbg !295
  %cond = trunc i64 %lt.i64 to i1, !dbg !295
  br i1 %cond, label %then, label %else, !dbg !295

for.inc:                                          ; preds = %merge72
  %i.cur = load i64, ptr %i, align 8, !dbg !297
  %i.next = add i64 %i.cur, 1, !dbg !297
  store i64 %i.next, ptr %i, align 8, !dbg !297
  br label %for.cond, !dbg !297

for.end:                                          ; preds = %for.cond
  %self77 = load i64, ptr %self, align 8, !dbg !297, !tbaa !9
  %call78 = call i64 @MirBuilder.switch_to_block(i64 %self77, i64 %call4), !dbg !297
  %has_result79 = load i64, ptr %has_result, align 8, !dbg !297, !tbaa !9
  %cond80 = trunc i64 %has_result79 to i1, !dbg !297
  br i1 %cond80, label %then81, label %else82, !dbg !297

then:                                             ; preds = %for.body
  %self27 = load i64, ptr %self, align 8, !dbg !298, !tbaa !9
  %call28 = call i64 @MirBuilder.create_block(i64 %self27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !298
  store i64 %call28, ptr %next_bb, align 8, !dbg !298, !tbaa !9
  br label %merge, !dbg !298

else:                                             ; preds = %for.body
  br label %merge, !dbg !298

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call28, %then ], [ 0, %else ], !dbg !298
  %self29 = load i64, ptr %self, align 8, !dbg !299, !tbaa !9
  %call30 = call i64 @MirBuilder.build_pattern_test(i64 %self29, i64 %call, i64 %call21, i64 %call22), !dbg !299
  %matches = alloca i64, align 8, !dbg !299
  store i64 %call30, ptr %matches, align 8, !dbg !299
    #dbg_declare(ptr %matches, !268, !DIExpression(), !300)
  %self31 = load i64, ptr %self, align 8, !dbg !299, !tbaa !9
  %next_bb32 = load i64, ptr %next_bb, align 8, !dbg !299, !tbaa !9
  %call33 = call i64 @MirBuilder.emit_branch(i64 %self31, i64 %call30, i64 %call25, i64 %next_bb32), !dbg !299
  %self34 = load i64, ptr %self, align 8, !dbg !299, !tbaa !9
  %call35 = call i64 @MirBuilder.switch_to_block(i64 %self34, i64 %call25), !dbg !299
  %self36 = load i64, ptr %self, align 8, !dbg !299, !tbaa !9
  %e37 = load i64, ptr %e, align 8, !dbg !299, !tbaa !9
  %s.ptr38 = inttoptr i64 %e37 to ptr, !dbg !299
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !299
  %subject40 = load i64, ptr %field39, align 8, !dbg !299
  %call41 = call i64 @hir_expr_type(i64 %subject40), !dbg !299
  %call42 = call i64 @MirBuilder.bind_pattern(i64 %self36, i64 %call, i64 %call21, i64 %call41), !dbg !299
  %self43 = load i64, ptr %self, align 8, !dbg !297, !tbaa !9
  %call44 = call i64 @MirBuilder.build_expr(i64 %self43, i64 %call23), !dbg !297
  %arm_val = alloca i64, align 8, !dbg !297
  store i64 %call44, ptr %arm_val, align 8, !dbg !297
    #dbg_declare(ptr %arm_val, !269, !DIExpression(), !301)
  %has_result45 = load i64, ptr %has_result, align 8, !dbg !297, !tbaa !9
  %cond46 = trunc i64 %has_result45 to i1, !dbg !297
  br i1 %cond46, label %then47, label %else48, !dbg !297

then47:                                           ; preds = %merge
  %self50 = load i64, ptr %self, align 8, !dbg !297, !tbaa !9
  %result_local51 = load i64, ptr %result_local, align 8, !dbg !297, !tbaa !9
  %call52 = call i64 @local_place(i64 %result_local51), !dbg !297
  %call53 = call i64 @use_operand(i64 %call44), !dbg !297
  %call54 = call i64 @MirBuilder.emit_assign(i64 %self50, i64 %call52, i64 %call53, i64 %call22), !dbg !297
  br label %merge49, !dbg !297

else48:                                           ; preds = %merge
  br label %merge49, !dbg !297

merge49:                                          ; preds = %else48, %then47
  %ifval55 = phi i64 [ %call54, %then47 ], [ 0, %else48 ], !dbg !297
  %self56 = load i64, ptr %self, align 8, !dbg !297, !tbaa !9
  %call57 = call i64 @MirBuilder.current_block_terminated(i64 %self56), !dbg !297
  %not.cmp = icmp eq i64 %call57, 0, !dbg !297
  %not = zext i1 %not.cmp to i64, !dbg !297
  %cond58 = trunc i64 %not to i1, !dbg !297
  br i1 %cond58, label %then59, label %else60, !dbg !297

then59:                                           ; preds = %merge49
  %self62 = load i64, ptr %self, align 8, !dbg !297, !tbaa !9
  %call63 = call i64 @MirBuilder.emit_goto(i64 %self62, i64 %call4), !dbg !297
  br label %merge61, !dbg !297

else60:                                           ; preds = %merge49
  br label %merge61, !dbg !297

merge61:                                          ; preds = %else60, %then59
  %ifval64 = phi i64 [ %call63, %then59 ], [ 0, %else60 ], !dbg !297
  %i65 = load i64, ptr %i, align 8, !dbg !297, !tbaa !9
  %add66 = add i64 %i65, 1, !dbg !297
  %lt67 = icmp slt i64 %add66, %call14, !dbg !297
  %lt.i6468 = zext i1 %lt67 to i64, !dbg !297
  %cond69 = trunc i64 %lt.i6468 to i1, !dbg !297
  br i1 %cond69, label %then70, label %else71, !dbg !297

then70:                                           ; preds = %merge61
  %self73 = load i64, ptr %self, align 8, !dbg !297, !tbaa !9
  %next_bb74 = load i64, ptr %next_bb, align 8, !dbg !297, !tbaa !9
  %call75 = call i64 @MirBuilder.switch_to_block(i64 %self73, i64 %next_bb74), !dbg !297
  br label %merge72, !dbg !297

else71:                                           ; preds = %merge61
  br label %merge72, !dbg !297

merge72:                                          ; preds = %else71, %then70
  %ifval76 = phi i64 [ %call75, %then70 ], [ 0, %else71 ], !dbg !297
  br label %for.inc, !dbg !297

then81:                                           ; preds = %for.end
  %result_local84 = load i64, ptr %result_local, align 8, !dbg !302, !tbaa !9
  %call85 = call i64 @local_place(i64 %result_local84), !dbg !302
  %call86 = call i64 @place_operand(i64 %call85), !dbg !302
  ret i64 %call86, !dbg !302

else82:                                           ; preds = %for.end
  br label %merge83, !dbg !302

merge83:                                          ; preds = %else82
  %call87 = call i64 @safe_const_unit(), !dbg !303
  ret i64 %call87, !dbg !303
}

define i64 @MirBuilder.build_block_expr(i64 %0, i64 %1) !dbg !304 {
entry:
  %self = alloca i64, align 8, !dbg !305
  store i64 %0, ptr %self, align 8, !dbg !305
  %b = alloca i64, align 8, !dbg !305
  store i64 %1, ptr %b, align 8, !dbg !305
  %self1 = load i64, ptr %self, align 8, !dbg !305, !tbaa !9
  %b2 = load i64, ptr %b, align 8, !dbg !305, !tbaa !9
  %call = call i64 @MirBuilder.build_block_stmts(i64 %self1, i64 %b2), !dbg !305
  %b3 = load i64, ptr %b, align 8, !dbg !305, !tbaa !9
  %s.ptr = inttoptr i64 %b3 to ptr, !dbg !305
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !305
  %result = load i64, ptr %field, align 8, !dbg !305
  %match.res = alloca i64, align 8, !dbg !305
  store i64 0, ptr %match.res, align 8, !dbg !305
  %tag = and i64 %result, 255, !dbg !305
  %tag.val = call i64 @Option.Some(), !dbg !305
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !305
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !305

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !311
  ret i64 %match.val, !dbg !311

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %result, 8, !dbg !305
  %self4 = load i64, ptr %self, align 8, !dbg !312, !tbaa !9
  %call5 = call i64 @MirBuilder.build_expr(i64 %self4, i64 %payload), !dbg !312
  ret i64 %call5, !dbg !312

match.next:                                       ; preds = %entry
  %tag.val7 = call i64 @Option.None(), !dbg !312
  %match.cmp8 = icmp eq i64 %tag, %tag.val7, !dbg !312
  br i1 %match.cmp8, label %match.arm6, label %match.end, !dbg !312

match.arm6:                                       ; preds = %match.next
  %call9 = call i64 @safe_const_unit(), !dbg !311
  ret i64 %call9, !dbg !311
}

declare i64 @MirBuilder.resolve_binding(i64, i64)

declare i64 @place_operand(i64)

declare i64 @local_place(i64)

define i64 @MirBuilder.build_short_circuit_and(i64 %0, i64 %1) !dbg !313 {
entry:
  %self = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %self, align 8, !dbg !90
  %e = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %e, align 8, !dbg !90
  %self1 = load i64, ptr %self, align 8, !dbg !321, !tbaa !9
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !321, !tbaa !9
  %call = call i64 @MirBuilder.new_temp(i64 %self1, i64 %TYPE_BOOL), !dbg !321
  %result = alloca i64, align 8, !dbg !321
  store i64 %call, ptr %result, align 8, !dbg !321
    #dbg_declare(ptr %result, !315, !DIExpression(), !322)
  %self2 = load i64, ptr %self, align 8, !dbg !323, !tbaa !9
  %e3 = load i64, ptr %e, align 8, !dbg !323, !tbaa !9
  %s.ptr = inttoptr i64 %e3 to ptr, !dbg !323
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !323
  %left = load i64, ptr %field, align 8, !dbg !323
  %call4 = call i64 @MirBuilder.build_expr(i64 %self2, i64 %left), !dbg !323
  %left5 = alloca i64, align 8, !dbg !323
  store i64 %call4, ptr %left5, align 8, !dbg !323
    #dbg_declare(ptr %left5, !316, !DIExpression(), !324)
  %self6 = load i64, ptr %self, align 8, !dbg !325, !tbaa !9
  %call7 = call i64 @MirBuilder.create_block(i64 %self6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !325
  %rhs_bb = alloca i64, align 8, !dbg !325
  store i64 %call7, ptr %rhs_bb, align 8, !dbg !325
    #dbg_declare(ptr %rhs_bb, !317, !DIExpression(), !326)
  %self8 = load i64, ptr %self, align 8, !dbg !327, !tbaa !9
  %call9 = call i64 @MirBuilder.create_block(i64 %self8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !327
  %merge_bb = alloca i64, align 8, !dbg !327
  store i64 %call9, ptr %merge_bb, align 8, !dbg !327
    #dbg_declare(ptr %merge_bb, !318, !DIExpression(), !328)
  %self10 = load i64, ptr %self, align 8, !dbg !329, !tbaa !9
  %call11 = call i64 @MirBuilder.create_block(i64 %self10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !329
  %false_bb = alloca i64, align 8, !dbg !329
  store i64 %call11, ptr %false_bb, align 8, !dbg !329
    #dbg_declare(ptr %false_bb, !319, !DIExpression(), !330)
  %self12 = load i64, ptr %self, align 8, !dbg !329, !tbaa !9
  %call13 = call i64 @MirBuilder.emit_branch(i64 %self12, i64 %call4, i64 %call7, i64 %call11), !dbg !329
  %self14 = load i64, ptr %self, align 8, !dbg !329, !tbaa !9
  %call15 = call i64 @MirBuilder.switch_to_block(i64 %self14, i64 %call11), !dbg !329
  %self16 = load i64, ptr %self, align 8, !dbg !329, !tbaa !9
  %call17 = call i64 @local_place(i64 %call), !dbg !329
  %call18 = call i64 @safe_const_bool(i64 0), !dbg !329
  %call19 = call i64 @use_operand(i64 %call18), !dbg !329
  %e20 = load i64, ptr %e, align 8, !dbg !329, !tbaa !9
  %s.ptr21 = inttoptr i64 %e20 to ptr, !dbg !329
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !329
  %pos = load i64, ptr %field22, align 8, !dbg !329
  %call23 = call i64 @MirBuilder.emit_assign(i64 %self16, i64 %call17, i64 %call19, i64 %pos), !dbg !329
  %self24 = load i64, ptr %self, align 8, !dbg !329, !tbaa !9
  %call25 = call i64 @MirBuilder.emit_goto(i64 %self24, i64 %call9), !dbg !329
  %self26 = load i64, ptr %self, align 8, !dbg !329, !tbaa !9
  %call27 = call i64 @MirBuilder.switch_to_block(i64 %self26, i64 %call7), !dbg !329
  %self28 = load i64, ptr %self, align 8, !dbg !331, !tbaa !9
  %e29 = load i64, ptr %e, align 8, !dbg !331, !tbaa !9
  %s.ptr30 = inttoptr i64 %e29 to ptr, !dbg !331
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !331
  %right = load i64, ptr %field31, align 8, !dbg !331
  %call32 = call i64 @MirBuilder.build_expr(i64 %self28, i64 %right), !dbg !331
  %right33 = alloca i64, align 8, !dbg !331
  store i64 %call32, ptr %right33, align 8, !dbg !331
    #dbg_declare(ptr %right33, !320, !DIExpression(), !332)
  %self34 = load i64, ptr %self, align 8, !dbg !331, !tbaa !9
  %call35 = call i64 @local_place(i64 %call), !dbg !331
  %call36 = call i64 @use_operand(i64 %call32), !dbg !331
  %e37 = load i64, ptr %e, align 8, !dbg !331, !tbaa !9
  %s.ptr38 = inttoptr i64 %e37 to ptr, !dbg !331
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !331
  %pos40 = load i64, ptr %field39, align 8, !dbg !331
  %call41 = call i64 @MirBuilder.emit_assign(i64 %self34, i64 %call35, i64 %call36, i64 %pos40), !dbg !331
  %self42 = load i64, ptr %self, align 8, !dbg !331, !tbaa !9
  %call43 = call i64 @MirBuilder.emit_goto(i64 %self42, i64 %call9), !dbg !331
  %self44 = load i64, ptr %self, align 8, !dbg !331, !tbaa !9
  %call45 = call i64 @MirBuilder.switch_to_block(i64 %self44, i64 %call9), !dbg !331
  %call46 = call i64 @local_place(i64 %call), !dbg !333
  %call47 = call i64 @place_operand(i64 %call46), !dbg !333
  ret i64 %call47, !dbg !333
}

define i64 @MirBuilder.build_short_circuit_or(i64 %0, i64 %1) !dbg !97 {
entry:
  %self = alloca i64, align 8, !dbg !333
  store i64 %0, ptr %self, align 8, !dbg !333
  %e = alloca i64, align 8, !dbg !333
  store i64 %1, ptr %e, align 8, !dbg !333
  %self1 = load i64, ptr %self, align 8, !dbg !334, !tbaa !9
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !334, !tbaa !9
  %call = call i64 @MirBuilder.new_temp(i64 %self1, i64 %TYPE_BOOL), !dbg !334
  %result = alloca i64, align 8, !dbg !334
  store i64 %call, ptr %result, align 8, !dbg !334
    #dbg_declare(ptr %result, !99, !DIExpression(), !335)
  %self2 = load i64, ptr %self, align 8, !dbg !336, !tbaa !9
  %e3 = load i64, ptr %e, align 8, !dbg !336, !tbaa !9
  %s.ptr = inttoptr i64 %e3 to ptr, !dbg !336
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !336
  %left = load i64, ptr %field, align 8, !dbg !336
  %call4 = call i64 @MirBuilder.build_expr(i64 %self2, i64 %left), !dbg !336
  %left5 = alloca i64, align 8, !dbg !336
  store i64 %call4, ptr %left5, align 8, !dbg !336
    #dbg_declare(ptr %left5, !100, !DIExpression(), !337)
  %self6 = load i64, ptr %self, align 8, !dbg !338, !tbaa !9
  %call7 = call i64 @MirBuilder.create_block(i64 %self6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !338
  %rhs_bb = alloca i64, align 8, !dbg !338
  store i64 %call7, ptr %rhs_bb, align 8, !dbg !338
    #dbg_declare(ptr %rhs_bb, !101, !DIExpression(), !339)
  %self8 = load i64, ptr %self, align 8, !dbg !340, !tbaa !9
  %call9 = call i64 @MirBuilder.create_block(i64 %self8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !340
  %merge_bb = alloca i64, align 8, !dbg !340
  store i64 %call9, ptr %merge_bb, align 8, !dbg !340
    #dbg_declare(ptr %merge_bb, !102, !DIExpression(), !341)
  %self10 = load i64, ptr %self, align 8, !dbg !342, !tbaa !9
  %call11 = call i64 @MirBuilder.create_block(i64 %self10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !342
  %true_bb = alloca i64, align 8, !dbg !342
  store i64 %call11, ptr %true_bb, align 8, !dbg !342
    #dbg_declare(ptr %true_bb, !103, !DIExpression(), !343)
  %self12 = load i64, ptr %self, align 8, !dbg !342, !tbaa !9
  %call13 = call i64 @MirBuilder.emit_branch(i64 %self12, i64 %call4, i64 %call11, i64 %call7), !dbg !342
  %self14 = load i64, ptr %self, align 8, !dbg !342, !tbaa !9
  %call15 = call i64 @MirBuilder.switch_to_block(i64 %self14, i64 %call11), !dbg !342
  %self16 = load i64, ptr %self, align 8, !dbg !342, !tbaa !9
  %call17 = call i64 @local_place(i64 %call), !dbg !342
  %call18 = call i64 @safe_const_bool(i64 1), !dbg !342
  %call19 = call i64 @use_operand(i64 %call18), !dbg !342
  %e20 = load i64, ptr %e, align 8, !dbg !342, !tbaa !9
  %s.ptr21 = inttoptr i64 %e20 to ptr, !dbg !342
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !342
  %pos = load i64, ptr %field22, align 8, !dbg !342
  %call23 = call i64 @MirBuilder.emit_assign(i64 %self16, i64 %call17, i64 %call19, i64 %pos), !dbg !342
  %self24 = load i64, ptr %self, align 8, !dbg !342, !tbaa !9
  %call25 = call i64 @MirBuilder.emit_goto(i64 %self24, i64 %call9), !dbg !342
  %self26 = load i64, ptr %self, align 8, !dbg !342, !tbaa !9
  %call27 = call i64 @MirBuilder.switch_to_block(i64 %self26, i64 %call7), !dbg !342
  %self28 = load i64, ptr %self, align 8, !dbg !344, !tbaa !9
  %e29 = load i64, ptr %e, align 8, !dbg !344, !tbaa !9
  %s.ptr30 = inttoptr i64 %e29 to ptr, !dbg !344
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !344
  %right = load i64, ptr %field31, align 8, !dbg !344
  %call32 = call i64 @MirBuilder.build_expr(i64 %self28, i64 %right), !dbg !344
  %right33 = alloca i64, align 8, !dbg !344
  store i64 %call32, ptr %right33, align 8, !dbg !344
    #dbg_declare(ptr %right33, !104, !DIExpression(), !345)
  %self34 = load i64, ptr %self, align 8, !dbg !344, !tbaa !9
  %call35 = call i64 @local_place(i64 %call), !dbg !344
  %call36 = call i64 @use_operand(i64 %call32), !dbg !344
  %e37 = load i64, ptr %e, align 8, !dbg !344, !tbaa !9
  %s.ptr38 = inttoptr i64 %e37 to ptr, !dbg !344
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !344
  %pos40 = load i64, ptr %field39, align 8, !dbg !344
  %call41 = call i64 @MirBuilder.emit_assign(i64 %self34, i64 %call35, i64 %call36, i64 %pos40), !dbg !344
  %self42 = load i64, ptr %self, align 8, !dbg !344, !tbaa !9
  %call43 = call i64 @MirBuilder.emit_goto(i64 %self42, i64 %call9), !dbg !344
  %self44 = load i64, ptr %self, align 8, !dbg !344, !tbaa !9
  %call45 = call i64 @MirBuilder.switch_to_block(i64 %self44, i64 %call9), !dbg !344
  %call46 = call i64 @local_place(i64 %call), !dbg !96
  %call47 = call i64 @place_operand(i64 %call46), !dbg !96
  ret i64 %call47, !dbg !96
}

declare i64 @MirBuilder.new_temp(i64, i64)

declare i64 @MirBuilder.emit_assign(i64, i64, i64, i64)

declare i64 @MirBuilder.create_block(i64, i64)

declare i64 @MirBuilder.emit_branch(i64, i64, i64, i64)

declare i64 @MirBuilder.switch_to_block(i64, i64)

declare i64 @use_operand(i64)

declare i64 @MirBuilder.emit_goto(i64, i64)

define internal i64 @extract_func_name(i64 %0) !dbg !346 {
entry:
  %e = alloca i64, align 8, !dbg !311
  store i64 %0, ptr %e, align 8, !dbg !311
  %e1 = load i64, ptr %e, align 8, !dbg !311, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !311
  store i64 0, ptr %match.res, align 8, !dbg !311
  %tag = and i64 %e1, 255, !dbg !311
  %match.cmp = icmp eq i64 %tag, 0, !dbg !311
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !311

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !349
  ret i64 %match.val, !dbg !349

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !311
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !350
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !350
  %name = load i64, ptr %field, align 8, !dbg !350
  ret i64 %name, !dbg !350

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 8, !dbg !350
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !350

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %e1, 8, !dbg !350
  %s.ptr6 = inttoptr i64 %payload5 to ptr, !dbg !351
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !351
  %object = load i64, ptr %field7, align 8, !dbg !351
  %call = call i64 @extract_func_name(i64 %object), !dbg !351
  %base = alloca i64, align 8, !dbg !351
  store i64 %call, ptr %base, align 8, !dbg !351
    #dbg_declare(ptr %base, !348, !DIExpression(), !352)
  %concat = call i64 @__vela_string_concat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !353
  %s.ptr8 = inttoptr i64 %payload5 to ptr, !dbg !353
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !353
  %field_name = load i64, ptr %field9, align 8, !dbg !353
  %concat10 = call i64 @__vela_string_concat(i64 %concat, i64 %field_name), !dbg !353
  ret i64 %concat10, !dbg !353

match.next4:                                      ; preds = %match.next
  br label %match.arm11, !dbg !353

match.arm11:                                      ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !349
}

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @MirBuilder.emit_void_call(i64, i64, i64, i64)

declare i64 @MirBuilder.emit_call(i64, i64, i64, i64, i64, i64)

declare i64 @MirBuilder.build_place(i64, i64)

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare i64 @hir_expr_type(i64)

declare i64 @hir_expr_pos(i64)

declare i64 @HirFieldInit.__field_get_value(i64)

declare i64 @MirBuilder.build_block_stmts(i64, i64)

declare i64 @IfHirExpr.__field_get_then_block(i64)

declare i64 @BlockHirExpr.__field_get_result(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @MirBuilder.current_block_terminated(i64)

declare i64 @HirMatchArm.__field_get_pattern(i64)

declare i64 @HirMatchArm.__field_get_pos(i64)

declare i64 @HirMatchArm.__field_get_body(i64)

define i64 @MirBuilder.build_pattern_test(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !354 {
entry:
  %self = alloca i64, align 8, !dbg !303
  store i64 %0, ptr %self, align 8, !dbg !303
  %subject = alloca i64, align 8, !dbg !303
  store i64 %1, ptr %subject, align 8, !dbg !303
  %pat = alloca i64, align 8, !dbg !303
  store i64 %2, ptr %pat, align 8, !dbg !303
  %pos = alloca i64, align 8, !dbg !303
  store i64 %3, ptr %pos, align 8, !dbg !303
  %pat1 = load i64, ptr %pat, align 8, !dbg !303, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !303
  store i64 0, ptr %match.res, align 8, !dbg !303
  %tag = and i64 %pat1, 255, !dbg !303
  %match.cmp = icmp eq i64 %tag, 3, !dbg !303
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !303

match.end:                                        ; preds = %match.next9
  %match.val = load i64, ptr %match.res, align 8, !dbg !359
  ret i64 %match.val, !dbg !359

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %pat1, 8, !dbg !303
  %call = call i64 @safe_const_bool(i64 1), !dbg !360
  ret i64 %call, !dbg !360

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !360
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !360

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %pat1, 8, !dbg !360
  %call6 = call i64 @safe_const_bool(i64 1), !dbg !361
  ret i64 %call6, !dbg !361

match.next4:                                      ; preds = %match.next
  %match.cmp8 = icmp eq i64 %tag, 2, !dbg !361
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !361

match.arm7:                                       ; preds = %match.next4
  %payload10 = ashr i64 %pat1, 8, !dbg !361
  %self11 = load i64, ptr %self, align 8, !dbg !362, !tbaa !9
  %s.ptr = inttoptr i64 %payload10 to ptr, !dbg !362
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !362
  %expr = load i64, ptr %field, align 8, !dbg !362
  %call12 = call i64 @MirBuilder.build_expr(i64 %self11, i64 %expr), !dbg !362
  %lit_op = alloca i64, align 8, !dbg !362
  store i64 %call12, ptr %lit_op, align 8, !dbg !362
    #dbg_declare(ptr %lit_op, !356, !DIExpression(), !363)
  %self13 = load i64, ptr %self, align 8, !dbg !364, !tbaa !9
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !364, !tbaa !9
  %call14 = call i64 @MirBuilder.new_temp(i64 %self13, i64 %TYPE_BOOL), !dbg !364
  %tmp = alloca i64, align 8, !dbg !364
  store i64 %call14, ptr %tmp, align 8, !dbg !364
    #dbg_declare(ptr %tmp, !357, !DIExpression(), !365)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !366
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !366
  store i64 67, ptr %field15, align 8, !dbg !366
  %subject16 = load i64, ptr %subject, align 8, !dbg !366, !tbaa !9
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !366
  store i64 %subject16, ptr %field17, align 8, !dbg !366
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !366
  store i64 %call12, ptr %field18, align 8, !dbg !366
  %TYPE_BOOL19 = load i64, ptr @TYPE_BOOL, align 8, !dbg !366, !tbaa !9
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !366
  store i64 %TYPE_BOOL19, ptr %field20, align 8, !dbg !366
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !366
  %shl = shl i64 %struct.i64, 8, !dbg !366
  %enum = or i64 %shl, 1, !dbg !366
  %rval = alloca i64, align 8, !dbg !366
  store i64 %enum, ptr %rval, align 8, !dbg !366
    #dbg_declare(ptr %rval, !358, !DIExpression(), !367)
  %self21 = load i64, ptr %self, align 8, !dbg !366, !tbaa !9
  %call22 = call i64 @local_place(i64 %call14), !dbg !366
  %pos23 = load i64, ptr %pos, align 8, !dbg !366, !tbaa !9
  %call24 = call i64 @MirBuilder.emit_assign(i64 %self21, i64 %call22, i64 %enum, i64 %pos23), !dbg !366
  %call25 = call i64 @local_place(i64 %call14), !dbg !368
  %call26 = call i64 @place_operand(i64 %call25), !dbg !368
  ret i64 %call26, !dbg !368

match.next9:                                      ; preds = %match.next4
  %match.cmp28 = icmp eq i64 %tag, 1, !dbg !368
  br i1 %match.cmp28, label %match.arm27, label %match.end, !dbg !368

match.arm27:                                      ; preds = %match.next9
  %payload29 = ashr i64 %pat1, 8, !dbg !368
  %call30 = call i64 @safe_const_bool(i64 1), !dbg !359
  ret i64 %call30, !dbg !359
}

define i64 @MirBuilder.bind_pattern(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !306 {
entry:
  %self = alloca i64, align 8, !dbg !359
  store i64 %0, ptr %self, align 8, !dbg !359
  %subject = alloca i64, align 8, !dbg !359
  store i64 %1, ptr %subject, align 8, !dbg !359
  %pat = alloca i64, align 8, !dbg !359
  store i64 %2, ptr %pat, align 8, !dbg !359
  %subject_type = alloca i64, align 8, !dbg !359
  store i64 %3, ptr %subject_type, align 8, !dbg !359
  %pat1 = load i64, ptr %pat, align 8, !dbg !359, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !359
  store i64 0, ptr %match.res, align 8, !dbg !359
  %tag = and i64 %pat1, 255, !dbg !359
  %match.cmp = icmp eq i64 %tag, 0, !dbg !359
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !359

match.end:                                        ; preds = %for.end, %match.next22, %match.arm20, %match.arm16, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !305
  ret i64 %match.val, !dbg !305

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %pat1, 8, !dbg !359
  %self2 = load i64, ptr %self, align 8, !dbg !369, !tbaa !9
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !369
  %name = load i64, ptr %field, align 8, !dbg !369
  %subject_type3 = load i64, ptr %subject_type, align 8, !dbg !369, !tbaa !9
  %call = call i64 @MirBuilder.new_named_local(i64 %self2, i64 %name, i64 %subject_type3, i64 1), !dbg !369
  %lid = alloca i64, align 8, !dbg !369
  store i64 %call, ptr %lid, align 8, !dbg !369
    #dbg_declare(ptr %lid, !308, !DIExpression(), !370)
  %self4 = load i64, ptr %self, align 8, !dbg !369, !tbaa !9
  %s.ptr5 = inttoptr i64 %payload to ptr, !dbg !369
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !369
  %id = load i64, ptr %field6, align 8, !dbg !369
  %call7 = call i64 @MirBuilder.bind(i64 %self4, i64 %id, i64 %call), !dbg !369
  %s.ptr8 = inttoptr i64 %payload to ptr, !dbg !371
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !371
  %pos = load i64, ptr %field9, align 8, !dbg !371
  %pos10 = alloca i64, align 8, !dbg !371
  store i64 %pos, ptr %pos10, align 8, !dbg !371
    #dbg_declare(ptr %pos10, !309, !DIExpression(), !372)
  %self11 = load i64, ptr %self, align 8, !dbg !371, !tbaa !9
  %call12 = call i64 @local_place(i64 %call), !dbg !371
  %subject13 = load i64, ptr %subject, align 8, !dbg !371, !tbaa !9
  %call14 = call i64 @use_operand(i64 %subject13), !dbg !371
  %call15 = call i64 @MirBuilder.emit_assign(i64 %self11, i64 %call12, i64 %call14, i64 %pos), !dbg !371
  store i64 %call15, ptr %match.res, align 8, !dbg !371
  br label %match.end, !dbg !371

match.next:                                       ; preds = %entry
  %match.cmp17 = icmp eq i64 %tag, 3, !dbg !371
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !371

match.arm16:                                      ; preds = %match.next
  %payload19 = ashr i64 %pat1, 8, !dbg !371
  br label %match.end, !dbg !371

match.next18:                                     ; preds = %match.next
  %match.cmp21 = icmp eq i64 %tag, 2, !dbg !371
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !371

match.arm20:                                      ; preds = %match.next18
  %payload23 = ashr i64 %pat1, 8, !dbg !371
  br label %match.end, !dbg !371

match.next22:                                     ; preds = %match.next18
  %match.cmp25 = icmp eq i64 %tag, 1, !dbg !371
  br i1 %match.cmp25, label %match.arm24, label %match.end, !dbg !371

match.arm24:                                      ; preds = %match.next22
  %payload26 = ashr i64 %pat1, 8, !dbg !371
  %s.ptr27 = inttoptr i64 %payload26 to ptr, !dbg !373
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !373
  %inner = load i64, ptr %field28, align 8, !dbg !373
  %call29 = call i64 @List.len(i64 %inner), !dbg !373
  %i = alloca i64, align 8, !dbg !373
  store i64 0, ptr %i, align 8, !dbg !373
  br label %for.cond, !dbg !373

for.cond:                                         ; preds = %for.inc, %match.arm24
  %i30 = load i64, ptr %i, align 8, !dbg !373
  %cmp = icmp slt i64 %i30, %call29, !dbg !373
  br i1 %cmp, label %for.body, label %for.end, !dbg !373

for.body:                                         ; preds = %for.cond
  %s.ptr31 = inttoptr i64 %payload26 to ptr, !dbg !305
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !305
  %inner33 = load i64, ptr %field32, align 8, !dbg !305
  %i34 = load i64, ptr %i, align 8, !dbg !305, !tbaa !9
  %idx = call i64 @List.__index(i64 %inner33, i64 %i34), !dbg !305
  %inner35 = alloca i64, align 8, !dbg !305
  store i64 %idx, ptr %inner35, align 8, !dbg !305
    #dbg_declare(ptr %inner35, !310, !DIExpression(), !374)
  %self36 = load i64, ptr %self, align 8, !dbg !305, !tbaa !9
  %subject37 = load i64, ptr %subject, align 8, !dbg !305, !tbaa !9
  %subject_type38 = load i64, ptr %subject_type, align 8, !dbg !305, !tbaa !9
  %call39 = call i64 @MirBuilder.bind_pattern(i64 %self36, i64 %subject37, i64 %idx, i64 %subject_type38), !dbg !305
  br label %for.inc, !dbg !305

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !305
  %i.next = add i64 %i.cur, 1, !dbg !305
  store i64 %i.next, ptr %i, align 8, !dbg !305
  br label %for.cond, !dbg !305

for.end:                                          ; preds = %for.cond
  br label %match.end, !dbg !305
}

declare i64 @MirBuilder.new_named_local(i64, i64, i64, i64)

declare i64 @MirBuilder.bind(i64, i64, i64)

declare i64 @__vela_string_concat(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/builder_expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "safe_const_int", linkageName: "safe_const_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "c", scope: !2, file: !1, line: 42, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 42, column: 5, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 42, scope: !2)
!14 = !DILocation(line: 43, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "safe_const_bool", linkageName: "safe_const_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17}
!17 = !DILocalVariable(name: "c", scope: !15, file: !1, line: 46, type: !7)
!18 = !DILocation(line: 46, column: 5, scope: !15)
!19 = !DILocation(line: 46, scope: !15)
!20 = !DILocation(line: 47, column: 5, scope: !15)
!21 = distinct !DISubprogram(name: "safe_const_string", linkageName: "safe_const_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23}
!23 = !DILocalVariable(name: "c", scope: !21, file: !1, line: 50, type: !7)
!24 = !DILocation(line: 50, column: 5, scope: !21)
!25 = !DILocation(line: 50, scope: !21)
!26 = !DILocation(line: 51, column: 5, scope: !21)
!27 = distinct !DISubprogram(name: "safe_const_float", linkageName: "safe_const_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "c", scope: !27, file: !1, line: 54, type: !7)
!30 = !DILocation(line: 54, column: 5, scope: !27)
!31 = !DILocation(line: 54, scope: !27)
!32 = !DILocation(line: 55, column: 5, scope: !27)
!33 = distinct !DISubprogram(name: "safe_const_unit", linkageName: "safe_const_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "c", scope: !33, file: !1, line: 58, type: !7)
!36 = !DILocation(line: 58, column: 5, scope: !33)
!37 = !DILocation(line: 58, scope: !33)
!38 = !DILocation(line: 59, column: 5, scope: !33)
!39 = distinct !DISubprogram(name: "MirBuilder.build_expr", linkageName: "MirBuilder.build_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 89, column: 17, scope: !39)
!41 = !DILocation(line: 71, column: 17, scope: !39)
!42 = !DILocation(line: 73, column: 38, scope: !39)
!43 = !DILocation(line: 74, column: 39, scope: !39)
!44 = !DILocation(line: 75, column: 37, scope: !39)
!45 = !DILocation(line: 76, column: 35, scope: !39)
!46 = !DILocation(line: 77, column: 36, scope: !39)
!47 = !DILocation(line: 78, column: 35, scope: !39)
!48 = !DILocation(line: 79, column: 34, scope: !39)
!49 = !DILocation(line: 80, column: 41, scope: !39)
!50 = !DILocation(line: 81, column: 35, scope: !39)
!51 = !DILocation(line: 82, column: 39, scope: !39)
!52 = !DILocation(line: 83, column: 38, scope: !39)
!53 = !DILocation(line: 84, column: 32, scope: !39)
!54 = !DILocation(line: 85, column: 35, scope: !39)
!55 = !DILocation(line: 86, column: 35, scope: !39)
!56 = distinct !DISubprogram(name: "MirBuilder.build_int_lit", linkageName: "MirBuilder.build_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 99, column: 9, scope: !56)
!58 = distinct !DISubprogram(name: "MirBuilder.build_float_lit", linkageName: "MirBuilder.build_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60}
!60 = !DILocalVariable(name: "s", scope: !58, file: !1, line: 104, type: !7)
!61 = !DILocation(line: 104, column: 9, scope: !58)
!62 = !DILocation(line: 104, scope: !58)
!63 = !DILocation(line: 105, column: 9, scope: !58)
!64 = distinct !DISubprogram(name: "MirBuilder.build_string_lit", linkageName: "MirBuilder.build_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 109, column: 9, scope: !64)
!66 = distinct !DISubprogram(name: "MirBuilder.build_bool_lit", linkageName: "MirBuilder.build_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 113, column: 9, scope: !66)
!68 = distinct !DISubprogram(name: "MirBuilder.build_ident", linkageName: "MirBuilder.build_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70}
!70 = !DILocalVariable(name: "lid", scope: !68, file: !1, line: 121, type: !7)
!71 = !DILocation(line: 121, column: 9, scope: !68)
!72 = !DILocation(line: 121, scope: !68)
!73 = !DILocation(line: 122, column: 9, scope: !68)
!74 = distinct !DISubprogram(name: "MirBuilder.build_binary", linkageName: "MirBuilder.build_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78, !79}
!76 = !DILocalVariable(name: "left", scope: !74, file: !1, line: 137, type: !7)
!77 = !DILocalVariable(name: "right", scope: !74, file: !1, line: 138, type: !7)
!78 = !DILocalVariable(name: "tmp", scope: !74, file: !1, line: 139, type: !7)
!79 = !DILocalVariable(name: "rval", scope: !74, file: !1, line: 140, type: !7)
!80 = !DILocation(line: 132, column: 13, scope: !74)
!81 = !DILocation(line: 135, column: 13, scope: !74)
!82 = !DILocation(line: 137, column: 9, scope: !74)
!83 = !DILocation(line: 137, scope: !74)
!84 = !DILocation(line: 138, column: 9, scope: !74)
!85 = !DILocation(line: 138, scope: !74)
!86 = !DILocation(line: 139, column: 9, scope: !74)
!87 = !DILocation(line: 139, scope: !74)
!88 = !DILocation(line: 140, column: 9, scope: !74)
!89 = !DILocation(line: 140, scope: !74)
!90 = !DILocation(line: 147, column: 9, scope: !74)
!91 = distinct !DISubprogram(name: "MirBuilder.build_unary", linkageName: "MirBuilder.build_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95}
!93 = !DILocalVariable(name: "operand", scope: !91, file: !1, line: 195, type: !7)
!94 = !DILocalVariable(name: "tmp", scope: !91, file: !1, line: 196, type: !7)
!95 = !DILocalVariable(name: "rval", scope: !91, file: !1, line: 197, type: !7)
!96 = !DILocation(line: 191, column: 9, scope: !97)
!97 = distinct !DISubprogram(name: "MirBuilder.build_short_circuit_or", linkageName: "MirBuilder.build_short_circuit_or", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101, !102, !103, !104}
!99 = !DILocalVariable(name: "result", scope: !97, file: !1, line: 173, type: !7)
!100 = !DILocalVariable(name: "left", scope: !97, file: !1, line: 174, type: !7)
!101 = !DILocalVariable(name: "rhs_bb", scope: !97, file: !1, line: 175, type: !7)
!102 = !DILocalVariable(name: "merge_bb", scope: !97, file: !1, line: 176, type: !7)
!103 = !DILocalVariable(name: "true_bb", scope: !97, file: !1, line: 177, type: !7)
!104 = !DILocalVariable(name: "right", scope: !97, file: !1, line: 186, type: !7)
!105 = !DILocation(line: 195, column: 9, scope: !91)
!106 = !DILocation(line: 195, scope: !91)
!107 = !DILocation(line: 196, column: 9, scope: !91)
!108 = !DILocation(line: 196, scope: !91)
!109 = !DILocation(line: 197, column: 9, scope: !91)
!110 = !DILocation(line: 197, scope: !91)
!111 = !DILocation(line: 203, column: 9, scope: !91)
!112 = distinct !DISubprogram(name: "MirBuilder.build_call_expr", linkageName: "MirBuilder.build_call_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116, !117, !118, !119}
!114 = !DILocalVariable(name: "func_name", scope: !112, file: !1, line: 211, type: !7)
!115 = !DILocalVariable(name: "args", scope: !112, file: !1, line: 212, type: !7)
!116 = !DILocalVariable(name: "arg", scope: !112, file: !1, line: 214, type: !7)
!117 = !DILocalVariable(name: "arg_op", scope: !112, file: !1, line: 215, type: !7)
!118 = !DILocalVariable(name: "ret_type", scope: !112, file: !1, line: 218, type: !7)
!119 = !DILocalVariable(name: "tmp", scope: !112, file: !1, line: 226, type: !7)
!120 = !DILocation(line: 211, column: 9, scope: !112)
!121 = !DILocation(line: 211, scope: !112)
!122 = !DILocation(line: 212, column: 9, scope: !112)
!123 = !DILocation(line: 212, scope: !112)
!124 = !DILocation(line: 213, column: 9, scope: !112)
!125 = !DILocation(line: 214, column: 13, scope: !112)
!126 = !DILocation(line: 214, scope: !112)
!127 = !DILocation(line: 215, column: 13, scope: !112)
!128 = !DILocation(line: 215, scope: !112)
!129 = !DILocation(line: 218, column: 9, scope: !112)
!130 = !DILocation(line: 218, scope: !112)
!131 = !DILocation(line: 228, column: 17, scope: !112)
!132 = !DILocation(line: 223, column: 17, scope: !112)
!133 = !DILocation(line: 226, column: 17, scope: !112)
!134 = !DILocation(line: 226, scope: !112)
!135 = distinct !DISubprogram(name: "MirBuilder.build_field_access", linkageName: "MirBuilder.build_field_access", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137, !138, !139, !140}
!137 = !DILocalVariable(name: "base", scope: !135, file: !1, line: 238, type: !7)
!138 = !DILocalVariable(name: "projs", scope: !135, file: !1, line: 243, type: !7)
!139 = !DILocalVariable(name: "fp", scope: !135, file: !1, line: 244, type: !7)
!140 = !DILocalVariable(name: "place", scope: !135, file: !1, line: 250, type: !7)
!141 = !DILocation(line: 238, column: 9, scope: !135)
!142 = !DILocation(line: 238, scope: !135)
!143 = !DILocation(line: 243, column: 9, scope: !135)
!144 = !DILocation(line: 243, scope: !135)
!145 = !DILocation(line: 244, column: 9, scope: !135)
!146 = !DILocation(line: 244, scope: !135)
!147 = !DILocation(line: 250, column: 9, scope: !135)
!148 = !DILocation(line: 250, scope: !135)
!149 = !DILocation(line: 251, column: 9, scope: !135)
!150 = distinct !DISubprogram(name: "MirBuilder.build_index_expr", linkageName: "MirBuilder.build_index_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !151)
!151 = !{!152, !153, !154, !155, !156, !157, !158}
!152 = !DILocalVariable(name: "base", scope: !150, file: !1, line: 255, type: !7)
!153 = !DILocalVariable(name: "index_op", scope: !150, file: !1, line: 256, type: !7)
!154 = !DILocalVariable(name: "index_local", scope: !150, file: !1, line: 257, type: !7)
!155 = !DILocalVariable(name: "pos", scope: !150, file: !1, line: 258, type: !7)
!156 = !DILocalVariable(name: "projs", scope: !150, file: !1, line: 262, type: !7)
!157 = !DILocalVariable(name: "ip", scope: !150, file: !1, line: 263, type: !7)
!158 = !DILocalVariable(name: "place", scope: !150, file: !1, line: 268, type: !7)
!159 = !DILocation(line: 255, column: 9, scope: !150)
!160 = !DILocation(line: 255, scope: !150)
!161 = !DILocation(line: 256, column: 9, scope: !150)
!162 = !DILocation(line: 256, scope: !150)
!163 = !DILocation(line: 257, column: 9, scope: !150)
!164 = !DILocation(line: 257, scope: !150)
!165 = !DILocation(line: 258, column: 9, scope: !150)
!166 = !DILocation(line: 258, scope: !150)
!167 = !DILocation(line: 262, column: 9, scope: !150)
!168 = !DILocation(line: 262, scope: !150)
!169 = !DILocation(line: 263, column: 9, scope: !150)
!170 = !DILocation(line: 263, scope: !150)
!171 = !DILocation(line: 268, column: 9, scope: !150)
!172 = !DILocation(line: 268, scope: !150)
!173 = !DILocation(line: 269, column: 9, scope: !150)
!174 = distinct !DISubprogram(name: "MirBuilder.build_struct_lit", linkageName: "MirBuilder.build_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176, !177, !178, !179, !180}
!176 = !DILocalVariable(name: "fields", scope: !174, file: !1, line: 277, type: !7)
!177 = !DILocalVariable(name: "field", scope: !174, file: !1, line: 280, type: !7)
!178 = !DILocalVariable(name: "val", scope: !174, file: !1, line: 281, type: !7)
!179 = !DILocalVariable(name: "tmp", scope: !174, file: !1, line: 284, type: !7)
!180 = !DILocalVariable(name: "rval", scope: !174, file: !1, line: 285, type: !7)
!181 = !DILocation(line: 277, column: 9, scope: !174)
!182 = !DILocation(line: 277, scope: !174)
!183 = !DILocation(line: 278, column: 9, scope: !174)
!184 = !DILocation(line: 280, column: 13, scope: !174)
!185 = !DILocation(line: 280, scope: !174)
!186 = !DILocation(line: 281, column: 13, scope: !174)
!187 = !DILocation(line: 281, scope: !174)
!188 = !DILocation(line: 284, column: 9, scope: !174)
!189 = !DILocation(line: 284, scope: !174)
!190 = !DILocation(line: 285, column: 9, scope: !174)
!191 = !DILocation(line: 285, scope: !174)
!192 = !DILocation(line: 291, column: 9, scope: !174)
!193 = distinct !DISubprogram(name: "MirBuilder.build_array_lit", linkageName: "MirBuilder.build_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196, !197, !198, !199}
!195 = !DILocalVariable(name: "elems", scope: !193, file: !1, line: 295, type: !7)
!196 = !DILocalVariable(name: "elem", scope: !193, file: !1, line: 297, type: !7)
!197 = !DILocalVariable(name: "val", scope: !193, file: !1, line: 298, type: !7)
!198 = !DILocalVariable(name: "tmp", scope: !193, file: !1, line: 301, type: !7)
!199 = !DILocalVariable(name: "rval", scope: !193, file: !1, line: 302, type: !7)
!200 = !DILocation(line: 295, column: 9, scope: !193)
!201 = !DILocation(line: 295, scope: !193)
!202 = !DILocation(line: 296, column: 9, scope: !193)
!203 = !DILocation(line: 297, column: 13, scope: !193)
!204 = !DILocation(line: 297, scope: !193)
!205 = !DILocation(line: 298, column: 13, scope: !193)
!206 = !DILocation(line: 298, scope: !193)
!207 = !DILocation(line: 301, column: 9, scope: !193)
!208 = !DILocation(line: 301, scope: !193)
!209 = !DILocation(line: 302, column: 9, scope: !193)
!210 = !DILocation(line: 302, scope: !193)
!211 = !DILocation(line: 308, column: 9, scope: !193)
!212 = distinct !DISubprogram(name: "MirBuilder.build_if_expr", linkageName: "MirBuilder.build_if_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225}
!214 = !DILocalVariable(name: "cond_op", scope: !212, file: !1, line: 316, type: !7)
!215 = !DILocalVariable(name: "then_bb", scope: !212, file: !1, line: 317, type: !7)
!216 = !DILocalVariable(name: "else_bb", scope: !212, file: !1, line: 318, type: !7)
!217 = !DILocalVariable(name: "merge_bb", scope: !212, file: !1, line: 319, type: !7)
!218 = !DILocalVariable(name: "result_type", scope: !212, file: !1, line: 320, type: !7)
!219 = !DILocalVariable(name: "has_result", scope: !212, file: !1, line: 322, type: !7)
!220 = !DILocalVariable(name: "result_local", scope: !212, file: !1, line: 323, type: !7)
!221 = !DILocalVariable(name: "then_blk", scope: !212, file: !1, line: 338, type: !7)
!222 = !DILocalVariable(name: "then_val", scope: !212, file: !1, line: 342, type: !7)
!223 = !DILocalVariable(name: "else_val", scope: !212, file: !1, line: 362, type: !7)
!224 = !DILocalVariable(name: "nested_val", scope: !212, file: !1, line: 371, type: !7)
!225 = !DILocalVariable(name: "else_val", scope: !212, file: !1, line: 377, type: !7)
!226 = !DILocation(line: 316, column: 9, scope: !212)
!227 = !DILocation(line: 316, scope: !212)
!228 = !DILocation(line: 317, column: 9, scope: !212)
!229 = !DILocation(line: 317, scope: !212)
!230 = !DILocation(line: 318, column: 9, scope: !212)
!231 = !DILocation(line: 318, scope: !212)
!232 = !DILocation(line: 319, column: 9, scope: !212)
!233 = !DILocation(line: 319, scope: !212)
!234 = !DILocation(line: 320, column: 9, scope: !212)
!235 = !DILocation(line: 320, scope: !212)
!236 = !DILocation(line: 322, column: 9, scope: !212)
!237 = !DILocation(line: 322, scope: !212)
!238 = !DILocation(line: 323, column: 9, scope: !212)
!239 = !DILocation(line: 323, scope: !212)
!240 = !DILocation(line: 328, column: 30, scope: !212)
!241 = !DILocation(line: 338, column: 9, scope: !212)
!242 = !DILocation(line: 338, scope: !212)
!243 = !DILocation(line: 327, column: 28, scope: !212)
!244 = !DILocation(line: 342, column: 21, scope: !212)
!245 = !DILocation(line: 342, scope: !212)
!246 = !DILocation(line: 377, column: 25, scope: !212)
!247 = !DILocation(line: 362, column: 37, scope: !212)
!248 = !DILocation(line: 362, scope: !212)
!249 = !DILocation(line: 371, column: 25, scope: !212)
!250 = !DILocation(line: 371, scope: !212)
!251 = !DILocation(line: 377, scope: !212)
!252 = !DILocation(line: 392, column: 13, scope: !212)
!253 = !DILocation(line: 394, column: 9, scope: !212)
!254 = distinct !DISubprogram(name: "MirBuilder.build_match_expr", linkageName: "MirBuilder.build_match_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !255)
!255 = !{!256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269}
!256 = !DILocalVariable(name: "subject_op", scope: !254, file: !1, line: 402, type: !7)
!257 = !DILocalVariable(name: "merge_bb", scope: !254, file: !1, line: 403, type: !7)
!258 = !DILocalVariable(name: "result_type", scope: !254, file: !1, line: 404, type: !7)
!259 = !DILocalVariable(name: "has_result", scope: !254, file: !1, line: 405, type: !7)
!260 = !DILocalVariable(name: "result_local", scope: !254, file: !1, line: 406, type: !7)
!261 = !DILocalVariable(name: "num_arms", scope: !254, file: !1, line: 415, type: !7)
!262 = !DILocalVariable(name: "arm", scope: !254, file: !1, line: 418, type: !7)
!263 = !DILocalVariable(name: "arm_pat", scope: !254, file: !1, line: 419, type: !7)
!264 = !DILocalVariable(name: "arm_pos", scope: !254, file: !1, line: 420, type: !7)
!265 = !DILocalVariable(name: "arm_body", scope: !254, file: !1, line: 421, type: !7)
!266 = !DILocalVariable(name: "body_bb", scope: !254, file: !1, line: 422, type: !7)
!267 = !DILocalVariable(name: "next_bb", scope: !254, file: !1, line: 423, type: !7)
!268 = !DILocalVariable(name: "matches", scope: !254, file: !1, line: 428, type: !7)
!269 = !DILocalVariable(name: "arm_val", scope: !254, file: !1, line: 434, type: !7)
!270 = !DILocation(line: 402, column: 9, scope: !254)
!271 = !DILocation(line: 402, scope: !254)
!272 = !DILocation(line: 403, column: 9, scope: !254)
!273 = !DILocation(line: 403, scope: !254)
!274 = !DILocation(line: 404, column: 9, scope: !254)
!275 = !DILocation(line: 404, scope: !254)
!276 = !DILocation(line: 405, column: 9, scope: !254)
!277 = !DILocation(line: 405, scope: !254)
!278 = !DILocation(line: 406, column: 9, scope: !254)
!279 = !DILocation(line: 406, scope: !254)
!280 = !DILocation(line: 411, column: 30, scope: !254)
!281 = !DILocation(line: 415, column: 9, scope: !254)
!282 = !DILocation(line: 415, scope: !254)
!283 = !DILocation(line: 416, column: 9, scope: !254)
!284 = !DILocation(line: 410, column: 28, scope: !254)
!285 = !DILocation(line: 418, column: 13, scope: !254)
!286 = !DILocation(line: 418, scope: !254)
!287 = !DILocation(line: 419, column: 13, scope: !254)
!288 = !DILocation(line: 419, scope: !254)
!289 = !DILocation(line: 420, column: 13, scope: !254)
!290 = !DILocation(line: 420, scope: !254)
!291 = !DILocation(line: 421, column: 13, scope: !254)
!292 = !DILocation(line: 421, scope: !254)
!293 = !DILocation(line: 422, column: 13, scope: !254)
!294 = !DILocation(line: 422, scope: !254)
!295 = !DILocation(line: 423, column: 13, scope: !254)
!296 = !DILocation(line: 423, scope: !254)
!297 = !DILocation(line: 434, column: 13, scope: !254)
!298 = !DILocation(line: 425, column: 25, scope: !254)
!299 = !DILocation(line: 428, column: 13, scope: !254)
!300 = !DILocation(line: 428, scope: !254)
!301 = !DILocation(line: 434, scope: !254)
!302 = !DILocation(line: 449, column: 13, scope: !254)
!303 = !DILocation(line: 451, column: 9, scope: !254)
!304 = distinct !DISubprogram(name: "MirBuilder.build_block_expr", linkageName: "MirBuilder.build_block_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!305 = !DILocation(line: 498, column: 21, scope: !306)
!306 = distinct !DISubprogram(name: "MirBuilder.bind_pattern", linkageName: "MirBuilder.bind_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !307)
!307 = !{!308, !309, !310}
!308 = !DILocalVariable(name: "lid", scope: !306, file: !1, line: 488, type: !7)
!309 = !DILocalVariable(name: "pos", scope: !306, file: !1, line: 490, type: !7)
!310 = !DILocalVariable(name: "inner", scope: !306, file: !1, line: 498, type: !7)
!311 = !DILocation(line: 516, column: 17, scope: !304)
!312 = !DILocation(line: 513, column: 17, scope: !304)
!313 = distinct !DISubprogram(name: "MirBuilder.build_short_circuit_and", linkageName: "MirBuilder.build_short_circuit_and", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !314)
!314 = !{!315, !316, !317, !318, !319, !320}
!315 = !DILocalVariable(name: "result", scope: !313, file: !1, line: 151, type: !7)
!316 = !DILocalVariable(name: "left", scope: !313, file: !1, line: 152, type: !7)
!317 = !DILocalVariable(name: "rhs_bb", scope: !313, file: !1, line: 153, type: !7)
!318 = !DILocalVariable(name: "merge_bb", scope: !313, file: !1, line: 154, type: !7)
!319 = !DILocalVariable(name: "false_bb", scope: !313, file: !1, line: 156, type: !7)
!320 = !DILocalVariable(name: "right", scope: !313, file: !1, line: 164, type: !7)
!321 = !DILocation(line: 151, column: 9, scope: !313)
!322 = !DILocation(line: 151, scope: !313)
!323 = !DILocation(line: 152, column: 9, scope: !313)
!324 = !DILocation(line: 152, scope: !313)
!325 = !DILocation(line: 153, column: 9, scope: !313)
!326 = !DILocation(line: 153, scope: !313)
!327 = !DILocation(line: 154, column: 9, scope: !313)
!328 = !DILocation(line: 154, scope: !313)
!329 = !DILocation(line: 156, column: 9, scope: !313)
!330 = !DILocation(line: 156, scope: !313)
!331 = !DILocation(line: 164, column: 9, scope: !313)
!332 = !DILocation(line: 164, scope: !313)
!333 = !DILocation(line: 169, column: 9, scope: !313)
!334 = !DILocation(line: 173, column: 9, scope: !97)
!335 = !DILocation(line: 173, scope: !97)
!336 = !DILocation(line: 174, column: 9, scope: !97)
!337 = !DILocation(line: 174, scope: !97)
!338 = !DILocation(line: 175, column: 9, scope: !97)
!339 = !DILocation(line: 175, scope: !97)
!340 = !DILocation(line: 176, column: 9, scope: !97)
!341 = !DILocation(line: 176, scope: !97)
!342 = !DILocation(line: 177, column: 9, scope: !97)
!343 = !DILocation(line: 177, scope: !97)
!344 = !DILocation(line: 186, column: 9, scope: !97)
!345 = !DILocation(line: 186, scope: !97)
!346 = distinct !DISubprogram(name: "extract_func_name", linkageName: "extract_func_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !347)
!347 = !{!348}
!348 = !DILocalVariable(name: "base", scope: !346, file: !1, line: 532, type: !7)
!349 = !DILocation(line: 536, column: 13, scope: !346)
!350 = !DILocation(line: 529, column: 13, scope: !346)
!351 = !DILocation(line: 532, column: 13, scope: !346)
!352 = !DILocation(line: 532, scope: !346)
!353 = !DILocation(line: 533, column: 13, scope: !346)
!354 = distinct !DISubprogram(name: "MirBuilder.build_pattern_test", linkageName: "MirBuilder.build_pattern_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !355)
!355 = !{!356, !357, !358}
!356 = !DILocalVariable(name: "lit_op", scope: !354, file: !1, line: 465, type: !7)
!357 = !DILocalVariable(name: "tmp", scope: !354, file: !1, line: 466, type: !7)
!358 = !DILocalVariable(name: "rval", scope: !354, file: !1, line: 467, type: !7)
!359 = !DILocation(line: 478, column: 17, scope: !354)
!360 = !DILocation(line: 458, column: 17, scope: !354)
!361 = !DILocation(line: 462, column: 17, scope: !354)
!362 = !DILocation(line: 465, column: 17, scope: !354)
!363 = !DILocation(line: 465, scope: !354)
!364 = !DILocation(line: 466, column: 17, scope: !354)
!365 = !DILocation(line: 466, scope: !354)
!366 = !DILocation(line: 467, column: 17, scope: !354)
!367 = !DILocation(line: 467, scope: !354)
!368 = !DILocation(line: 474, column: 17, scope: !354)
!369 = !DILocation(line: 488, column: 17, scope: !306)
!370 = !DILocation(line: 488, scope: !306)
!371 = !DILocation(line: 490, column: 17, scope: !306)
!372 = !DILocation(line: 490, scope: !306)
!373 = !DILocation(line: 497, column: 17, scope: !306)
!374 = !DILocation(line: 498, scope: !306)
