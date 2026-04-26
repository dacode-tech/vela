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

declare ptr @HirDecl.Fn(i64)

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
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %f4 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr = inttoptr i64 %f4 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %name = load i64, ptr %field, align 8, !dbg !27
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 %name, ptr %field5, align 8, !dbg !27
  %f6 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr7 = inttoptr i64 %f6 to ptr, !dbg !27
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !27
  %id = load i64, ptr %field8, align 8, !dbg !27
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 %id, ptr %field9, align 8, !dbg !27
  %f10 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr11 = inttoptr i64 %f10 to ptr, !dbg !27
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !27
  %pos = load i64, ptr %field12, align 8, !dbg !27
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 %pos, ptr %field13, align 8, !dbg !27
  %f14 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr15 = inttoptr i64 %f14 to ptr, !dbg !27
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !27
  %params = load i64, ptr %field16, align 8, !dbg !27
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 %params, ptr %field17, align 8, !dbg !27
  %f18 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr19 = inttoptr i64 %f18 to ptr, !dbg !27
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !27
  %ret_type = load i64, ptr %field20, align 8, !dbg !27
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !27
  store i64 %ret_type, ptr %field21, align 8, !dbg !27
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !27
  store i64 %call, ptr %field22, align 8, !dbg !27
  %f23 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr24 = inttoptr i64 %f23 to ptr, !dbg !27
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 6, !dbg !27
  %is_pub = load i64, ptr %field25, align 8, !dbg !27
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !27
  store i64 %is_pub, ptr %field26, align 8, !dbg !27
  %f27 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr28 = inttoptr i64 %f27 to ptr, !dbg !27
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 7, !dbg !27
  %is_async = load i64, ptr %field29, align 8, !dbg !27
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !27
  store i64 %is_async, ptr %field30, align 8, !dbg !27
  %f31 = load i64, ptr %f, align 8, !dbg !27
  %s.ptr32 = inttoptr i64 %f31 to ptr, !dbg !27
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 8, !dbg !27
  %frame_struct_name = load i64, ptr %field33, align 8, !dbg !27
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !27
  store i64 %frame_struct_name, ptr %field34, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  ret i64 %struct.i64, !dbg !27
}

declare ptr @HirDecl.Struct(i64)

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

declare ptr @HirDecl.Impl(i64)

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

declare ptr @HirDecl.Trait(i64)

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

declare ptr @HirDecl.Enum(i64)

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

match.end:                                        ; preds = %match.next226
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
  br i1 %match.cmp183, label %match.arm178, label %match.next184, !dbg !75

match.arm178:                                     ; preds = %match.next166
  %subj.ptr2185 = inttoptr i64 %v.i64 to ptr, !dbg !75
  %pay.ptr186 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2185, i32 0, i32 1, !dbg !75
  %payload187 = load i64, ptr %pay.ptr186, align 8, !dbg !75
  %struct188 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !76
  %s.ptr189 = inttoptr i64 %payload187 to ptr, !dbg !76
  %field190 = getelementptr inbounds nuw { i64 }, ptr %s.ptr189, i32 0, i32 0, !dbg !76
  %pos191 = load i64, ptr %field190, align 8, !dbg !76
  %field192 = getelementptr inbounds nuw { i64 }, ptr %struct188, i32 0, i32 0, !dbg !76
  store i64 %pos191, ptr %field192, align 8, !dbg !76
  %struct.i64193 = ptrtoint ptr %struct188 to i64, !dbg !76
  %enum.ptr194 = call ptr @HirStmt.Continue(i64 %struct.i64193), !dbg !76
  %enum.i64195 = ptrtoint ptr %enum.ptr194 to i64, !dbg !76
  ret i64 %enum.i64195, !dbg !76

match.next184:                                    ; preds = %match.next166
  %ctor.ptr197 = call ptr @HirStmt.AwaitPoint(), !dbg !76
  %ctag.ptr198 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr197, i32 0, i32 0, !dbg !76
  %ctag.i8199 = load i8, ptr %ctag.ptr198, align 1, !dbg !76
  %ctag200 = zext i8 %ctag.i8199 to i64, !dbg !76
  %match.cmp201 = icmp eq i64 %tag, %ctag200, !dbg !76
  br i1 %match.cmp201, label %match.arm196, label %match.next202, !dbg !76

match.arm196:                                     ; preds = %match.next184
  %subj.ptr2203 = inttoptr i64 %v.i64 to ptr, !dbg !76
  %pay.ptr204 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2203, i32 0, i32 1, !dbg !76
  %payload205 = load i64, ptr %pay.ptr204, align 8, !dbg !76
  %enum.ptr206 = call ptr @HirStmt.AwaitPoint(i64 %payload205), !dbg !77
  %enum.i64207 = ptrtoint ptr %enum.ptr206 to i64, !dbg !77
  ret i64 %enum.i64207, !dbg !77

match.next202:                                    ; preds = %match.next184
  %ctor.ptr209 = call ptr @HirStmt.Suspend(), !dbg !77
  %ctag.ptr210 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr209, i32 0, i32 0, !dbg !77
  %ctag.i8211 = load i8, ptr %ctag.ptr210, align 1, !dbg !77
  %ctag212 = zext i8 %ctag.i8211 to i64, !dbg !77
  %match.cmp213 = icmp eq i64 %tag, %ctag212, !dbg !77
  br i1 %match.cmp213, label %match.arm208, label %match.next214, !dbg !77

match.arm208:                                     ; preds = %match.next202
  %subj.ptr2215 = inttoptr i64 %v.i64 to ptr, !dbg !77
  %pay.ptr216 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2215, i32 0, i32 1, !dbg !77
  %payload217 = load i64, ptr %pay.ptr216, align 8, !dbg !77
  %enum.ptr218 = call ptr @HirStmt.Suspend(i64 %payload217), !dbg !78
  %enum.i64219 = ptrtoint ptr %enum.ptr218 to i64, !dbg !78
  ret i64 %enum.i64219, !dbg !78

match.next214:                                    ; preds = %match.next202
  %ctor.ptr221 = call ptr @HirStmt.Resume(), !dbg !78
  %ctag.ptr222 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr221, i32 0, i32 0, !dbg !78
  %ctag.i8223 = load i8, ptr %ctag.ptr222, align 1, !dbg !78
  %ctag224 = zext i8 %ctag.i8223 to i64, !dbg !78
  %match.cmp225 = icmp eq i64 %tag, %ctag224, !dbg !78
  br i1 %match.cmp225, label %match.arm220, label %match.next226, !dbg !78

match.arm220:                                     ; preds = %match.next214
  %subj.ptr2227 = inttoptr i64 %v.i64 to ptr, !dbg !78
  %pay.ptr228 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2227, i32 0, i32 1, !dbg !78
  %payload229 = load i64, ptr %pay.ptr228, align 8, !dbg !78
  %enum.ptr230 = call ptr @HirStmt.Resume(i64 %payload229), !dbg !79
  %enum.i64231 = ptrtoint ptr %enum.ptr230 to i64, !dbg !79
  ret i64 %enum.i64231, !dbg !79

match.next226:                                    ; preds = %match.next214
  %ctor.ptr233 = call ptr @HirStmt.EntrySwitch(), !dbg !79
  %ctag.ptr234 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr233, i32 0, i32 0, !dbg !79
  %ctag.i8235 = load i8, ptr %ctag.ptr234, align 1, !dbg !79
  %ctag236 = zext i8 %ctag.i8235 to i64, !dbg !79
  %match.cmp237 = icmp eq i64 %tag, %ctag236, !dbg !79
  br i1 %match.cmp237, label %match.arm232, label %match.end, !dbg !79

match.arm232:                                     ; preds = %match.next226
  %subj.ptr2238 = inttoptr i64 %v.i64 to ptr, !dbg !79
  %pay.ptr239 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2238, i32 0, i32 1, !dbg !79
  %payload240 = load i64, ptr %pay.ptr239, align 8, !dbg !79
  %enum.ptr241 = call ptr @HirStmt.EntrySwitch(i64 %payload240), !dbg !66
  %enum.i64242 = ptrtoint ptr %enum.ptr241 to i64, !dbg !66
  ret i64 %enum.i64242, !dbg !66
}

define ptr @HirDesugar.remove_unreachable(ptr %0, ptr %1) !dbg !80 {
entry:
  %self = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %self, align 8, !dbg !85
  %stmts = alloca ptr, align 8, !dbg !85
  store ptr %1, ptr %stmts, align 8, !dbg !85
  %result = alloca i64, align 8, !dbg !91
  %call = call i64 @List.new(), !dbg !91
  store i64 %call, ptr %result, align 8, !dbg !91
    #dbg_declare(ptr %result, !82, !DIExpression(), !92)
  %found_return = alloca i64, align 8, !dbg !93
  store i64 0, ptr %found_return, align 8, !dbg !93
    #dbg_declare(ptr %found_return, !83, !DIExpression(), !94)
  %stmts1 = load i64, ptr %stmts, align 8, !dbg !95
  %call2 = call i64 @List.len(i64 %stmts1), !dbg !95
  %i = alloca i64, align 8, !dbg !95
  store i64 0, ptr %i, align 8, !dbg !95
  br label %for.cond, !dbg !95

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !95
  %cmp = icmp slt i64 %i3, %call2, !dbg !95
  br i1 %cmp, label %for.body, label %for.end, !dbg !95

for.body:                                         ; preds = %for.cond
  %found_return4 = load i64, ptr %found_return, align 8, !dbg !95
  %cond = trunc i64 %found_return4 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !96
  %i.next = add i64 %i.cur, 1, !dbg !96
  store i64 %i.next, ptr %i, align 8, !dbg !96
  br label %for.cond, !dbg !96

for.end:                                          ; preds = %for.cond
  %result20 = load i64, ptr %result, align 8, !dbg !97
  %ret.ptr = inttoptr i64 %result20 to ptr, !dbg !97
  ret ptr %ret.ptr, !dbg !97

then:                                             ; preds = %for.body
  %self5 = load ptr, ptr %self, align 8, !dbg !98
  %v.i64 = ptrtoint ptr %self5 to i64, !dbg !98
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !98
  %changes_made = load i64, ptr %field, align 8, !dbg !98
  %add = add i64 %changes_made, 1, !dbg !98
  %self6 = load ptr, ptr %self, align 8, !dbg !98
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !98
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !98
  %field9 = getelementptr inbounds nuw { i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !98
  store i64 %add, ptr %field9, align 8, !dbg !98
  br label %merge, !dbg !98

else:                                             ; preds = %for.body
  %stmts10 = load i64, ptr %stmts, align 8, !dbg !99
  %i11 = load i64, ptr %i, align 8, !dbg !99
  %idx = call i64 @List.__index(i64 %stmts10, i64 %i11), !dbg !99
  %s = alloca i64, align 8, !dbg !99
  store i64 %idx, ptr %s, align 8, !dbg !99
    #dbg_declare(ptr %s, !84, !DIExpression(), !100)
  %result12 = load i64, ptr %result, align 8, !dbg !99
  %call13 = call i64 @List.push(i64 %result12, i64 %idx), !dbg !99
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !99
  %call14 = call i1 @is_return_stmt(ptr %a.ptr), !dbg !99
  %p.nat = zext i1 %call14 to i64, !dbg !99
  %cond15 = trunc i64 %p.nat to i1, !dbg !99
  br i1 %cond15, label %then16, label %else17, !dbg !99

merge:                                            ; preds = %merge18, %then
  %ifval19 = phi i64 [ %add, %then ], [ %ifval, %merge18 ], !dbg !96
  br label %for.inc, !dbg !96

then16:                                           ; preds = %else
  store i64 1, ptr %found_return, align 8, !dbg !96
  br label %merge18, !dbg !96

else17:                                           ; preds = %else
  br label %merge18, !dbg !96

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 1, %then16 ], [ 0, %else17 ], !dbg !96
  br label %merge, !dbg !96
}

declare i64 @Option.None()

declare i64 @BlockHirExpr.__field_get_result(i64)

declare i64 @Option.Some()

define i64 @HirDesugar.desugar_expr(ptr %0, ptr %1) !dbg !101 {
entry:
  %self = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %self, align 8, !dbg !104
  %e = alloca ptr, align 8, !dbg !104
  store ptr %1, ptr %e, align 8, !dbg !104
  %e1 = load ptr, ptr %e, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !104
  %match.res = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  %is.null = icmp eq i64 %v.i64, 0, !dbg !104
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !104

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !104
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !104
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !104
  br label %tag.done, !dbg !104

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !104
  br label %tag.done, !dbg !104

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !104
  %ctor.ptr = call ptr @HirExpr.Binary(), !dbg !104
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !104
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !104
  %ctag = zext i8 %ctag.i8 to i64, !dbg !104
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !104
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !104

match.end:                                        ; preds = %match.next241
  %match.val = load i64, ptr %match.res, align 8, !dbg !108
  ret i64 %match.val, !dbg !108

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !104
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !104
  %self2 = load ptr, ptr %self, align 8, !dbg !109
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !109
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !109
  %a.ptr4 = inttoptr i64 %payload to ptr, !dbg !109
  %call = call i64 @HirDesugar.fold_binary(ptr %a.ptr, ptr %a.ptr4), !dbg !109
  ret i64 %call, !dbg !109

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @HirExpr.Unary(), !dbg !109
  %ctag.ptr7 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !109
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !109
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !109
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !109
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !109

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !109
  %pay.ptr13 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr212, i32 0, i32 1, !dbg !109
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !109
  %self15 = load ptr, ptr %self, align 8, !dbg !110
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !110
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !110
  %a.ptr18 = inttoptr i64 %payload14 to ptr, !dbg !110
  %call19 = call i64 @HirDesugar.fold_unary(ptr %a.ptr17, ptr %a.ptr18), !dbg !110
  ret i64 %call19, !dbg !110

match.next11:                                     ; preds = %match.next
  %ctor.ptr21 = call ptr @HirExpr.If(), !dbg !110
  %ctag.ptr22 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr21, i32 0, i32 0, !dbg !110
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !110
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !110
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !110
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !110

match.arm20:                                      ; preds = %match.next11
  %subj.ptr227 = inttoptr i64 %v.i64 to ptr, !dbg !110
  %pay.ptr28 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr227, i32 0, i32 1, !dbg !110
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !110
  %self30 = load ptr, ptr %self, align 8, !dbg !111
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !111
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !111
  %a.ptr33 = inttoptr i64 %payload29 to ptr, !dbg !111
  %call34 = call i64 @HirDesugar.eliminate_dead_branches(ptr %a.ptr32, ptr %a.ptr33), !dbg !111
  ret i64 %call34, !dbg !111

match.next26:                                     ; preds = %match.next11
  %ctor.ptr36 = call ptr @HirExpr.Call(), !dbg !111
  %ctag.ptr37 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr36, i32 0, i32 0, !dbg !111
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !111
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !111
  %match.cmp40 = icmp eq i64 %tag, %ctag39, !dbg !111
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !111

match.arm35:                                      ; preds = %match.next26
  %subj.ptr242 = inttoptr i64 %v.i64 to ptr, !dbg !111
  %pay.ptr43 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr242, i32 0, i32 1, !dbg !111
  %payload44 = load i64, ptr %pay.ptr43, align 8, !dbg !111
  %self45 = load ptr, ptr %self, align 8, !dbg !112
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !112
  %a.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !112
  %a.ptr48 = inttoptr i64 %payload44 to ptr, !dbg !112
  %call49 = call i64 @HirDesugar.desugar_call(ptr %a.ptr47, ptr %a.ptr48), !dbg !112
  ret i64 %call49, !dbg !112

match.next41:                                     ; preds = %match.next26
  %ctor.ptr51 = call ptr @HirExpr.Block(), !dbg !112
  %ctag.ptr52 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr51, i32 0, i32 0, !dbg !112
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !112
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !112
  %match.cmp55 = icmp eq i64 %tag, %ctag54, !dbg !112
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !112

match.arm50:                                      ; preds = %match.next41
  %subj.ptr257 = inttoptr i64 %v.i64 to ptr, !dbg !112
  %pay.ptr58 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr257, i32 0, i32 1, !dbg !112
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !112
  %self60 = load ptr, ptr %self, align 8, !dbg !113
  %v.i6461 = ptrtoint ptr %self60 to i64, !dbg !113
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !113
  %a.ptr63 = inttoptr i64 %payload59 to ptr, !dbg !113
  %call64 = call i64 @HirDesugar.desugar_block(ptr %a.ptr62, ptr %a.ptr63), !dbg !113
  %blk = alloca i64, align 8, !dbg !113
  store i64 %call64, ptr %blk, align 8, !dbg !113
    #dbg_declare(ptr %blk, !103, !DIExpression(), !114)
  %self65 = load ptr, ptr %self, align 8, !dbg !115
  %v.i6466 = ptrtoint ptr %self65 to i64, !dbg !115
  %a.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !115
  %a.ptr68 = inttoptr i64 %call64 to ptr, !dbg !115
  %call69 = call i64 @HirDesugar.simplify_block(ptr %a.ptr67, ptr %a.ptr68), !dbg !115
  ret i64 %call69, !dbg !115

match.next56:                                     ; preds = %match.next41
  %ctor.ptr71 = call ptr @HirExpr.Match(), !dbg !115
  %ctag.ptr72 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr71, i32 0, i32 0, !dbg !115
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !115
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !115
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !115
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !115

match.arm70:                                      ; preds = %match.next56
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !115
  %pay.ptr78 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr277, i32 0, i32 1, !dbg !115
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !115
  %self80 = load ptr, ptr %self, align 8, !dbg !116
  %v.i6481 = ptrtoint ptr %self80 to i64, !dbg !116
  %a.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !116
  %a.ptr83 = inttoptr i64 %payload79 to ptr, !dbg !116
  %call84 = call i64 @HirDesugar.desugar_match_expr(ptr %a.ptr82, ptr %a.ptr83), !dbg !116
  ret i64 %call84, !dbg !116

match.next76:                                     ; preds = %match.next56
  %ctor.ptr86 = call ptr @HirExpr.Closure(), !dbg !116
  %ctag.ptr87 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr86, i32 0, i32 0, !dbg !116
  %ctag.i888 = load i8, ptr %ctag.ptr87, align 1, !dbg !116
  %ctag89 = zext i8 %ctag.i888 to i64, !dbg !116
  %match.cmp90 = icmp eq i64 %tag, %ctag89, !dbg !116
  br i1 %match.cmp90, label %match.arm85, label %match.next91, !dbg !116

match.arm85:                                      ; preds = %match.next76
  %subj.ptr292 = inttoptr i64 %v.i64 to ptr, !dbg !116
  %pay.ptr93 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr292, i32 0, i32 1, !dbg !116
  %payload94 = load i64, ptr %pay.ptr93, align 8, !dbg !116
  %self95 = load ptr, ptr %self, align 8, !dbg !117
  %v.i6496 = ptrtoint ptr %self95 to i64, !dbg !117
  %a.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !117
  %a.ptr98 = inttoptr i64 %payload94 to ptr, !dbg !117
  %call99 = call i64 @HirDesugar.desugar_closure(ptr %a.ptr97, ptr %a.ptr98), !dbg !117
  ret i64 %call99, !dbg !117

match.next91:                                     ; preds = %match.next76
  %ctor.ptr101 = call ptr @HirExpr.Index(), !dbg !117
  %ctag.ptr102 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr101, i32 0, i32 0, !dbg !117
  %ctag.i8103 = load i8, ptr %ctag.ptr102, align 1, !dbg !117
  %ctag104 = zext i8 %ctag.i8103 to i64, !dbg !117
  %match.cmp105 = icmp eq i64 %tag, %ctag104, !dbg !117
  br i1 %match.cmp105, label %match.arm100, label %match.next106, !dbg !117

match.arm100:                                     ; preds = %match.next91
  %subj.ptr2107 = inttoptr i64 %v.i64 to ptr, !dbg !117
  %pay.ptr108 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2107, i32 0, i32 1, !dbg !117
  %payload109 = load i64, ptr %pay.ptr108, align 8, !dbg !117
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !118
  %self110 = load ptr, ptr %self, align 8, !dbg !118
  %v.i64111 = ptrtoint ptr %self110 to i64, !dbg !118
  %s.ptr = inttoptr i64 %payload109 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !118
  %object = load i64, ptr %field, align 8, !dbg !118
  %a.ptr112 = inttoptr i64 %v.i64111 to ptr, !dbg !118
  %a.ptr113 = inttoptr i64 %object to ptr, !dbg !118
  %call114 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr112, ptr %a.ptr113), !dbg !118
  %r.nat = ptrtoint ptr %call114 to i64, !dbg !118
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !118
  store i64 %r.nat, ptr %field115, align 8, !dbg !118
  %self116 = load ptr, ptr %self, align 8, !dbg !118
  %v.i64117 = ptrtoint ptr %self116 to i64, !dbg !118
  %s.ptr118 = inttoptr i64 %payload109 to ptr, !dbg !118
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 1, !dbg !118
  %index = load i64, ptr %field119, align 8, !dbg !118
  %a.ptr120 = inttoptr i64 %v.i64117 to ptr, !dbg !118
  %a.ptr121 = inttoptr i64 %index to ptr, !dbg !118
  %call122 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr120, ptr %a.ptr121), !dbg !118
  %r.nat123 = ptrtoint ptr %call122 to i64, !dbg !118
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !118
  store i64 %r.nat123, ptr %field124, align 8, !dbg !118
  %s.ptr125 = inttoptr i64 %payload109 to ptr, !dbg !118
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 2, !dbg !118
  %pos = load i64, ptr %field126, align 8, !dbg !118
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !118
  store i64 %pos, ptr %field127, align 8, !dbg !118
  %s.ptr128 = inttoptr i64 %payload109 to ptr, !dbg !118
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 3, !dbg !118
  %typ = load i64, ptr %field129, align 8, !dbg !118
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !118
  store i64 %typ, ptr %field130, align 8, !dbg !118
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !118
  %enum.ptr = call ptr @HirExpr.Index(i64 %struct.i64), !dbg !118
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !118
  ret i64 %enum.i64, !dbg !118

match.next106:                                    ; preds = %match.next91
  %ctor.ptr132 = call ptr @HirExpr.FieldAccess(), !dbg !118
  %ctag.ptr133 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr132, i32 0, i32 0, !dbg !118
  %ctag.i8134 = load i8, ptr %ctag.ptr133, align 1, !dbg !118
  %ctag135 = zext i8 %ctag.i8134 to i64, !dbg !118
  %match.cmp136 = icmp eq i64 %tag, %ctag135, !dbg !118
  br i1 %match.cmp136, label %match.arm131, label %match.next137, !dbg !118

match.arm131:                                     ; preds = %match.next106
  %subj.ptr2138 = inttoptr i64 %v.i64 to ptr, !dbg !118
  %pay.ptr139 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2138, i32 0, i32 1, !dbg !118
  %payload140 = load i64, ptr %pay.ptr139, align 8, !dbg !118
  %struct141 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !119
  %self142 = load ptr, ptr %self, align 8, !dbg !119
  %v.i64143 = ptrtoint ptr %self142 to i64, !dbg !119
  %s.ptr144 = inttoptr i64 %payload140 to ptr, !dbg !119
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 0, !dbg !119
  %object146 = load i64, ptr %field145, align 8, !dbg !119
  %a.ptr147 = inttoptr i64 %v.i64143 to ptr, !dbg !119
  %a.ptr148 = inttoptr i64 %object146 to ptr, !dbg !119
  %call149 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr147, ptr %a.ptr148), !dbg !119
  %r.nat150 = ptrtoint ptr %call149 to i64, !dbg !119
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 0, !dbg !119
  store i64 %r.nat150, ptr %field151, align 8, !dbg !119
  %s.ptr152 = inttoptr i64 %payload140 to ptr, !dbg !119
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 1, !dbg !119
  %field_name = load i64, ptr %field153, align 8, !dbg !119
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 1, !dbg !119
  store i64 %field_name, ptr %field154, align 8, !dbg !119
  %s.ptr155 = inttoptr i64 %payload140 to ptr, !dbg !119
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 2, !dbg !119
  %field_index = load i64, ptr %field156, align 8, !dbg !119
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 2, !dbg !119
  store i64 %field_index, ptr %field157, align 8, !dbg !119
  %s.ptr158 = inttoptr i64 %payload140 to ptr, !dbg !119
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr158, i32 0, i32 3, !dbg !119
  %pos160 = load i64, ptr %field159, align 8, !dbg !119
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 3, !dbg !119
  store i64 %pos160, ptr %field161, align 8, !dbg !119
  %s.ptr162 = inttoptr i64 %payload140 to ptr, !dbg !119
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 4, !dbg !119
  %typ164 = load i64, ptr %field163, align 8, !dbg !119
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 4, !dbg !119
  store i64 %typ164, ptr %field165, align 8, !dbg !119
  %struct.i64166 = ptrtoint ptr %struct141 to i64, !dbg !119
  %enum.ptr167 = call ptr @HirExpr.FieldAccess(i64 %struct.i64166), !dbg !119
  %enum.i64168 = ptrtoint ptr %enum.ptr167 to i64, !dbg !119
  ret i64 %enum.i64168, !dbg !119

match.next137:                                    ; preds = %match.next106
  %ctor.ptr170 = call ptr @HirExpr.StructLit(), !dbg !119
  %ctag.ptr171 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr170, i32 0, i32 0, !dbg !119
  %ctag.i8172 = load i8, ptr %ctag.ptr171, align 1, !dbg !119
  %ctag173 = zext i8 %ctag.i8172 to i64, !dbg !119
  %match.cmp174 = icmp eq i64 %tag, %ctag173, !dbg !119
  br i1 %match.cmp174, label %match.arm169, label %match.next175, !dbg !119

match.arm169:                                     ; preds = %match.next137
  %subj.ptr2176 = inttoptr i64 %v.i64 to ptr, !dbg !119
  %pay.ptr177 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2176, i32 0, i32 1, !dbg !119
  %payload178 = load i64, ptr %pay.ptr177, align 8, !dbg !119
  %self179 = load ptr, ptr %self, align 8, !dbg !120
  %v.i64180 = ptrtoint ptr %self179 to i64, !dbg !120
  %a.ptr181 = inttoptr i64 %v.i64180 to ptr, !dbg !120
  %a.ptr182 = inttoptr i64 %payload178 to ptr, !dbg !120
  %call183 = call i64 @HirDesugar.desugar_struct_lit(ptr %a.ptr181, ptr %a.ptr182), !dbg !120
  ret i64 %call183, !dbg !120

match.next175:                                    ; preds = %match.next137
  %ctor.ptr185 = call ptr @HirExpr.ArrayLit(), !dbg !120
  %ctag.ptr186 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr185, i32 0, i32 0, !dbg !120
  %ctag.i8187 = load i8, ptr %ctag.ptr186, align 1, !dbg !120
  %ctag188 = zext i8 %ctag.i8187 to i64, !dbg !120
  %match.cmp189 = icmp eq i64 %tag, %ctag188, !dbg !120
  br i1 %match.cmp189, label %match.arm184, label %match.next190, !dbg !120

match.arm184:                                     ; preds = %match.next175
  %subj.ptr2191 = inttoptr i64 %v.i64 to ptr, !dbg !120
  %pay.ptr192 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2191, i32 0, i32 1, !dbg !120
  %payload193 = load i64, ptr %pay.ptr192, align 8, !dbg !120
  %self194 = load ptr, ptr %self, align 8, !dbg !121
  %v.i64195 = ptrtoint ptr %self194 to i64, !dbg !121
  %a.ptr196 = inttoptr i64 %v.i64195 to ptr, !dbg !121
  %a.ptr197 = inttoptr i64 %payload193 to ptr, !dbg !121
  %call198 = call i64 @HirDesugar.desugar_array_lit(ptr %a.ptr196, ptr %a.ptr197), !dbg !121
  ret i64 %call198, !dbg !121

match.next190:                                    ; preds = %match.next175
  %ctor.ptr200 = call ptr @HirExpr.Ident(), !dbg !121
  %ctag.ptr201 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr200, i32 0, i32 0, !dbg !121
  %ctag.i8202 = load i8, ptr %ctag.ptr201, align 1, !dbg !121
  %ctag203 = zext i8 %ctag.i8202 to i64, !dbg !121
  %match.cmp204 = icmp eq i64 %tag, %ctag203, !dbg !121
  br i1 %match.cmp204, label %match.arm199, label %match.next205, !dbg !121

match.arm199:                                     ; preds = %match.next190
  %subj.ptr2206 = inttoptr i64 %v.i64 to ptr, !dbg !121
  %pay.ptr207 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2206, i32 0, i32 1, !dbg !121
  %payload208 = load i64, ptr %pay.ptr207, align 8, !dbg !121
  %enum.ptr209 = call ptr @HirExpr.Ident(i64 %payload208), !dbg !122
  %enum.i64210 = ptrtoint ptr %enum.ptr209 to i64, !dbg !122
  ret i64 %enum.i64210, !dbg !122

match.next205:                                    ; preds = %match.next190
  %ctor.ptr212 = call ptr @HirExpr.IntLit(), !dbg !122
  %ctag.ptr213 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr212, i32 0, i32 0, !dbg !122
  %ctag.i8214 = load i8, ptr %ctag.ptr213, align 1, !dbg !122
  %ctag215 = zext i8 %ctag.i8214 to i64, !dbg !122
  %match.cmp216 = icmp eq i64 %tag, %ctag215, !dbg !122
  br i1 %match.cmp216, label %match.arm211, label %match.next217, !dbg !122

match.arm211:                                     ; preds = %match.next205
  %subj.ptr2218 = inttoptr i64 %v.i64 to ptr, !dbg !122
  %pay.ptr219 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2218, i32 0, i32 1, !dbg !122
  %payload220 = load i64, ptr %pay.ptr219, align 8, !dbg !122
  %enum.ptr221 = call ptr @HirExpr.IntLit(i64 %payload220), !dbg !123
  %enum.i64222 = ptrtoint ptr %enum.ptr221 to i64, !dbg !123
  ret i64 %enum.i64222, !dbg !123

match.next217:                                    ; preds = %match.next205
  %ctor.ptr224 = call ptr @HirExpr.FloatLit(), !dbg !123
  %ctag.ptr225 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr224, i32 0, i32 0, !dbg !123
  %ctag.i8226 = load i8, ptr %ctag.ptr225, align 1, !dbg !123
  %ctag227 = zext i8 %ctag.i8226 to i64, !dbg !123
  %match.cmp228 = icmp eq i64 %tag, %ctag227, !dbg !123
  br i1 %match.cmp228, label %match.arm223, label %match.next229, !dbg !123

match.arm223:                                     ; preds = %match.next217
  %subj.ptr2230 = inttoptr i64 %v.i64 to ptr, !dbg !123
  %pay.ptr231 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2230, i32 0, i32 1, !dbg !123
  %payload232 = load i64, ptr %pay.ptr231, align 8, !dbg !123
  %enum.ptr233 = call ptr @HirExpr.FloatLit(i64 %payload232), !dbg !124
  %enum.i64234 = ptrtoint ptr %enum.ptr233 to i64, !dbg !124
  ret i64 %enum.i64234, !dbg !124

match.next229:                                    ; preds = %match.next217
  %ctor.ptr236 = call ptr @HirExpr.StringLit(), !dbg !124
  %ctag.ptr237 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr236, i32 0, i32 0, !dbg !124
  %ctag.i8238 = load i8, ptr %ctag.ptr237, align 1, !dbg !124
  %ctag239 = zext i8 %ctag.i8238 to i64, !dbg !124
  %match.cmp240 = icmp eq i64 %tag, %ctag239, !dbg !124
  br i1 %match.cmp240, label %match.arm235, label %match.next241, !dbg !124

match.arm235:                                     ; preds = %match.next229
  %subj.ptr2242 = inttoptr i64 %v.i64 to ptr, !dbg !124
  %pay.ptr243 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2242, i32 0, i32 1, !dbg !124
  %payload244 = load i64, ptr %pay.ptr243, align 8, !dbg !124
  %enum.ptr245 = call ptr @HirExpr.StringLit(i64 %payload244), !dbg !125
  %enum.i64246 = ptrtoint ptr %enum.ptr245 to i64, !dbg !125
  ret i64 %enum.i64246, !dbg !125

match.next241:                                    ; preds = %match.next229
  %ctor.ptr248 = call ptr @HirExpr.BoolLit(), !dbg !125
  %ctag.ptr249 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr248, i32 0, i32 0, !dbg !125
  %ctag.i8250 = load i8, ptr %ctag.ptr249, align 1, !dbg !125
  %ctag251 = zext i8 %ctag.i8250 to i64, !dbg !125
  %match.cmp252 = icmp eq i64 %tag, %ctag251, !dbg !125
  br i1 %match.cmp252, label %match.arm247, label %match.end, !dbg !125

match.arm247:                                     ; preds = %match.next241
  %subj.ptr2253 = inttoptr i64 %v.i64 to ptr, !dbg !125
  %pay.ptr254 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2253, i32 0, i32 1, !dbg !125
  %payload255 = load i64, ptr %pay.ptr254, align 8, !dbg !125
  %enum.ptr256 = call ptr @HirExpr.BoolLit(i64 %payload255), !dbg !108
  %enum.i64257 = ptrtoint ptr %enum.ptr256 to i64, !dbg !108
  ret i64 %enum.i64257, !dbg !108
}

declare ptr @HirStmt.Expr(i64)

declare ptr @HirStmt.VarDecl(i64)

define i64 @HirDesugar.desugar_var_decl(ptr %0, ptr %1) !dbg !126 {
entry:
  %self = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %self, align 8, !dbg !66
  %v = alloca ptr, align 8, !dbg !66
  store ptr %1, ptr %v, align 8, !dbg !66
  %init = alloca i64, align 8, !dbg !129
  %etag = call i64 @Option.None(), !dbg !129
  store i64 %etag, ptr %init, align 8, !dbg !129
    #dbg_declare(ptr %init, !128, !DIExpression(), !130)
  %v1 = load i64, ptr %v, align 8, !dbg !129
  %xm.ptr = inttoptr i64 %v1 to ptr, !dbg !129
  %fget = call i64 @VarDeclHirStmt.__field_get_init(ptr %xm.ptr), !dbg !129
  %match.res = alloca i64, align 8, !dbg !129
  store i64 0, ptr %match.res, align 8, !dbg !129
  %tag = and i64 %fget, 255, !dbg !129
  %tag.val = call i64 @Option.Some(), !dbg !129
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !129
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !129

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !131
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !132
  %v8 = load i64, ptr %v, align 8, !dbg !132
  %s.ptr = inttoptr i64 %v8 to ptr, !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !132
  %name = load i64, ptr %field, align 8, !dbg !132
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !132
  store i64 %name, ptr %field9, align 8, !dbg !132
  %v10 = load i64, ptr %v, align 8, !dbg !132
  %s.ptr11 = inttoptr i64 %v10 to ptr, !dbg !132
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !132
  %id = load i64, ptr %field12, align 8, !dbg !132
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !132
  store i64 %id, ptr %field13, align 8, !dbg !132
  %v14 = load i64, ptr %v, align 8, !dbg !132
  %s.ptr15 = inttoptr i64 %v14 to ptr, !dbg !132
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !132
  %pos = load i64, ptr %field16, align 8, !dbg !132
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !132
  store i64 %pos, ptr %field17, align 8, !dbg !132
  %v18 = load i64, ptr %v, align 8, !dbg !132
  %s.ptr19 = inttoptr i64 %v18 to ptr, !dbg !132
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !132
  %typ = load i64, ptr %field20, align 8, !dbg !132
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !132
  store i64 %typ, ptr %field21, align 8, !dbg !132
  %init22 = load i64, ptr %init, align 8, !dbg !132
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !132
  store i64 %init22, ptr %field23, align 8, !dbg !132
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !132
  ret i64 %struct.i64, !dbg !132

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !129
  %tag2 = call i64 @Option.Some(), !dbg !131
  %self3 = load ptr, ptr %self, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !131
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !131
  %a.ptr4 = inttoptr i64 %payload to ptr, !dbg !131
  %call = call i64 @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr4), !dbg !131
  %shl = shl i64 %call, 8, !dbg !131
  %enum = or i64 %shl, %tag2, !dbg !131
  store i64 %enum, ptr %init, align 8, !dbg !131
  store i64 %enum, ptr %match.res, align 8, !dbg !131
  br label %match.end, !dbg !131

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !131
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !131
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !131

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !131
}

declare ptr @HirStmt.ConstDecl(i64)

define i64 @HirDesugar.desugar_const_decl(ptr %0, ptr %1) !dbg !133 {
entry:
  %self = alloca ptr, align 8, !dbg !132
  store ptr %0, ptr %self, align 8, !dbg !132
  %c = alloca ptr, align 8, !dbg !132
  store ptr %1, ptr %c, align 8, !dbg !132
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !134
  %c1 = load i64, ptr %c, align 8, !dbg !134
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !134
  %name = load i64, ptr %field, align 8, !dbg !134
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !134
  store i64 %name, ptr %field2, align 8, !dbg !134
  %c3 = load i64, ptr %c, align 8, !dbg !134
  %s.ptr4 = inttoptr i64 %c3 to ptr, !dbg !134
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !134
  %id = load i64, ptr %field5, align 8, !dbg !134
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !134
  store i64 %id, ptr %field6, align 8, !dbg !134
  %c7 = load i64, ptr %c, align 8, !dbg !134
  %s.ptr8 = inttoptr i64 %c7 to ptr, !dbg !134
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !134
  %pos = load i64, ptr %field9, align 8, !dbg !134
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !134
  store i64 %pos, ptr %field10, align 8, !dbg !134
  %c11 = load i64, ptr %c, align 8, !dbg !134
  %s.ptr12 = inttoptr i64 %c11 to ptr, !dbg !134
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !134
  %typ = load i64, ptr %field13, align 8, !dbg !134
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !134
  store i64 %typ, ptr %field14, align 8, !dbg !134
  %self15 = load ptr, ptr %self, align 8, !dbg !134
  %v.i64 = ptrtoint ptr %self15 to i64, !dbg !134
  %c16 = load i64, ptr %c, align 8, !dbg !134
  %s.ptr17 = inttoptr i64 %c16 to ptr, !dbg !134
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !134
  %init = load i64, ptr %field18, align 8, !dbg !134
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !134
  %a.ptr19 = inttoptr i64 %init to ptr, !dbg !134
  %call = call i64 @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr19), !dbg !134
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !134
  store i64 %call, ptr %field20, align 8, !dbg !134
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !134
  ret i64 %struct.i64, !dbg !134
}

declare ptr @HirStmt.Assign(i64)

declare ptr @HirStmt.Return(i64)

define i64 @HirDesugar.desugar_return(ptr %0, ptr %1) !dbg !135 {
entry:
  %self = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %self, align 8, !dbg !134
  %r = alloca ptr, align 8, !dbg !134
  store ptr %1, ptr %r, align 8, !dbg !134
  %value = alloca i64, align 8, !dbg !138
  %etag = call i64 @Option.None(), !dbg !138
  store i64 %etag, ptr %value, align 8, !dbg !138
    #dbg_declare(ptr %value, !137, !DIExpression(), !139)
  %r1 = load i64, ptr %r, align 8, !dbg !138
  %xm.ptr = inttoptr i64 %r1 to ptr, !dbg !138
  %fget = call i64 @ReturnHirStmt.__field_get_value(ptr %xm.ptr), !dbg !138
  %match.res = alloca i64, align 8, !dbg !138
  store i64 0, ptr %match.res, align 8, !dbg !138
  %tag = and i64 %fget, 255, !dbg !138
  %tag.val = call i64 @Option.Some(), !dbg !138
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !138
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !138

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !140
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !141
  %r8 = load i64, ptr %r, align 8, !dbg !141
  %s.ptr = inttoptr i64 %r8 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !141
  %pos = load i64, ptr %field, align 8, !dbg !141
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !141
  store i64 %pos, ptr %field9, align 8, !dbg !141
  %value10 = load i64, ptr %value, align 8, !dbg !141
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !141
  store i64 %value10, ptr %field11, align 8, !dbg !141
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !141
  ret i64 %struct.i64, !dbg !141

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
  store i64 %enum, ptr %value, align 8, !dbg !140
  store i64 %enum, ptr %match.res, align 8, !dbg !140
  br label %match.end, !dbg !140

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !140
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !140
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !140

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !140
}

declare ptr @HirStmt.Loop(i64)

define i64 @HirDesugar.desugar_loop(ptr %0, ptr %1) !dbg !105 {
entry:
  %self = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %self, align 8, !dbg !141
  %l = alloca ptr, align 8, !dbg !141
  store ptr %1, ptr %l, align 8, !dbg !141
  %cond = alloca i64, align 8, !dbg !142
  %etag = call i64 @Option.None(), !dbg !142
  store i64 %etag, ptr %cond, align 8, !dbg !142
    #dbg_declare(ptr %cond, !107, !DIExpression(), !143)
  %l1 = load i64, ptr %l, align 8, !dbg !142
  %xm.ptr = inttoptr i64 %l1 to ptr, !dbg !142
  %fget = call i64 @LoopHirStmt.__field_get_cond(ptr %xm.ptr), !dbg !142
  %match.res = alloca i64, align 8, !dbg !142
  store i64 0, ptr %match.res, align 8, !dbg !142
  %tag = and i64 %fget, 255, !dbg !142
  %tag.val = call i64 @Option.Some(), !dbg !142
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !142
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !142

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !144
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !104
  %l8 = load i64, ptr %l, align 8, !dbg !104
  %s.ptr = inttoptr i64 %l8 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !104
  %pos = load i64, ptr %field, align 8, !dbg !104
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !104
  store i64 %pos, ptr %field9, align 8, !dbg !104
  %cond10 = load i64, ptr %cond, align 8, !dbg !104
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !104
  store i64 %cond10, ptr %field11, align 8, !dbg !104
  %self12 = load ptr, ptr %self, align 8, !dbg !104
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !104
  %l14 = load i64, ptr %l, align 8, !dbg !104
  %s.ptr15 = inttoptr i64 %l14 to ptr, !dbg !104
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !104
  %body = load i64, ptr %field16, align 8, !dbg !104
  %a.ptr17 = inttoptr i64 %v.i6413 to ptr, !dbg !104
  %a.ptr18 = inttoptr i64 %body to ptr, !dbg !104
  %call19 = call i64 @HirDesugar.desugar_block(ptr %a.ptr17, ptr %a.ptr18), !dbg !104
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !104
  store i64 %call19, ptr %field20, align 8, !dbg !104
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !104
  ret i64 %struct.i64, !dbg !104

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !142
  %tag2 = call i64 @Option.Some(), !dbg !144
  %self3 = load ptr, ptr %self, align 8, !dbg !144
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !144
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !144
  %a.ptr4 = inttoptr i64 %payload to ptr, !dbg !144
  %call = call i64 @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr4), !dbg !144
  %shl = shl i64 %call, 8, !dbg !144
  %enum = or i64 %shl, %tag2, !dbg !144
  store i64 %enum, ptr %cond, align 8, !dbg !144
  store i64 %enum, ptr %match.res, align 8, !dbg !144
  br label %match.end, !dbg !144

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !144
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !144
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !144

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !144
}

declare ptr @HirStmt.Defer(i64)

declare ptr @HirStmt.Errdefer(i64)

declare ptr @HirStmt.Break(i64)

declare ptr @HirStmt.Continue(i64)

declare i64 @HirStmt.AwaitPoint()

declare i64 @HirStmt.Suspend()

declare i64 @HirStmt.Resume()

declare i64 @HirStmt.EntrySwitch()

declare i64 @VarDeclHirStmt.__field_get_init(i64)

declare i64 @ReturnHirStmt.__field_get_value(i64)

declare i64 @LoopHirStmt.__field_get_cond(i64)

declare ptr @HirExpr.Binary(i64)

define i64 @HirDesugar.fold_binary(ptr %0, ptr %1) !dbg !145 {
entry:
  %self = alloca ptr, align 8, !dbg !108
  store ptr %0, ptr %self, align 8, !dbg !108
  %b = alloca ptr, align 8, !dbg !108
  store ptr %1, ptr %b, align 8, !dbg !108
  %self1 = load ptr, ptr %self, align 8, !dbg !152
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !152
  %b2 = load i64, ptr %b, align 8, !dbg !152
  %xm.ptr = inttoptr i64 %b2 to ptr, !dbg !152
  %fget = call i64 @BinaryHirExpr.__field_get_left(ptr %xm.ptr), !dbg !152
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !152
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !152
  %call = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !152
  %r.nat = ptrtoint ptr %call to i64, !dbg !152
  %left = alloca i64, align 8, !dbg !152
  store i64 %r.nat, ptr %left, align 8, !dbg !152
    #dbg_declare(ptr %left, !147, !DIExpression(), !153)
  %self4 = load ptr, ptr %self, align 8, !dbg !154
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !154
  %b6 = load i64, ptr %b, align 8, !dbg !154
  %xm.ptr7 = inttoptr i64 %b6 to ptr, !dbg !154
  %fget8 = call i64 @BinaryHirExpr.__field_get_right(ptr %xm.ptr7), !dbg !154
  %a.ptr9 = inttoptr i64 %v.i645 to ptr, !dbg !154
  %a.ptr10 = inttoptr i64 %fget8 to ptr, !dbg !154
  %call11 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr9, ptr %a.ptr10), !dbg !154
  %r.nat12 = ptrtoint ptr %call11 to i64, !dbg !154
  %right = alloca i64, align 8, !dbg !154
  store i64 %r.nat12, ptr %right, align 8, !dbg !154
    #dbg_declare(ptr %right, !148, !DIExpression(), !155)
  %b13 = load i64, ptr %b, align 8, !dbg !156
  %xm.ptr14 = inttoptr i64 %b13 to ptr, !dbg !156
  %fget15 = call i64 @BinaryHirExpr.__field_get_op(ptr %xm.ptr14), !dbg !156
  %b16 = load i64, ptr %b, align 8, !dbg !156
  %xm.ptr17 = inttoptr i64 %b16 to ptr, !dbg !156
  %fget18 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr17), !dbg !156
  %a.ptr19 = inttoptr i64 %r.nat to ptr, !dbg !156
  %a.ptr20 = inttoptr i64 %fget15 to ptr, !dbg !156
  %a.ptr21 = inttoptr i64 %r.nat12 to ptr, !dbg !156
  %a.ptr22 = inttoptr i64 %fget18 to ptr, !dbg !156
  %call23 = call ptr @try_fold_int_binary(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22), !dbg !156
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !156
  %int_result = alloca i64, align 8, !dbg !156
  store i64 %r.nat24, ptr %int_result, align 8, !dbg !156
    #dbg_declare(ptr %int_result, !149, !DIExpression(), !157)
  %match.res = alloca i64, align 8, !dbg !156
  store i64 0, ptr %match.res, align 8, !dbg !156
  %tag = and i64 %r.nat24, 255, !dbg !156
  %tag.val = call i64 @Option.Some(), !dbg !156
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !156
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !156

match.end:                                        ; preds = %match.arm31, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !158
  %b34 = load i64, ptr %b, align 8, !dbg !159
  %xm.ptr35 = inttoptr i64 %b34 to ptr, !dbg !159
  %fget36 = call i64 @BinaryHirExpr.__field_get_op(ptr %xm.ptr35), !dbg !159
  %b37 = load i64, ptr %b, align 8, !dbg !159
  %xm.ptr38 = inttoptr i64 %b37 to ptr, !dbg !159
  %fget39 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr38), !dbg !159
  %a.ptr40 = inttoptr i64 %r.nat to ptr, !dbg !159
  %a.ptr41 = inttoptr i64 %fget36 to ptr, !dbg !159
  %a.ptr42 = inttoptr i64 %r.nat12 to ptr, !dbg !159
  %a.ptr43 = inttoptr i64 %fget39 to ptr, !dbg !159
  %call44 = call ptr @try_fold_bool_binary(ptr %a.ptr40, ptr %a.ptr41, ptr %a.ptr42, ptr %a.ptr43), !dbg !159
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !159
  %bool_result = alloca i64, align 8, !dbg !159
  store i64 %r.nat45, ptr %bool_result, align 8, !dbg !159
    #dbg_declare(ptr %bool_result, !150, !DIExpression(), !160)
  %match.res46 = alloca i64, align 8, !dbg !159
  store i64 0, ptr %match.res46, align 8, !dbg !159
  %tag47 = and i64 %r.nat45, 255, !dbg !159
  %tag.val50 = call i64 @Option.Some(), !dbg !159
  %match.cmp51 = icmp eq i64 %tag47, %tag.val50, !dbg !159
  br i1 %match.cmp51, label %match.arm49, label %match.next52, !dbg !159

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %r.nat24, 8, !dbg !156
  %self25 = load ptr, ptr %self, align 8, !dbg !161
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !161
  %s.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !161
  %changes_made = load i64, ptr %field, align 8, !dbg !161
  %add = add i64 %changes_made, 1, !dbg !161
  %self27 = load ptr, ptr %self, align 8, !dbg !161
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !161
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !161
  %field30 = getelementptr inbounds nuw { i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !161
  store i64 %add, ptr %field30, align 8, !dbg !161
  ret i64 %payload, !dbg !158

match.next:                                       ; preds = %entry
  %tag.val32 = call i64 @Option.None(), !dbg !158
  %match.cmp33 = icmp eq i64 %tag, %tag.val32, !dbg !158
  br i1 %match.cmp33, label %match.arm31, label %match.end, !dbg !158

match.arm31:                                      ; preds = %match.next
  br label %match.end, !dbg !158

match.end48:                                      ; preds = %match.arm64, %match.next52
  %match.val67 = load i64, ptr %match.res46, align 8, !dbg !162
  %b68 = load i64, ptr %b, align 8, !dbg !163
  %xm.ptr69 = inttoptr i64 %b68 to ptr, !dbg !163
  %fget70 = call i64 @BinaryHirExpr.__field_get_op(ptr %xm.ptr69), !dbg !163
  %b71 = load i64, ptr %b, align 8, !dbg !163
  %xm.ptr72 = inttoptr i64 %b71 to ptr, !dbg !163
  %fget73 = call i64 @BinaryHirExpr.__field_get_pos(ptr %xm.ptr72), !dbg !163
  %a.ptr74 = inttoptr i64 %r.nat to ptr, !dbg !163
  %a.ptr75 = inttoptr i64 %fget70 to ptr, !dbg !163
  %a.ptr76 = inttoptr i64 %r.nat12 to ptr, !dbg !163
  %a.ptr77 = inttoptr i64 %fget73 to ptr, !dbg !163
  %call78 = call ptr @try_fold_string_binary(ptr %a.ptr74, ptr %a.ptr75, ptr %a.ptr76, ptr %a.ptr77), !dbg !163
  %r.nat79 = ptrtoint ptr %call78 to i64, !dbg !163
  %str_result = alloca i64, align 8, !dbg !163
  store i64 %r.nat79, ptr %str_result, align 8, !dbg !163
    #dbg_declare(ptr %str_result, !151, !DIExpression(), !164)
  %match.res80 = alloca i64, align 8, !dbg !163
  store i64 0, ptr %match.res80, align 8, !dbg !163
  %tag81 = and i64 %r.nat79, 255, !dbg !163
  %tag.val84 = call i64 @Option.Some(), !dbg !163
  %match.cmp85 = icmp eq i64 %tag81, %tag.val84, !dbg !163
  br i1 %match.cmp85, label %match.arm83, label %match.next86, !dbg !163

match.arm49:                                      ; preds = %match.end
  %payload53 = ashr i64 %r.nat45, 8, !dbg !159
  %self54 = load ptr, ptr %self, align 8, !dbg !165
  %v.i6455 = ptrtoint ptr %self54 to i64, !dbg !165
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !165
  %field57 = getelementptr inbounds nuw { i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !165
  %changes_made58 = load i64, ptr %field57, align 8, !dbg !165
  %add59 = add i64 %changes_made58, 1, !dbg !165
  %self60 = load ptr, ptr %self, align 8, !dbg !165
  %v.i6461 = ptrtoint ptr %self60 to i64, !dbg !165
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !165
  %field63 = getelementptr inbounds nuw { i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !165
  store i64 %add59, ptr %field63, align 8, !dbg !165
  ret i64 %payload53, !dbg !162

match.next52:                                     ; preds = %match.end
  %tag.val65 = call i64 @Option.None(), !dbg !162
  %match.cmp66 = icmp eq i64 %tag47, %tag.val65, !dbg !162
  br i1 %match.cmp66, label %match.arm64, label %match.end48, !dbg !162

match.arm64:                                      ; preds = %match.next52
  br label %match.end48, !dbg !162

match.end82:                                      ; preds = %match.arm98, %match.next86
  %match.val101 = load i64, ptr %match.res80, align 8, !dbg !166
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !167
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !167
  store i64 %r.nat, ptr %field102, align 8, !dbg !167
  %b103 = load i64, ptr %b, align 8, !dbg !167
  %s.ptr104 = inttoptr i64 %b103 to ptr, !dbg !167
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 1, !dbg !167
  %op = load i64, ptr %field105, align 8, !dbg !167
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !167
  store i64 %op, ptr %field106, align 8, !dbg !167
  %b107 = load i64, ptr %b, align 8, !dbg !167
  %s.ptr108 = inttoptr i64 %b107 to ptr, !dbg !167
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !167
  %pos = load i64, ptr %field109, align 8, !dbg !167
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !167
  store i64 %pos, ptr %field110, align 8, !dbg !167
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !167
  store i64 %r.nat12, ptr %field111, align 8, !dbg !167
  %b112 = load i64, ptr %b, align 8, !dbg !167
  %s.ptr113 = inttoptr i64 %b112 to ptr, !dbg !167
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 4, !dbg !167
  %typ = load i64, ptr %field114, align 8, !dbg !167
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !167
  store i64 %typ, ptr %field115, align 8, !dbg !167
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !167
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !167
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !167
  ret i64 %enum.i64, !dbg !167

match.arm83:                                      ; preds = %match.end48
  %payload87 = ashr i64 %r.nat79, 8, !dbg !163
  %self88 = load ptr, ptr %self, align 8, !dbg !168
  %v.i6489 = ptrtoint ptr %self88 to i64, !dbg !168
  %s.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !168
  %field91 = getelementptr inbounds nuw { i64 }, ptr %s.ptr90, i32 0, i32 0, !dbg !168
  %changes_made92 = load i64, ptr %field91, align 8, !dbg !168
  %add93 = add i64 %changes_made92, 1, !dbg !168
  %self94 = load ptr, ptr %self, align 8, !dbg !168
  %v.i6495 = ptrtoint ptr %self94 to i64, !dbg !168
  %s.ptr96 = inttoptr i64 %v.i6495 to ptr, !dbg !168
  %field97 = getelementptr inbounds nuw { i64 }, ptr %s.ptr96, i32 0, i32 0, !dbg !168
  store i64 %add93, ptr %field97, align 8, !dbg !168
  ret i64 %payload87, !dbg !166

match.next86:                                     ; preds = %match.end48
  %tag.val99 = call i64 @Option.None(), !dbg !166
  %match.cmp100 = icmp eq i64 %tag81, %tag.val99, !dbg !166
  br i1 %match.cmp100, label %match.arm98, label %match.end82, !dbg !166

match.arm98:                                      ; preds = %match.next86
  br label %match.end82, !dbg !166
}

declare ptr @HirExpr.Unary(i64)

define i64 @HirDesugar.fold_unary(ptr %0, ptr %1) !dbg !169 {
entry:
  %self = alloca ptr, align 8, !dbg !167
  store ptr %0, ptr %self, align 8, !dbg !167
  %u = alloca ptr, align 8, !dbg !167
  store ptr %1, ptr %u, align 8, !dbg !167
  %self1 = load ptr, ptr %self, align 8, !dbg !173
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !173
  %u2 = load i64, ptr %u, align 8, !dbg !173
  %xm.ptr = inttoptr i64 %u2 to ptr, !dbg !173
  %fget = call i64 @UnaryHirExpr.__field_get_operand(ptr %xm.ptr), !dbg !173
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !173
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !173
  %call = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !173
  %r.nat = ptrtoint ptr %call to i64, !dbg !173
  %operand = alloca i64, align 8, !dbg !173
  store i64 %r.nat, ptr %operand, align 8, !dbg !173
    #dbg_declare(ptr %operand, !171, !DIExpression(), !174)
  %u4 = load i64, ptr %u, align 8, !dbg !175
  %xm.ptr5 = inttoptr i64 %u4 to ptr, !dbg !175
  %fget6 = call i64 @UnaryHirExpr.__field_get_op(ptr %xm.ptr5), !dbg !175
  %u7 = load i64, ptr %u, align 8, !dbg !175
  %xm.ptr8 = inttoptr i64 %u7 to ptr, !dbg !175
  %fget9 = call i64 @UnaryHirExpr.__field_get_pos(ptr %xm.ptr8), !dbg !175
  %a.ptr10 = inttoptr i64 %fget6 to ptr, !dbg !175
  %a.ptr11 = inttoptr i64 %r.nat to ptr, !dbg !175
  %a.ptr12 = inttoptr i64 %fget9 to ptr, !dbg !175
  %call13 = call ptr @try_fold_unary(ptr %a.ptr10, ptr %a.ptr11, ptr %a.ptr12), !dbg !175
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !175
  %result = alloca i64, align 8, !dbg !175
  store i64 %r.nat14, ptr %result, align 8, !dbg !175
    #dbg_declare(ptr %result, !172, !DIExpression(), !176)
  %match.res = alloca i64, align 8, !dbg !175
  store i64 0, ptr %match.res, align 8, !dbg !175
  %tag = and i64 %r.nat14, 255, !dbg !175
  %tag.val = call i64 @Option.Some(), !dbg !175
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !175
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !175

match.end:                                        ; preds = %match.arm21, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !177
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !178
  %u24 = load i64, ptr %u, align 8, !dbg !178
  %s.ptr25 = inttoptr i64 %u24 to ptr, !dbg !178
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !178
  %op = load i64, ptr %field26, align 8, !dbg !178
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !178
  store i64 %op, ptr %field27, align 8, !dbg !178
  %u28 = load i64, ptr %u, align 8, !dbg !178
  %s.ptr29 = inttoptr i64 %u28 to ptr, !dbg !178
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !178
  %pos = load i64, ptr %field30, align 8, !dbg !178
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !178
  store i64 %pos, ptr %field31, align 8, !dbg !178
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !178
  store i64 %r.nat, ptr %field32, align 8, !dbg !178
  %u33 = load i64, ptr %u, align 8, !dbg !178
  %s.ptr34 = inttoptr i64 %u33 to ptr, !dbg !178
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !178
  %typ = load i64, ptr %field35, align 8, !dbg !178
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !178
  store i64 %typ, ptr %field36, align 8, !dbg !178
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !178
  %enum.ptr = call ptr @HirExpr.Unary(i64 %struct.i64), !dbg !178
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !178
  ret i64 %enum.i64, !dbg !178

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %r.nat14, 8, !dbg !175
  %self15 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !179
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !179
  %changes_made = load i64, ptr %field, align 8, !dbg !179
  %add = add i64 %changes_made, 1, !dbg !179
  %self17 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !179
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !179
  %field20 = getelementptr inbounds nuw { i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !179
  store i64 %add, ptr %field20, align 8, !dbg !179
  ret i64 %payload, !dbg !177

match.next:                                       ; preds = %entry
  %tag.val22 = call i64 @Option.None(), !dbg !177
  %match.cmp23 = icmp eq i64 %tag, %tag.val22, !dbg !177
  br i1 %match.cmp23, label %match.arm21, label %match.end, !dbg !177

match.arm21:                                      ; preds = %match.next
  br label %match.end, !dbg !177
}

declare ptr @HirExpr.If(i64)

define i64 @HirDesugar.eliminate_dead_branches(ptr %0, ptr %1) !dbg !86 {
entry:
  %self = alloca ptr, align 8, !dbg !178
  store ptr %0, ptr %self, align 8, !dbg !178
  %e = alloca ptr, align 8, !dbg !178
  store ptr %1, ptr %e, align 8, !dbg !178
  %self1 = load ptr, ptr %self, align 8, !dbg !180
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !180
  %e2 = load i64, ptr %e, align 8, !dbg !180
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !180
  %fget = call i64 @IfHirExpr.__field_get_cond(ptr %xm.ptr), !dbg !180
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !180
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !180
  %call = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !180
  %r.nat = ptrtoint ptr %call to i64, !dbg !180
  %cond = alloca i64, align 8, !dbg !180
  store i64 %r.nat, ptr %cond, align 8, !dbg !180
    #dbg_declare(ptr %cond, !88, !DIExpression(), !181)
  %self4 = load ptr, ptr %self, align 8, !dbg !182
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !182
  %e6 = load i64, ptr %e, align 8, !dbg !182
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !182
  %fget8 = call i64 @IfHirExpr.__field_get_then_block(ptr %xm.ptr7), !dbg !182
  %a.ptr9 = inttoptr i64 %v.i645 to ptr, !dbg !182
  %a.ptr10 = inttoptr i64 %fget8 to ptr, !dbg !182
  %call11 = call i64 @HirDesugar.desugar_block(ptr %a.ptr9, ptr %a.ptr10), !dbg !182
  %then_blk = alloca i64, align 8, !dbg !182
  store i64 %call11, ptr %then_blk, align 8, !dbg !182
    #dbg_declare(ptr %then_blk, !89, !DIExpression(), !183)
  %else_br = alloca i64, align 8, !dbg !184
  %etag = call i64 @Option.None(), !dbg !184
  store i64 %etag, ptr %else_br, align 8, !dbg !184
    #dbg_declare(ptr %else_br, !90, !DIExpression(), !185)
  %e12 = load i64, ptr %e, align 8, !dbg !184
  %xm.ptr13 = inttoptr i64 %e12 to ptr, !dbg !184
  %fget14 = call i64 @IfHirExpr.__field_get_else_branch(ptr %xm.ptr13), !dbg !184
  %match.res = alloca i64, align 8, !dbg !184
  store i64 0, ptr %match.res, align 8, !dbg !184
  %tag = and i64 %fget14, 255, !dbg !184
  %tag.val = call i64 @Option.Some(), !dbg !184
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !184
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !184

match.end:                                        ; preds = %match.arm22, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !186
  %match.res25 = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res25, align 8, !dbg !186
  %is.null = icmp eq i64 %r.nat, 0, !dbg !186
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !186

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget14, 8, !dbg !184
  %tag15 = call i64 @Option.Some(), !dbg !186
  %self16 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !186
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !186
  %a.ptr19 = inttoptr i64 %payload to ptr, !dbg !186
  %call20 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr18, ptr %a.ptr19), !dbg !186
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !186
  %shl = shl i64 %r.nat21, 8, !dbg !186
  %enum = or i64 %shl, %tag15, !dbg !186
  store i64 %enum, ptr %else_br, align 8, !dbg !186
  store i64 %enum, ptr %match.res, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next:                                       ; preds = %entry
  %tag.val23 = call i64 @Option.None(), !dbg !186
  %match.cmp24 = icmp eq i64 %tag, %tag.val23, !dbg !186
  br i1 %match.cmp24, label %match.arm22, label %match.end, !dbg !186

match.arm22:                                      ; preds = %match.next
  br label %match.end, !dbg !186

tag.gep:                                          ; preds = %match.end
  %subj.ptr = inttoptr i64 %r.nat to ptr, !dbg !186
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !186
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !186
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !186
  br label %tag.done, !dbg !186

tag.null:                                         ; preds = %match.end
  %tag.mask = and i64 %r.nat, 255, !dbg !186
  br label %tag.done, !dbg !186

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag26 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !186
  %ctor.ptr = call ptr @HirExpr.BoolLit(), !dbg !186
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !186
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !186
  %ctag = zext i8 %ctag.i8 to i64, !dbg !186
  %match.cmp29 = icmp eq i64 %tag26, %ctag, !dbg !186
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !186

match.end27:                                      ; preds = %match.arm70, %match.end54
  %match.val71 = load i64, ptr %match.res25, align 8, !dbg !187
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %e72 = load i64, ptr %e, align 8, !dbg !85
  %s.ptr73 = inttoptr i64 %e72 to ptr, !dbg !85
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !85
  %pos = load i64, ptr %field74, align 8, !dbg !85
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 %pos, ptr %field75, align 8, !dbg !85
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 %r.nat, ptr %field76, align 8, !dbg !85
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !85
  store i64 %call11, ptr %field77, align 8, !dbg !85
  %else_br78 = load i64, ptr %else_br, align 8, !dbg !85
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !85
  store i64 %else_br78, ptr %field79, align 8, !dbg !85
  %e80 = load i64, ptr %e, align 8, !dbg !85
  %s.ptr81 = inttoptr i64 %e80 to ptr, !dbg !85
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 4, !dbg !85
  %typ = load i64, ptr %field82, align 8, !dbg !85
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !85
  store i64 %typ, ptr %field83, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  %enum.ptr84 = call ptr @HirExpr.If(i64 %struct.i64), !dbg !85
  %enum.i6485 = ptrtoint ptr %enum.ptr84 to i64, !dbg !85
  ret i64 %enum.i6485, !dbg !85

match.arm28:                                      ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !186
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !186
  %payload31 = load i64, ptr %pay.ptr, align 8, !dbg !186
  %xm.ptr32 = inttoptr i64 %payload31 to ptr, !dbg !186
  %fget33 = call i64 @BoolLitHirExpr.__field_get_value(ptr %xm.ptr32), !dbg !186
  %cond34 = trunc i64 %fget33 to i1, !dbg !186
  br i1 %cond34, label %then, label %else, !dbg !186

match.next30:                                     ; preds = %tag.done
  br label %match.arm70, !dbg !187

then:                                             ; preds = %match.arm28
  %self35 = load ptr, ptr %self, align 8, !dbg !188
  %v.i6436 = ptrtoint ptr %self35 to i64, !dbg !188
  %s.ptr = inttoptr i64 %v.i6436 to ptr, !dbg !188
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !188
  %changes_made = load i64, ptr %field, align 8, !dbg !188
  %add = add i64 %changes_made, 1, !dbg !188
  %self37 = load ptr, ptr %self, align 8, !dbg !188
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !188
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !188
  %field40 = getelementptr inbounds nuw { i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !188
  store i64 %add, ptr %field40, align 8, !dbg !188
  %enum.ptr = call ptr @HirExpr.Block(i64 %call11), !dbg !189
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !189
  ret i64 %enum.i64, !dbg !189

else:                                             ; preds = %match.arm28
  br label %merge, !dbg !189

merge:                                            ; preds = %else
  %self41 = load ptr, ptr %self, align 8, !dbg !190
  %v.i6442 = ptrtoint ptr %self41 to i64, !dbg !190
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !190
  %field44 = getelementptr inbounds nuw { i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !190
  %changes_made45 = load i64, ptr %field44, align 8, !dbg !190
  %add46 = add i64 %changes_made45, 1, !dbg !190
  %self47 = load ptr, ptr %self, align 8, !dbg !190
  %v.i6448 = ptrtoint ptr %self47 to i64, !dbg !190
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !190
  %field50 = getelementptr inbounds nuw { i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !190
  store i64 %add46, ptr %field50, align 8, !dbg !190
  %else_br51 = load i64, ptr %else_br, align 8, !dbg !190
  %match.res52 = alloca i64, align 8, !dbg !190
  store i64 0, ptr %match.res52, align 8, !dbg !190
  %tag53 = and i64 %else_br51, 255, !dbg !190
  %tag.val56 = call i64 @Option.Some(), !dbg !190
  %match.cmp57 = icmp eq i64 %tag53, %tag.val56, !dbg !190
  br i1 %match.cmp57, label %match.arm55, label %match.next58, !dbg !190

match.end54:                                      ; preds = %match.next58
  %match.val69 = load i64, ptr %match.res52, align 8, !dbg !187
  store i64 %match.val69, ptr %match.res25, align 8, !dbg !187
  br label %match.end27, !dbg !187

match.arm55:                                      ; preds = %merge
  %payload59 = ashr i64 %else_br51, 8, !dbg !190
  ret i64 %payload59, !dbg !191

match.next58:                                     ; preds = %merge
  %tag.val61 = call i64 @Option.None(), !dbg !191
  %match.cmp62 = icmp eq i64 %tag53, %tag.val61, !dbg !191
  br i1 %match.cmp62, label %match.arm60, label %match.end54, !dbg !191

match.arm60:                                      ; preds = %match.next58
  %e63 = load i64, ptr %e, align 8, !dbg !187
  %xm.ptr64 = inttoptr i64 %e63 to ptr, !dbg !187
  %fget65 = call i64 @IfHirExpr.__field_get_pos(ptr %xm.ptr64), !dbg !187
  %call66 = call i64 @hir_block_empty(i64 %fget65), !dbg !187
  %enum.ptr67 = call ptr @HirExpr.Block(i64 %call66), !dbg !187
  %enum.i6468 = ptrtoint ptr %enum.ptr67 to i64, !dbg !187
  ret i64 %enum.i6468, !dbg !187

match.arm70:                                      ; preds = %match.next30
  br label %match.end27, !dbg !187
}

declare ptr @HirExpr.Call(i64)

define i64 @HirDesugar.desugar_call(ptr %0, ptr %1) !dbg !192 {
entry:
  %self = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %self, align 8, !dbg !97
  %c = alloca ptr, align 8, !dbg !97
  store ptr %1, ptr %c, align 8, !dbg !97
  %args = alloca i64, align 8, !dbg !203
  %call = call i64 @List.new(), !dbg !203
  store i64 %call, ptr %args, align 8, !dbg !203
    #dbg_declare(ptr %args, !194, !DIExpression(), !204)
  %c1 = load i64, ptr %c, align 8, !dbg !205
  %xm.ptr = inttoptr i64 %c1 to ptr, !dbg !205
  %fget = call i64 @CallHirExpr.__field_get_args(ptr %xm.ptr), !dbg !205
  %len = call i64 @List.len(i64 %fget), !dbg !205
  %__iter_i = alloca i64, align 8, !dbg !205
  %a = alloca i64, align 8, !dbg !205
  store i64 0, ptr %__iter_i, align 8, !dbg !205
  br label %iter.cond, !dbg !205

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !205
  %cmp = icmp slt i64 %i, %len, !dbg !205
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !205

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !205
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !205
  store i64 %elem, ptr %a, align 8, !dbg !205
  %args2 = load i64, ptr %args, align 8, !dbg !205
  %self3 = load ptr, ptr %self, align 8, !dbg !205
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !205
  %a4 = load i64, ptr %a, align 8, !dbg !205
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !205
  %a.ptr5 = inttoptr i64 %a4 to ptr, !dbg !205
  %call6 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !205
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !205
  %call7 = call i64 @List.push(i64 %args2, i64 %r.nat), !dbg !205
  br label %iter.inc, !dbg !205

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !205
  %i.next = add i64 %i.inc, 1, !dbg !205
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !205
  br label %iter.cond, !dbg !205

iter.end:                                         ; preds = %iter.cond
  %c8 = load i64, ptr %c, align 8, !dbg !205
  %xm.ptr9 = inttoptr i64 %c8 to ptr, !dbg !205
  %fget10 = call i64 @CallHirExpr.__field_get_func(ptr %xm.ptr9), !dbg !205
  %match.res = alloca i64, align 8, !dbg !205
  store i64 0, ptr %match.res, align 8, !dbg !205
  %is.null = icmp eq i64 %fget10, 0, !dbg !205
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !205

tag.gep:                                          ; preds = %iter.end
  %subj.ptr = inttoptr i64 %fget10 to ptr, !dbg !205
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !205
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !205
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !205
  br label %tag.done, !dbg !205

tag.null:                                         ; preds = %iter.end
  %tag.mask = and i64 %fget10, 255, !dbg !205
  br label %tag.done, !dbg !205

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !205
  %ctor.ptr = call ptr @HirExpr.FieldAccess(), !dbg !205
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !205
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !205
  %ctag = zext i8 %ctag.i8 to i64, !dbg !205
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !205
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !205

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !206
  ret i64 %match.val, !dbg !206

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget10 to ptr, !dbg !205
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !205
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !205
  %self11 = load ptr, ptr %self, align 8, !dbg !207
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !207
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !207
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !207
  %object = load i64, ptr %field, align 8, !dbg !207
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !207
  %a.ptr14 = inttoptr i64 %object to ptr, !dbg !207
  %call15 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr13, ptr %a.ptr14), !dbg !207
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !207
  %obj = alloca i64, align 8, !dbg !207
  store i64 %r.nat16, ptr %obj, align 8, !dbg !207
    #dbg_declare(ptr %obj, !195, !DIExpression(), !208)
  %call17 = call i64 @hir_expr_type(i64 %r.nat16), !dbg !209
  %obj_type = alloca i64, align 8, !dbg !209
  store i64 %call17, ptr %obj_type, align 8, !dbg !209
    #dbg_declare(ptr %obj_type, !196, !DIExpression(), !210)
  %a.ptr18 = inttoptr i64 %call17 to ptr, !dbg !211
  %call19 = call ptr @extract_type_name(ptr %a.ptr18), !dbg !211
  %r.nat20 = ptrtoint ptr %call19 to i64, !dbg !211
  %type_name = alloca i64, align 8, !dbg !211
  store i64 %r.nat20, ptr %type_name, align 8, !dbg !211
    #dbg_declare(ptr %type_name, !197, !DIExpression(), !212)
  %streq = call i64 @str_eq(i64 %r.nat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !211
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !211
  %strne = zext i1 %strne.cmp to i64, !dbg !211
  %cond = trunc i64 %strne to i1, !dbg !211
  br i1 %cond, label %then, label %else, !dbg !211

match.next:                                       ; preds = %tag.done
  br label %match.arm113, !dbg !213

then:                                             ; preds = %match.arm
  %self21 = load ptr, ptr %self, align 8, !dbg !214
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !214
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !214
  %field24 = getelementptr inbounds nuw { i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !214
  %changes_made = load i64, ptr %field24, align 8, !dbg !214
  %add = add i64 %changes_made, 1, !dbg !214
  %self25 = load ptr, ptr %self, align 8, !dbg !214
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !214
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !214
  %field28 = getelementptr inbounds nuw { i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !214
  store i64 %add, ptr %field28, align 8, !dbg !214
  %concat = call ptr @__vela_string_concat(i64 %r.nat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !215
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !215
  %field29 = call i64 @FieldAccessHirExpr.__field_get_field_name(i64 %payload), !dbg !215
  %istr = call ptr @__vela_i64_to_string(i64 %field29), !dbg !215
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !215
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !215
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !215
  %qualified = alloca i64, align 8, !dbg !215
  store i64 %concat.i6431, ptr %qualified, align 8, !dbg !215
    #dbg_declare(ptr %qualified, !198, !DIExpression(), !216)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !217
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !217
  store i64 %concat.i6431, ptr %field32, align 8, !dbg !217
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !217
  store i64 0, ptr %field33, align 8, !dbg !217
  %s.ptr34 = inttoptr i64 %payload to ptr, !dbg !217
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !217
  %pos = load i64, ptr %field35, align 8, !dbg !217
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !217
  store i64 %pos, ptr %field36, align 8, !dbg !217
  %c37 = load i64, ptr %c, align 8, !dbg !217
  %xm.ptr38 = inttoptr i64 %c37 to ptr, !dbg !217
  %fget39 = call i64 @CallHirExpr.__field_get_typ(ptr %xm.ptr38), !dbg !217
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !217
  store i64 %fget39, ptr %field40, align 8, !dbg !217
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !217
  %enum.ptr = call ptr @HirExpr.Ident(i64 %struct.i64), !dbg !217
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !217
  %func_ident = alloca i64, align 8, !dbg !217
  store i64 %enum.i64, ptr %func_ident, align 8, !dbg !217
    #dbg_declare(ptr %func_ident, !199, !DIExpression(), !218)
  %new_args = alloca i64, align 8, !dbg !219
  %call41 = call i64 @List.new(), !dbg !219
  store i64 %call41, ptr %new_args, align 8, !dbg !219
    #dbg_declare(ptr %new_args, !200, !DIExpression(), !220)
  %new_args42 = load i64, ptr %new_args, align 8, !dbg !219
  %call43 = call i64 @List.push(i64 %new_args42, i64 %r.nat16), !dbg !219
  %args44 = load i64, ptr %args, align 8, !dbg !221
  %len45 = call i64 @List.len(i64 %args44), !dbg !221
  %__iter_i46 = alloca i64, align 8, !dbg !221
  %a47 = alloca i64, align 8, !dbg !221
  store i64 0, ptr %__iter_i46, align 8, !dbg !221
  br label %iter.cond48, !dbg !221

else:                                             ; preds = %match.arm
  br label %merge, !dbg !222

merge:                                            ; preds = %else
  %struct77 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !223
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 0, !dbg !223
  store i64 %r.nat16, ptr %field78, align 8, !dbg !223
  %s.ptr79 = inttoptr i64 %payload to ptr, !dbg !223
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 1, !dbg !223
  %field_name = load i64, ptr %field80, align 8, !dbg !223
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 1, !dbg !223
  store i64 %field_name, ptr %field81, align 8, !dbg !223
  %s.ptr82 = inttoptr i64 %payload to ptr, !dbg !223
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 2, !dbg !223
  %field_index = load i64, ptr %field83, align 8, !dbg !223
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 2, !dbg !223
  store i64 %field_index, ptr %field84, align 8, !dbg !223
  %s.ptr85 = inttoptr i64 %payload to ptr, !dbg !223
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 3, !dbg !223
  %pos87 = load i64, ptr %field86, align 8, !dbg !223
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 3, !dbg !223
  store i64 %pos87, ptr %field88, align 8, !dbg !223
  %s.ptr89 = inttoptr i64 %payload to ptr, !dbg !223
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 4, !dbg !223
  %typ91 = load i64, ptr %field90, align 8, !dbg !223
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 4, !dbg !223
  store i64 %typ91, ptr %field92, align 8, !dbg !223
  %struct.i6493 = ptrtoint ptr %struct77 to i64, !dbg !223
  %enum.ptr94 = call ptr @HirExpr.FieldAccess(i64 %struct.i6493), !dbg !223
  %enum.i6495 = ptrtoint ptr %enum.ptr94 to i64, !dbg !223
  %new_fa = alloca i64, align 8, !dbg !223
  store i64 %enum.i6495, ptr %new_fa, align 8, !dbg !223
    #dbg_declare(ptr %new_fa, !201, !DIExpression(), !224)
  %struct96 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !213
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 0, !dbg !213
  store i64 %enum.i6495, ptr %field97, align 8, !dbg !213
  %c98 = load i64, ptr %c, align 8, !dbg !213
  %s.ptr99 = inttoptr i64 %c98 to ptr, !dbg !213
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 1, !dbg !213
  %pos101 = load i64, ptr %field100, align 8, !dbg !213
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 1, !dbg !213
  store i64 %pos101, ptr %field102, align 8, !dbg !213
  %args103 = load i64, ptr %args, align 8, !dbg !213
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 2, !dbg !213
  store i64 %args103, ptr %field104, align 8, !dbg !213
  %c105 = load i64, ptr %c, align 8, !dbg !213
  %s.ptr106 = inttoptr i64 %c105 to ptr, !dbg !213
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 3, !dbg !213
  %typ108 = load i64, ptr %field107, align 8, !dbg !213
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 3, !dbg !213
  store i64 %typ108, ptr %field109, align 8, !dbg !213
  %struct.i64110 = ptrtoint ptr %struct96 to i64, !dbg !213
  %enum.ptr111 = call ptr @HirExpr.Call(i64 %struct.i64110), !dbg !213
  %enum.i64112 = ptrtoint ptr %enum.ptr111 to i64, !dbg !213
  ret i64 %enum.i64112, !dbg !213

iter.cond48:                                      ; preds = %iter.inc50, %then
  %i52 = load i64, ptr %__iter_i46, align 8, !dbg !221
  %cmp53 = icmp slt i64 %i52, %len45, !dbg !221
  br i1 %cmp53, label %iter.body49, label %iter.end51, !dbg !221

iter.body49:                                      ; preds = %iter.cond48
  %i.cur54 = load i64, ptr %__iter_i46, align 8, !dbg !221
  %elem55 = call i64 @List.__index(i64 %args44, i64 %i.cur54), !dbg !221
  store i64 %elem55, ptr %a47, align 8, !dbg !221
  %new_args56 = load i64, ptr %new_args, align 8, !dbg !221
  %a57 = load i64, ptr %a47, align 8, !dbg !221
  %call58 = call i64 @List.push(i64 %new_args56, i64 %a57), !dbg !221
  br label %iter.inc50, !dbg !221

iter.inc50:                                       ; preds = %iter.body49
  %i.inc59 = load i64, ptr %__iter_i46, align 8, !dbg !221
  %i.next60 = add i64 %i.inc59, 1, !dbg !221
  store i64 %i.next60, ptr %__iter_i46, align 8, !dbg !221
  br label %iter.cond48, !dbg !221

iter.end51:                                       ; preds = %iter.cond48
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !222
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !222
  store i64 %enum.i64, ptr %field62, align 8, !dbg !222
  %c63 = load i64, ptr %c, align 8, !dbg !222
  %s.ptr64 = inttoptr i64 %c63 to ptr, !dbg !222
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 1, !dbg !222
  %pos66 = load i64, ptr %field65, align 8, !dbg !222
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !222
  store i64 %pos66, ptr %field67, align 8, !dbg !222
  %new_args68 = load i64, ptr %new_args, align 8, !dbg !222
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 2, !dbg !222
  store i64 %new_args68, ptr %field69, align 8, !dbg !222
  %c70 = load i64, ptr %c, align 8, !dbg !222
  %s.ptr71 = inttoptr i64 %c70 to ptr, !dbg !222
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 3, !dbg !222
  %typ = load i64, ptr %field72, align 8, !dbg !222
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 3, !dbg !222
  store i64 %typ, ptr %field73, align 8, !dbg !222
  %struct.i6474 = ptrtoint ptr %struct61 to i64, !dbg !222
  %enum.ptr75 = call ptr @HirExpr.Call(i64 %struct.i6474), !dbg !222
  %enum.i6476 = ptrtoint ptr %enum.ptr75 to i64, !dbg !222
  ret i64 %enum.i6476, !dbg !222

match.arm113:                                     ; preds = %match.next
  %self114 = load ptr, ptr %self, align 8, !dbg !225
  %v.i64115 = ptrtoint ptr %self114 to i64, !dbg !225
  %c116 = load i64, ptr %c, align 8, !dbg !225
  %s.ptr117 = inttoptr i64 %c116 to ptr, !dbg !225
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 0, !dbg !225
  %func = load i64, ptr %field118, align 8, !dbg !225
  %a.ptr119 = inttoptr i64 %v.i64115 to ptr, !dbg !225
  %a.ptr120 = inttoptr i64 %func to ptr, !dbg !225
  %call121 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr119, ptr %a.ptr120), !dbg !225
  %r.nat122 = ptrtoint ptr %call121 to i64, !dbg !225
  %func123 = alloca i64, align 8, !dbg !225
  store i64 %r.nat122, ptr %func123, align 8, !dbg !225
    #dbg_declare(ptr %func123, !202, !DIExpression(), !226)
  %struct124 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !206
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 0, !dbg !206
  store i64 %r.nat122, ptr %field125, align 8, !dbg !206
  %c126 = load i64, ptr %c, align 8, !dbg !206
  %s.ptr127 = inttoptr i64 %c126 to ptr, !dbg !206
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 1, !dbg !206
  %pos129 = load i64, ptr %field128, align 8, !dbg !206
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 1, !dbg !206
  store i64 %pos129, ptr %field130, align 8, !dbg !206
  %args131 = load i64, ptr %args, align 8, !dbg !206
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 2, !dbg !206
  store i64 %args131, ptr %field132, align 8, !dbg !206
  %c133 = load i64, ptr %c, align 8, !dbg !206
  %s.ptr134 = inttoptr i64 %c133 to ptr, !dbg !206
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 3, !dbg !206
  %typ136 = load i64, ptr %field135, align 8, !dbg !206
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct124, i32 0, i32 3, !dbg !206
  store i64 %typ136, ptr %field137, align 8, !dbg !206
  %struct.i64138 = ptrtoint ptr %struct124 to i64, !dbg !206
  %enum.ptr139 = call ptr @HirExpr.Call(i64 %struct.i64138), !dbg !206
  %enum.i64140 = ptrtoint ptr %enum.ptr139 to i64, !dbg !206
  ret i64 %enum.i64140, !dbg !206
}

declare ptr @HirExpr.Block(i64)

define i64 @HirDesugar.simplify_block(ptr %0, i64 %1) !dbg !227 {
entry:
  %self = alloca ptr, align 8, !dbg !206
  store ptr %0, ptr %self, align 8, !dbg !206
  %blk = alloca i64, align 8, !dbg !206
  store i64 %1, ptr %blk, align 8, !dbg !206
  %blk1 = load i64, ptr %blk, align 8, !dbg !206
  %s.ptr = inttoptr i64 %blk1 to ptr, !dbg !206
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !206
  %stmts = load i64, ptr %field, align 8, !dbg !206
  %call = call i64 @List.len(i64 %stmts), !dbg !206
  %eq = icmp eq i64 %call, 0, !dbg !206
  %eq.i64 = zext i1 %eq to i64, !dbg !206
  %cond = trunc i64 %eq.i64 to i1, !dbg !206
  br i1 %cond, label %then, label %else, !dbg !206

then:                                             ; preds = %entry
  %blk2 = load i64, ptr %blk, align 8, !dbg !206
  %s.ptr3 = inttoptr i64 %blk2 to ptr, !dbg !206
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !206
  %result = load i64, ptr %field4, align 8, !dbg !206
  %match.res = alloca i64, align 8, !dbg !206
  store i64 0, ptr %match.res, align 8, !dbg !206
  %tag = and i64 %result, 255, !dbg !206
  %tag.val = call i64 @Option.Some(), !dbg !206
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !206
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !206

else:                                             ; preds = %entry
  br label %merge, !dbg !230

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !230
  %blk15 = load i64, ptr %blk, align 8, !dbg !230
  %s.ptr16 = inttoptr i64 %blk15 to ptr, !dbg !230
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !230
  %stmts18 = load i64, ptr %field17, align 8, !dbg !230
  %call19 = call i64 @List.len(i64 %stmts18), !dbg !230
  %eq20 = icmp eq i64 %call19, 1, !dbg !230
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !230
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !230
  br i1 %cond22, label %then23, label %else24, !dbg !230

match.end:                                        ; preds = %match.arm12, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !230
  br label %merge, !dbg !230

match.arm:                                        ; preds = %then
  %payload = ashr i64 %result, 8, !dbg !206
  %self5 = load ptr, ptr %self, align 8, !dbg !231
  %v.i64 = ptrtoint ptr %self5 to i64, !dbg !231
  %s.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !231
  %field7 = getelementptr inbounds nuw { i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !231
  %changes_made = load i64, ptr %field7, align 8, !dbg !231
  %add = add i64 %changes_made, 1, !dbg !231
  %self8 = load ptr, ptr %self, align 8, !dbg !231
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !231
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !231
  %field11 = getelementptr inbounds nuw { i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !231
  store i64 %add, ptr %field11, align 8, !dbg !231
  ret i64 %payload, !dbg !230

match.next:                                       ; preds = %then
  %tag.val13 = call i64 @Option.None(), !dbg !230
  %match.cmp14 = icmp eq i64 %tag, %tag.val13, !dbg !230
  br i1 %match.cmp14, label %match.arm12, label %match.end, !dbg !230

match.arm12:                                      ; preds = %match.next
  br label %match.end, !dbg !230

then23:                                           ; preds = %merge
  %blk26 = load i64, ptr %blk, align 8, !dbg !230
  %s.ptr27 = inttoptr i64 %blk26 to ptr, !dbg !230
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !230
  %result29 = load i64, ptr %field28, align 8, !dbg !230
  %match.res30 = alloca i64, align 8, !dbg !230
  store i64 0, ptr %match.res30, align 8, !dbg !230
  %tag31 = and i64 %result29, 255, !dbg !230
  %tag.val34 = call i64 @Option.Some(), !dbg !230
  %match.cmp35 = icmp eq i64 %tag31, %tag.val34, !dbg !230
  br i1 %match.cmp35, label %match.arm33, label %match.next36, !dbg !230

else24:                                           ; preds = %merge
  br label %merge25, !dbg !232

merge25:                                          ; preds = %else24, %match.end32
  %ifval67 = phi i64 [ %match.val66, %match.end32 ], [ 0, %else24 ], !dbg !232
  %blk68 = load i64, ptr %blk, align 8, !dbg !233
  %enum.ptr = call ptr @HirExpr.Block(i64 %blk68), !dbg !233
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !233
  ret i64 %enum.i64, !dbg !233

match.end32:                                      ; preds = %match.end47, %match.next36, %match.arm33
  %match.val66 = load i64, ptr %match.res30, align 8, !dbg !232
  br label %merge25, !dbg !232

match.arm33:                                      ; preds = %then23
  %payload37 = ashr i64 %result29, 8, !dbg !230
  br label %match.end32, !dbg !230

match.next36:                                     ; preds = %then23
  %tag.val39 = call i64 @Option.None(), !dbg !230
  %match.cmp40 = icmp eq i64 %tag31, %tag.val39, !dbg !230
  br i1 %match.cmp40, label %match.arm38, label %match.end32, !dbg !230

match.arm38:                                      ; preds = %match.next36
  %blk41 = load i64, ptr %blk, align 8, !dbg !234
  %s.ptr42 = inttoptr i64 %blk41 to ptr, !dbg !234
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !234
  %stmts44 = load i64, ptr %field43, align 8, !dbg !234
  %idx = call i64 @List.__index(i64 %stmts44, i64 0), !dbg !234
  %only = alloca i64, align 8, !dbg !234
  store i64 %idx, ptr %only, align 8, !dbg !234
    #dbg_declare(ptr %only, !229, !DIExpression(), !235)
  %match.res45 = alloca i64, align 8, !dbg !234
  store i64 0, ptr %match.res45, align 8, !dbg !234
  %is.null = icmp eq i64 %idx, 0, !dbg !234
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !234

tag.gep:                                          ; preds = %match.arm38
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !234
  %tag.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr, i32 0, i32 0, !dbg !234
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !234
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !234
  br label %tag.done, !dbg !234

tag.null:                                         ; preds = %match.arm38
  %tag.mask = and i64 %idx, 255, !dbg !234
  br label %tag.done, !dbg !234

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag46 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !234
  %ctor.ptr = call ptr @HirStmt.Expr(), !dbg !234
  %ctag.ptr = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !234
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !234
  %ctag = zext i8 %ctag.i8 to i64, !dbg !234
  %match.cmp49 = icmp eq i64 %tag46, %ctag, !dbg !234
  br i1 %match.cmp49, label %match.arm48, label %match.next50, !dbg !234

match.end47:                                      ; preds = %match.arm64
  %match.val65 = load i64, ptr %match.res45, align 8, !dbg !232
  store i64 %match.val65, ptr %match.res30, align 8, !dbg !232
  br label %match.end32, !dbg !232

match.arm48:                                      ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !234
  %pay.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !234
  %payload51 = load i64, ptr %pay.ptr, align 8, !dbg !234
  %self52 = load ptr, ptr %self, align 8, !dbg !236
  %v.i6453 = ptrtoint ptr %self52 to i64, !dbg !236
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !236
  %field55 = getelementptr inbounds nuw { i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !236
  %changes_made56 = load i64, ptr %field55, align 8, !dbg !236
  %add57 = add i64 %changes_made56, 1, !dbg !236
  %self58 = load ptr, ptr %self, align 8, !dbg !236
  %v.i6459 = ptrtoint ptr %self58 to i64, !dbg !236
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !236
  %field61 = getelementptr inbounds nuw { i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !236
  store i64 %add57, ptr %field61, align 8, !dbg !236
  %s.ptr62 = inttoptr i64 %payload51 to ptr, !dbg !232
  %field63 = getelementptr inbounds nuw { i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !232
  %expr = load i64, ptr %field63, align 8, !dbg !232
  ret i64 %expr, !dbg !232

match.next50:                                     ; preds = %tag.done
  br label %match.arm64, !dbg !232

match.arm64:                                      ; preds = %match.next50
  br label %match.end47, !dbg !232
}

declare ptr @HirExpr.Match(i64)

define i64 @HirDesugar.desugar_match_expr(ptr %0, ptr %1) !dbg !237 {
entry:
  %self = alloca ptr, align 8, !dbg !233
  store ptr %0, ptr %self, align 8, !dbg !233
  %m = alloca ptr, align 8, !dbg !233
  store ptr %1, ptr %m, align 8, !dbg !233
  %self1 = load ptr, ptr %self, align 8, !dbg !245
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !245
  %m2 = load i64, ptr %m, align 8, !dbg !245
  %xm.ptr = inttoptr i64 %m2 to ptr, !dbg !245
  %fget = call i64 @MatchHirExpr.__field_get_subject(ptr %xm.ptr), !dbg !245
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !245
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !245
  %call = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !245
  %r.nat = ptrtoint ptr %call to i64, !dbg !245
  %subject = alloca i64, align 8, !dbg !245
  store i64 %r.nat, ptr %subject, align 8, !dbg !245
    #dbg_declare(ptr %subject, !239, !DIExpression(), !246)
  %arms = alloca i64, align 8, !dbg !247
  %call4 = call i64 @List.new(), !dbg !247
  store i64 %call4, ptr %arms, align 8, !dbg !247
    #dbg_declare(ptr %arms, !240, !DIExpression(), !248)
  %m5 = load i64, ptr %m, align 8, !dbg !249
  %xm.ptr6 = inttoptr i64 %m5 to ptr, !dbg !249
  %fget7 = call i64 @MatchHirExpr.__field_get_arms(ptr %xm.ptr6), !dbg !249
  %len = call i64 @List.len(i64 %fget7), !dbg !249
  %__iter_i = alloca i64, align 8, !dbg !249
  %arm = alloca i64, align 8, !dbg !249
  store i64 0, ptr %__iter_i, align 8, !dbg !249
  br label %iter.cond, !dbg !249

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !249
  %cmp = icmp slt i64 %i, %len, !dbg !249
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !249

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !249
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !249
  store i64 %elem, ptr %arm, align 8, !dbg !249
  %arm8 = load i64, ptr %arm, align 8, !dbg !250
  %call9 = call i64 @HirMatchArm.__field_get_body(i64 %arm8), !dbg !250
  %arm_body = alloca i64, align 8, !dbg !250
  store i64 %call9, ptr %arm_body, align 8, !dbg !250
    #dbg_declare(ptr %arm_body, !241, !DIExpression(), !251)
  %self10 = load ptr, ptr %self, align 8, !dbg !252
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !252
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !252
  %a.ptr13 = inttoptr i64 %call9 to ptr, !dbg !252
  %call14 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr12, ptr %a.ptr13), !dbg !252
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !252
  %body = alloca i64, align 8, !dbg !252
  store i64 %r.nat15, ptr %body, align 8, !dbg !252
    #dbg_declare(ptr %body, !242, !DIExpression(), !253)
  %arm16 = load i64, ptr %arm, align 8, !dbg !254
  %call17 = call i64 @HirMatchArm.__field_get_pattern(i64 %arm16), !dbg !254
  %arm_pat = alloca i64, align 8, !dbg !254
  store i64 %call17, ptr %arm_pat, align 8, !dbg !254
    #dbg_declare(ptr %arm_pat, !243, !DIExpression(), !255)
  %arm18 = load i64, ptr %arm, align 8, !dbg !256
  %call19 = call i64 @HirMatchArm.__field_get_pos(i64 %arm18), !dbg !256
  %arm_pos = alloca i64, align 8, !dbg !256
  store i64 %call19, ptr %arm_pos, align 8, !dbg !256
    #dbg_declare(ptr %arm_pos, !244, !DIExpression(), !257)
  %arms20 = load i64, ptr %arms, align 8, !dbg !256
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !256
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !256
  store i64 %call17, ptr %field, align 8, !dbg !256
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !256
  store i64 %call19, ptr %field21, align 8, !dbg !256
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !256
  store i64 %r.nat15, ptr %field22, align 8, !dbg !256
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !256
  %call23 = call i64 @List.push(i64 %arms20, i64 %struct.i64), !dbg !256
  br label %iter.inc, !dbg !256

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !256
  %i.next = add i64 %i.inc, 1, !dbg !256
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !256
  br label %iter.cond, !dbg !256

iter.end:                                         ; preds = %iter.cond
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !258
  %m25 = load i64, ptr %m, align 8, !dbg !258
  %s.ptr = inttoptr i64 %m25 to ptr, !dbg !258
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !258
  %pos = load i64, ptr %field26, align 8, !dbg !258
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !258
  store i64 %pos, ptr %field27, align 8, !dbg !258
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !258
  store i64 %r.nat, ptr %field28, align 8, !dbg !258
  %arms29 = load i64, ptr %arms, align 8, !dbg !258
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 2, !dbg !258
  store i64 %arms29, ptr %field30, align 8, !dbg !258
  %m31 = load i64, ptr %m, align 8, !dbg !258
  %s.ptr32 = inttoptr i64 %m31 to ptr, !dbg !258
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !258
  %typ = load i64, ptr %field33, align 8, !dbg !258
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 3, !dbg !258
  store i64 %typ, ptr %field34, align 8, !dbg !258
  %struct.i6435 = ptrtoint ptr %struct24 to i64, !dbg !258
  %enum.ptr = call ptr @HirExpr.Match(i64 %struct.i6435), !dbg !258
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !258
  ret i64 %enum.i64, !dbg !258
}

declare ptr @HirExpr.Closure(i64)

define i64 @HirDesugar.desugar_closure(ptr %0, ptr %1) !dbg !259 {
entry:
  %self = alloca ptr, align 8, !dbg !258
  store ptr %0, ptr %self, align 8, !dbg !258
  %c = alloca ptr, align 8, !dbg !258
  store ptr %1, ptr %c, align 8, !dbg !258
  %self1 = load ptr, ptr %self, align 8, !dbg !262
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !262
  %c2 = load i64, ptr %c, align 8, !dbg !262
  %xm.ptr = inttoptr i64 %c2 to ptr, !dbg !262
  %fget = call i64 @ClosureHirExpr.__field_get_body(ptr %xm.ptr), !dbg !262
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !262
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !262
  %call = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !262
  %r.nat = ptrtoint ptr %call to i64, !dbg !262
  %body = alloca i64, align 8, !dbg !262
  store i64 %r.nat, ptr %body, align 8, !dbg !262
    #dbg_declare(ptr %body, !261, !DIExpression(), !263)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !264
  %c4 = load i64, ptr %c, align 8, !dbg !264
  %s.ptr = inttoptr i64 %c4 to ptr, !dbg !264
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !264
  %pos = load i64, ptr %field, align 8, !dbg !264
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !264
  store i64 %pos, ptr %field5, align 8, !dbg !264
  %c6 = load i64, ptr %c, align 8, !dbg !264
  %s.ptr7 = inttoptr i64 %c6 to ptr, !dbg !264
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !264
  %params = load i64, ptr %field8, align 8, !dbg !264
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !264
  store i64 %params, ptr %field9, align 8, !dbg !264
  %c10 = load i64, ptr %c, align 8, !dbg !264
  %s.ptr11 = inttoptr i64 %c10 to ptr, !dbg !264
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !264
  %ret_type = load i64, ptr %field12, align 8, !dbg !264
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !264
  store i64 %ret_type, ptr %field13, align 8, !dbg !264
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !264
  store i64 %r.nat, ptr %field14, align 8, !dbg !264
  %c15 = load i64, ptr %c, align 8, !dbg !264
  %s.ptr16 = inttoptr i64 %c15 to ptr, !dbg !264
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !264
  %captures = load i64, ptr %field17, align 8, !dbg !264
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !264
  store i64 %captures, ptr %field18, align 8, !dbg !264
  %c19 = load i64, ptr %c, align 8, !dbg !264
  %s.ptr20 = inttoptr i64 %c19 to ptr, !dbg !264
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 5, !dbg !264
  %typ = load i64, ptr %field21, align 8, !dbg !264
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !264
  store i64 %typ, ptr %field22, align 8, !dbg !264
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !264
  %enum.ptr = call ptr @HirExpr.Closure(i64 %struct.i64), !dbg !264
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !264
  ret i64 %enum.i64, !dbg !264
}

declare ptr @HirExpr.Index(i64)

declare ptr @HirExpr.FieldAccess(i64)

declare ptr @HirExpr.StructLit(i64)

define i64 @HirDesugar.desugar_struct_lit(ptr %0, ptr %1) !dbg !265 {
entry:
  %self = alloca ptr, align 8, !dbg !264
  store ptr %0, ptr %self, align 8, !dbg !264
  %s = alloca ptr, align 8, !dbg !264
  store ptr %1, ptr %s, align 8, !dbg !264
  %fields = alloca i64, align 8, !dbg !272
  %call = call i64 @List.new(), !dbg !272
  store i64 %call, ptr %fields, align 8, !dbg !272
    #dbg_declare(ptr %fields, !267, !DIExpression(), !273)
  %s1 = load i64, ptr %s, align 8, !dbg !274
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !274
  %fget = call i64 @StructLitHirExpr.__field_get_fields(ptr %xm.ptr), !dbg !274
  %len = call i64 @List.len(i64 %fget), !dbg !274
  %__iter_i = alloca i64, align 8, !dbg !274
  %fi = alloca i64, align 8, !dbg !274
  store i64 0, ptr %__iter_i, align 8, !dbg !274
  br label %iter.cond, !dbg !274

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !274
  %cmp = icmp slt i64 %i, %len, !dbg !274
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !274

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !274
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !274
  store i64 %elem, ptr %fi, align 8, !dbg !274
  %fi2 = load i64, ptr %fi, align 8, !dbg !275
  %call3 = call i64 @HirFieldInit.__field_get_value(i64 %fi2), !dbg !275
  %fi_val = alloca i64, align 8, !dbg !275
  store i64 %call3, ptr %fi_val, align 8, !dbg !275
    #dbg_declare(ptr %fi_val, !268, !DIExpression(), !276)
  %self4 = load ptr, ptr %self, align 8, !dbg !277
  %v.i64 = ptrtoint ptr %self4 to i64, !dbg !277
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !277
  %a.ptr5 = inttoptr i64 %call3 to ptr, !dbg !277
  %call6 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !277
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !277
  %val = alloca i64, align 8, !dbg !277
  store i64 %r.nat, ptr %val, align 8, !dbg !277
    #dbg_declare(ptr %val, !269, !DIExpression(), !278)
  %fi7 = load i64, ptr %fi, align 8, !dbg !279
  %call8 = call i64 @HirFieldInit.__field_get_name(i64 %fi7), !dbg !279
  %fi_name = alloca i64, align 8, !dbg !279
  store i64 %call8, ptr %fi_name, align 8, !dbg !279
    #dbg_declare(ptr %fi_name, !270, !DIExpression(), !280)
  %fi9 = load i64, ptr %fi, align 8, !dbg !281
  %call10 = call i64 @HirFieldInit.__field_get_pos(i64 %fi9), !dbg !281
  %fi_pos = alloca i64, align 8, !dbg !281
  store i64 %call10, ptr %fi_pos, align 8, !dbg !281
    #dbg_declare(ptr %fi_pos, !271, !DIExpression(), !282)
  %fields11 = load i64, ptr %fields, align 8, !dbg !281
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !281
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !281
  store i64 %call8, ptr %field, align 8, !dbg !281
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !281
  store i64 %call10, ptr %field12, align 8, !dbg !281
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !281
  store i64 %r.nat, ptr %field13, align 8, !dbg !281
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !281
  %call14 = call i64 @List.push(i64 %fields11, i64 %struct.i64), !dbg !281
  br label %iter.inc, !dbg !281

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !281
  %i.next = add i64 %i.inc, 1, !dbg !281
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !281
  br label %iter.cond, !dbg !281

iter.end:                                         ; preds = %iter.cond
  %struct15 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !283
  %s16 = load i64, ptr %s, align 8, !dbg !283
  %s.ptr = inttoptr i64 %s16 to ptr, !dbg !283
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !283
  %name = load i64, ptr %field17, align 8, !dbg !283
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 0, !dbg !283
  store i64 %name, ptr %field18, align 8, !dbg !283
  %s19 = load i64, ptr %s, align 8, !dbg !283
  %s.ptr20 = inttoptr i64 %s19 to ptr, !dbg !283
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !283
  %pos = load i64, ptr %field21, align 8, !dbg !283
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 1, !dbg !283
  store i64 %pos, ptr %field22, align 8, !dbg !283
  %fields23 = load i64, ptr %fields, align 8, !dbg !283
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 2, !dbg !283
  store i64 %fields23, ptr %field24, align 8, !dbg !283
  %s25 = load i64, ptr %s, align 8, !dbg !283
  %s.ptr26 = inttoptr i64 %s25 to ptr, !dbg !283
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !283
  %typ = load i64, ptr %field27, align 8, !dbg !283
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 3, !dbg !283
  store i64 %typ, ptr %field28, align 8, !dbg !283
  %struct.i6429 = ptrtoint ptr %struct15 to i64, !dbg !283
  %enum.ptr = call ptr @HirExpr.StructLit(i64 %struct.i6429), !dbg !283
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !283
  ret i64 %enum.i64, !dbg !283
}

declare ptr @HirExpr.ArrayLit(i64)

define i64 @HirDesugar.desugar_array_lit(ptr %0, ptr %1) !dbg !284 {
entry:
  %self = alloca ptr, align 8, !dbg !283
  store ptr %0, ptr %self, align 8, !dbg !283
  %a = alloca ptr, align 8, !dbg !283
  store ptr %1, ptr %a, align 8, !dbg !283
  %elems = alloca i64, align 8, !dbg !287
  %call = call i64 @List.new(), !dbg !287
  store i64 %call, ptr %elems, align 8, !dbg !287
    #dbg_declare(ptr %elems, !286, !DIExpression(), !288)
  %a1 = load i64, ptr %a, align 8, !dbg !289
  %xm.ptr = inttoptr i64 %a1 to ptr, !dbg !289
  %fget = call i64 @ArrayLitHirExpr.__field_get_elems(ptr %xm.ptr), !dbg !289
  %len = call i64 @List.len(i64 %fget), !dbg !289
  %__iter_i = alloca i64, align 8, !dbg !289
  %el = alloca i64, align 8, !dbg !289
  store i64 0, ptr %__iter_i, align 8, !dbg !289
  br label %iter.cond, !dbg !289

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !289
  %cmp = icmp slt i64 %i, %len, !dbg !289
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !289

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !289
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !289
  store i64 %elem, ptr %el, align 8, !dbg !289
  %elems2 = load i64, ptr %elems, align 8, !dbg !289
  %self3 = load ptr, ptr %self, align 8, !dbg !289
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !289
  %el4 = load i64, ptr %el, align 8, !dbg !289
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !289
  %a.ptr5 = inttoptr i64 %el4 to ptr, !dbg !289
  %call6 = call ptr @HirDesugar.desugar_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !289
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !289
  %call7 = call i64 @List.push(i64 %elems2, i64 %r.nat), !dbg !289
  br label %iter.inc, !dbg !289

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !289
  %i.next = add i64 %i.inc, 1, !dbg !289
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !289
  br label %iter.cond, !dbg !289

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !290
  %a8 = load i64, ptr %a, align 8, !dbg !290
  %s.ptr = inttoptr i64 %a8 to ptr, !dbg !290
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !290
  %pos = load i64, ptr %field, align 8, !dbg !290
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !290
  store i64 %pos, ptr %field9, align 8, !dbg !290
  %elems10 = load i64, ptr %elems, align 8, !dbg !290
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !290
  store i64 %elems10, ptr %field11, align 8, !dbg !290
  %a12 = load i64, ptr %a, align 8, !dbg !290
  %s.ptr13 = inttoptr i64 %a12 to ptr, !dbg !290
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !290
  %typ = load i64, ptr %field14, align 8, !dbg !290
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !290
  store i64 %typ, ptr %field15, align 8, !dbg !290
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !290
  %enum.ptr = call ptr @HirExpr.ArrayLit(i64 %struct.i64), !dbg !290
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !290
  ret i64 %enum.i64, !dbg !290
}

declare ptr @HirExpr.Ident(i64)

declare ptr @HirExpr.IntLit(i64)

declare ptr @HirExpr.FloatLit(i64)

declare ptr @HirExpr.StringLit(i64)

declare ptr @HirExpr.BoolLit(i64)

declare i64 @BinaryHirExpr.__field_get_left(i64)

declare i64 @BinaryHirExpr.__field_get_right(i64)

define internal ptr @try_fold_int_binary(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !291 {
entry:
  %left = alloca ptr, align 8, !dbg !290
  store ptr %0, ptr %left, align 8, !dbg !290
  %op = alloca i64, align 8, !dbg !290
  store i64 %1, ptr %op, align 8, !dbg !290
  %right = alloca ptr, align 8, !dbg !290
  store ptr %2, ptr %right, align 8, !dbg !290
  %pos = alloca i64, align 8, !dbg !290
  store i64 %3, ptr %pos, align 8, !dbg !290
  %left1 = load ptr, ptr %left, align 8, !dbg !290
  %v.i64 = ptrtoint ptr %left1 to i64, !dbg !290
  %match.res = alloca i64, align 8, !dbg !290
  store i64 0, ptr %match.res, align 8, !dbg !290
  %is.null = icmp eq i64 %v.i64, 0, !dbg !290
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !290

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !290
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !290
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !290
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !290
  br label %tag.done, !dbg !290

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !290
  br label %tag.done, !dbg !290

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !290
  %ctor.ptr = call ptr @HirExpr.IntLit(), !dbg !290
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !290
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !290
  %ctag = zext i8 %ctag.i8 to i64, !dbg !290
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !290
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !290

match.end:                                        ; preds = %match.end15
  %match.val36 = load i64, ptr %match.res, align 8, !dbg !292
  %ret.ptr37 = inttoptr i64 %match.val36 to ptr, !dbg !292
  ret ptr %ret.ptr37, !dbg !292

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !290
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !290
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !290
  %right2 = load ptr, ptr %right, align 8, !dbg !290
  %v.i643 = ptrtoint ptr %right2 to i64, !dbg !290
  %match.res4 = alloca i64, align 8, !dbg !290
  store i64 0, ptr %match.res4, align 8, !dbg !290
  %is.null5 = icmp eq i64 %v.i643, 0, !dbg !290
  br i1 %is.null5, label %tag.null7, label %tag.gep6, !dbg !290

match.next:                                       ; preds = %tag.done
  br label %match.arm33, !dbg !293

tag.gep6:                                         ; preds = %match.arm
  %subj.ptr9 = inttoptr i64 %v.i643 to ptr, !dbg !290
  %tag.ptr10 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr9, i32 0, i32 0, !dbg !290
  %tag.i811 = load i8, ptr %tag.ptr10, align 1, !dbg !290
  %tag.ext12 = zext i8 %tag.i811 to i64, !dbg !290
  br label %tag.done8, !dbg !290

tag.null7:                                        ; preds = %match.arm
  %tag.mask13 = and i64 %v.i643, 255, !dbg !290
  br label %tag.done8, !dbg !290

tag.done8:                                        ; preds = %tag.null7, %tag.gep6
  %tag14 = phi i64 [ %tag.ext12, %tag.gep6 ], [ %tag.mask13, %tag.null7 ], !dbg !290
  %ctor.ptr17 = call ptr @HirExpr.IntLit(), !dbg !290
  %ctag.ptr18 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !290
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !290
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !290
  %match.cmp21 = icmp eq i64 %tag14, %ctag20, !dbg !290
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !290

match.end15:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res4, align 8, !dbg !293
  store i64 %match.val, ptr %match.res, align 8, !dbg !293
  br label %match.end, !dbg !293

match.arm16:                                      ; preds = %tag.done8
  %subj.ptr223 = inttoptr i64 %v.i643 to ptr, !dbg !290
  %pay.ptr24 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !290
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !290
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !294
  %fget = call i64 @IntLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !294
  %op26 = load i64, ptr %op, align 8, !dbg !294
  %xm.ptr27 = inttoptr i64 %payload25 to ptr, !dbg !294
  %fget28 = call i64 @IntLitHirExpr.__field_get_value(ptr %xm.ptr27), !dbg !294
  %pos29 = load i64, ptr %pos, align 8, !dbg !294
  %a.ptr = inttoptr i64 %op26 to ptr, !dbg !294
  %a.ptr30 = inttoptr i64 %pos29 to ptr, !dbg !294
  %call = call ptr @fold_int_op(i64 %fget, ptr %a.ptr, i64 %fget28, ptr %a.ptr30), !dbg !294
  %r.nat = ptrtoint ptr %call to i64, !dbg !294
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !294
  ret ptr %ret.ptr, !dbg !294

match.next22:                                     ; preds = %tag.done8
  br label %match.arm31, !dbg !294

match.arm31:                                      ; preds = %match.next22
  %etag = call i64 @Option.None(), !dbg !293
  %ret.ptr32 = inttoptr i64 %etag to ptr, !dbg !293
  ret ptr %ret.ptr32, !dbg !293

match.arm33:                                      ; preds = %match.next
  %etag34 = call i64 @Option.None(), !dbg !292
  %ret.ptr35 = inttoptr i64 %etag34 to ptr, !dbg !292
  ret ptr %ret.ptr35, !dbg !292
}

declare i64 @BinaryHirExpr.__field_get_op(i64)

declare i64 @BinaryHirExpr.__field_get_pos(i64)

define internal ptr @try_fold_bool_binary(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !295 {
entry:
  %left = alloca ptr, align 8, !dbg !296
  store ptr %0, ptr %left, align 8, !dbg !296
  %op = alloca i64, align 8, !dbg !296
  store i64 %1, ptr %op, align 8, !dbg !296
  %right = alloca ptr, align 8, !dbg !296
  store ptr %2, ptr %right, align 8, !dbg !296
  %pos = alloca i64, align 8, !dbg !296
  store i64 %3, ptr %pos, align 8, !dbg !296
  %left1 = load ptr, ptr %left, align 8, !dbg !296
  %v.i64 = ptrtoint ptr %left1 to i64, !dbg !296
  %match.res = alloca i64, align 8, !dbg !296
  store i64 0, ptr %match.res, align 8, !dbg !296
  %is.null = icmp eq i64 %v.i64, 0, !dbg !296
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !296

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !296
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !296
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !296
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !296
  br label %tag.done, !dbg !296

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !296
  br label %tag.done, !dbg !296

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !296
  %ctor.ptr = call ptr @HirExpr.BoolLit(), !dbg !296
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !296
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !296
  %ctag = zext i8 %ctag.i8 to i64, !dbg !296
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !296
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !296

match.end:                                        ; preds = %match.end15
  %match.val37 = load i64, ptr %match.res, align 8, !dbg !298
  %ret.ptr38 = inttoptr i64 %match.val37 to ptr, !dbg !298
  ret ptr %ret.ptr38, !dbg !298

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !296
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !296
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !296
  %right2 = load ptr, ptr %right, align 8, !dbg !296
  %v.i643 = ptrtoint ptr %right2 to i64, !dbg !296
  %match.res4 = alloca i64, align 8, !dbg !296
  store i64 0, ptr %match.res4, align 8, !dbg !296
  %is.null5 = icmp eq i64 %v.i643, 0, !dbg !296
  br i1 %is.null5, label %tag.null7, label %tag.gep6, !dbg !296

match.next:                                       ; preds = %tag.done
  br label %match.arm34, !dbg !299

tag.gep6:                                         ; preds = %match.arm
  %subj.ptr9 = inttoptr i64 %v.i643 to ptr, !dbg !296
  %tag.ptr10 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr9, i32 0, i32 0, !dbg !296
  %tag.i811 = load i8, ptr %tag.ptr10, align 1, !dbg !296
  %tag.ext12 = zext i8 %tag.i811 to i64, !dbg !296
  br label %tag.done8, !dbg !296

tag.null7:                                        ; preds = %match.arm
  %tag.mask13 = and i64 %v.i643, 255, !dbg !296
  br label %tag.done8, !dbg !296

tag.done8:                                        ; preds = %tag.null7, %tag.gep6
  %tag14 = phi i64 [ %tag.ext12, %tag.gep6 ], [ %tag.mask13, %tag.null7 ], !dbg !296
  %ctor.ptr17 = call ptr @HirExpr.BoolLit(), !dbg !296
  %ctag.ptr18 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !296
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !296
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !296
  %match.cmp21 = icmp eq i64 %tag14, %ctag20, !dbg !296
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !296

match.end15:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res4, align 8, !dbg !299
  store i64 %match.val, ptr %match.res, align 8, !dbg !299
  br label %match.end, !dbg !299

match.arm16:                                      ; preds = %tag.done8
  %subj.ptr223 = inttoptr i64 %v.i643 to ptr, !dbg !296
  %pay.ptr24 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !296
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !296
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !300
  %fget = call i64 @BoolLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !300
  %op26 = load i64, ptr %op, align 8, !dbg !300
  %xm.ptr27 = inttoptr i64 %payload25 to ptr, !dbg !300
  %fget28 = call i64 @BoolLitHirExpr.__field_get_value(ptr %xm.ptr27), !dbg !300
  %pos29 = load i64, ptr %pos, align 8, !dbg !300
  %a.i1 = trunc i64 %fget to i1, !dbg !300
  %a.ptr = inttoptr i64 %op26 to ptr, !dbg !300
  %a.i130 = trunc i64 %fget28 to i1, !dbg !300
  %a.ptr31 = inttoptr i64 %pos29 to ptr, !dbg !300
  %call = call ptr @fold_bool_op(i1 %a.i1, ptr %a.ptr, i1 %a.i130, ptr %a.ptr31), !dbg !300
  %r.nat = ptrtoint ptr %call to i64, !dbg !300
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !300
  ret ptr %ret.ptr, !dbg !300

match.next22:                                     ; preds = %tag.done8
  br label %match.arm32, !dbg !300

match.arm32:                                      ; preds = %match.next22
  %etag = call i64 @Option.None(), !dbg !299
  %ret.ptr33 = inttoptr i64 %etag to ptr, !dbg !299
  ret ptr %ret.ptr33, !dbg !299

match.arm34:                                      ; preds = %match.next
  %etag35 = call i64 @Option.None(), !dbg !298
  %ret.ptr36 = inttoptr i64 %etag35 to ptr, !dbg !298
  ret ptr %ret.ptr36, !dbg !298
}

define internal ptr @try_fold_string_binary(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !301 {
entry:
  %left = alloca ptr, align 8, !dbg !302
  store ptr %0, ptr %left, align 8, !dbg !302
  %op = alloca i64, align 8, !dbg !302
  store i64 %1, ptr %op, align 8, !dbg !302
  %right = alloca ptr, align 8, !dbg !302
  store ptr %2, ptr %right, align 8, !dbg !302
  %pos = alloca i64, align 8, !dbg !302
  store i64 %3, ptr %pos, align 8, !dbg !302
  %left1 = load ptr, ptr %left, align 8, !dbg !302
  %v.i64 = ptrtoint ptr %left1 to i64, !dbg !302
  %match.res = alloca i64, align 8, !dbg !302
  store i64 0, ptr %match.res, align 8, !dbg !302
  %is.null = icmp eq i64 %v.i64, 0, !dbg !302
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !302

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !302
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !302
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !302
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !302
  br label %tag.done, !dbg !302

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !302
  br label %tag.done, !dbg !302

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !302
  %ctor.ptr = call ptr @HirExpr.StringLit(), !dbg !302
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !302
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !302
  %ctag = zext i8 %ctag.i8 to i64, !dbg !302
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !302
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !302

match.end:                                        ; preds = %match.end15
  %match.val38 = load i64, ptr %match.res, align 8, !dbg !304
  %ret.ptr39 = inttoptr i64 %match.val38 to ptr, !dbg !304
  ret ptr %ret.ptr39, !dbg !304

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !302
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !302
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !302
  %right2 = load ptr, ptr %right, align 8, !dbg !302
  %v.i643 = ptrtoint ptr %right2 to i64, !dbg !302
  %match.res4 = alloca i64, align 8, !dbg !302
  store i64 0, ptr %match.res4, align 8, !dbg !302
  %is.null5 = icmp eq i64 %v.i643, 0, !dbg !302
  br i1 %is.null5, label %tag.null7, label %tag.gep6, !dbg !302

match.next:                                       ; preds = %tag.done
  br label %match.arm35, !dbg !305

tag.gep6:                                         ; preds = %match.arm
  %subj.ptr9 = inttoptr i64 %v.i643 to ptr, !dbg !302
  %tag.ptr10 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr9, i32 0, i32 0, !dbg !302
  %tag.i811 = load i8, ptr %tag.ptr10, align 1, !dbg !302
  %tag.ext12 = zext i8 %tag.i811 to i64, !dbg !302
  br label %tag.done8, !dbg !302

tag.null7:                                        ; preds = %match.arm
  %tag.mask13 = and i64 %v.i643, 255, !dbg !302
  br label %tag.done8, !dbg !302

tag.done8:                                        ; preds = %tag.null7, %tag.gep6
  %tag14 = phi i64 [ %tag.ext12, %tag.gep6 ], [ %tag.mask13, %tag.null7 ], !dbg !302
  %ctor.ptr17 = call ptr @HirExpr.StringLit(), !dbg !302
  %ctag.ptr18 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !302
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !302
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !302
  %match.cmp21 = icmp eq i64 %tag14, %ctag20, !dbg !302
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !302

match.end15:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res4, align 8, !dbg !305
  store i64 %match.val, ptr %match.res, align 8, !dbg !305
  br label %match.end, !dbg !305

match.arm16:                                      ; preds = %tag.done8
  %subj.ptr223 = inttoptr i64 %v.i643 to ptr, !dbg !302
  %pay.ptr24 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !302
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !302
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !306
  %fget = call i64 @StringLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !306
  %op26 = load i64, ptr %op, align 8, !dbg !306
  %xm.ptr27 = inttoptr i64 %payload25 to ptr, !dbg !306
  %fget28 = call i64 @StringLitHirExpr.__field_get_value(ptr %xm.ptr27), !dbg !306
  %pos29 = load i64, ptr %pos, align 8, !dbg !306
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !306
  %a.ptr30 = inttoptr i64 %op26 to ptr, !dbg !306
  %a.ptr31 = inttoptr i64 %fget28 to ptr, !dbg !306
  %a.ptr32 = inttoptr i64 %pos29 to ptr, !dbg !306
  %call = call ptr @fold_string_op(ptr %a.ptr, ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32), !dbg !306
  %r.nat = ptrtoint ptr %call to i64, !dbg !306
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !306
  ret ptr %ret.ptr, !dbg !306

match.next22:                                     ; preds = %tag.done8
  br label %match.arm33, !dbg !306

match.arm33:                                      ; preds = %match.next22
  %etag = call i64 @Option.None(), !dbg !305
  %ret.ptr34 = inttoptr i64 %etag to ptr, !dbg !305
  ret ptr %ret.ptr34, !dbg !305

match.arm35:                                      ; preds = %match.next
  %etag36 = call i64 @Option.None(), !dbg !304
  %ret.ptr37 = inttoptr i64 %etag36 to ptr, !dbg !304
  ret ptr %ret.ptr37, !dbg !304
}

declare i64 @UnaryHirExpr.__field_get_operand(i64)

define internal ptr @try_fold_unary(i64 %0, ptr %1, i64 %2) !dbg !307 {
entry:
  %op = alloca i64, align 8, !dbg !308
  store i64 %0, ptr %op, align 8, !dbg !308
  %operand = alloca ptr, align 8, !dbg !308
  store ptr %1, ptr %operand, align 8, !dbg !308
  %pos = alloca i64, align 8, !dbg !308
  store i64 %2, ptr %pos, align 8, !dbg !308
  %op1 = load i64, ptr %op, align 8, !dbg !308
  %match.res = alloca i64, align 8, !dbg !308
  store i64 0, ptr %match.res, align 8, !dbg !308
  %tag = and i64 %op1, 255, !dbg !308
  %tag.val = call i64 @TokenKind.KwNot(), !dbg !308
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !308
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !308

match.end:                                        ; preds = %match.end30, %match.end5
  %match.val56 = load i64, ptr %match.res, align 8, !dbg !310
  %ret.ptr57 = inttoptr i64 %match.val56 to ptr, !dbg !310
  ret ptr %ret.ptr57, !dbg !310

match.arm:                                        ; preds = %entry
  %operand2 = load ptr, ptr %operand, align 8, !dbg !308
  %v.i64 = ptrtoint ptr %operand2 to i64, !dbg !308
  %match.res3 = alloca i64, align 8, !dbg !308
  store i64 0, ptr %match.res3, align 8, !dbg !308
  %is.null = icmp eq i64 %v.i64, 0, !dbg !308
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !308

match.next:                                       ; preds = %entry
  %tag.val14 = call i64 @TokenKind.Minus(), !dbg !311
  %match.cmp15 = icmp eq i64 %tag, %tag.val14, !dbg !311
  br i1 %match.cmp15, label %match.arm13, label %match.next16, !dbg !311

tag.gep:                                          ; preds = %match.arm
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !308
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !308
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !308
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !308
  br label %tag.done, !dbg !308

tag.null:                                         ; preds = %match.arm
  %tag.mask = and i64 %v.i64, 255, !dbg !308
  br label %tag.done, !dbg !308

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag4 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !308
  %ctor.ptr = call ptr @HirExpr.BoolLit(), !dbg !308
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !308
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !308
  %ctag = zext i8 %ctag.i8 to i64, !dbg !308
  %match.cmp7 = icmp eq i64 %tag4, %ctag, !dbg !308
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !308

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !311
  store i64 %match.val, ptr %match.res, align 8, !dbg !311
  br label %match.end, !dbg !311

match.arm6:                                       ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !308
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !308
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !308
  %tag9 = call i64 @Option.Some(), !dbg !312
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !312
  %fget = call i64 @BoolLitHirExpr.__field_get_value(ptr %xm.ptr), !dbg !312
  %not.cmp = icmp eq i64 %fget, 0, !dbg !312
  %not = zext i1 %not.cmp to i64, !dbg !312
  %pos10 = load i64, ptr %pos, align 8, !dbg !312
  %call = call i64 @hir_bool_lit(i64 %not, i64 %pos10), !dbg !312
  %shl = shl i64 %call, 8, !dbg !312
  %enum = or i64 %shl, %tag9, !dbg !312
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !312
  ret ptr %ret.ptr, !dbg !312

match.next8:                                      ; preds = %tag.done
  br label %match.arm11, !dbg !312

match.arm11:                                      ; preds = %match.next8
  %etag = call i64 @Option.None(), !dbg !311
  %ret.ptr12 = inttoptr i64 %etag to ptr, !dbg !311
  ret ptr %ret.ptr12, !dbg !311

match.arm13:                                      ; preds = %match.next
  %operand17 = load ptr, ptr %operand, align 8, !dbg !311
  %v.i6418 = ptrtoint ptr %operand17 to i64, !dbg !311
  %match.res19 = alloca i64, align 8, !dbg !311
  store i64 0, ptr %match.res19, align 8, !dbg !311
  %is.null20 = icmp eq i64 %v.i6418, 0, !dbg !311
  br i1 %is.null20, label %tag.null22, label %tag.gep21, !dbg !311

match.next16:                                     ; preds = %match.next
  br label %match.arm53, !dbg !313

tag.gep21:                                        ; preds = %match.arm13
  %subj.ptr24 = inttoptr i64 %v.i6418 to ptr, !dbg !311
  %tag.ptr25 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr24, i32 0, i32 0, !dbg !311
  %tag.i826 = load i8, ptr %tag.ptr25, align 1, !dbg !311
  %tag.ext27 = zext i8 %tag.i826 to i64, !dbg !311
  br label %tag.done23, !dbg !311

tag.null22:                                       ; preds = %match.arm13
  %tag.mask28 = and i64 %v.i6418, 255, !dbg !311
  br label %tag.done23, !dbg !311

tag.done23:                                       ; preds = %tag.null22, %tag.gep21
  %tag29 = phi i64 [ %tag.ext27, %tag.gep21 ], [ %tag.mask28, %tag.null22 ], !dbg !311
  %ctor.ptr32 = call ptr @HirExpr.IntLit(), !dbg !311
  %ctag.ptr33 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr32, i32 0, i32 0, !dbg !311
  %ctag.i834 = load i8, ptr %ctag.ptr33, align 1, !dbg !311
  %ctag35 = zext i8 %ctag.i834 to i64, !dbg !311
  %match.cmp36 = icmp eq i64 %tag29, %ctag35, !dbg !311
  br i1 %match.cmp36, label %match.arm31, label %match.next37, !dbg !311

match.end30:                                      ; No predecessors!
  %match.val52 = load i64, ptr %match.res19, align 8, !dbg !313
  store i64 %match.val52, ptr %match.res, align 8, !dbg !313
  br label %match.end, !dbg !313

match.arm31:                                      ; preds = %tag.done23
  %subj.ptr238 = inttoptr i64 %v.i6418 to ptr, !dbg !311
  %pay.ptr39 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr238, i32 0, i32 1, !dbg !311
  %payload40 = load i64, ptr %pay.ptr39, align 8, !dbg !311
  %tag41 = call i64 @Option.Some(), !dbg !314
  %xm.ptr42 = inttoptr i64 %payload40 to ptr, !dbg !314
  %fget43 = call i64 @IntLitHirExpr.__field_get_value(ptr %xm.ptr42), !dbg !314
  %sub = sub i64 0, %fget43, !dbg !314
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !314
  %pos44 = load i64, ptr %pos, align 8, !dbg !314
  %call45 = call i64 @hir_int_lit(i64 %sub, i64 %TYPE_I64, i64 %pos44), !dbg !314
  %shl46 = shl i64 %call45, 8, !dbg !314
  %enum47 = or i64 %shl46, %tag41, !dbg !314
  %ret.ptr48 = inttoptr i64 %enum47 to ptr, !dbg !314
  ret ptr %ret.ptr48, !dbg !314

match.next37:                                     ; preds = %tag.done23
  br label %match.arm49, !dbg !314

match.arm49:                                      ; preds = %match.next37
  %etag50 = call i64 @Option.None(), !dbg !313
  %ret.ptr51 = inttoptr i64 %etag50 to ptr, !dbg !313
  ret ptr %ret.ptr51, !dbg !313

match.arm53:                                      ; preds = %match.next16
  %etag54 = call i64 @Option.None(), !dbg !310
  %ret.ptr55 = inttoptr i64 %etag54 to ptr, !dbg !310
  ret ptr %ret.ptr55, !dbg !310
}

declare i64 @UnaryHirExpr.__field_get_op(i64)

declare i64 @UnaryHirExpr.__field_get_pos(i64)

declare i64 @IfHirExpr.__field_get_cond(i64)

declare i64 @IfHirExpr.__field_get_then_block(i64)

declare i64 @IfHirExpr.__field_get_else_branch(i64)

declare i64 @BoolLitHirExpr.__field_get_value(i64)

declare i64 @hir_block_empty(i64)

declare i64 @IfHirExpr.__field_get_pos(i64)

define internal i1 @is_return_stmt(ptr %0) !dbg !315 {
entry:
  %s = alloca ptr, align 8, !dbg !316
  store ptr %0, ptr %s, align 8, !dbg !316
  %s1 = load ptr, ptr %s, align 8, !dbg !316
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !316
  %match.res = alloca i64, align 8, !dbg !316
  store i64 0, ptr %match.res, align 8, !dbg !316
  %is.null = icmp eq i64 %v.i64, 0, !dbg !316
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !316

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !316
  %tag.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr, i32 0, i32 0, !dbg !316
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !316
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !316
  br label %tag.done, !dbg !316

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !316
  br label %tag.done, !dbg !316

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !316
  %ctor.ptr = call ptr @HirStmt.Return(), !dbg !316
  %ctag.ptr = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !316
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !316
  %ctag = zext i8 %ctag.i8 to i64, !dbg !316
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !316
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !316

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !318
  %r.i1 = trunc i64 %match.val to i1, !dbg !318
  ret i1 %r.i1, !dbg !318

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !316
  %pay.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !316
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !316
  ret i1 true, !dbg !319

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !319

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !318
}

declare i64 @CallHirExpr.__field_get_args(i64)

declare i64 @CallHirExpr.__field_get_func(i64)

declare i64 @hir_expr_type(i64)

define internal ptr @extract_type_name(ptr %0) !dbg !320 {
entry:
  %t = alloca ptr, align 8, !dbg !310
  store ptr %0, ptr %t, align 8, !dbg !310
  %t1 = load ptr, ptr %t, align 8, !dbg !310
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !310
  %match.res = alloca i64, align 8, !dbg !310
  store i64 0, ptr %match.res, align 8, !dbg !310
  %is.null = icmp eq i64 %v.i64, 0, !dbg !310
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !310

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !310
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !310
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !310
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !310
  br label %tag.done, !dbg !310

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !310
  br label %tag.done, !dbg !310

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !310
  %ctor.ptr = call ptr @Type.Prim(), !dbg !310
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !310
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !310
  %ctag = zext i8 %ctag.i8 to i64, !dbg !310
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !310
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !310

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !321
  %ret.ptr56 = inttoptr i64 %match.val to ptr, !dbg !321
  ret ptr %ret.ptr56, !dbg !321

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !310
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !310
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !310
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !322
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !322
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !322
  ret ptr %ret.ptr, !dbg !322

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Struct(), !dbg !322
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !322
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !322
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !322
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !322
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !322

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !322
  %pay.ptr10 = getelementptr inbounds nuw %Type, ptr %subj.ptr29, i32 0, i32 1, !dbg !322
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !322
  %a.ptr = inttoptr i64 %payload11 to ptr, !dbg !323
  %call = call ptr @extract_struct_name(ptr %a.ptr), !dbg !323
  %r.nat = ptrtoint ptr %call to i64, !dbg !323
  %ret.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !323
  ret ptr %ret.ptr12, !dbg !323

match.next8:                                      ; preds = %match.next
  %ctor.ptr14 = call ptr @Type.Enum(), !dbg !323
  %ctag.ptr15 = getelementptr inbounds nuw %Type, ptr %ctor.ptr14, i32 0, i32 0, !dbg !323
  %ctag.i816 = load i8, ptr %ctag.ptr15, align 1, !dbg !323
  %ctag17 = zext i8 %ctag.i816 to i64, !dbg !323
  %match.cmp18 = icmp eq i64 %tag, %ctag17, !dbg !323
  br i1 %match.cmp18, label %match.arm13, label %match.next19, !dbg !323

match.arm13:                                      ; preds = %match.next8
  %subj.ptr220 = inttoptr i64 %v.i64 to ptr, !dbg !323
  %pay.ptr21 = getelementptr inbounds nuw %Type, ptr %subj.ptr220, i32 0, i32 1, !dbg !323
  %payload22 = load i64, ptr %pay.ptr21, align 8, !dbg !323
  %a.ptr23 = inttoptr i64 %payload22 to ptr, !dbg !324
  %call24 = call ptr @extract_enum_name(ptr %a.ptr23), !dbg !324
  %r.nat25 = ptrtoint ptr %call24 to i64, !dbg !324
  %ret.ptr26 = inttoptr i64 %r.nat25 to ptr, !dbg !324
  ret ptr %ret.ptr26, !dbg !324

match.next19:                                     ; preds = %match.next8
  %ctor.ptr28 = call ptr @Type.Ref(), !dbg !324
  %ctag.ptr29 = getelementptr inbounds nuw %Type, ptr %ctor.ptr28, i32 0, i32 0, !dbg !324
  %ctag.i830 = load i8, ptr %ctag.ptr29, align 1, !dbg !324
  %ctag31 = zext i8 %ctag.i830 to i64, !dbg !324
  %match.cmp32 = icmp eq i64 %tag, %ctag31, !dbg !324
  br i1 %match.cmp32, label %match.arm27, label %match.next33, !dbg !324

match.arm27:                                      ; preds = %match.next19
  %subj.ptr234 = inttoptr i64 %v.i64 to ptr, !dbg !324
  %pay.ptr35 = getelementptr inbounds nuw %Type, ptr %subj.ptr234, i32 0, i32 1, !dbg !324
  %payload36 = load i64, ptr %pay.ptr35, align 8, !dbg !324
  %a.ptr37 = inttoptr i64 %payload36 to ptr, !dbg !325
  %call38 = call ptr @extract_ref_inner_name(ptr %a.ptr37), !dbg !325
  %r.nat39 = ptrtoint ptr %call38 to i64, !dbg !325
  %ret.ptr40 = inttoptr i64 %r.nat39 to ptr, !dbg !325
  ret ptr %ret.ptr40, !dbg !325

match.next33:                                     ; preds = %match.next19
  %ctor.ptr42 = call ptr @Type.GenericInst(), !dbg !325
  %ctag.ptr43 = getelementptr inbounds nuw %Type, ptr %ctor.ptr42, i32 0, i32 0, !dbg !325
  %ctag.i844 = load i8, ptr %ctag.ptr43, align 1, !dbg !325
  %ctag45 = zext i8 %ctag.i844 to i64, !dbg !325
  %match.cmp46 = icmp eq i64 %tag, %ctag45, !dbg !325
  br i1 %match.cmp46, label %match.arm41, label %match.next47, !dbg !325

match.arm41:                                      ; preds = %match.next33
  %subj.ptr248 = inttoptr i64 %v.i64 to ptr, !dbg !325
  %pay.ptr49 = getelementptr inbounds nuw %Type, ptr %subj.ptr248, i32 0, i32 1, !dbg !325
  %payload50 = load i64, ptr %pay.ptr49, align 8, !dbg !325
  %a.ptr51 = inttoptr i64 %payload50 to ptr, !dbg !326
  %call52 = call ptr @extract_generic_inst_name(ptr %a.ptr51), !dbg !326
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !326
  %ret.ptr54 = inttoptr i64 %r.nat53 to ptr, !dbg !326
  ret ptr %ret.ptr54, !dbg !326

match.next47:                                     ; preds = %match.next33
  br label %match.arm55, !dbg !326

match.arm55:                                      ; preds = %match.next47
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !321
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

define internal ptr @fold_int_op(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !297 {
entry:
  %l = alloca i64, align 8, !dbg !292
  store i64 %0, ptr %l, align 8, !dbg !292
  %op = alloca i64, align 8, !dbg !292
  store i64 %1, ptr %op, align 8, !dbg !292
  %r = alloca i64, align 8, !dbg !292
  store i64 %2, ptr %r, align 8, !dbg !292
  %pos = alloca i64, align 8, !dbg !292
  store i64 %3, ptr %pos, align 8, !dbg !292
  %op1 = load i64, ptr %op, align 8, !dbg !292
  %match.res = alloca i64, align 8, !dbg !292
  store i64 0, ptr %match.res, align 8, !dbg !292
  %tag = and i64 %op1, 255, !dbg !292
  %tag.val = call i64 @TokenKind.Plus(), !dbg !292
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !292
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !292

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !296
  %ret.ptr72 = inttoptr i64 %match.val to ptr, !dbg !296
  ret ptr %ret.ptr72, !dbg !296

match.arm:                                        ; preds = %entry
  %tag2 = call i64 @Option.Some(), !dbg !327
  %l3 = load i64, ptr %l, align 8, !dbg !327
  %r4 = load i64, ptr %r, align 8, !dbg !327
  %add = add i64 %l3, %r4, !dbg !327
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !327
  %pos5 = load i64, ptr %pos, align 8, !dbg !327
  %call = call i64 @hir_int_lit(i64 %add, i64 %TYPE_I64, i64 %pos5), !dbg !327
  %shl = shl i64 %call, 8, !dbg !327
  %enum = or i64 %shl, %tag2, !dbg !327
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !327
  ret ptr %ret.ptr, !dbg !327

match.next:                                       ; preds = %entry
  %tag.val7 = call i64 @TokenKind.Minus(), !dbg !327
  %match.cmp8 = icmp eq i64 %tag, %tag.val7, !dbg !327
  br i1 %match.cmp8, label %match.arm6, label %match.next9, !dbg !327

match.arm6:                                       ; preds = %match.next
  %tag10 = call i64 @Option.Some(), !dbg !328
  %l11 = load i64, ptr %l, align 8, !dbg !328
  %r12 = load i64, ptr %r, align 8, !dbg !328
  %sub = sub i64 %l11, %r12, !dbg !328
  %TYPE_I6413 = load i64, ptr @TYPE_I64, align 8, !dbg !328
  %pos14 = load i64, ptr %pos, align 8, !dbg !328
  %call15 = call i64 @hir_int_lit(i64 %sub, i64 %TYPE_I6413, i64 %pos14), !dbg !328
  %shl16 = shl i64 %call15, 8, !dbg !328
  %enum17 = or i64 %shl16, %tag10, !dbg !328
  %ret.ptr18 = inttoptr i64 %enum17 to ptr, !dbg !328
  ret ptr %ret.ptr18, !dbg !328

match.next9:                                      ; preds = %match.next
  %tag.val20 = call i64 @TokenKind.Star(), !dbg !328
  %match.cmp21 = icmp eq i64 %tag, %tag.val20, !dbg !328
  br i1 %match.cmp21, label %match.arm19, label %match.next22, !dbg !328

match.arm19:                                      ; preds = %match.next9
  %tag23 = call i64 @Option.Some(), !dbg !329
  %l24 = load i64, ptr %l, align 8, !dbg !329
  %r25 = load i64, ptr %r, align 8, !dbg !329
  %mul = mul i64 %l24, %r25, !dbg !329
  %TYPE_I6426 = load i64, ptr @TYPE_I64, align 8, !dbg !329
  %pos27 = load i64, ptr %pos, align 8, !dbg !329
  %call28 = call i64 @hir_int_lit(i64 %mul, i64 %TYPE_I6426, i64 %pos27), !dbg !329
  %shl29 = shl i64 %call28, 8, !dbg !329
  %enum30 = or i64 %shl29, %tag23, !dbg !329
  %ret.ptr31 = inttoptr i64 %enum30 to ptr, !dbg !329
  ret ptr %ret.ptr31, !dbg !329

match.next22:                                     ; preds = %match.next9
  %tag.val33 = call i64 @TokenKind.Slash(), !dbg !329
  %match.cmp34 = icmp eq i64 %tag, %tag.val33, !dbg !329
  br i1 %match.cmp34, label %match.arm32, label %match.next35, !dbg !329

match.arm32:                                      ; preds = %match.next22
  %r36 = load i64, ptr %r, align 8, !dbg !329
  %ne = icmp ne i64 %r36, 0, !dbg !329
  %ne.i64 = zext i1 %ne to i64, !dbg !329
  %cond = trunc i64 %ne.i64 to i1, !dbg !329
  br i1 %cond, label %then, label %else, !dbg !329

match.next35:                                     ; preds = %match.next22
  %tag.val48 = call i64 @TokenKind.Percent(), !dbg !330
  %match.cmp49 = icmp eq i64 %tag, %tag.val48, !dbg !330
  br i1 %match.cmp49, label %match.arm47, label %match.next50, !dbg !330

then:                                             ; preds = %match.arm32
  %tag37 = call i64 @Option.Some(), !dbg !331
  %l38 = load i64, ptr %l, align 8, !dbg !331
  %r39 = load i64, ptr %r, align 8, !dbg !331
  %div = sdiv i64 %l38, %r39, !dbg !331
  %TYPE_I6440 = load i64, ptr @TYPE_I64, align 8, !dbg !331
  %pos41 = load i64, ptr %pos, align 8, !dbg !331
  %call42 = call i64 @hir_int_lit(i64 %div, i64 %TYPE_I6440, i64 %pos41), !dbg !331
  %shl43 = shl i64 %call42, 8, !dbg !331
  %enum44 = or i64 %shl43, %tag37, !dbg !331
  %ret.ptr45 = inttoptr i64 %enum44 to ptr, !dbg !331
  ret ptr %ret.ptr45, !dbg !331

else:                                             ; preds = %match.arm32
  br label %merge, !dbg !331

merge:                                            ; preds = %else
  %etag = call i64 @Option.None(), !dbg !330
  %ret.ptr46 = inttoptr i64 %etag to ptr, !dbg !330
  ret ptr %ret.ptr46, !dbg !330

match.arm47:                                      ; preds = %match.next35
  %r51 = load i64, ptr %r, align 8, !dbg !330
  %ne52 = icmp ne i64 %r51, 0, !dbg !330
  %ne.i6453 = zext i1 %ne52 to i64, !dbg !330
  %cond54 = trunc i64 %ne.i6453 to i1, !dbg !330
  br i1 %cond54, label %then55, label %else56, !dbg !330

match.next50:                                     ; preds = %match.next35
  br label %match.arm69, !dbg !332

then55:                                           ; preds = %match.arm47
  %tag58 = call i64 @Option.Some(), !dbg !333
  %l59 = load i64, ptr %l, align 8, !dbg !333
  %r60 = load i64, ptr %r, align 8, !dbg !333
  %rem = srem i64 %l59, %r60, !dbg !333
  %TYPE_I6461 = load i64, ptr @TYPE_I64, align 8, !dbg !333
  %pos62 = load i64, ptr %pos, align 8, !dbg !333
  %call63 = call i64 @hir_int_lit(i64 %rem, i64 %TYPE_I6461, i64 %pos62), !dbg !333
  %shl64 = shl i64 %call63, 8, !dbg !333
  %enum65 = or i64 %shl64, %tag58, !dbg !333
  %ret.ptr66 = inttoptr i64 %enum65 to ptr, !dbg !333
  ret ptr %ret.ptr66, !dbg !333

else56:                                           ; preds = %match.arm47
  br label %merge57, !dbg !333

merge57:                                          ; preds = %else56
  %etag67 = call i64 @Option.None(), !dbg !332
  %ret.ptr68 = inttoptr i64 %etag67 to ptr, !dbg !332
  ret ptr %ret.ptr68, !dbg !332

match.arm69:                                      ; preds = %match.next50
  %etag70 = call i64 @Option.None(), !dbg !296
  %ret.ptr71 = inttoptr i64 %etag70 to ptr, !dbg !296
  ret ptr %ret.ptr71, !dbg !296
}

declare i64 @IntLitHirExpr.__field_get_value(i64)

declare i64 @TokenKind.Plus()

declare i64 @hir_int_lit(i64, i64, i64)

declare i64 @TokenKind.Minus()

declare i64 @TokenKind.Star()

declare i64 @TokenKind.Slash()

declare i64 @TokenKind.Percent()

define internal ptr @fold_bool_op(i1 %0, i64 %1, i1 %2, i64 %3) !dbg !303 {
entry:
  %l = alloca i64, align 8, !dbg !298
  %p.nat = zext i1 %0 to i64, !dbg !298
  store i64 %p.nat, ptr %l, align 8, !dbg !298
  %op = alloca i64, align 8, !dbg !298
  store i64 %1, ptr %op, align 8, !dbg !298
  %r = alloca i64, align 8, !dbg !298
  %p.nat1 = zext i1 %2 to i64, !dbg !298
  store i64 %p.nat1, ptr %r, align 8, !dbg !298
  %pos = alloca i64, align 8, !dbg !298
  store i64 %3, ptr %pos, align 8, !dbg !298
  %op2 = load i64, ptr %op, align 8, !dbg !298
  %match.res = alloca i64, align 8, !dbg !298
  store i64 0, ptr %match.res, align 8, !dbg !298
  %tag = and i64 %op2, 255, !dbg !298
  %tag.val = call i64 @TokenKind.KwAnd(), !dbg !298
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !298
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !298

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !302
  %ret.ptr21 = inttoptr i64 %match.val to ptr, !dbg !302
  ret ptr %ret.ptr21, !dbg !302

match.arm:                                        ; preds = %entry
  %tag3 = call i64 @Option.Some(), !dbg !334
  %l4 = load i64, ptr %l, align 8, !dbg !334
  %and.l = trunc i64 %l4 to i1, !dbg !334
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !334

match.next:                                       ; preds = %entry
  %tag.val8 = call i64 @TokenKind.KwOr(), !dbg !334
  %match.cmp9 = icmp eq i64 %tag, %tag.val8, !dbg !334
  br i1 %match.cmp9, label %match.arm7, label %match.next10, !dbg !334

and.rhs:                                          ; preds = %match.arm
  %r5 = load i64, ptr %r, align 8, !dbg !334
  %and.r = trunc i64 %r5 to i1, !dbg !334
  br label %and.merge, !dbg !334

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %r5, %and.rhs ], !dbg !334
  %pos6 = load i64, ptr %pos, align 8, !dbg !334
  %call = call i64 @hir_bool_lit(i64 %and, i64 %pos6), !dbg !334
  %shl = shl i64 %call, 8, !dbg !334
  %enum = or i64 %shl, %tag3, !dbg !334
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !334
  ret ptr %ret.ptr, !dbg !334

match.arm7:                                       ; preds = %match.next
  %tag11 = call i64 @Option.Some(), !dbg !335
  %l12 = load i64, ptr %l, align 8, !dbg !335
  %or.l = trunc i64 %l12 to i1, !dbg !335
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !335

match.next10:                                     ; preds = %match.next
  br label %match.arm19, !dbg !335

or.rhs:                                           ; preds = %match.arm7
  %r13 = load i64, ptr %r, align 8, !dbg !335
  br label %or.merge, !dbg !335

or.merge:                                         ; preds = %or.rhs, %match.arm7
  %or = phi i64 [ 1, %match.arm7 ], [ %r13, %or.rhs ], !dbg !335
  %pos14 = load i64, ptr %pos, align 8, !dbg !335
  %call15 = call i64 @hir_bool_lit(i64 %or, i64 %pos14), !dbg !335
  %shl16 = shl i64 %call15, 8, !dbg !335
  %enum17 = or i64 %shl16, %tag11, !dbg !335
  %ret.ptr18 = inttoptr i64 %enum17 to ptr, !dbg !335
  ret ptr %ret.ptr18, !dbg !335

match.arm19:                                      ; preds = %match.next10
  %etag = call i64 @Option.None(), !dbg !302
  %ret.ptr20 = inttoptr i64 %etag to ptr, !dbg !302
  ret ptr %ret.ptr20, !dbg !302
}

declare i64 @TokenKind.KwAnd()

declare i64 @hir_bool_lit(i64, i64)

declare i64 @TokenKind.KwOr()

define internal ptr @fold_string_op(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !309 {
entry:
  %l = alloca ptr, align 8, !dbg !304
  store ptr %0, ptr %l, align 8, !dbg !304
  %op = alloca i64, align 8, !dbg !304
  store i64 %1, ptr %op, align 8, !dbg !304
  %r = alloca ptr, align 8, !dbg !304
  store ptr %2, ptr %r, align 8, !dbg !304
  %pos = alloca i64, align 8, !dbg !304
  store i64 %3, ptr %pos, align 8, !dbg !304
  %op1 = load i64, ptr %op, align 8, !dbg !304
  %match.res = alloca i64, align 8, !dbg !304
  store i64 0, ptr %match.res, align 8, !dbg !304
  %tag = and i64 %op1, 255, !dbg !304
  %tag.val = call i64 @TokenKind.Plus(), !dbg !304
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !304
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !304

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !308
  %ret.ptr8 = inttoptr i64 %match.val to ptr, !dbg !308
  ret ptr %ret.ptr8, !dbg !308

match.arm:                                        ; preds = %entry
  %tag2 = call i64 @Option.Some(), !dbg !336
  %l3 = load ptr, ptr %l, align 8, !dbg !336
  %r4 = load ptr, ptr %r, align 8, !dbg !336
  %concat = call ptr @__vela_string_concat(ptr %l3, ptr %r4), !dbg !336
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !336
  %pos5 = load i64, ptr %pos, align 8, !dbg !336
  %call = call i64 @hir_string_lit(i64 %concat.i64, i64 %pos5), !dbg !336
  %shl = shl i64 %call, 8, !dbg !336
  %enum = or i64 %shl, %tag2, !dbg !336
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !336
  ret ptr %ret.ptr, !dbg !336

match.next:                                       ; preds = %entry
  br label %match.arm6, !dbg !336

match.arm6:                                       ; preds = %match.next
  %etag = call i64 @Option.None(), !dbg !308
  %ret.ptr7 = inttoptr i64 %etag to ptr, !dbg !308
  ret ptr %ret.ptr7, !dbg !308
}

declare i64 @StringLitHirExpr.__field_get_value(i64)

declare i64 @hir_string_lit(i64, i64)

declare i64 @TokenKind.KwNot()

declare ptr @Type.Prim(i64)

declare i64 @PrimType.__field_get_name(i64)

declare ptr @Type.Struct(i64)

define internal ptr @extract_struct_name(ptr %0) !dbg !337 {
entry:
  %s = alloca ptr, align 8, !dbg !338
  store ptr %0, ptr %s, align 8, !dbg !338
  %s1 = load i64, ptr %s, align 8, !dbg !340
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !340
  %fget = call i64 @StructTypeInfo.__field_get_name(ptr %xm.ptr), !dbg !340
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !340
  ret ptr %ret.ptr, !dbg !340
}

declare ptr @Type.Enum(i64)

define internal ptr @extract_enum_name(ptr %0) !dbg !341 {
entry:
  %en = alloca ptr, align 8, !dbg !340
  store ptr %0, ptr %en, align 8, !dbg !340
  %en1 = load i64, ptr %en, align 8, !dbg !342
  %xm.ptr = inttoptr i64 %en1 to ptr, !dbg !342
  %fget = call i64 @EnumTypeInfo.__field_get_name(ptr %xm.ptr), !dbg !342
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !342
  ret ptr %ret.ptr, !dbg !342
}

declare ptr @Type.Ref(i64)

define internal ptr @extract_ref_inner_name(ptr %0) !dbg !339 {
entry:
  %r = alloca ptr, align 8, !dbg !321
  store ptr %0, ptr %r, align 8, !dbg !321
  %r1 = load i64, ptr %r, align 8, !dbg !338
  %xm.ptr = inttoptr i64 %r1 to ptr, !dbg !338
  %fget = call i64 @RefTypeInfo.__field_get_elem(ptr %xm.ptr), !dbg !338
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !338
  %call = call ptr @extract_type_name(ptr %a.ptr), !dbg !338
  %r.nat = ptrtoint ptr %call to i64, !dbg !338
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !338
  ret ptr %ret.ptr, !dbg !338
}

declare ptr @Type.GenericInst(i64)

define internal ptr @extract_generic_inst_name(ptr %0) !dbg !317 {
entry:
  %g = alloca ptr, align 8, !dbg !342
  store ptr %0, ptr %g, align 8, !dbg !342
  %g1 = load i64, ptr %g, align 8, !dbg !316
  %xm.ptr = inttoptr i64 %g1 to ptr, !dbg !316
  %fget = call i64 @GenericInstInfo.__field_get_name(ptr %xm.ptr), !dbg !316
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !316
  ret ptr %ret.ptr, !dbg !316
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
!30 = !DILocalVariable(name: "methods", scope: !28, file: !1, line: 90, type: !11)
!31 = !DILocation(line: 90, column: 9, scope: !28)
!32 = !DILocation(line: 90, scope: !28)
!33 = !DILocation(line: 91, column: 9, scope: !28)
!34 = !DILocation(line: 94, column: 9, scope: !28)
!35 = distinct !DISubprogram(name: "HirDesugar.desugar_impl_decl", linkageName: "HirDesugar.desugar_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "methods", scope: !35, file: !1, line: 101, type: !11)
!38 = !DILocation(line: 101, column: 9, scope: !35)
!39 = !DILocation(line: 101, scope: !35)
!40 = !DILocation(line: 102, column: 9, scope: !35)
!41 = !DILocation(line: 105, column: 9, scope: !35)
!42 = distinct !DISubprogram(name: "HirDesugar.desugar_trait_decl", linkageName: "HirDesugar.desugar_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "methods", scope: !42, file: !1, line: 112, type: !11)
!45 = !DILocation(line: 112, column: 9, scope: !42)
!46 = !DILocation(line: 112, scope: !42)
!47 = !DILocation(line: 113, column: 9, scope: !42)
!48 = !DILocation(line: 116, column: 9, scope: !42)
!49 = distinct !DISubprogram(name: "HirDesugar.desugar_enum_decl", linkageName: "HirDesugar.desugar_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 123, column: 9, scope: !49)
!51 = distinct !DISubprogram(name: "HirDesugar.desugar_block", linkageName: "HirDesugar.desugar_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55}
!53 = !DILocalVariable(name: "stmts", scope: !51, file: !1, line: 135, type: !11)
!54 = !DILocalVariable(name: "cleaned", scope: !51, file: !1, line: 139, type: !11)
!55 = !DILocalVariable(name: "result", scope: !51, file: !1, line: 141, type: !11)
!56 = !DILocation(line: 135, column: 9, scope: !51)
!57 = !DILocation(line: 135, scope: !51)
!58 = !DILocation(line: 136, column: 9, scope: !51)
!59 = !DILocation(line: 139, column: 9, scope: !51)
!60 = !DILocation(line: 139, scope: !51)
!61 = !DILocation(line: 141, column: 9, scope: !51)
!62 = !DILocation(line: 141, scope: !51)
!63 = !DILocation(line: 144, column: 24, scope: !51)
!64 = !DILocation(line: 149, column: 9, scope: !51)
!65 = distinct !DISubprogram(name: "HirDesugar.desugar_stmt", linkageName: "HirDesugar.desugar_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 212, column: 17, scope: !65)
!67 = !DILocation(line: 161, column: 17, scope: !65)
!68 = !DILocation(line: 166, column: 17, scope: !65)
!69 = !DILocation(line: 169, column: 17, scope: !65)
!70 = !DILocation(line: 172, column: 17, scope: !65)
!71 = !DILocation(line: 179, column: 17, scope: !65)
!72 = !DILocation(line: 182, column: 17, scope: !65)
!73 = !DILocation(line: 185, column: 17, scope: !65)
!74 = !DILocation(line: 190, column: 17, scope: !65)
!75 = !DILocation(line: 195, column: 17, scope: !65)
!76 = !DILocation(line: 198, column: 17, scope: !65)
!77 = !DILocation(line: 203, column: 17, scope: !65)
!78 = !DILocation(line: 206, column: 17, scope: !65)
!79 = !DILocation(line: 209, column: 17, scope: !65)
!80 = distinct !DISubprogram(name: "HirDesugar.remove_unreachable", linkageName: "HirDesugar.remove_unreachable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83, !84}
!82 = !DILocalVariable(name: "result", scope: !80, file: !1, line: 414, type: !11)
!83 = !DILocalVariable(name: "found_return", scope: !80, file: !1, line: 415, type: !11)
!84 = !DILocalVariable(name: "s", scope: !80, file: !1, line: 421, type: !11)
!85 = !DILocation(line: 403, column: 9, scope: !86)
!86 = distinct !DISubprogram(name: "HirDesugar.eliminate_dead_branches", linkageName: "HirDesugar.eliminate_dead_branches", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89, !90}
!88 = !DILocalVariable(name: "cond", scope: !86, file: !1, line: 372, type: !11)
!89 = !DILocalVariable(name: "then_blk", scope: !86, file: !1, line: 373, type: !11)
!90 = !DILocalVariable(name: "else_br", scope: !86, file: !1, line: 375, type: !11)
!91 = !DILocation(line: 414, column: 9, scope: !80)
!92 = !DILocation(line: 414, scope: !80)
!93 = !DILocation(line: 415, column: 9, scope: !80)
!94 = !DILocation(line: 415, scope: !80)
!95 = !DILocation(line: 417, column: 9, scope: !80)
!96 = !DILocation(line: 424, column: 34, scope: !80)
!97 = !DILocation(line: 428, column: 9, scope: !80)
!98 = !DILocation(line: 419, column: 35, scope: !80)
!99 = !DILocation(line: 421, column: 17, scope: !80)
!100 = !DILocation(line: 421, scope: !80)
!101 = distinct !DISubprogram(name: "HirDesugar.desugar_expr", linkageName: "HirDesugar.desugar_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103}
!103 = !DILocalVariable(name: "blk", scope: !101, file: !1, line: 272, type: !11)
!104 = !DILocation(line: 256, column: 9, scope: !105)
!105 = distinct !DISubprogram(name: "HirDesugar.desugar_loop", linkageName: "HirDesugar.desugar_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107}
!107 = !DILocalVariable(name: "cond", scope: !105, file: !1, line: 249, type: !11)
!108 = !DILocation(line: 299, column: 37, scope: !101)
!109 = !DILocation(line: 267, column: 36, scope: !101)
!110 = !DILocation(line: 268, column: 35, scope: !101)
!111 = !DILocation(line: 269, column: 32, scope: !101)
!112 = !DILocation(line: 270, column: 34, scope: !101)
!113 = !DILocation(line: 272, column: 17, scope: !101)
!114 = !DILocation(line: 272, scope: !101)
!115 = !DILocation(line: 273, column: 17, scope: !101)
!116 = !DILocation(line: 275, column: 35, scope: !101)
!117 = !DILocation(line: 276, column: 37, scope: !101)
!118 = !DILocation(line: 278, column: 17, scope: !101)
!119 = !DILocation(line: 285, column: 17, scope: !101)
!120 = !DILocation(line: 292, column: 39, scope: !101)
!121 = !DILocation(line: 293, column: 38, scope: !101)
!122 = !DILocation(line: 295, column: 35, scope: !101)
!123 = !DILocation(line: 296, column: 36, scope: !101)
!124 = !DILocation(line: 297, column: 38, scope: !101)
!125 = !DILocation(line: 298, column: 39, scope: !101)
!126 = distinct !DISubprogram(name: "HirDesugar.desugar_var_decl", linkageName: "HirDesugar.desugar_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128}
!128 = !DILocalVariable(name: "init", scope: !126, file: !1, line: 218, type: !11)
!129 = !DILocation(line: 218, column: 9, scope: !126)
!130 = !DILocation(line: 218, scope: !126)
!131 = !DILocation(line: 221, column: 22, scope: !126)
!132 = !DILocation(line: 225, column: 9, scope: !126)
!133 = distinct !DISubprogram(name: "HirDesugar.desugar_const_decl", linkageName: "HirDesugar.desugar_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 231, column: 9, scope: !133)
!135 = distinct !DISubprogram(name: "HirDesugar.desugar_return", linkageName: "HirDesugar.desugar_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137}
!137 = !DILocalVariable(name: "value", scope: !135, file: !1, line: 238, type: !11)
!138 = !DILocation(line: 238, column: 9, scope: !135)
!139 = !DILocation(line: 238, scope: !135)
!140 = !DILocation(line: 241, column: 23, scope: !135)
!141 = !DILocation(line: 245, column: 9, scope: !135)
!142 = !DILocation(line: 249, column: 9, scope: !105)
!143 = !DILocation(line: 249, scope: !105)
!144 = !DILocation(line: 252, column: 22, scope: !105)
!145 = distinct !DISubprogram(name: "HirDesugar.fold_binary", linkageName: "HirDesugar.fold_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148, !149, !150, !151}
!147 = !DILocalVariable(name: "left", scope: !145, file: !1, line: 308, type: !11)
!148 = !DILocalVariable(name: "right", scope: !145, file: !1, line: 309, type: !11)
!149 = !DILocalVariable(name: "int_result", scope: !145, file: !1, line: 312, type: !11)
!150 = !DILocalVariable(name: "bool_result", scope: !145, file: !1, line: 322, type: !11)
!151 = !DILocalVariable(name: "str_result", scope: !145, file: !1, line: 332, type: !11)
!152 = !DILocation(line: 308, column: 9, scope: !145)
!153 = !DILocation(line: 308, scope: !145)
!154 = !DILocation(line: 309, column: 9, scope: !145)
!155 = !DILocation(line: 309, scope: !145)
!156 = !DILocation(line: 312, column: 9, scope: !145)
!157 = !DILocation(line: 312, scope: !145)
!158 = !DILocation(line: 316, column: 17, scope: !145)
!159 = !DILocation(line: 322, column: 9, scope: !145)
!160 = !DILocation(line: 322, scope: !145)
!161 = !DILocation(line: 315, column: 35, scope: !145)
!162 = !DILocation(line: 326, column: 17, scope: !145)
!163 = !DILocation(line: 332, column: 9, scope: !145)
!164 = !DILocation(line: 332, scope: !145)
!165 = !DILocation(line: 325, column: 35, scope: !145)
!166 = !DILocation(line: 336, column: 17, scope: !145)
!167 = !DILocation(line: 341, column: 9, scope: !145)
!168 = !DILocation(line: 335, column: 35, scope: !145)
!169 = distinct !DISubprogram(name: "HirDesugar.fold_unary", linkageName: "HirDesugar.fold_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171, !172}
!171 = !DILocalVariable(name: "operand", scope: !169, file: !1, line: 351, type: !11)
!172 = !DILocalVariable(name: "result", scope: !169, file: !1, line: 353, type: !11)
!173 = !DILocation(line: 351, column: 9, scope: !169)
!174 = !DILocation(line: 351, scope: !169)
!175 = !DILocation(line: 353, column: 9, scope: !169)
!176 = !DILocation(line: 353, scope: !169)
!177 = !DILocation(line: 357, column: 17, scope: !169)
!178 = !DILocation(line: 362, column: 9, scope: !169)
!179 = !DILocation(line: 356, column: 35, scope: !169)
!180 = !DILocation(line: 372, column: 9, scope: !86)
!181 = !DILocation(line: 372, scope: !86)
!182 = !DILocation(line: 373, column: 9, scope: !86)
!183 = !DILocation(line: 373, scope: !86)
!184 = !DILocation(line: 375, column: 9, scope: !86)
!185 = !DILocation(line: 375, scope: !86)
!186 = !DILocation(line: 378, column: 25, scope: !86)
!187 = !DILocation(line: 396, column: 25, scope: !86)
!188 = !DILocation(line: 388, column: 39, scope: !86)
!189 = !DILocation(line: 389, column: 21, scope: !86)
!190 = !DILocation(line: 392, column: 35, scope: !86)
!191 = !DILocation(line: 394, column: 42, scope: !86)
!192 = distinct !DISubprogram(name: "HirDesugar.desugar_call", linkageName: "HirDesugar.desugar_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !193)
!193 = !{!194, !195, !196, !197, !198, !199, !200, !201, !202}
!194 = !DILocalVariable(name: "args", scope: !192, file: !1, line: 437, type: !11)
!195 = !DILocalVariable(name: "obj", scope: !192, file: !1, line: 445, type: !11)
!196 = !DILocalVariable(name: "obj_type", scope: !192, file: !1, line: 446, type: !11)
!197 = !DILocalVariable(name: "type_name", scope: !192, file: !1, line: 447, type: !11)
!198 = !DILocalVariable(name: "qualified", scope: !192, file: !1, line: 452, type: !11)
!199 = !DILocalVariable(name: "func_ident", scope: !192, file: !1, line: 453, type: !11)
!200 = !DILocalVariable(name: "new_args", scope: !192, file: !1, line: 456, type: !11)
!201 = !DILocalVariable(name: "new_fa", scope: !192, file: !1, line: 468, type: !11)
!202 = !DILocalVariable(name: "func", scope: !192, file: !1, line: 477, type: !11)
!203 = !DILocation(line: 437, column: 9, scope: !192)
!204 = !DILocation(line: 437, scope: !192)
!205 = !DILocation(line: 438, column: 9, scope: !192)
!206 = !DILocation(line: 478, column: 17, scope: !192)
!207 = !DILocation(line: 445, column: 17, scope: !192)
!208 = !DILocation(line: 445, scope: !192)
!209 = !DILocation(line: 446, column: 17, scope: !192)
!210 = !DILocation(line: 446, scope: !192)
!211 = !DILocation(line: 447, column: 17, scope: !192)
!212 = !DILocation(line: 447, scope: !192)
!213 = !DILocation(line: 472, column: 17, scope: !192)
!214 = !DILocation(line: 451, column: 39, scope: !192)
!215 = !DILocation(line: 452, column: 21, scope: !192)
!216 = !DILocation(line: 452, scope: !192)
!217 = !DILocation(line: 453, column: 21, scope: !192)
!218 = !DILocation(line: 453, scope: !192)
!219 = !DILocation(line: 456, column: 21, scope: !192)
!220 = !DILocation(line: 456, scope: !192)
!221 = !DILocation(line: 458, column: 21, scope: !192)
!222 = !DILocation(line: 461, column: 21, scope: !192)
!223 = !DILocation(line: 468, column: 17, scope: !192)
!224 = !DILocation(line: 468, scope: !192)
!225 = !DILocation(line: 477, column: 17, scope: !192)
!226 = !DILocation(line: 477, scope: !192)
!227 = distinct !DISubprogram(name: "HirDesugar.simplify_block", linkageName: "HirDesugar.simplify_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !228)
!228 = !{!229}
!229 = !DILocalVariable(name: "only", scope: !227, file: !1, line: 505, type: !11)
!230 = !DILocation(line: 495, column: 21, scope: !227)
!231 = !DILocation(line: 494, column: 39, scope: !227)
!232 = !DILocation(line: 509, column: 29, scope: !227)
!233 = !DILocation(line: 516, column: 9, scope: !227)
!234 = !DILocation(line: 505, column: 21, scope: !227)
!235 = !DILocation(line: 505, scope: !227)
!236 = !DILocation(line: 508, column: 47, scope: !227)
!237 = distinct !DISubprogram(name: "HirDesugar.desugar_match_expr", linkageName: "HirDesugar.desugar_match_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !238)
!238 = !{!239, !240, !241, !242, !243, !244}
!239 = !DILocalVariable(name: "subject", scope: !237, file: !1, line: 524, type: !11)
!240 = !DILocalVariable(name: "arms", scope: !237, file: !1, line: 525, type: !11)
!241 = !DILocalVariable(name: "arm_body", scope: !237, file: !1, line: 527, type: !11)
!242 = !DILocalVariable(name: "body", scope: !237, file: !1, line: 528, type: !11)
!243 = !DILocalVariable(name: "arm_pat", scope: !237, file: !1, line: 529, type: !11)
!244 = !DILocalVariable(name: "arm_pos", scope: !237, file: !1, line: 530, type: !11)
!245 = !DILocation(line: 524, column: 9, scope: !237)
!246 = !DILocation(line: 524, scope: !237)
!247 = !DILocation(line: 525, column: 9, scope: !237)
!248 = !DILocation(line: 525, scope: !237)
!249 = !DILocation(line: 526, column: 9, scope: !237)
!250 = !DILocation(line: 527, column: 13, scope: !237)
!251 = !DILocation(line: 527, scope: !237)
!252 = !DILocation(line: 528, column: 13, scope: !237)
!253 = !DILocation(line: 528, scope: !237)
!254 = !DILocation(line: 529, column: 13, scope: !237)
!255 = !DILocation(line: 529, scope: !237)
!256 = !DILocation(line: 530, column: 13, scope: !237)
!257 = !DILocation(line: 530, scope: !237)
!258 = !DILocation(line: 533, column: 9, scope: !237)
!259 = distinct !DISubprogram(name: "HirDesugar.desugar_closure", linkageName: "HirDesugar.desugar_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261}
!261 = !DILocalVariable(name: "body", scope: !259, file: !1, line: 539, type: !11)
!262 = !DILocation(line: 539, column: 9, scope: !259)
!263 = !DILocation(line: 539, scope: !259)
!264 = !DILocation(line: 540, column: 9, scope: !259)
!265 = distinct !DISubprogram(name: "HirDesugar.desugar_struct_lit", linkageName: "HirDesugar.desugar_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !266)
!266 = !{!267, !268, !269, !270, !271}
!267 = !DILocalVariable(name: "fields", scope: !265, file: !1, line: 547, type: !11)
!268 = !DILocalVariable(name: "fi_val", scope: !265, file: !1, line: 549, type: !11)
!269 = !DILocalVariable(name: "val", scope: !265, file: !1, line: 550, type: !11)
!270 = !DILocalVariable(name: "fi_name", scope: !265, file: !1, line: 551, type: !11)
!271 = !DILocalVariable(name: "fi_pos", scope: !265, file: !1, line: 552, type: !11)
!272 = !DILocation(line: 547, column: 9, scope: !265)
!273 = !DILocation(line: 547, scope: !265)
!274 = !DILocation(line: 548, column: 9, scope: !265)
!275 = !DILocation(line: 549, column: 13, scope: !265)
!276 = !DILocation(line: 549, scope: !265)
!277 = !DILocation(line: 550, column: 13, scope: !265)
!278 = !DILocation(line: 550, scope: !265)
!279 = !DILocation(line: 551, column: 13, scope: !265)
!280 = !DILocation(line: 551, scope: !265)
!281 = !DILocation(line: 552, column: 13, scope: !265)
!282 = !DILocation(line: 552, scope: !265)
!283 = !DILocation(line: 555, column: 9, scope: !265)
!284 = distinct !DISubprogram(name: "HirDesugar.desugar_array_lit", linkageName: "HirDesugar.desugar_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !285)
!285 = !{!286}
!286 = !DILocalVariable(name: "elems", scope: !284, file: !1, line: 561, type: !11)
!287 = !DILocation(line: 561, column: 9, scope: !284)
!288 = !DILocation(line: 561, scope: !284)
!289 = !DILocation(line: 562, column: 9, scope: !284)
!290 = !DILocation(line: 565, column: 9, scope: !284)
!291 = distinct !DISubprogram(name: "try_fold_int_binary", linkageName: "try_fold_int_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!292 = !DILocation(line: 586, column: 16, scope: !291)
!293 = !DILocation(line: 583, column: 24, scope: !291)
!294 = !DILocation(line: 581, column: 21, scope: !291)
!295 = distinct !DISubprogram(name: "try_fold_bool_binary", linkageName: "try_fold_bool_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!296 = !DILocation(line: 613, column: 16, scope: !297)
!297 = distinct !DISubprogram(name: "fold_int_op", linkageName: "fold_int_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!298 = !DILocation(line: 627, column: 16, scope: !295)
!299 = !DILocation(line: 624, column: 24, scope: !295)
!300 = !DILocation(line: 622, column: 21, scope: !295)
!301 = distinct !DISubprogram(name: "try_fold_string_binary", linkageName: "try_fold_string_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!302 = !DILocation(line: 639, column: 16, scope: !303)
!303 = distinct !DISubprogram(name: "fold_bool_op", linkageName: "fold_bool_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!304 = !DILocation(line: 653, column: 16, scope: !301)
!305 = !DILocation(line: 650, column: 24, scope: !301)
!306 = !DILocation(line: 648, column: 21, scope: !301)
!307 = distinct !DISubprogram(name: "try_fold_unary", linkageName: "try_fold_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!308 = !DILocation(line: 662, column: 16, scope: !309)
!309 = distinct !DISubprogram(name: "fold_string_op", linkageName: "fold_string_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!310 = !DILocation(line: 684, column: 16, scope: !307)
!311 = !DILocation(line: 673, column: 24, scope: !307)
!312 = !DILocation(line: 671, column: 21, scope: !307)
!313 = !DILocation(line: 681, column: 24, scope: !307)
!314 = !DILocation(line: 679, column: 21, scope: !307)
!315 = distinct !DISubprogram(name: "is_return_stmt", linkageName: "is_return_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!316 = !DILocation(line: 711, column: 60, scope: !317)
!317 = distinct !DISubprogram(name: "extract_generic_inst_name", linkageName: "extract_generic_inst_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!318 = !DILocation(line: 716, column: 16, scope: !315)
!319 = !DILocation(line: 715, column: 32, scope: !315)
!320 = distinct !DISubprogram(name: "extract_type_name", linkageName: "extract_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!321 = !DILocation(line: 699, column: 16, scope: !320)
!322 = !DILocation(line: 694, column: 27, scope: !320)
!323 = !DILocation(line: 695, column: 29, scope: !320)
!324 = !DILocation(line: 696, column: 28, scope: !320)
!325 = !DILocation(line: 697, column: 26, scope: !320)
!326 = !DILocation(line: 698, column: 34, scope: !320)
!327 = !DILocation(line: 593, column: 13, scope: !297)
!328 = !DILocation(line: 596, column: 13, scope: !297)
!329 = !DILocation(line: 599, column: 13, scope: !297)
!330 = !DILocation(line: 605, column: 13, scope: !297)
!331 = !DILocation(line: 603, column: 17, scope: !297)
!332 = !DILocation(line: 611, column: 13, scope: !297)
!333 = !DILocation(line: 609, column: 17, scope: !297)
!334 = !DILocation(line: 634, column: 13, scope: !303)
!335 = !DILocation(line: 637, column: 13, scope: !303)
!336 = !DILocation(line: 660, column: 13, scope: !309)
!337 = distinct !DISubprogram(name: "extract_struct_name", linkageName: "extract_struct_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!338 = !DILocation(line: 706, column: 5, scope: !339)
!339 = distinct !DISubprogram(name: "extract_ref_inner_name", linkageName: "extract_ref_inner_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!340 = !DILocation(line: 709, column: 53, scope: !337)
!341 = distinct !DISubprogram(name: "extract_enum_name", linkageName: "extract_enum_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!342 = !DILocation(line: 710, column: 50, scope: !341)
