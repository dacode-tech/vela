; ModuleID = 'bootstrap/stage2/src/hir/desugar.vl'
source_filename = "bootstrap/stage2/src/hir/desugar.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%HirDecl = type { i8, i64 }
%HirStmt = type { i8, i64 }
%HirExpr = type { i8, i64 }
%Type = type { i8, i64 }

@TYPE_I64 = external global i64
@TYPE_F64 = external global i64
@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_VOID = external global i64
@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer

define i64 @HirDesugar.__field_get_changes_made(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %changes_made = load i64, ptr %f.ptr, align 8
  ret i64 %changes_made
}

define i64 @HirDesugar.__field_set_changes_made(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @HirDesugar.new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @HirDesugar.changes(ptr %0) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %self1 = load ptr, ptr %self, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !7
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !7
  %changes_made = load i64, ptr %field, align 8, !dbg !7
  ret i64 %changes_made, !dbg !7
}

define i64 @HirDesugar.run(ptr %0, ptr %1) !dbg !8 {
entry:
  %self = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %self, align 8, !dbg !7
  %file = alloca ptr, align 8, !dbg !7
  store ptr %1, ptr %file, align 8, !dbg !7
  %decls = alloca i64, align 8, !dbg !12
  %call = call i64 @List.new(), !dbg !12
  store i64 %call, ptr %decls, align 8, !dbg !12
    #dbg_declare(ptr %decls, !10, !DIExpression(), !13)
  %file1 = load i64, ptr %file, align 8, !dbg !14
  %xm.ptr = inttoptr i64 %file1 to ptr, !dbg !14
  %fget = call i64 @HirFile.__field_get_decls(ptr %xm.ptr), !dbg !14
  %len = call i64 @List.len(i64 %fget), !dbg !14
  %__iter_i = alloca i64, align 8, !dbg !14
  %d = alloca i64, align 8, !dbg !14
  store i64 0, ptr %__iter_i, align 8, !dbg !14
  br label %iter.cond, !dbg !14

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !14
  %cmp = icmp slt i64 %i, %len, !dbg !14
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !14

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !14
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !14
  store i64 %elem, ptr %d, align 8, !dbg !14
  %decls2 = load i64, ptr %decls, align 8, !dbg !14
  %self3 = load ptr, ptr %self, align 8, !dbg !14
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !14
  %d4 = load i64, ptr %d, align 8, !dbg !14
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !14
  %a.ptr5 = inttoptr i64 %d4 to ptr, !dbg !14
  %call6 = call i64 @HirDesugar.desugar_decl(ptr %a.ptr, ptr %a.ptr5), !dbg !14
  %call7 = call i64 @List.push(i64 %decls2, i64 %call6), !dbg !14
  br label %iter.inc, !dbg !14

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !14
  %i.next = add i64 %i.inc, 1, !dbg !14
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !14
  br label %iter.cond, !dbg !14

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %file8 = load i64, ptr %file, align 8, !dbg !15
  %s.ptr = inttoptr i64 %file8 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %filename = load i64, ptr %field, align 8, !dbg !15
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 %filename, ptr %field9, align 8, !dbg !15
  %decls10 = load i64, ptr %decls, align 8, !dbg !15
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 %decls10, ptr %field11, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

declare i64 @List.new()

declare i64 @HirFile.__field_get_decls(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @HirDesugar.desugar_decl(ptr %0, ptr %1) !dbg !16 {
entry:
  %self = alloca ptr, align 8, !dbg !15
  store ptr %0, ptr %self, align 8, !dbg !15
  %d = alloca ptr, align 8, !dbg !15
  store ptr %1, ptr %d, align 8, !dbg !15
  %d1 = load ptr, ptr %d, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %d1 to i64, !dbg !15
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %is.null = icmp eq i64 %v.i64, 0, !dbg !15
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !15

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %tag.ptr = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr, i32 0, i32 0, !dbg !15
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !15
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !15
  br label %tag.done, !dbg !15

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !15
  br label %tag.done, !dbg !15

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !15
  %ctor.ptr = call ptr @HirDecl.Fn(), !dbg !15
  %ctag.ptr = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr, i32 0, i32 0, !dbg !15
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !15
  %ctag = zext i8 %ctag.i8 to i64, !dbg !15
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.next45
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  ret i64 %match.val, !dbg !17

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !15
  %pay.ptr = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2, i32 0, i32 1, !dbg !15
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !15
  %self2 = load ptr, ptr %self, align 8, !dbg !18
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !18
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !18
  %a.ptr4 = inttoptr i64 %payload to ptr, !dbg !18
  %call = call i64 @HirDesugar.desugar_fn(ptr %a.ptr, ptr %a.ptr4), !dbg !18
  %enum.ptr = call ptr @HirDecl.Fn(i64 %call), !dbg !18
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !18
  ret i64 %enum.i64, !dbg !18

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @HirDecl.Struct(), !dbg !18
  %ctag.ptr7 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr6, i32 0, i32 0, !dbg !18
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !18
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !18
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !18
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !18

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !18
  %pay.ptr13 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr212, i32 0, i32 1, !dbg !18
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !18
  %self15 = load ptr, ptr %self, align 8, !dbg !19
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !19
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !19
  %a.ptr18 = inttoptr i64 %payload14 to ptr, !dbg !19
  %call19 = call i64 @HirDesugar.desugar_struct_decl(ptr %a.ptr17, ptr %a.ptr18), !dbg !19
  %enum.ptr20 = call ptr @HirDecl.Struct(i64 %call19), !dbg !19
  %enum.i6421 = ptrtoint ptr %enum.ptr20 to i64, !dbg !19
  ret i64 %enum.i6421, !dbg !19

match.next11:                                     ; preds = %match.next
  %ctor.ptr23 = call ptr @HirDecl.Impl(), !dbg !19
  %ctag.ptr24 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr23, i32 0, i32 0, !dbg !19
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !19
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !19
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !19
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !19

match.arm22:                                      ; preds = %match.next11
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !19
  %pay.ptr30 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr229, i32 0, i32 1, !dbg !19
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !19
  %self32 = load ptr, ptr %self, align 8, !dbg !20
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !20
  %a.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !20
  %a.ptr35 = inttoptr i64 %payload31 to ptr, !dbg !20
  %call36 = call i64 @HirDesugar.desugar_impl_decl(ptr %a.ptr34, ptr %a.ptr35), !dbg !20
  %enum.ptr37 = call ptr @HirDecl.Impl(i64 %call36), !dbg !20
  %enum.i6438 = ptrtoint ptr %enum.ptr37 to i64, !dbg !20
  ret i64 %enum.i6438, !dbg !20

match.next28:                                     ; preds = %match.next11
  %ctor.ptr40 = call ptr @HirDecl.Trait(), !dbg !20
  %ctag.ptr41 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr40, i32 0, i32 0, !dbg !20
  %ctag.i842 = load i8, ptr %ctag.ptr41, align 1, !dbg !20
  %ctag43 = zext i8 %ctag.i842 to i64, !dbg !20
  %match.cmp44 = icmp eq i64 %tag, %ctag43, !dbg !20
  br i1 %match.cmp44, label %match.arm39, label %match.next45, !dbg !20

match.arm39:                                      ; preds = %match.next28
  %subj.ptr246 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr47 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr246, i32 0, i32 1, !dbg !20
  %payload48 = load i64, ptr %pay.ptr47, align 8, !dbg !20
  %self49 = load ptr, ptr %self, align 8, !dbg !21
  %v.i6450 = ptrtoint ptr %self49 to i64, !dbg !21
  %a.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !21
  %a.ptr52 = inttoptr i64 %payload48 to ptr, !dbg !21
  %call53 = call i64 @HirDesugar.desugar_trait_decl(ptr %a.ptr51, ptr %a.ptr52), !dbg !21
  %enum.ptr54 = call ptr @HirDecl.Trait(i64 %call53), !dbg !21
  %enum.i6455 = ptrtoint ptr %enum.ptr54 to i64, !dbg !21
  ret i64 %enum.i6455, !dbg !21

match.next45:                                     ; preds = %match.next28
  %ctor.ptr57 = call ptr @HirDecl.Enum(), !dbg !21
  %ctag.ptr58 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr57, i32 0, i32 0, !dbg !21
  %ctag.i859 = load i8, ptr %ctag.ptr58, align 1, !dbg !21
  %ctag60 = zext i8 %ctag.i859 to i64, !dbg !21
  %match.cmp61 = icmp eq i64 %tag, %ctag60, !dbg !21
  br i1 %match.cmp61, label %match.arm56, label %match.end, !dbg !21

match.arm56:                                      ; preds = %match.next45
  %subj.ptr262 = inttoptr i64 %v.i64 to ptr, !dbg !21
  %pay.ptr63 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr262, i32 0, i32 1, !dbg !21
  %payload64 = load i64, ptr %pay.ptr63, align 8, !dbg !21
  %self65 = load ptr, ptr %self, align 8, !dbg !17
  %v.i6466 = ptrtoint ptr %self65 to i64, !dbg !17
  %a.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !17
  %a.ptr68 = inttoptr i64 %payload64 to ptr, !dbg !17
  %call69 = call i64 @HirDesugar.desugar_enum_decl(ptr %a.ptr67, ptr %a.ptr68), !dbg !17
  %enum.ptr70 = call ptr @HirDecl.Enum(i64 %call69), !dbg !17
  %enum.i6471 = ptrtoint ptr %enum.ptr70 to i64, !dbg !17
  ret i64 %enum.i6471, !dbg !17
}

declare i64 @HirDecl.Fn()

define i64 @HirDesugar.desugar_fn(ptr %0, ptr %1) !dbg !22 {
entry:
  %self = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %self, align 8, !dbg !17
  %f = alloca ptr, align 8, !dbg !17
  store ptr %1, ptr %f, align 8, !dbg !17
  %self1 = load ptr, ptr %self, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !25
  %f2 = load i64, ptr %f, align 8, !dbg !25
  %xm.ptr = inttoptr i64 %f2 to ptr, !dbg !25
  %fget = call i64 @FnHirDecl.__field_get_body(ptr %xm.ptr), !dbg !25
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !25
  %call = call i64 @HirDesugar.desugar_block(ptr %a.ptr, ptr %a.ptr3), !dbg !25
  %body = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %body, align 8, !dbg !25
    #dbg_declare(ptr %body, !24, !DIExpression(), !26)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %f4 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr = inttoptr i64 %f4 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %name = load i64, ptr %field, align 8, !dbg !27
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 %name, ptr %field5, align 8, !dbg !27
  %f6 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr7 = inttoptr i64 %f6 to ptr, !dbg !27
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !27
  %id = load i64, ptr %field8, align 8, !dbg !27
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 %id, ptr %field9, align 8, !dbg !27
  %f10 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr11 = inttoptr i64 %f10 to ptr, !dbg !27
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !27
  %pos = load i64, ptr %field12, align 8, !dbg !27
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 %pos, ptr %field13, align 8, !dbg !27
  %f14 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr15 = inttoptr i64 %f14 to ptr, !dbg !27
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !27
  %params = load i64, ptr %field16, align 8, !dbg !27
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 %params, ptr %field17, align 8, !dbg !27
  %f18 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr19 = inttoptr i64 %f18 to ptr, !dbg !27
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !27
  %ret_type = load i64, ptr %field20, align 8, !dbg !27
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !27
  store i64 %ret_type, ptr %field21, align 8, !dbg !27
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !27
  store i64 %call, ptr %field22, align 8, !dbg !27
  %f23 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr24 = inttoptr i64 %f23 to ptr, !dbg !27
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 6, !dbg !27
  %is_pub = load i64, ptr %field25, align 8, !dbg !27
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !27
  store i64 %is_pub, ptr %field26, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  ret i64 %struct.i64, !dbg !27
}

declare i64 @HirDecl.Struct()

define i64 @HirDesugar.desugar_struct_decl(ptr %0, ptr %1) !dbg !28 {
entry:
  %self = alloca ptr, align 8, !dbg !27
  store ptr %0, ptr %self, align 8, !dbg !27
  %s = alloca ptr, align 8, !dbg !27
  store ptr %1, ptr %s, align 8, !dbg !27
  %methods = alloca i64, align 8, !dbg !31
  %call = call i64 @List.new(), !dbg !31
  store i64 %call, ptr %methods, align 8, !dbg !31
    #dbg_declare(ptr %methods, !30, !DIExpression(), !32)
  %s1 = load i64, ptr %s, align 8, !dbg !33
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !33
  %fget = call i64 @StructHirDecl.__field_get_methods(ptr %xm.ptr), !dbg !33
  %len = call i64 @List.len(i64 %fget), !dbg !33
  %__iter_i = alloca i64, align 8, !dbg !33
  %m = alloca i64, align 8, !dbg !33
  store i64 0, ptr %__iter_i, align 8, !dbg !33
  br label %iter.cond, !dbg !33

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !33
  %cmp = icmp slt i64 %i, %len, !dbg !33
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !33

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !33
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !33
  store i64 %elem, ptr %m, align 8, !dbg !33
  %methods2 = load i64, ptr %methods, align 8, !dbg !33
  %self3 = load ptr, ptr %self, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !33
  %m4 = load i64, ptr %m, align 8, !dbg !33
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !33
  %a.ptr5 = inttoptr i64 %m4 to ptr, !dbg !33
  %call6 = call i64 @HirDesugar.desugar_fn(ptr %a.ptr, ptr %a.ptr5), !dbg !33
  %call7 = call i64 @List.push(i64 %methods2, i64 %call6), !dbg !33
  br label %iter.inc, !dbg !33

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !33
  %i.next = add i64 %i.inc, 1, !dbg !33
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !33
  br label %iter.cond, !dbg !33

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %s8 = load i64, ptr %s, align 8, !dbg !34
  %s.ptr = inttoptr i64 %s8 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !34
  %name = load i64, ptr %field, align 8, !dbg !34
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 %name, ptr %field9, align 8, !dbg !34
  %s10 = load i64, ptr %s, align 8, !dbg !34
  %s.ptr11 = inttoptr i64 %s10 to ptr, !dbg !34
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !34
  %pos = load i64, ptr %field12, align 8, !dbg !34
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 %pos, ptr %field13, align 8, !dbg !34
  %s14 = load i64, ptr %s, align 8, !dbg !34
  %s.ptr15 = inttoptr i64 %s14 to ptr, !dbg !34
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !34
  %fields = load i64, ptr %field16, align 8, !dbg !34
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 %fields, ptr %field17, align 8, !dbg !34
  %methods18 = load i64, ptr %methods, align 8, !dbg !34
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !34
  store i64 %methods18, ptr %field19, align 8, !dbg !34
  %s20 = load i64, ptr %s, align 8, !dbg !34
  %s.ptr21 = inttoptr i64 %s20 to ptr, !dbg !34
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 4, !dbg !34
  %is_pub = load i64, ptr %field22, align 8, !dbg !34
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !34
  store i64 %is_pub, ptr %field23, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  ret i64 %struct.i64, !dbg !34
}

declare i64 @HirDecl.Impl()

define i64 @HirDesugar.desugar_impl_decl(ptr %0, ptr %1) !dbg !35 {
entry:
  %self = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %self, align 8, !dbg !34
  %imp = alloca ptr, align 8, !dbg !34
  store ptr %1, ptr %imp, align 8, !dbg !34
  %methods = alloca i64, align 8, !dbg !38
  %call = call i64 @List.new(), !dbg !38
  store i64 %call, ptr %methods, align 8, !dbg !38
    #dbg_declare(ptr %methods, !37, !DIExpression(), !39)
  %imp1 = load i64, ptr %imp, align 8, !dbg !40
  %xm.ptr = inttoptr i64 %imp1 to ptr, !dbg !40
  %fget = call i64 @ImplHirDecl.__field_get_methods(ptr %xm.ptr), !dbg !40
  %len = call i64 @List.len(i64 %fget), !dbg !40
  %__iter_i = alloca i64, align 8, !dbg !40
  %m = alloca i64, align 8, !dbg !40
  store i64 0, ptr %__iter_i, align 8, !dbg !40
  br label %iter.cond, !dbg !40

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !40
  %cmp = icmp slt i64 %i, %len, !dbg !40
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !40

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !40
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !40
  store i64 %elem, ptr %m, align 8, !dbg !40
  %methods2 = load i64, ptr %methods, align 8, !dbg !40
  %self3 = load ptr, ptr %self, align 8, !dbg !40
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !40
  %m4 = load i64, ptr %m, align 8, !dbg !40
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !40
  %a.ptr5 = inttoptr i64 %m4 to ptr, !dbg !40
  %call6 = call i64 @HirDesugar.desugar_fn(ptr %a.ptr, ptr %a.ptr5), !dbg !40
  %call7 = call i64 @List.push(i64 %methods2, i64 %call6), !dbg !40
  br label %iter.inc, !dbg !40

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !40
  %i.next = add i64 %i.inc, 1, !dbg !40
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !40
  br label %iter.cond, !dbg !40

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %imp8 = load i64, ptr %imp, align 8, !dbg !41
  %s.ptr = inttoptr i64 %imp8 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !41
  %pos = load i64, ptr %field, align 8, !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %pos, ptr %field9, align 8, !dbg !41
  %imp10 = load i64, ptr %imp, align 8, !dbg !41
  %s.ptr11 = inttoptr i64 %imp10 to ptr, !dbg !41
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !41
  %trait_name = load i64, ptr %field12, align 8, !dbg !41
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %trait_name, ptr %field13, align 8, !dbg !41
  %imp14 = load i64, ptr %imp, align 8, !dbg !41
  %s.ptr15 = inttoptr i64 %imp14 to ptr, !dbg !41
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !41
  %type_name = load i64, ptr %field16, align 8, !dbg !41
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %type_name, ptr %field17, align 8, !dbg !41
  %methods18 = load i64, ptr %methods, align 8, !dbg !41
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 %methods18, ptr %field19, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  ret i64 %struct.i64, !dbg !41
}

declare i64 @HirDecl.Trait()

define i64 @HirDesugar.desugar_trait_decl(ptr %0, ptr %1) !dbg !42 {
entry:
  %self = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %self, align 8, !dbg !41
  %t = alloca ptr, align 8, !dbg !41
  store ptr %1, ptr %t, align 8, !dbg !41
  %methods = alloca i64, align 8, !dbg !45
  %call = call i64 @List.new(), !dbg !45
  store i64 %call, ptr %methods, align 8, !dbg !45
    #dbg_declare(ptr %methods, !44, !DIExpression(), !46)
  %t1 = load i64, ptr %t, align 8, !dbg !47
  %xm.ptr = inttoptr i64 %t1 to ptr, !dbg !47
  %fget = call i64 @TraitHirDecl.__field_get_methods(ptr %xm.ptr), !dbg !47
  %len = call i64 @List.len(i64 %fget), !dbg !47
  %__iter_i = alloca i64, align 8, !dbg !47
  %m = alloca i64, align 8, !dbg !47
  store i64 0, ptr %__iter_i, align 8, !dbg !47
  br label %iter.cond, !dbg !47

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !47
  %cmp = icmp slt i64 %i, %len, !dbg !47
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !47

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !47
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !47
  store i64 %elem, ptr %m, align 8, !dbg !47
  %methods2 = load i64, ptr %methods, align 8, !dbg !47
  %self3 = load ptr, ptr %self, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !47
  %m4 = load i64, ptr %m, align 8, !dbg !47
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %a.ptr5 = inttoptr i64 %m4 to ptr, !dbg !47
  %call6 = call i64 @HirDesugar.desugar_fn(ptr %a.ptr, ptr %a.ptr5), !dbg !47
  %call7 = call i64 @List.push(i64 %methods2, i64 %call6), !dbg !47
  br label %iter.inc, !dbg !47

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !47
  %i.next = add i64 %i.inc, 1, !dbg !47
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !47
  br label %iter.cond, !dbg !47

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %t8 = load i64, ptr %t, align 8, !dbg !48
  %s.ptr = inttoptr i64 %t8 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  %name = load i64, ptr %field, align 8, !dbg !48
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !48
  store i64 %name, ptr %field9, align 8, !dbg !48
  %t10 = load i64, ptr %t, align 8, !dbg !48
  %s.ptr11 = inttoptr i64 %t10 to ptr, !dbg !48
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !48
  %pos = load i64, ptr %field12, align 8, !dbg !48
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !48
  store i64 %pos, ptr %field13, align 8, !dbg !48
  %methods14 = load i64, ptr %methods, align 8, !dbg !48
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !48
  store i64 %methods14, ptr %field15, align 8, !dbg !48
  %t16 = load i64, ptr %t, align 8, !dbg !48
  %s.ptr17 = inttoptr i64 %t16 to ptr, !dbg !48
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !48
  %is_pub = load i64, ptr %field18, align 8, !dbg !48
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !48
  store i64 %is_pub, ptr %field19, align 8, !dbg !48
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !48
  ret i64 %struct.i64, !dbg !48
}

declare i64 @HirDecl.Enum()

define i64 @HirDesugar.desugar_enum_decl(ptr %0, ptr %1) !dbg !49 {
entry:
  %self = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %self, align 8, !dbg !48
  %e = alloca ptr, align 8, !dbg !48
  store ptr %1, ptr %e, align 8, !dbg !48
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !50
  %e1 = load i64, ptr %e, align 8, !dbg !50
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !50
  %name = load i64, ptr %field, align 8, !dbg !50
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !50
  store i64 %name, ptr %field2, align 8, !dbg !50
  %e3 = load i64, ptr %e, align 8, !dbg !50
  %s.ptr4 = inttoptr i64 %e3 to ptr, !dbg !50
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !50
  %pos = load i64, ptr %field5, align 8, !dbg !50
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !50
  store i64 %pos, ptr %field6, align 8, !dbg !50
  %e7 = load i64, ptr %e, align 8, !dbg !50
  %s.ptr8 = inttoptr i64 %e7 to ptr, !dbg !50
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !50
  %variants = load i64, ptr %field9, align 8, !dbg !50
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !50
  store i64 %variants, ptr %field10, align 8, !dbg !50
  %e11 = load i64, ptr %e, align 8, !dbg !50
  %s.ptr12 = inttoptr i64 %e11 to ptr, !dbg !50
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !50
  %is_pub = load i64, ptr %field13, align 8, !dbg !50
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !50
  store i64 %is_pub, ptr %field14, align 8, !dbg !50
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !50
  ret i64 %struct.i64, !dbg !50
}

define i64 @HirDesugar.desugar_block(ptr %0, ptr %1) !dbg !51 {
entry:
  %self = alloca ptr, align 8, !dbg !50
  store ptr %0, ptr %self, align 8, !dbg !50
  %b = alloca ptr, align 8, !dbg !50
  store ptr %1, ptr %b, align 8, !dbg !50
  %stmts = alloca i64, align 8, !dbg !56
  %call = call i64 @List.new(), !dbg !56
  store i64 %call, ptr %stmts, align 8, !dbg !56
    #dbg_declare(ptr %stmts, !53, !DIExpression(), !57)
  %b1 = load i64, ptr %b, align 8, !dbg !58
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !58
  %fget = call i64 @BlockHirExpr.__field_get_stmts(ptr %xm.ptr), !dbg !58
  %len = call i64 @List.len(i64 %fget), !dbg !58
  %__iter_i = alloca i64, align 8, !dbg !58
  %s = alloca i64, align 8, !dbg !58
  store i64 0, ptr %__iter_i, align 8, !dbg !58
  br label %iter.cond, !dbg !58

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !58
  %cmp = icmp slt i64 %i, %len, !dbg !58
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !58

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !58
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !58
  store i64 %elem, ptr %s, align 8, !dbg !58
  %stmts2 = load i64, ptr %stmts, align 8, !dbg !58
  %self3 = load ptr, ptr %self, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !58
  %s4 = load i64, ptr %s, align 8, !dbg !58
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !58
  %a.ptr5 = inttoptr i64 %s4 to ptr, !dbg !58
  %call6 = call i64 @HirDesugar.desugar_stmt(ptr %a.ptr, ptr %a.ptr5), !dbg !58
  %call7 = call i64 @List.push(i64 %stmts2, i64 %call6), !dbg !58
  br label %iter.inc, !dbg !58

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !58
  %i.next = add i64 %i.inc, 1, !dbg !58
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !58
  br label %iter.cond, !dbg !58

iter.end:                                         ; preds = %iter.cond
  %self8 = load ptr, ptr %self, align 8, !dbg !59
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !59
  %stmts10 = load i64, ptr %stmts, align 8, !dbg !59
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !59
  %a.ptr12 = inttoptr i64 %stmts10 to ptr, !dbg !59
  %call13 = call ptr @HirDesugar.remove_unreachable(ptr %a.ptr11, ptr %a.ptr12), !dbg !59
  %r.nat = ptrtoint ptr %call13 to i64, !dbg !59
  %cleaned = alloca i64, align 8, !dbg !59
  store i64 %r.nat, ptr %cleaned, align 8, !dbg !59
    #dbg_declare(ptr %cleaned, !54, !DIExpression(), !60)
  %result = alloca i64, align 8, !dbg !61
  %etag = call i64 @Option.None(), !dbg !61
  store i64 %etag, ptr %result, align 8, !dbg !61
    #dbg_declare(ptr %result, !55, !DIExpression(), !62)
  %b14 = load i64, ptr %b, align 8, !dbg !61
  %xm.ptr15 = inttoptr i64 %b14 to ptr, !dbg !61
  %fget16 = call i64 @BlockHirExpr.__field_get_result(ptr %xm.ptr15), !dbg !61
  %match.res = alloca i64, align 8, !dbg !61
  store i64 0, ptr %match.res, align 8, !dbg !61
  %tag = and i64 %fget16, 255, !dbg !61
  %tag.val = call i64 @Option.Some(), !dbg !61
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !61
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !61

match.end:                                        ; preds = %match.arm23, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !63
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %b26 = load i64, ptr %b, align 8, !dbg !64
  %s.ptr = inttoptr i64 %b26 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !64
  %pos = load i64, ptr %field, align 8, !dbg !64
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 %pos, ptr %field27, align 8, !dbg !64
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 %r.nat, ptr %field28, align 8, !dbg !64
  %result29 = load i64, ptr %result, align 8, !dbg !64
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !64
  store i64 %result29, ptr %field30, align 8, !dbg !64
  %b31 = load i64, ptr %b, align 8, !dbg !64
  %s.ptr32 = inttoptr i64 %b31 to ptr, !dbg !64
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !64
  %typ = load i64, ptr %field33, align 8, !dbg !64
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !64
  store i64 %typ, ptr %field34, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  ret i64 %struct.i64, !dbg !64

match.arm:                                        ; preds = %iter.end
  %payload = ashr i64 %fget16, 8, !dbg !61
  %tag17 = call i64 @Option.Some(), !dbg !63
  %self18 = load ptr, ptr %self, align 8, !dbg !63
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !63
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !63
  %a.ptr21 = inttoptr i64 %payload to ptr, !dbg !63
  %call22 = call i64 @HirDesugar.desugar_expr(ptr %a.ptr20, ptr %a.ptr21), !dbg !63
  %shl = shl i64 %call22, 8, !dbg !63
  %enum = or i64 %shl, %tag17, !dbg !63
  store i64 %enum, ptr %result, align 8, !dbg !63
  store i64 %enum, ptr %match.res, align 8, !dbg !63
  br label %match.end, !dbg !63

match.next:                                       ; preds = %iter.end
  %tag.val24 = call i64 @Option.None(), !dbg !63
  %match.cmp25 = icmp eq i64 %tag, %tag.val24, !dbg !63
  br i1 %match.cmp25, label %match.arm23, label %match.end, !dbg !63

match.arm23:                                      ; preds = %match.next
  br label %match.end, !dbg !63
}

declare i64 @FnHirDecl.__field_get_body(i64)

declare i64 @StructHirDecl.__field_get_methods(i64)

declare i64 @ImplHirDecl.__field_get_methods(i64)

declare i64 @TraitHirDecl.__field_get_methods(i64)

declare i64 @BlockHirExpr.__field_get_stmts(i64)

define i64 @HirDesugar.desugar_stmt(ptr %0, ptr %1) !dbg !65 {
entry:
  %self = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %self, align 8, !dbg !64
  %s = alloca ptr, align 8, !dbg !64
  store ptr %1, ptr %s, align 8, !dbg !64
  %s1 = load ptr, ptr %s, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !64
  %match.res = alloca i64, align 8, !dbg !64
  store i64 0, ptr %match.res, align 8, !dbg !64
  %is.null = icmp eq i64 %v.i64, 0, !dbg !64
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !64

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %tag.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr, i32 0, i32 0, !dbg !64
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !64
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !64
  br label %tag.done, !dbg !64

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !64
  br label %tag.done, !dbg !64

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !64
  %ctor.ptr = call ptr @HirStmt.Expr(), !dbg !64
  %ctag.ptr = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !64
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !64
  %ctag = zext i8 %ctag.i8 to i64, !dbg !64
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !64
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !64

match.end:                                        ; preds = %match.next166
  %match.val = load i64, ptr %match.res, align 8, !dbg !66
  ret i64 %match.val, !dbg !66

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !64
  %pay.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !64
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !64
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !67
  %self2 = load ptr, ptr %self, align 8, !dbg !67
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !67
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  %expr = load i64, ptr %field, align 8, !dbg !67
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !67
  %a.ptr4 = inttoptr i64 %expr to ptr, !dbg !67
  %call = call i64 @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr4), !dbg !67
  %field5 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !67
  store i64 %call, ptr %field5, align 8, !dbg !67
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !67
  %enum.ptr = call ptr @HirStmt.Expr(i64 %struct.i64), !dbg !67
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !67
  ret i64 %enum.i64, !dbg !67

match.next:                                       ; preds = %tag.done
  %ctor.ptr7 = call ptr @HirStmt.VarDecl(), !dbg !67
  %ctag.ptr8 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr7, i32 0, i32 0, !dbg !67
  %ctag.i89 = load i8, ptr %ctag.ptr8, align 1, !dbg !67
  %ctag10 = zext i8 %ctag.i89 to i64, !dbg !67
  %match.cmp11 = icmp eq i64 %tag, %ctag10, !dbg !67
  br i1 %match.cmp11, label %match.arm6, label %match.next12, !dbg !67

match.arm6:                                       ; preds = %match.next
  %subj.ptr213 = inttoptr i64 %v.i64 to ptr, !dbg !67
  %pay.ptr14 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr213, i32 0, i32 1, !dbg !67
  %payload15 = load i64, ptr %pay.ptr14, align 8, !dbg !67
  %self16 = load ptr, ptr %self, align 8, !dbg !68
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !68
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !68
  %a.ptr19 = inttoptr i64 %payload15 to ptr, !dbg !68
  %call20 = call i64 @HirDesugar.desugar_var_decl(ptr %a.ptr18, ptr %a.ptr19), !dbg !68
  %enum.ptr21 = call ptr @HirStmt.VarDecl(i64 %call20), !dbg !68
  %enum.i6422 = ptrtoint ptr %enum.ptr21 to i64, !dbg !68
  ret i64 %enum.i6422, !dbg !68

match.next12:                                     ; preds = %match.next
  %ctor.ptr24 = call ptr @HirStmt.ConstDecl(), !dbg !68
  %ctag.ptr25 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr24, i32 0, i32 0, !dbg !68
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !68
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !68
  %match.cmp28 = icmp eq i64 %tag, %ctag27, !dbg !68
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !68

match.arm23:                                      ; preds = %match.next12
  %subj.ptr230 = inttoptr i64 %v.i64 to ptr, !dbg !68
  %pay.ptr31 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr230, i32 0, i32 1, !dbg !68
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !68
  %self33 = load ptr, ptr %self, align 8, !dbg !69
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !69
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !69
  %a.ptr36 = inttoptr i64 %payload32 to ptr, !dbg !69
  %call37 = call i64 @HirDesugar.desugar_const_decl(ptr %a.ptr35, ptr %a.ptr36), !dbg !69
  %enum.ptr38 = call ptr @HirStmt.ConstDecl(i64 %call37), !dbg !69
  %enum.i6439 = ptrtoint ptr %enum.ptr38 to i64, !dbg !69
  ret i64 %enum.i6439, !dbg !69

match.next29:                                     ; preds = %match.next12
  %ctor.ptr41 = call ptr @HirStmt.Assign(), !dbg !69
  %ctag.ptr42 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr41, i32 0, i32 0, !dbg !69
  %ctag.i843 = load i8, ptr %ctag.ptr42, align 1, !dbg !69
  %ctag44 = zext i8 %ctag.i843 to i64, !dbg !69
  %match.cmp45 = icmp eq i64 %tag, %ctag44, !dbg !69
  br i1 %match.cmp45, label %match.arm40, label %match.next46, !dbg !69

match.arm40:                                      ; preds = %match.next29
  %subj.ptr247 = inttoptr i64 %v.i64 to ptr, !dbg !69
  %pay.ptr48 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr247, i32 0, i32 1, !dbg !69
  %payload49 = load i64, ptr %pay.ptr48, align 8, !dbg !69
  %struct50 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %self51 = load ptr, ptr %self, align 8, !dbg !70
  %v.i6452 = ptrtoint ptr %self51 to i64, !dbg !70
  %s.ptr53 = inttoptr i64 %payload49 to ptr, !dbg !70
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 0, !dbg !70
  %target = load i64, ptr %field54, align 8, !dbg !70
  %a.ptr55 = inttoptr i64 %v.i6452 to ptr, !dbg !70
  %a.ptr56 = inttoptr i64 %target to ptr, !dbg !70
  %call57 = call i64 @HirDesugar.desugar_expr(ptr %a.ptr55, ptr %a.ptr56), !dbg !70
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct50, i32 0, i32 0, !dbg !70
  store i64 %call57, ptr %field58, align 8, !dbg !70
  %s.ptr59 = inttoptr i64 %payload49 to ptr, !dbg !70
  %field60 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 1, !dbg !70
  %pos = load i64, ptr %field60, align 8, !dbg !70
  %field61 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct50, i32 0, i32 1, !dbg !70
  store i64 %pos, ptr %field61, align 8, !dbg !70
  %self62 = load ptr, ptr %self, align 8, !dbg !70
  %v.i6463 = ptrtoint ptr %self62 to i64, !dbg !70
  %s.ptr64 = inttoptr i64 %payload49 to ptr, !dbg !70
  %field65 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !70
  %value = load i64, ptr %field65, align 8, !dbg !70
  %a.ptr66 = inttoptr i64 %v.i6463 to ptr, !dbg !70
  %a.ptr67 = inttoptr i64 %value to ptr, !dbg !70
  %call68 = call i64 @HirDesugar.desugar_expr(ptr %a.ptr66, ptr %a.ptr67), !dbg !70
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct50, i32 0, i32 2, !dbg !70
  store i64 %call68, ptr %field69, align 8, !dbg !70
  %struct.i6470 = ptrtoint ptr %struct50 to i64, !dbg !70
  %enum.ptr71 = call ptr @HirStmt.Assign(i64 %struct.i6470), !dbg !70
  %enum.i6472 = ptrtoint ptr %enum.ptr71 to i64, !dbg !70
  ret i64 %enum.i6472, !dbg !70

match.next46:                                     ; preds = %match.next29
  %ctor.ptr74 = call ptr @HirStmt.Return(), !dbg !70
  %ctag.ptr75 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr74, i32 0, i32 0, !dbg !70
  %ctag.i876 = load i8, ptr %ctag.ptr75, align 1, !dbg !70
  %ctag77 = zext i8 %ctag.i876 to i64, !dbg !70
  %match.cmp78 = icmp eq i64 %tag, %ctag77, !dbg !70
  br i1 %match.cmp78, label %match.arm73, label %match.next79, !dbg !70

match.arm73:                                      ; preds = %match.next46
  %subj.ptr280 = inttoptr i64 %v.i64 to ptr, !dbg !70
  %pay.ptr81 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr280, i32 0, i32 1, !dbg !70
  %payload82 = load i64, ptr %pay.ptr81, align 8, !dbg !70
  %self83 = load ptr, ptr %self, align 8, !dbg !71
  %v.i6484 = ptrtoint ptr %self83 to i64, !dbg !71
  %a.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !71
  %a.ptr86 = inttoptr i64 %payload82 to ptr, !dbg !71
  %call87 = call i64 @HirDesugar.desugar_return(ptr %a.ptr85, ptr %a.ptr86), !dbg !71
  %enum.ptr88 = call ptr @HirStmt.Return(i64 %call87), !dbg !71
  %enum.i6489 = ptrtoint ptr %enum.ptr88 to i64, !dbg !71
  ret i64 %enum.i6489, !dbg !71

match.next79:                                     ; preds = %match.next46
  %ctor.ptr91 = call ptr @HirStmt.Loop(), !dbg !71
  %ctag.ptr92 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr91, i32 0, i32 0, !dbg !71
  %ctag.i893 = load i8, ptr %ctag.ptr92, align 1, !dbg !71
  %ctag94 = zext i8 %ctag.i893 to i64, !dbg !71
  %match.cmp95 = icmp eq i64 %tag, %ctag94, !dbg !71
  br i1 %match.cmp95, label %match.arm90, label %match.next96, !dbg !71

match.arm90:                                      ; preds = %match.next79
  %subj.ptr297 = inttoptr i64 %v.i64 to ptr, !dbg !71
  %pay.ptr98 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr297, i32 0, i32 1, !dbg !71
  %payload99 = load i64, ptr %pay.ptr98, align 8, !dbg !71
  %self100 = load ptr, ptr %self, align 8, !dbg !72
  %v.i64101 = ptrtoint ptr %self100 to i64, !dbg !72
  %a.ptr102 = inttoptr i64 %v.i64101 to ptr, !dbg !72
  %a.ptr103 = inttoptr i64 %payload99 to ptr, !dbg !72
  %call104 = call i64 @HirDesugar.desugar_loop(ptr %a.ptr102, ptr %a.ptr103), !dbg !72
  %enum.ptr105 = call ptr @HirStmt.Loop(i64 %call104), !dbg !72
  %enum.i64106 = ptrtoint ptr %enum.ptr105 to i64, !dbg !72
  ret i64 %enum.i64106, !dbg !72

match.next96:                                     ; preds = %match.next79
  %ctor.ptr108 = call ptr @HirStmt.Defer(), !dbg !72
  %ctag.ptr109 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr108, i32 0, i32 0, !dbg !72
  %ctag.i8110 = load i8, ptr %ctag.ptr109, align 1, !dbg !72
  %ctag111 = zext i8 %ctag.i8110 to i64, !dbg !72
  %match.cmp112 = icmp eq i64 %tag, %ctag111, !dbg !72
  br i1 %match.cmp112, label %match.arm107, label %match.next113, !dbg !72

match.arm107:                                     ; preds = %match.next96
  %subj.ptr2114 = inttoptr i64 %v.i64 to ptr, !dbg !72
  %pay.ptr115 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2114, i32 0, i32 1, !dbg !72
  %payload116 = load i64, ptr %pay.ptr115, align 8, !dbg !72
  %struct117 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %s.ptr118 = inttoptr i64 %payload116 to ptr, !dbg !73
  %field119 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr118, i32 0, i32 0, !dbg !73
  %pos120 = load i64, ptr %field119, align 8, !dbg !73
  %field121 = getelementptr inbounds nuw { i64, i64 }, ptr %struct117, i32 0, i32 0, !dbg !73
  store i64 %pos120, ptr %field121, align 8, !dbg !73
  %self122 = load ptr, ptr %self, align 8, !dbg !73
  %v.i64123 = ptrtoint ptr %self122 to i64, !dbg !73
  %s.ptr124 = inttoptr i64 %payload116 to ptr, !dbg !73
  %field125 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr124, i32 0, i32 1, !dbg !73
  %body = load i64, ptr %field125, align 8, !dbg !73
  %a.ptr126 = inttoptr i64 %v.i64123 to ptr, !dbg !73
  %a.ptr127 = inttoptr i64 %body to ptr, !dbg !73
  %call128 = call i64 @HirDesugar.desugar_block(ptr %a.ptr126, ptr %a.ptr127), !dbg !73
  %field129 = getelementptr inbounds nuw { i64, i64 }, ptr %struct117, i32 0, i32 1, !dbg !73
  store i64 %call128, ptr %field129, align 8, !dbg !73
  %struct.i64130 = ptrtoint ptr %struct117 to i64, !dbg !73
  %enum.ptr131 = call ptr @HirStmt.Defer(i64 %struct.i64130), !dbg !73
  %enum.i64132 = ptrtoint ptr %enum.ptr131 to i64, !dbg !73
  ret i64 %enum.i64132, !dbg !73

match.next113:                                    ; preds = %match.next96
  %ctor.ptr134 = call ptr @HirStmt.Errdefer(), !dbg !73
  %ctag.ptr135 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr134, i32 0, i32 0, !dbg !73
  %ctag.i8136 = load i8, ptr %ctag.ptr135, align 1, !dbg !73
  %ctag137 = zext i8 %ctag.i8136 to i64, !dbg !73
  %match.cmp138 = icmp eq i64 %tag, %ctag137, !dbg !73
  br i1 %match.cmp138, label %match.arm133, label %match.next139, !dbg !73

match.arm133:                                     ; preds = %match.next113
  %subj.ptr2140 = inttoptr i64 %v.i64 to ptr, !dbg !73
  %pay.ptr141 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2140, i32 0, i32 1, !dbg !73
  %payload142 = load i64, ptr %pay.ptr141, align 8, !dbg !73
  %struct143 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %s.ptr144 = inttoptr i64 %payload142 to ptr, !dbg !74
  %field145 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr144, i32 0, i32 0, !dbg !74
  %pos146 = load i64, ptr %field145, align 8, !dbg !74
  %field147 = getelementptr inbounds nuw { i64, i64 }, ptr %struct143, i32 0, i32 0, !dbg !74
  store i64 %pos146, ptr %field147, align 8, !dbg !74
  %self148 = load ptr, ptr %self, align 8, !dbg !74
  %v.i64149 = ptrtoint ptr %self148 to i64, !dbg !74
  %s.ptr150 = inttoptr i64 %payload142 to ptr, !dbg !74
  %field151 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr150, i32 0, i32 1, !dbg !74
  %body152 = load i64, ptr %field151, align 8, !dbg !74
  %a.ptr153 = inttoptr i64 %v.i64149 to ptr, !dbg !74
  %a.ptr154 = inttoptr i64 %body152 to ptr, !dbg !74
  %call155 = call i64 @HirDesugar.desugar_block(ptr %a.ptr153, ptr %a.ptr154), !dbg !74
  %field156 = getelementptr inbounds nuw { i64, i64 }, ptr %struct143, i32 0, i32 1, !dbg !74
  store i64 %call155, ptr %field156, align 8, !dbg !74
  %struct.i64157 = ptrtoint ptr %struct143 to i64, !dbg !74
  %enum.ptr158 = call ptr @HirStmt.Errdefer(i64 %struct.i64157), !dbg !74
  %enum.i64159 = ptrtoint ptr %enum.ptr158 to i64, !dbg !74
  ret i64 %enum.i64159, !dbg !74

match.next139:                                    ; preds = %match.next113
  %ctor.ptr161 = call ptr @HirStmt.Break(), !dbg !74
  %ctag.ptr162 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr161, i32 0, i32 0, !dbg !74
  %ctag.i8163 = load i8, ptr %ctag.ptr162, align 1, !dbg !74
  %ctag164 = zext i8 %ctag.i8163 to i64, !dbg !74
  %match.cmp165 = icmp eq i64 %tag, %ctag164, !dbg !74
  br i1 %match.cmp165, label %match.arm160, label %match.next166, !dbg !74

match.arm160:                                     ; preds = %match.next139
  %subj.ptr2167 = inttoptr i64 %v.i64 to ptr, !dbg !74
  %pay.ptr168 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2167, i32 0, i32 1, !dbg !74
  %payload169 = load i64, ptr %pay.ptr168, align 8, !dbg !74
  %struct170 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !75
  %s.ptr171 = inttoptr i64 %payload169 to ptr, !dbg !75
  %field172 = getelementptr inbounds nuw { i64 }, ptr %s.ptr171, i32 0, i32 0, !dbg !75
  %pos173 = load i64, ptr %field172, align 8, !dbg !75
  %field174 = getelementptr inbounds nuw { i64 }, ptr %struct170, i32 0, i32 0, !dbg !75
  store i64 %pos173, ptr %field174, align 8, !dbg !75
  %struct.i64175 = ptrtoint ptr %struct170 to i64, !dbg !75
  %enum.ptr176 = call ptr @HirStmt.Break(i64 %struct.i64175), !dbg !75
  %enum.i64177 = ptrtoint ptr %enum.ptr176 to i64, !dbg !75
  ret i64 %enum.i64177, !dbg !75

match.next166:                                    ; preds = %match.next139
  %ctor.ptr179 = call ptr @HirStmt.Continue(), !dbg !75
  %ctag.ptr180 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr179, i32 0, i32 0, !dbg !75
  %ctag.i8181 = load i8, ptr %ctag.ptr180, align 1, !dbg !75
  %ctag182 = zext i8 %ctag.i8181 to i64, !dbg !75
  %match.cmp183 = icmp eq i64 %tag, %ctag182, !dbg !75
  br i1 %match.cmp183, label %match.arm178, label %match.end, !dbg !75

match.arm178:                                     ; preds = %match.next166
  %subj.ptr2184 = inttoptr i64 %v.i64 to ptr, !dbg !75
  %pay.ptr185 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2184, i32 0, i32 1, !dbg !75
  %payload186 = load i64, ptr %pay.ptr185, align 8, !dbg !75
  %struct187 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !66
  %s.ptr188 = inttoptr i64 %payload186 to ptr, !dbg !66
  %field189 = getelementptr inbounds nuw { i64 }, ptr %s.ptr188, i32 0, i32 0, !dbg !66
  %pos190 = load i64, ptr %field189, align 8, !dbg !66
  %field191 = getelementptr inbounds nuw { i64 }, ptr %struct187, i32 0, i32 0, !dbg !66
  store i64 %pos190, ptr %field191, align 8, !dbg !66
  %struct.i64192 = ptrtoint ptr %struct187 to i64, !dbg !66
  %enum.ptr193 = call ptr @HirStmt.Continue(i64 %struct.i64192), !dbg !66
  %enum.i64194 = ptrtoint ptr %enum.ptr193 to i64, !dbg !66
  ret i64 %enum.i64194, !dbg !66
}

define ptr @HirDesugar.remove_unreachable(ptr %0, ptr %1) !dbg !76 {
entry:
  %self = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %self, align 8, !dbg !81
  %stmts = alloca ptr, align 8, !dbg !81
  store ptr %1, ptr %stmts, align 8, !dbg !81
  %result = alloca i64, align 8, !dbg !87
  %call = call i64 @List.new(), !dbg !87
  store i64 %call, ptr %result, align 8, !dbg !87
    #dbg_declare(ptr %result, !78, !DIExpression(), !88)
  %found_return = alloca i64, align 8, !dbg !89
  store i64 0, ptr %found_return, align 8, !dbg !89
    #dbg_declare(ptr %found_return, !79, !DIExpression(), !90)
  %stmts1 = load i64, ptr %stmts, align 8, !dbg !91
  %call2 = call i64 @List.len(i64 %stmts1), !dbg !91
  %i = alloca i64, align 8, !dbg !91
  store i64 0, ptr %i, align 8, !dbg !91
  br label %for.cond, !dbg !91

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !91
  %cmp = icmp slt i64 %i3, %call2, !dbg !91
  br i1 %cmp, label %for.body, label %for.end, !dbg !91

for.body:                                         ; preds = %for.cond
  %found_return4 = load i64, ptr %found_return, align 8, !dbg !91
  %cond = trunc i64 %found_return4 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !92
  %i.next = add i64 %i.cur, 1, !dbg !92
  store i64 %i.next, ptr %i, align 8, !dbg !92
  br label %for.cond, !dbg !92

for.end:                                          ; preds = %for.cond
  %result20 = load i64, ptr %result, align 8, !dbg !93
  %ret.ptr = inttoptr i64 %result20 to ptr, !dbg !93
  ret ptr %ret.ptr, !dbg !93

then:                                             ; preds = %for.body
  %self5 = load ptr, ptr %self, align 8, !dbg !94
  %v.i64 = ptrtoint ptr %self5 to i64, !dbg !94
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !94
  %changes_made = load i64, ptr %field, align 8, !dbg !94
  %add = add i64 %changes_made, 1, !dbg !94
  %self6 = load ptr, ptr %self, align 8, !dbg !94
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !94
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !94
  %field9 = getelementptr inbounds nuw { i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !94
  store i64 %add, ptr %field9, align 8, !dbg !94
  br label %merge, !dbg !94

else:                                             ; preds = %for.body
  %stmts10 = load i64, ptr %stmts, align 8, !dbg !95
  %i11 = load i64, ptr %i, align 8, !dbg !95
  %idx = call i64 @List.__index(i64 %stmts10, i64 %i11), !dbg !95
  %s = alloca i64, align 8, !dbg !95
  store i64 %idx, ptr %s, align 8, !dbg !95
    #dbg_declare(ptr %s, !80, !DIExpression(), !96)
  %result12 = load i64, ptr %result, align 8, !dbg !95
  %call13 = call i64 @List.push(i64 %result12, i64 %idx), !dbg !95
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !95
  %call14 = call i1 @is_return_stmt(ptr %a.ptr), !dbg !95
  %p.nat = zext i1 %call14 to i64, !dbg !95
  %cond15 = trunc i64 %p.nat to i1, !dbg !95
  br i1 %cond15, label %then16, label %else17, !dbg !95

merge:                                            ; preds = %merge18, %then
  %ifval19 = phi i64 [ %add, %then ], [ %ifval, %merge18 ], !dbg !92
  br label %for.inc, !dbg !92

then16:                                           ; preds = %else
  store i64 1, ptr %found_return, align 8, !dbg !92
  br label %merge18, !dbg !92

else17:                                           ; preds = %else
  br label %merge18, !dbg !92

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 1, %then16 ], [ 0, %else17 ], !dbg !92
  br label %merge, !dbg !92
}

declare i64 @Option.None()

declare i64 @BlockHirExpr.__field_get_result(i64)

declare i64 @Option.Some()

define i64 @HirDesugar.desugar_expr(ptr %0, ptr %1) !dbg !97 {
entry:
  %self = alloca ptr, align 8, !dbg !100
  store ptr %0, ptr %self, align 8, !dbg !100
  %e = alloca ptr, align 8, !dbg !100
  store ptr %1, ptr %e, align 8, !dbg !100
  %e1 = load ptr, ptr %e, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !100
  %match.res = alloca i64, align 8, !dbg !100
  store i64 0, ptr %match.res, align 8, !dbg !100
  %is.null = icmp eq i64 %v.i64, 0, !dbg !100
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !100

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !100
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !100
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !100
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !100
  br label %tag.done, !dbg !100

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !100
  br label %tag.done, !dbg !100

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !100
  %ctor.ptr = call ptr @HirExpr.Binary(), !dbg !100
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !100
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !100
  %ctag = zext i8 %ctag.i8 to i64, !dbg !100
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !100
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !100

match.end:                                        ; preds = %match.next241
  %match.val = load i64, ptr %match.res, align 8, !dbg !104
  ret i64 %match.val, !dbg !104

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !100
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !100
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !100
  %self2 = load ptr, ptr %self, align 8, !dbg !105
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !105
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !105
  %a.ptr4 = inttoptr i64 %payload to ptr, !dbg !105
  %call = call i64 @HirDesugar.fold_binary(ptr %a.ptr, ptr %a.ptr4), !dbg !105
  ret i64 %call, !dbg !105

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @HirExpr.Unary(), !dbg !105
  %ctag.ptr7 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !105
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !105
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !105
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !105
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !105

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !105
  %pay.ptr13 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr212, i32 0, i32 1, !dbg !105
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !105
  %self15 = load ptr, ptr %self, align 8, !dbg !106
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !106
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !106
  %a.ptr18 = inttoptr i64 %payload14 to ptr, !dbg !106
  %call19 = call i64 @HirDesugar.fold_unary(ptr %a.ptr17, ptr %a.ptr18), !dbg !106
  ret i64 %call19, !dbg !106

match.next11:                                     ; preds = %match.next
  %ctor.ptr21 = call ptr @HirExpr.If(), !dbg !106
  %ctag.ptr22 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr21, i32 0, i32 0, !dbg !106
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !106
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !106
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !106
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !106

match.arm20:                                      ; preds = %match.next11
  %subj.ptr227 = inttoptr i64 %v.i64 to ptr, !dbg !106
  %pay.ptr28 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr227, i32 0, i32 1, !dbg !106
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !106
  %self30 = load ptr, ptr %self, align 8, !dbg !107
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !107
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !107
  %a.ptr33 = inttoptr i64 %payload29 to ptr, !dbg !107
  %call34 = call i64 @HirDesugar.eliminate_dead_branches(ptr %a.ptr32, ptr %a.ptr33), !dbg !107
  ret i64 %call34, !dbg !107

match.next26:                                     ; preds = %match.next11
  %ctor.ptr36 = call ptr @HirExpr.Call(), !dbg !107
  %ctag.ptr37 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr36, i32 0, i32 0, !dbg !107
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !107
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !107
  %match.cmp40 = icmp eq i64 %tag, %ctag39, !dbg !107
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !107

match.arm35:                                      ; preds = %match.next26
  %subj.ptr242 = inttoptr i64 %v.i64 to ptr, !dbg !107
  %pay.ptr43 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr242, i32 0, i32 1, !dbg !107
  %payload44 = load i64, ptr %pay.ptr43, align 8, !dbg !107
  %self45 = load ptr, ptr %self, align 8, !dbg !108
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !108
  %a.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !108
  %a.ptr48 = inttoptr i64 %payload44 to ptr, !dbg !108
  %call49 = call i64 @HirDesugar.desugar_call(ptr %a.ptr47, ptr %a.ptr48), !dbg !108
  ret i64 %call49, !dbg !108

match.next41:                                     ; preds = %match.next26
  %ctor.ptr51 = call ptr @HirExpr.Block(), !dbg !108
  %ctag.ptr52 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr51, i32 0, i32 0, !dbg !108
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !108
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !108
  %match.cmp55 = icmp eq i64 %tag, %ctag54, !dbg !108
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !108

match.arm50:                                      ; preds = %match.next41
  %subj.ptr257 = inttoptr i64 %v.i64 to ptr, !dbg !108
  %pay.ptr58 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr257, i32 0, i32 1, !dbg !108
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !108
  %self60 = load ptr, ptr %self, align 8, !dbg !109
  %v.i6461 = ptrtoint ptr %self60 to i64, !dbg !109
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !109
  %a.ptr63 = inttoptr i64 %payload59 to ptr, !dbg !109
  %call64 = call i64 @HirDesugar.desugar_block(ptr %a.ptr62, ptr %a.ptr63), !dbg !109
  %blk = alloca i64, align 8, !dbg !109
  store i64 %call64, ptr %blk, align 8, !dbg !109
    #dbg_declare(ptr %blk, !99, !DIExpression(), !110)
  %self65 = load ptr, ptr %self, align 8, !dbg !111
  %v.i6466 = ptrtoint ptr %self65 to i64, !dbg !111
  %a.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !111
  %a.ptr68 = inttoptr i64 %call64 to ptr, !dbg !111
  %call69 = call i64 @HirDesugar.simplify_block(ptr %a.ptr67, ptr %a.ptr68), !dbg !111
  ret i64 %call69, !dbg !111

match.next56:                                     ; preds = %match.next41
  %ctor.ptr71 = call ptr @HirExpr.Match(), !dbg !111
  %ctag.ptr72 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr71, i32 0, i32 0, !dbg !111
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !111
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !111
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !111
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !111

match.arm70:                                      ; preds = %match.next56
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !111
  %pay.ptr78 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr277, i32 0, i32 1, !dbg !111
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !111
  %self80 = load ptr, ptr %self, align 8, !dbg !112
  %v.i6481 = ptrtoint ptr %self80 to i64, !dbg !112
  %a.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !112
  %a.ptr83 = inttoptr i64 %payload79 to ptr, !dbg !112
  %call84 = call i64 @HirDesugar.desugar_match_expr(ptr %a.ptr82, ptr %a.ptr83), !dbg !112
  ret i64 %call84, !dbg !112

match.next76:                                     ; preds = %match.next56
  %ctor.ptr86 = call ptr @HirExpr.Closure(), !dbg !112
  %ctag.ptr87 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr86, i32 0, i32 0, !dbg !112
  %ctag.i888 = load i8, ptr %ctag.ptr87, align 1, !dbg !112
  %ctag89 = zext i8 %ctag.i888 to i64, !dbg !112
  %match.cmp90 = icmp eq i64 %tag, %ctag89, !dbg !112
  br i1 %match.cmp90, label %match.arm85, label %match.next91, !dbg !112

match.arm85:                                      ; preds = %match.next76
  %subj.ptr292 = inttoptr i64 %v.i64 to ptr, !dbg !112
  %pay.ptr93 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr292, i32 0, i32 1, !dbg !112
  %payload94 = load i64, ptr %pay.ptr93, align 8, !dbg !112
  %self95 = load ptr, ptr %self, align 8, !dbg !113
  %v.i6496 = ptrtoint ptr %self95 to i64, !dbg !113
  %a.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !113
  %a.ptr98 = inttoptr i64 %payload94 to ptr, !dbg !113
  %call99 = call i64 @HirDesugar.desugar_closure(ptr %a.ptr97, ptr %a.ptr98), !dbg !113
  ret i64 %call99, !dbg !113

match.next91:                                     ; preds = %match.next76
  %ctor.ptr101 = call ptr @HirExpr.Index(), !dbg !113
  %ctag.ptr102 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr101, i32 0, i32 0, !dbg !113
  %ctag.i8103 = load i8, ptr %ctag.ptr102, align 1, !dbg !113
  %ctag104 = zext i8 %ctag.i8103 to i64, !dbg !113
  %match.cmp105 = icmp eq i64 %tag, %ctag104, !dbg !113
  br i1 %match.cmp105, label %match.arm100, label %match.next106, !dbg !113

match.arm100:                                     ; preds = %match.next91
  %subj.ptr2107 = inttoptr i64 %v.i64 to ptr, !dbg !113
  %pay.ptr108 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2107, i32 0, i32 1, !dbg !113
  %payload109 = load i64, ptr %pay.ptr108, align 8, !dbg !113
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !114
  %self110 = load ptr, ptr %self, align 8, !dbg !114
  %v.i64111 = ptrtoint ptr %self110 to i64, !dbg !114
  %s.ptr = inttoptr i64 %payload109 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !114
  %object = load i64, ptr %field, align 8, !dbg !114
  %a.ptr112 = inttoptr i64 %v.i64111 to ptr, !dbg !114
  %a.ptr113 = inttoptr i64 %object to ptr, !dbg !114
  %call114 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr112, ptr %a.ptr113), !dbg !114
  %r.nat = ptrtoint ptr %call114 to i64, !dbg !114
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !114
  store i64 %r.nat, ptr %field115, align 8, !dbg !114
  %self116 = load ptr, ptr %self, align 8, !dbg !114
  %v.i64117 = ptrtoint ptr %self116 to i64, !dbg !114
  %s.ptr118 = inttoptr i64 %payload109 to ptr, !dbg !114
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 1, !dbg !114
  %index = load i64, ptr %field119, align 8, !dbg !114
  %a.ptr120 = inttoptr i64 %v.i64117 to ptr, !dbg !114
  %a.ptr121 = inttoptr i64 %index to ptr, !dbg !114
  %call122 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr120, ptr %a.ptr121), !dbg !114
  %r.nat123 = ptrtoint ptr %call122 to i64, !dbg !114
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !114
  store i64 %r.nat123, ptr %field124, align 8, !dbg !114
  %s.ptr125 = inttoptr i64 %payload109 to ptr, !dbg !114
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 2, !dbg !114
  %pos = load i64, ptr %field126, align 8, !dbg !114
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !114
  store i64 %pos, ptr %field127, align 8, !dbg !114
  %s.ptr128 = inttoptr i64 %payload109 to ptr, !dbg !114
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 3, !dbg !114
  %typ = load i64, ptr %field129, align 8, !dbg !114
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !114
  store i64 %typ, ptr %field130, align 8, !dbg !114
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !114
  %enum.ptr = call ptr @HirExpr.Index(i64 %struct.i64), !dbg !114
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !114
  ret i64 %enum.i64, !dbg !114

match.next106:                                    ; preds = %match.next91
  %ctor.ptr132 = call ptr @HirExpr.FieldAccess(), !dbg !114
  %ctag.ptr133 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr132, i32 0, i32 0, !dbg !114
  %ctag.i8134 = load i8, ptr %ctag.ptr133, align 1, !dbg !114
  %ctag135 = zext i8 %ctag.i8134 to i64, !dbg !114
  %match.cmp136 = icmp eq i64 %tag, %ctag135, !dbg !114
  br i1 %match.cmp136, label %match.arm131, label %match.next137, !dbg !114

match.arm131:                                     ; preds = %match.next106
  %subj.ptr2138 = inttoptr i64 %v.i64 to ptr, !dbg !114
  %pay.ptr139 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2138, i32 0, i32 1, !dbg !114
  %payload140 = load i64, ptr %pay.ptr139, align 8, !dbg !114
  %struct141 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !115
  %self142 = load ptr, ptr %self, align 8, !dbg !115
  %v.i64143 = ptrtoint ptr %self142 to i64, !dbg !115
  %s.ptr144 = inttoptr i64 %payload140 to ptr, !dbg !115
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 0, !dbg !115
  %object146 = load i64, ptr %field145, align 8, !dbg !115
  %a.ptr147 = inttoptr i64 %v.i64143 to ptr, !dbg !115
  %a.ptr148 = inttoptr i64 %object146 to ptr, !dbg !115
  %call149 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr147, ptr %a.ptr148), !dbg !115
  %r.nat150 = ptrtoint ptr %call149 to i64, !dbg !115
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 0, !dbg !115
  store i64 %r.nat150, ptr %field151, align 8, !dbg !115
  %s.ptr152 = inttoptr i64 %payload140 to ptr, !dbg !115
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 1, !dbg !115
  %field_name = load i64, ptr %field153, align 8, !dbg !115
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 1, !dbg !115
  store i64 %field_name, ptr %field154, align 8, !dbg !115
  %s.ptr155 = inttoptr i64 %payload140 to ptr, !dbg !115
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 2, !dbg !115
  %field_index = load i64, ptr %field156, align 8, !dbg !115
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 2, !dbg !115
  store i64 %field_index, ptr %field157, align 8, !dbg !115
  %s.ptr158 = inttoptr i64 %payload140 to ptr, !dbg !115
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr158, i32 0, i32 3, !dbg !115
  %pos160 = load i64, ptr %field159, align 8, !dbg !115
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 3, !dbg !115
  store i64 %pos160, ptr %field161, align 8, !dbg !115
  %s.ptr162 = inttoptr i64 %payload140 to ptr, !dbg !115
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 4, !dbg !115
  %typ164 = load i64, ptr %field163, align 8, !dbg !115
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 4, !dbg !115
  store i64 %typ164, ptr %field165, align 8, !dbg !115
  %struct.i64166 = ptrtoint ptr %struct141 to i64, !dbg !115
  %enum.ptr167 = call ptr @HirExpr.FieldAccess(i64 %struct.i64166), !dbg !115
  %enum.i64168 = ptrtoint ptr %enum.ptr167 to i64, !dbg !115
  ret i64 %enum.i64168, !dbg !115

match.next137:                                    ; preds = %match.next106
  %ctor.ptr170 = call ptr @HirExpr.StructLit(), !dbg !115
  %ctag.ptr171 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr170, i32 0, i32 0, !dbg !115
  %ctag.i8172 = load i8, ptr %ctag.ptr171, align 1, !dbg !115
  %ctag173 = zext i8 %ctag.i8172 to i64, !dbg !115
  %match.cmp174 = icmp eq i64 %tag, %ctag173, !dbg !115
  br i1 %match.cmp174, label %match.arm169, label %match.next175, !dbg !115

match.arm169:                                     ; preds = %match.next137
  %subj.ptr2176 = inttoptr i64 %v.i64 to ptr, !dbg !115
  %pay.ptr177 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2176, i32 0, i32 1, !dbg !115
  %payload178 = load i64, ptr %pay.ptr177, align 8, !dbg !115
  %self179 = load ptr, ptr %self, align 8, !dbg !116
  %v.i64180 = ptrtoint ptr %self179 to i64, !dbg !116
  %a.ptr181 = inttoptr i64 %v.i64180 to ptr, !dbg !116
  %a.ptr182 = inttoptr i64 %payload178 to ptr, !dbg !116
  %call183 = call i64 @HirDesugar.desugar_struct_lit(ptr %a.ptr181, ptr %a.ptr182), !dbg !116
  ret i64 %call183, !dbg !116

match.next175:                                    ; preds = %match.next137
  %ctor.ptr185 = call ptr @HirExpr.ArrayLit(), !dbg !116
  %ctag.ptr186 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr185, i32 0, i32 0, !dbg !116
  %ctag.i8187 = load i8, ptr %ctag.ptr186, align 1, !dbg !116
  %ctag188 = zext i8 %ctag.i8187 to i64, !dbg !116
  %match.cmp189 = icmp eq i64 %tag, %ctag188, !dbg !116
  br i1 %match.cmp189, label %match.arm184, label %match.next190, !dbg !116

match.arm184:                                     ; preds = %match.next175
  %subj.ptr2191 = inttoptr i64 %v.i64 to ptr, !dbg !116
  %pay.ptr192 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2191, i32 0, i32 1, !dbg !116
  %payload193 = load i64, ptr %pay.ptr192, align 8, !dbg !116
  %self194 = load ptr, ptr %self, align 8, !dbg !117
  %v.i64195 = ptrtoint ptr %self194 to i64, !dbg !117
  %a.ptr196 = inttoptr i64 %v.i64195 to ptr, !dbg !117
  %a.ptr197 = inttoptr i64 %payload193 to ptr, !dbg !117
  %call198 = call i64 @HirDesugar.desugar_array_lit(ptr %a.ptr196, ptr %a.ptr197), !dbg !117
  ret i64 %call198, !dbg !117

match.next190:                                    ; preds = %match.next175
  %ctor.ptr200 = call ptr @HirExpr.Ident(), !dbg !117
  %ctag.ptr201 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr200, i32 0, i32 0, !dbg !117
  %ctag.i8202 = load i8, ptr %ctag.ptr201, align 1, !dbg !117
  %ctag203 = zext i8 %ctag.i8202 to i64, !dbg !117
  %match.cmp204 = icmp eq i64 %tag, %ctag203, !dbg !117
  br i1 %match.cmp204, label %match.arm199, label %match.next205, !dbg !117

match.arm199:                                     ; preds = %match.next190
  %subj.ptr2206 = inttoptr i64 %v.i64 to ptr, !dbg !117
  %pay.ptr207 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2206, i32 0, i32 1, !dbg !117
  %payload208 = load i64, ptr %pay.ptr207, align 8, !dbg !117
  %enum.ptr209 = call ptr @HirExpr.Ident(i64 %payload208), !dbg !118
  %enum.i64210 = ptrtoint ptr %enum.ptr209 to i64, !dbg !118
  ret i64 %enum.i64210, !dbg !118

match.next205:                                    ; preds = %match.next190
  %ctor.ptr212 = call ptr @HirExpr.IntLit(), !dbg !118
  %ctag.ptr213 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr212, i32 0, i32 0, !dbg !118
  %ctag.i8214 = load i8, ptr %ctag.ptr213, align 1, !dbg !118
  %ctag215 = zext i8 %ctag.i8214 to i64, !dbg !118
  %match.cmp216 = icmp eq i64 %tag, %ctag215, !dbg !118
  br i1 %match.cmp216, label %match.arm211, label %match.next217, !dbg !118

match.arm211:                                     ; preds = %match.next205
  %subj.ptr2218 = inttoptr i64 %v.i64 to ptr, !dbg !118
  %pay.ptr219 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2218, i32 0, i32 1, !dbg !118
  %payload220 = load i64, ptr %pay.ptr219, align 8, !dbg !118
  %enum.ptr221 = call ptr @HirExpr.IntLit(i64 %payload220), !dbg !119
  %enum.i64222 = ptrtoint ptr %enum.ptr221 to i64, !dbg !119
  ret i64 %enum.i64222, !dbg !119

match.next217:                                    ; preds = %match.next205
  %ctor.ptr224 = call ptr @HirExpr.FloatLit(), !dbg !119
  %ctag.ptr225 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr224, i32 0, i32 0, !dbg !119
  %ctag.i8226 = load i8, ptr %ctag.ptr225, align 1, !dbg !119
  %ctag227 = zext i8 %ctag.i8226 to i64, !dbg !119
  %match.cmp228 = icmp eq i64 %tag, %ctag227, !dbg !119
  br i1 %match.cmp228, label %match.arm223, label %match.next229, !dbg !119

match.arm223:                                     ; preds = %match.next217
  %subj.ptr2230 = inttoptr i64 %v.i64 to ptr, !dbg !119
  %pay.ptr231 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2230, i32 0, i32 1, !dbg !119
  %payload232 = load i64, ptr %pay.ptr231, align 8, !dbg !119
  %enum.ptr233 = call ptr @HirExpr.FloatLit(i64 %payload232), !dbg !120
  %enum.i64234 = ptrtoint ptr %enum.ptr233 to i64, !dbg !120
  ret i64 %enum.i64234, !dbg !120

match.next229:                                    ; preds = %match.next217
  %ctor.ptr236 = call ptr @HirExpr.StringLit(), !dbg !120
  %ctag.ptr237 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr236, i32 0, i32 0, !dbg !120
  %ctag.i8238 = load i8, ptr %ctag.ptr237, align 1, !dbg !120
  %ctag239 = zext i8 %ctag.i8238 to i64, !dbg !120
  %match.cmp240 = icmp eq i64 %tag, %ctag239, !dbg !120
  br i1 %match.cmp240, label %match.arm235, label %match.next241, !dbg !120

match.arm235:                                     ; preds = %match.next229
  %subj.ptr2242 = inttoptr i64 %v.i64 to ptr, !dbg !120
  %pay.ptr243 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2242, i32 0, i32 1, !dbg !120
  %payload244 = load i64, ptr %pay.ptr243, align 8, !dbg !120
  %enum.ptr245 = call ptr @HirExpr.StringLit(i64 %payload244), !dbg !121
  %enum.i64246 = ptrtoint ptr %enum.ptr245 to i64, !dbg !121
  ret i64 %enum.i64246, !dbg !121

match.next241:                                    ; preds = %match.next229
  %ctor.ptr248 = call ptr @HirExpr.BoolLit(), !dbg !121
  %ctag.ptr249 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr248, i32 0, i32 0, !dbg !121
  %ctag.i8250 = load i8, ptr %ctag.ptr249, align 1, !dbg !121
  %ctag251 = zext i8 %ctag.i8250 to i64, !dbg !121
  %match.cmp252 = icmp eq i64 %tag, %ctag251, !dbg !121
  br i1 %match.cmp252, label %match.arm247, label %match.end, !dbg !121

match.arm247:                                     ; preds = %match.next241
  %subj.ptr2253 = inttoptr i64 %v.i64 to ptr, !dbg !121
  %pay.ptr254 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2253, i32 0, i32 1, !dbg !121
  %payload255 = load i64, ptr %pay.ptr254, align 8, !dbg !121
  %enum.ptr256 = call ptr @HirExpr.BoolLit(i64 %payload255), !dbg !104
  %enum.i64257 = ptrtoint ptr %enum.ptr256 to i64, !dbg !104
  ret i64 %enum.i64257, !dbg !104
}

declare i64 @HirStmt.Expr()

declare i64 @HirStmt.VarDecl()

define i64 @HirDesugar.desugar_var_decl(ptr %0, ptr %1) !dbg !122 {
entry:
  %self = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %self, align 8, !dbg !66
  %v = alloca ptr, align 8, !dbg !66
  store ptr %1, ptr %v, align 8, !dbg !66
  %init = alloca i64, align 8, !dbg !125
  %etag = call i64 @Option.None(), !dbg !125
  store i64 %etag, ptr %init, align 8, !dbg !125
    #dbg_declare(ptr %init, !124, !DIExpression(), !126)
  %v1 = load i64, ptr %v, align 8, !dbg !125
  %xm.ptr = inttoptr i64 %v1 to ptr, !dbg !125
  %fget = call i64 @VarDeclHirStmt.__field_get_init(ptr %xm.ptr), !dbg !125
  %match.res = alloca i64, align 8, !dbg !125
  store i64 0, ptr %match.res, align 8, !dbg !125
  %tag = and i64 %fget, 255, !dbg !125
  %tag.val = call i64 @Option.Some(), !dbg !125
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !125
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !125

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !127
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !128
  %v8 = load i64, ptr %v, align 8, !dbg !128
  %s.ptr = inttoptr i64 %v8 to ptr, !dbg !128
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !128
  %name = load i64, ptr %field, align 8, !dbg !128
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !128
  store i64 %name, ptr %field9, align 8, !dbg !128
  %v10 = load i64, ptr %v, align 8, !dbg !128
  %s.ptr11 = inttoptr i64 %v10 to ptr, !dbg !128
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !128
  %id = load i64, ptr %field12, align 8, !dbg !128
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !128
  store i64 %id, ptr %field13, align 8, !dbg !128
  %v14 = load i64, ptr %v, align 8, !dbg !128
  %s.ptr15 = inttoptr i64 %v14 to ptr, !dbg !128
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !128
  %pos = load i64, ptr %field16, align 8, !dbg !128
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !128
  store i64 %pos, ptr %field17, align 8, !dbg !128
  %v18 = load i64, ptr %v, align 8, !dbg !128
  %s.ptr19 = inttoptr i64 %v18 to ptr, !dbg !128
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !128
  %typ = load i64, ptr %field20, align 8, !dbg !128
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !128
  store i64 %typ, ptr %field21, align 8, !dbg !128
  %init22 = load i64, ptr %init, align 8, !dbg !128
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !128
  store i64 %init22, ptr %field23, align 8, !dbg !128
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !128
  ret i64 %struct.i64, !dbg !128

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !125
  %tag2 = call i64 @Option.Some(), !dbg !127
  %self3 = load ptr, ptr %self, align 8, !dbg !127
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !127
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !127
  %a.ptr4 = inttoptr i64 %payload to ptr, !dbg !127
  %call = call i64 @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr4), !dbg !127
  %shl = shl i64 %call, 8, !dbg !127
  %enum = or i64 %shl, %tag2, !dbg !127
  store i64 %enum, ptr %init, align 8, !dbg !127
  store i64 %enum, ptr %match.res, align 8, !dbg !127
  br label %match.end, !dbg !127

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !127
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !127
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !127

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !127
}

declare i64 @HirStmt.ConstDecl()

define i64 @HirDesugar.desugar_const_decl(ptr %0, ptr %1) !dbg !129 {
entry:
  %self = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %self, align 8, !dbg !128
  %c = alloca ptr, align 8, !dbg !128
  store ptr %1, ptr %c, align 8, !dbg !128
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !130
  %c1 = load i64, ptr %c, align 8, !dbg !130
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !130
  %name = load i64, ptr %field, align 8, !dbg !130
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !130
  store i64 %name, ptr %field2, align 8, !dbg !130
  %c3 = load i64, ptr %c, align 8, !dbg !130
  %s.ptr4 = inttoptr i64 %c3 to ptr, !dbg !130
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !130
  %id = load i64, ptr %field5, align 8, !dbg !130
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !130
  store i64 %id, ptr %field6, align 8, !dbg !130
  %c7 = load i64, ptr %c, align 8, !dbg !130
  %s.ptr8 = inttoptr i64 %c7 to ptr, !dbg !130
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !130
  %pos = load i64, ptr %field9, align 8, !dbg !130
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !130
  store i64 %pos, ptr %field10, align 8, !dbg !130
  %c11 = load i64, ptr %c, align 8, !dbg !130
  %s.ptr12 = inttoptr i64 %c11 to ptr, !dbg !130
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !130
  %typ = load i64, ptr %field13, align 8, !dbg !130
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !130
  store i64 %typ, ptr %field14, align 8, !dbg !130
  %self15 = load ptr, ptr %self, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %self15 to i64, !dbg !130
  %c16 = load i64, ptr %c, align 8, !dbg !130
  %s.ptr17 = inttoptr i64 %c16 to ptr, !dbg !130
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !130
  %init = load i64, ptr %field18, align 8, !dbg !130
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !130
  %a.ptr19 = inttoptr i64 %init to ptr, !dbg !130
  %call = call i64 @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr19), !dbg !130
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !130
  store i64 %call, ptr %field20, align 8, !dbg !130
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !130
  ret i64 %struct.i64, !dbg !130
}

declare i64 @HirStmt.Assign()

declare i64 @HirStmt.Return()

define i64 @HirDesugar.desugar_return(ptr %0, ptr %1) !dbg !131 {
entry:
  %self = alloca ptr, align 8, !dbg !130
  store ptr %0, ptr %self, align 8, !dbg !130
  %r = alloca ptr, align 8, !dbg !130
  store ptr %1, ptr %r, align 8, !dbg !130
  %value = alloca i64, align 8, !dbg !134
  %etag = call i64 @Option.None(), !dbg !134
  store i64 %etag, ptr %value, align 8, !dbg !134
    #dbg_declare(ptr %value, !133, !DIExpression(), !135)
  %r1 = load i64, ptr %r, align 8, !dbg !134
  %xm.ptr = inttoptr i64 %r1 to ptr, !dbg !134
  %fget = call i64 @ReturnHirStmt.__field_get_value(ptr %xm.ptr), !dbg !134
  %match.res = alloca i64, align 8, !dbg !134
  store i64 0, ptr %match.res, align 8, !dbg !134
  %tag = and i64 %fget, 255, !dbg !134
  %tag.val = call i64 @Option.Some(), !dbg !134
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !134
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !134

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !136
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !137
  %r8 = load i64, ptr %r, align 8, !dbg !137
  %s.ptr = inttoptr i64 %r8 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !137
  %pos = load i64, ptr %field, align 8, !dbg !137
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !137
  store i64 %pos, ptr %field9, align 8, !dbg !137
  %value10 = load i64, ptr %value, align 8, !dbg !137
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !137
  store i64 %value10, ptr %field11, align 8, !dbg !137
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !137
  ret i64 %struct.i64, !dbg !137

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !134
  %tag2 = call i64 @Option.Some(), !dbg !136
  %self3 = load ptr, ptr %self, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !136
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !136
  %a.ptr4 = inttoptr i64 %payload to ptr, !dbg !136
  %call = call i64 @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr4), !dbg !136
  %shl = shl i64 %call, 8, !dbg !136
  %enum = or i64 %shl, %tag2, !dbg !136
  store i64 %enum, ptr %value, align 8, !dbg !136
  store i64 %enum, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !136
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !136
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !136

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !136
}

declare i64 @HirStmt.Loop()

define i64 @HirDesugar.desugar_loop(ptr %0, ptr %1) !dbg !101 {
entry:
  %self = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %self, align 8, !dbg !137
  %l = alloca ptr, align 8, !dbg !137
  store ptr %1, ptr %l, align 8, !dbg !137
  %cond = alloca i64, align 8, !dbg !138
  %etag = call i64 @Option.None(), !dbg !138
  store i64 %etag, ptr %cond, align 8, !dbg !138
    #dbg_declare(ptr %cond, !103, !DIExpression(), !139)
  %l1 = load i64, ptr %l, align 8, !dbg !138
  %xm.ptr = inttoptr i64 %l1 to ptr, !dbg !138
  %fget = call i64 @LoopHirStmt.__field_get_cond(ptr %xm.ptr), !dbg !138
  %match.res = alloca i64, align 8, !dbg !138
  store i64 0, ptr %match.res, align 8, !dbg !138
  %tag = and i64 %fget, 255, !dbg !138
  %tag.val = call i64 @Option.Some(), !dbg !138
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !138
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !138

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !140
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !100
  %l8 = load i64, ptr %l, align 8, !dbg !100
  %s.ptr = inttoptr i64 %l8 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !100
  %pos = load i64, ptr %field, align 8, !dbg !100
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !100
  store i64 %pos, ptr %field9, align 8, !dbg !100
  %cond10 = load i64, ptr %cond, align 8, !dbg !100
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !100
  store i64 %cond10, ptr %field11, align 8, !dbg !100
  %self12 = load ptr, ptr %self, align 8, !dbg !100
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !100
  %l14 = load i64, ptr %l, align 8, !dbg !100
  %s.ptr15 = inttoptr i64 %l14 to ptr, !dbg !100
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !100
  %body = load i64, ptr %field16, align 8, !dbg !100
  %a.ptr17 = inttoptr i64 %v.i6413 to ptr, !dbg !100
  %a.ptr18 = inttoptr i64 %body to ptr, !dbg !100
  %call19 = call i64 @HirDesugar.desugar_block(ptr %a.ptr17, ptr %a.ptr18), !dbg !100
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !100
  store i64 %call19, ptr %field20, align 8, !dbg !100
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !100
  ret i64 %struct.i64, !dbg !100

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !138
  %tag2 = call i64 @Option.Some(), !dbg !140
  %self3 = load ptr, ptr %self, align 8, !dbg !140
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !140
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !140
  %a.ptr4 = inttoptr i64 %payload to ptr, !dbg !140
  %call = call i64 @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr4), !dbg !140
  %shl = shl i64 %call, 8, !dbg !140
  %enum = or i64 %shl, %tag2, !dbg !140
  store i64 %enum, ptr %cond, align 8, !dbg !140
  store i64 %enum, ptr %match.res, align 8, !dbg !140
  br label %match.end, !dbg !140

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !140
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !140
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !140

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !140
}

declare i64 @HirStmt.Defer()

declare i64 @HirStmt.Errdefer()

declare i64 @HirStmt.Break()

declare i64 @HirStmt.Continue()

declare i64 @VarDeclHirStmt.__field_get_init(i64)

declare i64 @ReturnHirStmt.__field_get_value(i64)

declare i64 @LoopHirStmt.__field_get_cond(i64)

declare i64 @HirExpr.Binary()

define i64 @HirDesugar.fold_binary(ptr %0, ptr %1) !dbg !141 {
entry:
  %self = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %self, align 8, !dbg !104
  %b = alloca ptr, align 8, !dbg !104
  store ptr %1, ptr %b, align 8, !dbg !104
  %self1 = load ptr, ptr %self, align 8, !dbg !148
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !148
  %b2 = load i64, ptr %b, align 8, !dbg !148
  %xm.ptr = inttoptr i64 %b2 to ptr, !dbg !148
  %fget = call i64 @BinaryHirExpr.__field_get_left(ptr %xm.ptr), !dbg !148
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !148
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !148
  %call = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !148
  %r.nat = ptrtoint ptr %call to i64, !dbg !148
  %left = alloca i64, align 8, !dbg !148
  store i64 %r.nat, ptr %left, align 8, !dbg !148
    #dbg_declare(ptr %left, !143, !DIExpression(), !149)
  %self4 = load ptr, ptr %self, align 8, !dbg !150
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !150
  %b6 = load i64, ptr %b, align 8, !dbg !150
  %xm.ptr7 = inttoptr i64 %b6 to ptr, !dbg !150
  %fget8 = call i64 @BinaryHirExpr.__field_get_right(ptr %xm.ptr7), !dbg !150
  %a.ptr9 = inttoptr i64 %v.i645 to ptr, !dbg !150
  %a.ptr10 = inttoptr i64 %fget8 to ptr, !dbg !150
  %call11 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr9, ptr %a.ptr10), !dbg !150
  %r.nat12 = ptrtoint ptr %call11 to i64, !dbg !150
  %right = alloca i64, align 8, !dbg !150
  store i64 %r.nat12, ptr %right, align 8, !dbg !150
    #dbg_declare(ptr %right, !144, !DIExpression(), !151)
  %b13 = load i64, ptr %b, align 8, !dbg !152
  %xm.ptr14 = inttoptr i64 %b13 to ptr, !dbg !152
  %fget15 = call i64 @BinaryHirExpr.__field_get_op(ptr %xm.ptr14), !dbg !152
  %b16 = load i64, ptr %b, align 8, !dbg !152
  %xm.ptr17 = inttoptr i64 %b16 to ptr, !dbg !152
  %fget18 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr17), !dbg !152
  %a.ptr19 = inttoptr i64 %r.nat to ptr, !dbg !152
  %a.ptr20 = inttoptr i64 %fget15 to ptr, !dbg !152
  %a.ptr21 = inttoptr i64 %r.nat12 to ptr, !dbg !152
  %a.ptr22 = inttoptr i64 %fget18 to ptr, !dbg !152
  %call23 = call ptr @try_fold_int_binary(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22), !dbg !152
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !152
  %int_result = alloca i64, align 8, !dbg !152
  store i64 %r.nat24, ptr %int_result, align 8, !dbg !152
    #dbg_declare(ptr %int_result, !145, !DIExpression(), !153)
  %match.res = alloca i64, align 8, !dbg !152
  store i64 0, ptr %match.res, align 8, !dbg !152
  %tag = and i64 %r.nat24, 255, !dbg !152
  %tag.val = call i64 @Option.Some(), !dbg !152
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !152
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !152

match.end:                                        ; preds = %match.arm31, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !154
  %b34 = load i64, ptr %b, align 8, !dbg !155
  %xm.ptr35 = inttoptr i64 %b34 to ptr, !dbg !155
  %fget36 = call i64 @BinaryHirExpr.__field_get_op(ptr %xm.ptr35), !dbg !155
  %b37 = load i64, ptr %b, align 8, !dbg !155
  %xm.ptr38 = inttoptr i64 %b37 to ptr, !dbg !155
  %fget39 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr38), !dbg !155
  %a.ptr40 = inttoptr i64 %r.nat to ptr, !dbg !155
  %a.ptr41 = inttoptr i64 %fget36 to ptr, !dbg !155
  %a.ptr42 = inttoptr i64 %r.nat12 to ptr, !dbg !155
  %a.ptr43 = inttoptr i64 %fget39 to ptr, !dbg !155
  %call44 = call ptr @try_fold_bool_binary(ptr %a.ptr40, ptr %a.ptr41, ptr %a.ptr42, ptr %a.ptr43), !dbg !155
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !155
  %bool_result = alloca i64, align 8, !dbg !155
  store i64 %r.nat45, ptr %bool_result, align 8, !dbg !155
    #dbg_declare(ptr %bool_result, !146, !DIExpression(), !156)
  %match.res46 = alloca i64, align 8, !dbg !155
  store i64 0, ptr %match.res46, align 8, !dbg !155
  %tag47 = and i64 %r.nat45, 255, !dbg !155
  %tag.val50 = call i64 @Option.Some(), !dbg !155
  %match.cmp51 = icmp eq i64 %tag47, %tag.val50, !dbg !155
  br i1 %match.cmp51, label %match.arm49, label %match.next52, !dbg !155

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %r.nat24, 8, !dbg !152
  %self25 = load ptr, ptr %self, align 8, !dbg !157
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !157
  %s.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !157
  %changes_made = load i64, ptr %field, align 8, !dbg !157
  %add = add i64 %changes_made, 1, !dbg !157
  %self27 = load ptr, ptr %self, align 8, !dbg !157
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !157
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !157
  %field30 = getelementptr inbounds nuw { i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !157
  store i64 %add, ptr %field30, align 8, !dbg !157
  ret i64 %payload, !dbg !154

match.next:                                       ; preds = %entry
  %tag.val32 = call i64 @Option.None(), !dbg !154
  %match.cmp33 = icmp eq i64 %tag, %tag.val32, !dbg !154
  br i1 %match.cmp33, label %match.arm31, label %match.end, !dbg !154

match.arm31:                                      ; preds = %match.next
  br label %match.end, !dbg !154

match.end48:                                      ; preds = %match.arm64, %match.next52
  %match.val67 = load i64, ptr %match.res46, align 8, !dbg !158
  %b68 = load i64, ptr %b, align 8, !dbg !159
  %xm.ptr69 = inttoptr i64 %b68 to ptr, !dbg !159
  %fget70 = call i64 @BinaryHirExpr.__field_get_op(ptr %xm.ptr69), !dbg !159
  %b71 = load i64, ptr %b, align 8, !dbg !159
  %xm.ptr72 = inttoptr i64 %b71 to ptr, !dbg !159
  %fget73 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr72), !dbg !159
  %a.ptr74 = inttoptr i64 %r.nat to ptr, !dbg !159
  %a.ptr75 = inttoptr i64 %fget70 to ptr, !dbg !159
  %a.ptr76 = inttoptr i64 %r.nat12 to ptr, !dbg !159
  %a.ptr77 = inttoptr i64 %fget73 to ptr, !dbg !159
  %call78 = call ptr @try_fold_string_binary(ptr %a.ptr74, ptr %a.ptr75, ptr %a.ptr76, ptr %a.ptr77), !dbg !159
  %r.nat79 = ptrtoint ptr %call78 to i64, !dbg !159
  %str_result = alloca i64, align 8, !dbg !159
  store i64 %r.nat79, ptr %str_result, align 8, !dbg !159
    #dbg_declare(ptr %str_result, !147, !DIExpression(), !160)
  %match.res80 = alloca i64, align 8, !dbg !159
  store i64 0, ptr %match.res80, align 8, !dbg !159
  %tag81 = and i64 %r.nat79, 255, !dbg !159
  %tag.val84 = call i64 @Option.Some(), !dbg !159
  %match.cmp85 = icmp eq i64 %tag81, %tag.val84, !dbg !159
  br i1 %match.cmp85, label %match.arm83, label %match.next86, !dbg !159

match.arm49:                                      ; preds = %match.end
  %payload53 = ashr i64 %r.nat45, 8, !dbg !155
  %self54 = load ptr, ptr %self, align 8, !dbg !161
  %v.i6455 = ptrtoint ptr %self54 to i64, !dbg !161
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !161
  %field57 = getelementptr inbounds nuw { i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !161
  %changes_made58 = load i64, ptr %field57, align 8, !dbg !161
  %add59 = add i64 %changes_made58, 1, !dbg !161
  %self60 = load ptr, ptr %self, align 8, !dbg !161
  %v.i6461 = ptrtoint ptr %self60 to i64, !dbg !161
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !161
  %field63 = getelementptr inbounds nuw { i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !161
  store i64 %add59, ptr %field63, align 8, !dbg !161
  ret i64 %payload53, !dbg !158

match.next52:                                     ; preds = %match.end
  %tag.val65 = call i64 @Option.None(), !dbg !158
  %match.cmp66 = icmp eq i64 %tag47, %tag.val65, !dbg !158
  br i1 %match.cmp66, label %match.arm64, label %match.end48, !dbg !158

match.arm64:                                      ; preds = %match.next52
  br label %match.end48, !dbg !158

match.end82:                                      ; preds = %match.arm98, %match.next86
  %match.val101 = load i64, ptr %match.res80, align 8, !dbg !162
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !163
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !163
  store i64 %r.nat, ptr %field102, align 8, !dbg !163
  %b103 = load i64, ptr %b, align 8, !dbg !163
  %s.ptr104 = inttoptr i64 %b103 to ptr, !dbg !163
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 1, !dbg !163
  %op = load i64, ptr %field105, align 8, !dbg !163
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !163
  store i64 %op, ptr %field106, align 8, !dbg !163
  %b107 = load i64, ptr %b, align 8, !dbg !163
  %s.ptr108 = inttoptr i64 %b107 to ptr, !dbg !163
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !163
  %pos = load i64, ptr %field109, align 8, !dbg !163
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !163
  store i64 %pos, ptr %field110, align 8, !dbg !163
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !163
  store i64 %r.nat12, ptr %field111, align 8, !dbg !163
  %b112 = load i64, ptr %b, align 8, !dbg !163
  %s.ptr113 = inttoptr i64 %b112 to ptr, !dbg !163
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 4, !dbg !163
  %typ = load i64, ptr %field114, align 8, !dbg !163
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !163
  store i64 %typ, ptr %field115, align 8, !dbg !163
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !163
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !163
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !163
  ret i64 %enum.i64, !dbg !163

match.arm83:                                      ; preds = %match.end48
  %payload87 = ashr i64 %r.nat79, 8, !dbg !159
  %self88 = load ptr, ptr %self, align 8, !dbg !164
  %v.i6489 = ptrtoint ptr %self88 to i64, !dbg !164
  %s.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !164
  %field91 = getelementptr inbounds nuw { i64 }, ptr %s.ptr90, i32 0, i32 0, !dbg !164
  %changes_made92 = load i64, ptr %field91, align 8, !dbg !164
  %add93 = add i64 %changes_made92, 1, !dbg !164
  %self94 = load ptr, ptr %self, align 8, !dbg !164
  %v.i6495 = ptrtoint ptr %self94 to i64, !dbg !164
  %s.ptr96 = inttoptr i64 %v.i6495 to ptr, !dbg !164
  %field97 = getelementptr inbounds nuw { i64 }, ptr %s.ptr96, i32 0, i32 0, !dbg !164
  store i64 %add93, ptr %field97, align 8, !dbg !164
  ret i64 %payload87, !dbg !162

match.next86:                                     ; preds = %match.end48
  %tag.val99 = call i64 @Option.None(), !dbg !162
  %match.cmp100 = icmp eq i64 %tag81, %tag.val99, !dbg !162
  br i1 %match.cmp100, label %match.arm98, label %match.end82, !dbg !162

match.arm98:                                      ; preds = %match.next86
  br label %match.end82, !dbg !162
}

declare i64 @HirExpr.Unary()

define i64 @HirDesugar.fold_unary(ptr %0, ptr %1) !dbg !165 {
entry:
  %self = alloca ptr, align 8, !dbg !163
  store ptr %0, ptr %self, align 8, !dbg !163
  %u = alloca ptr, align 8, !dbg !163
  store ptr %1, ptr %u, align 8, !dbg !163
  %self1 = load ptr, ptr %self, align 8, !dbg !169
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !169
  %u2 = load i64, ptr %u, align 8, !dbg !169
  %xm.ptr = inttoptr i64 %u2 to ptr, !dbg !169
  %fget = call i64 @UnaryHirExpr.__field_get_operand(ptr %xm.ptr), !dbg !169
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !169
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !169
  %call = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !169
  %r.nat = ptrtoint ptr %call to i64, !dbg !169
  %operand = alloca i64, align 8, !dbg !169
  store i64 %r.nat, ptr %operand, align 8, !dbg !169
    #dbg_declare(ptr %operand, !167, !DIExpression(), !170)
  %u4 = load i64, ptr %u, align 8, !dbg !171
  %xm.ptr5 = inttoptr i64 %u4 to ptr, !dbg !171
  %fget6 = call i64 @UnaryHirExpr.__field_get_op(ptr %xm.ptr5), !dbg !171
  %u7 = load i64, ptr %u, align 8, !dbg !171
  %xm.ptr8 = inttoptr i64 %u7 to ptr, !dbg !171
  %fget9 = call i64 @UnaryHirExpr.__field_get_pos(ptr %xm.ptr8), !dbg !171
  %a.ptr10 = inttoptr i64 %fget6 to ptr, !dbg !171
  %a.ptr11 = inttoptr i64 %r.nat to ptr, !dbg !171
  %a.ptr12 = inttoptr i64 %fget9 to ptr, !dbg !171
  %call13 = call ptr @try_fold_unary(ptr %a.ptr10, ptr %a.ptr11, ptr %a.ptr12), !dbg !171
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !171
  %result = alloca i64, align 8, !dbg !171
  store i64 %r.nat14, ptr %result, align 8, !dbg !171
    #dbg_declare(ptr %result, !168, !DIExpression(), !172)
  %match.res = alloca i64, align 8, !dbg !171
  store i64 0, ptr %match.res, align 8, !dbg !171
  %tag = and i64 %r.nat14, 255, !dbg !171
  %tag.val = call i64 @Option.Some(), !dbg !171
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !171
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !171

match.end:                                        ; preds = %match.arm21, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !173
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !174
  %u24 = load i64, ptr %u, align 8, !dbg !174
  %s.ptr25 = inttoptr i64 %u24 to ptr, !dbg !174
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !174
  %op = load i64, ptr %field26, align 8, !dbg !174
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !174
  store i64 %op, ptr %field27, align 8, !dbg !174
  %u28 = load i64, ptr %u, align 8, !dbg !174
  %s.ptr29 = inttoptr i64 %u28 to ptr, !dbg !174
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !174
  %pos = load i64, ptr %field30, align 8, !dbg !174
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !174
  store i64 %pos, ptr %field31, align 8, !dbg !174
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !174
  store i64 %r.nat, ptr %field32, align 8, !dbg !174
  %u33 = load i64, ptr %u, align 8, !dbg !174
  %s.ptr34 = inttoptr i64 %u33 to ptr, !dbg !174
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !174
  %typ = load i64, ptr %field35, align 8, !dbg !174
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !174
  store i64 %typ, ptr %field36, align 8, !dbg !174
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !174
  %enum.ptr = call ptr @HirExpr.Unary(i64 %struct.i64), !dbg !174
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !174
  ret i64 %enum.i64, !dbg !174

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %r.nat14, 8, !dbg !171
  %self15 = load ptr, ptr %self, align 8, !dbg !175
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !175
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !175
  %changes_made = load i64, ptr %field, align 8, !dbg !175
  %add = add i64 %changes_made, 1, !dbg !175
  %self17 = load ptr, ptr %self, align 8, !dbg !175
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !175
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !175
  %field20 = getelementptr inbounds nuw { i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !175
  store i64 %add, ptr %field20, align 8, !dbg !175
  ret i64 %payload, !dbg !173

match.next:                                       ; preds = %entry
  %tag.val22 = call i64 @Option.None(), !dbg !173
  %match.cmp23 = icmp eq i64 %tag, %tag.val22, !dbg !173
  br i1 %match.cmp23, label %match.arm21, label %match.end, !dbg !173

match.arm21:                                      ; preds = %match.next
  br label %match.end, !dbg !173
}

declare i64 @HirExpr.If()

define i64 @HirDesugar.eliminate_dead_branches(ptr %0, ptr %1) !dbg !82 {
entry:
  %self = alloca ptr, align 8, !dbg !174
  store ptr %0, ptr %self, align 8, !dbg !174
  %e = alloca ptr, align 8, !dbg !174
  store ptr %1, ptr %e, align 8, !dbg !174
  %self1 = load ptr, ptr %self, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !176
  %e2 = load i64, ptr %e, align 8, !dbg !176
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !176
  %fget = call i64 @IfHirExpr.__field_get_cond(ptr %xm.ptr), !dbg !176
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !176
  %call = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !176
  %r.nat = ptrtoint ptr %call to i64, !dbg !176
  %cond = alloca i64, align 8, !dbg !176
  store i64 %r.nat, ptr %cond, align 8, !dbg !176
    #dbg_declare(ptr %cond, !84, !DIExpression(), !177)
  %self4 = load ptr, ptr %self, align 8, !dbg !178
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !178
  %e6 = load i64, ptr %e, align 8, !dbg !178
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !178
  %fget8 = call i64 @IfHirExpr.__field_get_then_block(ptr %xm.ptr7), !dbg !178
  %a.ptr9 = inttoptr i64 %v.i645 to ptr, !dbg !178
  %a.ptr10 = inttoptr i64 %fget8 to ptr, !dbg !178
  %call11 = call i64 @HirDesugar.desugar_block(ptr %a.ptr9, ptr %a.ptr10), !dbg !178
  %then_blk = alloca i64, align 8, !dbg !178
  store i64 %call11, ptr %then_blk, align 8, !dbg !178
    #dbg_declare(ptr %then_blk, !85, !DIExpression(), !179)
  %else_br = alloca i64, align 8, !dbg !180
  %etag = call i64 @Option.None(), !dbg !180
  store i64 %etag, ptr %else_br, align 8, !dbg !180
    #dbg_declare(ptr %else_br, !86, !DIExpression(), !181)
  %e12 = load i64, ptr %e, align 8, !dbg !180
  %xm.ptr13 = inttoptr i64 %e12 to ptr, !dbg !180
  %fget14 = call i64 @IfHirExpr.__field_get_else_branch(ptr %xm.ptr13), !dbg !180
  %match.res = alloca i64, align 8, !dbg !180
  store i64 0, ptr %match.res, align 8, !dbg !180
  %tag = and i64 %fget14, 255, !dbg !180
  %tag.val = call i64 @Option.Some(), !dbg !180
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !180
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !180

match.end:                                        ; preds = %match.arm22, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !182
  %match.res25 = alloca i64, align 8, !dbg !182
  store i64 0, ptr %match.res25, align 8, !dbg !182
  %is.null = icmp eq i64 %r.nat, 0, !dbg !182
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !182

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget14, 8, !dbg !180
  %tag15 = call i64 @Option.Some(), !dbg !182
  %self16 = load ptr, ptr %self, align 8, !dbg !182
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !182
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !182
  %a.ptr19 = inttoptr i64 %payload to ptr, !dbg !182
  %call20 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr18, ptr %a.ptr19), !dbg !182
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !182
  %shl = shl i64 %r.nat21, 8, !dbg !182
  %enum = or i64 %shl, %tag15, !dbg !182
  store i64 %enum, ptr %else_br, align 8, !dbg !182
  store i64 %enum, ptr %match.res, align 8, !dbg !182
  br label %match.end, !dbg !182

match.next:                                       ; preds = %entry
  %tag.val23 = call i64 @Option.None(), !dbg !182
  %match.cmp24 = icmp eq i64 %tag, %tag.val23, !dbg !182
  br i1 %match.cmp24, label %match.arm22, label %match.end, !dbg !182

match.arm22:                                      ; preds = %match.next
  br label %match.end, !dbg !182

tag.gep:                                          ; preds = %match.end
  %subj.ptr = inttoptr i64 %r.nat to ptr, !dbg !182
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !182
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !182
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !182
  br label %tag.done, !dbg !182

tag.null:                                         ; preds = %match.end
  %tag.mask = and i64 %r.nat, 255, !dbg !182
  br label %tag.done, !dbg !182

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag26 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !182
  %ctor.ptr = call ptr @HirExpr.BoolLit(), !dbg !182
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !182
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !182
  %ctag = zext i8 %ctag.i8 to i64, !dbg !182
  %match.cmp29 = icmp eq i64 %tag26, %ctag, !dbg !182
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !182

match.end27:                                      ; preds = %match.arm70, %match.end54
  %match.val71 = load i64, ptr %match.res25, align 8, !dbg !183
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %e72 = load i64, ptr %e, align 8, !dbg !81
  %s.ptr73 = inttoptr i64 %e72 to ptr, !dbg !81
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !81
  %pos = load i64, ptr %field74, align 8, !dbg !81
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !81
  store i64 %pos, ptr %field75, align 8, !dbg !81
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !81
  store i64 %r.nat, ptr %field76, align 8, !dbg !81
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !81
  store i64 %call11, ptr %field77, align 8, !dbg !81
  %else_br78 = load i64, ptr %else_br, align 8, !dbg !81
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !81
  store i64 %else_br78, ptr %field79, align 8, !dbg !81
  %e80 = load i64, ptr %e, align 8, !dbg !81
  %s.ptr81 = inttoptr i64 %e80 to ptr, !dbg !81
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 4, !dbg !81
  %typ = load i64, ptr %field82, align 8, !dbg !81
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !81
  store i64 %typ, ptr %field83, align 8, !dbg !81
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !81
  %enum.ptr84 = call ptr @HirExpr.If(i64 %struct.i64), !dbg !81
  %enum.i6485 = ptrtoint ptr %enum.ptr84 to i64, !dbg !81
  ret i64 %enum.i6485, !dbg !81

match.arm28:                                      ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !182
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !182
  %payload31 = load i64, ptr %pay.ptr, align 8, !dbg !182
  %xm.ptr32 = inttoptr i64 %payload31 to ptr, !dbg !182
  %fget33 = call i64 @BoolLitHirExpr.__field_get_value(ptr %xm.ptr32), !dbg !182
  %cond34 = trunc i64 %fget33 to i1, !dbg !182
  br i1 %cond34, label %then, label %else, !dbg !182

match.next30:                                     ; preds = %tag.done
  br label %match.arm70, !dbg !183

then:                                             ; preds = %match.arm28
  %self35 = load ptr, ptr %self, align 8, !dbg !184
  %v.i6436 = ptrtoint ptr %self35 to i64, !dbg !184
  %s.ptr = inttoptr i64 %v.i6436 to ptr, !dbg !184
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !184
  %changes_made = load i64, ptr %field, align 8, !dbg !184
  %add = add i64 %changes_made, 1, !dbg !184
  %self37 = load ptr, ptr %self, align 8, !dbg !184
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !184
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !184
  %field40 = getelementptr inbounds nuw { i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !184
  store i64 %add, ptr %field40, align 8, !dbg !184
  %enum.ptr = call ptr @HirExpr.Block(i64 %call11), !dbg !185
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !185
  ret i64 %enum.i64, !dbg !185

else:                                             ; preds = %match.arm28
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  %self41 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6442 = ptrtoint ptr %self41 to i64, !dbg !186
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !186
  %field44 = getelementptr inbounds nuw { i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !186
  %changes_made45 = load i64, ptr %field44, align 8, !dbg !186
  %add46 = add i64 %changes_made45, 1, !dbg !186
  %self47 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6448 = ptrtoint ptr %self47 to i64, !dbg !186
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !186
  %field50 = getelementptr inbounds nuw { i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !186
  store i64 %add46, ptr %field50, align 8, !dbg !186
  %else_br51 = load i64, ptr %else_br, align 8, !dbg !186
  %match.res52 = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res52, align 8, !dbg !186
  %tag53 = and i64 %else_br51, 255, !dbg !186
  %tag.val56 = call i64 @Option.Some(), !dbg !186
  %match.cmp57 = icmp eq i64 %tag53, %tag.val56, !dbg !186
  br i1 %match.cmp57, label %match.arm55, label %match.next58, !dbg !186

match.end54:                                      ; preds = %match.next58
  %match.val69 = load i64, ptr %match.res52, align 8, !dbg !183
  store i64 %match.val69, ptr %match.res25, align 8, !dbg !183
  br label %match.end27, !dbg !183

match.arm55:                                      ; preds = %merge
  %payload59 = ashr i64 %else_br51, 8, !dbg !186
  ret i64 %payload59, !dbg !187

match.next58:                                     ; preds = %merge
  %tag.val61 = call i64 @Option.None(), !dbg !187
  %match.cmp62 = icmp eq i64 %tag53, %tag.val61, !dbg !187
  br i1 %match.cmp62, label %match.arm60, label %match.end54, !dbg !187

match.arm60:                                      ; preds = %match.next58
  %e63 = load i64, ptr %e, align 8, !dbg !183
  %xm.ptr64 = inttoptr i64 %e63 to ptr, !dbg !183
  %fget65 = call i64 @IfHirExpr.__field_get_pos(ptr %xm.ptr64), !dbg !183
  %call66 = call i64 @hir_block_empty(i64 %fget65), !dbg !183
  %enum.ptr67 = call ptr @HirExpr.Block(i64 %call66), !dbg !183
  %enum.i6468 = ptrtoint ptr %enum.ptr67 to i64, !dbg !183
  ret i64 %enum.i6468, !dbg !183

match.arm70:                                      ; preds = %match.next30
  br label %match.end27, !dbg !183
}

declare i64 @HirExpr.Call()

define i64 @HirDesugar.desugar_call(ptr %0, ptr %1) !dbg !188 {
entry:
  %self = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %self, align 8, !dbg !93
  %c = alloca ptr, align 8, !dbg !93
  store ptr %1, ptr %c, align 8, !dbg !93
  %args = alloca i64, align 8, !dbg !199
  %call = call i64 @List.new(), !dbg !199
  store i64 %call, ptr %args, align 8, !dbg !199
    #dbg_declare(ptr %args, !190, !DIExpression(), !200)
  %c1 = load i64, ptr %c, align 8, !dbg !201
  %xm.ptr = inttoptr i64 %c1 to ptr, !dbg !201
  %fget = call i64 @CallHirExpr.__field_get_args(ptr %xm.ptr), !dbg !201
  %len = call i64 @List.len(i64 %fget), !dbg !201
  %__iter_i = alloca i64, align 8, !dbg !201
  %a = alloca i64, align 8, !dbg !201
  store i64 0, ptr %__iter_i, align 8, !dbg !201
  br label %iter.cond, !dbg !201

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !201
  %cmp = icmp slt i64 %i, %len, !dbg !201
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !201

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !201
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !201
  store i64 %elem, ptr %a, align 8, !dbg !201
  %args2 = load i64, ptr %args, align 8, !dbg !201
  %self3 = load ptr, ptr %self, align 8, !dbg !201
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !201
  %a4 = load i64, ptr %a, align 8, !dbg !201
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !201
  %a.ptr5 = inttoptr i64 %a4 to ptr, !dbg !201
  %call6 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !201
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !201
  %call7 = call i64 @List.push(i64 %args2, i64 %r.nat), !dbg !201
  br label %iter.inc, !dbg !201

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !201
  %i.next = add i64 %i.inc, 1, !dbg !201
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !201
  br label %iter.cond, !dbg !201

iter.end:                                         ; preds = %iter.cond
  %c8 = load i64, ptr %c, align 8, !dbg !201
  %xm.ptr9 = inttoptr i64 %c8 to ptr, !dbg !201
  %fget10 = call i64 @CallHirExpr.__field_get_func(ptr %xm.ptr9), !dbg !201
  %match.res = alloca i64, align 8, !dbg !201
  store i64 0, ptr %match.res, align 8, !dbg !201
  %is.null = icmp eq i64 %fget10, 0, !dbg !201
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !201

tag.gep:                                          ; preds = %iter.end
  %subj.ptr = inttoptr i64 %fget10 to ptr, !dbg !201
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !201
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !201
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !201
  br label %tag.done, !dbg !201

tag.null:                                         ; preds = %iter.end
  %tag.mask = and i64 %fget10, 255, !dbg !201
  br label %tag.done, !dbg !201

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !201
  %ctor.ptr = call ptr @HirExpr.FieldAccess(), !dbg !201
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !201
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !201
  %ctag = zext i8 %ctag.i8 to i64, !dbg !201
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !201
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !201

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !202
  ret i64 %match.val, !dbg !202

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget10 to ptr, !dbg !201
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !201
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !201
  %self11 = load ptr, ptr %self, align 8, !dbg !203
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !203
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !203
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !203
  %object = load i64, ptr %field, align 8, !dbg !203
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !203
  %a.ptr14 = inttoptr i64 %object to ptr, !dbg !203
  %call15 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr13, ptr %a.ptr14), !dbg !203
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !203
  %obj = alloca i64, align 8, !dbg !203
  store i64 %r.nat16, ptr %obj, align 8, !dbg !203
    #dbg_declare(ptr %obj, !191, !DIExpression(), !204)
  %call17 = call i64 @hir_expr_type(i64 %r.nat16), !dbg !205
  %obj_type = alloca i64, align 8, !dbg !205
  store i64 %call17, ptr %obj_type, align 8, !dbg !205
    #dbg_declare(ptr %obj_type, !192, !DIExpression(), !206)
  %a.ptr18 = inttoptr i64 %call17 to ptr, !dbg !207
  %call19 = call ptr @extract_type_name(ptr %a.ptr18), !dbg !207
  %r.nat20 = ptrtoint ptr %call19 to i64, !dbg !207
  %type_name = alloca i64, align 8, !dbg !207
  store i64 %r.nat20, ptr %type_name, align 8, !dbg !207
    #dbg_declare(ptr %type_name, !193, !DIExpression(), !208)
  %streq = call i64 @str_eq(i64 %r.nat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !207
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !207
  %strne = zext i1 %strne.cmp to i64, !dbg !207
  %cond = trunc i64 %strne to i1, !dbg !207
  br i1 %cond, label %then, label %else, !dbg !207

match.next:                                       ; preds = %tag.done
  br label %match.arm113, !dbg !209

then:                                             ; preds = %match.arm
  %self21 = load ptr, ptr %self, align 8, !dbg !210
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !210
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !210
  %field24 = getelementptr inbounds nuw { i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !210
  %changes_made = load i64, ptr %field24, align 8, !dbg !210
  %add = add i64 %changes_made, 1, !dbg !210
  %self25 = load ptr, ptr %self, align 8, !dbg !210
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !210
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !210
  %field28 = getelementptr inbounds nuw { i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !210
  store i64 %add, ptr %field28, align 8, !dbg !210
  %concat = call ptr @__vela_string_concat(i64 %r.nat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !211
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !211
  %field29 = call i64 @FieldAccessHirExpr.__field_get_field_name(i64 %payload), !dbg !211
  %istr = call ptr @__vela_i64_to_string(i64 %field29), !dbg !211
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !211
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !211
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !211
  %qualified = alloca i64, align 8, !dbg !211
  store i64 %concat.i6431, ptr %qualified, align 8, !dbg !211
    #dbg_declare(ptr %qualified, !194, !DIExpression(), !212)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !213
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !213
  store i64 %concat.i6431, ptr %field32, align 8, !dbg !213
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !213
  store i64 0, ptr %field33, align 8, !dbg !213
  %s.ptr34 = inttoptr i64 %payload to ptr, !dbg !213
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !213
  %pos = load i64, ptr %field35, align 8, !dbg !213
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !213
  store i64 %pos, ptr %field36, align 8, !dbg !213
  %c37 = load i64, ptr %c, align 8, !dbg !213
  %xm.ptr38 = inttoptr i64 %c37 to ptr, !dbg !213
  %fget39 = call i64 @CallHirExpr.__field_get_typ(ptr %xm.ptr38), !dbg !213
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !213
  store i64 %fget39, ptr %field40, align 8, !dbg !213
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !213
  %enum.ptr = call ptr @HirExpr.Ident(i64 %struct.i64), !dbg !213
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !213
  %func_ident = alloca i64, align 8, !dbg !213
  store i64 %enum.i64, ptr %func_ident, align 8, !dbg !213
    #dbg_declare(ptr %func_ident, !195, !DIExpression(), !214)
  %new_args = alloca i64, align 8, !dbg !215
  %call41 = call i64 @List.new(), !dbg !215
  store i64 %call41, ptr %new_args, align 8, !dbg !215
    #dbg_declare(ptr %new_args, !196, !DIExpression(), !216)
  %new_args42 = load i64, ptr %new_args, align 8, !dbg !215
  %call43 = call i64 @List.push(i64 %new_args42, i64 %r.nat16), !dbg !215
  %args44 = load i64, ptr %args, align 8, !dbg !217
  %len45 = call i64 @List.len(i64 %args44), !dbg !217
  %__iter_i46 = alloca i64, align 8, !dbg !217
  %a47 = alloca i64, align 8, !dbg !217
  store i64 0, ptr %__iter_i46, align 8, !dbg !217
  br label %iter.cond48, !dbg !217

else:                                             ; preds = %match.arm
  br label %merge, !dbg !218

merge:                                            ; preds = %else
  %struct77 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !219
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 0, !dbg !219
  store i64 %r.nat16, ptr %field78, align 8, !dbg !219
  %s.ptr79 = inttoptr i64 %payload to ptr, !dbg !219
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 1, !dbg !219
  %field_name = load i64, ptr %field80, align 8, !dbg !219
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 1, !dbg !219
  store i64 %field_name, ptr %field81, align 8, !dbg !219
  %s.ptr82 = inttoptr i64 %payload to ptr, !dbg !219
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 2, !dbg !219
  %field_index = load i64, ptr %field83, align 8, !dbg !219
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 2, !dbg !219
  store i64 %field_index, ptr %field84, align 8, !dbg !219
  %s.ptr85 = inttoptr i64 %payload to ptr, !dbg !219
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 3, !dbg !219
  %pos87 = load i64, ptr %field86, align 8, !dbg !219
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 3, !dbg !219
  store i64 %pos87, ptr %field88, align 8, !dbg !219
  %s.ptr89 = inttoptr i64 %payload to ptr, !dbg !219
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 4, !dbg !219
  %typ91 = load i64, ptr %field90, align 8, !dbg !219
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 4, !dbg !219
  store i64 %typ91, ptr %field92, align 8, !dbg !219
  %struct.i6493 = ptrtoint ptr %struct77 to i64, !dbg !219
  %enum.ptr94 = call ptr @HirExpr.FieldAccess(i64 %struct.i6493), !dbg !219
  %enum.i6495 = ptrtoint ptr %enum.ptr94 to i64, !dbg !219
  %new_fa = alloca i64, align 8, !dbg !219
  store i64 %enum.i6495, ptr %new_fa, align 8, !dbg !219
    #dbg_declare(ptr %new_fa, !197, !DIExpression(), !220)
  %struct96 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !209
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 0, !dbg !209
  store i64 %enum.i6495, ptr %field97, align 8, !dbg !209
  %c98 = load i64, ptr %c, align 8, !dbg !209
  %s.ptr99 = inttoptr i64 %c98 to ptr, !dbg !209
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 1, !dbg !209
  %pos101 = load i64, ptr %field100, align 8, !dbg !209
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 1, !dbg !209
  store i64 %pos101, ptr %field102, align 8, !dbg !209
  %args103 = load i64, ptr %args, align 8, !dbg !209
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 2, !dbg !209
  store i64 %args103, ptr %field104, align 8, !dbg !209
  %c105 = load i64, ptr %c, align 8, !dbg !209
  %s.ptr106 = inttoptr i64 %c105 to ptr, !dbg !209
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 3, !dbg !209
  %typ108 = load i64, ptr %field107, align 8, !dbg !209
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 3, !dbg !209
  store i64 %typ108, ptr %field109, align 8, !dbg !209
  %struct.i64110 = ptrtoint ptr %struct96 to i64, !dbg !209
  %enum.ptr111 = call ptr @HirExpr.Call(i64 %struct.i64110), !dbg !209
  %enum.i64112 = ptrtoint ptr %enum.ptr111 to i64, !dbg !209
  ret i64 %enum.i64112, !dbg !209

iter.cond48:                                      ; preds = %iter.inc50, %then
  %i52 = load i64, ptr %__iter_i46, align 8, !dbg !217
  %cmp53 = icmp slt i64 %i52, %len45, !dbg !217
  br i1 %cmp53, label %iter.body49, label %iter.end51, !dbg !217

iter.body49:                                      ; preds = %iter.cond48
  %i.cur54 = load i64, ptr %__iter_i46, align 8, !dbg !217
  %elem55 = call i64 @List.__index(i64 %args44, i64 %i.cur54), !dbg !217
  store i64 %elem55, ptr %a47, align 8, !dbg !217
  %new_args56 = load i64, ptr %new_args, align 8, !dbg !217
  %a57 = load i64, ptr %a47, align 8, !dbg !217
  %call58 = call i64 @List.push(i64 %new_args56, i64 %a57), !dbg !217
  br label %iter.inc50, !dbg !217

iter.inc50:                                       ; preds = %iter.body49
  %i.inc59 = load i64, ptr %__iter_i46, align 8, !dbg !217
  %i.next60 = add i64 %i.inc59, 1, !dbg !217
  store i64 %i.next60, ptr %__iter_i46, align 8, !dbg !217
  br label %iter.cond48, !dbg !217

iter.end51:                                       ; preds = %iter.cond48
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !218
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !218
  store i64 %enum.i64, ptr %field62, align 8, !dbg !218
  %c63 = load i64, ptr %c, align 8, !dbg !218
  %s.ptr64 = inttoptr i64 %c63 to ptr, !dbg !218
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 1, !dbg !218
  %pos66 = load i64, ptr %field65, align 8, !dbg !218
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !218
  store i64 %pos66, ptr %field67, align 8, !dbg !218
  %new_args68 = load i64, ptr %new_args, align 8, !dbg !218
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 2, !dbg !218
  store i64 %new_args68, ptr %field69, align 8, !dbg !218
  %c70 = load i64, ptr %c, align 8, !dbg !218
  %s.ptr71 = inttoptr i64 %c70 to ptr, !dbg !218
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 3, !dbg !218
  %typ = load i64, ptr %field72, align 8, !dbg !218
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 3, !dbg !218
  store i64 %typ, ptr %field73, align 8, !dbg !218
  %struct.i6474 = ptrtoint ptr %struct61 to i64, !dbg !218
  %enum.ptr75 = call ptr @HirExpr.Call(i64 %struct.i6474), !dbg !218
  %enum.i6476 = ptrtoint ptr %enum.ptr75 to i64, !dbg !218
  ret i64 %enum.i6476, !dbg !218

match.arm113:                                     ; preds = %match.next
  %self114 = load ptr, ptr %self, align 8, !dbg !221
  %v.i64115 = ptrtoint ptr %self114 to i64, !dbg !221
  %c116 = load i64, ptr %c, align 8, !dbg !221
  %s.ptr117 = inttoptr i64 %c116 to ptr, !dbg !221
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 0, !dbg !221
  %func = load i64, ptr %field118, align 8, !dbg !221
  %a.ptr119 = inttoptr i64 %v.i64115 to ptr, !dbg !221
  %a.ptr120 = inttoptr i64 %func to ptr, !dbg !221
  %call121 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr119, ptr %a.ptr120), !dbg !221
  %r.nat122 = ptrtoint ptr %call121 to i64, !dbg !221
  %func123 = alloca i64, align 8, !dbg !221
  store i64 %r.nat122, ptr %func123, align 8, !dbg !221
    #dbg_declare(ptr %func123, !198, !DIExpression(), !222)
  %struct124 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !202
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 0, !dbg !202
  store i64 %r.nat122, ptr %field125, align 8, !dbg !202
  %c126 = load i64, ptr %c, align 8, !dbg !202
  %s.ptr127 = inttoptr i64 %c126 to ptr, !dbg !202
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 1, !dbg !202
  %pos129 = load i64, ptr %field128, align 8, !dbg !202
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 1, !dbg !202
  store i64 %pos129, ptr %field130, align 8, !dbg !202
  %args131 = load i64, ptr %args, align 8, !dbg !202
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 2, !dbg !202
  store i64 %args131, ptr %field132, align 8, !dbg !202
  %c133 = load i64, ptr %c, align 8, !dbg !202
  %s.ptr134 = inttoptr i64 %c133 to ptr, !dbg !202
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 3, !dbg !202
  %typ136 = load i64, ptr %field135, align 8, !dbg !202
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 3, !dbg !202
  store i64 %typ136, ptr %field137, align 8, !dbg !202
  %struct.i64138 = ptrtoint ptr %struct124 to i64, !dbg !202
  %enum.ptr139 = call ptr @HirExpr.Call(i64 %struct.i64138), !dbg !202
  %enum.i64140 = ptrtoint ptr %enum.ptr139 to i64, !dbg !202
  ret i64 %enum.i64140, !dbg !202
}

declare i64 @HirExpr.Block()

define i64 @HirDesugar.simplify_block(ptr %0, i64 %1) !dbg !223 {
entry:
  %self = alloca ptr, align 8, !dbg !202
  store ptr %0, ptr %self, align 8, !dbg !202
  %blk = alloca i64, align 8, !dbg !202
  store i64 %1, ptr %blk, align 8, !dbg !202
  %blk1 = load i64, ptr %blk, align 8, !dbg !202
  %s.ptr = inttoptr i64 %blk1 to ptr, !dbg !202
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !202
  %stmts = load i64, ptr %field, align 8, !dbg !202
  %call = call i64 @List.len(i64 %stmts), !dbg !202
  %eq = icmp eq i64 %call, 0, !dbg !202
  %eq.i64 = zext i1 %eq to i64, !dbg !202
  %cond = trunc i64 %eq.i64 to i1, !dbg !202
  br i1 %cond, label %then, label %else, !dbg !202

then:                                             ; preds = %entry
  %blk2 = load i64, ptr %blk, align 8, !dbg !202
  %s.ptr3 = inttoptr i64 %blk2 to ptr, !dbg !202
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !202
  %result = load i64, ptr %field4, align 8, !dbg !202
  %match.res = alloca i64, align 8, !dbg !202
  store i64 0, ptr %match.res, align 8, !dbg !202
  %tag = and i64 %result, 255, !dbg !202
  %tag.val = call i64 @Option.Some(), !dbg !202
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !202
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !202

else:                                             ; preds = %entry
  br label %merge, !dbg !226

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !226
  %blk15 = load i64, ptr %blk, align 8, !dbg !226
  %s.ptr16 = inttoptr i64 %blk15 to ptr, !dbg !226
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !226
  %stmts18 = load i64, ptr %field17, align 8, !dbg !226
  %call19 = call i64 @List.len(i64 %stmts18), !dbg !226
  %eq20 = icmp eq i64 %call19, 1, !dbg !226
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !226
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !226
  br i1 %cond22, label %then23, label %else24, !dbg !226

match.end:                                        ; preds = %match.arm12, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !226
  br label %merge, !dbg !226

match.arm:                                        ; preds = %then
  %payload = ashr i64 %result, 8, !dbg !202
  %self5 = load ptr, ptr %self, align 8, !dbg !227
  %v.i64 = ptrtoint ptr %self5 to i64, !dbg !227
  %s.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !227
  %field7 = getelementptr inbounds nuw { i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !227
  %changes_made = load i64, ptr %field7, align 8, !dbg !227
  %add = add i64 %changes_made, 1, !dbg !227
  %self8 = load ptr, ptr %self, align 8, !dbg !227
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !227
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !227
  %field11 = getelementptr inbounds nuw { i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !227
  store i64 %add, ptr %field11, align 8, !dbg !227
  ret i64 %payload, !dbg !226

match.next:                                       ; preds = %then
  %tag.val13 = call i64 @Option.None(), !dbg !226
  %match.cmp14 = icmp eq i64 %tag, %tag.val13, !dbg !226
  br i1 %match.cmp14, label %match.arm12, label %match.end, !dbg !226

match.arm12:                                      ; preds = %match.next
  br label %match.end, !dbg !226

then23:                                           ; preds = %merge
  %blk26 = load i64, ptr %blk, align 8, !dbg !226
  %s.ptr27 = inttoptr i64 %blk26 to ptr, !dbg !226
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !226
  %result29 = load i64, ptr %field28, align 8, !dbg !226
  %match.res30 = alloca i64, align 8, !dbg !226
  store i64 0, ptr %match.res30, align 8, !dbg !226
  %tag31 = and i64 %result29, 255, !dbg !226
  %tag.val34 = call i64 @Option.Some(), !dbg !226
  %match.cmp35 = icmp eq i64 %tag31, %tag.val34, !dbg !226
  br i1 %match.cmp35, label %match.arm33, label %match.next36, !dbg !226

else24:                                           ; preds = %merge
  br label %merge25, !dbg !228

merge25:                                          ; preds = %else24, %match.end32
  %ifval67 = phi i64 [ %match.val66, %match.end32 ], [ 0, %else24 ], !dbg !228
  %blk68 = load i64, ptr %blk, align 8, !dbg !229
  %enum.ptr = call ptr @HirExpr.Block(i64 %blk68), !dbg !229
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !229
  ret i64 %enum.i64, !dbg !229

match.end32:                                      ; preds = %match.end47, %match.next36, %match.arm33
  %match.val66 = load i64, ptr %match.res30, align 8, !dbg !228
  br label %merge25, !dbg !228

match.arm33:                                      ; preds = %then23
  %payload37 = ashr i64 %result29, 8, !dbg !226
  br label %match.end32, !dbg !226

match.next36:                                     ; preds = %then23
  %tag.val39 = call i64 @Option.None(), !dbg !226
  %match.cmp40 = icmp eq i64 %tag31, %tag.val39, !dbg !226
  br i1 %match.cmp40, label %match.arm38, label %match.end32, !dbg !226

match.arm38:                                      ; preds = %match.next36
  %blk41 = load i64, ptr %blk, align 8, !dbg !230
  %s.ptr42 = inttoptr i64 %blk41 to ptr, !dbg !230
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !230
  %stmts44 = load i64, ptr %field43, align 8, !dbg !230
  %idx = call i64 @List.__index(i64 %stmts44, i64 0), !dbg !230
  %only = alloca i64, align 8, !dbg !230
  store i64 %idx, ptr %only, align 8, !dbg !230
    #dbg_declare(ptr %only, !225, !DIExpression(), !231)
  %match.res45 = alloca i64, align 8, !dbg !230
  store i64 0, ptr %match.res45, align 8, !dbg !230
  %is.null = icmp eq i64 %idx, 0, !dbg !230
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !230

tag.gep:                                          ; preds = %match.arm38
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !230
  %tag.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr, i32 0, i32 0, !dbg !230
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !230
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !230
  br label %tag.done, !dbg !230

tag.null:                                         ; preds = %match.arm38
  %tag.mask = and i64 %idx, 255, !dbg !230
  br label %tag.done, !dbg !230

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag46 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !230
  %ctor.ptr = call ptr @HirStmt.Expr(), !dbg !230
  %ctag.ptr = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !230
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !230
  %ctag = zext i8 %ctag.i8 to i64, !dbg !230
  %match.cmp49 = icmp eq i64 %tag46, %ctag, !dbg !230
  br i1 %match.cmp49, label %match.arm48, label %match.next50, !dbg !230

match.end47:                                      ; preds = %match.arm64
  %match.val65 = load i64, ptr %match.res45, align 8, !dbg !228
  store i64 %match.val65, ptr %match.res30, align 8, !dbg !228
  br label %match.end32, !dbg !228

match.arm48:                                      ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !230
  %pay.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !230
  %payload51 = load i64, ptr %pay.ptr, align 8, !dbg !230
  %self52 = load ptr, ptr %self, align 8, !dbg !232
  %v.i6453 = ptrtoint ptr %self52 to i64, !dbg !232
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !232
  %field55 = getelementptr inbounds nuw { i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !232
  %changes_made56 = load i64, ptr %field55, align 8, !dbg !232
  %add57 = add i64 %changes_made56, 1, !dbg !232
  %self58 = load ptr, ptr %self, align 8, !dbg !232
  %v.i6459 = ptrtoint ptr %self58 to i64, !dbg !232
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !232
  %field61 = getelementptr inbounds nuw { i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !232
  store i64 %add57, ptr %field61, align 8, !dbg !232
  %s.ptr62 = inttoptr i64 %payload51 to ptr, !dbg !228
  %field63 = getelementptr inbounds nuw { i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !228
  %expr = load i64, ptr %field63, align 8, !dbg !228
  ret i64 %expr, !dbg !228

match.next50:                                     ; preds = %tag.done
  br label %match.arm64, !dbg !228

match.arm64:                                      ; preds = %match.next50
  br label %match.end47, !dbg !228
}

declare i64 @HirExpr.Match()

define i64 @HirDesugar.desugar_match_expr(ptr %0, ptr %1) !dbg !233 {
entry:
  %self = alloca ptr, align 8, !dbg !229
  store ptr %0, ptr %self, align 8, !dbg !229
  %m = alloca ptr, align 8, !dbg !229
  store ptr %1, ptr %m, align 8, !dbg !229
  %self1 = load ptr, ptr %self, align 8, !dbg !241
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !241
  %m2 = load i64, ptr %m, align 8, !dbg !241
  %xm.ptr = inttoptr i64 %m2 to ptr, !dbg !241
  %fget = call i64 @MatchHirExpr.__field_get_subject(ptr %xm.ptr), !dbg !241
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !241
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !241
  %call = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !241
  %r.nat = ptrtoint ptr %call to i64, !dbg !241
  %subject = alloca i64, align 8, !dbg !241
  store i64 %r.nat, ptr %subject, align 8, !dbg !241
    #dbg_declare(ptr %subject, !235, !DIExpression(), !242)
  %arms = alloca i64, align 8, !dbg !243
  %call4 = call i64 @List.new(), !dbg !243
  store i64 %call4, ptr %arms, align 8, !dbg !243
    #dbg_declare(ptr %arms, !236, !DIExpression(), !244)
  %m5 = load i64, ptr %m, align 8, !dbg !245
  %xm.ptr6 = inttoptr i64 %m5 to ptr, !dbg !245
  %fget7 = call i64 @MatchHirExpr.__field_get_arms(ptr %xm.ptr6), !dbg !245
  %len = call i64 @List.len(i64 %fget7), !dbg !245
  %__iter_i = alloca i64, align 8, !dbg !245
  %arm = alloca i64, align 8, !dbg !245
  store i64 0, ptr %__iter_i, align 8, !dbg !245
  br label %iter.cond, !dbg !245

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !245
  %cmp = icmp slt i64 %i, %len, !dbg !245
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !245

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !245
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !245
  store i64 %elem, ptr %arm, align 8, !dbg !245
  %arm8 = load i64, ptr %arm, align 8, !dbg !246
  %call9 = call i64 @HirMatchArm.__field_get_body(i64 %arm8), !dbg !246
  %arm_body = alloca i64, align 8, !dbg !246
  store i64 %call9, ptr %arm_body, align 8, !dbg !246
    #dbg_declare(ptr %arm_body, !237, !DIExpression(), !247)
  %self10 = load ptr, ptr %self, align 8, !dbg !248
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !248
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !248
  %a.ptr13 = inttoptr i64 %call9 to ptr, !dbg !248
  %call14 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr12, ptr %a.ptr13), !dbg !248
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !248
  %body = alloca i64, align 8, !dbg !248
  store i64 %r.nat15, ptr %body, align 8, !dbg !248
    #dbg_declare(ptr %body, !238, !DIExpression(), !249)
  %arm16 = load i64, ptr %arm, align 8, !dbg !250
  %call17 = call i64 @HirMatchArm.__field_get_pattern(i64 %arm16), !dbg !250
  %arm_pat = alloca i64, align 8, !dbg !250
  store i64 %call17, ptr %arm_pat, align 8, !dbg !250
    #dbg_declare(ptr %arm_pat, !239, !DIExpression(), !251)
  %arm18 = load i64, ptr %arm, align 8, !dbg !252
  %call19 = call i64 @HirMatchArm.__field_get_pos(i64 %arm18), !dbg !252
  %arm_pos = alloca i64, align 8, !dbg !252
  store i64 %call19, ptr %arm_pos, align 8, !dbg !252
    #dbg_declare(ptr %arm_pos, !240, !DIExpression(), !253)
  %arms20 = load i64, ptr %arms, align 8, !dbg !252
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !252
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !252
  store i64 %call17, ptr %field, align 8, !dbg !252
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !252
  store i64 %call19, ptr %field21, align 8, !dbg !252
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !252
  store i64 %r.nat15, ptr %field22, align 8, !dbg !252
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !252
  %call23 = call i64 @List.push(i64 %arms20, i64 %struct.i64), !dbg !252
  br label %iter.inc, !dbg !252

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !252
  %i.next = add i64 %i.inc, 1, !dbg !252
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !252
  br label %iter.cond, !dbg !252

iter.end:                                         ; preds = %iter.cond
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !254
  %m25 = load i64, ptr %m, align 8, !dbg !254
  %s.ptr = inttoptr i64 %m25 to ptr, !dbg !254
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !254
  %pos = load i64, ptr %field26, align 8, !dbg !254
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !254
  store i64 %pos, ptr %field27, align 8, !dbg !254
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !254
  store i64 %r.nat, ptr %field28, align 8, !dbg !254
  %arms29 = load i64, ptr %arms, align 8, !dbg !254
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 2, !dbg !254
  store i64 %arms29, ptr %field30, align 8, !dbg !254
  %m31 = load i64, ptr %m, align 8, !dbg !254
  %s.ptr32 = inttoptr i64 %m31 to ptr, !dbg !254
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !254
  %typ = load i64, ptr %field33, align 8, !dbg !254
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 3, !dbg !254
  store i64 %typ, ptr %field34, align 8, !dbg !254
  %struct.i6435 = ptrtoint ptr %struct24 to i64, !dbg !254
  %enum.ptr = call ptr @HirExpr.Match(i64 %struct.i6435), !dbg !254
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !254
  ret i64 %enum.i64, !dbg !254
}

declare i64 @HirExpr.Closure()

define i64 @HirDesugar.desugar_closure(ptr %0, ptr %1) !dbg !255 {
entry:
  %self = alloca ptr, align 8, !dbg !254
  store ptr %0, ptr %self, align 8, !dbg !254
  %c = alloca ptr, align 8, !dbg !254
  store ptr %1, ptr %c, align 8, !dbg !254
  %self1 = load ptr, ptr %self, align 8, !dbg !258
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !258
  %c2 = load i64, ptr %c, align 8, !dbg !258
  %xm.ptr = inttoptr i64 %c2 to ptr, !dbg !258
  %fget = call i64 @ClosureHirExpr.__field_get_body(ptr %xm.ptr), !dbg !258
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !258
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !258
  %call = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !258
  %r.nat = ptrtoint ptr %call to i64, !dbg !258
  %body = alloca i64, align 8, !dbg !258
  store i64 %r.nat, ptr %body, align 8, !dbg !258
    #dbg_declare(ptr %body, !257, !DIExpression(), !259)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !260
  %c4 = load i64, ptr %c, align 8, !dbg !260
  %s.ptr = inttoptr i64 %c4 to ptr, !dbg !260
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !260
  %pos = load i64, ptr %field, align 8, !dbg !260
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !260
  store i64 %pos, ptr %field5, align 8, !dbg !260
  %c6 = load i64, ptr %c, align 8, !dbg !260
  %s.ptr7 = inttoptr i64 %c6 to ptr, !dbg !260
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !260
  %params = load i64, ptr %field8, align 8, !dbg !260
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !260
  store i64 %params, ptr %field9, align 8, !dbg !260
  %c10 = load i64, ptr %c, align 8, !dbg !260
  %s.ptr11 = inttoptr i64 %c10 to ptr, !dbg !260
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !260
  %ret_type = load i64, ptr %field12, align 8, !dbg !260
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !260
  store i64 %ret_type, ptr %field13, align 8, !dbg !260
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !260
  store i64 %r.nat, ptr %field14, align 8, !dbg !260
  %c15 = load i64, ptr %c, align 8, !dbg !260
  %s.ptr16 = inttoptr i64 %c15 to ptr, !dbg !260
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !260
  %captures = load i64, ptr %field17, align 8, !dbg !260
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !260
  store i64 %captures, ptr %field18, align 8, !dbg !260
  %c19 = load i64, ptr %c, align 8, !dbg !260
  %s.ptr20 = inttoptr i64 %c19 to ptr, !dbg !260
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 5, !dbg !260
  %typ = load i64, ptr %field21, align 8, !dbg !260
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !260
  store i64 %typ, ptr %field22, align 8, !dbg !260
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !260
  %enum.ptr = call ptr @HirExpr.Closure(i64 %struct.i64), !dbg !260
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !260
  ret i64 %enum.i64, !dbg !260
}

declare i64 @HirExpr.Index()

declare i64 @HirExpr.FieldAccess()

declare i64 @HirExpr.StructLit()

define i64 @HirDesugar.desugar_struct_lit(ptr %0, ptr %1) !dbg !261 {
entry:
  %self = alloca ptr, align 8, !dbg !260
  store ptr %0, ptr %self, align 8, !dbg !260
  %s = alloca ptr, align 8, !dbg !260
  store ptr %1, ptr %s, align 8, !dbg !260
  %fields = alloca i64, align 8, !dbg !268
  %call = call i64 @List.new(), !dbg !268
  store i64 %call, ptr %fields, align 8, !dbg !268
    #dbg_declare(ptr %fields, !263, !DIExpression(), !269)
  %s1 = load i64, ptr %s, align 8, !dbg !270
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !270
  %fget = call i64 @StructLitHirExpr.__field_get_fields(ptr %xm.ptr), !dbg !270
  %len = call i64 @List.len(i64 %fget), !dbg !270
  %__iter_i = alloca i64, align 8, !dbg !270
  %fi = alloca i64, align 8, !dbg !270
  store i64 0, ptr %__iter_i, align 8, !dbg !270
  br label %iter.cond, !dbg !270

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !270
  %cmp = icmp slt i64 %i, %len, !dbg !270
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !270

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !270
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !270
  store i64 %elem, ptr %fi, align 8, !dbg !270
  %fi2 = load i64, ptr %fi, align 8, !dbg !271
  %call3 = call i64 @HirFieldInit.__field_get_value(i64 %fi2), !dbg !271
  %fi_val = alloca i64, align 8, !dbg !271
  store i64 %call3, ptr %fi_val, align 8, !dbg !271
    #dbg_declare(ptr %fi_val, !264, !DIExpression(), !272)
  %self4 = load ptr, ptr %self, align 8, !dbg !273
  %v.i64 = ptrtoint ptr %self4 to i64, !dbg !273
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !273
  %a.ptr5 = inttoptr i64 %call3 to ptr, !dbg !273
  %call6 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !273
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !273
  %val = alloca i64, align 8, !dbg !273
  store i64 %r.nat, ptr %val, align 8, !dbg !273
    #dbg_declare(ptr %val, !265, !DIExpression(), !274)
  %fi7 = load i64, ptr %fi, align 8, !dbg !275
  %call8 = call i64 @HirFieldInit.__field_get_name(i64 %fi7), !dbg !275
  %fi_name = alloca i64, align 8, !dbg !275
  store i64 %call8, ptr %fi_name, align 8, !dbg !275
    #dbg_declare(ptr %fi_name, !266, !DIExpression(), !276)
  %fi9 = load i64, ptr %fi, align 8, !dbg !277
  %call10 = call i64 @HirFieldInit.__field_get_pos(i64 %fi9), !dbg !277
  %fi_pos = alloca i64, align 8, !dbg !277
  store i64 %call10, ptr %fi_pos, align 8, !dbg !277
    #dbg_declare(ptr %fi_pos, !267, !DIExpression(), !278)
  %fields11 = load i64, ptr %fields, align 8, !dbg !277
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !277
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !277
  store i64 %call8, ptr %field, align 8, !dbg !277
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !277
  store i64 %call10, ptr %field12, align 8, !dbg !277
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !277
  store i64 %r.nat, ptr %field13, align 8, !dbg !277
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !277
  %call14 = call i64 @List.push(i64 %fields11, i64 %struct.i64), !dbg !277
  br label %iter.inc, !dbg !277

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !277
  %i.next = add i64 %i.inc, 1, !dbg !277
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !277
  br label %iter.cond, !dbg !277

iter.end:                                         ; preds = %iter.cond
  %struct15 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !279
  %s16 = load i64, ptr %s, align 8, !dbg !279
  %s.ptr = inttoptr i64 %s16 to ptr, !dbg !279
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !279
  %name = load i64, ptr %field17, align 8, !dbg !279
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 0, !dbg !279
  store i64 %name, ptr %field18, align 8, !dbg !279
  %s19 = load i64, ptr %s, align 8, !dbg !279
  %s.ptr20 = inttoptr i64 %s19 to ptr, !dbg !279
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !279
  %pos = load i64, ptr %field21, align 8, !dbg !279
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 1, !dbg !279
  store i64 %pos, ptr %field22, align 8, !dbg !279
  %fields23 = load i64, ptr %fields, align 8, !dbg !279
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 2, !dbg !279
  store i64 %fields23, ptr %field24, align 8, !dbg !279
  %s25 = load i64, ptr %s, align 8, !dbg !279
  %s.ptr26 = inttoptr i64 %s25 to ptr, !dbg !279
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !279
  %typ = load i64, ptr %field27, align 8, !dbg !279
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 3, !dbg !279
  store i64 %typ, ptr %field28, align 8, !dbg !279
  %struct.i6429 = ptrtoint ptr %struct15 to i64, !dbg !279
  %enum.ptr = call ptr @HirExpr.StructLit(i64 %struct.i6429), !dbg !279
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !279
  ret i64 %enum.i64, !dbg !279
}

declare i64 @HirExpr.ArrayLit()

define i64 @HirDesugar.desugar_array_lit(ptr %0, ptr %1) !dbg !280 {
entry:
  %self = alloca ptr, align 8, !dbg !279
  store ptr %0, ptr %self, align 8, !dbg !279
  %a = alloca ptr, align 8, !dbg !279
  store ptr %1, ptr %a, align 8, !dbg !279
  %elems = alloca i64, align 8, !dbg !283
  %call = call i64 @List.new(), !dbg !283
  store i64 %call, ptr %elems, align 8, !dbg !283
    #dbg_declare(ptr %elems, !282, !DIExpression(), !284)
  %a1 = load i64, ptr %a, align 8, !dbg !285
  %xm.ptr = inttoptr i64 %a1 to ptr, !dbg !285
  %fget = call i64 @ArrayLitHirExpr.__field_get_elems(ptr %xm.ptr), !dbg !285
  %len = call i64 @List.len(i64 %fget), !dbg !285
  %__iter_i = alloca i64, align 8, !dbg !285
  %el = alloca i64, align 8, !dbg !285
  store i64 0, ptr %__iter_i, align 8, !dbg !285
  br label %iter.cond, !dbg !285

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !285
  %cmp = icmp slt i64 %i, %len, !dbg !285
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !285

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !285
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !285
  store i64 %elem, ptr %el, align 8, !dbg !285
  %elems2 = load i64, ptr %elems, align 8, !dbg !285
  %self3 = load ptr, ptr %self, align 8, !dbg !285
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !285
  %el4 = load i64, ptr %el, align 8, !dbg !285
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !285
  %a.ptr5 = inttoptr i64 %el4 to ptr, !dbg !285
  %call6 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !285
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !285
  %call7 = call i64 @List.push(i64 %elems2, i64 %r.nat), !dbg !285
  br label %iter.inc, !dbg !285

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !285
  %i.next = add i64 %i.inc, 1, !dbg !285
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !285
  br label %iter.cond, !dbg !285

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !286
  %a8 = load i64, ptr %a, align 8, !dbg !286
  %s.ptr = inttoptr i64 %a8 to ptr, !dbg !286
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !286
  %pos = load i64, ptr %field, align 8, !dbg !286
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !286
  store i64 %pos, ptr %field9, align 8, !dbg !286
  %elems10 = load i64, ptr %elems, align 8, !dbg !286
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !286
  store i64 %elems10, ptr %field11, align 8, !dbg !286
  %a12 = load i64, ptr %a, align 8, !dbg !286
  %s.ptr13 = inttoptr i64 %a12 to ptr, !dbg !286
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !286
  %typ = load i64, ptr %field14, align 8, !dbg !286
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !286
  store i64 %typ, ptr %field15, align 8, !dbg !286
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !286
  %enum.ptr = call ptr @HirExpr.ArrayLit(i64 %struct.i64), !dbg !286
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !286
  ret i64 %enum.i64, !dbg !286
}

declare i64 @HirExpr.Ident()

declare i64 @HirExpr.IntLit()

declare i64 @HirExpr.FloatLit()

declare i64 @HirExpr.StringLit()

declare i64 @HirExpr.BoolLit()

declare i64 @BinaryHirExpr.__field_get_left(i64)

declare i64 @BinaryHirExpr.__field_get_right(i64)

define internal ptr @try_fold_int_binary(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !287 {
entry:
  %left = alloca ptr, align 8, !dbg !286
  store ptr %0, ptr %left, align 8, !dbg !286
  %op = alloca i64, align 8, !dbg !286
  store i64 %1, ptr %op, align 8, !dbg !286
  %right = alloca ptr, align 8, !dbg !286
  store ptr %2, ptr %right, align 8, !dbg !286
  %pos = alloca i64, align 8, !dbg !286
  store i64 %3, ptr %pos, align 8, !dbg !286
  %left1 = load ptr, ptr %left, align 8, !dbg !286
  %v.i64 = ptrtoint ptr %left1 to i64, !dbg !286
  %match.res = alloca i64, align 8, !dbg !286
  store i64 0, ptr %match.res, align 8, !dbg !286
  %is.null = icmp eq i64 %v.i64, 0, !dbg !286
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !286

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !286
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !286
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !286
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !286
  br label %tag.done, !dbg !286

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !286
  br label %tag.done, !dbg !286

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !286
  %ctor.ptr = call ptr @HirExpr.IntLit(), !dbg !286
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !286
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !286
  %ctag = zext i8 %ctag.i8 to i64, !dbg !286
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !286
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !286

match.end:                                        ; preds = %match.end15
  %match.val36 = load i64, ptr %match.res, align 8, !dbg !288
  %ret.ptr37 = inttoptr i64 %match.val36 to ptr, !dbg !288
  ret ptr %ret.ptr37, !dbg !288

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !286
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !286
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !286
  %right2 = load ptr, ptr %right, align 8, !dbg !286
  %v.i643 = ptrtoint ptr %right2 to i64, !dbg !286
  %match.res4 = alloca i64, align 8, !dbg !286
  store i64 0, ptr %match.res4, align 8, !dbg !286
  %is.null5 = icmp eq i64 %v.i643, 0, !dbg !286
  br i1 %is.null5, label %tag.null7, label %tag.gep6, !dbg !286

match.next:                                       ; preds = %tag.done
  br label %match.arm33, !dbg !289

tag.gep6:                                         ; preds = %match.arm
  %subj.ptr9 = inttoptr i64 %v.i643 to ptr, !dbg !286
  %tag.ptr10 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr9, i32 0, i32 0, !dbg !286
  %tag.i811 = load i8, ptr %tag.ptr10, align 1, !dbg !286
  %tag.ext12 = zext i8 %tag.i811 to i64, !dbg !286
  br label %tag.done8, !dbg !286

tag.null7:                                        ; preds = %match.arm
  %tag.mask13 = and i64 %v.i643, 255, !dbg !286
  br label %tag.done8, !dbg !286

tag.done8:                                        ; preds = %tag.null7, %tag.gep6
  %tag14 = phi i64 [ %tag.ext12, %tag.gep6 ], [ %tag.mask13, %tag.null7 ], !dbg !286
  %ctor.ptr17 = call ptr @HirExpr.IntLit(), !dbg !286
  %ctag.ptr18 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !286
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !286
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !286
  %match.cmp21 = icmp eq i64 %tag14, %ctag20, !dbg !286
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !286

match.end15:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res4, align 8, !dbg !289
  store i64 %match.val, ptr %match.res, align 8, !dbg !289
  br label %match.end, !dbg !289

match.arm16:                                      ; preds = %tag.done8
  %subj.ptr223 = inttoptr i64 %v.i643 to ptr, !dbg !286
  %pay.ptr24 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !286
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !286
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !290
  %fget = call i64 @IntLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !290
  %op26 = load i64, ptr %op, align 8, !dbg !290
  %xm.ptr27 = inttoptr i64 %payload25 to ptr, !dbg !290
  %fget28 = call i64 @IntLitHirExpr.__field_get_value(ptr %xm.ptr27), !dbg !290
  %pos29 = load i64, ptr %pos, align 8, !dbg !290
  %a.ptr = inttoptr i64 %op26 to ptr, !dbg !290
  %a.ptr30 = inttoptr i64 %pos29 to ptr, !dbg !290
  %call = call ptr @fold_int_op(i64 %fget, ptr %a.ptr, i64 %fget28, ptr %a.ptr30), !dbg !290
  %r.nat = ptrtoint ptr %call to i64, !dbg !290
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !290
  ret ptr %ret.ptr, !dbg !290

match.next22:                                     ; preds = %tag.done8
  br label %match.arm31, !dbg !290

match.arm31:                                      ; preds = %match.next22
  %etag = call i64 @Option.None(), !dbg !289
  %ret.ptr32 = inttoptr i64 %etag to ptr, !dbg !289
  ret ptr %ret.ptr32, !dbg !289

match.arm33:                                      ; preds = %match.next
  %etag34 = call i64 @Option.None(), !dbg !288
  %ret.ptr35 = inttoptr i64 %etag34 to ptr, !dbg !288
  ret ptr %ret.ptr35, !dbg !288
}

declare i64 @BinaryHirExpr.__field_get_op(i64)

declare i64 @BinaryHirExpr.__field_get_pos(i64)

define internal ptr @try_fold_bool_binary(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !291 {
entry:
  %left = alloca ptr, align 8, !dbg !292
  store ptr %0, ptr %left, align 8, !dbg !292
  %op = alloca i64, align 8, !dbg !292
  store i64 %1, ptr %op, align 8, !dbg !292
  %right = alloca ptr, align 8, !dbg !292
  store ptr %2, ptr %right, align 8, !dbg !292
  %pos = alloca i64, align 8, !dbg !292
  store i64 %3, ptr %pos, align 8, !dbg !292
  %left1 = load ptr, ptr %left, align 8, !dbg !292
  %v.i64 = ptrtoint ptr %left1 to i64, !dbg !292
  %match.res = alloca i64, align 8, !dbg !292
  store i64 0, ptr %match.res, align 8, !dbg !292
  %is.null = icmp eq i64 %v.i64, 0, !dbg !292
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !292

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !292
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !292
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !292
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !292
  br label %tag.done, !dbg !292

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !292
  br label %tag.done, !dbg !292

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !292
  %ctor.ptr = call ptr @HirExpr.BoolLit(), !dbg !292
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !292
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !292
  %ctag = zext i8 %ctag.i8 to i64, !dbg !292
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !292
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !292

match.end:                                        ; preds = %match.end15
  %match.val37 = load i64, ptr %match.res, align 8, !dbg !294
  %ret.ptr38 = inttoptr i64 %match.val37 to ptr, !dbg !294
  ret ptr %ret.ptr38, !dbg !294

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !292
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !292
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !292
  %right2 = load ptr, ptr %right, align 8, !dbg !292
  %v.i643 = ptrtoint ptr %right2 to i64, !dbg !292
  %match.res4 = alloca i64, align 8, !dbg !292
  store i64 0, ptr %match.res4, align 8, !dbg !292
  %is.null5 = icmp eq i64 %v.i643, 0, !dbg !292
  br i1 %is.null5, label %tag.null7, label %tag.gep6, !dbg !292

match.next:                                       ; preds = %tag.done
  br label %match.arm34, !dbg !295

tag.gep6:                                         ; preds = %match.arm
  %subj.ptr9 = inttoptr i64 %v.i643 to ptr, !dbg !292
  %tag.ptr10 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr9, i32 0, i32 0, !dbg !292
  %tag.i811 = load i8, ptr %tag.ptr10, align 1, !dbg !292
  %tag.ext12 = zext i8 %tag.i811 to i64, !dbg !292
  br label %tag.done8, !dbg !292

tag.null7:                                        ; preds = %match.arm
  %tag.mask13 = and i64 %v.i643, 255, !dbg !292
  br label %tag.done8, !dbg !292

tag.done8:                                        ; preds = %tag.null7, %tag.gep6
  %tag14 = phi i64 [ %tag.ext12, %tag.gep6 ], [ %tag.mask13, %tag.null7 ], !dbg !292
  %ctor.ptr17 = call ptr @HirExpr.BoolLit(), !dbg !292
  %ctag.ptr18 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !292
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !292
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !292
  %match.cmp21 = icmp eq i64 %tag14, %ctag20, !dbg !292
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !292

match.end15:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res4, align 8, !dbg !295
  store i64 %match.val, ptr %match.res, align 8, !dbg !295
  br label %match.end, !dbg !295

match.arm16:                                      ; preds = %tag.done8
  %subj.ptr223 = inttoptr i64 %v.i643 to ptr, !dbg !292
  %pay.ptr24 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !292
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !292
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !296
  %fget = call i64 @BoolLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !296
  %op26 = load i64, ptr %op, align 8, !dbg !296
  %xm.ptr27 = inttoptr i64 %payload25 to ptr, !dbg !296
  %fget28 = call i64 @BoolLitHirExpr.__field_get_value(ptr %xm.ptr27), !dbg !296
  %pos29 = load i64, ptr %pos, align 8, !dbg !296
  %a.i1 = trunc i64 %fget to i1, !dbg !296
  %a.ptr = inttoptr i64 %op26 to ptr, !dbg !296
  %a.i130 = trunc i64 %fget28 to i1, !dbg !296
  %a.ptr31 = inttoptr i64 %pos29 to ptr, !dbg !296
  %call = call ptr @fold_bool_op(i1 %a.i1, ptr %a.ptr, i1 %a.i130, ptr %a.ptr31), !dbg !296
  %r.nat = ptrtoint ptr %call to i64, !dbg !296
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !296
  ret ptr %ret.ptr, !dbg !296

match.next22:                                     ; preds = %tag.done8
  br label %match.arm32, !dbg !296

match.arm32:                                      ; preds = %match.next22
  %etag = call i64 @Option.None(), !dbg !295
  %ret.ptr33 = inttoptr i64 %etag to ptr, !dbg !295
  ret ptr %ret.ptr33, !dbg !295

match.arm34:                                      ; preds = %match.next
  %etag35 = call i64 @Option.None(), !dbg !294
  %ret.ptr36 = inttoptr i64 %etag35 to ptr, !dbg !294
  ret ptr %ret.ptr36, !dbg !294
}

define internal ptr @try_fold_string_binary(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !297 {
entry:
  %left = alloca ptr, align 8, !dbg !298
  store ptr %0, ptr %left, align 8, !dbg !298
  %op = alloca i64, align 8, !dbg !298
  store i64 %1, ptr %op, align 8, !dbg !298
  %right = alloca ptr, align 8, !dbg !298
  store ptr %2, ptr %right, align 8, !dbg !298
  %pos = alloca i64, align 8, !dbg !298
  store i64 %3, ptr %pos, align 8, !dbg !298
  %left1 = load ptr, ptr %left, align 8, !dbg !298
  %v.i64 = ptrtoint ptr %left1 to i64, !dbg !298
  %match.res = alloca i64, align 8, !dbg !298
  store i64 0, ptr %match.res, align 8, !dbg !298
  %is.null = icmp eq i64 %v.i64, 0, !dbg !298
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !298

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !298
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !298
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !298
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !298
  br label %tag.done, !dbg !298

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !298
  br label %tag.done, !dbg !298

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !298
  %ctor.ptr = call ptr @HirExpr.StringLit(), !dbg !298
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !298
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !298
  %ctag = zext i8 %ctag.i8 to i64, !dbg !298
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !298
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !298

match.end:                                        ; preds = %match.end15
  %match.val38 = load i64, ptr %match.res, align 8, !dbg !300
  %ret.ptr39 = inttoptr i64 %match.val38 to ptr, !dbg !300
  ret ptr %ret.ptr39, !dbg !300

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !298
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !298
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !298
  %right2 = load ptr, ptr %right, align 8, !dbg !298
  %v.i643 = ptrtoint ptr %right2 to i64, !dbg !298
  %match.res4 = alloca i64, align 8, !dbg !298
  store i64 0, ptr %match.res4, align 8, !dbg !298
  %is.null5 = icmp eq i64 %v.i643, 0, !dbg !298
  br i1 %is.null5, label %tag.null7, label %tag.gep6, !dbg !298

match.next:                                       ; preds = %tag.done
  br label %match.arm35, !dbg !301

tag.gep6:                                         ; preds = %match.arm
  %subj.ptr9 = inttoptr i64 %v.i643 to ptr, !dbg !298
  %tag.ptr10 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr9, i32 0, i32 0, !dbg !298
  %tag.i811 = load i8, ptr %tag.ptr10, align 1, !dbg !298
  %tag.ext12 = zext i8 %tag.i811 to i64, !dbg !298
  br label %tag.done8, !dbg !298

tag.null7:                                        ; preds = %match.arm
  %tag.mask13 = and i64 %v.i643, 255, !dbg !298
  br label %tag.done8, !dbg !298

tag.done8:                                        ; preds = %tag.null7, %tag.gep6
  %tag14 = phi i64 [ %tag.ext12, %tag.gep6 ], [ %tag.mask13, %tag.null7 ], !dbg !298
  %ctor.ptr17 = call ptr @HirExpr.StringLit(), !dbg !298
  %ctag.ptr18 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !298
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !298
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !298
  %match.cmp21 = icmp eq i64 %tag14, %ctag20, !dbg !298
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !298

match.end15:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res4, align 8, !dbg !301
  store i64 %match.val, ptr %match.res, align 8, !dbg !301
  br label %match.end, !dbg !301

match.arm16:                                      ; preds = %tag.done8
  %subj.ptr223 = inttoptr i64 %v.i643 to ptr, !dbg !298
  %pay.ptr24 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !298
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !298
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !302
  %fget = call i64 @StringLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !302
  %op26 = load i64, ptr %op, align 8, !dbg !302
  %xm.ptr27 = inttoptr i64 %payload25 to ptr, !dbg !302
  %fget28 = call i64 @StringLitHirExpr.__field_get_value(ptr %xm.ptr27), !dbg !302
  %pos29 = load i64, ptr %pos, align 8, !dbg !302
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !302
  %a.ptr30 = inttoptr i64 %op26 to ptr, !dbg !302
  %a.ptr31 = inttoptr i64 %fget28 to ptr, !dbg !302
  %a.ptr32 = inttoptr i64 %pos29 to ptr, !dbg !302
  %call = call ptr @fold_string_op(ptr %a.ptr, ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32), !dbg !302
  %r.nat = ptrtoint ptr %call to i64, !dbg !302
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !302
  ret ptr %ret.ptr, !dbg !302

match.next22:                                     ; preds = %tag.done8
  br label %match.arm33, !dbg !302

match.arm33:                                      ; preds = %match.next22
  %etag = call i64 @Option.None(), !dbg !301
  %ret.ptr34 = inttoptr i64 %etag to ptr, !dbg !301
  ret ptr %ret.ptr34, !dbg !301

match.arm35:                                      ; preds = %match.next
  %etag36 = call i64 @Option.None(), !dbg !300
  %ret.ptr37 = inttoptr i64 %etag36 to ptr, !dbg !300
  ret ptr %ret.ptr37, !dbg !300
}

declare i64 @UnaryHirExpr.__field_get_operand(i64)

define internal ptr @try_fold_unary(i64 %0, ptr %1, i64 %2) !dbg !303 {
entry:
  %op = alloca i64, align 8, !dbg !304
  store i64 %0, ptr %op, align 8, !dbg !304
  %operand = alloca ptr, align 8, !dbg !304
  store ptr %1, ptr %operand, align 8, !dbg !304
  %pos = alloca i64, align 8, !dbg !304
  store i64 %2, ptr %pos, align 8, !dbg !304
  %op1 = load i64, ptr %op, align 8, !dbg !304
  %match.res = alloca i64, align 8, !dbg !304
  store i64 0, ptr %match.res, align 8, !dbg !304
  %tag = and i64 %op1, 255, !dbg !304
  %tag.val = call i64 @TokenKind.KwNot(), !dbg !304
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !304
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !304

match.end:                                        ; preds = %match.end30, %match.end5
  %match.val56 = load i64, ptr %match.res, align 8, !dbg !306
  %ret.ptr57 = inttoptr i64 %match.val56 to ptr, !dbg !306
  ret ptr %ret.ptr57, !dbg !306

match.arm:                                        ; preds = %entry
  %operand2 = load ptr, ptr %operand, align 8, !dbg !304
  %v.i64 = ptrtoint ptr %operand2 to i64, !dbg !304
  %match.res3 = alloca i64, align 8, !dbg !304
  store i64 0, ptr %match.res3, align 8, !dbg !304
  %is.null = icmp eq i64 %v.i64, 0, !dbg !304
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !304

match.next:                                       ; preds = %entry
  %tag.val14 = call i64 @TokenKind.Minus(), !dbg !307
  %match.cmp15 = icmp eq i64 %tag, %tag.val14, !dbg !307
  br i1 %match.cmp15, label %match.arm13, label %match.next16, !dbg !307

tag.gep:                                          ; preds = %match.arm
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !304
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !304
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !304
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !304
  br label %tag.done, !dbg !304

tag.null:                                         ; preds = %match.arm
  %tag.mask = and i64 %v.i64, 255, !dbg !304
  br label %tag.done, !dbg !304

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag4 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !304
  %ctor.ptr = call ptr @HirExpr.BoolLit(), !dbg !304
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !304
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !304
  %ctag = zext i8 %ctag.i8 to i64, !dbg !304
  %match.cmp7 = icmp eq i64 %tag4, %ctag, !dbg !304
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !304

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !307
  store i64 %match.val, ptr %match.res, align 8, !dbg !307
  br label %match.end, !dbg !307

match.arm6:                                       ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !304
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !304
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !304
  %tag9 = call i64 @Option.Some(), !dbg !308
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !308
  %fget = call i64 @BoolLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !308
  %not.cmp = icmp eq i64 %fget, 0, !dbg !308
  %not = zext i1 %not.cmp to i64, !dbg !308
  %pos10 = load i64, ptr %pos, align 8, !dbg !308
  %call = call i64 @hir_bool_lit(i64 %not, i64 %pos10), !dbg !308
  %shl = shl i64 %call, 8, !dbg !308
  %enum = or i64 %shl, %tag9, !dbg !308
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !308
  ret ptr %ret.ptr, !dbg !308

match.next8:                                      ; preds = %tag.done
  br label %match.arm11, !dbg !308

match.arm11:                                      ; preds = %match.next8
  %etag = call i64 @Option.None(), !dbg !307
  %ret.ptr12 = inttoptr i64 %etag to ptr, !dbg !307
  ret ptr %ret.ptr12, !dbg !307

match.arm13:                                      ; preds = %match.next
  %operand17 = load ptr, ptr %operand, align 8, !dbg !307
  %v.i6418 = ptrtoint ptr %operand17 to i64, !dbg !307
  %match.res19 = alloca i64, align 8, !dbg !307
  store i64 0, ptr %match.res19, align 8, !dbg !307
  %is.null20 = icmp eq i64 %v.i6418, 0, !dbg !307
  br i1 %is.null20, label %tag.null22, label %tag.gep21, !dbg !307

match.next16:                                     ; preds = %match.next
  br label %match.arm53, !dbg !309

tag.gep21:                                        ; preds = %match.arm13
  %subj.ptr24 = inttoptr i64 %v.i6418 to ptr, !dbg !307
  %tag.ptr25 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr24, i32 0, i32 0, !dbg !307
  %tag.i826 = load i8, ptr %tag.ptr25, align 1, !dbg !307
  %tag.ext27 = zext i8 %tag.i826 to i64, !dbg !307
  br label %tag.done23, !dbg !307

tag.null22:                                       ; preds = %match.arm13
  %tag.mask28 = and i64 %v.i6418, 255, !dbg !307
  br label %tag.done23, !dbg !307

tag.done23:                                       ; preds = %tag.null22, %tag.gep21
  %tag29 = phi i64 [ %tag.ext27, %tag.gep21 ], [ %tag.mask28, %tag.null22 ], !dbg !307
  %ctor.ptr32 = call ptr @HirExpr.IntLit(), !dbg !307
  %ctag.ptr33 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr32, i32 0, i32 0, !dbg !307
  %ctag.i834 = load i8, ptr %ctag.ptr33, align 1, !dbg !307
  %ctag35 = zext i8 %ctag.i834 to i64, !dbg !307
  %match.cmp36 = icmp eq i64 %tag29, %ctag35, !dbg !307
  br i1 %match.cmp36, label %match.arm31, label %match.next37, !dbg !307

match.end30:                                      ; No predecessors!
  %match.val52 = load i64, ptr %match.res19, align 8, !dbg !309
  store i64 %match.val52, ptr %match.res, align 8, !dbg !309
  br label %match.end, !dbg !309

match.arm31:                                      ; preds = %tag.done23
  %subj.ptr238 = inttoptr i64 %v.i6418 to ptr, !dbg !307
  %pay.ptr39 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr238, i32 0, i32 1, !dbg !307
  %payload40 = load i64, ptr %pay.ptr39, align 8, !dbg !307
  %tag41 = call i64 @Option.Some(), !dbg !310
  %xm.ptr42 = inttoptr i64 %payload40 to ptr, !dbg !310
  %fget43 = call i64 @IntLitHirExpr.__field_get_value(ptr %xm.ptr42), !dbg !310
  %sub = sub i64 0, %fget43, !dbg !310
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !310
  %pos44 = load i64, ptr %pos, align 8, !dbg !310
  %call45 = call i64 @hir_int_lit(i64 %sub, i64 %TYPE_I64, i64 %pos44), !dbg !310
  %shl46 = shl i64 %call45, 8, !dbg !310
  %enum47 = or i64 %shl46, %tag41, !dbg !310
  %ret.ptr48 = inttoptr i64 %enum47 to ptr, !dbg !310
  ret ptr %ret.ptr48, !dbg !310

match.next37:                                     ; preds = %tag.done23
  br label %match.arm49, !dbg !310

match.arm49:                                      ; preds = %match.next37
  %etag50 = call i64 @Option.None(), !dbg !309
  %ret.ptr51 = inttoptr i64 %etag50 to ptr, !dbg !309
  ret ptr %ret.ptr51, !dbg !309

match.arm53:                                      ; preds = %match.next16
  %etag54 = call i64 @Option.None(), !dbg !306
  %ret.ptr55 = inttoptr i64 %etag54 to ptr, !dbg !306
  ret ptr %ret.ptr55, !dbg !306
}

declare i64 @UnaryHirExpr.__field_get_op(i64)

declare i64 @UnaryHirExpr.__field_get_pos(i64)

declare i64 @IfHirExpr.__field_get_cond(i64)

declare i64 @IfHirExpr.__field_get_then_block(i64)

declare i64 @IfHirExpr.__field_get_else_branch(i64)

declare i64 @BoolLitHirExpr.__field_get_value(i64)

declare i64 @hir_block_empty(i64)

declare i64 @IfHirExpr.__field_get_pos(i64)

define internal i1 @is_return_stmt(ptr %0) !dbg !311 {
entry:
  %s = alloca ptr, align 8, !dbg !312
  store ptr %0, ptr %s, align 8, !dbg !312
  %s1 = load ptr, ptr %s, align 8, !dbg !312
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !312
  %match.res = alloca i64, align 8, !dbg !312
  store i64 0, ptr %match.res, align 8, !dbg !312
  %is.null = icmp eq i64 %v.i64, 0, !dbg !312
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !312

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !312
  %tag.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr, i32 0, i32 0, !dbg !312
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !312
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !312
  br label %tag.done, !dbg !312

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !312
  br label %tag.done, !dbg !312

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !312
  %ctor.ptr = call ptr @HirStmt.Return(), !dbg !312
  %ctag.ptr = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !312
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !312
  %ctag = zext i8 %ctag.i8 to i64, !dbg !312
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !312
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !312

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !314
  %r.i1 = trunc i64 %match.val to i1, !dbg !314
  ret i1 %r.i1, !dbg !314

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !312
  %pay.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !312
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !312
  ret i1 true, !dbg !315

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !315

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !314
}

declare i64 @CallHirExpr.__field_get_args(i64)

declare i64 @CallHirExpr.__field_get_func(i64)

declare i64 @hir_expr_type(i64)

define internal ptr @extract_type_name(ptr %0) !dbg !316 {
entry:
  %t = alloca ptr, align 8, !dbg !306
  store ptr %0, ptr %t, align 8, !dbg !306
  %t1 = load ptr, ptr %t, align 8, !dbg !306
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !306
  %match.res = alloca i64, align 8, !dbg !306
  store i64 0, ptr %match.res, align 8, !dbg !306
  %is.null = icmp eq i64 %v.i64, 0, !dbg !306
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !306

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !306
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !306
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !306
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !306
  br label %tag.done, !dbg !306

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !306
  br label %tag.done, !dbg !306

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !306
  %ctor.ptr = call ptr @Type.Prim(), !dbg !306
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !306
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !306
  %ctag = zext i8 %ctag.i8 to i64, !dbg !306
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !306
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !306

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !317
  %ret.ptr56 = inttoptr i64 %match.val to ptr, !dbg !317
  ret ptr %ret.ptr56, !dbg !317

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !306
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !306
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !306
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !318
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !318
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !318
  ret ptr %ret.ptr, !dbg !318

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Struct(), !dbg !318
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !318
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !318
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !318
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !318
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !318

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !318
  %pay.ptr10 = getelementptr inbounds nuw %Type, ptr %subj.ptr29, i32 0, i32 1, !dbg !318
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !318
  %a.ptr = inttoptr i64 %payload11 to ptr, !dbg !319
  %call = call ptr @extract_struct_name(ptr %a.ptr), !dbg !319
  %r.nat = ptrtoint ptr %call to i64, !dbg !319
  %ret.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !319
  ret ptr %ret.ptr12, !dbg !319

match.next8:                                      ; preds = %match.next
  %ctor.ptr14 = call ptr @Type.Enum(), !dbg !319
  %ctag.ptr15 = getelementptr inbounds nuw %Type, ptr %ctor.ptr14, i32 0, i32 0, !dbg !319
  %ctag.i816 = load i8, ptr %ctag.ptr15, align 1, !dbg !319
  %ctag17 = zext i8 %ctag.i816 to i64, !dbg !319
  %match.cmp18 = icmp eq i64 %tag, %ctag17, !dbg !319
  br i1 %match.cmp18, label %match.arm13, label %match.next19, !dbg !319

match.arm13:                                      ; preds = %match.next8
  %subj.ptr220 = inttoptr i64 %v.i64 to ptr, !dbg !319
  %pay.ptr21 = getelementptr inbounds nuw %Type, ptr %subj.ptr220, i32 0, i32 1, !dbg !319
  %payload22 = load i64, ptr %pay.ptr21, align 8, !dbg !319
  %a.ptr23 = inttoptr i64 %payload22 to ptr, !dbg !320
  %call24 = call ptr @extract_enum_name(ptr %a.ptr23), !dbg !320
  %r.nat25 = ptrtoint ptr %call24 to i64, !dbg !320
  %ret.ptr26 = inttoptr i64 %r.nat25 to ptr, !dbg !320
  ret ptr %ret.ptr26, !dbg !320

match.next19:                                     ; preds = %match.next8
  %ctor.ptr28 = call ptr @Type.Ref(), !dbg !320
  %ctag.ptr29 = getelementptr inbounds nuw %Type, ptr %ctor.ptr28, i32 0, i32 0, !dbg !320
  %ctag.i830 = load i8, ptr %ctag.ptr29, align 1, !dbg !320
  %ctag31 = zext i8 %ctag.i830 to i64, !dbg !320
  %match.cmp32 = icmp eq i64 %tag, %ctag31, !dbg !320
  br i1 %match.cmp32, label %match.arm27, label %match.next33, !dbg !320

match.arm27:                                      ; preds = %match.next19
  %subj.ptr234 = inttoptr i64 %v.i64 to ptr, !dbg !320
  %pay.ptr35 = getelementptr inbounds nuw %Type, ptr %subj.ptr234, i32 0, i32 1, !dbg !320
  %payload36 = load i64, ptr %pay.ptr35, align 8, !dbg !320
  %a.ptr37 = inttoptr i64 %payload36 to ptr, !dbg !321
  %call38 = call ptr @extract_ref_inner_name(ptr %a.ptr37), !dbg !321
  %r.nat39 = ptrtoint ptr %call38 to i64, !dbg !321
  %ret.ptr40 = inttoptr i64 %r.nat39 to ptr, !dbg !321
  ret ptr %ret.ptr40, !dbg !321

match.next33:                                     ; preds = %match.next19
  %ctor.ptr42 = call ptr @Type.GenericInst(), !dbg !321
  %ctag.ptr43 = getelementptr inbounds nuw %Type, ptr %ctor.ptr42, i32 0, i32 0, !dbg !321
  %ctag.i844 = load i8, ptr %ctag.ptr43, align 1, !dbg !321
  %ctag45 = zext i8 %ctag.i844 to i64, !dbg !321
  %match.cmp46 = icmp eq i64 %tag, %ctag45, !dbg !321
  br i1 %match.cmp46, label %match.arm41, label %match.next47, !dbg !321

match.arm41:                                      ; preds = %match.next33
  %subj.ptr248 = inttoptr i64 %v.i64 to ptr, !dbg !321
  %pay.ptr49 = getelementptr inbounds nuw %Type, ptr %subj.ptr248, i32 0, i32 1, !dbg !321
  %payload50 = load i64, ptr %pay.ptr49, align 8, !dbg !321
  %a.ptr51 = inttoptr i64 %payload50 to ptr, !dbg !322
  %call52 = call ptr @extract_generic_inst_name(ptr %a.ptr51), !dbg !322
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !322
  %ret.ptr54 = inttoptr i64 %r.nat53 to ptr, !dbg !322
  ret ptr %ret.ptr54, !dbg !322

match.next47:                                     ; preds = %match.next33
  br label %match.arm55, !dbg !322

match.arm55:                                      ; preds = %match.next47
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !317
}

declare i64 @str_eq(ptr, ptr)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @FieldAccessHirExpr.__field_get_field_name(i64)

declare ptr @__vela_i64_to_string(i64)

declare i64 @CallHirExpr.__field_get_typ(i64)

declare i64 @MatchHirExpr.__field_get_subject(i64)

declare i64 @MatchHirExpr.__field_get_arms(i64)

declare i64 @HirMatchArm.__field_get_body(i64)

declare i64 @HirMatchArm.__field_get_pattern(i64)

declare i64 @HirMatchArm.__field_get_pos(i64)

declare i64 @ClosureHirExpr.__field_get_body(i64)

declare i64 @StructLitHirExpr.__field_get_fields(i64)

declare i64 @HirFieldInit.__field_get_value(i64)

declare i64 @HirFieldInit.__field_get_name(i64)

declare i64 @HirFieldInit.__field_get_pos(i64)

declare i64 @ArrayLitHirExpr.__field_get_elems(i64)

define internal ptr @fold_int_op(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !293 {
entry:
  %l = alloca i64, align 8, !dbg !288
  store i64 %0, ptr %l, align 8, !dbg !288
  %op = alloca i64, align 8, !dbg !288
  store i64 %1, ptr %op, align 8, !dbg !288
  %r = alloca i64, align 8, !dbg !288
  store i64 %2, ptr %r, align 8, !dbg !288
  %pos = alloca i64, align 8, !dbg !288
  store i64 %3, ptr %pos, align 8, !dbg !288
  %op1 = load i64, ptr %op, align 8, !dbg !288
  %match.res = alloca i64, align 8, !dbg !288
  store i64 0, ptr %match.res, align 8, !dbg !288
  %tag = and i64 %op1, 255, !dbg !288
  %tag.val = call i64 @TokenKind.Plus(), !dbg !288
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !288
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !288

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !292
  %ret.ptr72 = inttoptr i64 %match.val to ptr, !dbg !292
  ret ptr %ret.ptr72, !dbg !292

match.arm:                                        ; preds = %entry
  %tag2 = call i64 @Option.Some(), !dbg !323
  %l3 = load i64, ptr %l, align 8, !dbg !323
  %r4 = load i64, ptr %r, align 8, !dbg !323
  %add = add i64 %l3, %r4, !dbg !323
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !323
  %pos5 = load i64, ptr %pos, align 8, !dbg !323
  %call = call i64 @hir_int_lit(i64 %add, i64 %TYPE_I64, i64 %pos5), !dbg !323
  %shl = shl i64 %call, 8, !dbg !323
  %enum = or i64 %shl, %tag2, !dbg !323
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !323
  ret ptr %ret.ptr, !dbg !323

match.next:                                       ; preds = %entry
  %tag.val7 = call i64 @TokenKind.Minus(), !dbg !323
  %match.cmp8 = icmp eq i64 %tag, %tag.val7, !dbg !323
  br i1 %match.cmp8, label %match.arm6, label %match.next9, !dbg !323

match.arm6:                                       ; preds = %match.next
  %tag10 = call i64 @Option.Some(), !dbg !324
  %l11 = load i64, ptr %l, align 8, !dbg !324
  %r12 = load i64, ptr %r, align 8, !dbg !324
  %sub = sub i64 %l11, %r12, !dbg !324
  %TYPE_I6413 = load i64, ptr @TYPE_I64, align 8, !dbg !324
  %pos14 = load i64, ptr %pos, align 8, !dbg !324
  %call15 = call i64 @hir_int_lit(i64 %sub, i64 %TYPE_I6413, i64 %pos14), !dbg !324
  %shl16 = shl i64 %call15, 8, !dbg !324
  %enum17 = or i64 %shl16, %tag10, !dbg !324
  %ret.ptr18 = inttoptr i64 %enum17 to ptr, !dbg !324
  ret ptr %ret.ptr18, !dbg !324

match.next9:                                      ; preds = %match.next
  %tag.val20 = call i64 @TokenKind.Star(), !dbg !324
  %match.cmp21 = icmp eq i64 %tag, %tag.val20, !dbg !324
  br i1 %match.cmp21, label %match.arm19, label %match.next22, !dbg !324

match.arm19:                                      ; preds = %match.next9
  %tag23 = call i64 @Option.Some(), !dbg !325
  %l24 = load i64, ptr %l, align 8, !dbg !325
  %r25 = load i64, ptr %r, align 8, !dbg !325
  %mul = mul i64 %l24, %r25, !dbg !325
  %TYPE_I6426 = load i64, ptr @TYPE_I64, align 8, !dbg !325
  %pos27 = load i64, ptr %pos, align 8, !dbg !325
  %call28 = call i64 @hir_int_lit(i64 %mul, i64 %TYPE_I6426, i64 %pos27), !dbg !325
  %shl29 = shl i64 %call28, 8, !dbg !325
  %enum30 = or i64 %shl29, %tag23, !dbg !325
  %ret.ptr31 = inttoptr i64 %enum30 to ptr, !dbg !325
  ret ptr %ret.ptr31, !dbg !325

match.next22:                                     ; preds = %match.next9
  %tag.val33 = call i64 @TokenKind.Slash(), !dbg !325
  %match.cmp34 = icmp eq i64 %tag, %tag.val33, !dbg !325
  br i1 %match.cmp34, label %match.arm32, label %match.next35, !dbg !325

match.arm32:                                      ; preds = %match.next22
  %r36 = load i64, ptr %r, align 8, !dbg !325
  %ne = icmp ne i64 %r36, 0, !dbg !325
  %ne.i64 = zext i1 %ne to i64, !dbg !325
  %cond = trunc i64 %ne.i64 to i1, !dbg !325
  br i1 %cond, label %then, label %else, !dbg !325

match.next35:                                     ; preds = %match.next22
  %tag.val48 = call i64 @TokenKind.Percent(), !dbg !326
  %match.cmp49 = icmp eq i64 %tag, %tag.val48, !dbg !326
  br i1 %match.cmp49, label %match.arm47, label %match.next50, !dbg !326

then:                                             ; preds = %match.arm32
  %tag37 = call i64 @Option.Some(), !dbg !327
  %l38 = load i64, ptr %l, align 8, !dbg !327
  %r39 = load i64, ptr %r, align 8, !dbg !327
  %div = sdiv i64 %l38, %r39, !dbg !327
  %TYPE_I6440 = load i64, ptr @TYPE_I64, align 8, !dbg !327
  %pos41 = load i64, ptr %pos, align 8, !dbg !327
  %call42 = call i64 @hir_int_lit(i64 %div, i64 %TYPE_I6440, i64 %pos41), !dbg !327
  %shl43 = shl i64 %call42, 8, !dbg !327
  %enum44 = or i64 %shl43, %tag37, !dbg !327
  %ret.ptr45 = inttoptr i64 %enum44 to ptr, !dbg !327
  ret ptr %ret.ptr45, !dbg !327

else:                                             ; preds = %match.arm32
  br label %merge, !dbg !327

merge:                                            ; preds = %else
  %etag = call i64 @Option.None(), !dbg !326
  %ret.ptr46 = inttoptr i64 %etag to ptr, !dbg !326
  ret ptr %ret.ptr46, !dbg !326

match.arm47:                                      ; preds = %match.next35
  %r51 = load i64, ptr %r, align 8, !dbg !326
  %ne52 = icmp ne i64 %r51, 0, !dbg !326
  %ne.i6453 = zext i1 %ne52 to i64, !dbg !326
  %cond54 = trunc i64 %ne.i6453 to i1, !dbg !326
  br i1 %cond54, label %then55, label %else56, !dbg !326

match.next50:                                     ; preds = %match.next35
  br label %match.arm69, !dbg !328

then55:                                           ; preds = %match.arm47
  %tag58 = call i64 @Option.Some(), !dbg !329
  %l59 = load i64, ptr %l, align 8, !dbg !329
  %r60 = load i64, ptr %r, align 8, !dbg !329
  %rem = srem i64 %l59, %r60, !dbg !329
  %TYPE_I6461 = load i64, ptr @TYPE_I64, align 8, !dbg !329
  %pos62 = load i64, ptr %pos, align 8, !dbg !329
  %call63 = call i64 @hir_int_lit(i64 %rem, i64 %TYPE_I6461, i64 %pos62), !dbg !329
  %shl64 = shl i64 %call63, 8, !dbg !329
  %enum65 = or i64 %shl64, %tag58, !dbg !329
  %ret.ptr66 = inttoptr i64 %enum65 to ptr, !dbg !329
  ret ptr %ret.ptr66, !dbg !329

else56:                                           ; preds = %match.arm47
  br label %merge57, !dbg !329

merge57:                                          ; preds = %else56
  %etag67 = call i64 @Option.None(), !dbg !328
  %ret.ptr68 = inttoptr i64 %etag67 to ptr, !dbg !328
  ret ptr %ret.ptr68, !dbg !328

match.arm69:                                      ; preds = %match.next50
  %etag70 = call i64 @Option.None(), !dbg !292
  %ret.ptr71 = inttoptr i64 %etag70 to ptr, !dbg !292
  ret ptr %ret.ptr71, !dbg !292
}

declare i64 @IntLitHirExpr.__field_get_value(i64)

declare i64 @TokenKind.Plus()

declare i64 @hir_int_lit(i64, i64, i64)

declare i64 @TokenKind.Minus()

declare i64 @TokenKind.Star()

declare i64 @TokenKind.Slash()

declare i64 @TokenKind.Percent()

define internal ptr @fold_bool_op(i1 %0, i64 %1, i1 %2, i64 %3) !dbg !299 {
entry:
  %l = alloca i64, align 8, !dbg !294
  %p.nat = zext i1 %0 to i64, !dbg !294
  store i64 %p.nat, ptr %l, align 8, !dbg !294
  %op = alloca i64, align 8, !dbg !294
  store i64 %1, ptr %op, align 8, !dbg !294
  %r = alloca i64, align 8, !dbg !294
  %p.nat1 = zext i1 %2 to i64, !dbg !294
  store i64 %p.nat1, ptr %r, align 8, !dbg !294
  %pos = alloca i64, align 8, !dbg !294
  store i64 %3, ptr %pos, align 8, !dbg !294
  %op2 = load i64, ptr %op, align 8, !dbg !294
  %match.res = alloca i64, align 8, !dbg !294
  store i64 0, ptr %match.res, align 8, !dbg !294
  %tag = and i64 %op2, 255, !dbg !294
  %tag.val = call i64 @TokenKind.KwAnd(), !dbg !294
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !294
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !294

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !298
  %ret.ptr21 = inttoptr i64 %match.val to ptr, !dbg !298
  ret ptr %ret.ptr21, !dbg !298

match.arm:                                        ; preds = %entry
  %tag3 = call i64 @Option.Some(), !dbg !330
  %l4 = load i64, ptr %l, align 8, !dbg !330
  %and.l = trunc i64 %l4 to i1, !dbg !330
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !330

match.next:                                       ; preds = %entry
  %tag.val8 = call i64 @TokenKind.KwOr(), !dbg !330
  %match.cmp9 = icmp eq i64 %tag, %tag.val8, !dbg !330
  br i1 %match.cmp9, label %match.arm7, label %match.next10, !dbg !330

and.rhs:                                          ; preds = %match.arm
  %r5 = load i64, ptr %r, align 8, !dbg !330
  %and.r = trunc i64 %r5 to i1, !dbg !330
  br label %and.merge, !dbg !330

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %r5, %and.rhs ], !dbg !330
  %pos6 = load i64, ptr %pos, align 8, !dbg !330
  %call = call i64 @hir_bool_lit(i64 %and, i64 %pos6), !dbg !330
  %shl = shl i64 %call, 8, !dbg !330
  %enum = or i64 %shl, %tag3, !dbg !330
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !330
  ret ptr %ret.ptr, !dbg !330

match.arm7:                                       ; preds = %match.next
  %tag11 = call i64 @Option.Some(), !dbg !331
  %l12 = load i64, ptr %l, align 8, !dbg !331
  %or.l = trunc i64 %l12 to i1, !dbg !331
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !331

match.next10:                                     ; preds = %match.next
  br label %match.arm19, !dbg !331

or.rhs:                                           ; preds = %match.arm7
  %r13 = load i64, ptr %r, align 8, !dbg !331
  br label %or.merge, !dbg !331

or.merge:                                         ; preds = %or.rhs, %match.arm7
  %or = phi i64 [ 1, %match.arm7 ], [ %r13, %or.rhs ], !dbg !331
  %pos14 = load i64, ptr %pos, align 8, !dbg !331
  %call15 = call i64 @hir_bool_lit(i64 %or, i64 %pos14), !dbg !331
  %shl16 = shl i64 %call15, 8, !dbg !331
  %enum17 = or i64 %shl16, %tag11, !dbg !331
  %ret.ptr18 = inttoptr i64 %enum17 to ptr, !dbg !331
  ret ptr %ret.ptr18, !dbg !331

match.arm19:                                      ; preds = %match.next10
  %etag = call i64 @Option.None(), !dbg !298
  %ret.ptr20 = inttoptr i64 %etag to ptr, !dbg !298
  ret ptr %ret.ptr20, !dbg !298
}

declare i64 @TokenKind.KwAnd()

declare i64 @hir_bool_lit(i64, i64)

declare i64 @TokenKind.KwOr()

define internal ptr @fold_string_op(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !305 {
entry:
  %l = alloca ptr, align 8, !dbg !300
  store ptr %0, ptr %l, align 8, !dbg !300
  %op = alloca i64, align 8, !dbg !300
  store i64 %1, ptr %op, align 8, !dbg !300
  %r = alloca ptr, align 8, !dbg !300
  store ptr %2, ptr %r, align 8, !dbg !300
  %pos = alloca i64, align 8, !dbg !300
  store i64 %3, ptr %pos, align 8, !dbg !300
  %op1 = load i64, ptr %op, align 8, !dbg !300
  %match.res = alloca i64, align 8, !dbg !300
  store i64 0, ptr %match.res, align 8, !dbg !300
  %tag = and i64 %op1, 255, !dbg !300
  %tag.val = call i64 @TokenKind.Plus(), !dbg !300
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !300
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !300

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !304
  %ret.ptr8 = inttoptr i64 %match.val to ptr, !dbg !304
  ret ptr %ret.ptr8, !dbg !304

match.arm:                                        ; preds = %entry
  %tag2 = call i64 @Option.Some(), !dbg !332
  %l3 = load ptr, ptr %l, align 8, !dbg !332
  %r4 = load ptr, ptr %r, align 8, !dbg !332
  %concat = call ptr @__vela_string_concat(ptr %l3, ptr %r4), !dbg !332
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !332
  %pos5 = load i64, ptr %pos, align 8, !dbg !332
  %call = call i64 @hir_string_lit(i64 %concat.i64, i64 %pos5), !dbg !332
  %shl = shl i64 %call, 8, !dbg !332
  %enum = or i64 %shl, %tag2, !dbg !332
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !332
  ret ptr %ret.ptr, !dbg !332

match.next:                                       ; preds = %entry
  br label %match.arm6, !dbg !332

match.arm6:                                       ; preds = %match.next
  %etag = call i64 @Option.None(), !dbg !304
  %ret.ptr7 = inttoptr i64 %etag to ptr, !dbg !304
  ret ptr %ret.ptr7, !dbg !304
}

declare i64 @StringLitHirExpr.__field_get_value(i64)

declare i64 @hir_string_lit(i64, i64)

declare i64 @TokenKind.KwNot()

declare i64 @Type.Prim()

declare i64 @PrimType.__field_get_name(i64)

declare i64 @Type.Struct()

define internal ptr @extract_struct_name(ptr %0) !dbg !333 {
entry:
  %s = alloca ptr, align 8, !dbg !334
  store ptr %0, ptr %s, align 8, !dbg !334
  %s1 = load i64, ptr %s, align 8, !dbg !336
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !336
  %fget = call i64 @StructTypeInfo.__field_get_name(ptr %xm.ptr), !dbg !336
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !336
  ret ptr %ret.ptr, !dbg !336
}

declare i64 @Type.Enum()

define internal ptr @extract_enum_name(ptr %0) !dbg !337 {
entry:
  %en = alloca ptr, align 8, !dbg !336
  store ptr %0, ptr %en, align 8, !dbg !336
  %en1 = load i64, ptr %en, align 8, !dbg !338
  %xm.ptr = inttoptr i64 %en1 to ptr, !dbg !338
  %fget = call i64 @EnumTypeInfo.__field_get_name(ptr %xm.ptr), !dbg !338
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !338
  ret ptr %ret.ptr, !dbg !338
}

declare i64 @Type.Ref()

define internal ptr @extract_ref_inner_name(ptr %0) !dbg !335 {
entry:
  %r = alloca ptr, align 8, !dbg !317
  store ptr %0, ptr %r, align 8, !dbg !317
  %r1 = load i64, ptr %r, align 8, !dbg !334
  %xm.ptr = inttoptr i64 %r1 to ptr, !dbg !334
  %fget = call i64 @RefTypeInfo.__field_get_elem(ptr %xm.ptr), !dbg !334
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !334
  %call = call ptr @extract_type_name(ptr %a.ptr), !dbg !334
  %r.nat = ptrtoint ptr %call to i64, !dbg !334
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !334
  ret ptr %ret.ptr, !dbg !334
}

declare i64 @Type.GenericInst()

define internal ptr @extract_generic_inst_name(ptr %0) !dbg !313 {
entry:
  %g = alloca ptr, align 8, !dbg !338
  store ptr %0, ptr %g, align 8, !dbg !338
  %g1 = load i64, ptr %g, align 8, !dbg !312
  %xm.ptr = inttoptr i64 %g1 to ptr, !dbg !312
  %fget = call i64 @GenericInstInfo.__field_get_name(ptr %xm.ptr), !dbg !312
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !312
  ret ptr %ret.ptr, !dbg !312
}

declare i64 @RefTypeInfo.__field_get_elem(i64)

declare i64 @StructTypeInfo.__field_get_name(i64)

declare i64 @EnumTypeInfo.__field_get_name(i64)

declare i64 @GenericInstInfo.__field_get_name(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/desugar.vl", directory: ".")
!2 = distinct !DISubprogram(name: "HirDesugar.new", linkageName: "HirDesugar.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 37, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "HirDesugar.changes", linkageName: "HirDesugar.changes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 41, column: 9, scope: !6)
!8 = distinct !DISubprogram(name: "HirDesugar.run", linkageName: "HirDesugar.run", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !9)
!9 = !{!10}
!10 = !DILocalVariable(name: "decls", scope: !8, file: !1, line: 49, type: !11)
!11 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!12 = !DILocation(line: 49, column: 9, scope: !8)
!13 = !DILocation(line: 49, scope: !8)
!14 = !DILocation(line: 50, column: 9, scope: !8)
!15 = !DILocation(line: 53, column: 9, scope: !8)
!16 = distinct !DISubprogram(name: "HirDesugar.desugar_decl", linkageName: "HirDesugar.desugar_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 75, column: 17, scope: !16)
!18 = !DILocation(line: 63, column: 17, scope: !16)
!19 = !DILocation(line: 66, column: 17, scope: !16)
!20 = !DILocation(line: 69, column: 17, scope: !16)
!21 = !DILocation(line: 72, column: 17, scope: !16)
!22 = distinct !DISubprogram(name: "HirDesugar.desugar_fn", linkageName: "HirDesugar.desugar_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24}
!24 = !DILocalVariable(name: "body", scope: !22, file: !1, line: 81, type: !11)
!25 = !DILocation(line: 81, column: 9, scope: !22)
!26 = !DILocation(line: 81, scope: !22)
!27 = !DILocation(line: 82, column: 9, scope: !22)
!28 = distinct !DISubprogram(name: "HirDesugar.desugar_struct_decl", linkageName: "HirDesugar.desugar_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30}
!30 = !DILocalVariable(name: "methods", scope: !28, file: !1, line: 89, type: !11)
!31 = !DILocation(line: 89, column: 9, scope: !28)
!32 = !DILocation(line: 89, scope: !28)
!33 = !DILocation(line: 90, column: 9, scope: !28)
!34 = !DILocation(line: 93, column: 9, scope: !28)
!35 = distinct !DISubprogram(name: "HirDesugar.desugar_impl_decl", linkageName: "HirDesugar.desugar_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "methods", scope: !35, file: !1, line: 100, type: !11)
!38 = !DILocation(line: 100, column: 9, scope: !35)
!39 = !DILocation(line: 100, scope: !35)
!40 = !DILocation(line: 101, column: 9, scope: !35)
!41 = !DILocation(line: 104, column: 9, scope: !35)
!42 = distinct !DISubprogram(name: "HirDesugar.desugar_trait_decl", linkageName: "HirDesugar.desugar_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "methods", scope: !42, file: !1, line: 111, type: !11)
!45 = !DILocation(line: 111, column: 9, scope: !42)
!46 = !DILocation(line: 111, scope: !42)
!47 = !DILocation(line: 112, column: 9, scope: !42)
!48 = !DILocation(line: 115, column: 9, scope: !42)
!49 = distinct !DISubprogram(name: "HirDesugar.desugar_enum_decl", linkageName: "HirDesugar.desugar_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 122, column: 9, scope: !49)
!51 = distinct !DISubprogram(name: "HirDesugar.desugar_block", linkageName: "HirDesugar.desugar_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55}
!53 = !DILocalVariable(name: "stmts", scope: !51, file: !1, line: 134, type: !11)
!54 = !DILocalVariable(name: "cleaned", scope: !51, file: !1, line: 138, type: !11)
!55 = !DILocalVariable(name: "result", scope: !51, file: !1, line: 140, type: !11)
!56 = !DILocation(line: 134, column: 9, scope: !51)
!57 = !DILocation(line: 134, scope: !51)
!58 = !DILocation(line: 135, column: 9, scope: !51)
!59 = !DILocation(line: 138, column: 9, scope: !51)
!60 = !DILocation(line: 138, scope: !51)
!61 = !DILocation(line: 140, column: 9, scope: !51)
!62 = !DILocation(line: 140, scope: !51)
!63 = !DILocation(line: 143, column: 24, scope: !51)
!64 = !DILocation(line: 148, column: 9, scope: !51)
!65 = distinct !DISubprogram(name: "HirDesugar.desugar_stmt", linkageName: "HirDesugar.desugar_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 197, column: 17, scope: !65)
!67 = !DILocation(line: 160, column: 17, scope: !65)
!68 = !DILocation(line: 165, column: 17, scope: !65)
!69 = !DILocation(line: 168, column: 17, scope: !65)
!70 = !DILocation(line: 171, column: 17, scope: !65)
!71 = !DILocation(line: 178, column: 17, scope: !65)
!72 = !DILocation(line: 181, column: 17, scope: !65)
!73 = !DILocation(line: 184, column: 17, scope: !65)
!74 = !DILocation(line: 189, column: 17, scope: !65)
!75 = !DILocation(line: 194, column: 17, scope: !65)
!76 = distinct !DISubprogram(name: "HirDesugar.remove_unreachable", linkageName: "HirDesugar.remove_unreachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78, !79, !80}
!78 = !DILocalVariable(name: "result", scope: !76, file: !1, line: 399, type: !11)
!79 = !DILocalVariable(name: "found_return", scope: !76, file: !1, line: 400, type: !11)
!80 = !DILocalVariable(name: "s", scope: !76, file: !1, line: 406, type: !11)
!81 = !DILocation(line: 388, column: 9, scope: !82)
!82 = distinct !DISubprogram(name: "HirDesugar.eliminate_dead_branches", linkageName: "HirDesugar.eliminate_dead_branches", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85, !86}
!84 = !DILocalVariable(name: "cond", scope: !82, file: !1, line: 357, type: !11)
!85 = !DILocalVariable(name: "then_blk", scope: !82, file: !1, line: 358, type: !11)
!86 = !DILocalVariable(name: "else_br", scope: !82, file: !1, line: 360, type: !11)
!87 = !DILocation(line: 399, column: 9, scope: !76)
!88 = !DILocation(line: 399, scope: !76)
!89 = !DILocation(line: 400, column: 9, scope: !76)
!90 = !DILocation(line: 400, scope: !76)
!91 = !DILocation(line: 402, column: 9, scope: !76)
!92 = !DILocation(line: 409, column: 34, scope: !76)
!93 = !DILocation(line: 413, column: 9, scope: !76)
!94 = !DILocation(line: 404, column: 35, scope: !76)
!95 = !DILocation(line: 406, column: 17, scope: !76)
!96 = !DILocation(line: 406, scope: !76)
!97 = distinct !DISubprogram(name: "HirDesugar.desugar_expr", linkageName: "HirDesugar.desugar_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99}
!99 = !DILocalVariable(name: "blk", scope: !97, file: !1, line: 257, type: !11)
!100 = !DILocation(line: 241, column: 9, scope: !101)
!101 = distinct !DISubprogram(name: "HirDesugar.desugar_loop", linkageName: "HirDesugar.desugar_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103}
!103 = !DILocalVariable(name: "cond", scope: !101, file: !1, line: 234, type: !11)
!104 = !DILocation(line: 284, column: 37, scope: !97)
!105 = !DILocation(line: 252, column: 36, scope: !97)
!106 = !DILocation(line: 253, column: 35, scope: !97)
!107 = !DILocation(line: 254, column: 32, scope: !97)
!108 = !DILocation(line: 255, column: 34, scope: !97)
!109 = !DILocation(line: 257, column: 17, scope: !97)
!110 = !DILocation(line: 257, scope: !97)
!111 = !DILocation(line: 258, column: 17, scope: !97)
!112 = !DILocation(line: 260, column: 35, scope: !97)
!113 = !DILocation(line: 261, column: 37, scope: !97)
!114 = !DILocation(line: 263, column: 17, scope: !97)
!115 = !DILocation(line: 270, column: 17, scope: !97)
!116 = !DILocation(line: 277, column: 39, scope: !97)
!117 = !DILocation(line: 278, column: 38, scope: !97)
!118 = !DILocation(line: 280, column: 35, scope: !97)
!119 = !DILocation(line: 281, column: 36, scope: !97)
!120 = !DILocation(line: 282, column: 38, scope: !97)
!121 = !DILocation(line: 283, column: 39, scope: !97)
!122 = distinct !DISubprogram(name: "HirDesugar.desugar_var_decl", linkageName: "HirDesugar.desugar_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124}
!124 = !DILocalVariable(name: "init", scope: !122, file: !1, line: 203, type: !11)
!125 = !DILocation(line: 203, column: 9, scope: !122)
!126 = !DILocation(line: 203, scope: !122)
!127 = !DILocation(line: 206, column: 22, scope: !122)
!128 = !DILocation(line: 210, column: 9, scope: !122)
!129 = distinct !DISubprogram(name: "HirDesugar.desugar_const_decl", linkageName: "HirDesugar.desugar_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 216, column: 9, scope: !129)
!131 = distinct !DISubprogram(name: "HirDesugar.desugar_return", linkageName: "HirDesugar.desugar_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133}
!133 = !DILocalVariable(name: "value", scope: !131, file: !1, line: 223, type: !11)
!134 = !DILocation(line: 223, column: 9, scope: !131)
!135 = !DILocation(line: 223, scope: !131)
!136 = !DILocation(line: 226, column: 23, scope: !131)
!137 = !DILocation(line: 230, column: 9, scope: !131)
!138 = !DILocation(line: 234, column: 9, scope: !101)
!139 = !DILocation(line: 234, scope: !101)
!140 = !DILocation(line: 237, column: 22, scope: !101)
!141 = distinct !DISubprogram(name: "HirDesugar.fold_binary", linkageName: "HirDesugar.fold_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143, !144, !145, !146, !147}
!143 = !DILocalVariable(name: "left", scope: !141, file: !1, line: 293, type: !11)
!144 = !DILocalVariable(name: "right", scope: !141, file: !1, line: 294, type: !11)
!145 = !DILocalVariable(name: "int_result", scope: !141, file: !1, line: 297, type: !11)
!146 = !DILocalVariable(name: "bool_result", scope: !141, file: !1, line: 307, type: !11)
!147 = !DILocalVariable(name: "str_result", scope: !141, file: !1, line: 317, type: !11)
!148 = !DILocation(line: 293, column: 9, scope: !141)
!149 = !DILocation(line: 293, scope: !141)
!150 = !DILocation(line: 294, column: 9, scope: !141)
!151 = !DILocation(line: 294, scope: !141)
!152 = !DILocation(line: 297, column: 9, scope: !141)
!153 = !DILocation(line: 297, scope: !141)
!154 = !DILocation(line: 301, column: 17, scope: !141)
!155 = !DILocation(line: 307, column: 9, scope: !141)
!156 = !DILocation(line: 307, scope: !141)
!157 = !DILocation(line: 300, column: 35, scope: !141)
!158 = !DILocation(line: 311, column: 17, scope: !141)
!159 = !DILocation(line: 317, column: 9, scope: !141)
!160 = !DILocation(line: 317, scope: !141)
!161 = !DILocation(line: 310, column: 35, scope: !141)
!162 = !DILocation(line: 321, column: 17, scope: !141)
!163 = !DILocation(line: 326, column: 9, scope: !141)
!164 = !DILocation(line: 320, column: 35, scope: !141)
!165 = distinct !DISubprogram(name: "HirDesugar.fold_unary", linkageName: "HirDesugar.fold_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !166)
!166 = !{!167, !168}
!167 = !DILocalVariable(name: "operand", scope: !165, file: !1, line: 336, type: !11)
!168 = !DILocalVariable(name: "result", scope: !165, file: !1, line: 338, type: !11)
!169 = !DILocation(line: 336, column: 9, scope: !165)
!170 = !DILocation(line: 336, scope: !165)
!171 = !DILocation(line: 338, column: 9, scope: !165)
!172 = !DILocation(line: 338, scope: !165)
!173 = !DILocation(line: 342, column: 17, scope: !165)
!174 = !DILocation(line: 347, column: 9, scope: !165)
!175 = !DILocation(line: 341, column: 35, scope: !165)
!176 = !DILocation(line: 357, column: 9, scope: !82)
!177 = !DILocation(line: 357, scope: !82)
!178 = !DILocation(line: 358, column: 9, scope: !82)
!179 = !DILocation(line: 358, scope: !82)
!180 = !DILocation(line: 360, column: 9, scope: !82)
!181 = !DILocation(line: 360, scope: !82)
!182 = !DILocation(line: 363, column: 25, scope: !82)
!183 = !DILocation(line: 381, column: 25, scope: !82)
!184 = !DILocation(line: 373, column: 39, scope: !82)
!185 = !DILocation(line: 374, column: 21, scope: !82)
!186 = !DILocation(line: 377, column: 35, scope: !82)
!187 = !DILocation(line: 379, column: 42, scope: !82)
!188 = distinct !DISubprogram(name: "HirDesugar.desugar_call", linkageName: "HirDesugar.desugar_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190, !191, !192, !193, !194, !195, !196, !197, !198}
!190 = !DILocalVariable(name: "args", scope: !188, file: !1, line: 422, type: !11)
!191 = !DILocalVariable(name: "obj", scope: !188, file: !1, line: 430, type: !11)
!192 = !DILocalVariable(name: "obj_type", scope: !188, file: !1, line: 431, type: !11)
!193 = !DILocalVariable(name: "type_name", scope: !188, file: !1, line: 432, type: !11)
!194 = !DILocalVariable(name: "qualified", scope: !188, file: !1, line: 437, type: !11)
!195 = !DILocalVariable(name: "func_ident", scope: !188, file: !1, line: 438, type: !11)
!196 = !DILocalVariable(name: "new_args", scope: !188, file: !1, line: 441, type: !11)
!197 = !DILocalVariable(name: "new_fa", scope: !188, file: !1, line: 453, type: !11)
!198 = !DILocalVariable(name: "func", scope: !188, file: !1, line: 462, type: !11)
!199 = !DILocation(line: 422, column: 9, scope: !188)
!200 = !DILocation(line: 422, scope: !188)
!201 = !DILocation(line: 423, column: 9, scope: !188)
!202 = !DILocation(line: 463, column: 17, scope: !188)
!203 = !DILocation(line: 430, column: 17, scope: !188)
!204 = !DILocation(line: 430, scope: !188)
!205 = !DILocation(line: 431, column: 17, scope: !188)
!206 = !DILocation(line: 431, scope: !188)
!207 = !DILocation(line: 432, column: 17, scope: !188)
!208 = !DILocation(line: 432, scope: !188)
!209 = !DILocation(line: 457, column: 17, scope: !188)
!210 = !DILocation(line: 436, column: 39, scope: !188)
!211 = !DILocation(line: 437, column: 21, scope: !188)
!212 = !DILocation(line: 437, scope: !188)
!213 = !DILocation(line: 438, column: 21, scope: !188)
!214 = !DILocation(line: 438, scope: !188)
!215 = !DILocation(line: 441, column: 21, scope: !188)
!216 = !DILocation(line: 441, scope: !188)
!217 = !DILocation(line: 443, column: 21, scope: !188)
!218 = !DILocation(line: 446, column: 21, scope: !188)
!219 = !DILocation(line: 453, column: 17, scope: !188)
!220 = !DILocation(line: 453, scope: !188)
!221 = !DILocation(line: 462, column: 17, scope: !188)
!222 = !DILocation(line: 462, scope: !188)
!223 = distinct !DISubprogram(name: "HirDesugar.simplify_block", linkageName: "HirDesugar.simplify_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !224)
!224 = !{!225}
!225 = !DILocalVariable(name: "only", scope: !223, file: !1, line: 490, type: !11)
!226 = !DILocation(line: 480, column: 21, scope: !223)
!227 = !DILocation(line: 479, column: 39, scope: !223)
!228 = !DILocation(line: 494, column: 29, scope: !223)
!229 = !DILocation(line: 501, column: 9, scope: !223)
!230 = !DILocation(line: 490, column: 21, scope: !223)
!231 = !DILocation(line: 490, scope: !223)
!232 = !DILocation(line: 493, column: 47, scope: !223)
!233 = distinct !DISubprogram(name: "HirDesugar.desugar_match_expr", linkageName: "HirDesugar.desugar_match_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !234)
!234 = !{!235, !236, !237, !238, !239, !240}
!235 = !DILocalVariable(name: "subject", scope: !233, file: !1, line: 509, type: !11)
!236 = !DILocalVariable(name: "arms", scope: !233, file: !1, line: 510, type: !11)
!237 = !DILocalVariable(name: "arm_body", scope: !233, file: !1, line: 512, type: !11)
!238 = !DILocalVariable(name: "body", scope: !233, file: !1, line: 513, type: !11)
!239 = !DILocalVariable(name: "arm_pat", scope: !233, file: !1, line: 514, type: !11)
!240 = !DILocalVariable(name: "arm_pos", scope: !233, file: !1, line: 515, type: !11)
!241 = !DILocation(line: 509, column: 9, scope: !233)
!242 = !DILocation(line: 509, scope: !233)
!243 = !DILocation(line: 510, column: 9, scope: !233)
!244 = !DILocation(line: 510, scope: !233)
!245 = !DILocation(line: 511, column: 9, scope: !233)
!246 = !DILocation(line: 512, column: 13, scope: !233)
!247 = !DILocation(line: 512, scope: !233)
!248 = !DILocation(line: 513, column: 13, scope: !233)
!249 = !DILocation(line: 513, scope: !233)
!250 = !DILocation(line: 514, column: 13, scope: !233)
!251 = !DILocation(line: 514, scope: !233)
!252 = !DILocation(line: 515, column: 13, scope: !233)
!253 = !DILocation(line: 515, scope: !233)
!254 = !DILocation(line: 518, column: 9, scope: !233)
!255 = distinct !DISubprogram(name: "HirDesugar.desugar_closure", linkageName: "HirDesugar.desugar_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !256)
!256 = !{!257}
!257 = !DILocalVariable(name: "body", scope: !255, file: !1, line: 524, type: !11)
!258 = !DILocation(line: 524, column: 9, scope: !255)
!259 = !DILocation(line: 524, scope: !255)
!260 = !DILocation(line: 525, column: 9, scope: !255)
!261 = distinct !DISubprogram(name: "HirDesugar.desugar_struct_lit", linkageName: "HirDesugar.desugar_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !262)
!262 = !{!263, !264, !265, !266, !267}
!263 = !DILocalVariable(name: "fields", scope: !261, file: !1, line: 532, type: !11)
!264 = !DILocalVariable(name: "fi_val", scope: !261, file: !1, line: 534, type: !11)
!265 = !DILocalVariable(name: "val", scope: !261, file: !1, line: 535, type: !11)
!266 = !DILocalVariable(name: "fi_name", scope: !261, file: !1, line: 536, type: !11)
!267 = !DILocalVariable(name: "fi_pos", scope: !261, file: !1, line: 537, type: !11)
!268 = !DILocation(line: 532, column: 9, scope: !261)
!269 = !DILocation(line: 532, scope: !261)
!270 = !DILocation(line: 533, column: 9, scope: !261)
!271 = !DILocation(line: 534, column: 13, scope: !261)
!272 = !DILocation(line: 534, scope: !261)
!273 = !DILocation(line: 535, column: 13, scope: !261)
!274 = !DILocation(line: 535, scope: !261)
!275 = !DILocation(line: 536, column: 13, scope: !261)
!276 = !DILocation(line: 536, scope: !261)
!277 = !DILocation(line: 537, column: 13, scope: !261)
!278 = !DILocation(line: 537, scope: !261)
!279 = !DILocation(line: 540, column: 9, scope: !261)
!280 = distinct !DISubprogram(name: "HirDesugar.desugar_array_lit", linkageName: "HirDesugar.desugar_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !281)
!281 = !{!282}
!282 = !DILocalVariable(name: "elems", scope: !280, file: !1, line: 546, type: !11)
!283 = !DILocation(line: 546, column: 9, scope: !280)
!284 = !DILocation(line: 546, scope: !280)
!285 = !DILocation(line: 547, column: 9, scope: !280)
!286 = !DILocation(line: 550, column: 9, scope: !280)
!287 = distinct !DISubprogram(name: "try_fold_int_binary", linkageName: "try_fold_int_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!288 = !DILocation(line: 571, column: 16, scope: !287)
!289 = !DILocation(line: 568, column: 24, scope: !287)
!290 = !DILocation(line: 566, column: 21, scope: !287)
!291 = distinct !DISubprogram(name: "try_fold_bool_binary", linkageName: "try_fold_bool_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!292 = !DILocation(line: 598, column: 16, scope: !293)
!293 = distinct !DISubprogram(name: "fold_int_op", linkageName: "fold_int_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!294 = !DILocation(line: 612, column: 16, scope: !291)
!295 = !DILocation(line: 609, column: 24, scope: !291)
!296 = !DILocation(line: 607, column: 21, scope: !291)
!297 = distinct !DISubprogram(name: "try_fold_string_binary", linkageName: "try_fold_string_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!298 = !DILocation(line: 624, column: 16, scope: !299)
!299 = distinct !DISubprogram(name: "fold_bool_op", linkageName: "fold_bool_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!300 = !DILocation(line: 638, column: 16, scope: !297)
!301 = !DILocation(line: 635, column: 24, scope: !297)
!302 = !DILocation(line: 633, column: 21, scope: !297)
!303 = distinct !DISubprogram(name: "try_fold_unary", linkageName: "try_fold_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!304 = !DILocation(line: 647, column: 16, scope: !305)
!305 = distinct !DISubprogram(name: "fold_string_op", linkageName: "fold_string_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!306 = !DILocation(line: 669, column: 16, scope: !303)
!307 = !DILocation(line: 658, column: 24, scope: !303)
!308 = !DILocation(line: 656, column: 21, scope: !303)
!309 = !DILocation(line: 666, column: 24, scope: !303)
!310 = !DILocation(line: 664, column: 21, scope: !303)
!311 = distinct !DISubprogram(name: "is_return_stmt", linkageName: "is_return_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!312 = !DILocation(line: 696, column: 60, scope: !313)
!313 = distinct !DISubprogram(name: "extract_generic_inst_name", linkageName: "extract_generic_inst_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!314 = !DILocation(line: 701, column: 16, scope: !311)
!315 = !DILocation(line: 700, column: 32, scope: !311)
!316 = distinct !DISubprogram(name: "extract_type_name", linkageName: "extract_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!317 = !DILocation(line: 684, column: 16, scope: !316)
!318 = !DILocation(line: 679, column: 27, scope: !316)
!319 = !DILocation(line: 680, column: 29, scope: !316)
!320 = !DILocation(line: 681, column: 28, scope: !316)
!321 = !DILocation(line: 682, column: 26, scope: !316)
!322 = !DILocation(line: 683, column: 34, scope: !316)
!323 = !DILocation(line: 578, column: 13, scope: !293)
!324 = !DILocation(line: 581, column: 13, scope: !293)
!325 = !DILocation(line: 584, column: 13, scope: !293)
!326 = !DILocation(line: 590, column: 13, scope: !293)
!327 = !DILocation(line: 588, column: 17, scope: !293)
!328 = !DILocation(line: 596, column: 13, scope: !293)
!329 = !DILocation(line: 594, column: 17, scope: !293)
!330 = !DILocation(line: 619, column: 13, scope: !299)
!331 = !DILocation(line: 622, column: 13, scope: !299)
!332 = !DILocation(line: 645, column: 13, scope: !305)
!333 = distinct !DISubprogram(name: "extract_struct_name", linkageName: "extract_struct_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!334 = !DILocation(line: 691, column: 5, scope: !335)
!335 = distinct !DISubprogram(name: "extract_ref_inner_name", linkageName: "extract_ref_inner_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!336 = !DILocation(line: 694, column: 53, scope: !333)
!337 = distinct !DISubprogram(name: "extract_enum_name", linkageName: "extract_enum_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!338 = !DILocation(line: 695, column: 50, scope: !337)
