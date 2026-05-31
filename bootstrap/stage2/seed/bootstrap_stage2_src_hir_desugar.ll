; ModuleID = 'bootstrap/stage2/src/hir/desugar.vl'
source_filename = "bootstrap/stage2/src/hir/desugar.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TYPE_I64 = external global i64
@TYPE_F64 = external global i64
@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_VOID = external global i64
@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer

define i64 @HirDesugar.__field_get_changes_made(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %changes_made = load i64, ptr %f.ptr, align 8
  ret i64 %changes_made
}

define i64 @HirDesugar.__field_set_changes_made(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirDesugar.new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @HirDesugar.changes(i64 %0) !dbg !6 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !7, !tbaa !8
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !7
  %changes_made = load i64, ptr %field, align 8, !dbg !7
  ret i64 %changes_made, !dbg !7
}

define i64 @HirDesugar.run(i64 %0, i64 %1) !dbg !12 {
entry:
  %self = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %self, align 8, !dbg !7
  %file = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %file, align 8, !dbg !7
  %decls = alloca i64, align 8, !dbg !17
  %call = call i64 @List.new(), !dbg !17
  store i64 %call, ptr %decls, align 8, !dbg !17, !tbaa !8
    #dbg_declare(ptr %decls, !14, !DIExpression(), !18)
  %file1 = load i64, ptr %file, align 8, !dbg !19, !tbaa !8
  %s.ptr = inttoptr i64 %file1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %decls2 = load i64, ptr %field, align 8, !dbg !19
  %call3 = call i64 @List.len(i64 %decls2), !dbg !19
  %i = alloca i64, align 8, !dbg !19
  store i64 0, ptr %i, align 8, !dbg !19
  br label %for.cond, !dbg !19

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !19
  %cmp = icmp slt i64 %i4, %call3, !dbg !19
  br i1 %cmp, label %for.body, label %for.end, !dbg !19

for.body:                                         ; preds = %for.cond
  %file5 = load i64, ptr %file, align 8, !dbg !20, !tbaa !8
  %s.ptr6 = inttoptr i64 %file5 to ptr, !dbg !20
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !20
  %decls8 = load i64, ptr %field7, align 8, !dbg !20
  %i9 = load i64, ptr %i, align 8, !dbg !20, !tbaa !8
  %idx = call i64 @List.__index(i64 %decls8, i64 %i9), !dbg !20
  %d = alloca i64, align 8, !dbg !20
  store i64 %idx, ptr %d, align 8, !dbg !20
    #dbg_declare(ptr %d, !16, !DIExpression(), !21)
  %decls10 = load i64, ptr %decls, align 8, !dbg !20, !tbaa !8
  %self11 = load i64, ptr %self, align 8, !dbg !20, !tbaa !8
  %call12 = call i64 @HirDesugar.desugar_decl(i64 %self11, i64 %idx), !dbg !20
  %call13 = call i64 @List.push(i64 %decls10, i64 %call12), !dbg !20
  br label %for.inc, !dbg !20

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !20
  %i.next = add i64 %i.cur, 1, !dbg !20
  store i64 %i.next, ptr %i, align 8, !dbg !20
  br label %for.cond, !dbg !20

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %file14 = load i64, ptr %file, align 8, !dbg !22, !tbaa !8
  %s.ptr15 = inttoptr i64 %file14 to ptr, !dbg !22
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !22
  %filename = load i64, ptr %field16, align 8, !dbg !22
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %filename, ptr %field17, align 8, !dbg !22
  %decls18 = load i64, ptr %decls, align 8, !dbg !22, !tbaa !8
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 %decls18, ptr %field19, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  ret i64 %struct.i64, !dbg !22
}

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @HirDesugar.desugar_decl(i64 %0, i64 %1) !dbg !23 {
entry:
  %self = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %self, align 8, !dbg !22
  %d = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %d, align 8, !dbg !22
  %d1 = load i64, ptr %d, align 8, !dbg !22, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !22
  store i64 0, ptr %match.res, align 8, !dbg !22
  %tag = and i64 %d1, 255, !dbg !22
  %match.cmp = icmp eq i64 %tag, 0, !dbg !22
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !22

match.end:                                        ; preds = %match.next21
  %match.val = load i64, ptr %match.res, align 8, !dbg !24
  ret i64 %match.val, !dbg !24

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %d1, 8, !dbg !22
  %self2 = load i64, ptr %self, align 8, !dbg !25, !tbaa !8
  %call = call i64 @HirDesugar.desugar_fn(i64 %self2, i64 %payload), !dbg !25
  %shl = shl i64 %call, 8, !dbg !25
  %enum = or i64 %shl, 0, !dbg !25
  ret i64 %enum, !dbg !25

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !25
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !25

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %d1, 8, !dbg !25
  %self7 = load i64, ptr %self, align 8, !dbg !26, !tbaa !8
  %call8 = call i64 @HirDesugar.desugar_struct_decl(i64 %self7, i64 %payload6), !dbg !26
  %shl9 = shl i64 %call8, 8, !dbg !26
  %enum10 = or i64 %shl9, 1, !dbg !26
  ret i64 %enum10, !dbg !26

match.next5:                                      ; preds = %match.next
  %match.cmp12 = icmp eq i64 %tag, 3, !dbg !26
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !26

match.arm11:                                      ; preds = %match.next5
  %payload14 = ashr i64 %d1, 8, !dbg !26
  %self15 = load i64, ptr %self, align 8, !dbg !27, !tbaa !8
  %call16 = call i64 @HirDesugar.desugar_impl_decl(i64 %self15, i64 %payload14), !dbg !27
  %shl17 = shl i64 %call16, 8, !dbg !27
  %enum18 = or i64 %shl17, 3, !dbg !27
  ret i64 %enum18, !dbg !27

match.next13:                                     ; preds = %match.next5
  %match.cmp20 = icmp eq i64 %tag, 4, !dbg !27
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !27

match.arm19:                                      ; preds = %match.next13
  %payload22 = ashr i64 %d1, 8, !dbg !27
  %self23 = load i64, ptr %self, align 8, !dbg !28, !tbaa !8
  %call24 = call i64 @HirDesugar.desugar_trait_decl(i64 %self23, i64 %payload22), !dbg !28
  %shl25 = shl i64 %call24, 8, !dbg !28
  %enum26 = or i64 %shl25, 4, !dbg !28
  ret i64 %enum26, !dbg !28

match.next21:                                     ; preds = %match.next13
  %match.cmp28 = icmp eq i64 %tag, 2, !dbg !28
  br i1 %match.cmp28, label %match.arm27, label %match.end, !dbg !28

match.arm27:                                      ; preds = %match.next21
  %payload29 = ashr i64 %d1, 8, !dbg !28
  %self30 = load i64, ptr %self, align 8, !dbg !24, !tbaa !8
  %call31 = call i64 @HirDesugar.desugar_enum_decl(i64 %self30, i64 %payload29), !dbg !24
  %shl32 = shl i64 %call31, 8, !dbg !24
  %enum33 = or i64 %shl32, 2, !dbg !24
  ret i64 %enum33, !dbg !24
}

define i64 @HirDesugar.desugar_fn(i64 %0, i64 %1) !dbg !29 {
entry:
  %self = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %self, align 8, !dbg !24
  %f = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %f, align 8, !dbg !24
  %self1 = load i64, ptr %self, align 8, !dbg !32, !tbaa !8
  %f2 = load i64, ptr %f, align 8, !dbg !32, !tbaa !8
  %s.ptr = inttoptr i64 %f2 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !32
  %body = load i64, ptr %field, align 8, !dbg !32
  %call = call i64 @HirDesugar.desugar_block(i64 %self1, i64 %body), !dbg !32
  %body3 = alloca i64, align 8, !dbg !32
  store i64 %call, ptr %body3, align 8, !dbg !32
    #dbg_declare(ptr %body3, !31, !DIExpression(), !33)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %f4 = load i64, ptr %f, align 8, !dbg !34, !tbaa !8
  %s.ptr5 = inttoptr i64 %f4 to ptr, !dbg !34
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !34
  %name = load i64, ptr %field6, align 8, !dbg !34
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 %name, ptr %field7, align 8, !dbg !34
  %f8 = load i64, ptr %f, align 8, !dbg !34, !tbaa !8
  %s.ptr9 = inttoptr i64 %f8 to ptr, !dbg !34
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !34
  %id = load i64, ptr %field10, align 8, !dbg !34
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 %id, ptr %field11, align 8, !dbg !34
  %f12 = load i64, ptr %f, align 8, !dbg !34, !tbaa !8
  %s.ptr13 = inttoptr i64 %f12 to ptr, !dbg !34
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !34
  %pos = load i64, ptr %field14, align 8, !dbg !34
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 %pos, ptr %field15, align 8, !dbg !34
  %f16 = load i64, ptr %f, align 8, !dbg !34, !tbaa !8
  %s.ptr17 = inttoptr i64 %f16 to ptr, !dbg !34
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !34
  %params = load i64, ptr %field18, align 8, !dbg !34
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !34
  store i64 %params, ptr %field19, align 8, !dbg !34
  %f20 = load i64, ptr %f, align 8, !dbg !34, !tbaa !8
  %s.ptr21 = inttoptr i64 %f20 to ptr, !dbg !34
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 4, !dbg !34
  %ret_type = load i64, ptr %field22, align 8, !dbg !34
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !34
  store i64 %ret_type, ptr %field23, align 8, !dbg !34
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !34
  store i64 %call, ptr %field24, align 8, !dbg !34
  %f25 = load i64, ptr %f, align 8, !dbg !34, !tbaa !8
  %s.ptr26 = inttoptr i64 %f25 to ptr, !dbg !34
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 6, !dbg !34
  %is_pub = load i64, ptr %field27, align 8, !dbg !34
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !34
  store i64 %is_pub, ptr %field28, align 8, !dbg !34
  %f29 = load i64, ptr %f, align 8, !dbg !34, !tbaa !8
  %s.ptr30 = inttoptr i64 %f29 to ptr, !dbg !34
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 7, !dbg !34
  %is_async = load i64, ptr %field31, align 8, !dbg !34
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !34
  store i64 %is_async, ptr %field32, align 8, !dbg !34
  %f33 = load i64, ptr %f, align 8, !dbg !34, !tbaa !8
  %s.ptr34 = inttoptr i64 %f33 to ptr, !dbg !34
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 8, !dbg !34
  %frame_struct_name = load i64, ptr %field35, align 8, !dbg !34
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !34
  store i64 %frame_struct_name, ptr %field36, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  ret i64 %struct.i64, !dbg !34
}

define i64 @HirDesugar.desugar_struct_decl(i64 %0, i64 %1) !dbg !35 {
entry:
  %self = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %self, align 8, !dbg !34
  %s = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %s, align 8, !dbg !34
  %methods = alloca i64, align 8, !dbg !39
  %call = call i64 @List.new(), !dbg !39
  store i64 %call, ptr %methods, align 8, !dbg !39, !tbaa !8
    #dbg_declare(ptr %methods, !37, !DIExpression(), !40)
  %s1 = load i64, ptr %s, align 8, !dbg !41, !tbaa !8
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !41
  %methods2 = load i64, ptr %field, align 8, !dbg !41
  %call3 = call i64 @List.len(i64 %methods2), !dbg !41
  %i = alloca i64, align 8, !dbg !41
  store i64 0, ptr %i, align 8, !dbg !41
  br label %for.cond, !dbg !41

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !41
  %cmp = icmp slt i64 %i4, %call3, !dbg !41
  br i1 %cmp, label %for.body, label %for.end, !dbg !41

for.body:                                         ; preds = %for.cond
  %s5 = load i64, ptr %s, align 8, !dbg !42, !tbaa !8
  %s.ptr6 = inttoptr i64 %s5 to ptr, !dbg !42
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !42
  %methods8 = load i64, ptr %field7, align 8, !dbg !42
  %i9 = load i64, ptr %i, align 8, !dbg !42, !tbaa !8
  %idx = call i64 @List.__index(i64 %methods8, i64 %i9), !dbg !42
  %m = alloca i64, align 8, !dbg !42
  store i64 %idx, ptr %m, align 8, !dbg !42
    #dbg_declare(ptr %m, !38, !DIExpression(), !43)
  %methods10 = load i64, ptr %methods, align 8, !dbg !42, !tbaa !8
  %self11 = load i64, ptr %self, align 8, !dbg !42, !tbaa !8
  %call12 = call i64 @HirDesugar.desugar_fn(i64 %self11, i64 %idx), !dbg !42
  %call13 = call i64 @List.push(i64 %methods10, i64 %call12), !dbg !42
  br label %for.inc, !dbg !42

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !42
  %i.next = add i64 %i.cur, 1, !dbg !42
  store i64 %i.next, ptr %i, align 8, !dbg !42
  br label %for.cond, !dbg !42

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %s14 = load i64, ptr %s, align 8, !dbg !44, !tbaa !8
  %s.ptr15 = inttoptr i64 %s14 to ptr, !dbg !44
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !44
  %name = load i64, ptr %field16, align 8, !dbg !44
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !44
  store i64 %name, ptr %field17, align 8, !dbg !44
  %s18 = load i64, ptr %s, align 8, !dbg !44, !tbaa !8
  %s.ptr19 = inttoptr i64 %s18 to ptr, !dbg !44
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !44
  %pos = load i64, ptr %field20, align 8, !dbg !44
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !44
  store i64 %pos, ptr %field21, align 8, !dbg !44
  %s22 = load i64, ptr %s, align 8, !dbg !44, !tbaa !8
  %s.ptr23 = inttoptr i64 %s22 to ptr, !dbg !44
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !44
  %fields = load i64, ptr %field24, align 8, !dbg !44
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !44
  store i64 %fields, ptr %field25, align 8, !dbg !44
  %methods26 = load i64, ptr %methods, align 8, !dbg !44, !tbaa !8
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !44
  store i64 %methods26, ptr %field27, align 8, !dbg !44
  %s28 = load i64, ptr %s, align 8, !dbg !44, !tbaa !8
  %s.ptr29 = inttoptr i64 %s28 to ptr, !dbg !44
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 4, !dbg !44
  %is_pub = load i64, ptr %field30, align 8, !dbg !44
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !44
  store i64 %is_pub, ptr %field31, align 8, !dbg !44
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !44
  ret i64 %struct.i64, !dbg !44
}

define i64 @HirDesugar.desugar_impl_decl(i64 %0, i64 %1) !dbg !45 {
entry:
  %self = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %self, align 8, !dbg !44
  %imp = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %imp, align 8, !dbg !44
  %methods = alloca i64, align 8, !dbg !49
  %call = call i64 @List.new(), !dbg !49
  store i64 %call, ptr %methods, align 8, !dbg !49, !tbaa !8
    #dbg_declare(ptr %methods, !47, !DIExpression(), !50)
  %imp1 = load i64, ptr %imp, align 8, !dbg !51, !tbaa !8
  %s.ptr = inttoptr i64 %imp1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !51
  %methods2 = load i64, ptr %field, align 8, !dbg !51
  %call3 = call i64 @List.len(i64 %methods2), !dbg !51
  %i = alloca i64, align 8, !dbg !51
  store i64 0, ptr %i, align 8, !dbg !51
  br label %for.cond, !dbg !51

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !51
  %cmp = icmp slt i64 %i4, %call3, !dbg !51
  br i1 %cmp, label %for.body, label %for.end, !dbg !51

for.body:                                         ; preds = %for.cond
  %imp5 = load i64, ptr %imp, align 8, !dbg !52, !tbaa !8
  %s.ptr6 = inttoptr i64 %imp5 to ptr, !dbg !52
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !52
  %methods8 = load i64, ptr %field7, align 8, !dbg !52
  %i9 = load i64, ptr %i, align 8, !dbg !52, !tbaa !8
  %idx = call i64 @List.__index(i64 %methods8, i64 %i9), !dbg !52
  %m = alloca i64, align 8, !dbg !52
  store i64 %idx, ptr %m, align 8, !dbg !52
    #dbg_declare(ptr %m, !48, !DIExpression(), !53)
  %methods10 = load i64, ptr %methods, align 8, !dbg !52, !tbaa !8
  %self11 = load i64, ptr %self, align 8, !dbg !52, !tbaa !8
  %call12 = call i64 @HirDesugar.desugar_fn(i64 %self11, i64 %idx), !dbg !52
  %call13 = call i64 @List.push(i64 %methods10, i64 %call12), !dbg !52
  br label %for.inc, !dbg !52

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !52
  %i.next = add i64 %i.cur, 1, !dbg !52
  store i64 %i.next, ptr %i, align 8, !dbg !52
  br label %for.cond, !dbg !52

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %imp14 = load i64, ptr %imp, align 8, !dbg !54, !tbaa !8
  %s.ptr15 = inttoptr i64 %imp14 to ptr, !dbg !54
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !54
  %pos = load i64, ptr %field16, align 8, !dbg !54
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !54
  store i64 %pos, ptr %field17, align 8, !dbg !54
  %imp18 = load i64, ptr %imp, align 8, !dbg !54, !tbaa !8
  %s.ptr19 = inttoptr i64 %imp18 to ptr, !dbg !54
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !54
  %trait_name = load i64, ptr %field20, align 8, !dbg !54
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !54
  store i64 %trait_name, ptr %field21, align 8, !dbg !54
  %imp22 = load i64, ptr %imp, align 8, !dbg !54, !tbaa !8
  %s.ptr23 = inttoptr i64 %imp22 to ptr, !dbg !54
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !54
  %type_name = load i64, ptr %field24, align 8, !dbg !54
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !54
  store i64 %type_name, ptr %field25, align 8, !dbg !54
  %methods26 = load i64, ptr %methods, align 8, !dbg !54, !tbaa !8
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !54
  store i64 %methods26, ptr %field27, align 8, !dbg !54
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !54
  ret i64 %struct.i64, !dbg !54
}

define i64 @HirDesugar.desugar_trait_decl(i64 %0, i64 %1) !dbg !55 {
entry:
  %self = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %self, align 8, !dbg !54
  %t = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %t, align 8, !dbg !54
  %methods = alloca i64, align 8, !dbg !59
  %call = call i64 @List.new(), !dbg !59
  store i64 %call, ptr %methods, align 8, !dbg !59, !tbaa !8
    #dbg_declare(ptr %methods, !57, !DIExpression(), !60)
  %t1 = load i64, ptr %t, align 8, !dbg !61, !tbaa !8
  %s.ptr = inttoptr i64 %t1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !61
  %methods2 = load i64, ptr %field, align 8, !dbg !61
  %call3 = call i64 @List.len(i64 %methods2), !dbg !61
  %i = alloca i64, align 8, !dbg !61
  store i64 0, ptr %i, align 8, !dbg !61
  br label %for.cond, !dbg !61

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !61
  %cmp = icmp slt i64 %i4, %call3, !dbg !61
  br i1 %cmp, label %for.body, label %for.end, !dbg !61

for.body:                                         ; preds = %for.cond
  %t5 = load i64, ptr %t, align 8, !dbg !62, !tbaa !8
  %s.ptr6 = inttoptr i64 %t5 to ptr, !dbg !62
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !62
  %methods8 = load i64, ptr %field7, align 8, !dbg !62
  %i9 = load i64, ptr %i, align 8, !dbg !62, !tbaa !8
  %idx = call i64 @List.__index(i64 %methods8, i64 %i9), !dbg !62
  %m = alloca i64, align 8, !dbg !62
  store i64 %idx, ptr %m, align 8, !dbg !62
    #dbg_declare(ptr %m, !58, !DIExpression(), !63)
  %methods10 = load i64, ptr %methods, align 8, !dbg !62, !tbaa !8
  %self11 = load i64, ptr %self, align 8, !dbg !62, !tbaa !8
  %call12 = call i64 @HirDesugar.desugar_fn(i64 %self11, i64 %idx), !dbg !62
  %call13 = call i64 @List.push(i64 %methods10, i64 %call12), !dbg !62
  br label %for.inc, !dbg !62

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !62
  %i.next = add i64 %i.cur, 1, !dbg !62
  store i64 %i.next, ptr %i, align 8, !dbg !62
  br label %for.cond, !dbg !62

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %t14 = load i64, ptr %t, align 8, !dbg !64, !tbaa !8
  %s.ptr15 = inttoptr i64 %t14 to ptr, !dbg !64
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !64
  %name = load i64, ptr %field16, align 8, !dbg !64
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 %name, ptr %field17, align 8, !dbg !64
  %t18 = load i64, ptr %t, align 8, !dbg !64, !tbaa !8
  %s.ptr19 = inttoptr i64 %t18 to ptr, !dbg !64
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !64
  %pos = load i64, ptr %field20, align 8, !dbg !64
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 %pos, ptr %field21, align 8, !dbg !64
  %methods22 = load i64, ptr %methods, align 8, !dbg !64, !tbaa !8
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !64
  store i64 %methods22, ptr %field23, align 8, !dbg !64
  %t24 = load i64, ptr %t, align 8, !dbg !64, !tbaa !8
  %s.ptr25 = inttoptr i64 %t24 to ptr, !dbg !64
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !64
  %is_pub = load i64, ptr %field26, align 8, !dbg !64
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !64
  store i64 %is_pub, ptr %field27, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  ret i64 %struct.i64, !dbg !64
}

define i64 @HirDesugar.desugar_enum_decl(i64 %0, i64 %1) !dbg !65 {
entry:
  %self = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %self, align 8, !dbg !64
  %e = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %e, align 8, !dbg !64
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %e1 = load i64, ptr %e, align 8, !dbg !66, !tbaa !8
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  %name = load i64, ptr %field, align 8, !dbg !66
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %name, ptr %field2, align 8, !dbg !66
  %e3 = load i64, ptr %e, align 8, !dbg !66, !tbaa !8
  %s.ptr4 = inttoptr i64 %e3 to ptr, !dbg !66
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !66
  %pos = load i64, ptr %field5, align 8, !dbg !66
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 %pos, ptr %field6, align 8, !dbg !66
  %e7 = load i64, ptr %e, align 8, !dbg !66, !tbaa !8
  %s.ptr8 = inttoptr i64 %e7 to ptr, !dbg !66
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !66
  %variants = load i64, ptr %field9, align 8, !dbg !66
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !66
  store i64 %variants, ptr %field10, align 8, !dbg !66
  %e11 = load i64, ptr %e, align 8, !dbg !66, !tbaa !8
  %s.ptr12 = inttoptr i64 %e11 to ptr, !dbg !66
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !66
  %is_pub = load i64, ptr %field13, align 8, !dbg !66
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !66
  store i64 %is_pub, ptr %field14, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  ret i64 %struct.i64, !dbg !66
}

define i64 @HirDesugar.desugar_block(i64 %0, i64 %1) !dbg !67 {
entry:
  %self = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %self, align 8, !dbg !66
  %b = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %b, align 8, !dbg !66
  %stmts = alloca i64, align 8, !dbg !73
  %call = call i64 @List.new(), !dbg !73
  store i64 %call, ptr %stmts, align 8, !dbg !73, !tbaa !8
    #dbg_declare(ptr %stmts, !69, !DIExpression(), !74)
  %b1 = load i64, ptr %b, align 8, !dbg !75, !tbaa !8
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !75
  %stmts2 = load i64, ptr %field, align 8, !dbg !75
  %call3 = call i64 @List.len(i64 %stmts2), !dbg !75
  %i = alloca i64, align 8, !dbg !75
  store i64 0, ptr %i, align 8, !dbg !75
  br label %for.cond, !dbg !75

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !75
  %cmp = icmp slt i64 %i4, %call3, !dbg !75
  br i1 %cmp, label %for.body, label %for.end, !dbg !75

for.body:                                         ; preds = %for.cond
  %b5 = load i64, ptr %b, align 8, !dbg !76, !tbaa !8
  %s.ptr6 = inttoptr i64 %b5 to ptr, !dbg !76
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !76
  %stmts8 = load i64, ptr %field7, align 8, !dbg !76
  %i9 = load i64, ptr %i, align 8, !dbg !76, !tbaa !8
  %idx = call i64 @List.__index(i64 %stmts8, i64 %i9), !dbg !76
  %s = alloca i64, align 8, !dbg !76
  store i64 %idx, ptr %s, align 8, !dbg !76
    #dbg_declare(ptr %s, !70, !DIExpression(), !77)
  %stmts10 = load i64, ptr %stmts, align 8, !dbg !76, !tbaa !8
  %self11 = load i64, ptr %self, align 8, !dbg !76, !tbaa !8
  %call12 = call i64 @HirDesugar.desugar_stmt(i64 %self11, i64 %idx), !dbg !76
  %call13 = call i64 @List.push(i64 %stmts10, i64 %call12), !dbg !76
  br label %for.inc, !dbg !76

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !76
  %i.next = add i64 %i.cur, 1, !dbg !76
  store i64 %i.next, ptr %i, align 8, !dbg !76
  br label %for.cond, !dbg !76

for.end:                                          ; preds = %for.cond
  %self14 = load i64, ptr %self, align 8, !dbg !78, !tbaa !8
  %stmts15 = load i64, ptr %stmts, align 8, !dbg !78, !tbaa !8
  %ref = load ptr, ptr %stmts, align 8, !dbg !78, !tbaa !79
  %call16 = call i64 @HirDesugar.remove_unreachable(i64 %self14, ptr %ref), !dbg !78
  %cleaned = alloca i64, align 8, !dbg !78
  store i64 %call16, ptr %cleaned, align 8, !dbg !78
    #dbg_declare(ptr %cleaned, !71, !DIExpression(), !81)
  %result = alloca i64, align 8, !dbg !82
  %etag = call i64 @Option.None(), !dbg !82
  store i64 %etag, ptr %result, align 8, !dbg !82, !tbaa !8
    #dbg_declare(ptr %result, !72, !DIExpression(), !83)
  %b17 = load i64, ptr %b, align 8, !dbg !82, !tbaa !8
  %s.ptr18 = inttoptr i64 %b17 to ptr, !dbg !82
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !82
  %result20 = load i64, ptr %field19, align 8, !dbg !82
  %match.res = alloca i64, align 8, !dbg !82
  store i64 0, ptr %match.res, align 8, !dbg !82
  %tag = and i64 %result20, 255, !dbg !82
  %tag.val = call i64 @Option.Some(), !dbg !82
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !82
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !82

match.end:                                        ; preds = %match.arm24, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !84
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %b27 = load i64, ptr %b, align 8, !dbg !85, !tbaa !8
  %s.ptr28 = inttoptr i64 %b27 to ptr, !dbg !85
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !85
  %pos = load i64, ptr %field29, align 8, !dbg !85
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 %pos, ptr %field30, align 8, !dbg !85
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 %call16, ptr %field31, align 8, !dbg !85
  %result32 = load i64, ptr %result, align 8, !dbg !85, !tbaa !8
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !85
  store i64 %result32, ptr %field33, align 8, !dbg !85
  %b34 = load i64, ptr %b, align 8, !dbg !85, !tbaa !8
  %s.ptr35 = inttoptr i64 %b34 to ptr, !dbg !85
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !85
  %typ = load i64, ptr %field36, align 8, !dbg !85
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !85
  store i64 %typ, ptr %field37, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  ret i64 %struct.i64, !dbg !85

match.arm:                                        ; preds = %for.end
  %payload = ashr i64 %result20, 8, !dbg !82
  %tag21 = call i64 @Option.Some(), !dbg !84
  %self22 = load i64, ptr %self, align 8, !dbg !84, !tbaa !8
  %call23 = call i64 @HirDesugar.desugar_expr(i64 %self22, i64 %payload), !dbg !84
  %shl = shl i64 %call23, 8, !dbg !84
  %enum = or i64 %shl, %tag21, !dbg !84
  store i64 %enum, ptr %result, align 8, !dbg !84, !tbaa !8
  store i64 %enum, ptr %match.res, align 8, !dbg !84
  br label %match.end, !dbg !84

match.next:                                       ; preds = %for.end
  %tag.val25 = call i64 @Option.None(), !dbg !84
  %match.cmp26 = icmp eq i64 %tag, %tag.val25, !dbg !84
  br i1 %match.cmp26, label %match.arm24, label %match.end, !dbg !84

match.arm24:                                      ; preds = %match.next
  br label %match.end, !dbg !84
}

define i64 @HirDesugar.desugar_stmt(i64 %0, i64 %1) !dbg !86 {
entry:
  %self = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %self, align 8, !dbg !85
  %s = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %s, align 8, !dbg !85
  %s1 = load i64, ptr %s, align 8, !dbg !85, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res, align 8, !dbg !85
  %tag = and i64 %s1, 255, !dbg !85
  %match.cmp = icmp eq i64 %tag, 0, !dbg !85
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !85

match.end:                                        ; preds = %match.next130
  %match.val = load i64, ptr %match.res, align 8, !dbg !87
  ret i64 %match.val, !dbg !87

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !85
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !88
  %self2 = load i64, ptr %self, align 8, !dbg !88, !tbaa !8
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !88
  %expr = load i64, ptr %field, align 8, !dbg !88
  %call = call i64 @HirDesugar.desugar_expr(i64 %self2, i64 %expr), !dbg !88
  %field3 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !88
  store i64 %call, ptr %field3, align 8, !dbg !88
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !88
  %shl = shl i64 %struct.i64, 8, !dbg !88
  %enum = or i64 %shl, 0, !dbg !88
  ret i64 %enum, !dbg !88

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !88
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !88

match.arm4:                                       ; preds = %match.next
  %payload7 = ashr i64 %s1, 8, !dbg !88
  %self8 = load i64, ptr %self, align 8, !dbg !89, !tbaa !8
  %call9 = call i64 @HirDesugar.desugar_var_decl(i64 %self8, i64 %payload7), !dbg !89
  %shl10 = shl i64 %call9, 8, !dbg !89
  %enum11 = or i64 %shl10, 1, !dbg !89
  ret i64 %enum11, !dbg !89

match.next6:                                      ; preds = %match.next
  %match.cmp13 = icmp eq i64 %tag, 2, !dbg !89
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !89

match.arm12:                                      ; preds = %match.next6
  %payload15 = ashr i64 %s1, 8, !dbg !89
  %self16 = load i64, ptr %self, align 8, !dbg !90, !tbaa !8
  %call17 = call i64 @HirDesugar.desugar_const_decl(i64 %self16, i64 %payload15), !dbg !90
  %shl18 = shl i64 %call17, 8, !dbg !90
  %enum19 = or i64 %shl18, 2, !dbg !90
  ret i64 %enum19, !dbg !90

match.next14:                                     ; preds = %match.next6
  %match.cmp21 = icmp eq i64 %tag, 3, !dbg !90
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !90

match.arm20:                                      ; preds = %match.next14
  %payload23 = ashr i64 %s1, 8, !dbg !90
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !91
  %self25 = load i64, ptr %self, align 8, !dbg !91, !tbaa !8
  %s.ptr26 = inttoptr i64 %payload23 to ptr, !dbg !91
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !91
  %target = load i64, ptr %field27, align 8, !dbg !91
  %call28 = call i64 @HirDesugar.desugar_expr(i64 %self25, i64 %target), !dbg !91
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !91
  store i64 %call28, ptr %field29, align 8, !dbg !91
  %s.ptr30 = inttoptr i64 %payload23 to ptr, !dbg !91
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !91
  %pos = load i64, ptr %field31, align 8, !dbg !91
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !91
  store i64 %pos, ptr %field32, align 8, !dbg !91
  %self33 = load i64, ptr %self, align 8, !dbg !91, !tbaa !8
  %s.ptr34 = inttoptr i64 %payload23 to ptr, !dbg !91
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !91
  %value = load i64, ptr %field35, align 8, !dbg !91
  %call36 = call i64 @HirDesugar.desugar_expr(i64 %self33, i64 %value), !dbg !91
  %field37 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct24, i32 0, i32 2, !dbg !91
  store i64 %call36, ptr %field37, align 8, !dbg !91
  %struct.i6438 = ptrtoint ptr %struct24 to i64, !dbg !91
  %shl39 = shl i64 %struct.i6438, 8, !dbg !91
  %enum40 = or i64 %shl39, 3, !dbg !91
  ret i64 %enum40, !dbg !91

match.next22:                                     ; preds = %match.next14
  %match.cmp42 = icmp eq i64 %tag, 4, !dbg !91
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !91

match.arm41:                                      ; preds = %match.next22
  %payload44 = ashr i64 %s1, 8, !dbg !91
  %self45 = load i64, ptr %self, align 8, !dbg !92, !tbaa !8
  %call46 = call i64 @HirDesugar.desugar_return(i64 %self45, i64 %payload44), !dbg !92
  %shl47 = shl i64 %call46, 8, !dbg !92
  %enum48 = or i64 %shl47, 4, !dbg !92
  ret i64 %enum48, !dbg !92

match.next43:                                     ; preds = %match.next22
  %match.cmp50 = icmp eq i64 %tag, 5, !dbg !92
  br i1 %match.cmp50, label %match.arm49, label %match.next51, !dbg !92

match.arm49:                                      ; preds = %match.next43
  %payload52 = ashr i64 %s1, 8, !dbg !92
  %self53 = load i64, ptr %self, align 8, !dbg !93, !tbaa !8
  %call54 = call i64 @HirDesugar.desugar_loop(i64 %self53, i64 %payload52), !dbg !93
  %shl55 = shl i64 %call54, 8, !dbg !93
  %enum56 = or i64 %shl55, 5, !dbg !93
  ret i64 %enum56, !dbg !93

match.next51:                                     ; preds = %match.next43
  %match.cmp58 = icmp eq i64 %tag, 8, !dbg !93
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !93

match.arm57:                                      ; preds = %match.next51
  %payload60 = ashr i64 %s1, 8, !dbg !93
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !94
  %s.ptr62 = inttoptr i64 %payload60 to ptr, !dbg !94
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !94
  %pos64 = load i64, ptr %field63, align 8, !dbg !94
  %field65 = getelementptr inbounds nuw { i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !94
  store i64 %pos64, ptr %field65, align 8, !dbg !94
  %self66 = load i64, ptr %self, align 8, !dbg !94, !tbaa !8
  %s.ptr67 = inttoptr i64 %payload60 to ptr, !dbg !94
  %field68 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr67, i32 0, i32 1, !dbg !94
  %body = load i64, ptr %field68, align 8, !dbg !94
  %call69 = call i64 @HirDesugar.desugar_block(i64 %self66, i64 %body), !dbg !94
  %field70 = getelementptr inbounds nuw { i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !94
  store i64 %call69, ptr %field70, align 8, !dbg !94
  %struct.i6471 = ptrtoint ptr %struct61 to i64, !dbg !94
  %shl72 = shl i64 %struct.i6471, 8, !dbg !94
  %enum73 = or i64 %shl72, 8, !dbg !94
  ret i64 %enum73, !dbg !94

match.next59:                                     ; preds = %match.next51
  %match.cmp75 = icmp eq i64 %tag, 9, !dbg !94
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !94

match.arm74:                                      ; preds = %match.next59
  %payload77 = ashr i64 %s1, 8, !dbg !94
  %struct78 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %s.ptr79 = inttoptr i64 %payload77 to ptr, !dbg !95
  %field80 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr79, i32 0, i32 0, !dbg !95
  %pos81 = load i64, ptr %field80, align 8, !dbg !95
  %field82 = getelementptr inbounds nuw { i64, i64 }, ptr %struct78, i32 0, i32 0, !dbg !95
  store i64 %pos81, ptr %field82, align 8, !dbg !95
  %self83 = load i64, ptr %self, align 8, !dbg !95, !tbaa !8
  %s.ptr84 = inttoptr i64 %payload77 to ptr, !dbg !95
  %field85 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr84, i32 0, i32 1, !dbg !95
  %body86 = load i64, ptr %field85, align 8, !dbg !95
  %call87 = call i64 @HirDesugar.desugar_block(i64 %self83, i64 %body86), !dbg !95
  %field88 = getelementptr inbounds nuw { i64, i64 }, ptr %struct78, i32 0, i32 1, !dbg !95
  store i64 %call87, ptr %field88, align 8, !dbg !95
  %struct.i6489 = ptrtoint ptr %struct78 to i64, !dbg !95
  %shl90 = shl i64 %struct.i6489, 8, !dbg !95
  %enum91 = or i64 %shl90, 9, !dbg !95
  ret i64 %enum91, !dbg !95

match.next76:                                     ; preds = %match.next59
  %match.cmp93 = icmp eq i64 %tag, 6, !dbg !95
  br i1 %match.cmp93, label %match.arm92, label %match.next94, !dbg !95

match.arm92:                                      ; preds = %match.next76
  %payload95 = ashr i64 %s1, 8, !dbg !95
  %struct96 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !96
  %s.ptr97 = inttoptr i64 %payload95 to ptr, !dbg !96
  %field98 = getelementptr inbounds nuw { i64 }, ptr %s.ptr97, i32 0, i32 0, !dbg !96
  %pos99 = load i64, ptr %field98, align 8, !dbg !96
  %field100 = getelementptr inbounds nuw { i64 }, ptr %struct96, i32 0, i32 0, !dbg !96
  store i64 %pos99, ptr %field100, align 8, !dbg !96
  %struct.i64101 = ptrtoint ptr %struct96 to i64, !dbg !96
  %shl102 = shl i64 %struct.i64101, 8, !dbg !96
  %enum103 = or i64 %shl102, 6, !dbg !96
  ret i64 %enum103, !dbg !96

match.next94:                                     ; preds = %match.next76
  %match.cmp105 = icmp eq i64 %tag, 7, !dbg !96
  br i1 %match.cmp105, label %match.arm104, label %match.next106, !dbg !96

match.arm104:                                     ; preds = %match.next94
  %payload107 = ashr i64 %s1, 8, !dbg !96
  %struct108 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !97
  %s.ptr109 = inttoptr i64 %payload107 to ptr, !dbg !97
  %field110 = getelementptr inbounds nuw { i64 }, ptr %s.ptr109, i32 0, i32 0, !dbg !97
  %pos111 = load i64, ptr %field110, align 8, !dbg !97
  %field112 = getelementptr inbounds nuw { i64 }, ptr %struct108, i32 0, i32 0, !dbg !97
  store i64 %pos111, ptr %field112, align 8, !dbg !97
  %struct.i64113 = ptrtoint ptr %struct108 to i64, !dbg !97
  %shl114 = shl i64 %struct.i64113, 8, !dbg !97
  %enum115 = or i64 %shl114, 7, !dbg !97
  ret i64 %enum115, !dbg !97

match.next106:                                    ; preds = %match.next94
  %match.cmp117 = icmp eq i64 %tag, 10, !dbg !97
  br i1 %match.cmp117, label %match.arm116, label %match.next118, !dbg !97

match.arm116:                                     ; preds = %match.next106
  %payload119 = ashr i64 %s1, 8, !dbg !97
  %shl120 = shl i64 %payload119, 8, !dbg !98
  %enum121 = or i64 %shl120, 10, !dbg !98
  ret i64 %enum121, !dbg !98

match.next118:                                    ; preds = %match.next106
  %match.cmp123 = icmp eq i64 %tag, 11, !dbg !98
  br i1 %match.cmp123, label %match.arm122, label %match.next124, !dbg !98

match.arm122:                                     ; preds = %match.next118
  %payload125 = ashr i64 %s1, 8, !dbg !98
  %shl126 = shl i64 %payload125, 8, !dbg !99
  %enum127 = or i64 %shl126, 11, !dbg !99
  ret i64 %enum127, !dbg !99

match.next124:                                    ; preds = %match.next118
  %match.cmp129 = icmp eq i64 %tag, 12, !dbg !99
  br i1 %match.cmp129, label %match.arm128, label %match.next130, !dbg !99

match.arm128:                                     ; preds = %match.next124
  %payload131 = ashr i64 %s1, 8, !dbg !99
  %shl132 = shl i64 %payload131, 8, !dbg !100
  %enum133 = or i64 %shl132, 12, !dbg !100
  ret i64 %enum133, !dbg !100

match.next130:                                    ; preds = %match.next124
  %match.cmp135 = icmp eq i64 %tag, 13, !dbg !100
  br i1 %match.cmp135, label %match.arm134, label %match.end, !dbg !100

match.arm134:                                     ; preds = %match.next130
  %payload136 = ashr i64 %s1, 8, !dbg !100
  %shl137 = shl i64 %payload136, 8, !dbg !87
  %enum138 = or i64 %shl137, 13, !dbg !87
  ret i64 %enum138, !dbg !87
}

define i64 @HirDesugar.remove_unreachable(i64 %0, i64 %1) !dbg !101 {
entry:
  %self = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %self, align 8, !dbg !106
  %stmts = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %stmts, align 8, !dbg !106
  %result = alloca i64, align 8, !dbg !112
  %call = call i64 @List.new(), !dbg !112
  store i64 %call, ptr %result, align 8, !dbg !112, !tbaa !8
    #dbg_declare(ptr %result, !103, !DIExpression(), !113)
  %found_return = alloca i64, align 8, !dbg !114
  store i64 0, ptr %found_return, align 8, !dbg !114, !tbaa !8
    #dbg_declare(ptr %found_return, !104, !DIExpression(), !115)
  %stmts1 = load i64, ptr %stmts, align 8, !dbg !116, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %stmts1), !dbg !116
  %i = alloca i64, align 8, !dbg !116
  store i64 0, ptr %i, align 8, !dbg !116
  br label %for.cond, !dbg !116

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !116
  %cmp = icmp slt i64 %i2, %tlen, !dbg !116
  br i1 %cmp, label %for.body, label %for.end, !dbg !116

for.body:                                         ; preds = %for.cond
  %found_return3 = load i64, ptr %found_return, align 8, !dbg !116, !tbaa !8
  %cond = trunc i64 %found_return3 to i1, !dbg !116
  br i1 %cond, label %then, label %else, !dbg !116

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !117
  %i.next = add i64 %i.cur, 1, !dbg !117
  store i64 %i.next, ptr %i, align 8, !dbg !117
  br label %for.cond, !dbg !117

for.end:                                          ; preds = %for.cond
  %result18 = load i64, ptr %result, align 8, !dbg !118, !tbaa !8
  ret i64 %result18, !dbg !118

then:                                             ; preds = %for.body
  %self4 = load i64, ptr %self, align 8, !dbg !119, !tbaa !8
  %s.ptr = inttoptr i64 %self4 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !119
  %changes_made = load i64, ptr %field, align 8, !dbg !119
  %add = add i64 %changes_made, 1, !dbg !119
  %self5 = load i64, ptr %self, align 8, !dbg !119, !tbaa !8
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !119
  %field7 = getelementptr inbounds nuw { i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !119
  store i64 %add, ptr %field7, align 8, !dbg !119
  br label %merge, !dbg !119

else:                                             ; preds = %for.body
  %stmts8 = load i64, ptr %stmts, align 8, !dbg !120, !tbaa !8
  %i9 = load i64, ptr %i, align 8, !dbg !120, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %stmts8, i64 %i9), !dbg !120
  %s = alloca i64, align 8, !dbg !120
  store i64 %tget, ptr %s, align 8, !dbg !120
    #dbg_declare(ptr %s, !105, !DIExpression(), !121)
  %result10 = load i64, ptr %result, align 8, !dbg !120, !tbaa !8
  %call11 = call i64 @List.push(i64 %result10, i64 %tget), !dbg !120
  %call12 = call i64 @is_return_stmt(i64 %tget), !dbg !120
  %cond13 = trunc i64 %call12 to i1, !dbg !120
  br i1 %cond13, label %then14, label %else15, !dbg !120

merge:                                            ; preds = %merge16, %then
  %ifval17 = phi i64 [ %add, %then ], [ %ifval, %merge16 ], !dbg !117
  br label %for.inc, !dbg !117

then14:                                           ; preds = %else
  store i64 1, ptr %found_return, align 8, !dbg !117, !tbaa !8
  br label %merge16, !dbg !117

else15:                                           ; preds = %else
  br label %merge16, !dbg !117

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ 1, %then14 ], [ 0, %else15 ], !dbg !117
  br label %merge, !dbg !117
}

declare i64 @Option.None()

declare i64 @Option.Some()

define i64 @HirDesugar.desugar_expr(i64 %0, i64 %1) !dbg !122 {
entry:
  %self = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %self, align 8, !dbg !125
  %e = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %e, align 8, !dbg !125
  %e1 = load i64, ptr %e, align 8, !dbg !125, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !125
  store i64 0, ptr %match.res, align 8, !dbg !125
  %tag = and i64 %e1, 255, !dbg !125
  %match.cmp = icmp eq i64 %tag, 5, !dbg !125
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !125

match.end:                                        ; preds = %match.next119
  %match.val = load i64, ptr %match.res, align 8, !dbg !129
  ret i64 %match.val, !dbg !129

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !125
  %self2 = load i64, ptr %self, align 8, !dbg !130, !tbaa !8
  %call = call i64 @HirDesugar.fold_binary(i64 %self2, i64 %payload), !dbg !130
  ret i64 %call, !dbg !130

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 6, !dbg !130
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !130

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %e1, 8, !dbg !130
  %self7 = load i64, ptr %self, align 8, !dbg !131, !tbaa !8
  %call8 = call i64 @HirDesugar.fold_unary(i64 %self7, i64 %payload6), !dbg !131
  ret i64 %call8, !dbg !131

match.next5:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 12, !dbg !131
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !131

match.arm9:                                       ; preds = %match.next5
  %payload12 = ashr i64 %e1, 8, !dbg !131
  %self13 = load i64, ptr %self, align 8, !dbg !132, !tbaa !8
  %call14 = call i64 @HirDesugar.eliminate_dead_branches(i64 %self13, i64 %payload12), !dbg !132
  ret i64 %call14, !dbg !132

match.next11:                                     ; preds = %match.next5
  %match.cmp16 = icmp eq i64 %tag, 7, !dbg !132
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !132

match.arm15:                                      ; preds = %match.next11
  %payload18 = ashr i64 %e1, 8, !dbg !132
  %self19 = load i64, ptr %self, align 8, !dbg !133, !tbaa !8
  %call20 = call i64 @HirDesugar.desugar_call(i64 %self19, i64 %payload18), !dbg !133
  ret i64 %call20, !dbg !133

match.next17:                                     ; preds = %match.next11
  %match.cmp22 = icmp eq i64 %tag, 14, !dbg !133
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !133

match.arm21:                                      ; preds = %match.next17
  %payload24 = ashr i64 %e1, 8, !dbg !133
  %self25 = load i64, ptr %self, align 8, !dbg !134, !tbaa !8
  %call26 = call i64 @HirDesugar.desugar_block(i64 %self25, i64 %payload24), !dbg !134
  %blk = alloca i64, align 8, !dbg !134
  store i64 %call26, ptr %blk, align 8, !dbg !134
    #dbg_declare(ptr %blk, !124, !DIExpression(), !135)
  %self27 = load i64, ptr %self, align 8, !dbg !136, !tbaa !8
  %call28 = call i64 @HirDesugar.simplify_block(i64 %self27, i64 %call26), !dbg !136
  ret i64 %call28, !dbg !136

match.next23:                                     ; preds = %match.next17
  %match.cmp30 = icmp eq i64 %tag, 13, !dbg !136
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !136

match.arm29:                                      ; preds = %match.next23
  %payload32 = ashr i64 %e1, 8, !dbg !136
  %self33 = load i64, ptr %self, align 8, !dbg !137, !tbaa !8
  %call34 = call i64 @HirDesugar.desugar_match_expr(i64 %self33, i64 %payload32), !dbg !137
  ret i64 %call34, !dbg !137

match.next31:                                     ; preds = %match.next23
  %match.cmp36 = icmp eq i64 %tag, 15, !dbg !137
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !137

match.arm35:                                      ; preds = %match.next31
  %payload38 = ashr i64 %e1, 8, !dbg !137
  %self39 = load i64, ptr %self, align 8, !dbg !138, !tbaa !8
  %call40 = call i64 @HirDesugar.desugar_closure(i64 %self39, i64 %payload38), !dbg !138
  ret i64 %call40, !dbg !138

match.next37:                                     ; preds = %match.next31
  %match.cmp42 = icmp eq i64 %tag, 9, !dbg !138
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !138

match.arm41:                                      ; preds = %match.next37
  %payload44 = ashr i64 %e1, 8, !dbg !138
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !139
  %self45 = load i64, ptr %self, align 8, !dbg !139, !tbaa !8
  %s.ptr = inttoptr i64 %payload44 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !139
  %object = load i64, ptr %field, align 8, !dbg !139
  %call46 = call i64 @HirDesugar.desugar_expr(i64 %self45, i64 %object), !dbg !139
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !139
  store i64 %call46, ptr %field47, align 8, !dbg !139
  %self48 = load i64, ptr %self, align 8, !dbg !139, !tbaa !8
  %s.ptr49 = inttoptr i64 %payload44 to ptr, !dbg !139
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 1, !dbg !139
  %index = load i64, ptr %field50, align 8, !dbg !139
  %call51 = call i64 @HirDesugar.desugar_expr(i64 %self48, i64 %index), !dbg !139
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !139
  store i64 %call51, ptr %field52, align 8, !dbg !139
  %s.ptr53 = inttoptr i64 %payload44 to ptr, !dbg !139
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 2, !dbg !139
  %pos = load i64, ptr %field54, align 8, !dbg !139
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !139
  store i64 %pos, ptr %field55, align 8, !dbg !139
  %s.ptr56 = inttoptr i64 %payload44 to ptr, !dbg !139
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 3, !dbg !139
  %typ = load i64, ptr %field57, align 8, !dbg !139
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !139
  store i64 %typ, ptr %field58, align 8, !dbg !139
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !139
  %shl = shl i64 %struct.i64, 8, !dbg !139
  %enum = or i64 %shl, 9, !dbg !139
  ret i64 %enum, !dbg !139

match.next43:                                     ; preds = %match.next37
  %match.cmp60 = icmp eq i64 %tag, 8, !dbg !139
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !139

match.arm59:                                      ; preds = %match.next43
  %payload62 = ashr i64 %e1, 8, !dbg !139
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !140
  %self64 = load i64, ptr %self, align 8, !dbg !140, !tbaa !8
  %s.ptr65 = inttoptr i64 %payload62 to ptr, !dbg !140
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !140
  %object67 = load i64, ptr %field66, align 8, !dbg !140
  %call68 = call i64 @HirDesugar.desugar_expr(i64 %self64, i64 %object67), !dbg !140
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !140
  store i64 %call68, ptr %field69, align 8, !dbg !140
  %s.ptr70 = inttoptr i64 %payload62 to ptr, !dbg !140
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 1, !dbg !140
  %field_name = load i64, ptr %field71, align 8, !dbg !140
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !140
  store i64 %field_name, ptr %field72, align 8, !dbg !140
  %s.ptr73 = inttoptr i64 %payload62 to ptr, !dbg !140
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 2, !dbg !140
  %field_index = load i64, ptr %field74, align 8, !dbg !140
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 2, !dbg !140
  store i64 %field_index, ptr %field75, align 8, !dbg !140
  %s.ptr76 = inttoptr i64 %payload62 to ptr, !dbg !140
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 3, !dbg !140
  %pos78 = load i64, ptr %field77, align 8, !dbg !140
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 3, !dbg !140
  store i64 %pos78, ptr %field79, align 8, !dbg !140
  %s.ptr80 = inttoptr i64 %payload62 to ptr, !dbg !140
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 4, !dbg !140
  %typ82 = load i64, ptr %field81, align 8, !dbg !140
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 4, !dbg !140
  store i64 %typ82, ptr %field83, align 8, !dbg !140
  %struct.i6484 = ptrtoint ptr %struct63 to i64, !dbg !140
  %shl85 = shl i64 %struct.i6484, 8, !dbg !140
  %enum86 = or i64 %shl85, 8, !dbg !140
  ret i64 %enum86, !dbg !140

match.next61:                                     ; preds = %match.next43
  %match.cmp88 = icmp eq i64 %tag, 10, !dbg !140
  br i1 %match.cmp88, label %match.arm87, label %match.next89, !dbg !140

match.arm87:                                      ; preds = %match.next61
  %payload90 = ashr i64 %e1, 8, !dbg !140
  %self91 = load i64, ptr %self, align 8, !dbg !141, !tbaa !8
  %call92 = call i64 @HirDesugar.desugar_struct_lit(i64 %self91, i64 %payload90), !dbg !141
  ret i64 %call92, !dbg !141

match.next89:                                     ; preds = %match.next61
  %match.cmp94 = icmp eq i64 %tag, 11, !dbg !141
  br i1 %match.cmp94, label %match.arm93, label %match.next95, !dbg !141

match.arm93:                                      ; preds = %match.next89
  %payload96 = ashr i64 %e1, 8, !dbg !141
  %self97 = load i64, ptr %self, align 8, !dbg !142, !tbaa !8
  %call98 = call i64 @HirDesugar.desugar_array_lit(i64 %self97, i64 %payload96), !dbg !142
  ret i64 %call98, !dbg !142

match.next95:                                     ; preds = %match.next89
  %match.cmp100 = icmp eq i64 %tag, 0, !dbg !142
  br i1 %match.cmp100, label %match.arm99, label %match.next101, !dbg !142

match.arm99:                                      ; preds = %match.next95
  %payload102 = ashr i64 %e1, 8, !dbg !142
  %shl103 = shl i64 %payload102, 8, !dbg !143
  %enum104 = or i64 %shl103, 0, !dbg !143
  ret i64 %enum104, !dbg !143

match.next101:                                    ; preds = %match.next95
  %match.cmp106 = icmp eq i64 %tag, 1, !dbg !143
  br i1 %match.cmp106, label %match.arm105, label %match.next107, !dbg !143

match.arm105:                                     ; preds = %match.next101
  %payload108 = ashr i64 %e1, 8, !dbg !143
  %shl109 = shl i64 %payload108, 8, !dbg !144
  %enum110 = or i64 %shl109, 1, !dbg !144
  ret i64 %enum110, !dbg !144

match.next107:                                    ; preds = %match.next101
  %match.cmp112 = icmp eq i64 %tag, 2, !dbg !144
  br i1 %match.cmp112, label %match.arm111, label %match.next113, !dbg !144

match.arm111:                                     ; preds = %match.next107
  %payload114 = ashr i64 %e1, 8, !dbg !144
  %shl115 = shl i64 %payload114, 8, !dbg !145
  %enum116 = or i64 %shl115, 2, !dbg !145
  ret i64 %enum116, !dbg !145

match.next113:                                    ; preds = %match.next107
  %match.cmp118 = icmp eq i64 %tag, 3, !dbg !145
  br i1 %match.cmp118, label %match.arm117, label %match.next119, !dbg !145

match.arm117:                                     ; preds = %match.next113
  %payload120 = ashr i64 %e1, 8, !dbg !145
  %shl121 = shl i64 %payload120, 8, !dbg !146
  %enum122 = or i64 %shl121, 3, !dbg !146
  ret i64 %enum122, !dbg !146

match.next119:                                    ; preds = %match.next113
  %match.cmp124 = icmp eq i64 %tag, 4, !dbg !146
  br i1 %match.cmp124, label %match.arm123, label %match.end, !dbg !146

match.arm123:                                     ; preds = %match.next119
  %payload125 = ashr i64 %e1, 8, !dbg !146
  %shl126 = shl i64 %payload125, 8, !dbg !129
  %enum127 = or i64 %shl126, 4, !dbg !129
  ret i64 %enum127, !dbg !129
}

define i64 @HirDesugar.desugar_var_decl(i64 %0, i64 %1) !dbg !147 {
entry:
  %self = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %self, align 8, !dbg !87
  %v = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %v, align 8, !dbg !87
  %init = alloca i64, align 8, !dbg !150
  %etag = call i64 @Option.None(), !dbg !150
  store i64 %etag, ptr %init, align 8, !dbg !150, !tbaa !8
    #dbg_declare(ptr %init, !149, !DIExpression(), !151)
  %v1 = load i64, ptr %v, align 8, !dbg !150, !tbaa !8
  %s.ptr = inttoptr i64 %v1 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !150
  %init2 = load i64, ptr %field, align 8, !dbg !150
  %match.res = alloca i64, align 8, !dbg !150
  store i64 0, ptr %match.res, align 8, !dbg !150
  %tag = and i64 %init2, 255, !dbg !150
  %tag.val = call i64 @Option.Some(), !dbg !150
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !150
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !150

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !152
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %v8 = load i64, ptr %v, align 8, !dbg !153, !tbaa !8
  %s.ptr9 = inttoptr i64 %v8 to ptr, !dbg !153
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !153
  %name = load i64, ptr %field10, align 8, !dbg !153
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !153
  store i64 %name, ptr %field11, align 8, !dbg !153
  %v12 = load i64, ptr %v, align 8, !dbg !153, !tbaa !8
  %s.ptr13 = inttoptr i64 %v12 to ptr, !dbg !153
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !153
  %id = load i64, ptr %field14, align 8, !dbg !153
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !153
  store i64 %id, ptr %field15, align 8, !dbg !153
  %v16 = load i64, ptr %v, align 8, !dbg !153, !tbaa !8
  %s.ptr17 = inttoptr i64 %v16 to ptr, !dbg !153
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !153
  %pos = load i64, ptr %field18, align 8, !dbg !153
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !153
  store i64 %pos, ptr %field19, align 8, !dbg !153
  %v20 = load i64, ptr %v, align 8, !dbg !153, !tbaa !8
  %s.ptr21 = inttoptr i64 %v20 to ptr, !dbg !153
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !153
  %typ = load i64, ptr %field22, align 8, !dbg !153
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !153
  store i64 %typ, ptr %field23, align 8, !dbg !153
  %init24 = load i64, ptr %init, align 8, !dbg !153, !tbaa !8
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !153
  store i64 %init24, ptr %field25, align 8, !dbg !153
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !153
  ret i64 %struct.i64, !dbg !153

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %init2, 8, !dbg !150
  %tag3 = call i64 @Option.Some(), !dbg !152
  %self4 = load i64, ptr %self, align 8, !dbg !152, !tbaa !8
  %call = call i64 @HirDesugar.desugar_expr(i64 %self4, i64 %payload), !dbg !152
  %shl = shl i64 %call, 8, !dbg !152
  %enum = or i64 %shl, %tag3, !dbg !152
  store i64 %enum, ptr %init, align 8, !dbg !152, !tbaa !8
  store i64 %enum, ptr %match.res, align 8, !dbg !152
  br label %match.end, !dbg !152

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !152
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !152
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !152

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !152
}

define i64 @HirDesugar.desugar_const_decl(i64 %0, i64 %1) !dbg !154 {
entry:
  %self = alloca i64, align 8, !dbg !153
  store i64 %0, ptr %self, align 8, !dbg !153
  %c = alloca i64, align 8, !dbg !153
  store i64 %1, ptr %c, align 8, !dbg !153
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !155
  %c1 = load i64, ptr %c, align 8, !dbg !155, !tbaa !8
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !155
  %name = load i64, ptr %field, align 8, !dbg !155
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !155
  store i64 %name, ptr %field2, align 8, !dbg !155
  %c3 = load i64, ptr %c, align 8, !dbg !155, !tbaa !8
  %s.ptr4 = inttoptr i64 %c3 to ptr, !dbg !155
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !155
  %id = load i64, ptr %field5, align 8, !dbg !155
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !155
  store i64 %id, ptr %field6, align 8, !dbg !155
  %c7 = load i64, ptr %c, align 8, !dbg !155, !tbaa !8
  %s.ptr8 = inttoptr i64 %c7 to ptr, !dbg !155
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !155
  %pos = load i64, ptr %field9, align 8, !dbg !155
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !155
  store i64 %pos, ptr %field10, align 8, !dbg !155
  %c11 = load i64, ptr %c, align 8, !dbg !155, !tbaa !8
  %s.ptr12 = inttoptr i64 %c11 to ptr, !dbg !155
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !155
  %typ = load i64, ptr %field13, align 8, !dbg !155
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !155
  store i64 %typ, ptr %field14, align 8, !dbg !155
  %self15 = load i64, ptr %self, align 8, !dbg !155, !tbaa !8
  %c16 = load i64, ptr %c, align 8, !dbg !155, !tbaa !8
  %s.ptr17 = inttoptr i64 %c16 to ptr, !dbg !155
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !155
  %init = load i64, ptr %field18, align 8, !dbg !155
  %call = call i64 @HirDesugar.desugar_expr(i64 %self15, i64 %init), !dbg !155
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !155
  store i64 %call, ptr %field19, align 8, !dbg !155
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !155
  ret i64 %struct.i64, !dbg !155
}

define i64 @HirDesugar.desugar_return(i64 %0, i64 %1) !dbg !156 {
entry:
  %self = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %self, align 8, !dbg !155
  %r = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %r, align 8, !dbg !155
  %value = alloca i64, align 8, !dbg !159
  %etag = call i64 @Option.None(), !dbg !159
  store i64 %etag, ptr %value, align 8, !dbg !159, !tbaa !8
    #dbg_declare(ptr %value, !158, !DIExpression(), !160)
  %r1 = load i64, ptr %r, align 8, !dbg !159, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !159
  %value2 = load i64, ptr %field, align 8, !dbg !159
  %match.res = alloca i64, align 8, !dbg !159
  store i64 0, ptr %match.res, align 8, !dbg !159
  %tag = and i64 %value2, 255, !dbg !159
  %tag.val = call i64 @Option.Some(), !dbg !159
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !159
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !159

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !161
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !162
  %r8 = load i64, ptr %r, align 8, !dbg !162, !tbaa !8
  %s.ptr9 = inttoptr i64 %r8 to ptr, !dbg !162
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !162
  %pos = load i64, ptr %field10, align 8, !dbg !162
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !162
  store i64 %pos, ptr %field11, align 8, !dbg !162
  %value12 = load i64, ptr %value, align 8, !dbg !162, !tbaa !8
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !162
  store i64 %value12, ptr %field13, align 8, !dbg !162
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !162
  ret i64 %struct.i64, !dbg !162

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %value2, 8, !dbg !159
  %tag3 = call i64 @Option.Some(), !dbg !161
  %self4 = load i64, ptr %self, align 8, !dbg !161, !tbaa !8
  %call = call i64 @HirDesugar.desugar_expr(i64 %self4, i64 %payload), !dbg !161
  %shl = shl i64 %call, 8, !dbg !161
  %enum = or i64 %shl, %tag3, !dbg !161
  store i64 %enum, ptr %value, align 8, !dbg !161, !tbaa !8
  store i64 %enum, ptr %match.res, align 8, !dbg !161
  br label %match.end, !dbg !161

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !161
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !161
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !161

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !161
}

define i64 @HirDesugar.desugar_loop(i64 %0, i64 %1) !dbg !126 {
entry:
  %self = alloca i64, align 8, !dbg !162
  store i64 %0, ptr %self, align 8, !dbg !162
  %l = alloca i64, align 8, !dbg !162
  store i64 %1, ptr %l, align 8, !dbg !162
  %cond = alloca i64, align 8, !dbg !163
  %etag = call i64 @Option.None(), !dbg !163
  store i64 %etag, ptr %cond, align 8, !dbg !163, !tbaa !8
    #dbg_declare(ptr %cond, !128, !DIExpression(), !164)
  %l1 = load i64, ptr %l, align 8, !dbg !163, !tbaa !8
  %s.ptr = inttoptr i64 %l1 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !163
  %cond2 = load i64, ptr %field, align 8, !dbg !163
  %match.res = alloca i64, align 8, !dbg !163
  store i64 0, ptr %match.res, align 8, !dbg !163
  %tag = and i64 %cond2, 255, !dbg !163
  %tag.val = call i64 @Option.Some(), !dbg !163
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !163
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !163

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !165
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !125
  %l8 = load i64, ptr %l, align 8, !dbg !125, !tbaa !8
  %s.ptr9 = inttoptr i64 %l8 to ptr, !dbg !125
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !125
  %pos = load i64, ptr %field10, align 8, !dbg !125
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !125
  store i64 %pos, ptr %field11, align 8, !dbg !125
  %cond12 = load i64, ptr %cond, align 8, !dbg !125, !tbaa !8
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !125
  store i64 %cond12, ptr %field13, align 8, !dbg !125
  %self14 = load i64, ptr %self, align 8, !dbg !125, !tbaa !8
  %l15 = load i64, ptr %l, align 8, !dbg !125, !tbaa !8
  %s.ptr16 = inttoptr i64 %l15 to ptr, !dbg !125
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !125
  %body = load i64, ptr %field17, align 8, !dbg !125
  %call18 = call i64 @HirDesugar.desugar_block(i64 %self14, i64 %body), !dbg !125
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !125
  store i64 %call18, ptr %field19, align 8, !dbg !125
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !125
  ret i64 %struct.i64, !dbg !125

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %cond2, 8, !dbg !163
  %tag3 = call i64 @Option.Some(), !dbg !165
  %self4 = load i64, ptr %self, align 8, !dbg !165, !tbaa !8
  %call = call i64 @HirDesugar.desugar_expr(i64 %self4, i64 %payload), !dbg !165
  %shl = shl i64 %call, 8, !dbg !165
  %enum = or i64 %shl, %tag3, !dbg !165
  store i64 %enum, ptr %cond, align 8, !dbg !165, !tbaa !8
  store i64 %enum, ptr %match.res, align 8, !dbg !165
  br label %match.end, !dbg !165

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !165
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !165
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !165

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !165
}

define i64 @HirDesugar.fold_binary(i64 %0, i64 %1) !dbg !166 {
entry:
  %self = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %self, align 8, !dbg !129
  %b = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %b, align 8, !dbg !129
  %self1 = load i64, ptr %self, align 8, !dbg !173, !tbaa !8
  %b2 = load i64, ptr %b, align 8, !dbg !173, !tbaa !8
  %s.ptr = inttoptr i64 %b2 to ptr, !dbg !173
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !173
  %left = load i64, ptr %field, align 8, !dbg !173
  %call = call i64 @HirDesugar.desugar_expr(i64 %self1, i64 %left), !dbg !173
  %left3 = alloca i64, align 8, !dbg !173
  store i64 %call, ptr %left3, align 8, !dbg !173
    #dbg_declare(ptr %left3, !168, !DIExpression(), !174)
  %self4 = load i64, ptr %self, align 8, !dbg !175, !tbaa !8
  %b5 = load i64, ptr %b, align 8, !dbg !175, !tbaa !8
  %s.ptr6 = inttoptr i64 %b5 to ptr, !dbg !175
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !175
  %right = load i64, ptr %field7, align 8, !dbg !175
  %call8 = call i64 @HirDesugar.desugar_expr(i64 %self4, i64 %right), !dbg !175
  %right9 = alloca i64, align 8, !dbg !175
  store i64 %call8, ptr %right9, align 8, !dbg !175
    #dbg_declare(ptr %right9, !169, !DIExpression(), !176)
  %b10 = load i64, ptr %b, align 8, !dbg !177, !tbaa !8
  %s.ptr11 = inttoptr i64 %b10 to ptr, !dbg !177
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !177
  %op = load i64, ptr %field12, align 8, !dbg !177
  %b13 = load i64, ptr %b, align 8, !dbg !177, !tbaa !8
  %s.ptr14 = inttoptr i64 %b13 to ptr, !dbg !177
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !177
  %pos = load i64, ptr %field15, align 8, !dbg !177
  %call16 = call i64 @try_fold_int_binary(i64 %call, i64 %op, i64 %call8, i64 %pos), !dbg !177
  %int_result = alloca i64, align 8, !dbg !177
  store i64 %call16, ptr %int_result, align 8, !dbg !177
    #dbg_declare(ptr %int_result, !170, !DIExpression(), !178)
  %match.res = alloca i64, align 8, !dbg !177
  store i64 0, ptr %match.res, align 8, !dbg !177
  %tag = and i64 %call16, 255, !dbg !177
  %tag.val = call i64 @Option.Some(), !dbg !177
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !177
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !177

match.end:                                        ; preds = %match.arm23, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !179
  %b26 = load i64, ptr %b, align 8, !dbg !180, !tbaa !8
  %s.ptr27 = inttoptr i64 %b26 to ptr, !dbg !180
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !180
  %op29 = load i64, ptr %field28, align 8, !dbg !180
  %b30 = load i64, ptr %b, align 8, !dbg !180, !tbaa !8
  %s.ptr31 = inttoptr i64 %b30 to ptr, !dbg !180
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !180
  %pos33 = load i64, ptr %field32, align 8, !dbg !180
  %call34 = call i64 @try_fold_bool_binary(i64 %call, i64 %op29, i64 %call8, i64 %pos33), !dbg !180
  %bool_result = alloca i64, align 8, !dbg !180
  store i64 %call34, ptr %bool_result, align 8, !dbg !180
    #dbg_declare(ptr %bool_result, !171, !DIExpression(), !181)
  %match.res35 = alloca i64, align 8, !dbg !180
  store i64 0, ptr %match.res35, align 8, !dbg !180
  %tag36 = and i64 %call34, 255, !dbg !180
  %tag.val39 = call i64 @Option.Some(), !dbg !180
  %match.cmp40 = icmp eq i64 %tag36, %tag.val39, !dbg !180
  br i1 %match.cmp40, label %match.arm38, label %match.next41, !dbg !180

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call16, 8, !dbg !177
  %self17 = load i64, ptr %self, align 8, !dbg !182, !tbaa !8
  %s.ptr18 = inttoptr i64 %self17 to ptr, !dbg !182
  %field19 = getelementptr inbounds nuw { i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !182
  %changes_made = load i64, ptr %field19, align 8, !dbg !182
  %add = add i64 %changes_made, 1, !dbg !182
  %self20 = load i64, ptr %self, align 8, !dbg !182, !tbaa !8
  %s.ptr21 = inttoptr i64 %self20 to ptr, !dbg !182
  %field22 = getelementptr inbounds nuw { i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !182
  store i64 %add, ptr %field22, align 8, !dbg !182
  ret i64 %payload, !dbg !179

match.next:                                       ; preds = %entry
  %tag.val24 = call i64 @Option.None(), !dbg !179
  %match.cmp25 = icmp eq i64 %tag, %tag.val24, !dbg !179
  br i1 %match.cmp25, label %match.arm23, label %match.end, !dbg !179

match.arm23:                                      ; preds = %match.next
  br label %match.end, !dbg !179

match.end37:                                      ; preds = %match.arm51, %match.next41
  %match.val54 = load i64, ptr %match.res35, align 8, !dbg !183
  %b55 = load i64, ptr %b, align 8, !dbg !184, !tbaa !8
  %s.ptr56 = inttoptr i64 %b55 to ptr, !dbg !184
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !184
  %op58 = load i64, ptr %field57, align 8, !dbg !184
  %b59 = load i64, ptr %b, align 8, !dbg !184, !tbaa !8
  %s.ptr60 = inttoptr i64 %b59 to ptr, !dbg !184
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !184
  %pos62 = load i64, ptr %field61, align 8, !dbg !184
  %call63 = call i64 @try_fold_string_binary(i64 %call, i64 %op58, i64 %call8, i64 %pos62), !dbg !184
  %str_result = alloca i64, align 8, !dbg !184
  store i64 %call63, ptr %str_result, align 8, !dbg !184
    #dbg_declare(ptr %str_result, !172, !DIExpression(), !185)
  %match.res64 = alloca i64, align 8, !dbg !184
  store i64 0, ptr %match.res64, align 8, !dbg !184
  %tag65 = and i64 %call63, 255, !dbg !184
  %tag.val68 = call i64 @Option.Some(), !dbg !184
  %match.cmp69 = icmp eq i64 %tag65, %tag.val68, !dbg !184
  br i1 %match.cmp69, label %match.arm67, label %match.next70, !dbg !184

match.arm38:                                      ; preds = %match.end
  %payload42 = ashr i64 %call34, 8, !dbg !180
  %self43 = load i64, ptr %self, align 8, !dbg !186, !tbaa !8
  %s.ptr44 = inttoptr i64 %self43 to ptr, !dbg !186
  %field45 = getelementptr inbounds nuw { i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !186
  %changes_made46 = load i64, ptr %field45, align 8, !dbg !186
  %add47 = add i64 %changes_made46, 1, !dbg !186
  %self48 = load i64, ptr %self, align 8, !dbg !186, !tbaa !8
  %s.ptr49 = inttoptr i64 %self48 to ptr, !dbg !186
  %field50 = getelementptr inbounds nuw { i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !186
  store i64 %add47, ptr %field50, align 8, !dbg !186
  ret i64 %payload42, !dbg !183

match.next41:                                     ; preds = %match.end
  %tag.val52 = call i64 @Option.None(), !dbg !183
  %match.cmp53 = icmp eq i64 %tag36, %tag.val52, !dbg !183
  br i1 %match.cmp53, label %match.arm51, label %match.end37, !dbg !183

match.arm51:                                      ; preds = %match.next41
  br label %match.end37, !dbg !183

match.end66:                                      ; preds = %match.arm80, %match.next70
  %match.val83 = load i64, ptr %match.res64, align 8, !dbg !187
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !188
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !188
  store i64 %call, ptr %field84, align 8, !dbg !188
  %b85 = load i64, ptr %b, align 8, !dbg !188, !tbaa !8
  %s.ptr86 = inttoptr i64 %b85 to ptr, !dbg !188
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 1, !dbg !188
  %op88 = load i64, ptr %field87, align 8, !dbg !188
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !188
  store i64 %op88, ptr %field89, align 8, !dbg !188
  %b90 = load i64, ptr %b, align 8, !dbg !188, !tbaa !8
  %s.ptr91 = inttoptr i64 %b90 to ptr, !dbg !188
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 2, !dbg !188
  %pos93 = load i64, ptr %field92, align 8, !dbg !188
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !188
  store i64 %pos93, ptr %field94, align 8, !dbg !188
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !188
  store i64 %call8, ptr %field95, align 8, !dbg !188
  %b96 = load i64, ptr %b, align 8, !dbg !188, !tbaa !8
  %s.ptr97 = inttoptr i64 %b96 to ptr, !dbg !188
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 4, !dbg !188
  %typ = load i64, ptr %field98, align 8, !dbg !188
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !188
  store i64 %typ, ptr %field99, align 8, !dbg !188
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !188
  %shl = shl i64 %struct.i64, 8, !dbg !188
  %enum = or i64 %shl, 5, !dbg !188
  ret i64 %enum, !dbg !188

match.arm67:                                      ; preds = %match.end37
  %payload71 = ashr i64 %call63, 8, !dbg !184
  %self72 = load i64, ptr %self, align 8, !dbg !189, !tbaa !8
  %s.ptr73 = inttoptr i64 %self72 to ptr, !dbg !189
  %field74 = getelementptr inbounds nuw { i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !189
  %changes_made75 = load i64, ptr %field74, align 8, !dbg !189
  %add76 = add i64 %changes_made75, 1, !dbg !189
  %self77 = load i64, ptr %self, align 8, !dbg !189, !tbaa !8
  %s.ptr78 = inttoptr i64 %self77 to ptr, !dbg !189
  %field79 = getelementptr inbounds nuw { i64 }, ptr %s.ptr78, i32 0, i32 0, !dbg !189
  store i64 %add76, ptr %field79, align 8, !dbg !189
  ret i64 %payload71, !dbg !187

match.next70:                                     ; preds = %match.end37
  %tag.val81 = call i64 @Option.None(), !dbg !187
  %match.cmp82 = icmp eq i64 %tag65, %tag.val81, !dbg !187
  br i1 %match.cmp82, label %match.arm80, label %match.end66, !dbg !187

match.arm80:                                      ; preds = %match.next70
  br label %match.end66, !dbg !187
}

define i64 @HirDesugar.fold_unary(i64 %0, i64 %1) !dbg !190 {
entry:
  %self = alloca i64, align 8, !dbg !188
  store i64 %0, ptr %self, align 8, !dbg !188
  %u = alloca i64, align 8, !dbg !188
  store i64 %1, ptr %u, align 8, !dbg !188
  %self1 = load i64, ptr %self, align 8, !dbg !194, !tbaa !8
  %u2 = load i64, ptr %u, align 8, !dbg !194, !tbaa !8
  %s.ptr = inttoptr i64 %u2 to ptr, !dbg !194
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !194
  %operand = load i64, ptr %field, align 8, !dbg !194
  %call = call i64 @HirDesugar.desugar_expr(i64 %self1, i64 %operand), !dbg !194
  %operand3 = alloca i64, align 8, !dbg !194
  store i64 %call, ptr %operand3, align 8, !dbg !194
    #dbg_declare(ptr %operand3, !192, !DIExpression(), !195)
  %u4 = load i64, ptr %u, align 8, !dbg !196, !tbaa !8
  %s.ptr5 = inttoptr i64 %u4 to ptr, !dbg !196
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !196
  %op = load i64, ptr %field6, align 8, !dbg !196
  %u7 = load i64, ptr %u, align 8, !dbg !196, !tbaa !8
  %s.ptr8 = inttoptr i64 %u7 to ptr, !dbg !196
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !196
  %pos = load i64, ptr %field9, align 8, !dbg !196
  %call10 = call i64 @try_fold_unary(i64 %op, i64 %call, i64 %pos), !dbg !196
  %result = alloca i64, align 8, !dbg !196
  store i64 %call10, ptr %result, align 8, !dbg !196
    #dbg_declare(ptr %result, !193, !DIExpression(), !197)
  %match.res = alloca i64, align 8, !dbg !196
  store i64 0, ptr %match.res, align 8, !dbg !196
  %tag = and i64 %call10, 255, !dbg !196
  %tag.val = call i64 @Option.Some(), !dbg !196
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !196
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !196

match.end:                                        ; preds = %match.arm17, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !198
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !199
  %u20 = load i64, ptr %u, align 8, !dbg !199, !tbaa !8
  %s.ptr21 = inttoptr i64 %u20 to ptr, !dbg !199
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !199
  %op23 = load i64, ptr %field22, align 8, !dbg !199
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !199
  store i64 %op23, ptr %field24, align 8, !dbg !199
  %u25 = load i64, ptr %u, align 8, !dbg !199, !tbaa !8
  %s.ptr26 = inttoptr i64 %u25 to ptr, !dbg !199
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !199
  %pos28 = load i64, ptr %field27, align 8, !dbg !199
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !199
  store i64 %pos28, ptr %field29, align 8, !dbg !199
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !199
  store i64 %call, ptr %field30, align 8, !dbg !199
  %u31 = load i64, ptr %u, align 8, !dbg !199, !tbaa !8
  %s.ptr32 = inttoptr i64 %u31 to ptr, !dbg !199
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !199
  %typ = load i64, ptr %field33, align 8, !dbg !199
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !199
  store i64 %typ, ptr %field34, align 8, !dbg !199
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !199
  %shl = shl i64 %struct.i64, 8, !dbg !199
  %enum = or i64 %shl, 6, !dbg !199
  ret i64 %enum, !dbg !199

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call10, 8, !dbg !196
  %self11 = load i64, ptr %self, align 8, !dbg !200, !tbaa !8
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !200
  %field13 = getelementptr inbounds nuw { i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !200
  %changes_made = load i64, ptr %field13, align 8, !dbg !200
  %add = add i64 %changes_made, 1, !dbg !200
  %self14 = load i64, ptr %self, align 8, !dbg !200, !tbaa !8
  %s.ptr15 = inttoptr i64 %self14 to ptr, !dbg !200
  %field16 = getelementptr inbounds nuw { i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !200
  store i64 %add, ptr %field16, align 8, !dbg !200
  ret i64 %payload, !dbg !198

match.next:                                       ; preds = %entry
  %tag.val18 = call i64 @Option.None(), !dbg !198
  %match.cmp19 = icmp eq i64 %tag, %tag.val18, !dbg !198
  br i1 %match.cmp19, label %match.arm17, label %match.end, !dbg !198

match.arm17:                                      ; preds = %match.next
  br label %match.end, !dbg !198
}

define i64 @HirDesugar.eliminate_dead_branches(i64 %0, i64 %1) !dbg !107 {
entry:
  %self = alloca i64, align 8, !dbg !199
  store i64 %0, ptr %self, align 8, !dbg !199
  %e = alloca i64, align 8, !dbg !199
  store i64 %1, ptr %e, align 8, !dbg !199
  %self1 = load i64, ptr %self, align 8, !dbg !201, !tbaa !8
  %e2 = load i64, ptr %e, align 8, !dbg !201, !tbaa !8
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !201
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !201
  %cond = load i64, ptr %field, align 8, !dbg !201
  %call = call i64 @HirDesugar.desugar_expr(i64 %self1, i64 %cond), !dbg !201
  %cond3 = alloca i64, align 8, !dbg !201
  store i64 %call, ptr %cond3, align 8, !dbg !201
    #dbg_declare(ptr %cond3, !109, !DIExpression(), !202)
  %self4 = load i64, ptr %self, align 8, !dbg !203, !tbaa !8
  %e5 = load i64, ptr %e, align 8, !dbg !203, !tbaa !8
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !203
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !203
  %then_block = load i64, ptr %field7, align 8, !dbg !203
  %call8 = call i64 @HirDesugar.desugar_block(i64 %self4, i64 %then_block), !dbg !203
  %then_blk = alloca i64, align 8, !dbg !203
  store i64 %call8, ptr %then_blk, align 8, !dbg !203
    #dbg_declare(ptr %then_blk, !110, !DIExpression(), !204)
  %else_br = alloca i64, align 8, !dbg !205
  %etag = call i64 @Option.None(), !dbg !205
  store i64 %etag, ptr %else_br, align 8, !dbg !205, !tbaa !8
    #dbg_declare(ptr %else_br, !111, !DIExpression(), !206)
  %e9 = load i64, ptr %e, align 8, !dbg !205, !tbaa !8
  %s.ptr10 = inttoptr i64 %e9 to ptr, !dbg !205
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !205
  %else_branch = load i64, ptr %field11, align 8, !dbg !205
  %match.res = alloca i64, align 8, !dbg !205
  store i64 0, ptr %match.res, align 8, !dbg !205
  %tag = and i64 %else_branch, 255, !dbg !205
  %tag.val = call i64 @Option.Some(), !dbg !205
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !205
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !205

match.end:                                        ; preds = %match.arm15, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !207
  %match.res18 = alloca i64, align 8, !dbg !207
  store i64 0, ptr %match.res18, align 8, !dbg !207
  %tag19 = and i64 %call, 255, !dbg !207
  %match.cmp22 = icmp eq i64 %tag19, 4, !dbg !207
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !207

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %else_branch, 8, !dbg !205
  %tag12 = call i64 @Option.Some(), !dbg !207
  %self13 = load i64, ptr %self, align 8, !dbg !207, !tbaa !8
  %call14 = call i64 @HirDesugar.desugar_expr(i64 %self13, i64 %payload), !dbg !207
  %shl = shl i64 %call14, 8, !dbg !207
  %enum = or i64 %shl, %tag12, !dbg !207
  store i64 %enum, ptr %else_br, align 8, !dbg !207, !tbaa !8
  store i64 %enum, ptr %match.res, align 8, !dbg !207
  br label %match.end, !dbg !207

match.next:                                       ; preds = %entry
  %tag.val16 = call i64 @Option.None(), !dbg !207
  %match.cmp17 = icmp eq i64 %tag, %tag.val16, !dbg !207
  br i1 %match.cmp17, label %match.arm15, label %match.end, !dbg !207

match.arm15:                                      ; preds = %match.next
  br label %match.end, !dbg !207

match.end20:                                      ; preds = %match.arm63, %match.end47
  %match.val64 = load i64, ptr %match.res18, align 8, !dbg !208
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !106
  %e65 = load i64, ptr %e, align 8, !dbg !106, !tbaa !8
  %s.ptr66 = inttoptr i64 %e65 to ptr, !dbg !106
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 0, !dbg !106
  %pos68 = load i64, ptr %field67, align 8, !dbg !106
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !106
  store i64 %pos68, ptr %field69, align 8, !dbg !106
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !106
  store i64 %call, ptr %field70, align 8, !dbg !106
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !106
  store i64 %call8, ptr %field71, align 8, !dbg !106
  %else_br72 = load i64, ptr %else_br, align 8, !dbg !106, !tbaa !8
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !106
  store i64 %else_br72, ptr %field73, align 8, !dbg !106
  %e74 = load i64, ptr %e, align 8, !dbg !106, !tbaa !8
  %s.ptr75 = inttoptr i64 %e74 to ptr, !dbg !106
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 4, !dbg !106
  %typ = load i64, ptr %field76, align 8, !dbg !106
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !106
  store i64 %typ, ptr %field77, align 8, !dbg !106
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !106
  %shl78 = shl i64 %struct.i64, 8, !dbg !106
  %enum79 = or i64 %shl78, 12, !dbg !106
  ret i64 %enum79, !dbg !106

match.arm21:                                      ; preds = %match.end
  %payload24 = ashr i64 %call, 8, !dbg !207
  %s.ptr25 = inttoptr i64 %payload24 to ptr, !dbg !207
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !207
  %value = load i64, ptr %field26, align 8, !dbg !207
  %cond27 = trunc i64 %value to i1, !dbg !207
  br i1 %cond27, label %then, label %else, !dbg !207

match.next23:                                     ; preds = %match.end
  br label %match.arm63, !dbg !208

then:                                             ; preds = %match.arm21
  %self28 = load i64, ptr %self, align 8, !dbg !209, !tbaa !8
  %s.ptr29 = inttoptr i64 %self28 to ptr, !dbg !209
  %field30 = getelementptr inbounds nuw { i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !209
  %changes_made = load i64, ptr %field30, align 8, !dbg !209
  %add = add i64 %changes_made, 1, !dbg !209
  %self31 = load i64, ptr %self, align 8, !dbg !209, !tbaa !8
  %s.ptr32 = inttoptr i64 %self31 to ptr, !dbg !209
  %field33 = getelementptr inbounds nuw { i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !209
  store i64 %add, ptr %field33, align 8, !dbg !209
  %shl34 = shl i64 %call8, 8, !dbg !210
  %enum35 = or i64 %shl34, 14, !dbg !210
  ret i64 %enum35, !dbg !210

else:                                             ; preds = %match.arm21
  br label %merge, !dbg !210

merge:                                            ; preds = %else
  %self36 = load i64, ptr %self, align 8, !dbg !211, !tbaa !8
  %s.ptr37 = inttoptr i64 %self36 to ptr, !dbg !211
  %field38 = getelementptr inbounds nuw { i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !211
  %changes_made39 = load i64, ptr %field38, align 8, !dbg !211
  %add40 = add i64 %changes_made39, 1, !dbg !211
  %self41 = load i64, ptr %self, align 8, !dbg !211, !tbaa !8
  %s.ptr42 = inttoptr i64 %self41 to ptr, !dbg !211
  %field43 = getelementptr inbounds nuw { i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !211
  store i64 %add40, ptr %field43, align 8, !dbg !211
  %else_br44 = load i64, ptr %else_br, align 8, !dbg !211, !tbaa !8
  %match.res45 = alloca i64, align 8, !dbg !211
  store i64 0, ptr %match.res45, align 8, !dbg !211
  %tag46 = and i64 %else_br44, 255, !dbg !211
  %tag.val49 = call i64 @Option.Some(), !dbg !211
  %match.cmp50 = icmp eq i64 %tag46, %tag.val49, !dbg !211
  br i1 %match.cmp50, label %match.arm48, label %match.next51, !dbg !211

match.end47:                                      ; preds = %match.next51
  %match.val62 = load i64, ptr %match.res45, align 8, !dbg !208
  store i64 %match.val62, ptr %match.res18, align 8, !dbg !208
  br label %match.end20, !dbg !208

match.arm48:                                      ; preds = %merge
  %payload52 = ashr i64 %else_br44, 8, !dbg !211
  ret i64 %payload52, !dbg !212

match.next51:                                     ; preds = %merge
  %tag.val54 = call i64 @Option.None(), !dbg !212
  %match.cmp55 = icmp eq i64 %tag46, %tag.val54, !dbg !212
  br i1 %match.cmp55, label %match.arm53, label %match.end47, !dbg !212

match.arm53:                                      ; preds = %match.next51
  %e56 = load i64, ptr %e, align 8, !dbg !208, !tbaa !8
  %s.ptr57 = inttoptr i64 %e56 to ptr, !dbg !208
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !208
  %pos = load i64, ptr %field58, align 8, !dbg !208
  %call59 = call i64 @hir_block_empty(i64 %pos), !dbg !208
  %shl60 = shl i64 %call59, 8, !dbg !208
  %enum61 = or i64 %shl60, 14, !dbg !208
  ret i64 %enum61, !dbg !208

match.arm63:                                      ; preds = %match.next23
  br label %match.end20, !dbg !208
}

define i64 @HirDesugar.desugar_call(i64 %0, i64 %1) !dbg !213 {
entry:
  %self = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %self, align 8, !dbg !118
  %c = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %c, align 8, !dbg !118
  %args = alloca i64, align 8, !dbg !225
  %call = call i64 @List.new(), !dbg !225
  store i64 %call, ptr %args, align 8, !dbg !225, !tbaa !8
    #dbg_declare(ptr %args, !215, !DIExpression(), !226)
  %c1 = load i64, ptr %c, align 8, !dbg !227, !tbaa !8
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !227
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !227
  %args2 = load i64, ptr %field, align 8, !dbg !227
  %call3 = call i64 @List.len(i64 %args2), !dbg !227
  %i = alloca i64, align 8, !dbg !227
  store i64 0, ptr %i, align 8, !dbg !227
  br label %for.cond, !dbg !227

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !227
  %cmp = icmp slt i64 %i4, %call3, !dbg !227
  br i1 %cmp, label %for.body, label %for.end, !dbg !227

for.body:                                         ; preds = %for.cond
  %c5 = load i64, ptr %c, align 8, !dbg !228, !tbaa !8
  %s.ptr6 = inttoptr i64 %c5 to ptr, !dbg !228
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !228
  %args8 = load i64, ptr %field7, align 8, !dbg !228
  %i9 = load i64, ptr %i, align 8, !dbg !228, !tbaa !8
  %idx = call i64 @List.__index(i64 %args8, i64 %i9), !dbg !228
  %a = alloca i64, align 8, !dbg !228
  store i64 %idx, ptr %a, align 8, !dbg !228
    #dbg_declare(ptr %a, !216, !DIExpression(), !229)
  %args10 = load i64, ptr %args, align 8, !dbg !228, !tbaa !8
  %self11 = load i64, ptr %self, align 8, !dbg !228, !tbaa !8
  %call12 = call i64 @HirDesugar.desugar_expr(i64 %self11, i64 %idx), !dbg !228
  %call13 = call i64 @List.push(i64 %args10, i64 %call12), !dbg !228
  br label %for.inc, !dbg !228

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !228
  %i.next = add i64 %i.cur, 1, !dbg !228
  store i64 %i.next, ptr %i, align 8, !dbg !228
  br label %for.cond, !dbg !228

for.end:                                          ; preds = %for.cond
  %c14 = load i64, ptr %c, align 8, !dbg !228, !tbaa !8
  %s.ptr15 = inttoptr i64 %c14 to ptr, !dbg !228
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !228
  %func = load i64, ptr %field16, align 8, !dbg !228
  %match.res = alloca i64, align 8, !dbg !228
  store i64 0, ptr %match.res, align 8, !dbg !228
  %tag = and i64 %func, 255, !dbg !228
  %match.cmp = icmp eq i64 %tag, 8, !dbg !228
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !228

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !230
  ret i64 %match.val, !dbg !230

match.arm:                                        ; preds = %for.end
  %payload = ashr i64 %func, 8, !dbg !228
  %self17 = load i64, ptr %self, align 8, !dbg !231, !tbaa !8
  %s.ptr18 = inttoptr i64 %payload to ptr, !dbg !231
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !231
  %object = load i64, ptr %field19, align 8, !dbg !231
  %call20 = call i64 @HirDesugar.desugar_expr(i64 %self17, i64 %object), !dbg !231
  %obj = alloca i64, align 8, !dbg !231
  store i64 %call20, ptr %obj, align 8, !dbg !231
    #dbg_declare(ptr %obj, !217, !DIExpression(), !232)
  %call21 = call i64 @hir_expr_type(i64 %call20), !dbg !233
  %obj_type = alloca i64, align 8, !dbg !233
  store i64 %call21, ptr %obj_type, align 8, !dbg !233
    #dbg_declare(ptr %obj_type, !218, !DIExpression(), !234)
  %call22 = call i64 @extract_type_name(i64 %call21), !dbg !235
  %type_name = alloca i64, align 8, !dbg !235
  store i64 %call22, ptr %type_name, align 8, !dbg !235
    #dbg_declare(ptr %type_name, !219, !DIExpression(), !236)
  %streq = call i64 @str_eq(i64 %call22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !235
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !235
  %strne = zext i1 %strne.cmp to i64, !dbg !235
  %cond = trunc i64 %strne to i1, !dbg !235
  br i1 %cond, label %then, label %else, !dbg !235

match.next:                                       ; preds = %for.end
  br label %match.arm107, !dbg !237

then:                                             ; preds = %match.arm
  %self23 = load i64, ptr %self, align 8, !dbg !238, !tbaa !8
  %s.ptr24 = inttoptr i64 %self23 to ptr, !dbg !238
  %field25 = getelementptr inbounds nuw { i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !238
  %changes_made = load i64, ptr %field25, align 8, !dbg !238
  %add = add i64 %changes_made, 1, !dbg !238
  %self26 = load i64, ptr %self, align 8, !dbg !238, !tbaa !8
  %s.ptr27 = inttoptr i64 %self26 to ptr, !dbg !238
  %field28 = getelementptr inbounds nuw { i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !238
  store i64 %add, ptr %field28, align 8, !dbg !238
  %concat = call i64 @__vela_string_concat(i64 %call22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !239
  %s.ptr29 = inttoptr i64 %payload to ptr, !dbg !239
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !239
  %field_name = load i64, ptr %field30, align 8, !dbg !239
  %concat31 = call i64 @__vela_string_concat(i64 %concat, i64 %field_name), !dbg !239
  %qualified = alloca i64, align 8, !dbg !239
  store i64 %concat31, ptr %qualified, align 8, !dbg !239
    #dbg_declare(ptr %qualified, !220, !DIExpression(), !240)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !241
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !241
  store i64 %concat31, ptr %field32, align 8, !dbg !241
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !241
  store i64 0, ptr %field33, align 8, !dbg !241
  %s.ptr34 = inttoptr i64 %payload to ptr, !dbg !241
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !241
  %pos = load i64, ptr %field35, align 8, !dbg !241
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !241
  store i64 %pos, ptr %field36, align 8, !dbg !241
  %c37 = load i64, ptr %c, align 8, !dbg !241, !tbaa !8
  %s.ptr38 = inttoptr i64 %c37 to ptr, !dbg !241
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !241
  %typ = load i64, ptr %field39, align 8, !dbg !241
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !241
  store i64 %typ, ptr %field40, align 8, !dbg !241
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !241
  %shl = shl i64 %struct.i64, 8, !dbg !241
  %enum = or i64 %shl, 0, !dbg !241
  %func_ident = alloca i64, align 8, !dbg !241
  store i64 %enum, ptr %func_ident, align 8, !dbg !241
    #dbg_declare(ptr %func_ident, !221, !DIExpression(), !242)
  %new_args = alloca i64, align 8, !dbg !243
  %call41 = call i64 @List.new(), !dbg !243
  store i64 %call41, ptr %new_args, align 8, !dbg !243, !tbaa !8
    #dbg_declare(ptr %new_args, !222, !DIExpression(), !244)
  %new_args42 = load i64, ptr %new_args, align 8, !dbg !243, !tbaa !8
  %call43 = call i64 @List.push(i64 %new_args42, i64 %call20), !dbg !243
  %args44 = load i64, ptr %args, align 8, !dbg !245, !tbaa !8
  %len = call i64 @List.len(i64 %args44), !dbg !245
  %__iter_i = alloca i64, align 8, !dbg !245
  %a45 = alloca i64, align 8, !dbg !245
  store i64 0, ptr %__iter_i, align 8, !dbg !245
  br label %iter.cond, !dbg !245

else:                                             ; preds = %match.arm
  br label %merge, !dbg !246

merge:                                            ; preds = %else
  %struct70 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !247
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 0, !dbg !247
  store i64 %call20, ptr %field71, align 8, !dbg !247
  %s.ptr72 = inttoptr i64 %payload to ptr, !dbg !247
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 1, !dbg !247
  %field_name74 = load i64, ptr %field73, align 8, !dbg !247
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 1, !dbg !247
  store i64 %field_name74, ptr %field75, align 8, !dbg !247
  %s.ptr76 = inttoptr i64 %payload to ptr, !dbg !247
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !247
  %field_index = load i64, ptr %field77, align 8, !dbg !247
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 2, !dbg !247
  store i64 %field_index, ptr %field78, align 8, !dbg !247
  %s.ptr79 = inttoptr i64 %payload to ptr, !dbg !247
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 3, !dbg !247
  %pos81 = load i64, ptr %field80, align 8, !dbg !247
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 3, !dbg !247
  store i64 %pos81, ptr %field82, align 8, !dbg !247
  %s.ptr83 = inttoptr i64 %payload to ptr, !dbg !247
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 4, !dbg !247
  %typ85 = load i64, ptr %field84, align 8, !dbg !247
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 4, !dbg !247
  store i64 %typ85, ptr %field86, align 8, !dbg !247
  %struct.i6487 = ptrtoint ptr %struct70 to i64, !dbg !247
  %shl88 = shl i64 %struct.i6487, 8, !dbg !247
  %enum89 = or i64 %shl88, 8, !dbg !247
  %new_fa = alloca i64, align 8, !dbg !247
  store i64 %enum89, ptr %new_fa, align 8, !dbg !247
    #dbg_declare(ptr %new_fa, !223, !DIExpression(), !248)
  %struct90 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !237
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 0, !dbg !237
  store i64 %enum89, ptr %field91, align 8, !dbg !237
  %c92 = load i64, ptr %c, align 8, !dbg !237, !tbaa !8
  %s.ptr93 = inttoptr i64 %c92 to ptr, !dbg !237
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 1, !dbg !237
  %pos95 = load i64, ptr %field94, align 8, !dbg !237
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 1, !dbg !237
  store i64 %pos95, ptr %field96, align 8, !dbg !237
  %args97 = load i64, ptr %args, align 8, !dbg !237, !tbaa !8
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 2, !dbg !237
  store i64 %args97, ptr %field98, align 8, !dbg !237
  %c99 = load i64, ptr %c, align 8, !dbg !237, !tbaa !8
  %s.ptr100 = inttoptr i64 %c99 to ptr, !dbg !237
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 3, !dbg !237
  %typ102 = load i64, ptr %field101, align 8, !dbg !237
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 3, !dbg !237
  store i64 %typ102, ptr %field103, align 8, !dbg !237
  %struct.i64104 = ptrtoint ptr %struct90 to i64, !dbg !237
  %shl105 = shl i64 %struct.i64104, 8, !dbg !237
  %enum106 = or i64 %shl105, 7, !dbg !237
  ret i64 %enum106, !dbg !237

iter.cond:                                        ; preds = %iter.inc, %then
  %i46 = load i64, ptr %__iter_i, align 8, !dbg !245
  %cmp47 = icmp slt i64 %i46, %len, !dbg !245
  br i1 %cmp47, label %iter.body, label %iter.end, !dbg !245

iter.body:                                        ; preds = %iter.cond
  %i.cur48 = load i64, ptr %__iter_i, align 8, !dbg !245
  %elem = call i64 @List.__index(i64 %args44, i64 %i.cur48), !dbg !245
  store i64 %elem, ptr %a45, align 8, !dbg !245
  %new_args49 = load i64, ptr %new_args, align 8, !dbg !245, !tbaa !8
  %a50 = load i64, ptr %a45, align 8, !dbg !245, !tbaa !8
  %call51 = call i64 @List.push(i64 %new_args49, i64 %a50), !dbg !245
  br label %iter.inc, !dbg !245

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !245
  %i.next52 = add i64 %i.inc, 1, !dbg !245
  store i64 %i.next52, ptr %__iter_i, align 8, !dbg !245
  br label %iter.cond, !dbg !245

iter.end:                                         ; preds = %iter.cond
  %struct53 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !246
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 0, !dbg !246
  store i64 %enum, ptr %field54, align 8, !dbg !246
  %c55 = load i64, ptr %c, align 8, !dbg !246, !tbaa !8
  %s.ptr56 = inttoptr i64 %c55 to ptr, !dbg !246
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !246
  %pos58 = load i64, ptr %field57, align 8, !dbg !246
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 1, !dbg !246
  store i64 %pos58, ptr %field59, align 8, !dbg !246
  %new_args60 = load i64, ptr %new_args, align 8, !dbg !246, !tbaa !8
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 2, !dbg !246
  store i64 %new_args60, ptr %field61, align 8, !dbg !246
  %c62 = load i64, ptr %c, align 8, !dbg !246, !tbaa !8
  %s.ptr63 = inttoptr i64 %c62 to ptr, !dbg !246
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 3, !dbg !246
  %typ65 = load i64, ptr %field64, align 8, !dbg !246
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 3, !dbg !246
  store i64 %typ65, ptr %field66, align 8, !dbg !246
  %struct.i6467 = ptrtoint ptr %struct53 to i64, !dbg !246
  %shl68 = shl i64 %struct.i6467, 8, !dbg !246
  %enum69 = or i64 %shl68, 7, !dbg !246
  ret i64 %enum69, !dbg !246

match.arm107:                                     ; preds = %match.next
  %self108 = load i64, ptr %self, align 8, !dbg !249, !tbaa !8
  %c109 = load i64, ptr %c, align 8, !dbg !249, !tbaa !8
  %s.ptr110 = inttoptr i64 %c109 to ptr, !dbg !249
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !249
  %func112 = load i64, ptr %field111, align 8, !dbg !249
  %call113 = call i64 @HirDesugar.desugar_expr(i64 %self108, i64 %func112), !dbg !249
  %func114 = alloca i64, align 8, !dbg !249
  store i64 %call113, ptr %func114, align 8, !dbg !249
    #dbg_declare(ptr %func114, !224, !DIExpression(), !250)
  %struct115 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !230
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 0, !dbg !230
  store i64 %call113, ptr %field116, align 8, !dbg !230
  %c117 = load i64, ptr %c, align 8, !dbg !230, !tbaa !8
  %s.ptr118 = inttoptr i64 %c117 to ptr, !dbg !230
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 1, !dbg !230
  %pos120 = load i64, ptr %field119, align 8, !dbg !230
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 1, !dbg !230
  store i64 %pos120, ptr %field121, align 8, !dbg !230
  %args122 = load i64, ptr %args, align 8, !dbg !230, !tbaa !8
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 2, !dbg !230
  store i64 %args122, ptr %field123, align 8, !dbg !230
  %c124 = load i64, ptr %c, align 8, !dbg !230, !tbaa !8
  %s.ptr125 = inttoptr i64 %c124 to ptr, !dbg !230
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 3, !dbg !230
  %typ127 = load i64, ptr %field126, align 8, !dbg !230
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 3, !dbg !230
  store i64 %typ127, ptr %field128, align 8, !dbg !230
  %struct.i64129 = ptrtoint ptr %struct115 to i64, !dbg !230
  %shl130 = shl i64 %struct.i64129, 8, !dbg !230
  %enum131 = or i64 %shl130, 7, !dbg !230
  ret i64 %enum131, !dbg !230
}

define i64 @HirDesugar.simplify_block(i64 %0, i64 %1) !dbg !251 {
entry:
  %self = alloca i64, align 8, !dbg !230
  store i64 %0, ptr %self, align 8, !dbg !230
  %blk = alloca i64, align 8, !dbg !230
  store i64 %1, ptr %blk, align 8, !dbg !230
  %blk1 = load i64, ptr %blk, align 8, !dbg !230, !tbaa !8
  %s.ptr = inttoptr i64 %blk1 to ptr, !dbg !230
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !230
  %stmts = load i64, ptr %field, align 8, !dbg !230
  %call = call i64 @List.len(i64 %stmts), !dbg !230
  %eq = icmp eq i64 %call, 0, !dbg !230
  %eq.i64 = zext i1 %eq to i64, !dbg !230
  %cond = trunc i64 %eq.i64 to i1, !dbg !230
  br i1 %cond, label %then, label %else, !dbg !230

then:                                             ; preds = %entry
  %blk2 = load i64, ptr %blk, align 8, !dbg !230, !tbaa !8
  %s.ptr3 = inttoptr i64 %blk2 to ptr, !dbg !230
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !230
  %result = load i64, ptr %field4, align 8, !dbg !230
  %match.res = alloca i64, align 8, !dbg !230
  store i64 0, ptr %match.res, align 8, !dbg !230
  %tag = and i64 %result, 255, !dbg !230
  %tag.val = call i64 @Option.Some(), !dbg !230
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !230
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !230

else:                                             ; preds = %entry
  br label %merge, !dbg !254

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !254
  %blk14 = load i64, ptr %blk, align 8, !dbg !254, !tbaa !8
  %s.ptr15 = inttoptr i64 %blk14 to ptr, !dbg !254
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !254
  %stmts17 = load i64, ptr %field16, align 8, !dbg !254
  %call18 = call i64 @List.len(i64 %stmts17), !dbg !254
  %eq19 = icmp eq i64 %call18, 1, !dbg !254
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !254
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !254
  br i1 %cond21, label %then22, label %else23, !dbg !254

match.end:                                        ; preds = %match.arm11, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !254
  br label %merge, !dbg !254

match.arm:                                        ; preds = %then
  %payload = ashr i64 %result, 8, !dbg !230
  %self5 = load i64, ptr %self, align 8, !dbg !255, !tbaa !8
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !255
  %field7 = getelementptr inbounds nuw { i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !255
  %changes_made = load i64, ptr %field7, align 8, !dbg !255
  %add = add i64 %changes_made, 1, !dbg !255
  %self8 = load i64, ptr %self, align 8, !dbg !255, !tbaa !8
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !255
  %field10 = getelementptr inbounds nuw { i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !255
  store i64 %add, ptr %field10, align 8, !dbg !255
  ret i64 %payload, !dbg !254

match.next:                                       ; preds = %then
  %tag.val12 = call i64 @Option.None(), !dbg !254
  %match.cmp13 = icmp eq i64 %tag, %tag.val12, !dbg !254
  br i1 %match.cmp13, label %match.arm11, label %match.end, !dbg !254

match.arm11:                                      ; preds = %match.next
  br label %match.end, !dbg !254

then22:                                           ; preds = %merge
  %blk25 = load i64, ptr %blk, align 8, !dbg !254, !tbaa !8
  %s.ptr26 = inttoptr i64 %blk25 to ptr, !dbg !254
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !254
  %result28 = load i64, ptr %field27, align 8, !dbg !254
  %match.res29 = alloca i64, align 8, !dbg !254
  store i64 0, ptr %match.res29, align 8, !dbg !254
  %tag30 = and i64 %result28, 255, !dbg !254
  %tag.val33 = call i64 @Option.Some(), !dbg !254
  %match.cmp34 = icmp eq i64 %tag30, %tag.val33, !dbg !254
  br i1 %match.cmp34, label %match.arm32, label %match.next35, !dbg !254

else23:                                           ; preds = %merge
  br label %merge24, !dbg !256

merge24:                                          ; preds = %else23, %match.end31
  %ifval64 = phi i64 [ %match.val63, %match.end31 ], [ 0, %else23 ], !dbg !256
  %blk65 = load i64, ptr %blk, align 8, !dbg !257, !tbaa !8
  %shl = shl i64 %blk65, 8, !dbg !257
  %enum = or i64 %shl, 14, !dbg !257
  ret i64 %enum, !dbg !257

match.end31:                                      ; preds = %match.end46, %match.next35, %match.arm32
  %match.val63 = load i64, ptr %match.res29, align 8, !dbg !256
  br label %merge24, !dbg !256

match.arm32:                                      ; preds = %then22
  %payload36 = ashr i64 %result28, 8, !dbg !254
  br label %match.end31, !dbg !254

match.next35:                                     ; preds = %then22
  %tag.val38 = call i64 @Option.None(), !dbg !254
  %match.cmp39 = icmp eq i64 %tag30, %tag.val38, !dbg !254
  br i1 %match.cmp39, label %match.arm37, label %match.end31, !dbg !254

match.arm37:                                      ; preds = %match.next35
  %blk40 = load i64, ptr %blk, align 8, !dbg !258, !tbaa !8
  %s.ptr41 = inttoptr i64 %blk40 to ptr, !dbg !258
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !258
  %stmts43 = load i64, ptr %field42, align 8, !dbg !258
  %idx = call i64 @List.__index(i64 %stmts43, i64 0), !dbg !258
  %only = alloca i64, align 8, !dbg !258
  store i64 %idx, ptr %only, align 8, !dbg !258
    #dbg_declare(ptr %only, !253, !DIExpression(), !259)
  %match.res44 = alloca i64, align 8, !dbg !258
  store i64 0, ptr %match.res44, align 8, !dbg !258
  %tag45 = and i64 %idx, 255, !dbg !258
  %match.cmp48 = icmp eq i64 %tag45, 0, !dbg !258
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !258

match.end46:                                      ; preds = %match.arm61
  %match.val62 = load i64, ptr %match.res44, align 8, !dbg !256
  store i64 %match.val62, ptr %match.res29, align 8, !dbg !256
  br label %match.end31, !dbg !256

match.arm47:                                      ; preds = %match.arm37
  %payload50 = ashr i64 %idx, 8, !dbg !258
  %self51 = load i64, ptr %self, align 8, !dbg !260, !tbaa !8
  %s.ptr52 = inttoptr i64 %self51 to ptr, !dbg !260
  %field53 = getelementptr inbounds nuw { i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !260
  %changes_made54 = load i64, ptr %field53, align 8, !dbg !260
  %add55 = add i64 %changes_made54, 1, !dbg !260
  %self56 = load i64, ptr %self, align 8, !dbg !260, !tbaa !8
  %s.ptr57 = inttoptr i64 %self56 to ptr, !dbg !260
  %field58 = getelementptr inbounds nuw { i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !260
  store i64 %add55, ptr %field58, align 8, !dbg !260
  %s.ptr59 = inttoptr i64 %payload50 to ptr, !dbg !256
  %field60 = getelementptr inbounds nuw { i64 }, ptr %s.ptr59, i32 0, i32 0, !dbg !256
  %expr = load i64, ptr %field60, align 8, !dbg !256
  ret i64 %expr, !dbg !256

match.next49:                                     ; preds = %match.arm37
  br label %match.arm61, !dbg !256

match.arm61:                                      ; preds = %match.next49
  br label %match.end46, !dbg !256
}

define i64 @HirDesugar.desugar_match_expr(i64 %0, i64 %1) !dbg !261 {
entry:
  %self = alloca i64, align 8, !dbg !257
  store i64 %0, ptr %self, align 8, !dbg !257
  %m = alloca i64, align 8, !dbg !257
  store i64 %1, ptr %m, align 8, !dbg !257
  %self1 = load i64, ptr %self, align 8, !dbg !269, !tbaa !8
  %m2 = load i64, ptr %m, align 8, !dbg !269, !tbaa !8
  %s.ptr = inttoptr i64 %m2 to ptr, !dbg !269
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !269
  %subject = load i64, ptr %field, align 8, !dbg !269
  %call = call i64 @HirDesugar.desugar_expr(i64 %self1, i64 %subject), !dbg !269
  %subject3 = alloca i64, align 8, !dbg !269
  store i64 %call, ptr %subject3, align 8, !dbg !269
    #dbg_declare(ptr %subject3, !263, !DIExpression(), !270)
  %arms = alloca i64, align 8, !dbg !271
  %call4 = call i64 @List.new(), !dbg !271
  store i64 %call4, ptr %arms, align 8, !dbg !271, !tbaa !8
    #dbg_declare(ptr %arms, !264, !DIExpression(), !272)
  %m5 = load i64, ptr %m, align 8, !dbg !273, !tbaa !8
  %s.ptr6 = inttoptr i64 %m5 to ptr, !dbg !273
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !273
  %arms8 = load i64, ptr %field7, align 8, !dbg !273
  %len = call i64 @List.len(i64 %arms8), !dbg !273
  %__iter_i = alloca i64, align 8, !dbg !273
  %arm = alloca i64, align 8, !dbg !273
  store i64 0, ptr %__iter_i, align 8, !dbg !273
  br label %iter.cond, !dbg !273

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !273
  %cmp = icmp slt i64 %i, %len, !dbg !273
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !273

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !273
  %elem = call i64 @List.__index(i64 %arms8, i64 %i.cur), !dbg !273
  store i64 %elem, ptr %arm, align 8, !dbg !273
  %arm9 = load i64, ptr %arm, align 8, !dbg !274, !tbaa !8
  %call10 = call i64 @HirMatchArm.__field_get_body(i64 %arm9), !dbg !274
  %arm_body = alloca i64, align 8, !dbg !274
  store i64 %call10, ptr %arm_body, align 8, !dbg !274
    #dbg_declare(ptr %arm_body, !265, !DIExpression(), !275)
  %self11 = load i64, ptr %self, align 8, !dbg !276, !tbaa !8
  %call12 = call i64 @HirDesugar.desugar_expr(i64 %self11, i64 %call10), !dbg !276
  %body = alloca i64, align 8, !dbg !276
  store i64 %call12, ptr %body, align 8, !dbg !276
    #dbg_declare(ptr %body, !266, !DIExpression(), !277)
  %arm13 = load i64, ptr %arm, align 8, !dbg !278, !tbaa !8
  %call14 = call i64 @HirMatchArm.__field_get_pattern(i64 %arm13), !dbg !278
  %arm_pat = alloca i64, align 8, !dbg !278
  store i64 %call14, ptr %arm_pat, align 8, !dbg !278
    #dbg_declare(ptr %arm_pat, !267, !DIExpression(), !279)
  %arm15 = load i64, ptr %arm, align 8, !dbg !280, !tbaa !8
  %call16 = call i64 @HirMatchArm.__field_get_pos(i64 %arm15), !dbg !280
  %arm_pos = alloca i64, align 8, !dbg !280
  store i64 %call16, ptr %arm_pos, align 8, !dbg !280
    #dbg_declare(ptr %arm_pos, !268, !DIExpression(), !281)
  %arms17 = load i64, ptr %arms, align 8, !dbg !280, !tbaa !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !280
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !280
  store i64 %call14, ptr %field18, align 8, !dbg !280
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !280
  store i64 %call16, ptr %field19, align 8, !dbg !280
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !280
  store i64 %call12, ptr %field20, align 8, !dbg !280
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !280
  %call21 = call i64 @List.push(i64 %arms17, i64 %struct.i64), !dbg !280
  br label %iter.inc, !dbg !280

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !280
  %i.next = add i64 %i.inc, 1, !dbg !280
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !280
  br label %iter.cond, !dbg !280

iter.end:                                         ; preds = %iter.cond
  %struct22 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !282
  %m23 = load i64, ptr %m, align 8, !dbg !282, !tbaa !8
  %s.ptr24 = inttoptr i64 %m23 to ptr, !dbg !282
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !282
  %pos = load i64, ptr %field25, align 8, !dbg !282
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 0, !dbg !282
  store i64 %pos, ptr %field26, align 8, !dbg !282
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 1, !dbg !282
  store i64 %call, ptr %field27, align 8, !dbg !282
  %arms28 = load i64, ptr %arms, align 8, !dbg !282, !tbaa !8
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 2, !dbg !282
  store i64 %arms28, ptr %field29, align 8, !dbg !282
  %m30 = load i64, ptr %m, align 8, !dbg !282, !tbaa !8
  %s.ptr31 = inttoptr i64 %m30 to ptr, !dbg !282
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !282
  %typ = load i64, ptr %field32, align 8, !dbg !282
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 3, !dbg !282
  store i64 %typ, ptr %field33, align 8, !dbg !282
  %struct.i6434 = ptrtoint ptr %struct22 to i64, !dbg !282
  %shl = shl i64 %struct.i6434, 8, !dbg !282
  %enum = or i64 %shl, 13, !dbg !282
  ret i64 %enum, !dbg !282
}

define i64 @HirDesugar.desugar_closure(i64 %0, i64 %1) !dbg !283 {
entry:
  %self = alloca i64, align 8, !dbg !282
  store i64 %0, ptr %self, align 8, !dbg !282
  %c = alloca i64, align 8, !dbg !282
  store i64 %1, ptr %c, align 8, !dbg !282
  %self1 = load i64, ptr %self, align 8, !dbg !286, !tbaa !8
  %c2 = load i64, ptr %c, align 8, !dbg !286, !tbaa !8
  %s.ptr = inttoptr i64 %c2 to ptr, !dbg !286
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !286
  %body = load i64, ptr %field, align 8, !dbg !286
  %call = call i64 @HirDesugar.desugar_expr(i64 %self1, i64 %body), !dbg !286
  %body3 = alloca i64, align 8, !dbg !286
  store i64 %call, ptr %body3, align 8, !dbg !286
    #dbg_declare(ptr %body3, !285, !DIExpression(), !287)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !288
  %c4 = load i64, ptr %c, align 8, !dbg !288, !tbaa !8
  %s.ptr5 = inttoptr i64 %c4 to ptr, !dbg !288
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !288
  %pos = load i64, ptr %field6, align 8, !dbg !288
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !288
  store i64 %pos, ptr %field7, align 8, !dbg !288
  %c8 = load i64, ptr %c, align 8, !dbg !288, !tbaa !8
  %s.ptr9 = inttoptr i64 %c8 to ptr, !dbg !288
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !288
  %params = load i64, ptr %field10, align 8, !dbg !288
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !288
  store i64 %params, ptr %field11, align 8, !dbg !288
  %c12 = load i64, ptr %c, align 8, !dbg !288, !tbaa !8
  %s.ptr13 = inttoptr i64 %c12 to ptr, !dbg !288
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !288
  %ret_type = load i64, ptr %field14, align 8, !dbg !288
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !288
  store i64 %ret_type, ptr %field15, align 8, !dbg !288
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !288
  store i64 %call, ptr %field16, align 8, !dbg !288
  %c17 = load i64, ptr %c, align 8, !dbg !288, !tbaa !8
  %s.ptr18 = inttoptr i64 %c17 to ptr, !dbg !288
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !288
  %captures = load i64, ptr %field19, align 8, !dbg !288
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !288
  store i64 %captures, ptr %field20, align 8, !dbg !288
  %c21 = load i64, ptr %c, align 8, !dbg !288, !tbaa !8
  %s.ptr22 = inttoptr i64 %c21 to ptr, !dbg !288
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 5, !dbg !288
  %typ = load i64, ptr %field23, align 8, !dbg !288
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !288
  store i64 %typ, ptr %field24, align 8, !dbg !288
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !288
  %shl = shl i64 %struct.i64, 8, !dbg !288
  %enum = or i64 %shl, 15, !dbg !288
  ret i64 %enum, !dbg !288
}

define i64 @HirDesugar.desugar_struct_lit(i64 %0, i64 %1) !dbg !289 {
entry:
  %self = alloca i64, align 8, !dbg !288
  store i64 %0, ptr %self, align 8, !dbg !288
  %s = alloca i64, align 8, !dbg !288
  store i64 %1, ptr %s, align 8, !dbg !288
  %fields = alloca i64, align 8, !dbg !296
  %call = call i64 @List.new(), !dbg !296
  store i64 %call, ptr %fields, align 8, !dbg !296, !tbaa !8
    #dbg_declare(ptr %fields, !291, !DIExpression(), !297)
  %s1 = load i64, ptr %s, align 8, !dbg !298, !tbaa !8
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !298
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !298
  %fields2 = load i64, ptr %field, align 8, !dbg !298
  %len = call i64 @List.len(i64 %fields2), !dbg !298
  %__iter_i = alloca i64, align 8, !dbg !298
  %fi = alloca i64, align 8, !dbg !298
  store i64 0, ptr %__iter_i, align 8, !dbg !298
  br label %iter.cond, !dbg !298

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !298
  %cmp = icmp slt i64 %i, %len, !dbg !298
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !298

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !298
  %elem = call i64 @List.__index(i64 %fields2, i64 %i.cur), !dbg !298
  store i64 %elem, ptr %fi, align 8, !dbg !298
  %fi3 = load i64, ptr %fi, align 8, !dbg !299, !tbaa !8
  %call4 = call i64 @HirFieldInit.__field_get_value(i64 %fi3), !dbg !299
  %fi_val = alloca i64, align 8, !dbg !299
  store i64 %call4, ptr %fi_val, align 8, !dbg !299
    #dbg_declare(ptr %fi_val, !292, !DIExpression(), !300)
  %self5 = load i64, ptr %self, align 8, !dbg !301, !tbaa !8
  %call6 = call i64 @HirDesugar.desugar_expr(i64 %self5, i64 %call4), !dbg !301
  %val = alloca i64, align 8, !dbg !301
  store i64 %call6, ptr %val, align 8, !dbg !301
    #dbg_declare(ptr %val, !293, !DIExpression(), !302)
  %fi7 = load i64, ptr %fi, align 8, !dbg !303, !tbaa !8
  %call8 = call i64 @HirFieldInit.__field_get_name(i64 %fi7), !dbg !303
  %fi_name = alloca i64, align 8, !dbg !303
  store i64 %call8, ptr %fi_name, align 8, !dbg !303
    #dbg_declare(ptr %fi_name, !294, !DIExpression(), !304)
  %fi9 = load i64, ptr %fi, align 8, !dbg !305, !tbaa !8
  %call10 = call i64 @HirFieldInit.__field_get_pos(i64 %fi9), !dbg !305
  %fi_pos = alloca i64, align 8, !dbg !305
  store i64 %call10, ptr %fi_pos, align 8, !dbg !305
    #dbg_declare(ptr %fi_pos, !295, !DIExpression(), !306)
  %fields11 = load i64, ptr %fields, align 8, !dbg !305, !tbaa !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !305
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !305
  store i64 %call8, ptr %field12, align 8, !dbg !305
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !305
  store i64 %call10, ptr %field13, align 8, !dbg !305
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !305
  store i64 %call6, ptr %field14, align 8, !dbg !305
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !305
  %call15 = call i64 @List.push(i64 %fields11, i64 %struct.i64), !dbg !305
  br label %iter.inc, !dbg !305

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !305
  %i.next = add i64 %i.inc, 1, !dbg !305
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !305
  br label %iter.cond, !dbg !305

iter.end:                                         ; preds = %iter.cond
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !307
  %s17 = load i64, ptr %s, align 8, !dbg !307, !tbaa !8
  %s.ptr18 = inttoptr i64 %s17 to ptr, !dbg !307
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !307
  %name = load i64, ptr %field19, align 8, !dbg !307
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !307
  store i64 %name, ptr %field20, align 8, !dbg !307
  %s21 = load i64, ptr %s, align 8, !dbg !307, !tbaa !8
  %s.ptr22 = inttoptr i64 %s21 to ptr, !dbg !307
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !307
  %pos = load i64, ptr %field23, align 8, !dbg !307
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !307
  store i64 %pos, ptr %field24, align 8, !dbg !307
  %fields25 = load i64, ptr %fields, align 8, !dbg !307, !tbaa !8
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !307
  store i64 %fields25, ptr %field26, align 8, !dbg !307
  %s27 = load i64, ptr %s, align 8, !dbg !307, !tbaa !8
  %s.ptr28 = inttoptr i64 %s27 to ptr, !dbg !307
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !307
  %typ = load i64, ptr %field29, align 8, !dbg !307
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 3, !dbg !307
  store i64 %typ, ptr %field30, align 8, !dbg !307
  %struct.i6431 = ptrtoint ptr %struct16 to i64, !dbg !307
  %shl = shl i64 %struct.i6431, 8, !dbg !307
  %enum = or i64 %shl, 10, !dbg !307
  ret i64 %enum, !dbg !307
}

define i64 @HirDesugar.desugar_array_lit(i64 %0, i64 %1) !dbg !308 {
entry:
  %self = alloca i64, align 8, !dbg !307
  store i64 %0, ptr %self, align 8, !dbg !307
  %a = alloca i64, align 8, !dbg !307
  store i64 %1, ptr %a, align 8, !dbg !307
  %elems = alloca i64, align 8, !dbg !312
  %call = call i64 @List.new(), !dbg !312
  store i64 %call, ptr %elems, align 8, !dbg !312, !tbaa !8
    #dbg_declare(ptr %elems, !310, !DIExpression(), !313)
  %a1 = load i64, ptr %a, align 8, !dbg !314, !tbaa !8
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !314
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !314
  %elems2 = load i64, ptr %field, align 8, !dbg !314
  %call3 = call i64 @List.len(i64 %elems2), !dbg !314
  %i = alloca i64, align 8, !dbg !314
  store i64 0, ptr %i, align 8, !dbg !314
  br label %for.cond, !dbg !314

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !314
  %cmp = icmp slt i64 %i4, %call3, !dbg !314
  br i1 %cmp, label %for.body, label %for.end, !dbg !314

for.body:                                         ; preds = %for.cond
  %a5 = load i64, ptr %a, align 8, !dbg !315, !tbaa !8
  %s.ptr6 = inttoptr i64 %a5 to ptr, !dbg !315
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !315
  %elems8 = load i64, ptr %field7, align 8, !dbg !315
  %i9 = load i64, ptr %i, align 8, !dbg !315, !tbaa !8
  %idx = call i64 @List.__index(i64 %elems8, i64 %i9), !dbg !315
  %el = alloca i64, align 8, !dbg !315
  store i64 %idx, ptr %el, align 8, !dbg !315
    #dbg_declare(ptr %el, !311, !DIExpression(), !316)
  %elems10 = load i64, ptr %elems, align 8, !dbg !315, !tbaa !8
  %self11 = load i64, ptr %self, align 8, !dbg !315, !tbaa !8
  %call12 = call i64 @HirDesugar.desugar_expr(i64 %self11, i64 %idx), !dbg !315
  %call13 = call i64 @List.push(i64 %elems10, i64 %call12), !dbg !315
  br label %for.inc, !dbg !315

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !315
  %i.next = add i64 %i.cur, 1, !dbg !315
  store i64 %i.next, ptr %i, align 8, !dbg !315
  br label %for.cond, !dbg !315

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !317
  %a14 = load i64, ptr %a, align 8, !dbg !317, !tbaa !8
  %s.ptr15 = inttoptr i64 %a14 to ptr, !dbg !317
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !317
  %pos = load i64, ptr %field16, align 8, !dbg !317
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !317
  store i64 %pos, ptr %field17, align 8, !dbg !317
  %elems18 = load i64, ptr %elems, align 8, !dbg !317, !tbaa !8
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !317
  store i64 %elems18, ptr %field19, align 8, !dbg !317
  %a20 = load i64, ptr %a, align 8, !dbg !317, !tbaa !8
  %s.ptr21 = inttoptr i64 %a20 to ptr, !dbg !317
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !317
  %typ = load i64, ptr %field22, align 8, !dbg !317
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !317
  store i64 %typ, ptr %field23, align 8, !dbg !317
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !317
  %shl = shl i64 %struct.i64, 8, !dbg !317
  %enum = or i64 %shl, 11, !dbg !317
  ret i64 %enum, !dbg !317
}

define internal i64 @try_fold_int_binary(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !318 {
entry:
  %left = alloca i64, align 8, !dbg !317
  store i64 %0, ptr %left, align 8, !dbg !317
  %op = alloca i64, align 8, !dbg !317
  store i64 %1, ptr %op, align 8, !dbg !317
  %right = alloca i64, align 8, !dbg !317
  store i64 %2, ptr %right, align 8, !dbg !317
  %pos = alloca i64, align 8, !dbg !317
  store i64 %3, ptr %pos, align 8, !dbg !317
  %left1 = load i64, ptr %left, align 8, !dbg !317, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !317
  store i64 0, ptr %match.res, align 8, !dbg !317
  %tag = and i64 %left1, 255, !dbg !317
  %match.cmp = icmp eq i64 %tag, 1, !dbg !317
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !317

match.end:                                        ; preds = %match.end5
  %match.val18 = load i64, ptr %match.res, align 8, !dbg !319
  ret i64 %match.val18, !dbg !319

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %left1, 8, !dbg !317
  %right2 = load i64, ptr %right, align 8, !dbg !317, !tbaa !8
  %match.res3 = alloca i64, align 8, !dbg !317
  store i64 0, ptr %match.res3, align 8, !dbg !317
  %tag4 = and i64 %right2, 255, !dbg !317
  %match.cmp7 = icmp eq i64 %tag4, 1, !dbg !317
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !317

match.next:                                       ; preds = %entry
  br label %match.arm16, !dbg !320

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !320
  store i64 %match.val, ptr %match.res, align 8, !dbg !320
  br label %match.end, !dbg !320

match.arm6:                                       ; preds = %match.arm
  %payload9 = ashr i64 %right2, 8, !dbg !317
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !321
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !321
  %value = load i64, ptr %field, align 8, !dbg !321
  %op10 = load i64, ptr %op, align 8, !dbg !321, !tbaa !8
  %s.ptr11 = inttoptr i64 %payload9 to ptr, !dbg !321
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !321
  %value13 = load i64, ptr %field12, align 8, !dbg !321
  %pos14 = load i64, ptr %pos, align 8, !dbg !321, !tbaa !8
  %call = call i64 @fold_int_op(i64 %value, i64 %op10, i64 %value13, i64 %pos14), !dbg !321
  ret i64 %call, !dbg !321

match.next8:                                      ; preds = %match.arm
  br label %match.arm15, !dbg !321

match.arm15:                                      ; preds = %match.next8
  %etag = call i64 @Option.None(), !dbg !320
  ret i64 %etag, !dbg !320

match.arm16:                                      ; preds = %match.next
  %etag17 = call i64 @Option.None(), !dbg !319
  ret i64 %etag17, !dbg !319
}

define internal i64 @try_fold_bool_binary(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !322 {
entry:
  %left = alloca i64, align 8, !dbg !323
  store i64 %0, ptr %left, align 8, !dbg !323
  %op = alloca i64, align 8, !dbg !323
  store i64 %1, ptr %op, align 8, !dbg !323
  %right = alloca i64, align 8, !dbg !323
  store i64 %2, ptr %right, align 8, !dbg !323
  %pos = alloca i64, align 8, !dbg !323
  store i64 %3, ptr %pos, align 8, !dbg !323
  %left1 = load i64, ptr %left, align 8, !dbg !323, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !323
  store i64 0, ptr %match.res, align 8, !dbg !323
  %tag = and i64 %left1, 255, !dbg !323
  %match.cmp = icmp eq i64 %tag, 4, !dbg !323
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !323

match.end:                                        ; preds = %match.end5
  %match.val18 = load i64, ptr %match.res, align 8, !dbg !325
  ret i64 %match.val18, !dbg !325

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %left1, 8, !dbg !323
  %right2 = load i64, ptr %right, align 8, !dbg !323, !tbaa !8
  %match.res3 = alloca i64, align 8, !dbg !323
  store i64 0, ptr %match.res3, align 8, !dbg !323
  %tag4 = and i64 %right2, 255, !dbg !323
  %match.cmp7 = icmp eq i64 %tag4, 4, !dbg !323
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !323

match.next:                                       ; preds = %entry
  br label %match.arm16, !dbg !326

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !326
  store i64 %match.val, ptr %match.res, align 8, !dbg !326
  br label %match.end, !dbg !326

match.arm6:                                       ; preds = %match.arm
  %payload9 = ashr i64 %right2, 8, !dbg !323
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !327
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !327
  %value = load i64, ptr %field, align 8, !dbg !327
  %op10 = load i64, ptr %op, align 8, !dbg !327, !tbaa !8
  %s.ptr11 = inttoptr i64 %payload9 to ptr, !dbg !327
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !327
  %value13 = load i64, ptr %field12, align 8, !dbg !327
  %pos14 = load i64, ptr %pos, align 8, !dbg !327, !tbaa !8
  %call = call i64 @fold_bool_op(i64 %value, i64 %op10, i64 %value13, i64 %pos14), !dbg !327
  ret i64 %call, !dbg !327

match.next8:                                      ; preds = %match.arm
  br label %match.arm15, !dbg !327

match.arm15:                                      ; preds = %match.next8
  %etag = call i64 @Option.None(), !dbg !326
  ret i64 %etag, !dbg !326

match.arm16:                                      ; preds = %match.next
  %etag17 = call i64 @Option.None(), !dbg !325
  ret i64 %etag17, !dbg !325
}

define internal i64 @try_fold_string_binary(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !328 {
entry:
  %left = alloca i64, align 8, !dbg !329
  store i64 %0, ptr %left, align 8, !dbg !329
  %op = alloca i64, align 8, !dbg !329
  store i64 %1, ptr %op, align 8, !dbg !329
  %right = alloca i64, align 8, !dbg !329
  store i64 %2, ptr %right, align 8, !dbg !329
  %pos = alloca i64, align 8, !dbg !329
  store i64 %3, ptr %pos, align 8, !dbg !329
  %left1 = load i64, ptr %left, align 8, !dbg !329, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !329
  store i64 0, ptr %match.res, align 8, !dbg !329
  %tag = and i64 %left1, 255, !dbg !329
  %match.cmp = icmp eq i64 %tag, 3, !dbg !329
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !329

match.end:                                        ; preds = %match.end5
  %match.val18 = load i64, ptr %match.res, align 8, !dbg !331
  ret i64 %match.val18, !dbg !331

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %left1, 8, !dbg !329
  %right2 = load i64, ptr %right, align 8, !dbg !329, !tbaa !8
  %match.res3 = alloca i64, align 8, !dbg !329
  store i64 0, ptr %match.res3, align 8, !dbg !329
  %tag4 = and i64 %right2, 255, !dbg !329
  %match.cmp7 = icmp eq i64 %tag4, 3, !dbg !329
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !329

match.next:                                       ; preds = %entry
  br label %match.arm16, !dbg !332

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !332
  store i64 %match.val, ptr %match.res, align 8, !dbg !332
  br label %match.end, !dbg !332

match.arm6:                                       ; preds = %match.arm
  %payload9 = ashr i64 %right2, 8, !dbg !329
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !333
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !333
  %value = load i64, ptr %field, align 8, !dbg !333
  %op10 = load i64, ptr %op, align 8, !dbg !333, !tbaa !8
  %s.ptr11 = inttoptr i64 %payload9 to ptr, !dbg !333
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !333
  %value13 = load i64, ptr %field12, align 8, !dbg !333
  %pos14 = load i64, ptr %pos, align 8, !dbg !333, !tbaa !8
  %call = call i64 @fold_string_op(i64 %value, i64 %op10, i64 %value13, i64 %pos14), !dbg !333
  ret i64 %call, !dbg !333

match.next8:                                      ; preds = %match.arm
  br label %match.arm15, !dbg !333

match.arm15:                                      ; preds = %match.next8
  %etag = call i64 @Option.None(), !dbg !332
  ret i64 %etag, !dbg !332

match.arm16:                                      ; preds = %match.next
  %etag17 = call i64 @Option.None(), !dbg !331
  ret i64 %etag17, !dbg !331
}

define internal i64 @try_fold_unary(i64 %0, i64 %1, i64 %2) !dbg !334 {
entry:
  %op = alloca i64, align 8, !dbg !335
  store i64 %0, ptr %op, align 8, !dbg !335
  %operand = alloca i64, align 8, !dbg !335
  store i64 %1, ptr %operand, align 8, !dbg !335
  %pos = alloca i64, align 8, !dbg !335
  store i64 %2, ptr %pos, align 8, !dbg !335
  %op1 = load i64, ptr %op, align 8, !dbg !335, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !335
  store i64 0, ptr %match.res, align 8, !dbg !335
  %tag = and i64 %op1, 255, !dbg !335
  %match.cmp = icmp eq i64 %tag, 32, !dbg !335
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !335

match.end:                                        ; preds = %match.end18, %match.end5
  %match.val36 = load i64, ptr %match.res, align 8, !dbg !337
  ret i64 %match.val36, !dbg !337

match.arm:                                        ; preds = %entry
  %operand2 = load i64, ptr %operand, align 8, !dbg !335, !tbaa !8
  %match.res3 = alloca i64, align 8, !dbg !335
  store i64 0, ptr %match.res3, align 8, !dbg !335
  %tag4 = and i64 %operand2, 255, !dbg !335
  %match.cmp7 = icmp eq i64 %tag4, 4, !dbg !335
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !335

match.next:                                       ; preds = %entry
  %match.cmp13 = icmp eq i64 %tag, 74, !dbg !338
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !338

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !338
  store i64 %match.val, ptr %match.res, align 8, !dbg !338
  br label %match.end, !dbg !338

match.arm6:                                       ; preds = %match.arm
  %payload = ashr i64 %operand2, 8, !dbg !335
  %tag9 = call i64 @Option.Some(), !dbg !339
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !339
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !339
  %value = load i64, ptr %field, align 8, !dbg !339
  %not.cmp = icmp eq i64 %value, 0, !dbg !339
  %not = zext i1 %not.cmp to i64, !dbg !339
  %pos10 = load i64, ptr %pos, align 8, !dbg !339, !tbaa !8
  %call = call i64 @hir_bool_lit(i64 %not, i64 %pos10), !dbg !339
  %shl = shl i64 %call, 8, !dbg !339
  %enum = or i64 %shl, %tag9, !dbg !339
  ret i64 %enum, !dbg !339

match.next8:                                      ; preds = %match.arm
  br label %match.arm11, !dbg !339

match.arm11:                                      ; preds = %match.next8
  %etag = call i64 @Option.None(), !dbg !338
  ret i64 %etag, !dbg !338

match.arm12:                                      ; preds = %match.next
  %operand15 = load i64, ptr %operand, align 8, !dbg !338, !tbaa !8
  %match.res16 = alloca i64, align 8, !dbg !338
  store i64 0, ptr %match.res16, align 8, !dbg !338
  %tag17 = and i64 %operand15, 255, !dbg !338
  %match.cmp20 = icmp eq i64 %tag17, 1, !dbg !338
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !338

match.next14:                                     ; preds = %match.next
  br label %match.arm34, !dbg !340

match.end18:                                      ; No predecessors!
  %match.val33 = load i64, ptr %match.res16, align 8, !dbg !340
  store i64 %match.val33, ptr %match.res, align 8, !dbg !340
  br label %match.end, !dbg !340

match.arm19:                                      ; preds = %match.arm12
  %payload22 = ashr i64 %operand15, 8, !dbg !338
  %tag23 = call i64 @Option.Some(), !dbg !341
  %s.ptr24 = inttoptr i64 %payload22 to ptr, !dbg !341
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !341
  %value26 = load i64, ptr %field25, align 8, !dbg !341
  %sub = sub i64 0, %value26, !dbg !341
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !341, !tbaa !8
  %pos27 = load i64, ptr %pos, align 8, !dbg !341, !tbaa !8
  %call28 = call i64 @hir_int_lit(i64 %sub, i64 %TYPE_I64, i64 %pos27), !dbg !341
  %shl29 = shl i64 %call28, 8, !dbg !341
  %enum30 = or i64 %shl29, %tag23, !dbg !341
  ret i64 %enum30, !dbg !341

match.next21:                                     ; preds = %match.arm12
  br label %match.arm31, !dbg !341

match.arm31:                                      ; preds = %match.next21
  %etag32 = call i64 @Option.None(), !dbg !340
  ret i64 %etag32, !dbg !340

match.arm34:                                      ; preds = %match.next14
  %etag35 = call i64 @Option.None(), !dbg !337
  ret i64 %etag35, !dbg !337
}

declare i64 @hir_block_empty(i64)

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @is_return_stmt(i64 %0) !dbg !342 {
entry:
  %s = alloca i64, align 8, !dbg !343
  store i64 %0, ptr %s, align 8, !dbg !343
  %s1 = load i64, ptr %s, align 8, !dbg !343, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !343
  store i64 0, ptr %match.res, align 8, !dbg !343
  %tag = and i64 %s1, 255, !dbg !343
  %match.cmp = icmp eq i64 %tag, 4, !dbg !343
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !343

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !345
  ret i64 %match.val, !dbg !345

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !343
  ret i64 1, !dbg !346

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !346

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !345
}

declare i64 @hir_expr_type(i64)

define internal i64 @extract_type_name(i64 %0) !dbg !347 {
entry:
  %t = alloca i64, align 8, !dbg !337
  store i64 %0, ptr %t, align 8, !dbg !337
  %t1 = load i64, ptr %t, align 8, !dbg !337, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !337
  store i64 0, ptr %match.res, align 8, !dbg !337
  %tag = and i64 %t1, 255, !dbg !337
  %match.cmp = icmp eq i64 %tag, 0, !dbg !337
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !337

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !348
  ret i64 %match.val, !dbg !348

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !337
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !349
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !349
  %name = load i64, ptr %field, align 8, !dbg !349
  ret i64 %name, !dbg !349

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 5, !dbg !349
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !349

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %t1, 8, !dbg !349
  %call = call i64 @extract_struct_name(i64 %payload5), !dbg !350
  ret i64 %call, !dbg !350

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 6, !dbg !350
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !350

match.arm6:                                       ; preds = %match.next4
  %payload9 = ashr i64 %t1, 8, !dbg !350
  %call10 = call i64 @extract_enum_name(i64 %payload9), !dbg !351
  ret i64 %call10, !dbg !351

match.next8:                                      ; preds = %match.next4
  %match.cmp12 = icmp eq i64 %tag, 2, !dbg !351
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !351

match.arm11:                                      ; preds = %match.next8
  %payload14 = ashr i64 %t1, 8, !dbg !351
  %call15 = call i64 @extract_ref_inner_name(i64 %payload14), !dbg !352
  ret i64 %call15, !dbg !352

match.next13:                                     ; preds = %match.next8
  %match.cmp17 = icmp eq i64 %tag, 8, !dbg !352
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !352

match.arm16:                                      ; preds = %match.next13
  %payload19 = ashr i64 %t1, 8, !dbg !352
  %call20 = call i64 @extract_generic_inst_name(i64 %payload19), !dbg !353
  ret i64 %call20, !dbg !353

match.next18:                                     ; preds = %match.next13
  br label %match.arm21, !dbg !353

match.arm21:                                      ; preds = %match.next18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !348
}

declare i64 @str_eq(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @HirMatchArm.__field_get_body(i64)

declare i64 @HirMatchArm.__field_get_pattern(i64)

declare i64 @HirMatchArm.__field_get_pos(i64)

declare i64 @HirFieldInit.__field_get_value(i64)

declare i64 @HirFieldInit.__field_get_name(i64)

declare i64 @HirFieldInit.__field_get_pos(i64)

define internal i64 @fold_int_op(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !324 {
entry:
  %l = alloca i64, align 8, !dbg !319
  store i64 %0, ptr %l, align 8, !dbg !319
  %op = alloca i64, align 8, !dbg !319
  store i64 %1, ptr %op, align 8, !dbg !319
  %r = alloca i64, align 8, !dbg !319
  store i64 %2, ptr %r, align 8, !dbg !319
  %pos = alloca i64, align 8, !dbg !319
  store i64 %3, ptr %pos, align 8, !dbg !319
  %op1 = load i64, ptr %op, align 8, !dbg !319, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !319
  store i64 0, ptr %match.res, align 8, !dbg !319
  %tag = and i64 %op1, 255, !dbg !319
  %match.cmp = icmp eq i64 %tag, 73, !dbg !319
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !319

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !323
  ret i64 %match.val, !dbg !323

match.arm:                                        ; preds = %entry
  %tag2 = call i64 @Option.Some(), !dbg !354
  %l3 = load i64, ptr %l, align 8, !dbg !354, !tbaa !8
  %r4 = load i64, ptr %r, align 8, !dbg !354, !tbaa !8
  %add = add i64 %l3, %r4, !dbg !354
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !354, !tbaa !8
  %pos5 = load i64, ptr %pos, align 8, !dbg !354, !tbaa !8
  %call = call i64 @hir_int_lit(i64 %add, i64 %TYPE_I64, i64 %pos5), !dbg !354
  %shl = shl i64 %call, 8, !dbg !354
  %enum = or i64 %shl, %tag2, !dbg !354
  ret i64 %enum, !dbg !354

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 74, !dbg !354
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !354

match.arm6:                                       ; preds = %match.next
  %tag9 = call i64 @Option.Some(), !dbg !355
  %l10 = load i64, ptr %l, align 8, !dbg !355, !tbaa !8
  %r11 = load i64, ptr %r, align 8, !dbg !355, !tbaa !8
  %sub = sub i64 %l10, %r11, !dbg !355
  %TYPE_I6412 = load i64, ptr @TYPE_I64, align 8, !dbg !355, !tbaa !8
  %pos13 = load i64, ptr %pos, align 8, !dbg !355, !tbaa !8
  %call14 = call i64 @hir_int_lit(i64 %sub, i64 %TYPE_I6412, i64 %pos13), !dbg !355
  %shl15 = shl i64 %call14, 8, !dbg !355
  %enum16 = or i64 %shl15, %tag9, !dbg !355
  ret i64 %enum16, !dbg !355

match.next8:                                      ; preds = %match.next
  %match.cmp18 = icmp eq i64 %tag, 75, !dbg !355
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !355

match.arm17:                                      ; preds = %match.next8
  %tag20 = call i64 @Option.Some(), !dbg !356
  %l21 = load i64, ptr %l, align 8, !dbg !356, !tbaa !8
  %r22 = load i64, ptr %r, align 8, !dbg !356, !tbaa !8
  %mul = mul i64 %l21, %r22, !dbg !356
  %TYPE_I6423 = load i64, ptr @TYPE_I64, align 8, !dbg !356, !tbaa !8
  %pos24 = load i64, ptr %pos, align 8, !dbg !356, !tbaa !8
  %call25 = call i64 @hir_int_lit(i64 %mul, i64 %TYPE_I6423, i64 %pos24), !dbg !356
  %shl26 = shl i64 %call25, 8, !dbg !356
  %enum27 = or i64 %shl26, %tag20, !dbg !356
  ret i64 %enum27, !dbg !356

match.next19:                                     ; preds = %match.next8
  %match.cmp29 = icmp eq i64 %tag, 76, !dbg !356
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !356

match.arm28:                                      ; preds = %match.next19
  %r31 = load i64, ptr %r, align 8, !dbg !356, !tbaa !8
  %ne = icmp ne i64 %r31, 0, !dbg !356
  %ne.i64 = zext i1 %ne to i64, !dbg !356
  %cond = trunc i64 %ne.i64 to i1, !dbg !356
  br i1 %cond, label %then, label %else, !dbg !356

match.next30:                                     ; preds = %match.next19
  %match.cmp41 = icmp eq i64 %tag, 77, !dbg !357
  br i1 %match.cmp41, label %match.arm40, label %match.next42, !dbg !357

then:                                             ; preds = %match.arm28
  %tag32 = call i64 @Option.Some(), !dbg !358
  %l33 = load i64, ptr %l, align 8, !dbg !358, !tbaa !8
  %r34 = load i64, ptr %r, align 8, !dbg !358, !tbaa !8
  %div = sdiv i64 %l33, %r34, !dbg !358
  %TYPE_I6435 = load i64, ptr @TYPE_I64, align 8, !dbg !358, !tbaa !8
  %pos36 = load i64, ptr %pos, align 8, !dbg !358, !tbaa !8
  %call37 = call i64 @hir_int_lit(i64 %div, i64 %TYPE_I6435, i64 %pos36), !dbg !358
  %shl38 = shl i64 %call37, 8, !dbg !358
  %enum39 = or i64 %shl38, %tag32, !dbg !358
  ret i64 %enum39, !dbg !358

else:                                             ; preds = %match.arm28
  br label %merge, !dbg !358

merge:                                            ; preds = %else
  %etag = call i64 @Option.None(), !dbg !357
  ret i64 %etag, !dbg !357

match.arm40:                                      ; preds = %match.next30
  %r43 = load i64, ptr %r, align 8, !dbg !357, !tbaa !8
  %ne44 = icmp ne i64 %r43, 0, !dbg !357
  %ne.i6445 = zext i1 %ne44 to i64, !dbg !357
  %cond46 = trunc i64 %ne.i6445 to i1, !dbg !357
  br i1 %cond46, label %then47, label %else48, !dbg !357

match.next42:                                     ; preds = %match.next30
  br label %match.arm59, !dbg !359

then47:                                           ; preds = %match.arm40
  %tag50 = call i64 @Option.Some(), !dbg !360
  %l51 = load i64, ptr %l, align 8, !dbg !360, !tbaa !8
  %r52 = load i64, ptr %r, align 8, !dbg !360, !tbaa !8
  %rem = srem i64 %l51, %r52, !dbg !360
  %TYPE_I6453 = load i64, ptr @TYPE_I64, align 8, !dbg !360, !tbaa !8
  %pos54 = load i64, ptr %pos, align 8, !dbg !360, !tbaa !8
  %call55 = call i64 @hir_int_lit(i64 %rem, i64 %TYPE_I6453, i64 %pos54), !dbg !360
  %shl56 = shl i64 %call55, 8, !dbg !360
  %enum57 = or i64 %shl56, %tag50, !dbg !360
  ret i64 %enum57, !dbg !360

else48:                                           ; preds = %match.arm40
  br label %merge49, !dbg !360

merge49:                                          ; preds = %else48
  %etag58 = call i64 @Option.None(), !dbg !359
  ret i64 %etag58, !dbg !359

match.arm59:                                      ; preds = %match.next42
  %etag60 = call i64 @Option.None(), !dbg !323
  ret i64 %etag60, !dbg !323
}

declare i64 @hir_int_lit(i64, i64, i64)

define internal i64 @fold_bool_op(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !330 {
entry:
  %l = alloca i64, align 8, !dbg !325
  store i64 %0, ptr %l, align 8, !dbg !325
  %op = alloca i64, align 8, !dbg !325
  store i64 %1, ptr %op, align 8, !dbg !325
  %r = alloca i64, align 8, !dbg !325
  store i64 %2, ptr %r, align 8, !dbg !325
  %pos = alloca i64, align 8, !dbg !325
  store i64 %3, ptr %pos, align 8, !dbg !325
  %op1 = load i64, ptr %op, align 8, !dbg !325, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !325
  store i64 0, ptr %match.res, align 8, !dbg !325
  %tag = and i64 %op1, 255, !dbg !325
  %match.cmp = icmp eq i64 %tag, 30, !dbg !325
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !325

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !329
  ret i64 %match.val, !dbg !329

match.arm:                                        ; preds = %entry
  %tag2 = call i64 @Option.Some(), !dbg !361
  %l3 = load i64, ptr %l, align 8, !dbg !361, !tbaa !8
  %and.l = trunc i64 %l3 to i1, !dbg !361
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !361

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 31, !dbg !361
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !361

and.rhs:                                          ; preds = %match.arm
  %r4 = load i64, ptr %r, align 8, !dbg !361, !tbaa !8
  %and.r = trunc i64 %r4 to i1, !dbg !361
  br label %and.merge, !dbg !361

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %r4, %and.rhs ], !dbg !361
  %pos5 = load i64, ptr %pos, align 8, !dbg !361, !tbaa !8
  %call = call i64 @hir_bool_lit(i64 %and, i64 %pos5), !dbg !361
  %shl = shl i64 %call, 8, !dbg !361
  %enum = or i64 %shl, %tag2, !dbg !361
  ret i64 %enum, !dbg !361

match.arm6:                                       ; preds = %match.next
  %tag9 = call i64 @Option.Some(), !dbg !362
  %l10 = load i64, ptr %l, align 8, !dbg !362, !tbaa !8
  %or.l = trunc i64 %l10 to i1, !dbg !362
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !362

match.next8:                                      ; preds = %match.next
  br label %match.arm16, !dbg !362

or.rhs:                                           ; preds = %match.arm6
  %r11 = load i64, ptr %r, align 8, !dbg !362, !tbaa !8
  br label %or.merge, !dbg !362

or.merge:                                         ; preds = %or.rhs, %match.arm6
  %or = phi i64 [ 1, %match.arm6 ], [ %r11, %or.rhs ], !dbg !362
  %pos12 = load i64, ptr %pos, align 8, !dbg !362, !tbaa !8
  %call13 = call i64 @hir_bool_lit(i64 %or, i64 %pos12), !dbg !362
  %shl14 = shl i64 %call13, 8, !dbg !362
  %enum15 = or i64 %shl14, %tag9, !dbg !362
  ret i64 %enum15, !dbg !362

match.arm16:                                      ; preds = %match.next8
  %etag = call i64 @Option.None(), !dbg !329
  ret i64 %etag, !dbg !329
}

declare i64 @hir_bool_lit(i64, i64)

define internal i64 @fold_string_op(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !336 {
entry:
  %l = alloca i64, align 8, !dbg !331
  store i64 %0, ptr %l, align 8, !dbg !331
  %op = alloca i64, align 8, !dbg !331
  store i64 %1, ptr %op, align 8, !dbg !331
  %r = alloca i64, align 8, !dbg !331
  store i64 %2, ptr %r, align 8, !dbg !331
  %pos = alloca i64, align 8, !dbg !331
  store i64 %3, ptr %pos, align 8, !dbg !331
  %op1 = load i64, ptr %op, align 8, !dbg !331, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !331
  store i64 0, ptr %match.res, align 8, !dbg !331
  %tag = and i64 %op1, 255, !dbg !331
  %match.cmp = icmp eq i64 %tag, 73, !dbg !331
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !331

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !335
  ret i64 %match.val, !dbg !335

match.arm:                                        ; preds = %entry
  %tag2 = call i64 @Option.Some(), !dbg !363
  %l3 = load i64, ptr %l, align 8, !dbg !363, !tbaa !8
  %r4 = load i64, ptr %r, align 8, !dbg !363, !tbaa !8
  %concat = call i64 @__vela_string_concat(i64 %l3, i64 %r4), !dbg !363
  %pos5 = load i64, ptr %pos, align 8, !dbg !363, !tbaa !8
  %call = call i64 @hir_string_lit(i64 %concat, i64 %pos5), !dbg !363
  %shl = shl i64 %call, 8, !dbg !363
  %enum = or i64 %shl, %tag2, !dbg !363
  ret i64 %enum, !dbg !363

match.next:                                       ; preds = %entry
  br label %match.arm6, !dbg !363

match.arm6:                                       ; preds = %match.next
  %etag = call i64 @Option.None(), !dbg !335
  ret i64 %etag, !dbg !335
}

declare i64 @hir_string_lit(i64, i64)

define internal i64 @extract_struct_name(i64 %0) !dbg !364 {
entry:
  %s = alloca i64, align 8, !dbg !365
  store i64 %0, ptr %s, align 8, !dbg !365
  %s1 = load i64, ptr %s, align 8, !dbg !367, !tbaa !8
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !367
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !367
  %name = load i64, ptr %field, align 8, !dbg !367
  ret i64 %name, !dbg !367
}

define internal i64 @extract_enum_name(i64 %0) !dbg !368 {
entry:
  %en = alloca i64, align 8, !dbg !367
  store i64 %0, ptr %en, align 8, !dbg !367
  %en1 = load i64, ptr %en, align 8, !dbg !369, !tbaa !8
  %s.ptr = inttoptr i64 %en1 to ptr, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !369
  %name = load i64, ptr %field, align 8, !dbg !369
  ret i64 %name, !dbg !369
}

define internal i64 @extract_ref_inner_name(i64 %0) !dbg !366 {
entry:
  %r = alloca i64, align 8, !dbg !348
  store i64 %0, ptr %r, align 8, !dbg !348
  %r1 = load i64, ptr %r, align 8, !dbg !365, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !365
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !365
  %elem = load i64, ptr %field, align 8, !dbg !365
  %call = call i64 @extract_type_name(i64 %elem), !dbg !365
  ret i64 %call, !dbg !365
}

define internal i64 @extract_generic_inst_name(i64 %0) !dbg !344 {
entry:
  %g = alloca i64, align 8, !dbg !369
  store i64 %0, ptr %g, align 8, !dbg !369
  %g1 = load i64, ptr %g, align 8, !dbg !343, !tbaa !8
  %s.ptr = inttoptr i64 %g1 to ptr, !dbg !343
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !343
  %name = load i64, ptr %field, align 8, !dbg !343
  ret i64 %name, !dbg !343
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/desugar.vl", directory: ".")
!2 = distinct !DISubprogram(name: "HirDesugar.new", linkageName: "HirDesugar.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 37, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "HirDesugar.changes", linkageName: "HirDesugar.changes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 41, column: 9, scope: !6)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = distinct !DISubprogram(name: "HirDesugar.run", linkageName: "HirDesugar.run", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14, !16}
!14 = !DILocalVariable(name: "decls", scope: !12, file: !1, line: 49, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "d", scope: !12, file: !1, line: 51, type: !15)
!17 = !DILocation(line: 49, column: 9, scope: !12)
!18 = !DILocation(line: 49, scope: !12)
!19 = !DILocation(line: 50, column: 9, scope: !12)
!20 = !DILocation(line: 51, column: 13, scope: !12)
!21 = !DILocation(line: 51, scope: !12)
!22 = !DILocation(line: 54, column: 9, scope: !12)
!23 = distinct !DISubprogram(name: "HirDesugar.desugar_decl", linkageName: "HirDesugar.desugar_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 76, column: 17, scope: !23)
!25 = !DILocation(line: 64, column: 17, scope: !23)
!26 = !DILocation(line: 67, column: 17, scope: !23)
!27 = !DILocation(line: 70, column: 17, scope: !23)
!28 = !DILocation(line: 73, column: 17, scope: !23)
!29 = distinct !DISubprogram(name: "HirDesugar.desugar_fn", linkageName: "HirDesugar.desugar_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "body", scope: !29, file: !1, line: 82, type: !15)
!32 = !DILocation(line: 82, column: 9, scope: !29)
!33 = !DILocation(line: 82, scope: !29)
!34 = !DILocation(line: 83, column: 9, scope: !29)
!35 = distinct !DISubprogram(name: "HirDesugar.desugar_struct_decl", linkageName: "HirDesugar.desugar_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38}
!37 = !DILocalVariable(name: "methods", scope: !35, file: !1, line: 91, type: !15)
!38 = !DILocalVariable(name: "m", scope: !35, file: !1, line: 93, type: !15)
!39 = !DILocation(line: 91, column: 9, scope: !35)
!40 = !DILocation(line: 91, scope: !35)
!41 = !DILocation(line: 92, column: 9, scope: !35)
!42 = !DILocation(line: 93, column: 13, scope: !35)
!43 = !DILocation(line: 93, scope: !35)
!44 = !DILocation(line: 96, column: 9, scope: !35)
!45 = distinct !DISubprogram(name: "HirDesugar.desugar_impl_decl", linkageName: "HirDesugar.desugar_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48}
!47 = !DILocalVariable(name: "methods", scope: !45, file: !1, line: 103, type: !15)
!48 = !DILocalVariable(name: "m", scope: !45, file: !1, line: 105, type: !15)
!49 = !DILocation(line: 103, column: 9, scope: !45)
!50 = !DILocation(line: 103, scope: !45)
!51 = !DILocation(line: 104, column: 9, scope: !45)
!52 = !DILocation(line: 105, column: 13, scope: !45)
!53 = !DILocation(line: 105, scope: !45)
!54 = !DILocation(line: 108, column: 9, scope: !45)
!55 = distinct !DISubprogram(name: "HirDesugar.desugar_trait_decl", linkageName: "HirDesugar.desugar_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58}
!57 = !DILocalVariable(name: "methods", scope: !55, file: !1, line: 115, type: !15)
!58 = !DILocalVariable(name: "m", scope: !55, file: !1, line: 117, type: !15)
!59 = !DILocation(line: 115, column: 9, scope: !55)
!60 = !DILocation(line: 115, scope: !55)
!61 = !DILocation(line: 116, column: 9, scope: !55)
!62 = !DILocation(line: 117, column: 13, scope: !55)
!63 = !DILocation(line: 117, scope: !55)
!64 = !DILocation(line: 120, column: 9, scope: !55)
!65 = distinct !DISubprogram(name: "HirDesugar.desugar_enum_decl", linkageName: "HirDesugar.desugar_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 127, column: 9, scope: !65)
!67 = distinct !DISubprogram(name: "HirDesugar.desugar_block", linkageName: "HirDesugar.desugar_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71, !72}
!69 = !DILocalVariable(name: "stmts", scope: !67, file: !1, line: 139, type: !15)
!70 = !DILocalVariable(name: "s", scope: !67, file: !1, line: 141, type: !15)
!71 = !DILocalVariable(name: "cleaned", scope: !67, file: !1, line: 144, type: !15)
!72 = !DILocalVariable(name: "result", scope: !67, file: !1, line: 146, type: !15)
!73 = !DILocation(line: 139, column: 9, scope: !67)
!74 = !DILocation(line: 139, scope: !67)
!75 = !DILocation(line: 140, column: 9, scope: !67)
!76 = !DILocation(line: 141, column: 13, scope: !67)
!77 = !DILocation(line: 141, scope: !67)
!78 = !DILocation(line: 144, column: 9, scope: !67)
!79 = !{!80, !80, i64 0}
!80 = !{!"vela_ptr", !10, i64 0}
!81 = !DILocation(line: 144, scope: !67)
!82 = !DILocation(line: 146, column: 9, scope: !67)
!83 = !DILocation(line: 146, scope: !67)
!84 = !DILocation(line: 149, column: 24, scope: !67)
!85 = !DILocation(line: 154, column: 9, scope: !67)
!86 = distinct !DISubprogram(name: "HirDesugar.desugar_stmt", linkageName: "HirDesugar.desugar_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 217, column: 17, scope: !86)
!88 = !DILocation(line: 166, column: 17, scope: !86)
!89 = !DILocation(line: 171, column: 17, scope: !86)
!90 = !DILocation(line: 174, column: 17, scope: !86)
!91 = !DILocation(line: 177, column: 17, scope: !86)
!92 = !DILocation(line: 184, column: 17, scope: !86)
!93 = !DILocation(line: 187, column: 17, scope: !86)
!94 = !DILocation(line: 190, column: 17, scope: !86)
!95 = !DILocation(line: 195, column: 17, scope: !86)
!96 = !DILocation(line: 200, column: 17, scope: !86)
!97 = !DILocation(line: 203, column: 17, scope: !86)
!98 = !DILocation(line: 208, column: 17, scope: !86)
!99 = !DILocation(line: 211, column: 17, scope: !86)
!100 = !DILocation(line: 214, column: 17, scope: !86)
!101 = distinct !DISubprogram(name: "HirDesugar.remove_unreachable", linkageName: "HirDesugar.remove_unreachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105}
!103 = !DILocalVariable(name: "result", scope: !101, file: !1, line: 419, type: !15)
!104 = !DILocalVariable(name: "found_return", scope: !101, file: !1, line: 420, type: !15)
!105 = !DILocalVariable(name: "s", scope: !101, file: !1, line: 426, type: !15)
!106 = !DILocation(line: 408, column: 9, scope: !107)
!107 = distinct !DISubprogram(name: "HirDesugar.eliminate_dead_branches", linkageName: "HirDesugar.eliminate_dead_branches", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110, !111}
!109 = !DILocalVariable(name: "cond", scope: !107, file: !1, line: 377, type: !15)
!110 = !DILocalVariable(name: "then_blk", scope: !107, file: !1, line: 378, type: !15)
!111 = !DILocalVariable(name: "else_br", scope: !107, file: !1, line: 380, type: !15)
!112 = !DILocation(line: 419, column: 9, scope: !101)
!113 = !DILocation(line: 419, scope: !101)
!114 = !DILocation(line: 420, column: 9, scope: !101)
!115 = !DILocation(line: 420, scope: !101)
!116 = !DILocation(line: 422, column: 9, scope: !101)
!117 = !DILocation(line: 429, column: 34, scope: !101)
!118 = !DILocation(line: 433, column: 9, scope: !101)
!119 = !DILocation(line: 424, column: 35, scope: !101)
!120 = !DILocation(line: 426, column: 17, scope: !101)
!121 = !DILocation(line: 426, scope: !101)
!122 = distinct !DISubprogram(name: "HirDesugar.desugar_expr", linkageName: "HirDesugar.desugar_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124}
!124 = !DILocalVariable(name: "blk", scope: !122, file: !1, line: 277, type: !15)
!125 = !DILocation(line: 261, column: 9, scope: !126)
!126 = distinct !DISubprogram(name: "HirDesugar.desugar_loop", linkageName: "HirDesugar.desugar_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128}
!128 = !DILocalVariable(name: "cond", scope: !126, file: !1, line: 254, type: !15)
!129 = !DILocation(line: 304, column: 37, scope: !122)
!130 = !DILocation(line: 272, column: 36, scope: !122)
!131 = !DILocation(line: 273, column: 35, scope: !122)
!132 = !DILocation(line: 274, column: 32, scope: !122)
!133 = !DILocation(line: 275, column: 34, scope: !122)
!134 = !DILocation(line: 277, column: 17, scope: !122)
!135 = !DILocation(line: 277, scope: !122)
!136 = !DILocation(line: 278, column: 17, scope: !122)
!137 = !DILocation(line: 280, column: 35, scope: !122)
!138 = !DILocation(line: 281, column: 37, scope: !122)
!139 = !DILocation(line: 283, column: 17, scope: !122)
!140 = !DILocation(line: 290, column: 17, scope: !122)
!141 = !DILocation(line: 297, column: 39, scope: !122)
!142 = !DILocation(line: 298, column: 38, scope: !122)
!143 = !DILocation(line: 300, column: 35, scope: !122)
!144 = !DILocation(line: 301, column: 36, scope: !122)
!145 = !DILocation(line: 302, column: 38, scope: !122)
!146 = !DILocation(line: 303, column: 39, scope: !122)
!147 = distinct !DISubprogram(name: "HirDesugar.desugar_var_decl", linkageName: "HirDesugar.desugar_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "init", scope: !147, file: !1, line: 223, type: !15)
!150 = !DILocation(line: 223, column: 9, scope: !147)
!151 = !DILocation(line: 223, scope: !147)
!152 = !DILocation(line: 226, column: 22, scope: !147)
!153 = !DILocation(line: 230, column: 9, scope: !147)
!154 = distinct !DISubprogram(name: "HirDesugar.desugar_const_decl", linkageName: "HirDesugar.desugar_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = !DILocation(line: 236, column: 9, scope: !154)
!156 = distinct !DISubprogram(name: "HirDesugar.desugar_return", linkageName: "HirDesugar.desugar_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158}
!158 = !DILocalVariable(name: "value", scope: !156, file: !1, line: 243, type: !15)
!159 = !DILocation(line: 243, column: 9, scope: !156)
!160 = !DILocation(line: 243, scope: !156)
!161 = !DILocation(line: 246, column: 23, scope: !156)
!162 = !DILocation(line: 250, column: 9, scope: !156)
!163 = !DILocation(line: 254, column: 9, scope: !126)
!164 = !DILocation(line: 254, scope: !126)
!165 = !DILocation(line: 257, column: 22, scope: !126)
!166 = distinct !DISubprogram(name: "HirDesugar.fold_binary", linkageName: "HirDesugar.fold_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168, !169, !170, !171, !172}
!168 = !DILocalVariable(name: "left", scope: !166, file: !1, line: 313, type: !15)
!169 = !DILocalVariable(name: "right", scope: !166, file: !1, line: 314, type: !15)
!170 = !DILocalVariable(name: "int_result", scope: !166, file: !1, line: 317, type: !15)
!171 = !DILocalVariable(name: "bool_result", scope: !166, file: !1, line: 327, type: !15)
!172 = !DILocalVariable(name: "str_result", scope: !166, file: !1, line: 337, type: !15)
!173 = !DILocation(line: 313, column: 9, scope: !166)
!174 = !DILocation(line: 313, scope: !166)
!175 = !DILocation(line: 314, column: 9, scope: !166)
!176 = !DILocation(line: 314, scope: !166)
!177 = !DILocation(line: 317, column: 9, scope: !166)
!178 = !DILocation(line: 317, scope: !166)
!179 = !DILocation(line: 321, column: 17, scope: !166)
!180 = !DILocation(line: 327, column: 9, scope: !166)
!181 = !DILocation(line: 327, scope: !166)
!182 = !DILocation(line: 320, column: 35, scope: !166)
!183 = !DILocation(line: 331, column: 17, scope: !166)
!184 = !DILocation(line: 337, column: 9, scope: !166)
!185 = !DILocation(line: 337, scope: !166)
!186 = !DILocation(line: 330, column: 35, scope: !166)
!187 = !DILocation(line: 341, column: 17, scope: !166)
!188 = !DILocation(line: 346, column: 9, scope: !166)
!189 = !DILocation(line: 340, column: 35, scope: !166)
!190 = distinct !DISubprogram(name: "HirDesugar.fold_unary", linkageName: "HirDesugar.fold_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192, !193}
!192 = !DILocalVariable(name: "operand", scope: !190, file: !1, line: 356, type: !15)
!193 = !DILocalVariable(name: "result", scope: !190, file: !1, line: 358, type: !15)
!194 = !DILocation(line: 356, column: 9, scope: !190)
!195 = !DILocation(line: 356, scope: !190)
!196 = !DILocation(line: 358, column: 9, scope: !190)
!197 = !DILocation(line: 358, scope: !190)
!198 = !DILocation(line: 362, column: 17, scope: !190)
!199 = !DILocation(line: 367, column: 9, scope: !190)
!200 = !DILocation(line: 361, column: 35, scope: !190)
!201 = !DILocation(line: 377, column: 9, scope: !107)
!202 = !DILocation(line: 377, scope: !107)
!203 = !DILocation(line: 378, column: 9, scope: !107)
!204 = !DILocation(line: 378, scope: !107)
!205 = !DILocation(line: 380, column: 9, scope: !107)
!206 = !DILocation(line: 380, scope: !107)
!207 = !DILocation(line: 383, column: 25, scope: !107)
!208 = !DILocation(line: 401, column: 25, scope: !107)
!209 = !DILocation(line: 393, column: 39, scope: !107)
!210 = !DILocation(line: 394, column: 21, scope: !107)
!211 = !DILocation(line: 397, column: 35, scope: !107)
!212 = !DILocation(line: 399, column: 42, scope: !107)
!213 = distinct !DISubprogram(name: "HirDesugar.desugar_call", linkageName: "HirDesugar.desugar_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216, !217, !218, !219, !220, !221, !222, !223, !224}
!215 = !DILocalVariable(name: "args", scope: !213, file: !1, line: 442, type: !15)
!216 = !DILocalVariable(name: "a", scope: !213, file: !1, line: 444, type: !15)
!217 = !DILocalVariable(name: "obj", scope: !213, file: !1, line: 451, type: !15)
!218 = !DILocalVariable(name: "obj_type", scope: !213, file: !1, line: 452, type: !15)
!219 = !DILocalVariable(name: "type_name", scope: !213, file: !1, line: 453, type: !15)
!220 = !DILocalVariable(name: "qualified", scope: !213, file: !1, line: 458, type: !15)
!221 = !DILocalVariable(name: "func_ident", scope: !213, file: !1, line: 459, type: !15)
!222 = !DILocalVariable(name: "new_args", scope: !213, file: !1, line: 462, type: !15)
!223 = !DILocalVariable(name: "new_fa", scope: !213, file: !1, line: 474, type: !15)
!224 = !DILocalVariable(name: "func", scope: !213, file: !1, line: 483, type: !15)
!225 = !DILocation(line: 442, column: 9, scope: !213)
!226 = !DILocation(line: 442, scope: !213)
!227 = !DILocation(line: 443, column: 9, scope: !213)
!228 = !DILocation(line: 444, column: 13, scope: !213)
!229 = !DILocation(line: 444, scope: !213)
!230 = !DILocation(line: 484, column: 17, scope: !213)
!231 = !DILocation(line: 451, column: 17, scope: !213)
!232 = !DILocation(line: 451, scope: !213)
!233 = !DILocation(line: 452, column: 17, scope: !213)
!234 = !DILocation(line: 452, scope: !213)
!235 = !DILocation(line: 453, column: 17, scope: !213)
!236 = !DILocation(line: 453, scope: !213)
!237 = !DILocation(line: 478, column: 17, scope: !213)
!238 = !DILocation(line: 457, column: 39, scope: !213)
!239 = !DILocation(line: 458, column: 21, scope: !213)
!240 = !DILocation(line: 458, scope: !213)
!241 = !DILocation(line: 459, column: 21, scope: !213)
!242 = !DILocation(line: 459, scope: !213)
!243 = !DILocation(line: 462, column: 21, scope: !213)
!244 = !DILocation(line: 462, scope: !213)
!245 = !DILocation(line: 464, column: 21, scope: !213)
!246 = !DILocation(line: 467, column: 21, scope: !213)
!247 = !DILocation(line: 474, column: 17, scope: !213)
!248 = !DILocation(line: 474, scope: !213)
!249 = !DILocation(line: 483, column: 17, scope: !213)
!250 = !DILocation(line: 483, scope: !213)
!251 = distinct !DISubprogram(name: "HirDesugar.simplify_block", linkageName: "HirDesugar.simplify_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !252)
!252 = !{!253}
!253 = !DILocalVariable(name: "only", scope: !251, file: !1, line: 511, type: !15)
!254 = !DILocation(line: 501, column: 21, scope: !251)
!255 = !DILocation(line: 500, column: 39, scope: !251)
!256 = !DILocation(line: 515, column: 29, scope: !251)
!257 = !DILocation(line: 522, column: 9, scope: !251)
!258 = !DILocation(line: 511, column: 21, scope: !251)
!259 = !DILocation(line: 511, scope: !251)
!260 = !DILocation(line: 514, column: 47, scope: !251)
!261 = distinct !DISubprogram(name: "HirDesugar.desugar_match_expr", linkageName: "HirDesugar.desugar_match_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !262)
!262 = !{!263, !264, !265, !266, !267, !268}
!263 = !DILocalVariable(name: "subject", scope: !261, file: !1, line: 530, type: !15)
!264 = !DILocalVariable(name: "arms", scope: !261, file: !1, line: 531, type: !15)
!265 = !DILocalVariable(name: "arm_body", scope: !261, file: !1, line: 533, type: !15)
!266 = !DILocalVariable(name: "body", scope: !261, file: !1, line: 534, type: !15)
!267 = !DILocalVariable(name: "arm_pat", scope: !261, file: !1, line: 535, type: !15)
!268 = !DILocalVariable(name: "arm_pos", scope: !261, file: !1, line: 536, type: !15)
!269 = !DILocation(line: 530, column: 9, scope: !261)
!270 = !DILocation(line: 530, scope: !261)
!271 = !DILocation(line: 531, column: 9, scope: !261)
!272 = !DILocation(line: 531, scope: !261)
!273 = !DILocation(line: 532, column: 9, scope: !261)
!274 = !DILocation(line: 533, column: 13, scope: !261)
!275 = !DILocation(line: 533, scope: !261)
!276 = !DILocation(line: 534, column: 13, scope: !261)
!277 = !DILocation(line: 534, scope: !261)
!278 = !DILocation(line: 535, column: 13, scope: !261)
!279 = !DILocation(line: 535, scope: !261)
!280 = !DILocation(line: 536, column: 13, scope: !261)
!281 = !DILocation(line: 536, scope: !261)
!282 = !DILocation(line: 539, column: 9, scope: !261)
!283 = distinct !DISubprogram(name: "HirDesugar.desugar_closure", linkageName: "HirDesugar.desugar_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !284)
!284 = !{!285}
!285 = !DILocalVariable(name: "body", scope: !283, file: !1, line: 545, type: !15)
!286 = !DILocation(line: 545, column: 9, scope: !283)
!287 = !DILocation(line: 545, scope: !283)
!288 = !DILocation(line: 546, column: 9, scope: !283)
!289 = distinct !DISubprogram(name: "HirDesugar.desugar_struct_lit", linkageName: "HirDesugar.desugar_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !290)
!290 = !{!291, !292, !293, !294, !295}
!291 = !DILocalVariable(name: "fields", scope: !289, file: !1, line: 553, type: !15)
!292 = !DILocalVariable(name: "fi_val", scope: !289, file: !1, line: 555, type: !15)
!293 = !DILocalVariable(name: "val", scope: !289, file: !1, line: 556, type: !15)
!294 = !DILocalVariable(name: "fi_name", scope: !289, file: !1, line: 557, type: !15)
!295 = !DILocalVariable(name: "fi_pos", scope: !289, file: !1, line: 558, type: !15)
!296 = !DILocation(line: 553, column: 9, scope: !289)
!297 = !DILocation(line: 553, scope: !289)
!298 = !DILocation(line: 554, column: 9, scope: !289)
!299 = !DILocation(line: 555, column: 13, scope: !289)
!300 = !DILocation(line: 555, scope: !289)
!301 = !DILocation(line: 556, column: 13, scope: !289)
!302 = !DILocation(line: 556, scope: !289)
!303 = !DILocation(line: 557, column: 13, scope: !289)
!304 = !DILocation(line: 557, scope: !289)
!305 = !DILocation(line: 558, column: 13, scope: !289)
!306 = !DILocation(line: 558, scope: !289)
!307 = !DILocation(line: 561, column: 9, scope: !289)
!308 = distinct !DISubprogram(name: "HirDesugar.desugar_array_lit", linkageName: "HirDesugar.desugar_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !309)
!309 = !{!310, !311}
!310 = !DILocalVariable(name: "elems", scope: !308, file: !1, line: 567, type: !15)
!311 = !DILocalVariable(name: "el", scope: !308, file: !1, line: 569, type: !15)
!312 = !DILocation(line: 567, column: 9, scope: !308)
!313 = !DILocation(line: 567, scope: !308)
!314 = !DILocation(line: 568, column: 9, scope: !308)
!315 = !DILocation(line: 569, column: 13, scope: !308)
!316 = !DILocation(line: 569, scope: !308)
!317 = !DILocation(line: 572, column: 9, scope: !308)
!318 = distinct !DISubprogram(name: "try_fold_int_binary", linkageName: "try_fold_int_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!319 = !DILocation(line: 593, column: 16, scope: !318)
!320 = !DILocation(line: 590, column: 24, scope: !318)
!321 = !DILocation(line: 588, column: 21, scope: !318)
!322 = distinct !DISubprogram(name: "try_fold_bool_binary", linkageName: "try_fold_bool_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!323 = !DILocation(line: 620, column: 16, scope: !324)
!324 = distinct !DISubprogram(name: "fold_int_op", linkageName: "fold_int_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!325 = !DILocation(line: 634, column: 16, scope: !322)
!326 = !DILocation(line: 631, column: 24, scope: !322)
!327 = !DILocation(line: 629, column: 21, scope: !322)
!328 = distinct !DISubprogram(name: "try_fold_string_binary", linkageName: "try_fold_string_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!329 = !DILocation(line: 646, column: 16, scope: !330)
!330 = distinct !DISubprogram(name: "fold_bool_op", linkageName: "fold_bool_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!331 = !DILocation(line: 660, column: 16, scope: !328)
!332 = !DILocation(line: 657, column: 24, scope: !328)
!333 = !DILocation(line: 655, column: 21, scope: !328)
!334 = distinct !DISubprogram(name: "try_fold_unary", linkageName: "try_fold_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!335 = !DILocation(line: 669, column: 16, scope: !336)
!336 = distinct !DISubprogram(name: "fold_string_op", linkageName: "fold_string_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!337 = !DILocation(line: 691, column: 16, scope: !334)
!338 = !DILocation(line: 680, column: 24, scope: !334)
!339 = !DILocation(line: 678, column: 21, scope: !334)
!340 = !DILocation(line: 688, column: 24, scope: !334)
!341 = !DILocation(line: 686, column: 21, scope: !334)
!342 = distinct !DISubprogram(name: "is_return_stmt", linkageName: "is_return_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!343 = !DILocation(line: 718, column: 60, scope: !344)
!344 = distinct !DISubprogram(name: "extract_generic_inst_name", linkageName: "extract_generic_inst_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!345 = !DILocation(line: 723, column: 16, scope: !342)
!346 = !DILocation(line: 722, column: 32, scope: !342)
!347 = distinct !DISubprogram(name: "extract_type_name", linkageName: "extract_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!348 = !DILocation(line: 706, column: 16, scope: !347)
!349 = !DILocation(line: 701, column: 27, scope: !347)
!350 = !DILocation(line: 702, column: 29, scope: !347)
!351 = !DILocation(line: 703, column: 28, scope: !347)
!352 = !DILocation(line: 704, column: 26, scope: !347)
!353 = !DILocation(line: 705, column: 34, scope: !347)
!354 = !DILocation(line: 600, column: 13, scope: !324)
!355 = !DILocation(line: 603, column: 13, scope: !324)
!356 = !DILocation(line: 606, column: 13, scope: !324)
!357 = !DILocation(line: 612, column: 13, scope: !324)
!358 = !DILocation(line: 610, column: 17, scope: !324)
!359 = !DILocation(line: 618, column: 13, scope: !324)
!360 = !DILocation(line: 616, column: 17, scope: !324)
!361 = !DILocation(line: 641, column: 13, scope: !330)
!362 = !DILocation(line: 644, column: 13, scope: !330)
!363 = !DILocation(line: 667, column: 13, scope: !336)
!364 = distinct !DISubprogram(name: "extract_struct_name", linkageName: "extract_struct_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!365 = !DILocation(line: 713, column: 5, scope: !366)
!366 = distinct !DISubprogram(name: "extract_ref_inner_name", linkageName: "extract_ref_inner_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!367 = !DILocation(line: 716, column: 53, scope: !364)
!368 = distinct !DISubprogram(name: "extract_enum_name", linkageName: "extract_enum_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!369 = !DILocation(line: 717, column: 50, scope: !368)
