; ModuleID = 'bootstrap/stage2/src/codegen/list_elem_types.vl'
source_filename = "bootstrap/stage2/src/codegen/list_elem_types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer

define ptr @extract_list_elem_type_annotation(ptr %0) !dbg !2 {
entry:
  %te_opt = alloca ptr, align 8
  store ptr %0, ptr %te_opt, align 8
  %te_opt1 = load i64, ptr %te_opt, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %te_opt1, 255
  %tag.val = call i64 @Option.Some()
  %match.cmp = icmp eq i64 %tag, %tag.val
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !6

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te_opt1, 8
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !7
  %call = call ptr @extract_list_elem_type_from_te(ptr %a.ptr), !dbg !7
  %r.nat = ptrtoint ptr %call to i64, !dbg !7
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @Option.None(), !dbg !7
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !7
  br i1 %match.cmp4, label %match.arm2, label %match.end, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !5
}

declare i64 @Option.Some()

define ptr @extract_list_elem_type_from_te(ptr %0) !dbg !8 {
entry:
  %te = alloca ptr, align 8, !dbg !6
  store ptr %0, ptr %te, align 8, !dbg !6
  %te1 = load ptr, ptr %te, align 8, !dbg !6
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %is.null = icmp eq i64 %v.i64, 0, !dbg !6
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !6

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !6
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !6
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !6
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !6
  br label %tag.done, !dbg !6

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !6
  br label %tag.done, !dbg !6

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !6
  %ctor.ptr = call ptr @TypeExpr.Generic(), !dbg !6
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !6
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !6
  %ctag = zext i8 %ctag.i8 to i64, !dbg !6
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; No predecessors!
  %match.val63 = load i64, ptr %match.res, align 8, !dbg !13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !14

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !6
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !6
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !6
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !6
  %fget = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !6
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !6
  %cond = trunc i64 %streq to i1, !dbg !6
  br i1 %cond, label %then, label %else, !dbg !6

match.next:                                       ; preds = %tag.done
  %ctor.ptr50 = call ptr @TypeExpr.Ref(), !dbg !15
  %ctag.ptr51 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr50, i32 0, i32 0, !dbg !15
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !15
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !15
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !15
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !15

then:                                             ; preds = %match.arm
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !6
  %fget3 = call i64 @GenericTypeExpr.__field_get_type_args(ptr %xm.ptr2), !dbg !6
  %call = call i64 @List.len(i64 %fget3), !dbg !6
  %eq = icmp eq i64 %call, 1, !dbg !6
  %eq.i64 = zext i1 %eq to i64, !dbg !6
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !6
  br i1 %cond4, label %then5, label %else6, !dbg !6

else:                                             ; preds = %match.arm
  br label %merge, !dbg !16

merge:                                            ; preds = %else, %merge7
  %ifval48 = phi i64 [ %ifval, %merge7 ], [ 0, %else ], !dbg !16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !15

then5:                                            ; preds = %then
  %xm.ptr8 = inttoptr i64 %payload to ptr, !dbg !17
  %fget9 = call i64 @GenericTypeExpr.__field_get_type_args(ptr %xm.ptr8), !dbg !17
  %idx = call i64 @List.__index(i64 %fget9, i64 0), !dbg !17
  %ta = alloca i64, align 8, !dbg !17
  store i64 %idx, ptr %ta, align 8, !dbg !17
    #dbg_declare(ptr %ta, !10, !DIExpression(), !18)
  %match.res10 = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res10, align 8, !dbg !17
  %is.null11 = icmp eq i64 %idx, 0, !dbg !17
  br i1 %is.null11, label %tag.null13, label %tag.gep12, !dbg !17

else6:                                            ; preds = %then
  br label %merge7, !dbg !16

merge7:                                           ; preds = %else6, %match.end21
  %ifval = phi i64 [ %match.val, %match.end21 ], [ 0, %else6 ], !dbg !16
  br label %merge, !dbg !16

tag.gep12:                                        ; preds = %then5
  %subj.ptr15 = inttoptr i64 %idx to ptr, !dbg !17
  %tag.ptr16 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr15, i32 0, i32 0, !dbg !17
  %tag.i817 = load i8, ptr %tag.ptr16, align 1, !dbg !17
  %tag.ext18 = zext i8 %tag.i817 to i64, !dbg !17
  br label %tag.done14, !dbg !17

tag.null13:                                       ; preds = %then5
  %tag.mask19 = and i64 %idx, 255, !dbg !17
  br label %tag.done14, !dbg !17

tag.done14:                                       ; preds = %tag.null13, %tag.gep12
  %tag20 = phi i64 [ %tag.ext18, %tag.gep12 ], [ %tag.mask19, %tag.null13 ], !dbg !17
  %ctor.ptr23 = call ptr @TypeExpr.Named(), !dbg !17
  %ctag.ptr24 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !17
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !17
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !17
  %match.cmp27 = icmp eq i64 %tag20, %ctag26, !dbg !17
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !17

match.end21:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res10, align 8, !dbg !16
  br label %merge7, !dbg !16

match.arm22:                                      ; preds = %tag.done14
  %subj.ptr229 = inttoptr i64 %idx to ptr, !dbg !17
  %pay.ptr30 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr229, i32 0, i32 1, !dbg !17
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !17
  %xm.ptr32 = inttoptr i64 %payload31 to ptr, !dbg !19
  %fget33 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr32), !dbg !19
  %ret.ptr = inttoptr i64 %fget33 to ptr, !dbg !19
  ret ptr %ret.ptr, !dbg !19

match.next28:                                     ; preds = %tag.done14
  %ctor.ptr35 = call ptr @TypeExpr.Generic(), !dbg !19
  %ctag.ptr36 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr35, i32 0, i32 0, !dbg !19
  %ctag.i837 = load i8, ptr %ctag.ptr36, align 1, !dbg !19
  %ctag38 = zext i8 %ctag.i837 to i64, !dbg !19
  %match.cmp39 = icmp eq i64 %tag20, %ctag38, !dbg !19
  br i1 %match.cmp39, label %match.arm34, label %match.next40, !dbg !19

match.arm34:                                      ; preds = %match.next28
  %subj.ptr241 = inttoptr i64 %idx to ptr, !dbg !19
  %pay.ptr42 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr241, i32 0, i32 1, !dbg !19
  %payload43 = load i64, ptr %pay.ptr42, align 8, !dbg !19
  %xm.ptr44 = inttoptr i64 %payload43 to ptr, !dbg !20
  %fget45 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr44), !dbg !20
  %ret.ptr46 = inttoptr i64 %fget45 to ptr, !dbg !20
  ret ptr %ret.ptr46, !dbg !20

match.next40:                                     ; preds = %match.next28
  br label %match.arm47, !dbg !20

match.arm47:                                      ; preds = %match.next40
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !16

match.arm49:                                      ; preds = %match.next
  %subj.ptr256 = inttoptr i64 %v.i64 to ptr, !dbg !15
  %pay.ptr57 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr256, i32 0, i32 1, !dbg !15
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !15
  %call59 = call i64 @RefTypeExpr.__field_get_elem(i64 %payload58), !dbg !21
  %inner = alloca i64, align 8, !dbg !21
  store i64 %call59, ptr %inner, align 8, !dbg !21
    #dbg_declare(ptr %inner, !12, !DIExpression(), !22)
  %a.ptr = inttoptr i64 %call59 to ptr, !dbg !23
  %call60 = call ptr @extract_list_elem_type_from_te(ptr %a.ptr), !dbg !23
  %r.nat = ptrtoint ptr %call60 to i64, !dbg !23
  %ret.ptr61 = inttoptr i64 %r.nat to ptr, !dbg !23
  ret ptr %ret.ptr61, !dbg !23

match.next55:                                     ; preds = %match.next
  br label %match.arm62, !dbg !23

match.arm62:                                      ; preds = %match.next55
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !13
}

declare i64 @Option.None()

declare ptr @TypeExpr.Generic(i64)

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @List.len(i64)

declare i64 @GenericTypeExpr.__field_get_type_args(i64)

declare i64 @List.__index(i64, i64)

declare ptr @TypeExpr.Named(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare ptr @TypeExpr.Ref(i64)

declare i64 @RefTypeExpr.__field_get_elem(i64)

define void @set_sym_list_elem_type(ptr %0, ptr %1, ptr %2) !dbg !24 {
entry:
  %ctx = alloca ptr, align 8, !dbg !14
  store ptr %0, ptr %ctx, align 8, !dbg !14
  %name = alloca ptr, align 8, !dbg !14
  store ptr %1, ptr %name, align 8, !dbg !14
  %elem_type = alloca ptr, align 8, !dbg !14
  store ptr %2, ptr %elem_type, align 8, !dbg !14
  %i = alloca i64, align 8, !dbg !27
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !27
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !27
  %fget = call i64 @CodegenCtx.__field_get_sym_names(ptr %xm.ptr), !dbg !27
  %call = call i64 @List.len(i64 %fget), !dbg !27
  store i64 %call, ptr %i, align 8, !dbg !27
    #dbg_declare(ptr %i, !26, !DIExpression(), !28)
  br label %while.cond, !dbg !29

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !29
  %gt = icmp sgt i64 %i2, 0, !dbg !29
  %gt.i64 = zext i1 %gt to i64, !dbg !29
  %cond = trunc i64 %gt.i64 to i1, !dbg !29
  br i1 %cond, label %while.body, label %while.end, !dbg !29

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !30
  %sub = sub i64 %i3, 1, !dbg !30
  store i64 %sub, ptr %i, align 8, !dbg !30
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !30
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !30
  %fget6 = call i64 @CodegenCtx.__field_get_sym_names(ptr %xm.ptr5), !dbg !30
  %i7 = load i64, ptr %i, align 8, !dbg !30
  %idx = call i64 @List.__index(i64 %fget6, i64 %i7), !dbg !30
  %name8 = load ptr, ptr %name, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %name8 to i64, !dbg !30
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !30
  %cond9 = trunc i64 %streq to i1, !dbg !30
  br i1 %cond9, label %then, label %else, !dbg !30

while.end:                                        ; preds = %while.cond
  ret void, !dbg !31

then:                                             ; preds = %while.body
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !32
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !32
  %fget12 = call i64 @CodegenCtx.__field_get_sym_list_elem_types(ptr %xm.ptr11), !dbg !32
  %i13 = load i64, ptr %i, align 8, !dbg !32
  %elem_type14 = load ptr, ptr %elem_type, align 8, !dbg !32
  %v.i6415 = ptrtoint ptr %elem_type14 to i64, !dbg !32
  %call16 = call i64 @list_set_at_str(i64 %fget12, i64 %i13, i64 %v.i6415), !dbg !32
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !32
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !32
  %fset = call i64 @CodegenCtx.__field_set_sym_list_elem_types(ptr %xm.ptr18, i64 %call16), !dbg !32
  ret void, !dbg !31

else:                                             ; preds = %while.body
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  br label %while.cond, !dbg !31
}

declare i64 @CodegenCtx.__field_get_sym_names(i64)

declare i64 @list_set_at_str(i64, i64, i64)

declare i64 @CodegenCtx.__field_get_sym_list_elem_types(i64)

declare i64 @CodegenCtx.__field_set_sym_list_elem_types(i64, i64)

define ptr @lookup_sym_list_elem_type(ptr %0, ptr %1) !dbg !33 {
entry:
  %ctx = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %ctx, align 8, !dbg !31
  %name = alloca ptr, align 8, !dbg !31
  store ptr %1, ptr %name, align 8, !dbg !31
  %i = alloca i64, align 8, !dbg !36
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !36
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !36
  %fget = call i64 @CodegenCtx.__field_get_sym_names(ptr %xm.ptr), !dbg !36
  %call = call i64 @List.len(i64 %fget), !dbg !36
  store i64 %call, ptr %i, align 8, !dbg !36
    #dbg_declare(ptr %i, !35, !DIExpression(), !37)
  br label %while.cond, !dbg !38

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !38
  %gt = icmp sgt i64 %i2, 0, !dbg !38
  %gt.i64 = zext i1 %gt to i64, !dbg !38
  %cond = trunc i64 %gt.i64 to i1, !dbg !38
  br i1 %cond, label %while.body, label %while.end, !dbg !38

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !39
  %sub = sub i64 %i3, 1, !dbg !39
  store i64 %sub, ptr %i, align 8, !dbg !39
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !39
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !39
  %fget6 = call i64 @CodegenCtx.__field_get_sym_names(ptr %xm.ptr5), !dbg !39
  %i7 = load i64, ptr %i, align 8, !dbg !39
  %idx = call i64 @List.__index(i64 %fget6, i64 %i7), !dbg !39
  %name8 = load ptr, ptr %name, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %name8 to i64, !dbg !39
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !39
  %cond9 = trunc i64 %streq to i1, !dbg !39
  br i1 %cond9, label %then, label %else, !dbg !39

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !40

then:                                             ; preds = %while.body
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !41
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !41
  %fget12 = call i64 @CodegenCtx.__field_get_sym_list_elem_types(ptr %xm.ptr11), !dbg !41
  %i13 = load i64, ptr %i, align 8, !dbg !41
  %idx14 = call i64 @List.__index(i64 %fget12, i64 %i13), !dbg !41
  %ret.ptr = inttoptr i64 %idx14 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41

else:                                             ; preds = %while.body
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  br label %while.cond, !dbg !41
}

define void @set_struct_field_list_elem_type(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !42 {
entry:
  %ctx = alloca ptr, align 8, !dbg !40
  store ptr %0, ptr %ctx, align 8, !dbg !40
  %type_name = alloca ptr, align 8, !dbg !40
  store ptr %1, ptr %type_name, align 8, !dbg !40
  %field_name = alloca ptr, align 8, !dbg !40
  store ptr %2, ptr %field_name, align 8, !dbg !40
  %elem_type = alloca ptr, align 8, !dbg !40
  store ptr %3, ptr %elem_type, align 8, !dbg !40
  %i = alloca i64, align 8, !dbg !45
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !45
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !45
  %fget = call i64 @CodegenCtx.__field_get_struct_field_names(ptr %xm.ptr), !dbg !45
  %call = call i64 @List.len(i64 %fget), !dbg !45
  store i64 %call, ptr %i, align 8, !dbg !45
    #dbg_declare(ptr %i, !44, !DIExpression(), !46)
  br label %while.cond, !dbg !47

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !47
  %gt = icmp sgt i64 %i2, 0, !dbg !47
  %gt.i64 = zext i1 %gt to i64, !dbg !47
  %cond = trunc i64 %gt.i64 to i1, !dbg !47
  br i1 %cond, label %while.body, label %while.end, !dbg !47

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !48
  %sub = sub i64 %i3, 1, !dbg !48
  store i64 %sub, ptr %i, align 8, !dbg !48
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !48
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !48
  %fget6 = call i64 @CodegenCtx.__field_get_struct_type_names(ptr %xm.ptr5), !dbg !48
  %i7 = load i64, ptr %i, align 8, !dbg !48
  %idx = call i64 @List.__index(i64 %fget6, i64 %i7), !dbg !48
  %type_name8 = load ptr, ptr %type_name, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %type_name8 to i64, !dbg !48
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !48
  %and.l = trunc i64 %streq to i1, !dbg !48
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !48

while.end:                                        ; preds = %while.cond
  ret void, !dbg !49

and.rhs:                                          ; preds = %while.body
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !48
  %xm.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !48
  %fget11 = call i64 @CodegenCtx.__field_get_struct_field_names(ptr %xm.ptr10), !dbg !48
  %i12 = load i64, ptr %i, align 8, !dbg !48
  %idx13 = call i64 @List.__index(i64 %fget11, i64 %i12), !dbg !48
  %field_name14 = load ptr, ptr %field_name, align 8, !dbg !48
  %v.i6415 = ptrtoint ptr %field_name14 to i64, !dbg !48
  %streq16 = call i64 @str_eq(i64 %idx13, i64 %v.i6415), !dbg !48
  %and.r = trunc i64 %streq16 to i1, !dbg !48
  br label %and.merge, !dbg !48

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq16, %and.rhs ], !dbg !48
  %cond17 = trunc i64 %and to i1, !dbg !48
  br i1 %cond17, label %then, label %else, !dbg !48

then:                                             ; preds = %and.merge
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !50
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !50
  %fget20 = call i64 @CodegenCtx.__field_get_struct_field_list_elem_types(ptr %xm.ptr19), !dbg !50
  %i21 = load i64, ptr %i, align 8, !dbg !50
  %elem_type22 = load ptr, ptr %elem_type, align 8, !dbg !50
  %v.i6423 = ptrtoint ptr %elem_type22 to i64, !dbg !50
  %call24 = call i64 @list_set_at_str(i64 %fget20, i64 %i21, i64 %v.i6423), !dbg !50
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !50
  %xm.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !50
  %fset = call i64 @CodegenCtx.__field_set_struct_field_list_elem_types(ptr %xm.ptr26, i64 %call24), !dbg !50
  ret void, !dbg !49

else:                                             ; preds = %and.merge
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  br label %while.cond, !dbg !49
}

declare i64 @CodegenCtx.__field_get_struct_field_names(i64)

declare i64 @CodegenCtx.__field_get_struct_type_names(i64)

declare i64 @CodegenCtx.__field_get_struct_field_list_elem_types(i64)

declare i64 @CodegenCtx.__field_set_struct_field_list_elem_types(i64, i64)

define ptr @lookup_struct_field_list_elem_type(ptr %0, ptr %1, ptr %2) !dbg !51 {
entry:
  %ctx = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %ctx, align 8, !dbg !49
  %type_name = alloca ptr, align 8, !dbg !49
  store ptr %1, ptr %type_name, align 8, !dbg !49
  %field_name = alloca ptr, align 8, !dbg !49
  store ptr %2, ptr %field_name, align 8, !dbg !49
  %i = alloca i64, align 8, !dbg !54
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !54
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !54
  %fget = call i64 @CodegenCtx.__field_get_struct_field_names(ptr %xm.ptr), !dbg !54
  %call = call i64 @List.len(i64 %fget), !dbg !54
  store i64 %call, ptr %i, align 8, !dbg !54
    #dbg_declare(ptr %i, !53, !DIExpression(), !55)
  br label %while.cond, !dbg !56

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !56
  %gt = icmp sgt i64 %i2, 0, !dbg !56
  %gt.i64 = zext i1 %gt to i64, !dbg !56
  %cond = trunc i64 %gt.i64 to i1, !dbg !56
  br i1 %cond, label %while.body, label %while.end, !dbg !56

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !57
  %sub = sub i64 %i3, 1, !dbg !57
  store i64 %sub, ptr %i, align 8, !dbg !57
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !57
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !57
  %fget6 = call i64 @CodegenCtx.__field_get_struct_type_names(ptr %xm.ptr5), !dbg !57
  %i7 = load i64, ptr %i, align 8, !dbg !57
  %idx = call i64 @List.__index(i64 %fget6, i64 %i7), !dbg !57
  %type_name8 = load ptr, ptr %type_name, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %type_name8 to i64, !dbg !57
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !57
  %and.l = trunc i64 %streq to i1, !dbg !57
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !57

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !58

and.rhs:                                          ; preds = %while.body
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !57
  %xm.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !57
  %fget11 = call i64 @CodegenCtx.__field_get_struct_field_names(ptr %xm.ptr10), !dbg !57
  %i12 = load i64, ptr %i, align 8, !dbg !57
  %idx13 = call i64 @List.__index(i64 %fget11, i64 %i12), !dbg !57
  %field_name14 = load ptr, ptr %field_name, align 8, !dbg !57
  %v.i6415 = ptrtoint ptr %field_name14 to i64, !dbg !57
  %streq16 = call i64 @str_eq(i64 %idx13, i64 %v.i6415), !dbg !57
  %and.r = trunc i64 %streq16 to i1, !dbg !57
  br label %and.merge, !dbg !57

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq16, %and.rhs ], !dbg !57
  %cond17 = trunc i64 %and to i1, !dbg !57
  br i1 %cond17, label %then, label %else, !dbg !57

then:                                             ; preds = %and.merge
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !59
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !59
  %fget20 = call i64 @CodegenCtx.__field_get_struct_field_list_elem_types(ptr %xm.ptr19), !dbg !59
  %i21 = load i64, ptr %i, align 8, !dbg !59
  %idx22 = call i64 @List.__index(i64 %fget20, i64 %i21), !dbg !59
  %ret.ptr = inttoptr i64 %idx22 to ptr, !dbg !59
  ret ptr %ret.ptr, !dbg !59

else:                                             ; preds = %and.merge
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  br label %while.cond, !dbg !59
}

define void @set_fn_ret_list_elem_type(ptr %0, ptr %1, ptr %2) !dbg !60 {
entry:
  %ctx = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %ctx, align 8, !dbg !58
  %fn_name = alloca ptr, align 8, !dbg !58
  store ptr %1, ptr %fn_name, align 8, !dbg !58
  %elem_type = alloca ptr, align 8, !dbg !58
  store ptr %2, ptr %elem_type, align 8, !dbg !58
  %i = alloca i64, align 8, !dbg !63
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !63
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !63
  %fget = call i64 @CodegenCtx.__field_get_fn_ret_names(ptr %xm.ptr), !dbg !63
  %call = call i64 @List.len(i64 %fget), !dbg !63
  store i64 %call, ptr %i, align 8, !dbg !63
    #dbg_declare(ptr %i, !62, !DIExpression(), !64)
  br label %while.cond, !dbg !65

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !65
  %gt = icmp sgt i64 %i2, 0, !dbg !65
  %gt.i64 = zext i1 %gt to i64, !dbg !65
  %cond = trunc i64 %gt.i64 to i1, !dbg !65
  br i1 %cond, label %while.body, label %while.end, !dbg !65

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !66
  %sub = sub i64 %i3, 1, !dbg !66
  store i64 %sub, ptr %i, align 8, !dbg !66
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !66
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !66
  %fget6 = call i64 @CodegenCtx.__field_get_fn_ret_names(ptr %xm.ptr5), !dbg !66
  %i7 = load i64, ptr %i, align 8, !dbg !66
  %idx = call i64 @List.__index(i64 %fget6, i64 %i7), !dbg !66
  %fn_name8 = load ptr, ptr %fn_name, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %fn_name8 to i64, !dbg !66
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !66
  %cond9 = trunc i64 %streq to i1, !dbg !66
  br i1 %cond9, label %then, label %else, !dbg !66

while.end:                                        ; preds = %while.cond
  ret void, !dbg !67

then:                                             ; preds = %while.body
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !68
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !68
  %fget12 = call i64 @CodegenCtx.__field_get_fn_ret_list_elem_types(ptr %xm.ptr11), !dbg !68
  %i13 = load i64, ptr %i, align 8, !dbg !68
  %elem_type14 = load ptr, ptr %elem_type, align 8, !dbg !68
  %v.i6415 = ptrtoint ptr %elem_type14 to i64, !dbg !68
  %call16 = call i64 @list_set_at_str(i64 %fget12, i64 %i13, i64 %v.i6415), !dbg !68
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !68
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !68
  %fset = call i64 @CodegenCtx.__field_set_fn_ret_list_elem_types(ptr %xm.ptr18, i64 %call16), !dbg !68
  ret void, !dbg !67

else:                                             ; preds = %while.body
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  br label %while.cond, !dbg !67
}

declare i64 @CodegenCtx.__field_get_fn_ret_names(i64)

declare i64 @CodegenCtx.__field_get_fn_ret_list_elem_types(i64)

declare i64 @CodegenCtx.__field_set_fn_ret_list_elem_types(i64, i64)

define ptr @lookup_fn_ret_list_elem_type(ptr %0, ptr %1) !dbg !69 {
entry:
  %ctx = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %ctx, align 8, !dbg !67
  %fn_name = alloca ptr, align 8, !dbg !67
  store ptr %1, ptr %fn_name, align 8, !dbg !67
  %i = alloca i64, align 8, !dbg !72
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !72
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !72
  %fget = call i64 @CodegenCtx.__field_get_fn_ret_names(ptr %xm.ptr), !dbg !72
  %call = call i64 @List.len(i64 %fget), !dbg !72
  store i64 %call, ptr %i, align 8, !dbg !72
    #dbg_declare(ptr %i, !71, !DIExpression(), !73)
  br label %while.cond, !dbg !74

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !74
  %gt = icmp sgt i64 %i2, 0, !dbg !74
  %gt.i64 = zext i1 %gt to i64, !dbg !74
  %cond = trunc i64 %gt.i64 to i1, !dbg !74
  br i1 %cond, label %while.body, label %while.end, !dbg !74

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !75
  %sub = sub i64 %i3, 1, !dbg !75
  store i64 %sub, ptr %i, align 8, !dbg !75
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !75
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !75
  %fget6 = call i64 @CodegenCtx.__field_get_fn_ret_names(ptr %xm.ptr5), !dbg !75
  %i7 = load i64, ptr %i, align 8, !dbg !75
  %idx = call i64 @List.__index(i64 %fget6, i64 %i7), !dbg !75
  %fn_name8 = load ptr, ptr %fn_name, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %fn_name8 to i64, !dbg !75
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !75
  %cond9 = trunc i64 %streq to i1, !dbg !75
  br i1 %cond9, label %then, label %else, !dbg !75

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !76

then:                                             ; preds = %while.body
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !77
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !77
  %fget12 = call i64 @CodegenCtx.__field_get_fn_ret_list_elem_types(ptr %xm.ptr11), !dbg !77
  %i13 = load i64, ptr %i, align 8, !dbg !77
  %idx14 = call i64 @List.__index(i64 %fget12, i64 %i13), !dbg !77
  %ret.ptr = inttoptr i64 %idx14 to ptr, !dbg !77
  ret ptr %ret.ptr, !dbg !77

else:                                             ; preds = %while.body
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  br label %while.cond, !dbg !77
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/list_elem_types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "extract_list_elem_type_annotation", linkageName: "extract_list_elem_type_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 23, column: 26, scope: !2)
!6 = !DILocation(line: 25, column: 5, scope: !2)
!7 = !DILocation(line: 21, column: 13, scope: !2)
!8 = distinct !DISubprogram(name: "extract_list_elem_type_from_te", linkageName: "extract_list_elem_type_from_te", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !9)
!9 = !{!10, !12}
!10 = !DILocalVariable(name: "ta", scope: !8, file: !1, line: 33, type: !11)
!11 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!12 = !DILocalVariable(name: "inner", scope: !8, file: !1, line: 44, type: !11)
!13 = !DILocation(line: 47, column: 16, scope: !8)
!14 = !DILocation(line: 49, column: 5, scope: !8)
!15 = !DILocation(line: 41, column: 13, scope: !8)
!16 = !DILocation(line: 37, column: 32, scope: !8)
!17 = !DILocation(line: 33, column: 21, scope: !8)
!18 = !DILocation(line: 33, scope: !8)
!19 = !DILocation(line: 35, column: 48, scope: !8)
!20 = !DILocation(line: 36, column: 51, scope: !8)
!21 = !DILocation(line: 44, column: 13, scope: !8)
!22 = !DILocation(line: 44, scope: !8)
!23 = !DILocation(line: 45, column: 13, scope: !8)
!24 = distinct !DISubprogram(name: "set_sym_list_elem_type", linkageName: "set_sym_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "i", scope: !24, file: !1, line: 57, type: !11)
!27 = !DILocation(line: 57, column: 5, scope: !24)
!28 = !DILocation(line: 57, scope: !24)
!29 = !DILocation(line: 58, column: 5, scope: !24)
!30 = !DILocation(line: 59, column: 11, scope: !24)
!31 = !DILocation(line: 62, column: 13, scope: !24)
!32 = !DILocation(line: 61, column: 37, scope: !24)
!33 = distinct !DISubprogram(name: "lookup_sym_list_elem_type", linkageName: "lookup_sym_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "i", scope: !33, file: !1, line: 68, type: !11)
!36 = !DILocation(line: 68, column: 5, scope: !33)
!37 = !DILocation(line: 68, scope: !33)
!38 = !DILocation(line: 69, column: 5, scope: !33)
!39 = !DILocation(line: 70, column: 11, scope: !33)
!40 = !DILocation(line: 75, column: 5, scope: !33)
!41 = !DILocation(line: 72, column: 13, scope: !33)
!42 = distinct !DISubprogram(name: "set_struct_field_list_elem_type", linkageName: "set_struct_field_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "i", scope: !42, file: !1, line: 83, type: !11)
!45 = !DILocation(line: 83, column: 5, scope: !42)
!46 = !DILocation(line: 83, scope: !42)
!47 = !DILocation(line: 84, column: 5, scope: !42)
!48 = !DILocation(line: 85, column: 11, scope: !42)
!49 = !DILocation(line: 88, column: 13, scope: !42)
!50 = !DILocation(line: 87, column: 46, scope: !42)
!51 = distinct !DISubprogram(name: "lookup_struct_field_list_elem_type", linkageName: "lookup_struct_field_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53}
!53 = !DILocalVariable(name: "i", scope: !51, file: !1, line: 94, type: !11)
!54 = !DILocation(line: 94, column: 5, scope: !51)
!55 = !DILocation(line: 94, scope: !51)
!56 = !DILocation(line: 95, column: 5, scope: !51)
!57 = !DILocation(line: 96, column: 11, scope: !51)
!58 = !DILocation(line: 101, column: 5, scope: !51)
!59 = !DILocation(line: 98, column: 13, scope: !51)
!60 = distinct !DISubprogram(name: "set_fn_ret_list_elem_type", linkageName: "set_fn_ret_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62}
!62 = !DILocalVariable(name: "i", scope: !60, file: !1, line: 109, type: !11)
!63 = !DILocation(line: 109, column: 5, scope: !60)
!64 = !DILocation(line: 109, scope: !60)
!65 = !DILocation(line: 110, column: 5, scope: !60)
!66 = !DILocation(line: 111, column: 11, scope: !60)
!67 = !DILocation(line: 114, column: 13, scope: !60)
!68 = !DILocation(line: 113, column: 40, scope: !60)
!69 = distinct !DISubprogram(name: "lookup_fn_ret_list_elem_type", linkageName: "lookup_fn_ret_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71}
!71 = !DILocalVariable(name: "i", scope: !69, file: !1, line: 120, type: !11)
!72 = !DILocation(line: 120, column: 5, scope: !69)
!73 = !DILocation(line: 120, scope: !69)
!74 = !DILocation(line: 121, column: 5, scope: !69)
!75 = !DILocation(line: 122, column: 11, scope: !69)
!76 = !DILocation(line: 127, column: 5, scope: !69)
!77 = !DILocation(line: 124, column: 13, scope: !69)
