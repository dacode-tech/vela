; ModuleID = 'bootstrap/stage2/src/mir/builder_expr.vl'
source_filename = "bootstrap/stage2/src/mir/builder_expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%HirExpr = type { i8, i64 }
%Type = type { i8, i64 }
%HirPattern = type { i8, i64 }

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

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare ptr @__vela_i64_to_string(i64)

define internal ptr @safe_const_int(i64 %0) !dbg !2 {
entry:
  %value = alloca i64, align 8
  store i64 %0, ptr %value, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !8
  %tag = call i64 @MirConstKind.Int(), !dbg !8
  %value1 = load i64, ptr %value, align 8, !dbg !8
  %shl = shl i64 %value1, 8, !dbg !8
  %enum = or i64 %shl, %tag, !dbg !8
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !8
  store i64 %enum, ptr %field, align 8, !dbg !8
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !8
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !8
  store i64 %TYPE_I64, ptr %field2, align 8, !dbg !8
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !8
  %c = alloca i64, align 8, !dbg !8
  store i64 %struct.i64, ptr %c, align 8, !dbg !8
    #dbg_declare(ptr %c, !6, !DIExpression(), !9)
  %enum.ptr = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !10
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !10
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10
}

declare noalias ptr @malloc(i32)

declare i64 @MirConstKind.Int()

declare ptr @MirOp.Constant(i64)

define internal ptr @safe_const_bool(i1 %0) !dbg !11 {
entry:
  %value = alloca i64, align 8, !dbg !10
  %p.nat = zext i1 %0 to i64, !dbg !10
  store i64 %p.nat, ptr %value, align 8, !dbg !10
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !14
  %tag = call i64 @MirConstKind.Bool(), !dbg !14
  %value1 = load i64, ptr %value, align 8, !dbg !14
  %shl = shl i64 %value1, 8, !dbg !14
  %enum = or i64 %shl, %tag, !dbg !14
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !14
  store i64 %enum, ptr %field, align 8, !dbg !14
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !14
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !14
  store i64 %TYPE_BOOL, ptr %field2, align 8, !dbg !14
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !14
  %c = alloca i64, align 8, !dbg !14
  store i64 %struct.i64, ptr %c, align 8, !dbg !14
    #dbg_declare(ptr %c, !13, !DIExpression(), !15)
  %enum.ptr = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !16
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !16
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16
}

declare i64 @MirConstKind.Bool()

define internal ptr @safe_const_string(ptr %0) !dbg !17 {
entry:
  %value = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %value, align 8, !dbg !16
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %tag = call i64 @MirConstKind.Str(), !dbg !20
  %value1 = load ptr, ptr %value, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %value1 to i64, !dbg !20
  %shl = shl i64 %v.i64, 8, !dbg !20
  %enum = or i64 %shl, %tag, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !20
  store i64 %enum, ptr %field, align 8, !dbg !20
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !20
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !20
  store i64 %TYPE_STRING, ptr %field2, align 8, !dbg !20
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !20
  %c = alloca i64, align 8, !dbg !20
  store i64 %struct.i64, ptr %c, align 8, !dbg !20
    #dbg_declare(ptr %c, !19, !DIExpression(), !21)
  %enum.ptr = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !22
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !22
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !22
  ret ptr %ret.ptr, !dbg !22
}

declare i64 @MirConstKind.Str()

define internal ptr @safe_const_float(ptr %0) !dbg !23 {
entry:
  %value = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %value, align 8, !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %tag = call i64 @MirConstKind.Float(), !dbg !26
  %value1 = load ptr, ptr %value, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %value1 to i64, !dbg !26
  %shl = shl i64 %v.i64, 8, !dbg !26
  %enum = or i64 %shl, %tag, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %enum, ptr %field, align 8, !dbg !26
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !26
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 %TYPE_F64, ptr %field2, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  %c = alloca i64, align 8, !dbg !26
  store i64 %struct.i64, ptr %c, align 8, !dbg !26
    #dbg_declare(ptr %c, !25, !DIExpression(), !27)
  %enum.ptr = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !28
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !28
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28
}

declare i64 @MirConstKind.Float()

define internal ptr @safe_const_unit() !dbg !29 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %etag = call i64 @MirConstKind.Unit(), !dbg !32
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %etag, ptr %field, align 8, !dbg !32
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !32
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %TYPE_VOID, ptr %field1, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  %c = alloca i64, align 8, !dbg !32
  store i64 %struct.i64, ptr %c, align 8, !dbg !32
    #dbg_declare(ptr %c, !31, !DIExpression(), !33)
  %enum.ptr = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !34
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !34
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !34
  ret ptr %ret.ptr, !dbg !34
}

declare i64 @MirConstKind.Unit()

define ptr @MirBuilder.build_expr(ptr %0, ptr %1) !dbg !35 {
entry:
  %self = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %self, align 8, !dbg !34
  %e = alloca ptr, align 8, !dbg !34
  store ptr %1, ptr %e, align 8, !dbg !34
  %e1 = load ptr, ptr %e, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !34
  %match.res = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  %is.null = icmp eq i64 %v.i64, 0, !dbg !34
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !34

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !34
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !34
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !34
  br label %tag.done, !dbg !34

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !34
  br label %tag.done, !dbg !34

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !34
  %ctor.ptr = call ptr @HirExpr.IntLit(), !dbg !34
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !34
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !34
  %ctag = zext i8 %ctag.i8 to i64, !dbg !34
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !34
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !34

match.end:                                        ; preds = %match.next205
  %match.val = load i64, ptr %match.res, align 8, !dbg !36
  %ret.ptr225 = inttoptr i64 %match.val to ptr, !dbg !36
  ret ptr %ret.ptr225, !dbg !36

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !34
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !34
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !34
  %self2 = load i64, ptr %self, align 8, !dbg !37
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !37
  %a.ptr3 = inttoptr i64 %payload to ptr, !dbg !37
  %call = call i64 @MirBuilder.build_int_lit(ptr %a.ptr, ptr %a.ptr3), !dbg !37
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !37
  ret ptr %ret.ptr, !dbg !37

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @HirExpr.FloatLit(), !dbg !37
  %ctag.ptr6 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !37
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !37
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !37
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !37
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !37

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !37
  %pay.ptr12 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr211, i32 0, i32 1, !dbg !37
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !37
  %self14 = load i64, ptr %self, align 8, !dbg !38
  %a.ptr15 = inttoptr i64 %self14 to ptr, !dbg !38
  %a.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !38
  %call17 = call i64 @MirBuilder.build_float_lit(ptr %a.ptr15, ptr %a.ptr16), !dbg !38
  %ret.ptr18 = inttoptr i64 %call17 to ptr, !dbg !38
  ret ptr %ret.ptr18, !dbg !38

match.next10:                                     ; preds = %match.next
  %ctor.ptr20 = call ptr @HirExpr.StringLit(), !dbg !38
  %ctag.ptr21 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr20, i32 0, i32 0, !dbg !38
  %ctag.i822 = load i8, ptr %ctag.ptr21, align 1, !dbg !38
  %ctag23 = zext i8 %ctag.i822 to i64, !dbg !38
  %match.cmp24 = icmp eq i64 %tag, %ctag23, !dbg !38
  br i1 %match.cmp24, label %match.arm19, label %match.next25, !dbg !38

match.arm19:                                      ; preds = %match.next10
  %subj.ptr226 = inttoptr i64 %v.i64 to ptr, !dbg !38
  %pay.ptr27 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr226, i32 0, i32 1, !dbg !38
  %payload28 = load i64, ptr %pay.ptr27, align 8, !dbg !38
  %self29 = load i64, ptr %self, align 8, !dbg !39
  %a.ptr30 = inttoptr i64 %self29 to ptr, !dbg !39
  %a.ptr31 = inttoptr i64 %payload28 to ptr, !dbg !39
  %call32 = call i64 @MirBuilder.build_string_lit(ptr %a.ptr30, ptr %a.ptr31), !dbg !39
  %ret.ptr33 = inttoptr i64 %call32 to ptr, !dbg !39
  ret ptr %ret.ptr33, !dbg !39

match.next25:                                     ; preds = %match.next10
  %ctor.ptr35 = call ptr @HirExpr.BoolLit(), !dbg !39
  %ctag.ptr36 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr35, i32 0, i32 0, !dbg !39
  %ctag.i837 = load i8, ptr %ctag.ptr36, align 1, !dbg !39
  %ctag38 = zext i8 %ctag.i837 to i64, !dbg !39
  %match.cmp39 = icmp eq i64 %tag, %ctag38, !dbg !39
  br i1 %match.cmp39, label %match.arm34, label %match.next40, !dbg !39

match.arm34:                                      ; preds = %match.next25
  %subj.ptr241 = inttoptr i64 %v.i64 to ptr, !dbg !39
  %pay.ptr42 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr241, i32 0, i32 1, !dbg !39
  %payload43 = load i64, ptr %pay.ptr42, align 8, !dbg !39
  %self44 = load i64, ptr %self, align 8, !dbg !40
  %a.ptr45 = inttoptr i64 %self44 to ptr, !dbg !40
  %a.ptr46 = inttoptr i64 %payload43 to ptr, !dbg !40
  %call47 = call i64 @MirBuilder.build_bool_lit(ptr %a.ptr45, ptr %a.ptr46), !dbg !40
  %ret.ptr48 = inttoptr i64 %call47 to ptr, !dbg !40
  ret ptr %ret.ptr48, !dbg !40

match.next40:                                     ; preds = %match.next25
  %ctor.ptr50 = call ptr @HirExpr.Ident(), !dbg !40
  %ctag.ptr51 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr50, i32 0, i32 0, !dbg !40
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !40
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !40
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !40
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !40

match.arm49:                                      ; preds = %match.next40
  %subj.ptr256 = inttoptr i64 %v.i64 to ptr, !dbg !40
  %pay.ptr57 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr256, i32 0, i32 1, !dbg !40
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !40
  %self59 = load i64, ptr %self, align 8, !dbg !41
  %a.ptr60 = inttoptr i64 %self59 to ptr, !dbg !41
  %a.ptr61 = inttoptr i64 %payload58 to ptr, !dbg !41
  %call62 = call i64 @MirBuilder.build_ident(ptr %a.ptr60, ptr %a.ptr61), !dbg !41
  %ret.ptr63 = inttoptr i64 %call62 to ptr, !dbg !41
  ret ptr %ret.ptr63, !dbg !41

match.next55:                                     ; preds = %match.next40
  %ctor.ptr65 = call ptr @HirExpr.Binary(), !dbg !41
  %ctag.ptr66 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr65, i32 0, i32 0, !dbg !41
  %ctag.i867 = load i8, ptr %ctag.ptr66, align 1, !dbg !41
  %ctag68 = zext i8 %ctag.i867 to i64, !dbg !41
  %match.cmp69 = icmp eq i64 %tag, %ctag68, !dbg !41
  br i1 %match.cmp69, label %match.arm64, label %match.next70, !dbg !41

match.arm64:                                      ; preds = %match.next55
  %subj.ptr271 = inttoptr i64 %v.i64 to ptr, !dbg !41
  %pay.ptr72 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr271, i32 0, i32 1, !dbg !41
  %payload73 = load i64, ptr %pay.ptr72, align 8, !dbg !41
  %self74 = load i64, ptr %self, align 8, !dbg !42
  %a.ptr75 = inttoptr i64 %self74 to ptr, !dbg !42
  %a.ptr76 = inttoptr i64 %payload73 to ptr, !dbg !42
  %call77 = call i64 @MirBuilder.build_binary(ptr %a.ptr75, ptr %a.ptr76), !dbg !42
  %ret.ptr78 = inttoptr i64 %call77 to ptr, !dbg !42
  ret ptr %ret.ptr78, !dbg !42

match.next70:                                     ; preds = %match.next55
  %ctor.ptr80 = call ptr @HirExpr.Unary(), !dbg !42
  %ctag.ptr81 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr80, i32 0, i32 0, !dbg !42
  %ctag.i882 = load i8, ptr %ctag.ptr81, align 1, !dbg !42
  %ctag83 = zext i8 %ctag.i882 to i64, !dbg !42
  %match.cmp84 = icmp eq i64 %tag, %ctag83, !dbg !42
  br i1 %match.cmp84, label %match.arm79, label %match.next85, !dbg !42

match.arm79:                                      ; preds = %match.next70
  %subj.ptr286 = inttoptr i64 %v.i64 to ptr, !dbg !42
  %pay.ptr87 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr286, i32 0, i32 1, !dbg !42
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !42
  %self89 = load i64, ptr %self, align 8, !dbg !43
  %a.ptr90 = inttoptr i64 %self89 to ptr, !dbg !43
  %a.ptr91 = inttoptr i64 %payload88 to ptr, !dbg !43
  %call92 = call i64 @MirBuilder.build_unary(ptr %a.ptr90, ptr %a.ptr91), !dbg !43
  %ret.ptr93 = inttoptr i64 %call92 to ptr, !dbg !43
  ret ptr %ret.ptr93, !dbg !43

match.next85:                                     ; preds = %match.next70
  %ctor.ptr95 = call ptr @HirExpr.Call(), !dbg !43
  %ctag.ptr96 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr95, i32 0, i32 0, !dbg !43
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !43
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !43
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !43
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !43

match.arm94:                                      ; preds = %match.next85
  %subj.ptr2101 = inttoptr i64 %v.i64 to ptr, !dbg !43
  %pay.ptr102 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2101, i32 0, i32 1, !dbg !43
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !43
  %self104 = load i64, ptr %self, align 8, !dbg !44
  %a.ptr105 = inttoptr i64 %self104 to ptr, !dbg !44
  %a.ptr106 = inttoptr i64 %payload103 to ptr, !dbg !44
  %call107 = call i64 @MirBuilder.build_call_expr(ptr %a.ptr105, ptr %a.ptr106), !dbg !44
  %ret.ptr108 = inttoptr i64 %call107 to ptr, !dbg !44
  ret ptr %ret.ptr108, !dbg !44

match.next100:                                    ; preds = %match.next85
  %ctor.ptr110 = call ptr @HirExpr.FieldAccess(), !dbg !44
  %ctag.ptr111 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr110, i32 0, i32 0, !dbg !44
  %ctag.i8112 = load i8, ptr %ctag.ptr111, align 1, !dbg !44
  %ctag113 = zext i8 %ctag.i8112 to i64, !dbg !44
  %match.cmp114 = icmp eq i64 %tag, %ctag113, !dbg !44
  br i1 %match.cmp114, label %match.arm109, label %match.next115, !dbg !44

match.arm109:                                     ; preds = %match.next100
  %subj.ptr2116 = inttoptr i64 %v.i64 to ptr, !dbg !44
  %pay.ptr117 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2116, i32 0, i32 1, !dbg !44
  %payload118 = load i64, ptr %pay.ptr117, align 8, !dbg !44
  %self119 = load i64, ptr %self, align 8, !dbg !45
  %a.ptr120 = inttoptr i64 %self119 to ptr, !dbg !45
  %a.ptr121 = inttoptr i64 %payload118 to ptr, !dbg !45
  %call122 = call i64 @MirBuilder.build_field_access(ptr %a.ptr120, ptr %a.ptr121), !dbg !45
  %ret.ptr123 = inttoptr i64 %call122 to ptr, !dbg !45
  ret ptr %ret.ptr123, !dbg !45

match.next115:                                    ; preds = %match.next100
  %ctor.ptr125 = call ptr @HirExpr.Index(), !dbg !45
  %ctag.ptr126 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr125, i32 0, i32 0, !dbg !45
  %ctag.i8127 = load i8, ptr %ctag.ptr126, align 1, !dbg !45
  %ctag128 = zext i8 %ctag.i8127 to i64, !dbg !45
  %match.cmp129 = icmp eq i64 %tag, %ctag128, !dbg !45
  br i1 %match.cmp129, label %match.arm124, label %match.next130, !dbg !45

match.arm124:                                     ; preds = %match.next115
  %subj.ptr2131 = inttoptr i64 %v.i64 to ptr, !dbg !45
  %pay.ptr132 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2131, i32 0, i32 1, !dbg !45
  %payload133 = load i64, ptr %pay.ptr132, align 8, !dbg !45
  %self134 = load i64, ptr %self, align 8, !dbg !46
  %a.ptr135 = inttoptr i64 %self134 to ptr, !dbg !46
  %a.ptr136 = inttoptr i64 %payload133 to ptr, !dbg !46
  %call137 = call i64 @MirBuilder.build_index_expr(ptr %a.ptr135, ptr %a.ptr136), !dbg !46
  %ret.ptr138 = inttoptr i64 %call137 to ptr, !dbg !46
  ret ptr %ret.ptr138, !dbg !46

match.next130:                                    ; preds = %match.next115
  %ctor.ptr140 = call ptr @HirExpr.StructLit(), !dbg !46
  %ctag.ptr141 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr140, i32 0, i32 0, !dbg !46
  %ctag.i8142 = load i8, ptr %ctag.ptr141, align 1, !dbg !46
  %ctag143 = zext i8 %ctag.i8142 to i64, !dbg !46
  %match.cmp144 = icmp eq i64 %tag, %ctag143, !dbg !46
  br i1 %match.cmp144, label %match.arm139, label %match.next145, !dbg !46

match.arm139:                                     ; preds = %match.next130
  %subj.ptr2146 = inttoptr i64 %v.i64 to ptr, !dbg !46
  %pay.ptr147 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2146, i32 0, i32 1, !dbg !46
  %payload148 = load i64, ptr %pay.ptr147, align 8, !dbg !46
  %self149 = load i64, ptr %self, align 8, !dbg !47
  %a.ptr150 = inttoptr i64 %self149 to ptr, !dbg !47
  %a.ptr151 = inttoptr i64 %payload148 to ptr, !dbg !47
  %call152 = call i64 @MirBuilder.build_struct_lit(ptr %a.ptr150, ptr %a.ptr151), !dbg !47
  %ret.ptr153 = inttoptr i64 %call152 to ptr, !dbg !47
  ret ptr %ret.ptr153, !dbg !47

match.next145:                                    ; preds = %match.next130
  %ctor.ptr155 = call ptr @HirExpr.ArrayLit(), !dbg !47
  %ctag.ptr156 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr155, i32 0, i32 0, !dbg !47
  %ctag.i8157 = load i8, ptr %ctag.ptr156, align 1, !dbg !47
  %ctag158 = zext i8 %ctag.i8157 to i64, !dbg !47
  %match.cmp159 = icmp eq i64 %tag, %ctag158, !dbg !47
  br i1 %match.cmp159, label %match.arm154, label %match.next160, !dbg !47

match.arm154:                                     ; preds = %match.next145
  %subj.ptr2161 = inttoptr i64 %v.i64 to ptr, !dbg !47
  %pay.ptr162 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2161, i32 0, i32 1, !dbg !47
  %payload163 = load i64, ptr %pay.ptr162, align 8, !dbg !47
  %self164 = load i64, ptr %self, align 8, !dbg !48
  %a.ptr165 = inttoptr i64 %self164 to ptr, !dbg !48
  %a.ptr166 = inttoptr i64 %payload163 to ptr, !dbg !48
  %call167 = call i64 @MirBuilder.build_array_lit(ptr %a.ptr165, ptr %a.ptr166), !dbg !48
  %ret.ptr168 = inttoptr i64 %call167 to ptr, !dbg !48
  ret ptr %ret.ptr168, !dbg !48

match.next160:                                    ; preds = %match.next145
  %ctor.ptr170 = call ptr @HirExpr.If(), !dbg !48
  %ctag.ptr171 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr170, i32 0, i32 0, !dbg !48
  %ctag.i8172 = load i8, ptr %ctag.ptr171, align 1, !dbg !48
  %ctag173 = zext i8 %ctag.i8172 to i64, !dbg !48
  %match.cmp174 = icmp eq i64 %tag, %ctag173, !dbg !48
  br i1 %match.cmp174, label %match.arm169, label %match.next175, !dbg !48

match.arm169:                                     ; preds = %match.next160
  %subj.ptr2176 = inttoptr i64 %v.i64 to ptr, !dbg !48
  %pay.ptr177 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2176, i32 0, i32 1, !dbg !48
  %payload178 = load i64, ptr %pay.ptr177, align 8, !dbg !48
  %self179 = load i64, ptr %self, align 8, !dbg !49
  %a.ptr180 = inttoptr i64 %self179 to ptr, !dbg !49
  %a.ptr181 = inttoptr i64 %payload178 to ptr, !dbg !49
  %call182 = call i64 @MirBuilder.build_if_expr(ptr %a.ptr180, ptr %a.ptr181), !dbg !49
  %ret.ptr183 = inttoptr i64 %call182 to ptr, !dbg !49
  ret ptr %ret.ptr183, !dbg !49

match.next175:                                    ; preds = %match.next160
  %ctor.ptr185 = call ptr @HirExpr.Match(), !dbg !49
  %ctag.ptr186 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr185, i32 0, i32 0, !dbg !49
  %ctag.i8187 = load i8, ptr %ctag.ptr186, align 1, !dbg !49
  %ctag188 = zext i8 %ctag.i8187 to i64, !dbg !49
  %match.cmp189 = icmp eq i64 %tag, %ctag188, !dbg !49
  br i1 %match.cmp189, label %match.arm184, label %match.next190, !dbg !49

match.arm184:                                     ; preds = %match.next175
  %subj.ptr2191 = inttoptr i64 %v.i64 to ptr, !dbg !49
  %pay.ptr192 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2191, i32 0, i32 1, !dbg !49
  %payload193 = load i64, ptr %pay.ptr192, align 8, !dbg !49
  %self194 = load i64, ptr %self, align 8, !dbg !50
  %a.ptr195 = inttoptr i64 %self194 to ptr, !dbg !50
  %a.ptr196 = inttoptr i64 %payload193 to ptr, !dbg !50
  %call197 = call i64 @MirBuilder.build_match_expr(ptr %a.ptr195, ptr %a.ptr196), !dbg !50
  %ret.ptr198 = inttoptr i64 %call197 to ptr, !dbg !50
  ret ptr %ret.ptr198, !dbg !50

match.next190:                                    ; preds = %match.next175
  %ctor.ptr200 = call ptr @HirExpr.Block(), !dbg !50
  %ctag.ptr201 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr200, i32 0, i32 0, !dbg !50
  %ctag.i8202 = load i8, ptr %ctag.ptr201, align 1, !dbg !50
  %ctag203 = zext i8 %ctag.i8202 to i64, !dbg !50
  %match.cmp204 = icmp eq i64 %tag, %ctag203, !dbg !50
  br i1 %match.cmp204, label %match.arm199, label %match.next205, !dbg !50

match.arm199:                                     ; preds = %match.next190
  %subj.ptr2206 = inttoptr i64 %v.i64 to ptr, !dbg !50
  %pay.ptr207 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2206, i32 0, i32 1, !dbg !50
  %payload208 = load i64, ptr %pay.ptr207, align 8, !dbg !50
  %self209 = load i64, ptr %self, align 8, !dbg !51
  %a.ptr210 = inttoptr i64 %self209 to ptr, !dbg !51
  %a.ptr211 = inttoptr i64 %payload208 to ptr, !dbg !51
  %call212 = call i64 @MirBuilder.build_block_expr(ptr %a.ptr210, ptr %a.ptr211), !dbg !51
  %ret.ptr213 = inttoptr i64 %call212 to ptr, !dbg !51
  ret ptr %ret.ptr213, !dbg !51

match.next205:                                    ; preds = %match.next190
  %ctor.ptr215 = call ptr @HirExpr.Closure(), !dbg !51
  %ctag.ptr216 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr215, i32 0, i32 0, !dbg !51
  %ctag.i8217 = load i8, ptr %ctag.ptr216, align 1, !dbg !51
  %ctag218 = zext i8 %ctag.i8217 to i64, !dbg !51
  %match.cmp219 = icmp eq i64 %tag, %ctag218, !dbg !51
  br i1 %match.cmp219, label %match.arm214, label %match.end, !dbg !51

match.arm214:                                     ; preds = %match.next205
  %subj.ptr2220 = inttoptr i64 %v.i64 to ptr, !dbg !51
  %pay.ptr221 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2220, i32 0, i32 1, !dbg !51
  %payload222 = load i64, ptr %pay.ptr221, align 8, !dbg !51
  %call223 = call ptr @safe_const_unit(), !dbg !36
  %r.nat = ptrtoint ptr %call223 to i64, !dbg !36
  %ret.ptr224 = inttoptr i64 %r.nat to ptr, !dbg !36
  ret ptr %ret.ptr224, !dbg !36
}

declare ptr @HirExpr.IntLit(i64)

define i64 @MirBuilder.build_int_lit(ptr %0, ptr %1) !dbg !52 {
entry:
  %self = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %self, align 8, !dbg !36
  %e = alloca ptr, align 8, !dbg !36
  store ptr %1, ptr %e, align 8, !dbg !36
  %e1 = load i64, ptr %e, align 8, !dbg !53
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !53
  %fget = call i64 @IntLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !53
  %call = call ptr @safe_const_int(i64 %fget), !dbg !53
  %r.nat = ptrtoint ptr %call to i64, !dbg !53
  ret i64 %r.nat, !dbg !53
}

declare ptr @HirExpr.FloatLit(i64)

define i64 @MirBuilder.build_float_lit(ptr %0, ptr %1) !dbg !54 {
entry:
  %self = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %self, align 8, !dbg !53
  %e = alloca ptr, align 8, !dbg !53
  store ptr %1, ptr %e, align 8, !dbg !53
  %e1 = load i64, ptr %e, align 8, !dbg !57
  %field = call i64 @FloatLitHirExpr.__field_get_value(i64 %e1), !dbg !57
  %s = alloca i64, align 8, !dbg !57
  store i64 %field, ptr %s, align 8, !dbg !57
    #dbg_declare(ptr %s, !56, !DIExpression(), !58)
  %a.ptr = inttoptr i64 %field to ptr, !dbg !59
  %call = call ptr @safe_const_float(ptr %a.ptr), !dbg !59
  %r.nat = ptrtoint ptr %call to i64, !dbg !59
  ret i64 %r.nat, !dbg !59
}

declare ptr @HirExpr.StringLit(i64)

define i64 @MirBuilder.build_string_lit(ptr %0, ptr %1) !dbg !60 {
entry:
  %self = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %self, align 8, !dbg !59
  %e = alloca ptr, align 8, !dbg !59
  store ptr %1, ptr %e, align 8, !dbg !59
  %e1 = load i64, ptr %e, align 8, !dbg !61
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !61
  %fget = call i64 @StringLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !61
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !61
  %call = call ptr @safe_const_string(ptr %a.ptr), !dbg !61
  %r.nat = ptrtoint ptr %call to i64, !dbg !61
  ret i64 %r.nat, !dbg !61
}

declare ptr @HirExpr.BoolLit(i64)

define i64 @MirBuilder.build_bool_lit(ptr %0, ptr %1) !dbg !62 {
entry:
  %self = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %self, align 8, !dbg !61
  %e = alloca ptr, align 8, !dbg !61
  store ptr %1, ptr %e, align 8, !dbg !61
  %e1 = load i64, ptr %e, align 8, !dbg !63
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !63
  %fget = call i64 @BoolLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !63
  %a.i1 = trunc i64 %fget to i1, !dbg !63
  %call = call ptr @safe_const_bool(i1 %a.i1), !dbg !63
  %r.nat = ptrtoint ptr %call to i64, !dbg !63
  ret i64 %r.nat, !dbg !63
}

declare ptr @HirExpr.Ident(i64)

define i64 @MirBuilder.build_ident(ptr %0, ptr %1) !dbg !64 {
entry:
  %self = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %self, align 8, !dbg !63
  %e = alloca ptr, align 8, !dbg !63
  store ptr %1, ptr %e, align 8, !dbg !63
  %self1 = load i64, ptr %self, align 8, !dbg !67
  %e2 = load i64, ptr %e, align 8, !dbg !67
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !67
  %fget = call i64 @IdentHirExpr.__field_get_id(ptr %xm.ptr), !dbg !67
  %call = call i64 @MirBuilder.resolve_binding(i64 %self1, i64 %fget), !dbg !67
  %lid = alloca i64, align 8, !dbg !67
  store i64 %call, ptr %lid, align 8, !dbg !67
    #dbg_declare(ptr %lid, !66, !DIExpression(), !68)
  %call3 = call i64 @local_place(i64 %call), !dbg !69
  %call4 = call i64 @place_operand(i64 %call3), !dbg !69
  ret i64 %call4, !dbg !69
}

declare ptr @HirExpr.Binary(i64)

define i64 @MirBuilder.build_binary(ptr %0, ptr %1) !dbg !70 {
entry:
  %self = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %self, align 8, !dbg !69
  %e = alloca ptr, align 8, !dbg !69
  store ptr %1, ptr %e, align 8, !dbg !69
  %e1 = load i64, ptr %e, align 8, !dbg !69
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !69
  %fget = call i64 @BinaryHirExpr.__field_get_op(ptr %xm.ptr), !dbg !69
  %etag = call i64 @TokenKind.KwAnd(), !dbg !69
  %eq = icmp eq i64 %fget, %etag, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !76
  %e3 = load i64, ptr %e, align 8, !dbg !76
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !76
  %a.ptr4 = inttoptr i64 %e3 to ptr, !dbg !76
  %call = call i64 @MirBuilder.build_short_circuit_and(ptr %a.ptr, ptr %a.ptr4), !dbg !76
  ret i64 %call, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %e5 = load i64, ptr %e, align 8, !dbg !76
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !76
  %fget7 = call i64 @BinaryHirExpr.__field_get_op(ptr %xm.ptr6), !dbg !76
  %etag8 = call i64 @TokenKind.KwOr(), !dbg !76
  %eq9 = icmp eq i64 %fget7, %etag8, !dbg !76
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !76
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !76
  br i1 %cond11, label %then12, label %else13, !dbg !76

then12:                                           ; preds = %merge
  %self15 = load i64, ptr %self, align 8, !dbg !77
  %e16 = load i64, ptr %e, align 8, !dbg !77
  %a.ptr17 = inttoptr i64 %self15 to ptr, !dbg !77
  %a.ptr18 = inttoptr i64 %e16 to ptr, !dbg !77
  %call19 = call i64 @MirBuilder.build_short_circuit_or(ptr %a.ptr17, ptr %a.ptr18), !dbg !77
  ret i64 %call19, !dbg !77

else13:                                           ; preds = %merge
  br label %merge14, !dbg !77

merge14:                                          ; preds = %else13
  %self20 = load i64, ptr %self, align 8, !dbg !78
  %e21 = load i64, ptr %e, align 8, !dbg !78
  %xm.ptr22 = inttoptr i64 %e21 to ptr, !dbg !78
  %fget23 = call i64 @BinaryHirExpr.__field_get_left(ptr %xm.ptr22), !dbg !78
  %a.ptr24 = inttoptr i64 %self20 to ptr, !dbg !78
  %a.ptr25 = inttoptr i64 %fget23 to ptr, !dbg !78
  %call26 = call ptr @MirBuilder.build_expr(ptr %a.ptr24, ptr %a.ptr25), !dbg !78
  %r.nat = ptrtoint ptr %call26 to i64, !dbg !78
  %left = alloca i64, align 8, !dbg !78
  store i64 %r.nat, ptr %left, align 8, !dbg !78
    #dbg_declare(ptr %left, !72, !DIExpression(), !79)
  %self27 = load i64, ptr %self, align 8, !dbg !80
  %e28 = load i64, ptr %e, align 8, !dbg !80
  %xm.ptr29 = inttoptr i64 %e28 to ptr, !dbg !80
  %fget30 = call i64 @BinaryHirExpr.__field_get_right(ptr %xm.ptr29), !dbg !80
  %a.ptr31 = inttoptr i64 %self27 to ptr, !dbg !80
  %a.ptr32 = inttoptr i64 %fget30 to ptr, !dbg !80
  %call33 = call ptr @MirBuilder.build_expr(ptr %a.ptr31, ptr %a.ptr32), !dbg !80
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !80
  %right = alloca i64, align 8, !dbg !80
  store i64 %r.nat34, ptr %right, align 8, !dbg !80
    #dbg_declare(ptr %right, !73, !DIExpression(), !81)
  %self35 = load i64, ptr %self, align 8, !dbg !82
  %e36 = load i64, ptr %e, align 8, !dbg !82
  %xm.ptr37 = inttoptr i64 %e36 to ptr, !dbg !82
  %fget38 = call i64 @BinaryHirExpr.__field_get_typ(ptr %xm.ptr37), !dbg !82
  %call39 = call i64 @MirBuilder.new_temp(i64 %self35, i64 %fget38), !dbg !82
  %tmp = alloca i64, align 8, !dbg !82
  store i64 %call39, ptr %tmp, align 8, !dbg !82
    #dbg_declare(ptr %tmp, !74, !DIExpression(), !83)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %e40 = load i64, ptr %e, align 8, !dbg !84
  %xm.ptr41 = inttoptr i64 %e40 to ptr, !dbg !84
  %fget42 = call i64 @BinaryHirExpr.__field_get_op(ptr %xm.ptr41), !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 %fget42, ptr %field, align 8, !dbg !84
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 %r.nat, ptr %field43, align 8, !dbg !84
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !84
  store i64 %r.nat34, ptr %field44, align 8, !dbg !84
  %e45 = load i64, ptr %e, align 8, !dbg !84
  %xm.ptr46 = inttoptr i64 %e45 to ptr, !dbg !84
  %fget47 = call i64 @BinaryHirExpr.__field_get_typ(ptr %xm.ptr46), !dbg !84
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !84
  store i64 %fget47, ptr %field48, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  %enum.ptr = call ptr @MirRVal.BinaryOp(i64 %struct.i64), !dbg !84
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !84
  %rval = alloca i64, align 8, !dbg !84
  store i64 %enum.i64, ptr %rval, align 8, !dbg !84
    #dbg_declare(ptr %rval, !75, !DIExpression(), !85)
  %self49 = load i64, ptr %self, align 8, !dbg !84
  %call50 = call i64 @local_place(i64 %call39), !dbg !84
  %e51 = load i64, ptr %e, align 8, !dbg !84
  %xm.ptr52 = inttoptr i64 %e51 to ptr, !dbg !84
  %fget53 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr52), !dbg !84
  %call54 = call i64 @MirBuilder.emit_assign(i64 %self49, i64 %call50, i64 %enum.i64, i64 %fget53), !dbg !84
  %call55 = call i64 @local_place(i64 %call39), !dbg !86
  %call56 = call i64 @place_operand(i64 %call55), !dbg !86
  ret i64 %call56, !dbg !86
}

declare ptr @HirExpr.Unary(i64)

define i64 @MirBuilder.build_unary(ptr %0, ptr %1) !dbg !87 {
entry:
  %self = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %self, align 8, !dbg !92
  %e = alloca ptr, align 8, !dbg !92
  store ptr %1, ptr %e, align 8, !dbg !92
  %self1 = load i64, ptr %self, align 8, !dbg !101
  %e2 = load i64, ptr %e, align 8, !dbg !101
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !101
  %fget = call i64 @UnaryHirExpr.__field_get_operand(ptr %xm.ptr), !dbg !101
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !101
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !101
  %call = call ptr @MirBuilder.build_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !101
  %r.nat = ptrtoint ptr %call to i64, !dbg !101
  %operand = alloca i64, align 8, !dbg !101
  store i64 %r.nat, ptr %operand, align 8, !dbg !101
    #dbg_declare(ptr %operand, !89, !DIExpression(), !102)
  %self4 = load i64, ptr %self, align 8, !dbg !103
  %e5 = load i64, ptr %e, align 8, !dbg !103
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !103
  %fget7 = call i64 @UnaryHirExpr.__field_get_typ(ptr %xm.ptr6), !dbg !103
  %call8 = call i64 @MirBuilder.new_temp(i64 %self4, i64 %fget7), !dbg !103
  %tmp = alloca i64, align 8, !dbg !103
  store i64 %call8, ptr %tmp, align 8, !dbg !103
    #dbg_declare(ptr %tmp, !90, !DIExpression(), !104)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %e9 = load i64, ptr %e, align 8, !dbg !105
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !105
  %fget11 = call i64 @UnaryHirExpr.__field_get_op(ptr %xm.ptr10), !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !105
  store i64 %fget11, ptr %field, align 8, !dbg !105
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !105
  store i64 %r.nat, ptr %field12, align 8, !dbg !105
  %e13 = load i64, ptr %e, align 8, !dbg !105
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !105
  %fget15 = call i64 @UnaryHirExpr.__field_get_typ(ptr %xm.ptr14), !dbg !105
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !105
  store i64 %fget15, ptr %field16, align 8, !dbg !105
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !105
  %enum.ptr = call ptr @MirRVal.UnaryOp(i64 %struct.i64), !dbg !105
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !105
  %rval = alloca i64, align 8, !dbg !105
  store i64 %enum.i64, ptr %rval, align 8, !dbg !105
    #dbg_declare(ptr %rval, !91, !DIExpression(), !106)
  %self17 = load i64, ptr %self, align 8, !dbg !105
  %call18 = call i64 @local_place(i64 %call8), !dbg !105
  %e19 = load i64, ptr %e, align 8, !dbg !105
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !105
  %fget21 = call i64 @UnaryHirExpr.__field_get_pos(ptr %xm.ptr20), !dbg !105
  %call22 = call i64 @MirBuilder.emit_assign(i64 %self17, i64 %call18, i64 %enum.i64, i64 %fget21), !dbg !105
  %call23 = call i64 @local_place(i64 %call8), !dbg !107
  %call24 = call i64 @place_operand(i64 %call23), !dbg !107
  ret i64 %call24, !dbg !107
}

declare ptr @HirExpr.Call(i64)

define i64 @MirBuilder.build_call_expr(ptr %0, ptr %1) !dbg !108 {
entry:
  %self = alloca ptr, align 8, !dbg !107
  store ptr %0, ptr %self, align 8, !dbg !107
  %e = alloca ptr, align 8, !dbg !107
  store ptr %1, ptr %e, align 8, !dbg !107
  %e1 = load i64, ptr %e, align 8, !dbg !116
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !116
  %fget = call i64 @CallHirExpr.__field_get_func(ptr %xm.ptr), !dbg !116
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !116
  %call = call ptr @extract_func_name(ptr %a.ptr), !dbg !116
  %r.nat = ptrtoint ptr %call to i64, !dbg !116
  %func_name = alloca i64, align 8, !dbg !116
  store i64 %r.nat, ptr %func_name, align 8, !dbg !116
    #dbg_declare(ptr %func_name, !110, !DIExpression(), !117)
  %args = alloca i64, align 8, !dbg !118
  %call2 = call i64 @List.new(), !dbg !118
  store i64 %call2, ptr %args, align 8, !dbg !118
    #dbg_declare(ptr %args, !111, !DIExpression(), !119)
  %e3 = load i64, ptr %e, align 8, !dbg !120
  %xm.ptr4 = inttoptr i64 %e3 to ptr, !dbg !120
  %fget5 = call i64 @CallHirExpr.__field_get_args(ptr %xm.ptr4), !dbg !120
  %call6 = call i64 @List.len(i64 %fget5), !dbg !120
  %i = alloca i64, align 8, !dbg !120
  store i64 0, ptr %i, align 8, !dbg !120
  br label %for.cond, !dbg !120

for.cond:                                         ; preds = %for.inc, %entry
  %i7 = load i64, ptr %i, align 8, !dbg !120
  %cmp = icmp slt i64 %i7, %call6, !dbg !120
  br i1 %cmp, label %for.body, label %for.end, !dbg !120

for.body:                                         ; preds = %for.cond
  %e8 = load i64, ptr %e, align 8, !dbg !121
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !121
  %fget10 = call i64 @CallHirExpr.__field_get_args(ptr %xm.ptr9), !dbg !121
  %i11 = load i64, ptr %i, align 8, !dbg !121
  %idx = call i64 @List.__index(i64 %fget10, i64 %i11), !dbg !121
  %arg = alloca i64, align 8, !dbg !121
  store i64 %idx, ptr %arg, align 8, !dbg !121
    #dbg_declare(ptr %arg, !112, !DIExpression(), !122)
  %self12 = load i64, ptr %self, align 8, !dbg !123
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !123
  %a.ptr14 = inttoptr i64 %idx to ptr, !dbg !123
  %call15 = call ptr @MirBuilder.build_expr(ptr %a.ptr13, ptr %a.ptr14), !dbg !123
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !123
  %arg_op = alloca i64, align 8, !dbg !123
  store i64 %r.nat16, ptr %arg_op, align 8, !dbg !123
    #dbg_declare(ptr %arg_op, !113, !DIExpression(), !124)
  %args17 = load i64, ptr %args, align 8, !dbg !123
  %call18 = call i64 @List.push(i64 %args17, i64 %r.nat16), !dbg !123
  br label %for.inc, !dbg !123

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !123
  %i.next = add i64 %i.cur, 1, !dbg !123
  store i64 %i.next, ptr %i, align 8, !dbg !123
  br label %for.cond, !dbg !123

for.end:                                          ; preds = %for.cond
  %e19 = load i64, ptr %e, align 8, !dbg !125
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !125
  %fget21 = call i64 @CallHirExpr.__field_get_typ(ptr %xm.ptr20), !dbg !125
  %ret_type = alloca i64, align 8, !dbg !125
  store i64 %fget21, ptr %ret_type, align 8, !dbg !125
    #dbg_declare(ptr %ret_type, !114, !DIExpression(), !126)
  %match.res = alloca i64, align 8, !dbg !125
  store i64 0, ptr %match.res, align 8, !dbg !125
  %is.null = icmp eq i64 %fget21, 0, !dbg !125
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !125

tag.gep:                                          ; preds = %for.end
  %subj.ptr = inttoptr i64 %fget21 to ptr, !dbg !125
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !125
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !125
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !125
  br label %tag.done, !dbg !125

tag.null:                                         ; preds = %for.end
  %tag.mask = and i64 %fget21, 255, !dbg !125
  br label %tag.done, !dbg !125

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !125
  %ctor.ptr = call ptr @Type.Void(), !dbg !125
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !125
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !125
  %ctag = zext i8 %ctag.i8 to i64, !dbg !125
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !125
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !125

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !127
  ret i64 %match.val, !dbg !127

match.arm:                                        ; preds = %tag.done
  %self22 = load i64, ptr %self, align 8, !dbg !125
  %args23 = load i64, ptr %args, align 8, !dbg !125
  %e24 = load i64, ptr %e, align 8, !dbg !125
  %xm.ptr25 = inttoptr i64 %e24 to ptr, !dbg !125
  %fget26 = call i64 @CallHirExpr.__field_get_pos(ptr %xm.ptr25), !dbg !125
  %call27 = call i64 @MirBuilder.emit_void_call(i64 %self22, i64 %r.nat, i64 %args23, i64 %fget26), !dbg !125
  %call28 = call ptr @safe_const_unit(), !dbg !128
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !128
  ret i64 %r.nat29, !dbg !128

match.next:                                       ; preds = %tag.done
  br label %match.arm30, !dbg !128

match.arm30:                                      ; preds = %match.next
  %self31 = load i64, ptr %self, align 8, !dbg !129
  %call32 = call i64 @MirBuilder.new_temp(i64 %self31, i64 %fget21), !dbg !129
  %tmp = alloca i64, align 8, !dbg !129
  store i64 %call32, ptr %tmp, align 8, !dbg !129
    #dbg_declare(ptr %tmp, !115, !DIExpression(), !130)
  %self33 = load i64, ptr %self, align 8, !dbg !129
  %call34 = call i64 @local_place(i64 %call32), !dbg !129
  %args35 = load i64, ptr %args, align 8, !dbg !129
  %e36 = load i64, ptr %e, align 8, !dbg !129
  %xm.ptr37 = inttoptr i64 %e36 to ptr, !dbg !129
  %fget38 = call i64 @CallHirExpr.__field_get_pos(ptr %xm.ptr37), !dbg !129
  %call39 = call i64 @MirBuilder.emit_call(i64 %self33, i64 %call34, i64 %r.nat, i64 %args35, i64 %fget21, i64 %fget38), !dbg !129
  %call40 = call i64 @local_place(i64 %call32), !dbg !127
  %call41 = call i64 @place_operand(i64 %call40), !dbg !127
  ret i64 %call41, !dbg !127
}

declare ptr @HirExpr.FieldAccess(i64)

define i64 @MirBuilder.build_field_access(ptr %0, ptr %1) !dbg !131 {
entry:
  %self = alloca ptr, align 8, !dbg !127
  store ptr %0, ptr %self, align 8, !dbg !127
  %e = alloca ptr, align 8, !dbg !127
  store ptr %1, ptr %e, align 8, !dbg !127
  %self1 = load i64, ptr %self, align 8, !dbg !137
  %e2 = load i64, ptr %e, align 8, !dbg !137
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !137
  %fget = call i64 @FieldAccessHirExpr.__field_get_object(ptr %xm.ptr), !dbg !137
  %call = call i64 @MirBuilder.build_place(i64 %self1, i64 %fget), !dbg !137
  %base = alloca i64, align 8, !dbg !137
  store i64 %call, ptr %base, align 8, !dbg !137
    #dbg_declare(ptr %base, !133, !DIExpression(), !138)
  %projs = alloca i64, align 8, !dbg !139
  %call3 = call i64 @List.new(), !dbg !139
  store i64 %call3, ptr %projs, align 8, !dbg !139
    #dbg_declare(ptr %projs, !134, !DIExpression(), !140)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !141
  %e4 = load i64, ptr %e, align 8, !dbg !141
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !141
  %fget6 = call i64 @FieldAccessHirExpr.__field_get_field_index(ptr %xm.ptr5), !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !141
  store i64 %fget6, ptr %field, align 8, !dbg !141
  %e7 = load i64, ptr %e, align 8, !dbg !141
  %xm.ptr8 = inttoptr i64 %e7 to ptr, !dbg !141
  %fget9 = call i64 @FieldAccessHirExpr.__field_get_field_name(ptr %xm.ptr8), !dbg !141
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !141
  store i64 %fget9, ptr %field10, align 8, !dbg !141
  %e11 = load i64, ptr %e, align 8, !dbg !141
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !141
  %fget13 = call i64 @FieldAccessHirExpr.__field_get_typ(ptr %xm.ptr12), !dbg !141
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !141
  store i64 %fget13, ptr %field14, align 8, !dbg !141
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !141
  %enum.ptr = call ptr @MirProj.Field(i64 %struct.i64), !dbg !141
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !141
  %fp = alloca i64, align 8, !dbg !141
  store i64 %enum.i64, ptr %fp, align 8, !dbg !141
    #dbg_declare(ptr %fp, !135, !DIExpression(), !142)
  %projs15 = load i64, ptr %projs, align 8, !dbg !141
  %call16 = call i64 @List.push(i64 %projs15, i64 %enum.i64), !dbg !141
  %struct17 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !143
  %call18 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !143
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %struct17, i32 0, i32 0, !dbg !143
  store i64 %call18, ptr %field19, align 8, !dbg !143
  %projs20 = load i64, ptr %projs, align 8, !dbg !143
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct17, i32 0, i32 1, !dbg !143
  store i64 %projs20, ptr %field21, align 8, !dbg !143
  %struct.i6422 = ptrtoint ptr %struct17 to i64, !dbg !143
  %place = alloca i64, align 8, !dbg !143
  store i64 %struct.i6422, ptr %place, align 8, !dbg !143
    #dbg_declare(ptr %place, !136, !DIExpression(), !144)
  %call23 = call i64 @place_operand(i64 %struct.i6422), !dbg !145
  ret i64 %call23, !dbg !145
}

declare ptr @HirExpr.Index(i64)

define i64 @MirBuilder.build_index_expr(ptr %0, ptr %1) !dbg !146 {
entry:
  %self = alloca ptr, align 8, !dbg !145
  store ptr %0, ptr %self, align 8, !dbg !145
  %e = alloca ptr, align 8, !dbg !145
  store ptr %1, ptr %e, align 8, !dbg !145
  %self1 = load i64, ptr %self, align 8, !dbg !155
  %e2 = load i64, ptr %e, align 8, !dbg !155
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !155
  %fget = call i64 @IndexHirExpr.__field_get_object(ptr %xm.ptr), !dbg !155
  %call = call i64 @MirBuilder.build_place(i64 %self1, i64 %fget), !dbg !155
  %base = alloca i64, align 8, !dbg !155
  store i64 %call, ptr %base, align 8, !dbg !155
    #dbg_declare(ptr %base, !148, !DIExpression(), !156)
  %self3 = load i64, ptr %self, align 8, !dbg !157
  %e4 = load i64, ptr %e, align 8, !dbg !157
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !157
  %fget6 = call i64 @IndexHirExpr.__field_get_index(ptr %xm.ptr5), !dbg !157
  %a.ptr = inttoptr i64 %self3 to ptr, !dbg !157
  %a.ptr7 = inttoptr i64 %fget6 to ptr, !dbg !157
  %call8 = call ptr @MirBuilder.build_expr(ptr %a.ptr, ptr %a.ptr7), !dbg !157
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !157
  %index_op = alloca i64, align 8, !dbg !157
  store i64 %r.nat, ptr %index_op, align 8, !dbg !157
    #dbg_declare(ptr %index_op, !149, !DIExpression(), !158)
  %self9 = load i64, ptr %self, align 8, !dbg !159
  %e10 = load i64, ptr %e, align 8, !dbg !159
  %xm.ptr11 = inttoptr i64 %e10 to ptr, !dbg !159
  %fget12 = call i64 @IndexHirExpr.__field_get_index(ptr %xm.ptr11), !dbg !159
  %call13 = call i64 @hir_expr_type(i64 %fget12), !dbg !159
  %call14 = call i64 @MirBuilder.new_temp(i64 %self9, i64 %call13), !dbg !159
  %index_local = alloca i64, align 8, !dbg !159
  store i64 %call14, ptr %index_local, align 8, !dbg !159
    #dbg_declare(ptr %index_local, !150, !DIExpression(), !160)
  %e15 = load i64, ptr %e, align 8, !dbg !161
  %xm.ptr16 = inttoptr i64 %e15 to ptr, !dbg !161
  %fget17 = call i64 @IndexHirExpr.__field_get_index(ptr %xm.ptr16), !dbg !161
  %call18 = call i64 @hir_expr_pos(i64 %fget17), !dbg !161
  %pos = alloca i64, align 8, !dbg !161
  store i64 %call18, ptr %pos, align 8, !dbg !161
    #dbg_declare(ptr %pos, !151, !DIExpression(), !162)
  %self19 = load i64, ptr %self, align 8, !dbg !161
  %call20 = call i64 @local_place(i64 %call14), !dbg !161
  %call21 = call i64 @use_operand(i64 %r.nat), !dbg !161
  %call22 = call i64 @MirBuilder.emit_assign(i64 %self19, i64 %call20, i64 %call21, i64 %call18), !dbg !161
  %projs = alloca i64, align 8, !dbg !163
  %call23 = call i64 @List.new(), !dbg !163
  store i64 %call23, ptr %projs, align 8, !dbg !163
    #dbg_declare(ptr %projs, !152, !DIExpression(), !164)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !165
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !165
  store i64 %call14, ptr %field, align 8, !dbg !165
  %e24 = load i64, ptr %e, align 8, !dbg !165
  %xm.ptr25 = inttoptr i64 %e24 to ptr, !dbg !165
  %fget26 = call i64 @IndexHirExpr.__field_get_typ(ptr %xm.ptr25), !dbg !165
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !165
  store i64 %fget26, ptr %field27, align 8, !dbg !165
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !165
  %enum.ptr = call ptr @MirProj.Index(i64 %struct.i64), !dbg !165
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !165
  %ip = alloca i64, align 8, !dbg !165
  store i64 %enum.i64, ptr %ip, align 8, !dbg !165
    #dbg_declare(ptr %ip, !153, !DIExpression(), !166)
  %projs28 = load i64, ptr %projs, align 8, !dbg !165
  %call29 = call i64 @List.push(i64 %projs28, i64 %enum.i64), !dbg !165
  %struct30 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !167
  %call31 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !167
  %field32 = getelementptr inbounds nuw { i64, i64 }, ptr %struct30, i32 0, i32 0, !dbg !167
  store i64 %call31, ptr %field32, align 8, !dbg !167
  %projs33 = load i64, ptr %projs, align 8, !dbg !167
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %struct30, i32 0, i32 1, !dbg !167
  store i64 %projs33, ptr %field34, align 8, !dbg !167
  %struct.i6435 = ptrtoint ptr %struct30 to i64, !dbg !167
  %place = alloca i64, align 8, !dbg !167
  store i64 %struct.i6435, ptr %place, align 8, !dbg !167
    #dbg_declare(ptr %place, !154, !DIExpression(), !168)
  %call36 = call i64 @place_operand(i64 %struct.i6435), !dbg !169
  ret i64 %call36, !dbg !169
}

declare ptr @HirExpr.StructLit(i64)

define i64 @MirBuilder.build_struct_lit(ptr %0, ptr %1) !dbg !170 {
entry:
  %self = alloca ptr, align 8, !dbg !169
  store ptr %0, ptr %self, align 8, !dbg !169
  %e = alloca ptr, align 8, !dbg !169
  store ptr %1, ptr %e, align 8, !dbg !169
  %fields = alloca i64, align 8, !dbg !177
  %call = call i64 @List.new(), !dbg !177
  store i64 %call, ptr %fields, align 8, !dbg !177
    #dbg_declare(ptr %fields, !172, !DIExpression(), !178)
  %e1 = load i64, ptr %e, align 8, !dbg !179
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !179
  %fget = call i64 @StructLitHirExpr.__field_get_fields(ptr %xm.ptr), !dbg !179
  %call2 = call i64 @List.len(i64 %fget), !dbg !179
  %i = alloca i64, align 8, !dbg !179
  store i64 0, ptr %i, align 8, !dbg !179
  br label %for.cond, !dbg !179

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !179
  %cmp = icmp slt i64 %i3, %call2, !dbg !179
  br i1 %cmp, label %for.body, label %for.end, !dbg !179

for.body:                                         ; preds = %for.cond
  %e4 = load i64, ptr %e, align 8, !dbg !180
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !180
  %fget6 = call i64 @StructLitHirExpr.__field_get_fields(ptr %xm.ptr5), !dbg !180
  %i7 = load i64, ptr %i, align 8, !dbg !180
  %idx = call i64 @List.__index(i64 %fget6, i64 %i7), !dbg !180
  %field = alloca i64, align 8, !dbg !180
  store i64 %idx, ptr %field, align 8, !dbg !180
    #dbg_declare(ptr %field, !173, !DIExpression(), !181)
  %self8 = load i64, ptr %self, align 8, !dbg !182
  %call9 = call i64 @HirFieldInit.__field_get_value(i64 %idx), !dbg !182
  %a.ptr = inttoptr i64 %self8 to ptr, !dbg !182
  %a.ptr10 = inttoptr i64 %call9 to ptr, !dbg !182
  %call11 = call ptr @MirBuilder.build_expr(ptr %a.ptr, ptr %a.ptr10), !dbg !182
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !182
  %val = alloca i64, align 8, !dbg !182
  store i64 %r.nat, ptr %val, align 8, !dbg !182
    #dbg_declare(ptr %val, !174, !DIExpression(), !183)
  %fields12 = load i64, ptr %fields, align 8, !dbg !182
  %call13 = call i64 @List.push(i64 %fields12, i64 %r.nat), !dbg !182
  br label %for.inc, !dbg !182

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !182
  %i.next = add i64 %i.cur, 1, !dbg !182
  store i64 %i.next, ptr %i, align 8, !dbg !182
  br label %for.cond, !dbg !182

for.end:                                          ; preds = %for.cond
  %self14 = load i64, ptr %self, align 8, !dbg !184
  %e15 = load i64, ptr %e, align 8, !dbg !184
  %xm.ptr16 = inttoptr i64 %e15 to ptr, !dbg !184
  %fget17 = call i64 @StructLitHirExpr.__field_get_typ(ptr %xm.ptr16), !dbg !184
  %call18 = call i64 @MirBuilder.new_temp(i64 %self14, i64 %fget17), !dbg !184
  %tmp = alloca i64, align 8, !dbg !184
  store i64 %call18, ptr %tmp, align 8, !dbg !184
    #dbg_declare(ptr %tmp, !175, !DIExpression(), !185)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !186
  %e19 = load i64, ptr %e, align 8, !dbg !186
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !186
  %fget21 = call i64 @StructLitHirExpr.__field_get_name(ptr %xm.ptr20), !dbg !186
  %enum.ptr = call ptr @MirAggKind.Struct(i64 %fget21), !dbg !186
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !186
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !186
  store i64 %enum.i64, ptr %field22, align 8, !dbg !186
  %fields23 = load i64, ptr %fields, align 8, !dbg !186
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !186
  store i64 %fields23, ptr %field24, align 8, !dbg !186
  %e25 = load i64, ptr %e, align 8, !dbg !186
  %xm.ptr26 = inttoptr i64 %e25 to ptr, !dbg !186
  %fget27 = call i64 @StructLitHirExpr.__field_get_typ(ptr %xm.ptr26), !dbg !186
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !186
  store i64 %fget27, ptr %field28, align 8, !dbg !186
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !186
  %enum.ptr29 = call ptr @MirRVal.Aggregate(i64 %struct.i64), !dbg !186
  %enum.i6430 = ptrtoint ptr %enum.ptr29 to i64, !dbg !186
  %rval = alloca i64, align 8, !dbg !186
  store i64 %enum.i6430, ptr %rval, align 8, !dbg !186
    #dbg_declare(ptr %rval, !176, !DIExpression(), !187)
  %self31 = load i64, ptr %self, align 8, !dbg !186
  %call32 = call i64 @local_place(i64 %call18), !dbg !186
  %e33 = load i64, ptr %e, align 8, !dbg !186
  %xm.ptr34 = inttoptr i64 %e33 to ptr, !dbg !186
  %fget35 = call i64 @StructLitHirExpr.__field_get_pos(ptr %xm.ptr34), !dbg !186
  %call36 = call i64 @MirBuilder.emit_assign(i64 %self31, i64 %call32, i64 %enum.i6430, i64 %fget35), !dbg !186
  %call37 = call i64 @local_place(i64 %call18), !dbg !188
  %call38 = call i64 @place_operand(i64 %call37), !dbg !188
  ret i64 %call38, !dbg !188
}

declare ptr @HirExpr.ArrayLit(i64)

define i64 @MirBuilder.build_array_lit(ptr %0, ptr %1) !dbg !189 {
entry:
  %self = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %self, align 8, !dbg !188
  %e = alloca ptr, align 8, !dbg !188
  store ptr %1, ptr %e, align 8, !dbg !188
  %elems = alloca i64, align 8, !dbg !196
  %call = call i64 @List.new(), !dbg !196
  store i64 %call, ptr %elems, align 8, !dbg !196
    #dbg_declare(ptr %elems, !191, !DIExpression(), !197)
  %e1 = load i64, ptr %e, align 8, !dbg !198
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !198
  %fget = call i64 @ArrayLitHirExpr.__field_get_elems(ptr %xm.ptr), !dbg !198
  %call2 = call i64 @List.len(i64 %fget), !dbg !198
  %i = alloca i64, align 8, !dbg !198
  store i64 0, ptr %i, align 8, !dbg !198
  br label %for.cond, !dbg !198

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !198
  %cmp = icmp slt i64 %i3, %call2, !dbg !198
  br i1 %cmp, label %for.body, label %for.end, !dbg !198

for.body:                                         ; preds = %for.cond
  %e4 = load i64, ptr %e, align 8, !dbg !199
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !199
  %fget6 = call i64 @ArrayLitHirExpr.__field_get_elems(ptr %xm.ptr5), !dbg !199
  %i7 = load i64, ptr %i, align 8, !dbg !199
  %idx = call i64 @List.__index(i64 %fget6, i64 %i7), !dbg !199
  %elem = alloca i64, align 8, !dbg !199
  store i64 %idx, ptr %elem, align 8, !dbg !199
    #dbg_declare(ptr %elem, !192, !DIExpression(), !200)
  %self8 = load i64, ptr %self, align 8, !dbg !201
  %a.ptr = inttoptr i64 %self8 to ptr, !dbg !201
  %a.ptr9 = inttoptr i64 %idx to ptr, !dbg !201
  %call10 = call ptr @MirBuilder.build_expr(ptr %a.ptr, ptr %a.ptr9), !dbg !201
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !201
  %val = alloca i64, align 8, !dbg !201
  store i64 %r.nat, ptr %val, align 8, !dbg !201
    #dbg_declare(ptr %val, !193, !DIExpression(), !202)
  %elems11 = load i64, ptr %elems, align 8, !dbg !201
  %call12 = call i64 @List.push(i64 %elems11, i64 %r.nat), !dbg !201
  br label %for.inc, !dbg !201

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !201
  %i.next = add i64 %i.cur, 1, !dbg !201
  store i64 %i.next, ptr %i, align 8, !dbg !201
  br label %for.cond, !dbg !201

for.end:                                          ; preds = %for.cond
  %self13 = load i64, ptr %self, align 8, !dbg !203
  %e14 = load i64, ptr %e, align 8, !dbg !203
  %xm.ptr15 = inttoptr i64 %e14 to ptr, !dbg !203
  %fget16 = call i64 @ArrayLitHirExpr.__field_get_typ(ptr %xm.ptr15), !dbg !203
  %call17 = call i64 @MirBuilder.new_temp(i64 %self13, i64 %fget16), !dbg !203
  %tmp = alloca i64, align 8, !dbg !203
  store i64 %call17, ptr %tmp, align 8, !dbg !203
    #dbg_declare(ptr %tmp, !194, !DIExpression(), !204)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !205
  %etag = call ptr @MirAggKind.Array(), !dbg !205
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !205
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !205
  store i64 %enum.i64, ptr %field, align 8, !dbg !205
  %elems18 = load i64, ptr %elems, align 8, !dbg !205
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !205
  store i64 %elems18, ptr %field19, align 8, !dbg !205
  %e20 = load i64, ptr %e, align 8, !dbg !205
  %xm.ptr21 = inttoptr i64 %e20 to ptr, !dbg !205
  %fget22 = call i64 @ArrayLitHirExpr.__field_get_typ(ptr %xm.ptr21), !dbg !205
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !205
  store i64 %fget22, ptr %field23, align 8, !dbg !205
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !205
  %enum.ptr = call ptr @MirRVal.Aggregate(i64 %struct.i64), !dbg !205
  %enum.i6424 = ptrtoint ptr %enum.ptr to i64, !dbg !205
  %rval = alloca i64, align 8, !dbg !205
  store i64 %enum.i6424, ptr %rval, align 8, !dbg !205
    #dbg_declare(ptr %rval, !195, !DIExpression(), !206)
  %self25 = load i64, ptr %self, align 8, !dbg !205
  %call26 = call i64 @local_place(i64 %call17), !dbg !205
  %e27 = load i64, ptr %e, align 8, !dbg !205
  %xm.ptr28 = inttoptr i64 %e27 to ptr, !dbg !205
  %fget29 = call i64 @ArrayLitHirExpr.__field_get_pos(ptr %xm.ptr28), !dbg !205
  %call30 = call i64 @MirBuilder.emit_assign(i64 %self25, i64 %call26, i64 %enum.i6424, i64 %fget29), !dbg !205
  %call31 = call i64 @local_place(i64 %call17), !dbg !207
  %call32 = call i64 @place_operand(i64 %call31), !dbg !207
  ret i64 %call32, !dbg !207
}

declare ptr @HirExpr.If(i64)

define i64 @MirBuilder.build_if_expr(ptr %0, ptr %1) !dbg !208 {
entry:
  %self = alloca ptr, align 8, !dbg !207
  store ptr %0, ptr %self, align 8, !dbg !207
  %e = alloca ptr, align 8, !dbg !207
  store ptr %1, ptr %e, align 8, !dbg !207
  %self1 = load i64, ptr %self, align 8, !dbg !222
  %e2 = load i64, ptr %e, align 8, !dbg !222
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !222
  %fget = call i64 @IfHirExpr.__field_get_cond(ptr %xm.ptr), !dbg !222
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !222
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !222
  %call = call ptr @MirBuilder.build_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !222
  %r.nat = ptrtoint ptr %call to i64, !dbg !222
  %cond_op = alloca i64, align 8, !dbg !222
  store i64 %r.nat, ptr %cond_op, align 8, !dbg !222
    #dbg_declare(ptr %cond_op, !210, !DIExpression(), !223)
  %self4 = load i64, ptr %self, align 8, !dbg !224
  %call5 = call i64 @MirBuilder.create_block(i64 %self4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !224
  %then_bb = alloca i64, align 8, !dbg !224
  store i64 %call5, ptr %then_bb, align 8, !dbg !224
    #dbg_declare(ptr %then_bb, !211, !DIExpression(), !225)
  %self6 = load i64, ptr %self, align 8, !dbg !226
  %call7 = call i64 @MirBuilder.create_block(i64 %self6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !226
  %else_bb = alloca i64, align 8, !dbg !226
  store i64 %call7, ptr %else_bb, align 8, !dbg !226
    #dbg_declare(ptr %else_bb, !212, !DIExpression(), !227)
  %self8 = load i64, ptr %self, align 8, !dbg !228
  %call9 = call i64 @MirBuilder.create_block(i64 %self8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !228
  %merge_bb = alloca i64, align 8, !dbg !228
  store i64 %call9, ptr %merge_bb, align 8, !dbg !228
    #dbg_declare(ptr %merge_bb, !213, !DIExpression(), !229)
  %e10 = load i64, ptr %e, align 8, !dbg !230
  %xm.ptr11 = inttoptr i64 %e10 to ptr, !dbg !230
  %fget12 = call i64 @IfHirExpr.__field_get_typ(ptr %xm.ptr11), !dbg !230
  %result_type = alloca i64, align 8, !dbg !230
  store i64 %fget12, ptr %result_type, align 8, !dbg !230
    #dbg_declare(ptr %result_type, !214, !DIExpression(), !231)
  %has_result = alloca i64, align 8, !dbg !232
  store i64 0, ptr %has_result, align 8, !dbg !232
    #dbg_declare(ptr %has_result, !215, !DIExpression(), !233)
  %result_local = alloca i64, align 8, !dbg !234
  store i64 0, ptr %result_local, align 8, !dbg !234
    #dbg_declare(ptr %result_local, !216, !DIExpression(), !235)
  %match.res = alloca i64, align 8, !dbg !234
  store i64 0, ptr %match.res, align 8, !dbg !234
  %is.null = icmp eq i64 %fget12, 0, !dbg !234
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !234

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget12 to ptr, !dbg !234
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !234
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !234
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !234
  br label %tag.done, !dbg !234

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget12, 255, !dbg !234
  br label %tag.done, !dbg !234

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !234
  %ctor.ptr = call ptr @Type.Void(), !dbg !234
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !234
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !234
  %ctag = zext i8 %ctag.i8 to i64, !dbg !234
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !234
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !234

match.end:                                        ; preds = %match.arm13, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !236
  %self16 = load i64, ptr %self, align 8, !dbg !236
  %call17 = call i64 @MirBuilder.emit_branch(i64 %self16, i64 %r.nat, i64 %call5, i64 %call7), !dbg !236
  %self18 = load i64, ptr %self, align 8, !dbg !236
  %call19 = call i64 @MirBuilder.switch_to_block(i64 %self18, i64 %call5), !dbg !236
  %self20 = load i64, ptr %self, align 8, !dbg !236
  %e21 = load i64, ptr %e, align 8, !dbg !236
  %xm.ptr22 = inttoptr i64 %e21 to ptr, !dbg !236
  %fget23 = call i64 @IfHirExpr.__field_get_then_block(ptr %xm.ptr22), !dbg !236
  %call24 = call i64 @MirBuilder.build_block_stmts(i64 %self20, i64 %fget23), !dbg !236
  %e25 = load i64, ptr %e, align 8, !dbg !237
  %call26 = call i64 @IfHirExpr.__field_get_then_block(i64 %e25), !dbg !237
  %then_blk = alloca i64, align 8, !dbg !237
  store i64 %call26, ptr %then_blk, align 8, !dbg !237
    #dbg_declare(ptr %then_blk, !217, !DIExpression(), !238)
  %call27 = call i64 @BlockHirExpr.__field_get_result(i64 %call26), !dbg !237
  %match.res28 = alloca i64, align 8, !dbg !237
  store i64 0, ptr %match.res28, align 8, !dbg !237
  %tag29 = and i64 %call27, 255, !dbg !237
  %tag.val = call i64 @Option.Some(), !dbg !237
  %match.cmp32 = icmp eq i64 %tag29, %tag.val, !dbg !237
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !237

match.arm:                                        ; preds = %tag.done
  br label %match.end, !dbg !234

match.next:                                       ; preds = %tag.done
  br label %match.arm13, !dbg !234

match.arm13:                                      ; preds = %match.next
  store i64 1, ptr %has_result, align 8, !dbg !239
  %self14 = load i64, ptr %self, align 8, !dbg !236
  %call15 = call i64 @MirBuilder.new_temp(i64 %self14, i64 %fget12), !dbg !236
  store i64 %call15, ptr %result_local, align 8, !dbg !236
  store i64 %call15, ptr %match.res, align 8, !dbg !236
  br label %match.end, !dbg !236

match.end30:                                      ; preds = %match.arm48, %match.next33, %merge
  %match.val51 = load i64, ptr %match.res28, align 8, !dbg !240
  %self52 = load i64, ptr %self, align 8, !dbg !240
  %call53 = call i64 @MirBuilder.current_block_terminated(i64 %self52), !dbg !240
  %not.cmp = icmp eq i64 %call53, 0, !dbg !240
  %not = zext i1 %not.cmp to i64, !dbg !240
  %cond54 = trunc i64 %not to i1, !dbg !240
  br i1 %cond54, label %then55, label %else56, !dbg !240

match.arm31:                                      ; preds = %match.end
  %payload = ashr i64 %call27, 8, !dbg !237
  %has_result34 = load i64, ptr %has_result, align 8, !dbg !237
  %cond = trunc i64 %has_result34 to i1, !dbg !237
  br i1 %cond, label %then, label %else, !dbg !237

match.next33:                                     ; preds = %match.end
  %tag.val49 = call i64 @Option.None(), !dbg !240
  %match.cmp50 = icmp eq i64 %tag29, %tag.val49, !dbg !240
  br i1 %match.cmp50, label %match.arm48, label %match.end30, !dbg !240

then:                                             ; preds = %match.arm31
  %self35 = load i64, ptr %self, align 8, !dbg !240
  %a.ptr36 = inttoptr i64 %self35 to ptr, !dbg !240
  %a.ptr37 = inttoptr i64 %payload to ptr, !dbg !240
  %call38 = call ptr @MirBuilder.build_expr(ptr %a.ptr36, ptr %a.ptr37), !dbg !240
  %r.nat39 = ptrtoint ptr %call38 to i64, !dbg !240
  %then_val = alloca i64, align 8, !dbg !240
  store i64 %r.nat39, ptr %then_val, align 8, !dbg !240
    #dbg_declare(ptr %then_val, !218, !DIExpression(), !241)
  %self40 = load i64, ptr %self, align 8, !dbg !240
  %result_local41 = load i64, ptr %result_local, align 8, !dbg !240
  %call42 = call i64 @local_place(i64 %result_local41), !dbg !240
  %call43 = call i64 @use_operand(i64 %r.nat39), !dbg !240
  %e44 = load i64, ptr %e, align 8, !dbg !240
  %xm.ptr45 = inttoptr i64 %e44 to ptr, !dbg !240
  %fget46 = call i64 @IfHirExpr.__field_get_pos(ptr %xm.ptr45), !dbg !240
  %call47 = call i64 @MirBuilder.emit_assign(i64 %self40, i64 %call42, i64 %call43, i64 %fget46), !dbg !240
  br label %merge, !dbg !240

else:                                             ; preds = %match.arm31
  br label %merge, !dbg !240

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call47, %then ], [ 0, %else ], !dbg !240
  store i64 %ifval, ptr %match.res28, align 8, !dbg !240
  br label %match.end30, !dbg !240

match.arm48:                                      ; preds = %match.next33
  br label %match.end30, !dbg !240

then55:                                           ; preds = %match.end30
  %self58 = load i64, ptr %self, align 8, !dbg !240
  %call59 = call i64 @MirBuilder.emit_goto(i64 %self58, i64 %call9), !dbg !240
  br label %merge57, !dbg !240

else56:                                           ; preds = %match.end30
  br label %merge57, !dbg !240

merge57:                                          ; preds = %else56, %then55
  %ifval60 = phi i64 [ %call59, %then55 ], [ 0, %else56 ], !dbg !240
  %self61 = load i64, ptr %self, align 8, !dbg !240
  %call62 = call i64 @MirBuilder.switch_to_block(i64 %self61, i64 %call7), !dbg !240
  %e63 = load i64, ptr %e, align 8, !dbg !240
  %xm.ptr64 = inttoptr i64 %e63 to ptr, !dbg !240
  %fget65 = call i64 @IfHirExpr.__field_get_else_branch(ptr %xm.ptr64), !dbg !240
  %match.res66 = alloca i64, align 8, !dbg !240
  store i64 0, ptr %match.res66, align 8, !dbg !240
  %tag67 = and i64 %fget65, 255, !dbg !240
  %tag.val70 = call i64 @Option.Some(), !dbg !240
  %match.cmp71 = icmp eq i64 %tag67, %tag.val70, !dbg !240
  br i1 %match.cmp71, label %match.arm69, label %match.next72, !dbg !240

match.end68:                                      ; preds = %match.arm180, %match.next72, %match.end85
  %match.val183 = load i64, ptr %match.res66, align 8, !dbg !242
  %self184 = load i64, ptr %self, align 8, !dbg !242
  %call185 = call i64 @MirBuilder.current_block_terminated(i64 %self184), !dbg !242
  %not.cmp186 = icmp eq i64 %call185, 0, !dbg !242
  %not187 = zext i1 %not.cmp186 to i64, !dbg !242
  %cond188 = trunc i64 %not187 to i1, !dbg !242
  br i1 %cond188, label %then189, label %else190, !dbg !242

match.arm69:                                      ; preds = %merge57
  %payload73 = ashr i64 %fget65, 8, !dbg !240
  %match.res74 = alloca i64, align 8, !dbg !240
  store i64 0, ptr %match.res74, align 8, !dbg !240
  %is.null75 = icmp eq i64 %payload73, 0, !dbg !240
  br i1 %is.null75, label %tag.null77, label %tag.gep76, !dbg !240

match.next72:                                     ; preds = %merge57
  %tag.val181 = call i64 @Option.None(), !dbg !242
  %match.cmp182 = icmp eq i64 %tag67, %tag.val181, !dbg !242
  br i1 %match.cmp182, label %match.arm180, label %match.end68, !dbg !242

tag.gep76:                                        ; preds = %match.arm69
  %subj.ptr79 = inttoptr i64 %payload73 to ptr, !dbg !240
  %tag.ptr80 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr79, i32 0, i32 0, !dbg !240
  %tag.i881 = load i8, ptr %tag.ptr80, align 1, !dbg !240
  %tag.ext82 = zext i8 %tag.i881 to i64, !dbg !240
  br label %tag.done78, !dbg !240

tag.null77:                                       ; preds = %match.arm69
  %tag.mask83 = and i64 %payload73, 255, !dbg !240
  br label %tag.done78, !dbg !240

tag.done78:                                       ; preds = %tag.null77, %tag.gep76
  %tag84 = phi i64 [ %tag.ext82, %tag.gep76 ], [ %tag.mask83, %tag.null77 ], !dbg !240
  %ctor.ptr87 = call ptr @HirExpr.Block(), !dbg !240
  %ctag.ptr88 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr87, i32 0, i32 0, !dbg !240
  %ctag.i889 = load i8, ptr %ctag.ptr88, align 1, !dbg !240
  %ctag90 = zext i8 %ctag.i889 to i64, !dbg !240
  %match.cmp91 = icmp eq i64 %tag84, %ctag90, !dbg !240
  br i1 %match.cmp91, label %match.arm86, label %match.next92, !dbg !240

match.end85:                                      ; preds = %merge169, %merge148, %match.end100
  %match.val179 = load i64, ptr %match.res74, align 8, !dbg !242
  store i64 %match.val179, ptr %match.res66, align 8, !dbg !242
  br label %match.end68, !dbg !242

match.arm86:                                      ; preds = %tag.done78
  %subj.ptr2 = inttoptr i64 %payload73 to ptr, !dbg !240
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !240
  %payload93 = load i64, ptr %pay.ptr, align 8, !dbg !240
  %self94 = load i64, ptr %self, align 8, !dbg !240
  %call95 = call i64 @MirBuilder.build_block_stmts(i64 %self94, i64 %payload93), !dbg !240
  %xm.ptr96 = inttoptr i64 %payload93 to ptr, !dbg !240
  %fget97 = call i64 @BlockHirExpr.__field_get_result(ptr %xm.ptr96), !dbg !240
  %match.res98 = alloca i64, align 8, !dbg !240
  store i64 0, ptr %match.res98, align 8, !dbg !240
  %tag99 = and i64 %fget97, 255, !dbg !240
  %tag.val102 = call i64 @Option.Some(), !dbg !240
  %match.cmp103 = icmp eq i64 %tag99, %tag.val102, !dbg !240
  br i1 %match.cmp103, label %match.arm101, label %match.next104, !dbg !240

match.next92:                                     ; preds = %tag.done78
  %ctor.ptr130 = call ptr @HirExpr.If(), !dbg !243
  %ctag.ptr131 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr130, i32 0, i32 0, !dbg !243
  %ctag.i8132 = load i8, ptr %ctag.ptr131, align 1, !dbg !243
  %ctag133 = zext i8 %ctag.i8132 to i64, !dbg !243
  %match.cmp134 = icmp eq i64 %tag84, %ctag133, !dbg !243
  br i1 %match.cmp134, label %match.arm129, label %match.next135, !dbg !243

match.end100:                                     ; preds = %match.arm125, %match.next104, %merge110
  %match.val128 = load i64, ptr %match.res98, align 8, !dbg !243
  store i64 %match.val128, ptr %match.res74, align 8, !dbg !243
  br label %match.end85, !dbg !243

match.arm101:                                     ; preds = %match.arm86
  %payload105 = ashr i64 %fget97, 8, !dbg !240
  %has_result106 = load i64, ptr %has_result, align 8, !dbg !240
  %cond107 = trunc i64 %has_result106 to i1, !dbg !240
  br i1 %cond107, label %then108, label %else109, !dbg !240

match.next104:                                    ; preds = %match.arm86
  %tag.val126 = call i64 @Option.None(), !dbg !243
  %match.cmp127 = icmp eq i64 %tag99, %tag.val126, !dbg !243
  br i1 %match.cmp127, label %match.arm125, label %match.end100, !dbg !243

then108:                                          ; preds = %match.arm101
  %self111 = load i64, ptr %self, align 8, !dbg !243
  %a.ptr112 = inttoptr i64 %self111 to ptr, !dbg !243
  %a.ptr113 = inttoptr i64 %payload105 to ptr, !dbg !243
  %call114 = call ptr @MirBuilder.build_expr(ptr %a.ptr112, ptr %a.ptr113), !dbg !243
  %r.nat115 = ptrtoint ptr %call114 to i64, !dbg !243
  %else_val = alloca i64, align 8, !dbg !243
  store i64 %r.nat115, ptr %else_val, align 8, !dbg !243
    #dbg_declare(ptr %else_val, !219, !DIExpression(), !244)
  %self116 = load i64, ptr %self, align 8, !dbg !243
  %result_local117 = load i64, ptr %result_local, align 8, !dbg !243
  %call118 = call i64 @local_place(i64 %result_local117), !dbg !243
  %call119 = call i64 @use_operand(i64 %r.nat115), !dbg !243
  %e120 = load i64, ptr %e, align 8, !dbg !243
  %xm.ptr121 = inttoptr i64 %e120 to ptr, !dbg !243
  %fget122 = call i64 @IfHirExpr.__field_get_pos(ptr %xm.ptr121), !dbg !243
  %call123 = call i64 @MirBuilder.emit_assign(i64 %self116, i64 %call118, i64 %call119, i64 %fget122), !dbg !243
  br label %merge110, !dbg !243

else109:                                          ; preds = %match.arm101
  br label %merge110, !dbg !243

merge110:                                         ; preds = %else109, %then108
  %ifval124 = phi i64 [ %call123, %then108 ], [ 0, %else109 ], !dbg !243
  store i64 %ifval124, ptr %match.res98, align 8, !dbg !243
  br label %match.end100, !dbg !243

match.arm125:                                     ; preds = %match.next104
  br label %match.end100, !dbg !243

match.arm129:                                     ; preds = %match.next92
  %subj.ptr2136 = inttoptr i64 %payload73 to ptr, !dbg !243
  %pay.ptr137 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2136, i32 0, i32 1, !dbg !243
  %payload138 = load i64, ptr %pay.ptr137, align 8, !dbg !243
  %self139 = load i64, ptr %self, align 8, !dbg !245
  %a.ptr140 = inttoptr i64 %self139 to ptr, !dbg !245
  %a.ptr141 = inttoptr i64 %payload138 to ptr, !dbg !245
  %call142 = call ptr @MirBuilder.build_if_expr(ptr %a.ptr140, ptr %a.ptr141), !dbg !245
  %r.nat143 = ptrtoint ptr %call142 to i64, !dbg !245
  %nested_val = alloca i64, align 8, !dbg !245
  store i64 %r.nat143, ptr %nested_val, align 8, !dbg !245
    #dbg_declare(ptr %nested_val, !220, !DIExpression(), !246)
  %has_result144 = load i64, ptr %has_result, align 8, !dbg !245
  %cond145 = trunc i64 %has_result144 to i1, !dbg !245
  br i1 %cond145, label %then146, label %else147, !dbg !245

match.next135:                                    ; preds = %match.next92
  br label %match.arm158, !dbg !245

then146:                                          ; preds = %match.arm129
  %self149 = load i64, ptr %self, align 8, !dbg !245
  %result_local150 = load i64, ptr %result_local, align 8, !dbg !245
  %call151 = call i64 @local_place(i64 %result_local150), !dbg !245
  %call152 = call i64 @use_operand(i64 %r.nat143), !dbg !245
  %e153 = load i64, ptr %e, align 8, !dbg !245
  %xm.ptr154 = inttoptr i64 %e153 to ptr, !dbg !245
  %fget155 = call i64 @IfHirExpr.__field_get_pos(ptr %xm.ptr154), !dbg !245
  %call156 = call i64 @MirBuilder.emit_assign(i64 %self149, i64 %call151, i64 %call152, i64 %fget155), !dbg !245
  br label %merge148, !dbg !245

else147:                                          ; preds = %match.arm129
  br label %merge148, !dbg !245

merge148:                                         ; preds = %else147, %then146
  %ifval157 = phi i64 [ %call156, %then146 ], [ 0, %else147 ], !dbg !245
  store i64 %ifval157, ptr %match.res74, align 8, !dbg !245
  br label %match.end85, !dbg !245

match.arm158:                                     ; preds = %match.next135
  %self159 = load i64, ptr %self, align 8, !dbg !242
  %a.ptr160 = inttoptr i64 %self159 to ptr, !dbg !242
  %a.ptr161 = inttoptr i64 %payload73 to ptr, !dbg !242
  %call162 = call ptr @MirBuilder.build_expr(ptr %a.ptr160, ptr %a.ptr161), !dbg !242
  %r.nat163 = ptrtoint ptr %call162 to i64, !dbg !242
  %else_val164 = alloca i64, align 8, !dbg !242
  store i64 %r.nat163, ptr %else_val164, align 8, !dbg !242
    #dbg_declare(ptr %else_val164, !221, !DIExpression(), !247)
  %has_result165 = load i64, ptr %has_result, align 8, !dbg !242
  %cond166 = trunc i64 %has_result165 to i1, !dbg !242
  br i1 %cond166, label %then167, label %else168, !dbg !242

then167:                                          ; preds = %match.arm158
  %self170 = load i64, ptr %self, align 8, !dbg !242
  %result_local171 = load i64, ptr %result_local, align 8, !dbg !242
  %call172 = call i64 @local_place(i64 %result_local171), !dbg !242
  %call173 = call i64 @use_operand(i64 %r.nat163), !dbg !242
  %e174 = load i64, ptr %e, align 8, !dbg !242
  %xm.ptr175 = inttoptr i64 %e174 to ptr, !dbg !242
  %fget176 = call i64 @IfHirExpr.__field_get_pos(ptr %xm.ptr175), !dbg !242
  %call177 = call i64 @MirBuilder.emit_assign(i64 %self170, i64 %call172, i64 %call173, i64 %fget176), !dbg !242
  br label %merge169, !dbg !242

else168:                                          ; preds = %match.arm158
  br label %merge169, !dbg !242

merge169:                                         ; preds = %else168, %then167
  %ifval178 = phi i64 [ %call177, %then167 ], [ 0, %else168 ], !dbg !242
  store i64 %ifval178, ptr %match.res74, align 8, !dbg !242
  br label %match.end85, !dbg !242

match.arm180:                                     ; preds = %match.next72
  br label %match.end68, !dbg !242

then189:                                          ; preds = %match.end68
  %self192 = load i64, ptr %self, align 8, !dbg !242
  %call193 = call i64 @MirBuilder.emit_goto(i64 %self192, i64 %call9), !dbg !242
  br label %merge191, !dbg !242

else190:                                          ; preds = %match.end68
  br label %merge191, !dbg !242

merge191:                                         ; preds = %else190, %then189
  %ifval194 = phi i64 [ %call193, %then189 ], [ 0, %else190 ], !dbg !242
  %self195 = load i64, ptr %self, align 8, !dbg !242
  %call196 = call i64 @MirBuilder.switch_to_block(i64 %self195, i64 %call9), !dbg !242
  %has_result197 = load i64, ptr %has_result, align 8, !dbg !242
  %cond198 = trunc i64 %has_result197 to i1, !dbg !242
  br i1 %cond198, label %then199, label %else200, !dbg !242

then199:                                          ; preds = %merge191
  %result_local202 = load i64, ptr %result_local, align 8, !dbg !248
  %call203 = call i64 @local_place(i64 %result_local202), !dbg !248
  %call204 = call i64 @place_operand(i64 %call203), !dbg !248
  ret i64 %call204, !dbg !248

else200:                                          ; preds = %merge191
  br label %merge201, !dbg !248

merge201:                                         ; preds = %else200
  %call205 = call ptr @safe_const_unit(), !dbg !249
  %r.nat206 = ptrtoint ptr %call205 to i64, !dbg !249
  ret i64 %r.nat206, !dbg !249
}

declare ptr @HirExpr.Match(i64)

define i64 @MirBuilder.build_match_expr(ptr %0, ptr %1) !dbg !250 {
entry:
  %self = alloca ptr, align 8, !dbg !249
  store ptr %0, ptr %self, align 8, !dbg !249
  %e = alloca ptr, align 8, !dbg !249
  store ptr %1, ptr %e, align 8, !dbg !249
  %self1 = load i64, ptr %self, align 8, !dbg !266
  %e2 = load i64, ptr %e, align 8, !dbg !266
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !266
  %fget = call i64 @MatchHirExpr.__field_get_subject(ptr %xm.ptr), !dbg !266
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !266
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !266
  %call = call ptr @MirBuilder.build_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !266
  %r.nat = ptrtoint ptr %call to i64, !dbg !266
  %subject_op = alloca i64, align 8, !dbg !266
  store i64 %r.nat, ptr %subject_op, align 8, !dbg !266
    #dbg_declare(ptr %subject_op, !252, !DIExpression(), !267)
  %self4 = load i64, ptr %self, align 8, !dbg !268
  %call5 = call i64 @MirBuilder.create_block(i64 %self4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !268
  %merge_bb = alloca i64, align 8, !dbg !268
  store i64 %call5, ptr %merge_bb, align 8, !dbg !268
    #dbg_declare(ptr %merge_bb, !253, !DIExpression(), !269)
  %e6 = load i64, ptr %e, align 8, !dbg !270
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !270
  %fget8 = call i64 @MatchHirExpr.__field_get_typ(ptr %xm.ptr7), !dbg !270
  %result_type = alloca i64, align 8, !dbg !270
  store i64 %fget8, ptr %result_type, align 8, !dbg !270
    #dbg_declare(ptr %result_type, !254, !DIExpression(), !271)
  %has_result = alloca i64, align 8, !dbg !272
  store i64 0, ptr %has_result, align 8, !dbg !272
    #dbg_declare(ptr %has_result, !255, !DIExpression(), !273)
  %result_local = alloca i64, align 8, !dbg !274
  store i64 0, ptr %result_local, align 8, !dbg !274
    #dbg_declare(ptr %result_local, !256, !DIExpression(), !275)
  %match.res = alloca i64, align 8, !dbg !274
  store i64 0, ptr %match.res, align 8, !dbg !274
  %is.null = icmp eq i64 %fget8, 0, !dbg !274
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !274

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget8 to ptr, !dbg !274
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !274
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !274
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !274
  br label %tag.done, !dbg !274

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget8, 255, !dbg !274
  br label %tag.done, !dbg !274

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !274
  %ctor.ptr = call ptr @Type.Void(), !dbg !274
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !274
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !274
  %ctag = zext i8 %ctag.i8 to i64, !dbg !274
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !274
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !274

match.end:                                        ; preds = %match.arm9, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !276
  %e12 = load i64, ptr %e, align 8, !dbg !277
  %xm.ptr13 = inttoptr i64 %e12 to ptr, !dbg !277
  %fget14 = call i64 @MatchHirExpr.__field_get_arms(ptr %xm.ptr13), !dbg !277
  %call15 = call i64 @List.len(i64 %fget14), !dbg !277
  %num_arms = alloca i64, align 8, !dbg !277
  store i64 %call15, ptr %num_arms, align 8, !dbg !277
    #dbg_declare(ptr %num_arms, !257, !DIExpression(), !278)
  %i = alloca i64, align 8, !dbg !279
  store i64 0, ptr %i, align 8, !dbg !279
  br label %for.cond, !dbg !279

match.arm:                                        ; preds = %tag.done
  br label %match.end, !dbg !274

match.next:                                       ; preds = %tag.done
  br label %match.arm9, !dbg !274

match.arm9:                                       ; preds = %match.next
  store i64 1, ptr %has_result, align 8, !dbg !280
  %self10 = load i64, ptr %self, align 8, !dbg !276
  %call11 = call i64 @MirBuilder.new_temp(i64 %self10, i64 %fget8), !dbg !276
  store i64 %call11, ptr %result_local, align 8, !dbg !276
  store i64 %call11, ptr %match.res, align 8, !dbg !276
  br label %match.end, !dbg !276

for.cond:                                         ; preds = %for.inc, %match.end
  %i16 = load i64, ptr %i, align 8, !dbg !279
  %cmp = icmp slt i64 %i16, %call15, !dbg !279
  br i1 %cmp, label %for.body, label %for.end, !dbg !279

for.body:                                         ; preds = %for.cond
  %e17 = load i64, ptr %e, align 8, !dbg !281
  %xm.ptr18 = inttoptr i64 %e17 to ptr, !dbg !281
  %fget19 = call i64 @MatchHirExpr.__field_get_arms(ptr %xm.ptr18), !dbg !281
  %i20 = load i64, ptr %i, align 8, !dbg !281
  %idx = call i64 @List.__index(i64 %fget19, i64 %i20), !dbg !281
  %arm = alloca i64, align 8, !dbg !281
  store i64 %idx, ptr %arm, align 8, !dbg !281
    #dbg_declare(ptr %arm, !258, !DIExpression(), !282)
  %call21 = call i64 @HirMatchArm.__field_get_pattern(i64 %idx), !dbg !283
  %arm_pat = alloca i64, align 8, !dbg !283
  store i64 %call21, ptr %arm_pat, align 8, !dbg !283
    #dbg_declare(ptr %arm_pat, !259, !DIExpression(), !284)
  %call22 = call i64 @HirMatchArm.__field_get_pos(i64 %idx), !dbg !285
  %arm_pos = alloca i64, align 8, !dbg !285
  store i64 %call22, ptr %arm_pos, align 8, !dbg !285
    #dbg_declare(ptr %arm_pos, !260, !DIExpression(), !286)
  %call23 = call i64 @HirMatchArm.__field_get_body(i64 %idx), !dbg !287
  %arm_body = alloca i64, align 8, !dbg !287
  store i64 %call23, ptr %arm_body, align 8, !dbg !287
    #dbg_declare(ptr %arm_body, !261, !DIExpression(), !288)
  %self24 = load i64, ptr %self, align 8, !dbg !289
  %call25 = call i64 @MirBuilder.create_block(i64 %self24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !289
  %body_bb = alloca i64, align 8, !dbg !289
  store i64 %call25, ptr %body_bb, align 8, !dbg !289
    #dbg_declare(ptr %body_bb, !262, !DIExpression(), !290)
  %next_bb = alloca i64, align 8, !dbg !291
  store i64 %call5, ptr %next_bb, align 8, !dbg !291
    #dbg_declare(ptr %next_bb, !263, !DIExpression(), !292)
  %i26 = load i64, ptr %i, align 8, !dbg !291
  %add = add i64 %i26, 1, !dbg !291
  %lt = icmp slt i64 %add, %call15, !dbg !291
  %lt.i64 = zext i1 %lt to i64, !dbg !291
  %cond = trunc i64 %lt.i64 to i1, !dbg !291
  br i1 %cond, label %then, label %else, !dbg !291

for.inc:                                          ; preds = %merge81
  %i.cur = load i64, ptr %i, align 8, !dbg !293
  %i.next = add i64 %i.cur, 1, !dbg !293
  store i64 %i.next, ptr %i, align 8, !dbg !293
  br label %for.cond, !dbg !293

for.end:                                          ; preds = %for.cond
  %self86 = load i64, ptr %self, align 8, !dbg !293
  %call87 = call i64 @MirBuilder.switch_to_block(i64 %self86, i64 %call5), !dbg !293
  %has_result88 = load i64, ptr %has_result, align 8, !dbg !293
  %cond89 = trunc i64 %has_result88 to i1, !dbg !293
  br i1 %cond89, label %then90, label %else91, !dbg !293

then:                                             ; preds = %for.body
  %self27 = load i64, ptr %self, align 8, !dbg !294
  %call28 = call i64 @MirBuilder.create_block(i64 %self27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !294
  store i64 %call28, ptr %next_bb, align 8, !dbg !294
  br label %merge, !dbg !294

else:                                             ; preds = %for.body
  br label %merge, !dbg !294

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call28, %then ], [ 0, %else ], !dbg !294
  %self29 = load i64, ptr %self, align 8, !dbg !295
  %a.ptr30 = inttoptr i64 %self29 to ptr, !dbg !295
  %a.ptr31 = inttoptr i64 %r.nat to ptr, !dbg !295
  %a.ptr32 = inttoptr i64 %call21 to ptr, !dbg !295
  %a.ptr33 = inttoptr i64 %call22 to ptr, !dbg !295
  %call34 = call i64 @MirBuilder.build_pattern_test(ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33), !dbg !295
  %matches = alloca i64, align 8, !dbg !295
  store i64 %call34, ptr %matches, align 8, !dbg !295
    #dbg_declare(ptr %matches, !264, !DIExpression(), !296)
  %self35 = load i64, ptr %self, align 8, !dbg !295
  %next_bb36 = load i64, ptr %next_bb, align 8, !dbg !295
  %call37 = call i64 @MirBuilder.emit_branch(i64 %self35, i64 %call34, i64 %call25, i64 %next_bb36), !dbg !295
  %self38 = load i64, ptr %self, align 8, !dbg !295
  %call39 = call i64 @MirBuilder.switch_to_block(i64 %self38, i64 %call25), !dbg !295
  %self40 = load i64, ptr %self, align 8, !dbg !295
  %e41 = load i64, ptr %e, align 8, !dbg !295
  %xm.ptr42 = inttoptr i64 %e41 to ptr, !dbg !295
  %fget43 = call i64 @MatchHirExpr.__field_get_subject(ptr %xm.ptr42), !dbg !295
  %call44 = call i64 @hir_expr_type(i64 %fget43), !dbg !295
  %a.ptr45 = inttoptr i64 %self40 to ptr, !dbg !295
  %a.ptr46 = inttoptr i64 %r.nat to ptr, !dbg !295
  %a.ptr47 = inttoptr i64 %call21 to ptr, !dbg !295
  %a.ptr48 = inttoptr i64 %call44 to ptr, !dbg !295
  call void @MirBuilder.bind_pattern(ptr %a.ptr45, ptr %a.ptr46, ptr %a.ptr47, ptr %a.ptr48), !dbg !295
  %self49 = load i64, ptr %self, align 8, !dbg !293
  %a.ptr50 = inttoptr i64 %self49 to ptr, !dbg !293
  %a.ptr51 = inttoptr i64 %call23 to ptr, !dbg !293
  %call52 = call ptr @MirBuilder.build_expr(ptr %a.ptr50, ptr %a.ptr51), !dbg !293
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !293
  %arm_val = alloca i64, align 8, !dbg !293
  store i64 %r.nat53, ptr %arm_val, align 8, !dbg !293
    #dbg_declare(ptr %arm_val, !265, !DIExpression(), !297)
  %has_result54 = load i64, ptr %has_result, align 8, !dbg !293
  %cond55 = trunc i64 %has_result54 to i1, !dbg !293
  br i1 %cond55, label %then56, label %else57, !dbg !293

then56:                                           ; preds = %merge
  %self59 = load i64, ptr %self, align 8, !dbg !293
  %result_local60 = load i64, ptr %result_local, align 8, !dbg !293
  %call61 = call i64 @local_place(i64 %result_local60), !dbg !293
  %call62 = call i64 @use_operand(i64 %r.nat53), !dbg !293
  %call63 = call i64 @MirBuilder.emit_assign(i64 %self59, i64 %call61, i64 %call62, i64 %call22), !dbg !293
  br label %merge58, !dbg !293

else57:                                           ; preds = %merge
  br label %merge58, !dbg !293

merge58:                                          ; preds = %else57, %then56
  %ifval64 = phi i64 [ %call63, %then56 ], [ 0, %else57 ], !dbg !293
  %self65 = load i64, ptr %self, align 8, !dbg !293
  %call66 = call i64 @MirBuilder.current_block_terminated(i64 %self65), !dbg !293
  %not.cmp = icmp eq i64 %call66, 0, !dbg !293
  %not = zext i1 %not.cmp to i64, !dbg !293
  %cond67 = trunc i64 %not to i1, !dbg !293
  br i1 %cond67, label %then68, label %else69, !dbg !293

then68:                                           ; preds = %merge58
  %self71 = load i64, ptr %self, align 8, !dbg !293
  %call72 = call i64 @MirBuilder.emit_goto(i64 %self71, i64 %call5), !dbg !293
  br label %merge70, !dbg !293

else69:                                           ; preds = %merge58
  br label %merge70, !dbg !293

merge70:                                          ; preds = %else69, %then68
  %ifval73 = phi i64 [ %call72, %then68 ], [ 0, %else69 ], !dbg !293
  %i74 = load i64, ptr %i, align 8, !dbg !293
  %add75 = add i64 %i74, 1, !dbg !293
  %lt76 = icmp slt i64 %add75, %call15, !dbg !293
  %lt.i6477 = zext i1 %lt76 to i64, !dbg !293
  %cond78 = trunc i64 %lt.i6477 to i1, !dbg !293
  br i1 %cond78, label %then79, label %else80, !dbg !293

then79:                                           ; preds = %merge70
  %self82 = load i64, ptr %self, align 8, !dbg !293
  %next_bb83 = load i64, ptr %next_bb, align 8, !dbg !293
  %call84 = call i64 @MirBuilder.switch_to_block(i64 %self82, i64 %next_bb83), !dbg !293
  br label %merge81, !dbg !293

else80:                                           ; preds = %merge70
  br label %merge81, !dbg !293

merge81:                                          ; preds = %else80, %then79
  %ifval85 = phi i64 [ %call84, %then79 ], [ 0, %else80 ], !dbg !293
  br label %for.inc, !dbg !293

then90:                                           ; preds = %for.end
  %result_local93 = load i64, ptr %result_local, align 8, !dbg !298
  %call94 = call i64 @local_place(i64 %result_local93), !dbg !298
  %call95 = call i64 @place_operand(i64 %call94), !dbg !298
  ret i64 %call95, !dbg !298

else91:                                           ; preds = %for.end
  br label %merge92, !dbg !298

merge92:                                          ; preds = %else91
  %call96 = call ptr @safe_const_unit(), !dbg !299
  %r.nat97 = ptrtoint ptr %call96 to i64, !dbg !299
  ret i64 %r.nat97, !dbg !299
}

declare ptr @HirExpr.Block(i64)

define i64 @MirBuilder.build_block_expr(ptr %0, ptr %1) !dbg !300 {
entry:
  %self = alloca ptr, align 8, !dbg !301
  store ptr %0, ptr %self, align 8, !dbg !301
  %b = alloca ptr, align 8, !dbg !301
  store ptr %1, ptr %b, align 8, !dbg !301
  %self1 = load i64, ptr %self, align 8, !dbg !301
  %b2 = load i64, ptr %b, align 8, !dbg !301
  %call = call i64 @MirBuilder.build_block_stmts(i64 %self1, i64 %b2), !dbg !301
  %b3 = load i64, ptr %b, align 8, !dbg !301
  %xm.ptr = inttoptr i64 %b3 to ptr, !dbg !301
  %fget = call i64 @BlockHirExpr.__field_get_result(ptr %xm.ptr), !dbg !301
  %match.res = alloca i64, align 8, !dbg !301
  store i64 0, ptr %match.res, align 8, !dbg !301
  %tag = and i64 %fget, 255, !dbg !301
  %tag.val = call i64 @Option.Some(), !dbg !301
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !301
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !301

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !307
  ret i64 %match.val, !dbg !307

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !301
  %self4 = load i64, ptr %self, align 8, !dbg !308
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !308
  %a.ptr5 = inttoptr i64 %payload to ptr, !dbg !308
  %call6 = call ptr @MirBuilder.build_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !308
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !308
  ret i64 %r.nat, !dbg !308

match.next:                                       ; preds = %entry
  %tag.val8 = call i64 @Option.None(), !dbg !308
  %match.cmp9 = icmp eq i64 %tag, %tag.val8, !dbg !308
  br i1 %match.cmp9, label %match.arm7, label %match.end, !dbg !308

match.arm7:                                       ; preds = %match.next
  %call10 = call ptr @safe_const_unit(), !dbg !307
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !307
  ret i64 %r.nat11, !dbg !307
}

declare ptr @HirExpr.Closure(i64)

declare i64 @IntLitHirExpr.__field_get_value(i64)

declare i64 @FloatLitHirExpr.__field_get_value(i64)

declare i64 @StringLitHirExpr.__field_get_value(i64)

declare i64 @BoolLitHirExpr.__field_get_value(i64)

declare i64 @MirBuilder.resolve_binding(i64, i64)

declare i64 @IdentHirExpr.__field_get_id(i64)

declare i64 @place_operand(i64)

declare i64 @local_place(i64)

declare i64 @BinaryHirExpr.__field_get_op(i64)

declare i64 @TokenKind.KwAnd()

define i64 @MirBuilder.build_short_circuit_and(ptr %0, ptr %1) !dbg !309 {
entry:
  %self = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %self, align 8, !dbg !86
  %e = alloca ptr, align 8, !dbg !86
  store ptr %1, ptr %e, align 8, !dbg !86
  %self1 = load i64, ptr %self, align 8, !dbg !317
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !317
  %call = call i64 @MirBuilder.new_temp(i64 %self1, i64 %TYPE_BOOL), !dbg !317
  %result = alloca i64, align 8, !dbg !317
  store i64 %call, ptr %result, align 8, !dbg !317
    #dbg_declare(ptr %result, !311, !DIExpression(), !318)
  %self2 = load i64, ptr %self, align 8, !dbg !319
  %e3 = load i64, ptr %e, align 8, !dbg !319
  %xm.ptr = inttoptr i64 %e3 to ptr, !dbg !319
  %fget = call i64 @BinaryHirExpr.__field_get_left(ptr %xm.ptr), !dbg !319
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !319
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !319
  %call5 = call ptr @MirBuilder.build_expr(ptr %a.ptr, ptr %a.ptr4), !dbg !319
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !319
  %left = alloca i64, align 8, !dbg !319
  store i64 %r.nat, ptr %left, align 8, !dbg !319
    #dbg_declare(ptr %left, !312, !DIExpression(), !320)
  %self6 = load i64, ptr %self, align 8, !dbg !321
  %call7 = call i64 @MirBuilder.create_block(i64 %self6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !321
  %rhs_bb = alloca i64, align 8, !dbg !321
  store i64 %call7, ptr %rhs_bb, align 8, !dbg !321
    #dbg_declare(ptr %rhs_bb, !313, !DIExpression(), !322)
  %self8 = load i64, ptr %self, align 8, !dbg !323
  %call9 = call i64 @MirBuilder.create_block(i64 %self8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !323
  %merge_bb = alloca i64, align 8, !dbg !323
  store i64 %call9, ptr %merge_bb, align 8, !dbg !323
    #dbg_declare(ptr %merge_bb, !314, !DIExpression(), !324)
  %self10 = load i64, ptr %self, align 8, !dbg !325
  %call11 = call i64 @MirBuilder.create_block(i64 %self10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !325
  %false_bb = alloca i64, align 8, !dbg !325
  store i64 %call11, ptr %false_bb, align 8, !dbg !325
    #dbg_declare(ptr %false_bb, !315, !DIExpression(), !326)
  %self12 = load i64, ptr %self, align 8, !dbg !325
  %call13 = call i64 @MirBuilder.emit_branch(i64 %self12, i64 %r.nat, i64 %call7, i64 %call11), !dbg !325
  %self14 = load i64, ptr %self, align 8, !dbg !325
  %call15 = call i64 @MirBuilder.switch_to_block(i64 %self14, i64 %call11), !dbg !325
  %self16 = load i64, ptr %self, align 8, !dbg !325
  %call17 = call i64 @local_place(i64 %call), !dbg !325
  %call18 = call ptr @safe_const_bool(i1 false), !dbg !325
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !325
  %call20 = call i64 @use_operand(i64 %r.nat19), !dbg !325
  %e21 = load i64, ptr %e, align 8, !dbg !325
  %xm.ptr22 = inttoptr i64 %e21 to ptr, !dbg !325
  %fget23 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr22), !dbg !325
  %call24 = call i64 @MirBuilder.emit_assign(i64 %self16, i64 %call17, i64 %call20, i64 %fget23), !dbg !325
  %self25 = load i64, ptr %self, align 8, !dbg !325
  %call26 = call i64 @MirBuilder.emit_goto(i64 %self25, i64 %call9), !dbg !325
  %self27 = load i64, ptr %self, align 8, !dbg !325
  %call28 = call i64 @MirBuilder.switch_to_block(i64 %self27, i64 %call7), !dbg !325
  %self29 = load i64, ptr %self, align 8, !dbg !327
  %e30 = load i64, ptr %e, align 8, !dbg !327
  %xm.ptr31 = inttoptr i64 %e30 to ptr, !dbg !327
  %fget32 = call i64 @BinaryHirExpr.__field_get_right(ptr %xm.ptr31), !dbg !327
  %a.ptr33 = inttoptr i64 %self29 to ptr, !dbg !327
  %a.ptr34 = inttoptr i64 %fget32 to ptr, !dbg !327
  %call35 = call ptr @MirBuilder.build_expr(ptr %a.ptr33, ptr %a.ptr34), !dbg !327
  %r.nat36 = ptrtoint ptr %call35 to i64, !dbg !327
  %right = alloca i64, align 8, !dbg !327
  store i64 %r.nat36, ptr %right, align 8, !dbg !327
    #dbg_declare(ptr %right, !316, !DIExpression(), !328)
  %self37 = load i64, ptr %self, align 8, !dbg !327
  %call38 = call i64 @local_place(i64 %call), !dbg !327
  %call39 = call i64 @use_operand(i64 %r.nat36), !dbg !327
  %e40 = load i64, ptr %e, align 8, !dbg !327
  %xm.ptr41 = inttoptr i64 %e40 to ptr, !dbg !327
  %fget42 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr41), !dbg !327
  %call43 = call i64 @MirBuilder.emit_assign(i64 %self37, i64 %call38, i64 %call39, i64 %fget42), !dbg !327
  %self44 = load i64, ptr %self, align 8, !dbg !327
  %call45 = call i64 @MirBuilder.emit_goto(i64 %self44, i64 %call9), !dbg !327
  %self46 = load i64, ptr %self, align 8, !dbg !327
  %call47 = call i64 @MirBuilder.switch_to_block(i64 %self46, i64 %call9), !dbg !327
  %call48 = call i64 @local_place(i64 %call), !dbg !329
  %call49 = call i64 @place_operand(i64 %call48), !dbg !329
  ret i64 %call49, !dbg !329
}

declare i64 @TokenKind.KwOr()

define i64 @MirBuilder.build_short_circuit_or(ptr %0, ptr %1) !dbg !93 {
entry:
  %self = alloca ptr, align 8, !dbg !329
  store ptr %0, ptr %self, align 8, !dbg !329
  %e = alloca ptr, align 8, !dbg !329
  store ptr %1, ptr %e, align 8, !dbg !329
  %self1 = load i64, ptr %self, align 8, !dbg !330
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !330
  %call = call i64 @MirBuilder.new_temp(i64 %self1, i64 %TYPE_BOOL), !dbg !330
  %result = alloca i64, align 8, !dbg !330
  store i64 %call, ptr %result, align 8, !dbg !330
    #dbg_declare(ptr %result, !95, !DIExpression(), !331)
  %self2 = load i64, ptr %self, align 8, !dbg !332
  %e3 = load i64, ptr %e, align 8, !dbg !332
  %xm.ptr = inttoptr i64 %e3 to ptr, !dbg !332
  %fget = call i64 @BinaryHirExpr.__field_get_left(ptr %xm.ptr), !dbg !332
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !332
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !332
  %call5 = call ptr @MirBuilder.build_expr(ptr %a.ptr, ptr %a.ptr4), !dbg !332
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !332
  %left = alloca i64, align 8, !dbg !332
  store i64 %r.nat, ptr %left, align 8, !dbg !332
    #dbg_declare(ptr %left, !96, !DIExpression(), !333)
  %self6 = load i64, ptr %self, align 8, !dbg !334
  %call7 = call i64 @MirBuilder.create_block(i64 %self6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !334
  %rhs_bb = alloca i64, align 8, !dbg !334
  store i64 %call7, ptr %rhs_bb, align 8, !dbg !334
    #dbg_declare(ptr %rhs_bb, !97, !DIExpression(), !335)
  %self8 = load i64, ptr %self, align 8, !dbg !336
  %call9 = call i64 @MirBuilder.create_block(i64 %self8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !336
  %merge_bb = alloca i64, align 8, !dbg !336
  store i64 %call9, ptr %merge_bb, align 8, !dbg !336
    #dbg_declare(ptr %merge_bb, !98, !DIExpression(), !337)
  %self10 = load i64, ptr %self, align 8, !dbg !338
  %call11 = call i64 @MirBuilder.create_block(i64 %self10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !338
  %true_bb = alloca i64, align 8, !dbg !338
  store i64 %call11, ptr %true_bb, align 8, !dbg !338
    #dbg_declare(ptr %true_bb, !99, !DIExpression(), !339)
  %self12 = load i64, ptr %self, align 8, !dbg !338
  %call13 = call i64 @MirBuilder.emit_branch(i64 %self12, i64 %r.nat, i64 %call11, i64 %call7), !dbg !338
  %self14 = load i64, ptr %self, align 8, !dbg !338
  %call15 = call i64 @MirBuilder.switch_to_block(i64 %self14, i64 %call11), !dbg !338
  %self16 = load i64, ptr %self, align 8, !dbg !338
  %call17 = call i64 @local_place(i64 %call), !dbg !338
  %call18 = call ptr @safe_const_bool(i1 true), !dbg !338
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !338
  %call20 = call i64 @use_operand(i64 %r.nat19), !dbg !338
  %e21 = load i64, ptr %e, align 8, !dbg !338
  %xm.ptr22 = inttoptr i64 %e21 to ptr, !dbg !338
  %fget23 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr22), !dbg !338
  %call24 = call i64 @MirBuilder.emit_assign(i64 %self16, i64 %call17, i64 %call20, i64 %fget23), !dbg !338
  %self25 = load i64, ptr %self, align 8, !dbg !338
  %call26 = call i64 @MirBuilder.emit_goto(i64 %self25, i64 %call9), !dbg !338
  %self27 = load i64, ptr %self, align 8, !dbg !338
  %call28 = call i64 @MirBuilder.switch_to_block(i64 %self27, i64 %call7), !dbg !338
  %self29 = load i64, ptr %self, align 8, !dbg !340
  %e30 = load i64, ptr %e, align 8, !dbg !340
  %xm.ptr31 = inttoptr i64 %e30 to ptr, !dbg !340
  %fget32 = call i64 @BinaryHirExpr.__field_get_right(ptr %xm.ptr31), !dbg !340
  %a.ptr33 = inttoptr i64 %self29 to ptr, !dbg !340
  %a.ptr34 = inttoptr i64 %fget32 to ptr, !dbg !340
  %call35 = call ptr @MirBuilder.build_expr(ptr %a.ptr33, ptr %a.ptr34), !dbg !340
  %r.nat36 = ptrtoint ptr %call35 to i64, !dbg !340
  %right = alloca i64, align 8, !dbg !340
  store i64 %r.nat36, ptr %right, align 8, !dbg !340
    #dbg_declare(ptr %right, !100, !DIExpression(), !341)
  %self37 = load i64, ptr %self, align 8, !dbg !340
  %call38 = call i64 @local_place(i64 %call), !dbg !340
  %call39 = call i64 @use_operand(i64 %r.nat36), !dbg !340
  %e40 = load i64, ptr %e, align 8, !dbg !340
  %xm.ptr41 = inttoptr i64 %e40 to ptr, !dbg !340
  %fget42 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr41), !dbg !340
  %call43 = call i64 @MirBuilder.emit_assign(i64 %self37, i64 %call38, i64 %call39, i64 %fget42), !dbg !340
  %self44 = load i64, ptr %self, align 8, !dbg !340
  %call45 = call i64 @MirBuilder.emit_goto(i64 %self44, i64 %call9), !dbg !340
  %self46 = load i64, ptr %self, align 8, !dbg !340
  %call47 = call i64 @MirBuilder.switch_to_block(i64 %self46, i64 %call9), !dbg !340
  %call48 = call i64 @local_place(i64 %call), !dbg !92
  %call49 = call i64 @place_operand(i64 %call48), !dbg !92
  ret i64 %call49, !dbg !92
}

declare i64 @BinaryHirExpr.__field_get_left(i64)

declare i64 @BinaryHirExpr.__field_get_right(i64)

declare i64 @MirBuilder.new_temp(i64, i64)

declare i64 @BinaryHirExpr.__field_get_typ(i64)

declare ptr @MirRVal.BinaryOp(i64)

declare i64 @MirBuilder.emit_assign(i64, i64, i64, i64)

declare i64 @BinaryHirExpr.__field_get_pos(i64)

declare i64 @MirBuilder.create_block(i64, i64)

declare i64 @MirBuilder.emit_branch(i64, i64, i64, i64)

declare i64 @MirBuilder.switch_to_block(i64, i64)

declare i64 @use_operand(i64)

declare i64 @MirBuilder.emit_goto(i64, i64)

declare i64 @UnaryHirExpr.__field_get_operand(i64)

declare i64 @UnaryHirExpr.__field_get_typ(i64)

declare ptr @MirRVal.UnaryOp(i64)

declare i64 @UnaryHirExpr.__field_get_op(i64)

declare i64 @UnaryHirExpr.__field_get_pos(i64)

define internal ptr @extract_func_name(ptr %0) !dbg !342 {
entry:
  %e = alloca ptr, align 8, !dbg !307
  store ptr %0, ptr %e, align 8, !dbg !307
  %e1 = load ptr, ptr %e, align 8, !dbg !307
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !307
  %match.res = alloca i64, align 8, !dbg !307
  store i64 0, ptr %match.res, align 8, !dbg !307
  %is.null = icmp eq i64 %v.i64, 0, !dbg !307
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !307

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !307
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !307
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !307
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !307
  br label %tag.done, !dbg !307

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !307
  br label %tag.done, !dbg !307

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !307
  %ctor.ptr = call ptr @HirExpr.Ident(), !dbg !307
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !307
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !307
  %ctag = zext i8 %ctag.i8 to i64, !dbg !307
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !307
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !307

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !345
  %ret.ptr18 = inttoptr i64 %match.val to ptr, !dbg !345
  ret ptr %ret.ptr18, !dbg !345

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !307
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !307
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !307
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !346
  %fget = call i64 @IdentHirExpr.__field_get_name(ptr %xm.ptr), !dbg !346
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !346
  ret ptr %ret.ptr, !dbg !346

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @HirExpr.FieldAccess(), !dbg !346
  %ctag.ptr4 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !346
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !346
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !346
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !346
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !346

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !346
  %pay.ptr10 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !346
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !346
  %xm.ptr12 = inttoptr i64 %payload11 to ptr, !dbg !347
  %fget13 = call i64 @FieldAccessHirExpr.__field_get_object(ptr %xm.ptr12), !dbg !347
  %a.ptr = inttoptr i64 %fget13 to ptr, !dbg !347
  %call = call ptr @extract_func_name(ptr %a.ptr), !dbg !347
  %r.nat = ptrtoint ptr %call to i64, !dbg !347
  %base = alloca i64, align 8, !dbg !347
  store i64 %r.nat, ptr %base, align 8, !dbg !347
    #dbg_declare(ptr %base, !344, !DIExpression(), !348)
  %concat = call ptr @__vela_string_concat(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !349
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !349
  %field = call i64 @FieldAccessHirExpr.__field_get_field_name(i64 %payload11), !dbg !349
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !349
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !349
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !349
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !349
  %ret.ptr16 = inttoptr i64 %concat.i6415 to ptr, !dbg !349
  ret ptr %ret.ptr16, !dbg !349

match.next8:                                      ; preds = %match.next
  br label %match.arm17, !dbg !349

match.arm17:                                      ; preds = %match.next8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !345
}

declare i64 @CallHirExpr.__field_get_func(i64)

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @CallHirExpr.__field_get_args(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @CallHirExpr.__field_get_typ(i64)

declare i64 @Type.Void()

declare i64 @MirBuilder.emit_void_call(i64, i64, i64, i64)

declare i64 @CallHirExpr.__field_get_pos(i64)

declare i64 @MirBuilder.emit_call(i64, i64, i64, i64, i64, i64)

declare i64 @MirBuilder.build_place(i64, i64)

declare i64 @FieldAccessHirExpr.__field_get_object(i64)

declare ptr @MirProj.Field(i64)

declare i64 @FieldAccessHirExpr.__field_get_field_index(i64)

declare i64 @FieldAccessHirExpr.__field_get_field_name(i64)

declare i64 @FieldAccessHirExpr.__field_get_typ(i64)

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare i64 @IndexHirExpr.__field_get_object(i64)

declare i64 @IndexHirExpr.__field_get_index(i64)

declare i64 @hir_expr_type(i64)

declare i64 @hir_expr_pos(i64)

declare ptr @MirProj.Index(i64)

declare i64 @IndexHirExpr.__field_get_typ(i64)

declare i64 @StructLitHirExpr.__field_get_fields(i64)

declare i64 @HirFieldInit.__field_get_value(i64)

declare i64 @StructLitHirExpr.__field_get_typ(i64)

declare ptr @MirRVal.Aggregate(i64)

declare i64 @MirAggKind.Struct(i64)

declare i64 @StructLitHirExpr.__field_get_name(i64)

declare i64 @StructLitHirExpr.__field_get_pos(i64)

declare i64 @ArrayLitHirExpr.__field_get_elems(i64)

declare i64 @ArrayLitHirExpr.__field_get_typ(i64)

declare ptr @MirAggKind.Array()

declare i64 @ArrayLitHirExpr.__field_get_pos(i64)

declare i64 @IfHirExpr.__field_get_cond(i64)

declare i64 @IfHirExpr.__field_get_typ(i64)

declare i64 @MirBuilder.build_block_stmts(i64, i64)

declare i64 @IfHirExpr.__field_get_then_block(i64)

declare i64 @BlockHirExpr.__field_get_result(i64)

declare i64 @Option.Some()

declare i64 @IfHirExpr.__field_get_pos(i64)

declare i64 @Option.None()

declare i64 @MirBuilder.current_block_terminated(i64)

declare i64 @IfHirExpr.__field_get_else_branch(i64)

declare i64 @MatchHirExpr.__field_get_subject(i64)

declare i64 @MatchHirExpr.__field_get_typ(i64)

declare i64 @MatchHirExpr.__field_get_arms(i64)

declare i64 @HirMatchArm.__field_get_pattern(i64)

declare i64 @HirMatchArm.__field_get_pos(i64)

declare i64 @HirMatchArm.__field_get_body(i64)

define i64 @MirBuilder.build_pattern_test(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !350 {
entry:
  %self = alloca ptr, align 8, !dbg !299
  store ptr %0, ptr %self, align 8, !dbg !299
  %subject = alloca ptr, align 8, !dbg !299
  store i64 %1, ptr %subject, align 8, !dbg !299
  %pat = alloca ptr, align 8, !dbg !299
  store ptr %2, ptr %pat, align 8, !dbg !299
  %pos = alloca i64, align 8, !dbg !299
  store i64 %3, ptr %pos, align 8, !dbg !299
  %pat1 = load ptr, ptr %pat, align 8, !dbg !299
  %v.i64 = ptrtoint ptr %pat1 to i64, !dbg !299
  %match.res = alloca i64, align 8, !dbg !299
  store i64 0, ptr %match.res, align 8, !dbg !299
  %is.null = icmp eq i64 %v.i64, 0, !dbg !299
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !299

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !299
  %tag.ptr = getelementptr inbounds nuw %HirPattern, ptr %subj.ptr, i32 0, i32 0, !dbg !299
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !299
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !299
  br label %tag.done, !dbg !299

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !299
  br label %tag.done, !dbg !299

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !299
  %ctor.ptr = call ptr @HirPattern.Wildcard(), !dbg !299
  %ctag.ptr = getelementptr inbounds nuw %HirPattern, ptr %ctor.ptr, i32 0, i32 0, !dbg !299
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !299
  %ctag = zext i8 %ctag.i8 to i64, !dbg !299
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !299
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !299

match.end:                                        ; preds = %match.next20
  %match.val = load i64, ptr %match.res, align 8, !dbg !355
  ret i64 %match.val, !dbg !355

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !299
  %pay.ptr = getelementptr inbounds nuw %HirPattern, ptr %subj.ptr2, i32 0, i32 1, !dbg !299
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !299
  %call = call ptr @safe_const_bool(i1 true), !dbg !356
  %r.nat = ptrtoint ptr %call to i64, !dbg !356
  ret i64 %r.nat, !dbg !356

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @HirPattern.Ident(), !dbg !356
  %ctag.ptr4 = getelementptr inbounds nuw %HirPattern, ptr %ctor.ptr3, i32 0, i32 0, !dbg !356
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !356
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !356
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !356
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !356

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !356
  %pay.ptr10 = getelementptr inbounds nuw %HirPattern, ptr %subj.ptr29, i32 0, i32 1, !dbg !356
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !356
  %call12 = call ptr @safe_const_bool(i1 true), !dbg !357
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !357
  ret i64 %r.nat13, !dbg !357

match.next8:                                      ; preds = %match.next
  %ctor.ptr15 = call ptr @HirPattern.Literal(), !dbg !357
  %ctag.ptr16 = getelementptr inbounds nuw %HirPattern, ptr %ctor.ptr15, i32 0, i32 0, !dbg !357
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !357
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !357
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !357
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !357

match.arm14:                                      ; preds = %match.next8
  %subj.ptr221 = inttoptr i64 %v.i64 to ptr, !dbg !357
  %pay.ptr22 = getelementptr inbounds nuw %HirPattern, ptr %subj.ptr221, i32 0, i32 1, !dbg !357
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !357
  %self24 = load i64, ptr %self, align 8, !dbg !358
  %xm.ptr = inttoptr i64 %payload23 to ptr, !dbg !358
  %fget = call i64 @LiteralHirPattern.__field_get_expr(ptr %xm.ptr), !dbg !358
  %a.ptr = inttoptr i64 %self24 to ptr, !dbg !358
  %a.ptr25 = inttoptr i64 %fget to ptr, !dbg !358
  %call26 = call ptr @MirBuilder.build_expr(ptr %a.ptr, ptr %a.ptr25), !dbg !358
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !358
  %lit_op = alloca i64, align 8, !dbg !358
  store i64 %r.nat27, ptr %lit_op, align 8, !dbg !358
    #dbg_declare(ptr %lit_op, !352, !DIExpression(), !359)
  %self28 = load i64, ptr %self, align 8, !dbg !360
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !360
  %call29 = call i64 @MirBuilder.new_temp(i64 %self28, i64 %TYPE_BOOL), !dbg !360
  %tmp = alloca i64, align 8, !dbg !360
  store i64 %call29, ptr %tmp, align 8, !dbg !360
    #dbg_declare(ptr %tmp, !353, !DIExpression(), !361)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !362
  %etag = call i64 @TokenKind.Eq(), !dbg !362
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !362
  store i64 %etag, ptr %field, align 8, !dbg !362
  %subject30 = load ptr, ptr %subject, align 8, !dbg !362
  %v.i6431 = ptrtoint ptr %subject30 to i64, !dbg !362
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !362
  store i64 %v.i6431, ptr %field32, align 8, !dbg !362
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !362
  store i64 %r.nat27, ptr %field33, align 8, !dbg !362
  %TYPE_BOOL34 = load i64, ptr @TYPE_BOOL, align 8, !dbg !362
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !362
  store i64 %TYPE_BOOL34, ptr %field35, align 8, !dbg !362
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !362
  %enum.ptr = call ptr @MirRVal.BinaryOp(i64 %struct.i64), !dbg !362
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !362
  %rval = alloca i64, align 8, !dbg !362
  store i64 %enum.i64, ptr %rval, align 8, !dbg !362
    #dbg_declare(ptr %rval, !354, !DIExpression(), !363)
  %self36 = load i64, ptr %self, align 8, !dbg !362
  %call37 = call i64 @local_place(i64 %call29), !dbg !362
  %pos38 = load i64, ptr %pos, align 8, !dbg !362
  %call39 = call i64 @MirBuilder.emit_assign(i64 %self36, i64 %call37, i64 %enum.i64, i64 %pos38), !dbg !362
  %call40 = call i64 @local_place(i64 %call29), !dbg !364
  %call41 = call i64 @place_operand(i64 %call40), !dbg !364
  ret i64 %call41, !dbg !364

match.next20:                                     ; preds = %match.next8
  %ctor.ptr43 = call ptr @HirPattern.Variant(), !dbg !364
  %ctag.ptr44 = getelementptr inbounds nuw %HirPattern, ptr %ctor.ptr43, i32 0, i32 0, !dbg !364
  %ctag.i845 = load i8, ptr %ctag.ptr44, align 1, !dbg !364
  %ctag46 = zext i8 %ctag.i845 to i64, !dbg !364
  %match.cmp47 = icmp eq i64 %tag, %ctag46, !dbg !364
  br i1 %match.cmp47, label %match.arm42, label %match.end, !dbg !364

match.arm42:                                      ; preds = %match.next20
  %subj.ptr248 = inttoptr i64 %v.i64 to ptr, !dbg !364
  %pay.ptr49 = getelementptr inbounds nuw %HirPattern, ptr %subj.ptr248, i32 0, i32 1, !dbg !364
  %payload50 = load i64, ptr %pay.ptr49, align 8, !dbg !364
  %call51 = call ptr @safe_const_bool(i1 true), !dbg !355
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !355
  ret i64 %r.nat52, !dbg !355
}

define void @MirBuilder.bind_pattern(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !302 {
entry:
  %self = alloca ptr, align 8, !dbg !355
  store ptr %0, ptr %self, align 8, !dbg !355
  %subject = alloca ptr, align 8, !dbg !355
  store i64 %1, ptr %subject, align 8, !dbg !355
  %pat = alloca ptr, align 8, !dbg !355
  store ptr %2, ptr %pat, align 8, !dbg !355
  %subject_type = alloca ptr, align 8, !dbg !355
  store i64 %3, ptr %subject_type, align 8, !dbg !355
  %pat1 = load ptr, ptr %pat, align 8, !dbg !355
  %v.i64 = ptrtoint ptr %pat1 to i64, !dbg !355
  %match.res = alloca i64, align 8, !dbg !355
  store i64 0, ptr %match.res, align 8, !dbg !355
  %is.null = icmp eq i64 %v.i64, 0, !dbg !355
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !355

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !355
  %tag.ptr = getelementptr inbounds nuw %HirPattern, ptr %subj.ptr, i32 0, i32 0, !dbg !355
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !355
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !355
  br label %tag.done, !dbg !355

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !355
  br label %tag.done, !dbg !355

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !355
  %ctor.ptr = call ptr @HirPattern.Ident(), !dbg !355
  %ctag.ptr = getelementptr inbounds nuw %HirPattern, ptr %ctor.ptr, i32 0, i32 0, !dbg !355
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !355
  %ctag = zext i8 %ctag.i8 to i64, !dbg !355
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !355
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !355

match.end:                                        ; preds = %for.end, %match.next33, %match.arm27, %match.arm17, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !301
  ret void, !dbg !301

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !355
  %pay.ptr = getelementptr inbounds nuw %HirPattern, ptr %subj.ptr2, i32 0, i32 1, !dbg !355
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !355
  %self2 = load i64, ptr %self, align 8, !dbg !365
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !365
  %fget = call i64 @IdentHirPattern.__field_get_name(ptr %xm.ptr), !dbg !365
  %subject_type3 = load ptr, ptr %subject_type, align 8, !dbg !365
  %v.i644 = ptrtoint ptr %subject_type3 to i64, !dbg !365
  %etag = call i64 @MirLocalKind.Variable(), !dbg !365
  %call = call i64 @MirBuilder.new_named_local(i64 %self2, i64 %fget, i64 %v.i644, i64 %etag), !dbg !365
  %lid = alloca i64, align 8, !dbg !365
  store i64 %call, ptr %lid, align 8, !dbg !365
    #dbg_declare(ptr %lid, !304, !DIExpression(), !366)
  %self5 = load i64, ptr %self, align 8, !dbg !365
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !365
  %fget7 = call i64 @IdentHirPattern.__field_get_id(ptr %xm.ptr6), !dbg !365
  %call8 = call i64 @MirBuilder.bind(i64 %self5, i64 %fget7, i64 %call), !dbg !365
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !367
  %fget10 = call i64 @IdentHirPattern.__field_get_pos(ptr %xm.ptr9), !dbg !367
  %pos = alloca i64, align 8, !dbg !367
  store i64 %fget10, ptr %pos, align 8, !dbg !367
    #dbg_declare(ptr %pos, !305, !DIExpression(), !368)
  %self11 = load i64, ptr %self, align 8, !dbg !367
  %call12 = call i64 @local_place(i64 %call), !dbg !367
  %subject13 = load ptr, ptr %subject, align 8, !dbg !367
  %v.i6414 = ptrtoint ptr %subject13 to i64, !dbg !367
  %call15 = call i64 @use_operand(i64 %v.i6414), !dbg !367
  %call16 = call i64 @MirBuilder.emit_assign(i64 %self11, i64 %call12, i64 %call15, i64 %fget10), !dbg !367
  store i64 %call16, ptr %match.res, align 8, !dbg !367
  br label %match.end, !dbg !367

match.next:                                       ; preds = %tag.done
  %ctor.ptr18 = call ptr @HirPattern.Wildcard(), !dbg !367
  %ctag.ptr19 = getelementptr inbounds nuw %HirPattern, ptr %ctor.ptr18, i32 0, i32 0, !dbg !367
  %ctag.i820 = load i8, ptr %ctag.ptr19, align 1, !dbg !367
  %ctag21 = zext i8 %ctag.i820 to i64, !dbg !367
  %match.cmp22 = icmp eq i64 %tag, %ctag21, !dbg !367
  br i1 %match.cmp22, label %match.arm17, label %match.next23, !dbg !367

match.arm17:                                      ; preds = %match.next
  %subj.ptr224 = inttoptr i64 %v.i64 to ptr, !dbg !367
  %pay.ptr25 = getelementptr inbounds nuw %HirPattern, ptr %subj.ptr224, i32 0, i32 1, !dbg !367
  %payload26 = load i64, ptr %pay.ptr25, align 8, !dbg !367
  br label %match.end, !dbg !367

match.next23:                                     ; preds = %match.next
  %ctor.ptr28 = call ptr @HirPattern.Literal(), !dbg !367
  %ctag.ptr29 = getelementptr inbounds nuw %HirPattern, ptr %ctor.ptr28, i32 0, i32 0, !dbg !367
  %ctag.i830 = load i8, ptr %ctag.ptr29, align 1, !dbg !367
  %ctag31 = zext i8 %ctag.i830 to i64, !dbg !367
  %match.cmp32 = icmp eq i64 %tag, %ctag31, !dbg !367
  br i1 %match.cmp32, label %match.arm27, label %match.next33, !dbg !367

match.arm27:                                      ; preds = %match.next23
  %subj.ptr234 = inttoptr i64 %v.i64 to ptr, !dbg !367
  %pay.ptr35 = getelementptr inbounds nuw %HirPattern, ptr %subj.ptr234, i32 0, i32 1, !dbg !367
  %payload36 = load i64, ptr %pay.ptr35, align 8, !dbg !367
  br label %match.end, !dbg !367

match.next33:                                     ; preds = %match.next23
  %ctor.ptr38 = call ptr @HirPattern.Variant(), !dbg !367
  %ctag.ptr39 = getelementptr inbounds nuw %HirPattern, ptr %ctor.ptr38, i32 0, i32 0, !dbg !367
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !367
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !367
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !367
  br i1 %match.cmp42, label %match.arm37, label %match.end, !dbg !367

match.arm37:                                      ; preds = %match.next33
  %subj.ptr243 = inttoptr i64 %v.i64 to ptr, !dbg !367
  %pay.ptr44 = getelementptr inbounds nuw %HirPattern, ptr %subj.ptr243, i32 0, i32 1, !dbg !367
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !367
  %xm.ptr46 = inttoptr i64 %payload45 to ptr, !dbg !369
  %fget47 = call i64 @VariantHirPattern.__field_get_inner(ptr %xm.ptr46), !dbg !369
  %call48 = call i64 @List.len(i64 %fget47), !dbg !369
  %i = alloca i64, align 8, !dbg !369
  store i64 0, ptr %i, align 8, !dbg !369
  br label %for.cond, !dbg !369

for.cond:                                         ; preds = %for.inc, %match.arm37
  %i49 = load i64, ptr %i, align 8, !dbg !369
  %cmp = icmp slt i64 %i49, %call48, !dbg !369
  br i1 %cmp, label %for.body, label %for.end, !dbg !369

for.body:                                         ; preds = %for.cond
  %xm.ptr50 = inttoptr i64 %payload45 to ptr, !dbg !301
  %fget51 = call i64 @VariantHirPattern.__field_get_inner(ptr %xm.ptr50), !dbg !301
  %i52 = load i64, ptr %i, align 8, !dbg !301
  %idx = call i64 @List.__index(i64 %fget51, i64 %i52), !dbg !301
  %inner = alloca i64, align 8, !dbg !301
  store i64 %idx, ptr %inner, align 8, !dbg !301
    #dbg_declare(ptr %inner, !306, !DIExpression(), !370)
  %self53 = load i64, ptr %self, align 8, !dbg !301
  %subject54 = load ptr, ptr %subject, align 8, !dbg !301
  %v.i6455 = ptrtoint ptr %subject54 to i64, !dbg !301
  %subject_type56 = load ptr, ptr %subject_type, align 8, !dbg !301
  %v.i6457 = ptrtoint ptr %subject_type56 to i64, !dbg !301
  %a.ptr = inttoptr i64 %self53 to ptr, !dbg !301
  %a.ptr58 = inttoptr i64 %v.i6455 to ptr, !dbg !301
  %a.ptr59 = inttoptr i64 %idx to ptr, !dbg !301
  %a.ptr60 = inttoptr i64 %v.i6457 to ptr, !dbg !301
  call void @MirBuilder.bind_pattern(ptr %a.ptr, ptr %a.ptr58, ptr %a.ptr59, ptr %a.ptr60), !dbg !301
  br label %for.inc, !dbg !301

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !301
  %i.next = add i64 %i.cur, 1, !dbg !301
  store i64 %i.next, ptr %i, align 8, !dbg !301
  br label %for.cond, !dbg !301

for.end:                                          ; preds = %for.cond
  br label %match.end, !dbg !301
}

declare ptr @HirPattern.Wildcard(i64)

declare ptr @HirPattern.Ident(i64)

declare ptr @HirPattern.Literal(i64)

declare i64 @LiteralHirPattern.__field_get_expr(i64)

declare i64 @TokenKind.Eq()

declare ptr @HirPattern.Variant(i64)

declare i64 @MirBuilder.new_named_local(i64, i64, i64, i64)

declare i64 @IdentHirPattern.__field_get_name(i64)

declare i64 @MirLocalKind.Variable()

declare i64 @MirBuilder.bind(i64, i64, i64)

declare i64 @IdentHirPattern.__field_get_id(i64)

declare i64 @IdentHirPattern.__field_get_pos(i64)

declare i64 @VariantHirPattern.__field_get_inner(i64)

declare i64 @IdentHirExpr.__field_get_name(i64)

declare ptr @__vela_string_concat(ptr, ptr)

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
!9 = !DILocation(line: 42, scope: !2)
!10 = !DILocation(line: 43, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "safe_const_bool", linkageName: "safe_const_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13}
!13 = !DILocalVariable(name: "c", scope: !11, file: !1, line: 46, type: !7)
!14 = !DILocation(line: 46, column: 5, scope: !11)
!15 = !DILocation(line: 46, scope: !11)
!16 = !DILocation(line: 47, column: 5, scope: !11)
!17 = distinct !DISubprogram(name: "safe_const_string", linkageName: "safe_const_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19}
!19 = !DILocalVariable(name: "c", scope: !17, file: !1, line: 50, type: !7)
!20 = !DILocation(line: 50, column: 5, scope: !17)
!21 = !DILocation(line: 50, scope: !17)
!22 = !DILocation(line: 51, column: 5, scope: !17)
!23 = distinct !DISubprogram(name: "safe_const_float", linkageName: "safe_const_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25}
!25 = !DILocalVariable(name: "c", scope: !23, file: !1, line: 54, type: !7)
!26 = !DILocation(line: 54, column: 5, scope: !23)
!27 = !DILocation(line: 54, scope: !23)
!28 = !DILocation(line: 55, column: 5, scope: !23)
!29 = distinct !DISubprogram(name: "safe_const_unit", linkageName: "safe_const_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "c", scope: !29, file: !1, line: 58, type: !7)
!32 = !DILocation(line: 58, column: 5, scope: !29)
!33 = !DILocation(line: 58, scope: !29)
!34 = !DILocation(line: 59, column: 5, scope: !29)
!35 = distinct !DISubprogram(name: "MirBuilder.build_expr", linkageName: "MirBuilder.build_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 89, column: 17, scope: !35)
!37 = !DILocation(line: 71, column: 17, scope: !35)
!38 = !DILocation(line: 73, column: 38, scope: !35)
!39 = !DILocation(line: 74, column: 39, scope: !35)
!40 = !DILocation(line: 75, column: 37, scope: !35)
!41 = !DILocation(line: 76, column: 35, scope: !35)
!42 = !DILocation(line: 77, column: 36, scope: !35)
!43 = !DILocation(line: 78, column: 35, scope: !35)
!44 = !DILocation(line: 79, column: 34, scope: !35)
!45 = !DILocation(line: 80, column: 41, scope: !35)
!46 = !DILocation(line: 81, column: 35, scope: !35)
!47 = !DILocation(line: 82, column: 39, scope: !35)
!48 = !DILocation(line: 83, column: 38, scope: !35)
!49 = !DILocation(line: 84, column: 32, scope: !35)
!50 = !DILocation(line: 85, column: 35, scope: !35)
!51 = !DILocation(line: 86, column: 35, scope: !35)
!52 = distinct !DISubprogram(name: "MirBuilder.build_int_lit", linkageName: "MirBuilder.build_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 99, column: 9, scope: !52)
!54 = distinct !DISubprogram(name: "MirBuilder.build_float_lit", linkageName: "MirBuilder.build_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56}
!56 = !DILocalVariable(name: "s", scope: !54, file: !1, line: 104, type: !7)
!57 = !DILocation(line: 104, column: 9, scope: !54)
!58 = !DILocation(line: 104, scope: !54)
!59 = !DILocation(line: 105, column: 9, scope: !54)
!60 = distinct !DISubprogram(name: "MirBuilder.build_string_lit", linkageName: "MirBuilder.build_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 109, column: 9, scope: !60)
!62 = distinct !DISubprogram(name: "MirBuilder.build_bool_lit", linkageName: "MirBuilder.build_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 113, column: 9, scope: !62)
!64 = distinct !DISubprogram(name: "MirBuilder.build_ident", linkageName: "MirBuilder.build_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66}
!66 = !DILocalVariable(name: "lid", scope: !64, file: !1, line: 121, type: !7)
!67 = !DILocation(line: 121, column: 9, scope: !64)
!68 = !DILocation(line: 121, scope: !64)
!69 = !DILocation(line: 122, column: 9, scope: !64)
!70 = distinct !DISubprogram(name: "MirBuilder.build_binary", linkageName: "MirBuilder.build_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73, !74, !75}
!72 = !DILocalVariable(name: "left", scope: !70, file: !1, line: 137, type: !7)
!73 = !DILocalVariable(name: "right", scope: !70, file: !1, line: 138, type: !7)
!74 = !DILocalVariable(name: "tmp", scope: !70, file: !1, line: 139, type: !7)
!75 = !DILocalVariable(name: "rval", scope: !70, file: !1, line: 140, type: !7)
!76 = !DILocation(line: 132, column: 13, scope: !70)
!77 = !DILocation(line: 135, column: 13, scope: !70)
!78 = !DILocation(line: 137, column: 9, scope: !70)
!79 = !DILocation(line: 137, scope: !70)
!80 = !DILocation(line: 138, column: 9, scope: !70)
!81 = !DILocation(line: 138, scope: !70)
!82 = !DILocation(line: 139, column: 9, scope: !70)
!83 = !DILocation(line: 139, scope: !70)
!84 = !DILocation(line: 140, column: 9, scope: !70)
!85 = !DILocation(line: 140, scope: !70)
!86 = !DILocation(line: 147, column: 9, scope: !70)
!87 = distinct !DISubprogram(name: "MirBuilder.build_unary", linkageName: "MirBuilder.build_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91}
!89 = !DILocalVariable(name: "operand", scope: !87, file: !1, line: 195, type: !7)
!90 = !DILocalVariable(name: "tmp", scope: !87, file: !1, line: 196, type: !7)
!91 = !DILocalVariable(name: "rval", scope: !87, file: !1, line: 197, type: !7)
!92 = !DILocation(line: 191, column: 9, scope: !93)
!93 = distinct !DISubprogram(name: "MirBuilder.build_short_circuit_or", linkageName: "MirBuilder.build_short_circuit_or", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97, !98, !99, !100}
!95 = !DILocalVariable(name: "result", scope: !93, file: !1, line: 173, type: !7)
!96 = !DILocalVariable(name: "left", scope: !93, file: !1, line: 174, type: !7)
!97 = !DILocalVariable(name: "rhs_bb", scope: !93, file: !1, line: 175, type: !7)
!98 = !DILocalVariable(name: "merge_bb", scope: !93, file: !1, line: 176, type: !7)
!99 = !DILocalVariable(name: "true_bb", scope: !93, file: !1, line: 177, type: !7)
!100 = !DILocalVariable(name: "right", scope: !93, file: !1, line: 186, type: !7)
!101 = !DILocation(line: 195, column: 9, scope: !87)
!102 = !DILocation(line: 195, scope: !87)
!103 = !DILocation(line: 196, column: 9, scope: !87)
!104 = !DILocation(line: 196, scope: !87)
!105 = !DILocation(line: 197, column: 9, scope: !87)
!106 = !DILocation(line: 197, scope: !87)
!107 = !DILocation(line: 203, column: 9, scope: !87)
!108 = distinct !DISubprogram(name: "MirBuilder.build_call_expr", linkageName: "MirBuilder.build_call_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111, !112, !113, !114, !115}
!110 = !DILocalVariable(name: "func_name", scope: !108, file: !1, line: 211, type: !7)
!111 = !DILocalVariable(name: "args", scope: !108, file: !1, line: 212, type: !7)
!112 = !DILocalVariable(name: "arg", scope: !108, file: !1, line: 214, type: !7)
!113 = !DILocalVariable(name: "arg_op", scope: !108, file: !1, line: 215, type: !7)
!114 = !DILocalVariable(name: "ret_type", scope: !108, file: !1, line: 218, type: !7)
!115 = !DILocalVariable(name: "tmp", scope: !108, file: !1, line: 226, type: !7)
!116 = !DILocation(line: 211, column: 9, scope: !108)
!117 = !DILocation(line: 211, scope: !108)
!118 = !DILocation(line: 212, column: 9, scope: !108)
!119 = !DILocation(line: 212, scope: !108)
!120 = !DILocation(line: 213, column: 9, scope: !108)
!121 = !DILocation(line: 214, column: 13, scope: !108)
!122 = !DILocation(line: 214, scope: !108)
!123 = !DILocation(line: 215, column: 13, scope: !108)
!124 = !DILocation(line: 215, scope: !108)
!125 = !DILocation(line: 218, column: 9, scope: !108)
!126 = !DILocation(line: 218, scope: !108)
!127 = !DILocation(line: 228, column: 17, scope: !108)
!128 = !DILocation(line: 223, column: 17, scope: !108)
!129 = !DILocation(line: 226, column: 17, scope: !108)
!130 = !DILocation(line: 226, scope: !108)
!131 = distinct !DISubprogram(name: "MirBuilder.build_field_access", linkageName: "MirBuilder.build_field_access", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133, !134, !135, !136}
!133 = !DILocalVariable(name: "base", scope: !131, file: !1, line: 238, type: !7)
!134 = !DILocalVariable(name: "projs", scope: !131, file: !1, line: 243, type: !7)
!135 = !DILocalVariable(name: "fp", scope: !131, file: !1, line: 244, type: !7)
!136 = !DILocalVariable(name: "place", scope: !131, file: !1, line: 250, type: !7)
!137 = !DILocation(line: 238, column: 9, scope: !131)
!138 = !DILocation(line: 238, scope: !131)
!139 = !DILocation(line: 243, column: 9, scope: !131)
!140 = !DILocation(line: 243, scope: !131)
!141 = !DILocation(line: 244, column: 9, scope: !131)
!142 = !DILocation(line: 244, scope: !131)
!143 = !DILocation(line: 250, column: 9, scope: !131)
!144 = !DILocation(line: 250, scope: !131)
!145 = !DILocation(line: 251, column: 9, scope: !131)
!146 = distinct !DISubprogram(name: "MirBuilder.build_index_expr", linkageName: "MirBuilder.build_index_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149, !150, !151, !152, !153, !154}
!148 = !DILocalVariable(name: "base", scope: !146, file: !1, line: 255, type: !7)
!149 = !DILocalVariable(name: "index_op", scope: !146, file: !1, line: 256, type: !7)
!150 = !DILocalVariable(name: "index_local", scope: !146, file: !1, line: 257, type: !7)
!151 = !DILocalVariable(name: "pos", scope: !146, file: !1, line: 258, type: !7)
!152 = !DILocalVariable(name: "projs", scope: !146, file: !1, line: 262, type: !7)
!153 = !DILocalVariable(name: "ip", scope: !146, file: !1, line: 263, type: !7)
!154 = !DILocalVariable(name: "place", scope: !146, file: !1, line: 268, type: !7)
!155 = !DILocation(line: 255, column: 9, scope: !146)
!156 = !DILocation(line: 255, scope: !146)
!157 = !DILocation(line: 256, column: 9, scope: !146)
!158 = !DILocation(line: 256, scope: !146)
!159 = !DILocation(line: 257, column: 9, scope: !146)
!160 = !DILocation(line: 257, scope: !146)
!161 = !DILocation(line: 258, column: 9, scope: !146)
!162 = !DILocation(line: 258, scope: !146)
!163 = !DILocation(line: 262, column: 9, scope: !146)
!164 = !DILocation(line: 262, scope: !146)
!165 = !DILocation(line: 263, column: 9, scope: !146)
!166 = !DILocation(line: 263, scope: !146)
!167 = !DILocation(line: 268, column: 9, scope: !146)
!168 = !DILocation(line: 268, scope: !146)
!169 = !DILocation(line: 269, column: 9, scope: !146)
!170 = distinct !DISubprogram(name: "MirBuilder.build_struct_lit", linkageName: "MirBuilder.build_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173, !174, !175, !176}
!172 = !DILocalVariable(name: "fields", scope: !170, file: !1, line: 277, type: !7)
!173 = !DILocalVariable(name: "field", scope: !170, file: !1, line: 280, type: !7)
!174 = !DILocalVariable(name: "val", scope: !170, file: !1, line: 281, type: !7)
!175 = !DILocalVariable(name: "tmp", scope: !170, file: !1, line: 284, type: !7)
!176 = !DILocalVariable(name: "rval", scope: !170, file: !1, line: 285, type: !7)
!177 = !DILocation(line: 277, column: 9, scope: !170)
!178 = !DILocation(line: 277, scope: !170)
!179 = !DILocation(line: 278, column: 9, scope: !170)
!180 = !DILocation(line: 280, column: 13, scope: !170)
!181 = !DILocation(line: 280, scope: !170)
!182 = !DILocation(line: 281, column: 13, scope: !170)
!183 = !DILocation(line: 281, scope: !170)
!184 = !DILocation(line: 284, column: 9, scope: !170)
!185 = !DILocation(line: 284, scope: !170)
!186 = !DILocation(line: 285, column: 9, scope: !170)
!187 = !DILocation(line: 285, scope: !170)
!188 = !DILocation(line: 291, column: 9, scope: !170)
!189 = distinct !DISubprogram(name: "MirBuilder.build_array_lit", linkageName: "MirBuilder.build_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191, !192, !193, !194, !195}
!191 = !DILocalVariable(name: "elems", scope: !189, file: !1, line: 295, type: !7)
!192 = !DILocalVariable(name: "elem", scope: !189, file: !1, line: 297, type: !7)
!193 = !DILocalVariable(name: "val", scope: !189, file: !1, line: 298, type: !7)
!194 = !DILocalVariable(name: "tmp", scope: !189, file: !1, line: 301, type: !7)
!195 = !DILocalVariable(name: "rval", scope: !189, file: !1, line: 302, type: !7)
!196 = !DILocation(line: 295, column: 9, scope: !189)
!197 = !DILocation(line: 295, scope: !189)
!198 = !DILocation(line: 296, column: 9, scope: !189)
!199 = !DILocation(line: 297, column: 13, scope: !189)
!200 = !DILocation(line: 297, scope: !189)
!201 = !DILocation(line: 298, column: 13, scope: !189)
!202 = !DILocation(line: 298, scope: !189)
!203 = !DILocation(line: 301, column: 9, scope: !189)
!204 = !DILocation(line: 301, scope: !189)
!205 = !DILocation(line: 302, column: 9, scope: !189)
!206 = !DILocation(line: 302, scope: !189)
!207 = !DILocation(line: 308, column: 9, scope: !189)
!208 = distinct !DISubprogram(name: "MirBuilder.build_if_expr", linkageName: "MirBuilder.build_if_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !209)
!209 = !{!210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221}
!210 = !DILocalVariable(name: "cond_op", scope: !208, file: !1, line: 316, type: !7)
!211 = !DILocalVariable(name: "then_bb", scope: !208, file: !1, line: 317, type: !7)
!212 = !DILocalVariable(name: "else_bb", scope: !208, file: !1, line: 318, type: !7)
!213 = !DILocalVariable(name: "merge_bb", scope: !208, file: !1, line: 319, type: !7)
!214 = !DILocalVariable(name: "result_type", scope: !208, file: !1, line: 320, type: !7)
!215 = !DILocalVariable(name: "has_result", scope: !208, file: !1, line: 322, type: !7)
!216 = !DILocalVariable(name: "result_local", scope: !208, file: !1, line: 323, type: !7)
!217 = !DILocalVariable(name: "then_blk", scope: !208, file: !1, line: 338, type: !7)
!218 = !DILocalVariable(name: "then_val", scope: !208, file: !1, line: 342, type: !7)
!219 = !DILocalVariable(name: "else_val", scope: !208, file: !1, line: 362, type: !7)
!220 = !DILocalVariable(name: "nested_val", scope: !208, file: !1, line: 371, type: !7)
!221 = !DILocalVariable(name: "else_val", scope: !208, file: !1, line: 377, type: !7)
!222 = !DILocation(line: 316, column: 9, scope: !208)
!223 = !DILocation(line: 316, scope: !208)
!224 = !DILocation(line: 317, column: 9, scope: !208)
!225 = !DILocation(line: 317, scope: !208)
!226 = !DILocation(line: 318, column: 9, scope: !208)
!227 = !DILocation(line: 318, scope: !208)
!228 = !DILocation(line: 319, column: 9, scope: !208)
!229 = !DILocation(line: 319, scope: !208)
!230 = !DILocation(line: 320, column: 9, scope: !208)
!231 = !DILocation(line: 320, scope: !208)
!232 = !DILocation(line: 322, column: 9, scope: !208)
!233 = !DILocation(line: 322, scope: !208)
!234 = !DILocation(line: 323, column: 9, scope: !208)
!235 = !DILocation(line: 323, scope: !208)
!236 = !DILocation(line: 328, column: 30, scope: !208)
!237 = !DILocation(line: 338, column: 9, scope: !208)
!238 = !DILocation(line: 338, scope: !208)
!239 = !DILocation(line: 327, column: 28, scope: !208)
!240 = !DILocation(line: 342, column: 21, scope: !208)
!241 = !DILocation(line: 342, scope: !208)
!242 = !DILocation(line: 377, column: 25, scope: !208)
!243 = !DILocation(line: 362, column: 37, scope: !208)
!244 = !DILocation(line: 362, scope: !208)
!245 = !DILocation(line: 371, column: 25, scope: !208)
!246 = !DILocation(line: 371, scope: !208)
!247 = !DILocation(line: 377, scope: !208)
!248 = !DILocation(line: 392, column: 13, scope: !208)
!249 = !DILocation(line: 394, column: 9, scope: !208)
!250 = distinct !DISubprogram(name: "MirBuilder.build_match_expr", linkageName: "MirBuilder.build_match_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265}
!252 = !DILocalVariable(name: "subject_op", scope: !250, file: !1, line: 402, type: !7)
!253 = !DILocalVariable(name: "merge_bb", scope: !250, file: !1, line: 403, type: !7)
!254 = !DILocalVariable(name: "result_type", scope: !250, file: !1, line: 404, type: !7)
!255 = !DILocalVariable(name: "has_result", scope: !250, file: !1, line: 405, type: !7)
!256 = !DILocalVariable(name: "result_local", scope: !250, file: !1, line: 406, type: !7)
!257 = !DILocalVariable(name: "num_arms", scope: !250, file: !1, line: 415, type: !7)
!258 = !DILocalVariable(name: "arm", scope: !250, file: !1, line: 418, type: !7)
!259 = !DILocalVariable(name: "arm_pat", scope: !250, file: !1, line: 419, type: !7)
!260 = !DILocalVariable(name: "arm_pos", scope: !250, file: !1, line: 420, type: !7)
!261 = !DILocalVariable(name: "arm_body", scope: !250, file: !1, line: 421, type: !7)
!262 = !DILocalVariable(name: "body_bb", scope: !250, file: !1, line: 422, type: !7)
!263 = !DILocalVariable(name: "next_bb", scope: !250, file: !1, line: 423, type: !7)
!264 = !DILocalVariable(name: "matches", scope: !250, file: !1, line: 428, type: !7)
!265 = !DILocalVariable(name: "arm_val", scope: !250, file: !1, line: 434, type: !7)
!266 = !DILocation(line: 402, column: 9, scope: !250)
!267 = !DILocation(line: 402, scope: !250)
!268 = !DILocation(line: 403, column: 9, scope: !250)
!269 = !DILocation(line: 403, scope: !250)
!270 = !DILocation(line: 404, column: 9, scope: !250)
!271 = !DILocation(line: 404, scope: !250)
!272 = !DILocation(line: 405, column: 9, scope: !250)
!273 = !DILocation(line: 405, scope: !250)
!274 = !DILocation(line: 406, column: 9, scope: !250)
!275 = !DILocation(line: 406, scope: !250)
!276 = !DILocation(line: 411, column: 30, scope: !250)
!277 = !DILocation(line: 415, column: 9, scope: !250)
!278 = !DILocation(line: 415, scope: !250)
!279 = !DILocation(line: 416, column: 9, scope: !250)
!280 = !DILocation(line: 410, column: 28, scope: !250)
!281 = !DILocation(line: 418, column: 13, scope: !250)
!282 = !DILocation(line: 418, scope: !250)
!283 = !DILocation(line: 419, column: 13, scope: !250)
!284 = !DILocation(line: 419, scope: !250)
!285 = !DILocation(line: 420, column: 13, scope: !250)
!286 = !DILocation(line: 420, scope: !250)
!287 = !DILocation(line: 421, column: 13, scope: !250)
!288 = !DILocation(line: 421, scope: !250)
!289 = !DILocation(line: 422, column: 13, scope: !250)
!290 = !DILocation(line: 422, scope: !250)
!291 = !DILocation(line: 423, column: 13, scope: !250)
!292 = !DILocation(line: 423, scope: !250)
!293 = !DILocation(line: 434, column: 13, scope: !250)
!294 = !DILocation(line: 425, column: 25, scope: !250)
!295 = !DILocation(line: 428, column: 13, scope: !250)
!296 = !DILocation(line: 428, scope: !250)
!297 = !DILocation(line: 434, scope: !250)
!298 = !DILocation(line: 449, column: 13, scope: !250)
!299 = !DILocation(line: 451, column: 9, scope: !250)
!300 = distinct !DISubprogram(name: "MirBuilder.build_block_expr", linkageName: "MirBuilder.build_block_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!301 = !DILocation(line: 498, column: 21, scope: !302)
!302 = distinct !DISubprogram(name: "MirBuilder.bind_pattern", linkageName: "MirBuilder.bind_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !303)
!303 = !{!304, !305, !306}
!304 = !DILocalVariable(name: "lid", scope: !302, file: !1, line: 488, type: !7)
!305 = !DILocalVariable(name: "pos", scope: !302, file: !1, line: 490, type: !7)
!306 = !DILocalVariable(name: "inner", scope: !302, file: !1, line: 498, type: !7)
!307 = !DILocation(line: 516, column: 17, scope: !300)
!308 = !DILocation(line: 513, column: 17, scope: !300)
!309 = distinct !DISubprogram(name: "MirBuilder.build_short_circuit_and", linkageName: "MirBuilder.build_short_circuit_and", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !310)
!310 = !{!311, !312, !313, !314, !315, !316}
!311 = !DILocalVariable(name: "result", scope: !309, file: !1, line: 151, type: !7)
!312 = !DILocalVariable(name: "left", scope: !309, file: !1, line: 152, type: !7)
!313 = !DILocalVariable(name: "rhs_bb", scope: !309, file: !1, line: 153, type: !7)
!314 = !DILocalVariable(name: "merge_bb", scope: !309, file: !1, line: 154, type: !7)
!315 = !DILocalVariable(name: "false_bb", scope: !309, file: !1, line: 156, type: !7)
!316 = !DILocalVariable(name: "right", scope: !309, file: !1, line: 164, type: !7)
!317 = !DILocation(line: 151, column: 9, scope: !309)
!318 = !DILocation(line: 151, scope: !309)
!319 = !DILocation(line: 152, column: 9, scope: !309)
!320 = !DILocation(line: 152, scope: !309)
!321 = !DILocation(line: 153, column: 9, scope: !309)
!322 = !DILocation(line: 153, scope: !309)
!323 = !DILocation(line: 154, column: 9, scope: !309)
!324 = !DILocation(line: 154, scope: !309)
!325 = !DILocation(line: 156, column: 9, scope: !309)
!326 = !DILocation(line: 156, scope: !309)
!327 = !DILocation(line: 164, column: 9, scope: !309)
!328 = !DILocation(line: 164, scope: !309)
!329 = !DILocation(line: 169, column: 9, scope: !309)
!330 = !DILocation(line: 173, column: 9, scope: !93)
!331 = !DILocation(line: 173, scope: !93)
!332 = !DILocation(line: 174, column: 9, scope: !93)
!333 = !DILocation(line: 174, scope: !93)
!334 = !DILocation(line: 175, column: 9, scope: !93)
!335 = !DILocation(line: 175, scope: !93)
!336 = !DILocation(line: 176, column: 9, scope: !93)
!337 = !DILocation(line: 176, scope: !93)
!338 = !DILocation(line: 177, column: 9, scope: !93)
!339 = !DILocation(line: 177, scope: !93)
!340 = !DILocation(line: 186, column: 9, scope: !93)
!341 = !DILocation(line: 186, scope: !93)
!342 = distinct !DISubprogram(name: "extract_func_name", linkageName: "extract_func_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !343)
!343 = !{!344}
!344 = !DILocalVariable(name: "base", scope: !342, file: !1, line: 532, type: !7)
!345 = !DILocation(line: 536, column: 13, scope: !342)
!346 = !DILocation(line: 529, column: 13, scope: !342)
!347 = !DILocation(line: 532, column: 13, scope: !342)
!348 = !DILocation(line: 532, scope: !342)
!349 = !DILocation(line: 533, column: 13, scope: !342)
!350 = distinct !DISubprogram(name: "MirBuilder.build_pattern_test", linkageName: "MirBuilder.build_pattern_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !351)
!351 = !{!352, !353, !354}
!352 = !DILocalVariable(name: "lit_op", scope: !350, file: !1, line: 465, type: !7)
!353 = !DILocalVariable(name: "tmp", scope: !350, file: !1, line: 466, type: !7)
!354 = !DILocalVariable(name: "rval", scope: !350, file: !1, line: 467, type: !7)
!355 = !DILocation(line: 478, column: 17, scope: !350)
!356 = !DILocation(line: 458, column: 17, scope: !350)
!357 = !DILocation(line: 462, column: 17, scope: !350)
!358 = !DILocation(line: 465, column: 17, scope: !350)
!359 = !DILocation(line: 465, scope: !350)
!360 = !DILocation(line: 466, column: 17, scope: !350)
!361 = !DILocation(line: 466, scope: !350)
!362 = !DILocation(line: 467, column: 17, scope: !350)
!363 = !DILocation(line: 467, scope: !350)
!364 = !DILocation(line: 474, column: 17, scope: !350)
!365 = !DILocation(line: 488, column: 17, scope: !302)
!366 = !DILocation(line: 488, scope: !302)
!367 = !DILocation(line: 490, column: 17, scope: !302)
!368 = !DILocation(line: 490, scope: !302)
!369 = !DILocation(line: 497, column: 17, scope: !302)
!370 = !DILocation(line: 498, scope: !302)
