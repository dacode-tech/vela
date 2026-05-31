; ModuleID = 'bootstrap/stage2/src/codegen/list_elem_types.vl'
source_filename = "bootstrap/stage2/src/codegen/list_elem_types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

define i64 @extract_list_elem_type_annotation(i64 %0) !dbg !2 {
entry:
  %te_opt = alloca i64, align 8
  store i64 %0, ptr %te_opt, align 8
  %te_opt1 = load i64, ptr %te_opt, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %te_opt1, 255
  %tag.val = call i64 @Option.Some()
  %match.cmp = icmp eq i64 %tag, %tag.val
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !10

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te_opt1, 8
  %call = call i64 @extract_list_elem_type_from_te(i64 %payload), !dbg !11
  ret i64 %call, !dbg !11

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @Option.None(), !dbg !11
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !11
  br i1 %match.cmp4, label %match.arm2, label %match.end, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !9
}

declare i64 @Option.Some()

define i64 @extract_list_elem_type_from_te(i64 %0) !dbg !12 {
entry:
  %te = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %te, align 8, !dbg !10
  %te1 = load i64, ptr %te, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %te1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; No predecessors!
  %match.val37 = load i64, ptr %match.res, align 8, !dbg !17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !18

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !10
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !10
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !10
  %name = load i64, ptr %field, align 8, !dbg !10
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !10
  %cond = trunc i64 %streq to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp31 = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !19

then:                                             ; preds = %match.arm
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !10
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 2, !dbg !10
  %type_args = load i64, ptr %field3, align 8, !dbg !10
  %call = call i64 @List.len(i64 %type_args), !dbg !10
  %eq = icmp eq i64 %call, 1, !dbg !10
  %eq.i64 = zext i1 %eq to i64, !dbg !10
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !10
  br i1 %cond4, label %then5, label %else6, !dbg !10

else:                                             ; preds = %match.arm
  br label %merge, !dbg !20

merge:                                            ; preds = %else, %merge7
  %ifval29 = phi i64 [ %ifval, %merge7 ], [ 0, %else ], !dbg !20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !19

then5:                                            ; preds = %then
  %s.ptr8 = inttoptr i64 %payload to ptr, !dbg !21
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !21
  %type_args10 = load i64, ptr %field9, align 8, !dbg !21
  %idx = call i64 @List.__index(i64 %type_args10, i64 0), !dbg !21
  %ta = alloca i64, align 8, !dbg !21
  store i64 %idx, ptr %ta, align 8, !dbg !21
    #dbg_declare(ptr %ta, !14, !DIExpression(), !22)
  %match.res11 = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res11, align 8, !dbg !21
  %tag12 = and i64 %idx, 255, !dbg !21
  %match.cmp15 = icmp eq i64 %tag12, 0, !dbg !21
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !21

else6:                                            ; preds = %then
  br label %merge7, !dbg !20

merge7:                                           ; preds = %else6, %match.end13
  %ifval = phi i64 [ %match.val, %match.end13 ], [ 0, %else6 ], !dbg !20
  br label %merge, !dbg !20

match.end13:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res11, align 8, !dbg !20
  br label %merge7, !dbg !20

match.arm14:                                      ; preds = %then5
  %payload17 = ashr i64 %idx, 8, !dbg !21
  %s.ptr18 = inttoptr i64 %payload17 to ptr, !dbg !23
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !23
  %name20 = load i64, ptr %field19, align 8, !dbg !23
  ret i64 %name20, !dbg !23

match.next16:                                     ; preds = %then5
  %match.cmp22 = icmp eq i64 %tag12, 1, !dbg !23
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !23

match.arm21:                                      ; preds = %match.next16
  %payload24 = ashr i64 %idx, 8, !dbg !23
  %s.ptr25 = inttoptr i64 %payload24 to ptr, !dbg !24
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !24
  %name27 = load i64, ptr %field26, align 8, !dbg !24
  ret i64 %name27, !dbg !24

match.next23:                                     ; preds = %match.next16
  br label %match.arm28, !dbg !24

match.arm28:                                      ; preds = %match.next23
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !20

match.arm30:                                      ; preds = %match.next
  %payload33 = ashr i64 %te1, 8, !dbg !19
  %call34 = call i64 @RefTypeExpr.__field_get_elem(i64 %payload33), !dbg !25
  %inner = alloca i64, align 8, !dbg !25
  store i64 %call34, ptr %inner, align 8, !dbg !25
    #dbg_declare(ptr %inner, !16, !DIExpression(), !26)
  %call35 = call i64 @extract_list_elem_type_from_te(i64 %call34), !dbg !27
  ret i64 %call35, !dbg !27

match.next32:                                     ; preds = %match.next
  br label %match.arm36, !dbg !27

match.arm36:                                      ; preds = %match.next32
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !17
}

declare i64 @Option.None()

declare i64 @str_eq(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @RefTypeExpr.__field_get_elem(i64)

define i64 @set_sym_list_elem_type(i64 %0, i64 %1, i64 %2) !dbg !28 {
entry:
  %ctx = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %ctx, align 8, !dbg !18
  %name = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %name, align 8, !dbg !18
  %elem_type = alloca i64, align 8, !dbg !18
  store i64 %2, ptr %elem_type, align 8, !dbg !18
  %i = alloca i64, align 8, !dbg !31
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !31, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !31
  %sym_names = load i64, ptr %field, align 8, !dbg !31
  %call = call i64 @List.len(i64 %sym_names), !dbg !31
  store i64 %call, ptr %i, align 8, !dbg !31, !tbaa !5
    #dbg_declare(ptr %i, !30, !DIExpression(), !32)
  br label %while.cond, !dbg !33

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !33, !tbaa !5
  %gt = icmp sgt i64 %i2, 0, !dbg !33
  %gt.i64 = zext i1 %gt to i64, !dbg !33
  %cond = trunc i64 %gt.i64 to i1, !dbg !33
  br i1 %cond, label %while.body, label %while.end, !dbg !33

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !34, !tbaa !5
  %sub = sub i64 %i3, 1, !dbg !34
  store i64 %sub, ptr %i, align 8, !dbg !34, !tbaa !5
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !5
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !34
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 14, !dbg !34
  %sym_names7 = load i64, ptr %field6, align 8, !dbg !34
  %i8 = load i64, ptr %i, align 8, !dbg !34, !tbaa !5
  %idx = call i64 @List.__index(i64 %sym_names7, i64 %i8), !dbg !34
  %name9 = load i64, ptr %name, align 8, !dbg !34, !tbaa !5
  %streq = call i64 @str_eq(i64 %idx, i64 %name9), !dbg !34
  %cond10 = trunc i64 %streq to i1, !dbg !34
  br i1 %cond10, label %then, label %else, !dbg !34

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !35

then:                                             ; preds = %while.body
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !36, !tbaa !5
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !36
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 19, !dbg !36
  %sym_list_elem_types = load i64, ptr %field13, align 8, !dbg !36
  %i14 = load i64, ptr %i, align 8, !dbg !36, !tbaa !5
  %elem_type15 = load i64, ptr %elem_type, align 8, !dbg !36, !tbaa !5
  %call16 = call i64 @list_set_at_str(i64 %sym_list_elem_types, i64 %i14, i64 %elem_type15), !dbg !36
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !36, !tbaa !5
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !36
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 19, !dbg !36
  store i64 %call16, ptr %field19, align 8, !dbg !36
  ret i64 0, !dbg !35

else:                                             ; preds = %while.body
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  br label %while.cond, !dbg !35
}

declare i64 @list_set_at_str(i64, i64, i64)

define i64 @lookup_sym_list_elem_type(i64 %0, i64 %1) !dbg !37 {
entry:
  %ctx = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %ctx, align 8, !dbg !35
  %name = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %name, align 8, !dbg !35
  %i = alloca i64, align 8, !dbg !40
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !40, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !40
  %sym_names = load i64, ptr %field, align 8, !dbg !40
  %call = call i64 @List.len(i64 %sym_names), !dbg !40
  store i64 %call, ptr %i, align 8, !dbg !40, !tbaa !5
    #dbg_declare(ptr %i, !39, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !42, !tbaa !5
  %gt = icmp sgt i64 %i2, 0, !dbg !42
  %gt.i64 = zext i1 %gt to i64, !dbg !42
  %cond = trunc i64 %gt.i64 to i1, !dbg !42
  br i1 %cond, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !43, !tbaa !5
  %sub = sub i64 %i3, 1, !dbg !43
  store i64 %sub, ptr %i, align 8, !dbg !43, !tbaa !5
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !43, !tbaa !5
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 14, !dbg !43
  %sym_names7 = load i64, ptr %field6, align 8, !dbg !43
  %i8 = load i64, ptr %i, align 8, !dbg !43, !tbaa !5
  %idx = call i64 @List.__index(i64 %sym_names7, i64 %i8), !dbg !43
  %name9 = load i64, ptr %name, align 8, !dbg !43, !tbaa !5
  %streq = call i64 @str_eq(i64 %idx, i64 %name9), !dbg !43
  %cond10 = trunc i64 %streq to i1, !dbg !43
  br i1 %cond10, label %then, label %else, !dbg !43

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !44

then:                                             ; preds = %while.body
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !5
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !45
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 19, !dbg !45
  %sym_list_elem_types = load i64, ptr %field13, align 8, !dbg !45
  %i14 = load i64, ptr %i, align 8, !dbg !45, !tbaa !5
  %idx15 = call i64 @List.__index(i64 %sym_list_elem_types, i64 %i14), !dbg !45
  ret i64 %idx15, !dbg !45

else:                                             ; preds = %while.body
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  br label %while.cond, !dbg !45
}

define i64 @set_struct_field_list_elem_type(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !46 {
entry:
  %ctx = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %ctx, align 8, !dbg !44
  %type_name = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %type_name, align 8, !dbg !44
  %field_name = alloca i64, align 8, !dbg !44
  store i64 %2, ptr %field_name, align 8, !dbg !44
  %elem_type = alloca i64, align 8, !dbg !44
  store i64 %3, ptr %elem_type, align 8, !dbg !44
  %i = alloca i64, align 8, !dbg !49
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !49, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 28, !dbg !49
  %struct_field_names = load i64, ptr %field, align 8, !dbg !49
  %call = call i64 @List.len(i64 %struct_field_names), !dbg !49
  store i64 %call, ptr %i, align 8, !dbg !49, !tbaa !5
    #dbg_declare(ptr %i, !48, !DIExpression(), !50)
  br label %while.cond, !dbg !51

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !51, !tbaa !5
  %gt = icmp sgt i64 %i2, 0, !dbg !51
  %gt.i64 = zext i1 %gt to i64, !dbg !51
  %cond = trunc i64 %gt.i64 to i1, !dbg !51
  br i1 %cond, label %while.body, label %while.end, !dbg !51

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !52, !tbaa !5
  %sub = sub i64 %i3, 1, !dbg !52
  store i64 %sub, ptr %i, align 8, !dbg !52, !tbaa !5
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !52, !tbaa !5
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !52
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 27, !dbg !52
  %struct_type_names = load i64, ptr %field6, align 8, !dbg !52
  %i7 = load i64, ptr %i, align 8, !dbg !52, !tbaa !5
  %idx = call i64 @List.__index(i64 %struct_type_names, i64 %i7), !dbg !52
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !52, !tbaa !5
  %streq = call i64 @str_eq(i64 %idx, i64 %type_name8), !dbg !52
  %and.l = trunc i64 %streq to i1, !dbg !52
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !52

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !53

and.rhs:                                          ; preds = %while.body
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !52, !tbaa !5
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !52
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 28, !dbg !52
  %struct_field_names12 = load i64, ptr %field11, align 8, !dbg !52
  %i13 = load i64, ptr %i, align 8, !dbg !52, !tbaa !5
  %idx14 = call i64 @List.__index(i64 %struct_field_names12, i64 %i13), !dbg !52
  %field_name15 = load i64, ptr %field_name, align 8, !dbg !52, !tbaa !5
  %streq16 = call i64 @str_eq(i64 %idx14, i64 %field_name15), !dbg !52
  %and.r = trunc i64 %streq16 to i1, !dbg !52
  br label %and.merge, !dbg !52

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq16, %and.rhs ], !dbg !52
  %cond17 = trunc i64 %and to i1, !dbg !52
  br i1 %cond17, label %then, label %else, !dbg !52

then:                                             ; preds = %and.merge
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !54, !tbaa !5
  %s.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !54
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 31, !dbg !54
  %struct_field_list_elem_types = load i64, ptr %field20, align 8, !dbg !54
  %i21 = load i64, ptr %i, align 8, !dbg !54, !tbaa !5
  %elem_type22 = load i64, ptr %elem_type, align 8, !dbg !54, !tbaa !5
  %call23 = call i64 @list_set_at_str(i64 %struct_field_list_elem_types, i64 %i21, i64 %elem_type22), !dbg !54
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !54, !tbaa !5
  %s.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !54
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 31, !dbg !54
  store i64 %call23, ptr %field26, align 8, !dbg !54
  ret i64 0, !dbg !53

else:                                             ; preds = %and.merge
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  br label %while.cond, !dbg !53
}

define i64 @lookup_struct_field_list_elem_type(i64 %0, i64 %1, i64 %2) !dbg !55 {
entry:
  %ctx = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %ctx, align 8, !dbg !53
  %type_name = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %type_name, align 8, !dbg !53
  %field_name = alloca i64, align 8, !dbg !53
  store i64 %2, ptr %field_name, align 8, !dbg !53
  %i = alloca i64, align 8, !dbg !58
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !58, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 28, !dbg !58
  %struct_field_names = load i64, ptr %field, align 8, !dbg !58
  %call = call i64 @List.len(i64 %struct_field_names), !dbg !58
  store i64 %call, ptr %i, align 8, !dbg !58, !tbaa !5
    #dbg_declare(ptr %i, !57, !DIExpression(), !59)
  br label %while.cond, !dbg !60

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !60, !tbaa !5
  %gt = icmp sgt i64 %i2, 0, !dbg !60
  %gt.i64 = zext i1 %gt to i64, !dbg !60
  %cond = trunc i64 %gt.i64 to i1, !dbg !60
  br i1 %cond, label %while.body, label %while.end, !dbg !60

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !61, !tbaa !5
  %sub = sub i64 %i3, 1, !dbg !61
  store i64 %sub, ptr %i, align 8, !dbg !61, !tbaa !5
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !61, !tbaa !5
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !61
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 27, !dbg !61
  %struct_type_names = load i64, ptr %field6, align 8, !dbg !61
  %i7 = load i64, ptr %i, align 8, !dbg !61, !tbaa !5
  %idx = call i64 @List.__index(i64 %struct_type_names, i64 %i7), !dbg !61
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !61, !tbaa !5
  %streq = call i64 @str_eq(i64 %idx, i64 %type_name8), !dbg !61
  %and.l = trunc i64 %streq to i1, !dbg !61
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !61

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !62

and.rhs:                                          ; preds = %while.body
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !61, !tbaa !5
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !61
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 28, !dbg !61
  %struct_field_names12 = load i64, ptr %field11, align 8, !dbg !61
  %i13 = load i64, ptr %i, align 8, !dbg !61, !tbaa !5
  %idx14 = call i64 @List.__index(i64 %struct_field_names12, i64 %i13), !dbg !61
  %field_name15 = load i64, ptr %field_name, align 8, !dbg !61, !tbaa !5
  %streq16 = call i64 @str_eq(i64 %idx14, i64 %field_name15), !dbg !61
  %and.r = trunc i64 %streq16 to i1, !dbg !61
  br label %and.merge, !dbg !61

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq16, %and.rhs ], !dbg !61
  %cond17 = trunc i64 %and to i1, !dbg !61
  br i1 %cond17, label %then, label %else, !dbg !61

then:                                             ; preds = %and.merge
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !63, !tbaa !5
  %s.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !63
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 31, !dbg !63
  %struct_field_list_elem_types = load i64, ptr %field20, align 8, !dbg !63
  %i21 = load i64, ptr %i, align 8, !dbg !63, !tbaa !5
  %idx22 = call i64 @List.__index(i64 %struct_field_list_elem_types, i64 %i21), !dbg !63
  ret i64 %idx22, !dbg !63

else:                                             ; preds = %and.merge
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  br label %while.cond, !dbg !63
}

define i64 @set_fn_ret_list_elem_type(i64 %0, i64 %1, i64 %2) !dbg !64 {
entry:
  %ctx = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %ctx, align 8, !dbg !62
  %fn_name = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %fn_name, align 8, !dbg !62
  %elem_type = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %elem_type, align 8, !dbg !62
  %i = alloca i64, align 8, !dbg !67
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !67, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 48, !dbg !67
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !67
  %call = call i64 @List.len(i64 %fn_ret_names), !dbg !67
  store i64 %call, ptr %i, align 8, !dbg !67, !tbaa !5
    #dbg_declare(ptr %i, !66, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !69, !tbaa !5
  %gt = icmp sgt i64 %i2, 0, !dbg !69
  %gt.i64 = zext i1 %gt to i64, !dbg !69
  %cond = trunc i64 %gt.i64 to i1, !dbg !69
  br i1 %cond, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !70, !tbaa !5
  %sub = sub i64 %i3, 1, !dbg !70
  store i64 %sub, ptr %i, align 8, !dbg !70, !tbaa !5
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !70, !tbaa !5
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !70
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 48, !dbg !70
  %fn_ret_names7 = load i64, ptr %field6, align 8, !dbg !70
  %i8 = load i64, ptr %i, align 8, !dbg !70, !tbaa !5
  %idx = call i64 @List.__index(i64 %fn_ret_names7, i64 %i8), !dbg !70
  %fn_name9 = load i64, ptr %fn_name, align 8, !dbg !70, !tbaa !5
  %streq = call i64 @str_eq(i64 %idx, i64 %fn_name9), !dbg !70
  %cond10 = trunc i64 %streq to i1, !dbg !70
  br i1 %cond10, label %then, label %else, !dbg !70

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !71

then:                                             ; preds = %while.body
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !72, !tbaa !5
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !72
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 50, !dbg !72
  %fn_ret_list_elem_types = load i64, ptr %field13, align 8, !dbg !72
  %i14 = load i64, ptr %i, align 8, !dbg !72, !tbaa !5
  %elem_type15 = load i64, ptr %elem_type, align 8, !dbg !72, !tbaa !5
  %call16 = call i64 @list_set_at_str(i64 %fn_ret_list_elem_types, i64 %i14, i64 %elem_type15), !dbg !72
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !72, !tbaa !5
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !72
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 50, !dbg !72
  store i64 %call16, ptr %field19, align 8, !dbg !72
  ret i64 0, !dbg !71

else:                                             ; preds = %while.body
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  br label %while.cond, !dbg !71
}

define i64 @lookup_fn_ret_list_elem_type(i64 %0, i64 %1) !dbg !73 {
entry:
  %ctx = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %ctx, align 8, !dbg !71
  %fn_name = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %fn_name, align 8, !dbg !71
  %i = alloca i64, align 8, !dbg !76
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !76, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 48, !dbg !76
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !76
  %call = call i64 @List.len(i64 %fn_ret_names), !dbg !76
  store i64 %call, ptr %i, align 8, !dbg !76, !tbaa !5
    #dbg_declare(ptr %i, !75, !DIExpression(), !77)
  br label %while.cond, !dbg !78

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !78, !tbaa !5
  %gt = icmp sgt i64 %i2, 0, !dbg !78
  %gt.i64 = zext i1 %gt to i64, !dbg !78
  %cond = trunc i64 %gt.i64 to i1, !dbg !78
  br i1 %cond, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !79, !tbaa !5
  %sub = sub i64 %i3, 1, !dbg !79
  store i64 %sub, ptr %i, align 8, !dbg !79, !tbaa !5
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !79, !tbaa !5
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !79
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 48, !dbg !79
  %fn_ret_names7 = load i64, ptr %field6, align 8, !dbg !79
  %i8 = load i64, ptr %i, align 8, !dbg !79, !tbaa !5
  %idx = call i64 @List.__index(i64 %fn_ret_names7, i64 %i8), !dbg !79
  %fn_name9 = load i64, ptr %fn_name, align 8, !dbg !79, !tbaa !5
  %streq = call i64 @str_eq(i64 %idx, i64 %fn_name9), !dbg !79
  %cond10 = trunc i64 %streq to i1, !dbg !79
  br i1 %cond10, label %then, label %else, !dbg !79

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !80

then:                                             ; preds = %while.body
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !81, !tbaa !5
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !81
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 50, !dbg !81
  %fn_ret_list_elem_types = load i64, ptr %field13, align 8, !dbg !81
  %i14 = load i64, ptr %i, align 8, !dbg !81, !tbaa !5
  %idx15 = call i64 @List.__index(i64 %fn_ret_list_elem_types, i64 %i14), !dbg !81
  ret i64 %idx15, !dbg !81

else:                                             ; preds = %while.body
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  br label %while.cond, !dbg !81
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/list_elem_types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "extract_list_elem_type_annotation", linkageName: "extract_list_elem_type_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 23, column: 26, scope: !2)
!10 = !DILocation(line: 25, column: 5, scope: !2)
!11 = !DILocation(line: 21, column: 13, scope: !2)
!12 = distinct !DISubprogram(name: "extract_list_elem_type_from_te", linkageName: "extract_list_elem_type_from_te", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14, !16}
!14 = !DILocalVariable(name: "ta", scope: !12, file: !1, line: 33, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "inner", scope: !12, file: !1, line: 44, type: !15)
!17 = !DILocation(line: 47, column: 16, scope: !12)
!18 = !DILocation(line: 49, column: 5, scope: !12)
!19 = !DILocation(line: 41, column: 13, scope: !12)
!20 = !DILocation(line: 37, column: 32, scope: !12)
!21 = !DILocation(line: 33, column: 21, scope: !12)
!22 = !DILocation(line: 33, scope: !12)
!23 = !DILocation(line: 35, column: 48, scope: !12)
!24 = !DILocation(line: 36, column: 51, scope: !12)
!25 = !DILocation(line: 44, column: 13, scope: !12)
!26 = !DILocation(line: 44, scope: !12)
!27 = !DILocation(line: 45, column: 13, scope: !12)
!28 = distinct !DISubprogram(name: "set_sym_list_elem_type", linkageName: "set_sym_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30}
!30 = !DILocalVariable(name: "i", scope: !28, file: !1, line: 57, type: !15)
!31 = !DILocation(line: 57, column: 5, scope: !28)
!32 = !DILocation(line: 57, scope: !28)
!33 = !DILocation(line: 58, column: 5, scope: !28)
!34 = !DILocation(line: 59, column: 11, scope: !28)
!35 = !DILocation(line: 62, column: 13, scope: !28)
!36 = !DILocation(line: 61, column: 37, scope: !28)
!37 = distinct !DISubprogram(name: "lookup_sym_list_elem_type", linkageName: "lookup_sym_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "i", scope: !37, file: !1, line: 68, type: !15)
!40 = !DILocation(line: 68, column: 5, scope: !37)
!41 = !DILocation(line: 68, scope: !37)
!42 = !DILocation(line: 69, column: 5, scope: !37)
!43 = !DILocation(line: 70, column: 11, scope: !37)
!44 = !DILocation(line: 75, column: 5, scope: !37)
!45 = !DILocation(line: 72, column: 13, scope: !37)
!46 = distinct !DISubprogram(name: "set_struct_field_list_elem_type", linkageName: "set_struct_field_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "i", scope: !46, file: !1, line: 83, type: !15)
!49 = !DILocation(line: 83, column: 5, scope: !46)
!50 = !DILocation(line: 83, scope: !46)
!51 = !DILocation(line: 84, column: 5, scope: !46)
!52 = !DILocation(line: 85, column: 11, scope: !46)
!53 = !DILocation(line: 88, column: 13, scope: !46)
!54 = !DILocation(line: 87, column: 46, scope: !46)
!55 = distinct !DISubprogram(name: "lookup_struct_field_list_elem_type", linkageName: "lookup_struct_field_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57}
!57 = !DILocalVariable(name: "i", scope: !55, file: !1, line: 94, type: !15)
!58 = !DILocation(line: 94, column: 5, scope: !55)
!59 = !DILocation(line: 94, scope: !55)
!60 = !DILocation(line: 95, column: 5, scope: !55)
!61 = !DILocation(line: 96, column: 11, scope: !55)
!62 = !DILocation(line: 101, column: 5, scope: !55)
!63 = !DILocation(line: 98, column: 13, scope: !55)
!64 = distinct !DISubprogram(name: "set_fn_ret_list_elem_type", linkageName: "set_fn_ret_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66}
!66 = !DILocalVariable(name: "i", scope: !64, file: !1, line: 109, type: !15)
!67 = !DILocation(line: 109, column: 5, scope: !64)
!68 = !DILocation(line: 109, scope: !64)
!69 = !DILocation(line: 110, column: 5, scope: !64)
!70 = !DILocation(line: 111, column: 11, scope: !64)
!71 = !DILocation(line: 114, column: 13, scope: !64)
!72 = !DILocation(line: 113, column: 40, scope: !64)
!73 = distinct !DISubprogram(name: "lookup_fn_ret_list_elem_type", linkageName: "lookup_fn_ret_list_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75}
!75 = !DILocalVariable(name: "i", scope: !73, file: !1, line: 120, type: !15)
!76 = !DILocation(line: 120, column: 5, scope: !73)
!77 = !DILocation(line: 120, scope: !73)
!78 = !DILocation(line: 121, column: 5, scope: !73)
!79 = !DILocation(line: 122, column: 11, scope: !73)
!80 = !DILocation(line: 127, column: 5, scope: !73)
!81 = !DILocation(line: 124, column: 13, scope: !73)
