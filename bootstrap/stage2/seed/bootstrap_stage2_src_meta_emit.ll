; ModuleID = 'bootstrap/stage2/src/meta/emit.vl'
source_filename = "bootstrap/stage2/src/meta/emit.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }
%Decl = type { i8, i64 }

@.vstr = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"&mut \00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.12 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fn\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.20 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"# vlmeta v1\00" }>
@.vstr.21 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.22 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_user_main\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.25 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: warning: could not write .vlmeta: \00" }>

declare i64 @__libc_write(i32, i64, i64)

declare i32 @__libc_close(i32)

declare i64 @__libc_strlen(ptr)

declare i32 @mod_create_file(ptr)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare ptr @fmt_tab_str()

declare ptr @fmt_newline_str()

declare i64 @strlen(ptr)

declare void @eprint(ptr)

declare void @eprintln(ptr)

declare ptr @__vela_i64_to_string(i64)

define ptr @type_expr_str(ptr %0) !dbg !2 {
entry:
  %te = alloca ptr, align 8
  store ptr %0, ptr %te, align 8
  %te1 = load ptr, ptr %te, align 8
  %v.i64 = ptrtoint ptr %te1 to i64
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %v.i64, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @TypeExpr.Named()
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !20

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %call = call i64 @NamedTypeExpr.__field_get_name(i64 %payload), !dbg !21
  %nm = alloca i64, align 8, !dbg !21
  store i64 %call, ptr %nm, align 8, !dbg !21
    #dbg_declare(ptr %nm, !6, !DIExpression(), !22)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !23
  %call2 = call i64 @strlen(ptr %a.ptr), !dbg !23
  %nlen = alloca i64, align 8, !dbg !23
  store i64 %call2, ptr %nlen, align 8, !dbg !23
    #dbg_declare(ptr %nlen, !8, !DIExpression(), !24)
  %eq = icmp eq i64 %call2, 0, !dbg !23
  %eq.i64 = zext i1 %eq to i64, !dbg !23
  %cond = trunc i64 %eq.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @TypeExpr.Ref(), !dbg !25
  %ctag.ptr5 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr4, i32 0, i32 0, !dbg !25
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !25
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !25
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !25
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !25

then:                                             ; preds = %match.arm
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !26

else:                                             ; preds = %match.arm
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !25
  ret ptr %ret.ptr, !dbg !25

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !25
  %pay.ptr11 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr210, i32 0, i32 1, !dbg !25
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !25
  %call13 = call i64 @RefTypeExpr.__field_get_elem(i64 %payload12), !dbg !27
  %inner = alloca i64, align 8, !dbg !27
  store i64 %call13, ptr %inner, align 8, !dbg !27
    #dbg_declare(ptr %inner, !9, !DIExpression(), !28)
  %call14 = call i64 @RefTypeExpr.__field_get_mutable(i64 %payload12), !dbg !29
  %is_mut = alloca i64, align 8, !dbg !29
  store i64 %call14, ptr %is_mut, align 8, !dbg !29
    #dbg_declare(ptr %is_mut, !10, !DIExpression(), !30)
  %a.ptr15 = inttoptr i64 %call13 to ptr, !dbg !31
  %call16 = call ptr @type_expr_str(ptr %a.ptr15), !dbg !31
  %r.nat = ptrtoint ptr %call16 to i64, !dbg !31
  %inner_s = alloca i64, align 8, !dbg !31
  store i64 %r.nat, ptr %inner_s, align 8, !dbg !31
    #dbg_declare(ptr %inner_s, !11, !DIExpression(), !32)
  %cond17 = trunc i64 %call14 to i1, !dbg !31
  br i1 %cond17, label %then18, label %else19, !dbg !31

match.next9:                                      ; preds = %match.next
  %ctor.ptr30 = call ptr @TypeExpr.Generic(), !dbg !33
  %ctag.ptr31 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr30, i32 0, i32 0, !dbg !33
  %ctag.i832 = load i8, ptr %ctag.ptr31, align 1, !dbg !33
  %ctag33 = zext i8 %ctag.i832 to i64, !dbg !33
  %match.cmp34 = icmp eq i64 %tag, %ctag33, !dbg !33
  br i1 %match.cmp34, label %match.arm29, label %match.next35, !dbg !33

then18:                                           ; preds = %match.arm3
  %a.ptr21 = inttoptr i64 %r.nat to ptr, !dbg !34
  %call22 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !34
  %r.nat23 = ptrtoint ptr %call22 to i64, !dbg !34
  %ret.ptr24 = inttoptr i64 %r.nat23 to ptr, !dbg !34
  ret ptr %ret.ptr24, !dbg !34

else19:                                           ; preds = %match.arm3
  br label %merge20, !dbg !34

merge20:                                          ; preds = %else19
  %a.ptr25 = inttoptr i64 %r.nat to ptr, !dbg !33
  %call26 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !33
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !33
  %ret.ptr28 = inttoptr i64 %r.nat27 to ptr, !dbg !33
  ret ptr %ret.ptr28, !dbg !33

match.arm29:                                      ; preds = %match.next9
  %subj.ptr236 = inttoptr i64 %v.i64 to ptr, !dbg !33
  %pay.ptr37 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr236, i32 0, i32 1, !dbg !33
  %payload38 = load i64, ptr %pay.ptr37, align 8, !dbg !33
  %call39 = call i64 @GenericTypeExpr.__field_get_name(i64 %payload38), !dbg !35
  %gname = alloca i64, align 8, !dbg !35
  store i64 %call39, ptr %gname, align 8, !dbg !35
    #dbg_declare(ptr %gname, !12, !DIExpression(), !36)
  %a.ptr40 = inttoptr i64 %call39 to ptr, !dbg !37
  %call41 = call i64 @strlen(ptr %a.ptr40), !dbg !37
  %glen = alloca i64, align 8, !dbg !37
  store i64 %call41, ptr %glen, align 8, !dbg !37
    #dbg_declare(ptr %glen, !13, !DIExpression(), !38)
  %eq42 = icmp eq i64 %call41, 0, !dbg !37
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !37
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !37
  br i1 %cond44, label %then45, label %else46, !dbg !37

match.next35:                                     ; preds = %match.next9
  br label %match.arm86, !dbg !39

then45:                                           ; preds = %match.arm29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !40

else46:                                           ; preds = %match.arm29
  br label %merge47, !dbg !40

merge47:                                          ; preds = %else46
  %call48 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload38), !dbg !41
  %args = alloca i64, align 8, !dbg !41
  store i64 %call48, ptr %args, align 8, !dbg !41
    #dbg_declare(ptr %args, !14, !DIExpression(), !42)
  %call49 = call i64 @List.len(i64 %call48), !dbg !43
  %ac = alloca i64, align 8, !dbg !43
  store i64 %call49, ptr %ac, align 8, !dbg !43
    #dbg_declare(ptr %ac, !15, !DIExpression(), !44)
  %eq50 = icmp eq i64 %call49, 0, !dbg !43
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !43
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !43
  br i1 %cond52, label %then53, label %else54, !dbg !43

then53:                                           ; preds = %merge47
  %ret.ptr56 = inttoptr i64 %call39 to ptr, !dbg !45
  ret ptr %ret.ptr56, !dbg !45

else54:                                           ; preds = %merge47
  br label %merge55, !dbg !45

merge55:                                          ; preds = %else54
  %inner57 = alloca ptr, align 8, !dbg !46
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %inner57, align 8, !dbg !46
    #dbg_declare(ptr %inner57, !16, !DIExpression(), !47)
  %i = alloca i64, align 8, !dbg !48
  store i64 0, ptr %i, align 8, !dbg !48
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %for.inc, %merge55
  %i58 = load i64, ptr %i, align 8, !dbg !48
  %cmp = icmp slt i64 %i58, %call49, !dbg !48
  br i1 %cmp, label %for.body, label %for.end, !dbg !48

for.body:                                         ; preds = %for.cond
  %i59 = load i64, ptr %i, align 8, !dbg !49
  %idx = call i64 @List.__index(i64 %call48, i64 %i59), !dbg !49
  %ai = alloca i64, align 8, !dbg !49
  store i64 %idx, ptr %ai, align 8, !dbg !49
    #dbg_declare(ptr %ai, !17, !DIExpression(), !50)
  %a.ptr60 = inttoptr i64 %idx to ptr, !dbg !51
  %call61 = call ptr @type_expr_str(ptr %a.ptr60), !dbg !51
  %r.nat62 = ptrtoint ptr %call61 to i64, !dbg !51
  %s = alloca i64, align 8, !dbg !51
  store i64 %r.nat62, ptr %s, align 8, !dbg !51
    #dbg_declare(ptr %s, !18, !DIExpression(), !52)
  %i63 = load i64, ptr %i, align 8, !dbg !51
  %eq64 = icmp eq i64 %i63, 0, !dbg !51
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !51
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !51
  br i1 %cond66, label %then67, label %else68, !dbg !51

for.inc:                                          ; preds = %merge69
  %i.cur = load i64, ptr %i, align 8, !dbg !53
  %i.next = add i64 %i.cur, 1, !dbg !53
  store i64 %i.next, ptr %i, align 8, !dbg !53
  br label %for.cond, !dbg !53

for.end:                                          ; preds = %for.cond
  %inner76 = load ptr, ptr %inner57, align 8, !dbg !39
  %v.i6477 = ptrtoint ptr %inner76 to i64, !dbg !39
  %a.ptr78 = inttoptr i64 %v.i6477 to ptr, !dbg !39
  %call79 = call ptr @vela_str_concat3(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !39
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !39
  %a.ptr81 = inttoptr i64 %call39 to ptr, !dbg !39
  %a.ptr82 = inttoptr i64 %r.nat80 to ptr, !dbg !39
  %call83 = call ptr @vela_str_concat3(ptr %a.ptr81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), ptr %a.ptr82), !dbg !39
  %r.nat84 = ptrtoint ptr %call83 to i64, !dbg !39
  %ret.ptr85 = inttoptr i64 %r.nat84 to ptr, !dbg !39
  ret ptr %ret.ptr85, !dbg !39

then67:                                           ; preds = %for.body
  store i64 %r.nat62, ptr %inner57, align 8, !dbg !54
  br label %merge69, !dbg !54

else68:                                           ; preds = %for.body
  %inner70 = load ptr, ptr %inner57, align 8, !dbg !53
  %v.i6471 = ptrtoint ptr %inner70 to i64, !dbg !53
  %a.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !53
  %a.ptr73 = inttoptr i64 %r.nat62 to ptr, !dbg !53
  %call74 = call ptr @vela_str_concat3(ptr %a.ptr72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), ptr %a.ptr73), !dbg !53
  %r.nat75 = ptrtoint ptr %call74 to i64, !dbg !53
  store i64 %r.nat75, ptr %inner57, align 8, !dbg !53
  br label %merge69, !dbg !53

merge69:                                          ; preds = %else68, %then67
  %ifval = phi i64 [ %r.nat62, %then67 ], [ %r.nat75, %else68 ], !dbg !53
  br label %for.inc, !dbg !53

match.arm86:                                      ; preds = %match.next35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !19
}

declare ptr @TypeExpr.Named(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare ptr @TypeExpr.Ref(i64)

declare i64 @RefTypeExpr.__field_get_elem(i64)

declare i64 @RefTypeExpr.__field_get_mutable(i64)

declare ptr @TypeExpr.Generic(i64)

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @GenericTypeExpr.__field_get_type_args(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal ptr @fn_ret_str(ptr %0) !dbg !55 {
entry:
  %d = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %d, align 8, !dbg !20
  %d1 = load i64, ptr %d, align 8, !dbg !20
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !20
  %fget = call i64 @FnDecl.__field_get_ret_type(ptr %xm.ptr), !dbg !20
  %match.res = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res, align 8, !dbg !20
  %tag = and i64 %fget, 255, !dbg !20
  %tag.val = call i64 @Option.Some(), !dbg !20
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !20
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !20

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !56
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !57

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !20
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !58
  %call = call ptr @type_expr_str(ptr %a.ptr), !dbg !58
  %r.nat = ptrtoint ptr %call to i64, !dbg !58
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !58
  ret ptr %ret.ptr, !dbg !58

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @Option.None(), !dbg !58
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !58
  br i1 %match.cmp4, label %match.arm2, label %match.end, !dbg !58

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !56
}

declare i64 @FnDecl.__field_get_ret_type(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define internal ptr @u64_to_decimal(i64 %0) !dbg !59 {
entry:
  %n = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %n, align 8, !dbg !57
  %n1 = load i64, ptr %n, align 8, !dbg !60
  %call = call ptr @__vela_i64_to_string(i64 %n1), !dbg !60
  %r.nat = ptrtoint ptr %call to i64, !dbg !60
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !60
  ret ptr %ret.ptr, !dbg !60
}

define internal void @push_str(ptr %0, ptr %1) !dbg !61 {
entry:
  %out = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %out, align 8, !dbg !60
  %s = alloca ptr, align 8, !dbg !60
  store ptr %1, ptr %s, align 8, !dbg !60
  %out1 = load i64, ptr %out, align 8, !dbg !60
  %s2 = load ptr, ptr %s, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !60
  %call = call i64 @List.push(i64 %out1, i64 %v.i64), !dbg !60
  ret void, !dbg !60
}

declare i64 @List.push(i64, i64)

define internal void @emit_fn_record(ptr %0, ptr %1, ptr %2) !dbg !62 {
entry:
  %out = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %out, align 8, !dbg !60
  %fn_name = alloca ptr, align 8, !dbg !60
  store ptr %1, ptr %fn_name, align 8, !dbg !60
  %d = alloca ptr, align 8, !dbg !60
  store ptr %2, ptr %d, align 8, !dbg !60
  %call = call ptr @fmt_tab_str(), !dbg !69
  %r.nat = ptrtoint ptr %call to i64, !dbg !69
  %tab = alloca i64, align 8, !dbg !69
  store i64 %r.nat, ptr %tab, align 8, !dbg !69
    #dbg_declare(ptr %tab, !64, !DIExpression(), !70)
  %call1 = call ptr @fmt_newline_str(), !dbg !71
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !71
  %nl = alloca i64, align 8, !dbg !71
  store i64 %r.nat2, ptr %nl, align 8, !dbg !71
    #dbg_declare(ptr %nl, !65, !DIExpression(), !72)
  %out3 = load i64, ptr %out, align 8, !dbg !71
  %a.ptr = inttoptr i64 %out3 to ptr, !dbg !71
  call void @push_str(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !71
  %out4 = load i64, ptr %out, align 8, !dbg !71
  %a.ptr5 = inttoptr i64 %out4 to ptr, !dbg !71
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !71
  call void @push_str(ptr %a.ptr5, ptr %a.ptr6), !dbg !71
  %out7 = load i64, ptr %out, align 8, !dbg !71
  %fn_name8 = load ptr, ptr %fn_name, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %fn_name8 to i64, !dbg !71
  %a.ptr9 = inttoptr i64 %out7 to ptr, !dbg !71
  %a.ptr10 = inttoptr i64 %v.i64 to ptr, !dbg !71
  call void @push_str(ptr %a.ptr9, ptr %a.ptr10), !dbg !71
  %out11 = load i64, ptr %out, align 8, !dbg !71
  %a.ptr12 = inttoptr i64 %out11 to ptr, !dbg !71
  %a.ptr13 = inttoptr i64 %r.nat to ptr, !dbg !71
  call void @push_str(ptr %a.ptr12, ptr %a.ptr13), !dbg !71
  %out14 = load i64, ptr %out, align 8, !dbg !71
  %d15 = load i64, ptr %d, align 8, !dbg !71
  %a.ptr16 = inttoptr i64 %d15 to ptr, !dbg !71
  %call17 = call ptr @fn_ret_str(ptr %a.ptr16), !dbg !71
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !71
  %a.ptr19 = inttoptr i64 %out14 to ptr, !dbg !71
  %a.ptr20 = inttoptr i64 %r.nat18 to ptr, !dbg !71
  call void @push_str(ptr %a.ptr19, ptr %a.ptr20), !dbg !71
  %d21 = load i64, ptr %d, align 8, !dbg !73
  %xm.ptr = inttoptr i64 %d21 to ptr, !dbg !73
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !73
  %params = alloca i64, align 8, !dbg !73
  store i64 %fget, ptr %params, align 8, !dbg !73
    #dbg_declare(ptr %params, !66, !DIExpression(), !74)
  %call22 = call i64 @List.len(i64 %fget), !dbg !75
  %pc = alloca i64, align 8, !dbg !75
  store i64 %call22, ptr %pc, align 8, !dbg !75
    #dbg_declare(ptr %pc, !67, !DIExpression(), !76)
  %i = alloca i64, align 8, !dbg !77
  store i64 0, ptr %i, align 8, !dbg !77
  br label %for.cond, !dbg !77

for.cond:                                         ; preds = %for.inc, %entry
  %i23 = load i64, ptr %i, align 8, !dbg !77
  %cmp = icmp slt i64 %i23, %call22, !dbg !77
  br i1 %cmp, label %for.body, label %for.end, !dbg !77

for.body:                                         ; preds = %for.cond
  %out24 = load i64, ptr %out, align 8, !dbg !77
  %a.ptr25 = inttoptr i64 %out24 to ptr, !dbg !77
  %a.ptr26 = inttoptr i64 %r.nat to ptr, !dbg !77
  call void @push_str(ptr %a.ptr25, ptr %a.ptr26), !dbg !77
  %i27 = load i64, ptr %i, align 8, !dbg !78
  %idx = call i64 @List.__index(i64 %fget, i64 %i27), !dbg !78
  %call28 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !78
  %pte = alloca i64, align 8, !dbg !78
  store i64 %call28, ptr %pte, align 8, !dbg !78
    #dbg_declare(ptr %pte, !68, !DIExpression(), !79)
  %out29 = load i64, ptr %out, align 8, !dbg !78
  %a.ptr30 = inttoptr i64 %call28 to ptr, !dbg !78
  %call31 = call ptr @type_expr_str(ptr %a.ptr30), !dbg !78
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !78
  %a.ptr33 = inttoptr i64 %out29 to ptr, !dbg !78
  %a.ptr34 = inttoptr i64 %r.nat32 to ptr, !dbg !78
  call void @push_str(ptr %a.ptr33, ptr %a.ptr34), !dbg !78
  br label %for.inc, !dbg !78

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !78
  %i.next = add i64 %i.cur, 1, !dbg !78
  store i64 %i.next, ptr %i, align 8, !dbg !78
  br label %for.cond, !dbg !78

for.end:                                          ; preds = %for.cond
  %out35 = load i64, ptr %out, align 8, !dbg !78
  %a.ptr36 = inttoptr i64 %out35 to ptr, !dbg !78
  %a.ptr37 = inttoptr i64 %r.nat2 to ptr, !dbg !78
  call void @push_str(ptr %a.ptr36, ptr %a.ptr37), !dbg !78
  ret void, !dbg !78
}

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @Param.__field_get_type_expr(i64)

define internal void @emit_struct_record(ptr %0, ptr %1) !dbg !80 {
entry:
  %out = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %out, align 8, !dbg !78
  %sd = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %sd, align 8, !dbg !78
  %call = call ptr @fmt_tab_str(), !dbg !88
  %r.nat = ptrtoint ptr %call to i64, !dbg !88
  %tab = alloca i64, align 8, !dbg !88
  store i64 %r.nat, ptr %tab, align 8, !dbg !88
    #dbg_declare(ptr %tab, !82, !DIExpression(), !89)
  %call1 = call ptr @fmt_newline_str(), !dbg !90
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !90
  %nl = alloca i64, align 8, !dbg !90
  store i64 %r.nat2, ptr %nl, align 8, !dbg !90
    #dbg_declare(ptr %nl, !83, !DIExpression(), !91)
  %out3 = load i64, ptr %out, align 8, !dbg !90
  %a.ptr = inttoptr i64 %out3 to ptr, !dbg !90
  call void @push_str(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %out4 = load i64, ptr %out, align 8, !dbg !90
  %a.ptr5 = inttoptr i64 %out4 to ptr, !dbg !90
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !90
  call void @push_str(ptr %a.ptr5, ptr %a.ptr6), !dbg !90
  %out7 = load i64, ptr %out, align 8, !dbg !90
  %sd8 = load i64, ptr %sd, align 8, !dbg !90
  %xm.ptr = inttoptr i64 %sd8 to ptr, !dbg !90
  %fget = call i64 @StructDecl.__field_get_name(ptr %xm.ptr), !dbg !90
  %a.ptr9 = inttoptr i64 %out7 to ptr, !dbg !90
  %a.ptr10 = inttoptr i64 %fget to ptr, !dbg !90
  call void @push_str(ptr %a.ptr9, ptr %a.ptr10), !dbg !90
  %sd11 = load i64, ptr %sd, align 8, !dbg !92
  %xm.ptr12 = inttoptr i64 %sd11 to ptr, !dbg !92
  %fget13 = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr12), !dbg !92
  %fields = alloca i64, align 8, !dbg !92
  store i64 %fget13, ptr %fields, align 8, !dbg !92
    #dbg_declare(ptr %fields, !84, !DIExpression(), !93)
  %call14 = call i64 @List.len(i64 %fget13), !dbg !94
  %fc = alloca i64, align 8, !dbg !94
  store i64 %call14, ptr %fc, align 8, !dbg !94
    #dbg_declare(ptr %fc, !85, !DIExpression(), !95)
  %i = alloca i64, align 8, !dbg !96
  store i64 0, ptr %i, align 8, !dbg !96
  br label %for.cond, !dbg !96

for.cond:                                         ; preds = %for.inc, %entry
  %i15 = load i64, ptr %i, align 8, !dbg !96
  %cmp = icmp slt i64 %i15, %call14, !dbg !96
  br i1 %cmp, label %for.body, label %for.end, !dbg !96

for.body:                                         ; preds = %for.cond
  %out16 = load i64, ptr %out, align 8, !dbg !96
  %a.ptr17 = inttoptr i64 %out16 to ptr, !dbg !96
  %a.ptr18 = inttoptr i64 %r.nat to ptr, !dbg !96
  call void @push_str(ptr %a.ptr17, ptr %a.ptr18), !dbg !96
  %i19 = load i64, ptr %i, align 8, !dbg !97
  %idx = call i64 @List.__index(i64 %fget13, i64 %i19), !dbg !97
  %call20 = call i64 @FieldDecl.__field_get_name(i64 %idx), !dbg !97
  %fname = alloca i64, align 8, !dbg !97
  store i64 %call20, ptr %fname, align 8, !dbg !97
    #dbg_declare(ptr %fname, !86, !DIExpression(), !98)
  %i21 = load i64, ptr %i, align 8, !dbg !99
  %idx22 = call i64 @List.__index(i64 %fget13, i64 %i21), !dbg !99
  %call23 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx22), !dbg !99
  %fte = alloca i64, align 8, !dbg !99
  store i64 %call23, ptr %fte, align 8, !dbg !99
    #dbg_declare(ptr %fte, !87, !DIExpression(), !100)
  %out24 = load i64, ptr %out, align 8, !dbg !99
  %a.ptr25 = inttoptr i64 %out24 to ptr, !dbg !99
  %a.ptr26 = inttoptr i64 %call20 to ptr, !dbg !99
  call void @push_str(ptr %a.ptr25, ptr %a.ptr26), !dbg !99
  %out27 = load i64, ptr %out, align 8, !dbg !99
  %a.ptr28 = inttoptr i64 %out27 to ptr, !dbg !99
  call void @push_str(ptr %a.ptr28, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !99
  %out29 = load i64, ptr %out, align 8, !dbg !99
  %a.ptr30 = inttoptr i64 %call23 to ptr, !dbg !99
  %call31 = call ptr @type_expr_str(ptr %a.ptr30), !dbg !99
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !99
  %a.ptr33 = inttoptr i64 %out29 to ptr, !dbg !99
  %a.ptr34 = inttoptr i64 %r.nat32 to ptr, !dbg !99
  call void @push_str(ptr %a.ptr33, ptr %a.ptr34), !dbg !99
  br label %for.inc, !dbg !99

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !99
  %i.next = add i64 %i.cur, 1, !dbg !99
  store i64 %i.next, ptr %i, align 8, !dbg !99
  br label %for.cond, !dbg !99

for.end:                                          ; preds = %for.cond
  %out35 = load i64, ptr %out, align 8, !dbg !99
  %a.ptr36 = inttoptr i64 %out35 to ptr, !dbg !99
  %a.ptr37 = inttoptr i64 %r.nat2 to ptr, !dbg !99
  call void @push_str(ptr %a.ptr36, ptr %a.ptr37), !dbg !99
  ret void, !dbg !99
}

declare i64 @StructDecl.__field_get_name(i64)

declare i64 @StructDecl.__field_get_fields(i64)

declare i64 @FieldDecl.__field_get_name(i64)

declare i64 @FieldDecl.__field_get_type_expr(i64)

define internal void @emit_enum_record(ptr %0, ptr %1) !dbg !101 {
entry:
  %out = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %out, align 8, !dbg !99
  %ed = alloca ptr, align 8, !dbg !99
  store ptr %1, ptr %ed, align 8, !dbg !99
  %call = call ptr @fmt_tab_str(), !dbg !108
  %r.nat = ptrtoint ptr %call to i64, !dbg !108
  %tab = alloca i64, align 8, !dbg !108
  store i64 %r.nat, ptr %tab, align 8, !dbg !108
    #dbg_declare(ptr %tab, !103, !DIExpression(), !109)
  %call1 = call ptr @fmt_newline_str(), !dbg !110
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !110
  %nl = alloca i64, align 8, !dbg !110
  store i64 %r.nat2, ptr %nl, align 8, !dbg !110
    #dbg_declare(ptr %nl, !104, !DIExpression(), !111)
  %out3 = load i64, ptr %out, align 8, !dbg !110
  %a.ptr = inttoptr i64 %out3 to ptr, !dbg !110
  call void @push_str(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !110
  %out4 = load i64, ptr %out, align 8, !dbg !110
  %a.ptr5 = inttoptr i64 %out4 to ptr, !dbg !110
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !110
  call void @push_str(ptr %a.ptr5, ptr %a.ptr6), !dbg !110
  %out7 = load i64, ptr %out, align 8, !dbg !110
  %ed8 = load i64, ptr %ed, align 8, !dbg !110
  %xm.ptr = inttoptr i64 %ed8 to ptr, !dbg !110
  %fget = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr), !dbg !110
  %a.ptr9 = inttoptr i64 %out7 to ptr, !dbg !110
  %a.ptr10 = inttoptr i64 %fget to ptr, !dbg !110
  call void @push_str(ptr %a.ptr9, ptr %a.ptr10), !dbg !110
  %ed11 = load i64, ptr %ed, align 8, !dbg !112
  %xm.ptr12 = inttoptr i64 %ed11 to ptr, !dbg !112
  %fget13 = call i64 @EnumDecl.__field_get_variants(ptr %xm.ptr12), !dbg !112
  %variants = alloca i64, align 8, !dbg !112
  store i64 %fget13, ptr %variants, align 8, !dbg !112
    #dbg_declare(ptr %variants, !105, !DIExpression(), !113)
  %call14 = call i64 @List.len(i64 %fget13), !dbg !114
  %vc = alloca i64, align 8, !dbg !114
  store i64 %call14, ptr %vc, align 8, !dbg !114
    #dbg_declare(ptr %vc, !106, !DIExpression(), !115)
  %i = alloca i64, align 8, !dbg !116
  store i64 0, ptr %i, align 8, !dbg !116
  br label %for.cond, !dbg !116

for.cond:                                         ; preds = %for.inc, %entry
  %i15 = load i64, ptr %i, align 8, !dbg !116
  %cmp = icmp slt i64 %i15, %call14, !dbg !116
  br i1 %cmp, label %for.body, label %for.end, !dbg !116

for.body:                                         ; preds = %for.cond
  %out16 = load i64, ptr %out, align 8, !dbg !116
  %a.ptr17 = inttoptr i64 %out16 to ptr, !dbg !116
  %a.ptr18 = inttoptr i64 %r.nat to ptr, !dbg !116
  call void @push_str(ptr %a.ptr17, ptr %a.ptr18), !dbg !116
  %i19 = load i64, ptr %i, align 8, !dbg !117
  %idx = call i64 @List.__index(i64 %fget13, i64 %i19), !dbg !117
  %call20 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !117
  %vname = alloca i64, align 8, !dbg !117
  store i64 %call20, ptr %vname, align 8, !dbg !117
    #dbg_declare(ptr %vname, !107, !DIExpression(), !118)
  %out21 = load i64, ptr %out, align 8, !dbg !117
  %a.ptr22 = inttoptr i64 %out21 to ptr, !dbg !117
  %a.ptr23 = inttoptr i64 %call20 to ptr, !dbg !117
  call void @push_str(ptr %a.ptr22, ptr %a.ptr23), !dbg !117
  %out24 = load i64, ptr %out, align 8, !dbg !117
  %a.ptr25 = inttoptr i64 %out24 to ptr, !dbg !117
  call void @push_str(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %out26 = load i64, ptr %out, align 8, !dbg !117
  %i27 = load i64, ptr %i, align 8, !dbg !117
  %call28 = call ptr @u64_to_decimal(i64 %i27), !dbg !117
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !117
  %a.ptr30 = inttoptr i64 %out26 to ptr, !dbg !117
  %a.ptr31 = inttoptr i64 %r.nat29 to ptr, !dbg !117
  call void @push_str(ptr %a.ptr30, ptr %a.ptr31), !dbg !117
  br label %for.inc, !dbg !117

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !117
  %i.next = add i64 %i.cur, 1, !dbg !117
  store i64 %i.next, ptr %i, align 8, !dbg !117
  br label %for.cond, !dbg !117

for.end:                                          ; preds = %for.cond
  %out32 = load i64, ptr %out, align 8, !dbg !117
  %a.ptr33 = inttoptr i64 %out32 to ptr, !dbg !117
  %a.ptr34 = inttoptr i64 %r.nat2 to ptr, !dbg !117
  call void @push_str(ptr %a.ptr33, ptr %a.ptr34), !dbg !117
  ret void, !dbg !117
}

declare i64 @EnumDecl.__field_get_name(i64)

declare i64 @EnumDecl.__field_get_variants(i64)

declare i64 @VariantDecl.__field_get_name(i64)

define internal ptr @build_pieces(ptr %0, i1 %1) !dbg !119 {
entry:
  %decls = alloca ptr, align 8, !dbg !117
  store ptr %0, ptr %decls, align 8, !dbg !117
  %is_bare_metal = alloca i64, align 8, !dbg !117
  %p.nat = zext i1 %1 to i64, !dbg !117
  store i64 %p.nat, ptr %is_bare_metal, align 8, !dbg !117
  %out = alloca i64, align 8, !dbg !137
  %call = call i64 @List.new(), !dbg !137
  store i64 %call, ptr %out, align 8, !dbg !137
    #dbg_declare(ptr %out, !121, !DIExpression(), !138)
  %call1 = call ptr @fmt_tab_str(), !dbg !139
  %r.nat = ptrtoint ptr %call1 to i64, !dbg !139
  %tab = alloca i64, align 8, !dbg !139
  store i64 %r.nat, ptr %tab, align 8, !dbg !139
    #dbg_declare(ptr %tab, !122, !DIExpression(), !140)
  %call2 = call ptr @fmt_newline_str(), !dbg !141
  %r.nat3 = ptrtoint ptr %call2 to i64, !dbg !141
  %nl = alloca i64, align 8, !dbg !141
  store i64 %r.nat3, ptr %nl, align 8, !dbg !141
    #dbg_declare(ptr %nl, !123, !DIExpression(), !142)
  %out4 = load i64, ptr %out, align 8, !dbg !141
  %a.ptr = inttoptr i64 %out4 to ptr, !dbg !141
  call void @push_str(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !141
  %out5 = load i64, ptr %out, align 8, !dbg !141
  %a.ptr6 = inttoptr i64 %out5 to ptr, !dbg !141
  %a.ptr7 = inttoptr i64 %r.nat3 to ptr, !dbg !141
  call void @push_str(ptr %a.ptr6, ptr %a.ptr7), !dbg !141
  %decls8 = load i64, ptr %decls, align 8, !dbg !143
  %call9 = call i64 @List.len(i64 %decls8), !dbg !143
  %n = alloca i64, align 8, !dbg !143
  store i64 %call9, ptr %n, align 8, !dbg !143
    #dbg_declare(ptr %n, !124, !DIExpression(), !144)
  %di = alloca i64, align 8, !dbg !145
  store i64 0, ptr %di, align 8, !dbg !145
  br label %for.cond, !dbg !145

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %di, align 8, !dbg !145
  %cmp = icmp slt i64 %i, %call9, !dbg !145
  br i1 %cmp, label %for.body, label %for.end, !dbg !145

for.body:                                         ; preds = %for.cond
  %decls10 = load i64, ptr %decls, align 8, !dbg !146
  %di11 = load i64, ptr %di, align 8, !dbg !146
  %idx = call i64 @List.__index(i64 %decls10, i64 %di11), !dbg !146
  %decl = alloca i64, align 8, !dbg !146
  store i64 %idx, ptr %decl, align 8, !dbg !146
    #dbg_declare(ptr %decl, !125, !DIExpression(), !147)
  %match.res = alloca i64, align 8, !dbg !146
  store i64 0, ptr %match.res, align 8, !dbg !146
  %is.null = icmp eq i64 %idx, 0, !dbg !146
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !146

for.inc:                                          ; preds = %match.end
  %i.cur118 = load i64, ptr %di, align 8, !dbg !148
  %i.next119 = add i64 %i.cur118, 1, !dbg !148
  store i64 %i.next119, ptr %di, align 8, !dbg !148
  br label %for.cond, !dbg !148

for.end:                                          ; preds = %for.cond
  %out120 = load i64, ptr %out, align 8, !dbg !149
  %ret.ptr = inttoptr i64 %out120 to ptr, !dbg !149
  ret ptr %ret.ptr, !dbg !149

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !146
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !146
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !146
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !146
  br label %tag.done, !dbg !146

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !146
  br label %tag.done, !dbg !146

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !146
  %ctor.ptr = call ptr @Decl.Fn(), !dbg !146
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !146
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !146
  %ctag = zext i8 %ctag.i8 to i64, !dbg !146
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !146
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !146

match.end:                                        ; preds = %match.arm117, %for.end98, %match.arm69, %for.end53, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !148
  br label %for.inc, !dbg !148

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !146
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !146
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !146
  %fn_name = alloca i64, align 8, !dbg !150
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !150
  %fget = call i64 @FnDecl.__field_get_name(ptr %xm.ptr), !dbg !150
  store i64 %fget, ptr %fn_name, align 8, !dbg !150
    #dbg_declare(ptr %fn_name, !126, !DIExpression(), !151)
  %fn_name12 = load i64, ptr %fn_name, align 8, !dbg !150
  %streq = call i64 @str_eq(i64 %fn_name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !150
  %and.l = trunc i64 %streq to i1, !dbg !150
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !150

match.next:                                       ; preds = %tag.done
  %ctor.ptr27 = call ptr @Decl.Struct(), !dbg !152
  %ctag.ptr28 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr27, i32 0, i32 0, !dbg !152
  %ctag.i829 = load i8, ptr %ctag.ptr28, align 1, !dbg !152
  %ctag30 = zext i8 %ctag.i829 to i64, !dbg !152
  %match.cmp31 = icmp eq i64 %tag, %ctag30, !dbg !152
  br i1 %match.cmp31, label %match.arm26, label %match.next32, !dbg !152

and.rhs:                                          ; preds = %match.arm
  %is_bare_metal13 = load i64, ptr %is_bare_metal, align 8, !dbg !150
  %not.cmp = icmp eq i64 %is_bare_metal13, 0, !dbg !150
  %not = zext i1 %not.cmp to i64, !dbg !150
  %and.r = trunc i64 %not to i1, !dbg !150
  br label %and.merge, !dbg !150

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %not, %and.rhs ], !dbg !150
  %and.l14 = trunc i64 %and to i1, !dbg !150
  br i1 %and.l14, label %and.rhs15, label %and.merge16, !dbg !150

and.rhs15:                                        ; preds = %and.merge
  %xm.ptr17 = inttoptr i64 %payload to ptr, !dbg !150
  %fget18 = call i64 @FnDecl.__field_get_has_body(ptr %xm.ptr17), !dbg !150
  %and.r19 = trunc i64 %fget18 to i1, !dbg !150
  br label %and.merge16, !dbg !150

and.merge16:                                      ; preds = %and.rhs15, %and.merge
  %and20 = phi i64 [ 0, %and.merge ], [ %fget18, %and.rhs15 ], !dbg !150
  %cond = trunc i64 %and20 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %and.merge16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !152
  br label %merge, !dbg !152

else:                                             ; preds = %and.merge16
  br label %merge, !dbg !152

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !152
  %out21 = load i64, ptr %out, align 8, !dbg !152
  %fn_name22 = load i64, ptr %fn_name, align 8, !dbg !152
  %a.ptr23 = inttoptr i64 %out21 to ptr, !dbg !152
  %a.ptr24 = inttoptr i64 %fn_name22 to ptr, !dbg !152
  %a.ptr25 = inttoptr i64 %payload to ptr, !dbg !152
  call void @emit_fn_record(ptr %a.ptr23, ptr %a.ptr24, ptr %a.ptr25), !dbg !152
  store i64 0, ptr %match.res, align 8, !dbg !152
  br label %match.end, !dbg !152

match.arm26:                                      ; preds = %match.next
  %subj.ptr233 = inttoptr i64 %idx to ptr, !dbg !152
  %pay.ptr34 = getelementptr inbounds nuw %Decl, ptr %subj.ptr233, i32 0, i32 1, !dbg !152
  %payload35 = load i64, ptr %pay.ptr34, align 8, !dbg !152
  %xm.ptr36 = inttoptr i64 %payload35 to ptr, !dbg !152
  %fget37 = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr36), !dbg !152
  %call38 = call i64 @List.len(i64 %fget37), !dbg !152
  %gt = icmp sgt i64 %call38, 0, !dbg !152
  %gt.i64 = zext i1 %gt to i64, !dbg !152
  %cond39 = trunc i64 %gt.i64 to i1, !dbg !152
  br i1 %cond39, label %then40, label %else41, !dbg !152

match.next32:                                     ; preds = %match.next
  %ctor.ptr70 = call ptr @Decl.Enum(), !dbg !153
  %ctag.ptr71 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr70, i32 0, i32 0, !dbg !153
  %ctag.i872 = load i8, ptr %ctag.ptr71, align 1, !dbg !153
  %ctag73 = zext i8 %ctag.i872 to i64, !dbg !153
  %match.cmp74 = icmp eq i64 %tag, %ctag73, !dbg !153
  br i1 %match.cmp74, label %match.arm69, label %match.next75, !dbg !153

then40:                                           ; preds = %match.arm26
  %out43 = load i64, ptr %out, align 8, !dbg !152
  %a.ptr44 = inttoptr i64 %out43 to ptr, !dbg !152
  %a.ptr45 = inttoptr i64 %payload35 to ptr, !dbg !152
  call void @emit_struct_record(ptr %a.ptr44, ptr %a.ptr45), !dbg !152
  br label %merge42, !dbg !152

else41:                                           ; preds = %match.arm26
  br label %merge42, !dbg !152

merge42:                                          ; preds = %else41, %then40
  %ifval46 = phi i64 [ 0, %then40 ], [ 0, %else41 ], !dbg !152
  %xm.ptr47 = inttoptr i64 %payload35 to ptr, !dbg !154
  %fget48 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr47), !dbg !154
  %smethods = alloca i64, align 8, !dbg !154
  store i64 %fget48, ptr %smethods, align 8, !dbg !154
    #dbg_declare(ptr %smethods, !127, !DIExpression(), !155)
  %call49 = call i64 @List.len(i64 %fget48), !dbg !156
  %smc = alloca i64, align 8, !dbg !156
  store i64 %call49, ptr %smc, align 8, !dbg !156
    #dbg_declare(ptr %smc, !128, !DIExpression(), !157)
  %smi = alloca i64, align 8, !dbg !158
  store i64 0, ptr %smi, align 8, !dbg !158
  br label %for.cond50, !dbg !158

for.cond50:                                       ; preds = %for.inc52, %merge42
  %i54 = load i64, ptr %smi, align 8, !dbg !158
  %cmp55 = icmp slt i64 %i54, %call49, !dbg !158
  br i1 %cmp55, label %for.body51, label %for.end53, !dbg !158

for.body51:                                       ; preds = %for.cond50
  %smi56 = load i64, ptr %smi, align 8, !dbg !159
  %idx57 = call i64 @List.__index(i64 %fget48, i64 %smi56), !dbg !159
  %sm = alloca i64, align 8, !dbg !159
  store i64 %idx57, ptr %sm, align 8, !dbg !159
    #dbg_declare(ptr %sm, !129, !DIExpression(), !160)
  %call58 = call i64 @FnDecl.__field_get_name(i64 %idx57), !dbg !161
  %sm_name = alloca i64, align 8, !dbg !161
  store i64 %call58, ptr %sm_name, align 8, !dbg !161
    #dbg_declare(ptr %sm_name, !130, !DIExpression(), !162)
  %xm.ptr59 = inttoptr i64 %payload35 to ptr, !dbg !153
  %fget60 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr59), !dbg !153
  %a.ptr61 = inttoptr i64 %fget60 to ptr, !dbg !153
  %a.ptr62 = inttoptr i64 %call58 to ptr, !dbg !153
  %call63 = call ptr @vela_str_concat3(ptr %a.ptr61, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), ptr %a.ptr62), !dbg !153
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !153
  %composite = alloca i64, align 8, !dbg !153
  store i64 %r.nat64, ptr %composite, align 8, !dbg !153
    #dbg_declare(ptr %composite, !131, !DIExpression(), !163)
  %out65 = load i64, ptr %out, align 8, !dbg !153
  %a.ptr66 = inttoptr i64 %out65 to ptr, !dbg !153
  %a.ptr67 = inttoptr i64 %r.nat64 to ptr, !dbg !153
  %a.ptr68 = inttoptr i64 %idx57 to ptr, !dbg !153
  call void @emit_fn_record(ptr %a.ptr66, ptr %a.ptr67, ptr %a.ptr68), !dbg !153
  br label %for.inc52, !dbg !153

for.inc52:                                        ; preds = %for.body51
  %i.cur = load i64, ptr %smi, align 8, !dbg !153
  %i.next = add i64 %i.cur, 1, !dbg !153
  store i64 %i.next, ptr %smi, align 8, !dbg !153
  br label %for.cond50, !dbg !153

for.end53:                                        ; preds = %for.cond50
  br label %match.end, !dbg !153

match.arm69:                                      ; preds = %match.next32
  %subj.ptr276 = inttoptr i64 %idx to ptr, !dbg !153
  %pay.ptr77 = getelementptr inbounds nuw %Decl, ptr %subj.ptr276, i32 0, i32 1, !dbg !153
  %payload78 = load i64, ptr %pay.ptr77, align 8, !dbg !153
  %out79 = load i64, ptr %out, align 8, !dbg !153
  %a.ptr80 = inttoptr i64 %out79 to ptr, !dbg !153
  %a.ptr81 = inttoptr i64 %payload78 to ptr, !dbg !153
  call void @emit_enum_record(ptr %a.ptr80, ptr %a.ptr81), !dbg !153
  store i64 0, ptr %match.res, align 8, !dbg !153
  br label %match.end, !dbg !153

match.next75:                                     ; preds = %match.next32
  %ctor.ptr83 = call ptr @Decl.Impl(), !dbg !153
  %ctag.ptr84 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr83, i32 0, i32 0, !dbg !153
  %ctag.i885 = load i8, ptr %ctag.ptr84, align 1, !dbg !153
  %ctag86 = zext i8 %ctag.i885 to i64, !dbg !153
  %match.cmp87 = icmp eq i64 %tag, %ctag86, !dbg !153
  br i1 %match.cmp87, label %match.arm82, label %match.next88, !dbg !153

match.arm82:                                      ; preds = %match.next75
  %subj.ptr289 = inttoptr i64 %idx to ptr, !dbg !153
  %pay.ptr90 = getelementptr inbounds nuw %Decl, ptr %subj.ptr289, i32 0, i32 1, !dbg !153
  %payload91 = load i64, ptr %pay.ptr90, align 8, !dbg !153
  %xm.ptr92 = inttoptr i64 %payload91 to ptr, !dbg !164
  %fget93 = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr92), !dbg !164
  %methods = alloca i64, align 8, !dbg !164
  store i64 %fget93, ptr %methods, align 8, !dbg !164
    #dbg_declare(ptr %methods, !132, !DIExpression(), !165)
  %call94 = call i64 @List.len(i64 %fget93), !dbg !166
  %mc = alloca i64, align 8, !dbg !166
  store i64 %call94, ptr %mc, align 8, !dbg !166
    #dbg_declare(ptr %mc, !133, !DIExpression(), !167)
  %mi = alloca i64, align 8, !dbg !168
  store i64 0, ptr %mi, align 8, !dbg !168
  br label %for.cond95, !dbg !168

match.next88:                                     ; preds = %match.next75
  br label %match.arm117, !dbg !148

for.cond95:                                       ; preds = %for.inc97, %match.arm82
  %i99 = load i64, ptr %mi, align 8, !dbg !168
  %cmp100 = icmp slt i64 %i99, %call94, !dbg !168
  br i1 %cmp100, label %for.body96, label %for.end98, !dbg !168

for.body96:                                       ; preds = %for.cond95
  %mi101 = load i64, ptr %mi, align 8, !dbg !169
  %idx102 = call i64 @List.__index(i64 %fget93, i64 %mi101), !dbg !169
  %m = alloca i64, align 8, !dbg !169
  store i64 %idx102, ptr %m, align 8, !dbg !169
    #dbg_declare(ptr %m, !134, !DIExpression(), !170)
  %call103 = call i64 @FnDecl.__field_get_name(i64 %idx102), !dbg !171
  %m_name = alloca i64, align 8, !dbg !171
  store i64 %call103, ptr %m_name, align 8, !dbg !171
    #dbg_declare(ptr %m_name, !135, !DIExpression(), !172)
  %xm.ptr104 = inttoptr i64 %payload91 to ptr, !dbg !148
  %fget105 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr104), !dbg !148
  %a.ptr106 = inttoptr i64 %fget105 to ptr, !dbg !148
  %a.ptr107 = inttoptr i64 %call103 to ptr, !dbg !148
  %call108 = call ptr @vela_str_concat3(ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr107), !dbg !148
  %r.nat109 = ptrtoint ptr %call108 to i64, !dbg !148
  %composite110 = alloca i64, align 8, !dbg !148
  store i64 %r.nat109, ptr %composite110, align 8, !dbg !148
    #dbg_declare(ptr %composite110, !136, !DIExpression(), !173)
  %out111 = load i64, ptr %out, align 8, !dbg !148
  %a.ptr112 = inttoptr i64 %out111 to ptr, !dbg !148
  %a.ptr113 = inttoptr i64 %r.nat109 to ptr, !dbg !148
  %a.ptr114 = inttoptr i64 %idx102 to ptr, !dbg !148
  call void @emit_fn_record(ptr %a.ptr112, ptr %a.ptr113, ptr %a.ptr114), !dbg !148
  br label %for.inc97, !dbg !148

for.inc97:                                        ; preds = %for.body96
  %i.cur115 = load i64, ptr %mi, align 8, !dbg !148
  %i.next116 = add i64 %i.cur115, 1, !dbg !148
  store i64 %i.next116, ptr %mi, align 8, !dbg !148
  br label %for.cond95, !dbg !148

for.end98:                                        ; preds = %for.cond95
  br label %match.end, !dbg !148

match.arm117:                                     ; preds = %match.next88
  br label %match.end, !dbg !148
}

declare i64 @List.new()

declare ptr @Decl.Fn(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @FnDecl.__field_get_has_body(i64)

declare ptr @Decl.Struct(i64)

declare i64 @StructDecl.__field_get_methods(i64)

declare ptr @Decl.Enum(i64)

declare ptr @Decl.Impl(i64)

declare i64 @ImplDecl.__field_get_methods(i64)

declare i64 @ImplDecl.__field_get_type_name(i64)

define internal i1 @write_pieces(ptr %0, ptr %1) !dbg !174 {
entry:
  %out_path = alloca ptr, align 8, !dbg !149
  store ptr %0, ptr %out_path, align 8, !dbg !149
  %pieces = alloca ptr, align 8, !dbg !149
  store ptr %1, ptr %pieces, align 8, !dbg !149
  %out_path1 = load ptr, ptr %out_path, align 8, !dbg !182
  %v.i64 = ptrtoint ptr %out_path1 to i64, !dbg !182
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !182
  %call = call i32 @mod_create_file(ptr %a.ptr), !dbg !182
  %p.nat = sext i32 %call to i64, !dbg !182
  %fd = alloca i64, align 8, !dbg !182
  store i64 %p.nat, ptr %fd, align 8, !dbg !182
    #dbg_declare(ptr %fd, !176, !DIExpression(), !183)
  %lt = icmp slt i64 %p.nat, 0, !dbg !182
  %lt.i64 = zext i1 %lt to i64, !dbg !182
  %cond = trunc i64 %lt.i64 to i1, !dbg !182
  br i1 %cond, label %then, label %else, !dbg !182

then:                                             ; preds = %entry
  ret i1 false, !dbg !184

else:                                             ; preds = %entry
  br label %merge, !dbg !184

merge:                                            ; preds = %else
  %pieces2 = load i64, ptr %pieces, align 8, !dbg !185
  %call3 = call i64 @List.len(i64 %pieces2), !dbg !185
  %n = alloca i64, align 8, !dbg !185
  store i64 %call3, ptr %n, align 8, !dbg !185
    #dbg_declare(ptr %n, !177, !DIExpression(), !186)
  %i = alloca i64, align 8, !dbg !187
  store i64 0, ptr %i, align 8, !dbg !187
  br label %for.cond, !dbg !187

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !187
  %cmp = icmp slt i64 %i4, %call3, !dbg !187
  br i1 %cmp, label %for.body, label %for.end, !dbg !187

for.body:                                         ; preds = %for.cond
  %pieces5 = load i64, ptr %pieces, align 8, !dbg !188
  %i6 = load i64, ptr %i, align 8, !dbg !188
  %idx = call i64 @List.__index(i64 %pieces5, i64 %i6), !dbg !188
  %piece = alloca i64, align 8, !dbg !188
  store i64 %idx, ptr %piece, align 8, !dbg !188
    #dbg_declare(ptr %piece, !178, !DIExpression(), !189)
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !190
  %call8 = call i64 @__libc_strlen(ptr %a.ptr7), !dbg !190
  %plen = alloca i64, align 8, !dbg !190
  store i64 %call8, ptr %plen, align 8, !dbg !190
    #dbg_declare(ptr %plen, !179, !DIExpression(), !191)
  %eq = icmp eq i64 %call8, 0, !dbg !190
  %eq.i64 = zext i1 %eq to i64, !dbg !190
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !190
  br i1 %cond9, label %then10, label %else11, !dbg !190

for.inc:                                          ; preds = %while.end
  %i.cur = load i64, ptr %i, align 8, !dbg !192
  %i.next = add i64 %i.cur, 1, !dbg !192
  store i64 %i.next, ptr %i, align 8, !dbg !192
  br label %for.cond, !dbg !192

for.end:                                          ; preds = %for.cond
  %a.i3228 = trunc i64 %p.nat to i32, !dbg !192
  %call29 = call i32 @__libc_close(i32 %a.i3228), !dbg !192
  %p.nat30 = sext i32 %call29 to i64, !dbg !192
  ret i1 true, !dbg !193

then10:                                           ; preds = %for.body
  br label %merge12, !dbg !194

else11:                                           ; preds = %for.body
  br label %merge12, !dbg !194

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ 0, %then10 ], [ 0, %else11 ], !dbg !194
  %total = alloca i64, align 8, !dbg !195
  store i64 0, ptr %total, align 8, !dbg !195
    #dbg_declare(ptr %total, !180, !DIExpression(), !196)
  br label %while.cond, !dbg !197

while.cond:                                       ; preds = %merge23, %merge12
  %total13 = load i64, ptr %total, align 8, !dbg !197
  %lt14 = icmp slt i64 %total13, %call8, !dbg !197
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !197
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !197
  br i1 %cond16, label %while.body, label %while.end, !dbg !197

while.body:                                       ; preds = %while.cond
  %total17 = load i64, ptr %total, align 8, !dbg !198
  %concat = call ptr @__vela_string_concat(i64 %idx, i64 %total17), !dbg !198
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !198
  %total18 = load i64, ptr %total, align 8, !dbg !198
  %sub = sub i64 %call8, %total18, !dbg !198
  %a.i32 = trunc i64 %p.nat to i32, !dbg !198
  %call19 = call i64 @__libc_write(i32 %a.i32, i64 %concat.i64, i64 %sub), !dbg !198
  %written = alloca i64, align 8, !dbg !198
  store i64 %call19, ptr %written, align 8, !dbg !198
    #dbg_declare(ptr %written, !181, !DIExpression(), !199)
  %le = icmp sle i64 %call19, 0, !dbg !198
  %le.i64 = zext i1 %le to i64, !dbg !198
  %cond20 = trunc i64 %le.i64 to i1, !dbg !198
  br i1 %cond20, label %then21, label %else22, !dbg !198

while.end:                                        ; preds = %while.cond
  br label %for.inc, !dbg !192

then21:                                           ; preds = %while.body
  %a.i3224 = trunc i64 %p.nat to i32, !dbg !198
  %call25 = call i32 @__libc_close(i32 %a.i3224), !dbg !198
  %p.nat26 = sext i32 %call25 to i64, !dbg !198
  ret i1 false, !dbg !200

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !200

merge23:                                          ; preds = %else22
  %total27 = load i64, ptr %total, align 8, !dbg !192
  %add = add i64 %total27, %call19, !dbg !192
  store i64 %add, ptr %total, align 8, !dbg !192
  br label %while.cond, !dbg !192
}

declare ptr @__vela_string_concat(ptr, ptr)

define i1 @emit_vlmeta(ptr %0, ptr %1, i1 %2) !dbg !201 {
entry:
  %decls = alloca ptr, align 8, !dbg !193
  store ptr %0, ptr %decls, align 8, !dbg !193
  %out_path = alloca ptr, align 8, !dbg !193
  store ptr %1, ptr %out_path, align 8, !dbg !193
  %is_bare_metal = alloca i64, align 8, !dbg !193
  %p.nat = zext i1 %2 to i64, !dbg !193
  store i64 %p.nat, ptr %is_bare_metal, align 8, !dbg !193
  %decls1 = load i64, ptr %decls, align 8, !dbg !205
  %is_bare_metal2 = load i64, ptr %is_bare_metal, align 8, !dbg !205
  %a.ptr = inttoptr i64 %decls1 to ptr, !dbg !205
  %a.i1 = trunc i64 %is_bare_metal2 to i1, !dbg !205
  %call = call ptr @build_pieces(ptr %a.ptr, i1 %a.i1), !dbg !205
  %r.nat = ptrtoint ptr %call to i64, !dbg !205
  %pieces = alloca i64, align 8, !dbg !205
  store i64 %r.nat, ptr %pieces, align 8, !dbg !205
    #dbg_declare(ptr %pieces, !203, !DIExpression(), !206)
  %out_path3 = load ptr, ptr %out_path, align 8, !dbg !207
  %v.i64 = ptrtoint ptr %out_path3 to i64, !dbg !207
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !207
  %a.ptr5 = inttoptr i64 %r.nat to ptr, !dbg !207
  %call6 = call i1 @write_pieces(ptr %a.ptr4, ptr %a.ptr5), !dbg !207
  %p.nat7 = zext i1 %call6 to i64, !dbg !207
  %ok = alloca i64, align 8, !dbg !207
  store i64 %p.nat7, ptr %ok, align 8, !dbg !207
    #dbg_declare(ptr %ok, !204, !DIExpression(), !208)
  %not.cmp = icmp eq i64 %p.nat7, 0, !dbg !207
  %not = zext i1 %not.cmp to i64, !dbg !207
  %cond = trunc i64 %not to i1, !dbg !207
  br i1 %cond, label %then, label %else, !dbg !207

then:                                             ; preds = %entry
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !207
  %out_path8 = load ptr, ptr %out_path, align 8, !dbg !207
  %v.i649 = ptrtoint ptr %out_path8 to i64, !dbg !207
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !207
  call void @eprintln(ptr %a.ptr10), !dbg !207
  br label %merge, !dbg !207

else:                                             ; preds = %entry
  br label %merge, !dbg !207

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !207
  %r.i1 = trunc i64 %p.nat7 to i1, !dbg !209
  ret i1 %r.i1, !dbg !209
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/meta/emit.vl", directory: ".")
!2 = distinct !DISubprogram(name: "type_expr_str", linkageName: "type_expr_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18}
!6 = !DILocalVariable(name: "nm", scope: !2, file: !1, line: 64, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "nlen", scope: !2, file: !1, line: 65, type: !7)
!9 = !DILocalVariable(name: "inner", scope: !2, file: !1, line: 70, type: !7)
!10 = !DILocalVariable(name: "is_mut", scope: !2, file: !1, line: 71, type: !7)
!11 = !DILocalVariable(name: "inner_s", scope: !2, file: !1, line: 72, type: !7)
!12 = !DILocalVariable(name: "gname", scope: !2, file: !1, line: 79, type: !7)
!13 = !DILocalVariable(name: "glen", scope: !2, file: !1, line: 80, type: !7)
!14 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 82, type: !7)
!15 = !DILocalVariable(name: "ac", scope: !2, file: !1, line: 83, type: !7)
!16 = !DILocalVariable(name: "inner", scope: !2, file: !1, line: 88, type: !7)
!17 = !DILocalVariable(name: "ai", scope: !2, file: !1, line: 90, type: !7)
!18 = !DILocalVariable(name: "s", scope: !2, file: !1, line: 91, type: !7)
!19 = !DILocation(line: 100, column: 16, scope: !2)
!20 = !DILocation(line: 102, column: 5, scope: !2)
!21 = !DILocation(line: 64, column: 13, scope: !2)
!22 = !DILocation(line: 64, scope: !2)
!23 = !DILocation(line: 65, column: 13, scope: !2)
!24 = !DILocation(line: 65, scope: !2)
!25 = !DILocation(line: 67, column: 13, scope: !2)
!26 = !DILocation(line: 66, column: 28, scope: !2)
!27 = !DILocation(line: 70, column: 13, scope: !2)
!28 = !DILocation(line: 70, scope: !2)
!29 = !DILocation(line: 71, column: 13, scope: !2)
!30 = !DILocation(line: 71, scope: !2)
!31 = !DILocation(line: 72, column: 13, scope: !2)
!32 = !DILocation(line: 72, scope: !2)
!33 = !DILocation(line: 76, column: 13, scope: !2)
!34 = !DILocation(line: 74, column: 17, scope: !2)
!35 = !DILocation(line: 79, column: 13, scope: !2)
!36 = !DILocation(line: 79, scope: !2)
!37 = !DILocation(line: 80, column: 13, scope: !2)
!38 = !DILocation(line: 80, scope: !2)
!39 = !DILocation(line: 98, column: 13, scope: !2)
!40 = !DILocation(line: 81, column: 28, scope: !2)
!41 = !DILocation(line: 82, column: 13, scope: !2)
!42 = !DILocation(line: 82, scope: !2)
!43 = !DILocation(line: 83, column: 13, scope: !2)
!44 = !DILocation(line: 83, scope: !2)
!45 = !DILocation(line: 85, column: 17, scope: !2)
!46 = !DILocation(line: 88, column: 13, scope: !2)
!47 = !DILocation(line: 88, scope: !2)
!48 = !DILocation(line: 89, column: 13, scope: !2)
!49 = !DILocation(line: 90, column: 17, scope: !2)
!50 = !DILocation(line: 90, scope: !2)
!51 = !DILocation(line: 91, column: 17, scope: !2)
!52 = !DILocation(line: 91, scope: !2)
!53 = !DILocation(line: 95, column: 27, scope: !2)
!54 = !DILocation(line: 93, column: 27, scope: !2)
!55 = distinct !DISubprogram(name: "fn_ret_str", linkageName: "fn_ret_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 110, column: 26, scope: !55)
!57 = !DILocation(line: 112, column: 5, scope: !55)
!58 = !DILocation(line: 109, column: 30, scope: !55)
!59 = distinct !DISubprogram(name: "u64_to_decimal", linkageName: "u64_to_decimal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 121, column: 5, scope: !59)
!61 = distinct !DISubprogram(name: "push_str", linkageName: "push_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = distinct !DISubprogram(name: "emit_fn_record", linkageName: "emit_fn_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66, !67, !68}
!64 = !DILocalVariable(name: "tab", scope: !62, file: !1, line: 135, type: !7)
!65 = !DILocalVariable(name: "nl", scope: !62, file: !1, line: 136, type: !7)
!66 = !DILocalVariable(name: "params", scope: !62, file: !1, line: 142, type: !7)
!67 = !DILocalVariable(name: "pc", scope: !62, file: !1, line: 143, type: !7)
!68 = !DILocalVariable(name: "pte", scope: !62, file: !1, line: 146, type: !7)
!69 = !DILocation(line: 135, column: 5, scope: !62)
!70 = !DILocation(line: 135, scope: !62)
!71 = !DILocation(line: 136, column: 5, scope: !62)
!72 = !DILocation(line: 136, scope: !62)
!73 = !DILocation(line: 142, column: 5, scope: !62)
!74 = !DILocation(line: 142, scope: !62)
!75 = !DILocation(line: 143, column: 5, scope: !62)
!76 = !DILocation(line: 143, scope: !62)
!77 = !DILocation(line: 144, column: 5, scope: !62)
!78 = !DILocation(line: 146, column: 9, scope: !62)
!79 = !DILocation(line: 146, scope: !62)
!80 = distinct !DISubprogram(name: "emit_struct_record", linkageName: "emit_struct_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83, !84, !85, !86, !87}
!82 = !DILocalVariable(name: "tab", scope: !80, file: !1, line: 153, type: !7)
!83 = !DILocalVariable(name: "nl", scope: !80, file: !1, line: 154, type: !7)
!84 = !DILocalVariable(name: "fields", scope: !80, file: !1, line: 158, type: !7)
!85 = !DILocalVariable(name: "fc", scope: !80, file: !1, line: 159, type: !7)
!86 = !DILocalVariable(name: "fname", scope: !80, file: !1, line: 162, type: !7)
!87 = !DILocalVariable(name: "fte", scope: !80, file: !1, line: 163, type: !7)
!88 = !DILocation(line: 153, column: 5, scope: !80)
!89 = !DILocation(line: 153, scope: !80)
!90 = !DILocation(line: 154, column: 5, scope: !80)
!91 = !DILocation(line: 154, scope: !80)
!92 = !DILocation(line: 158, column: 5, scope: !80)
!93 = !DILocation(line: 158, scope: !80)
!94 = !DILocation(line: 159, column: 5, scope: !80)
!95 = !DILocation(line: 159, scope: !80)
!96 = !DILocation(line: 160, column: 5, scope: !80)
!97 = !DILocation(line: 162, column: 9, scope: !80)
!98 = !DILocation(line: 162, scope: !80)
!99 = !DILocation(line: 163, column: 9, scope: !80)
!100 = !DILocation(line: 163, scope: !80)
!101 = distinct !DISubprogram(name: "emit_enum_record", linkageName: "emit_enum_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105, !106, !107}
!103 = !DILocalVariable(name: "tab", scope: !101, file: !1, line: 172, type: !7)
!104 = !DILocalVariable(name: "nl", scope: !101, file: !1, line: 173, type: !7)
!105 = !DILocalVariable(name: "variants", scope: !101, file: !1, line: 177, type: !7)
!106 = !DILocalVariable(name: "vc", scope: !101, file: !1, line: 178, type: !7)
!107 = !DILocalVariable(name: "vname", scope: !101, file: !1, line: 181, type: !7)
!108 = !DILocation(line: 172, column: 5, scope: !101)
!109 = !DILocation(line: 172, scope: !101)
!110 = !DILocation(line: 173, column: 5, scope: !101)
!111 = !DILocation(line: 173, scope: !101)
!112 = !DILocation(line: 177, column: 5, scope: !101)
!113 = !DILocation(line: 177, scope: !101)
!114 = !DILocation(line: 178, column: 5, scope: !101)
!115 = !DILocation(line: 178, scope: !101)
!116 = !DILocation(line: 179, column: 5, scope: !101)
!117 = !DILocation(line: 181, column: 9, scope: !101)
!118 = !DILocation(line: 181, scope: !101)
!119 = distinct !DISubprogram(name: "build_pieces", linkageName: "build_pieces", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136}
!121 = !DILocalVariable(name: "out", scope: !119, file: !1, line: 196, type: !7)
!122 = !DILocalVariable(name: "tab", scope: !119, file: !1, line: 197, type: !7)
!123 = !DILocalVariable(name: "nl", scope: !119, file: !1, line: 198, type: !7)
!124 = !DILocalVariable(name: "n", scope: !119, file: !1, line: 204, type: !7)
!125 = !DILocalVariable(name: "decl", scope: !119, file: !1, line: 206, type: !7)
!126 = !DILocalVariable(name: "fn_name", scope: !119, file: !1, line: 209, type: !7)
!127 = !DILocalVariable(name: "smethods", scope: !119, file: !1, line: 228, type: !7)
!128 = !DILocalVariable(name: "smc", scope: !119, file: !1, line: 229, type: !7)
!129 = !DILocalVariable(name: "sm", scope: !119, file: !1, line: 231, type: !7)
!130 = !DILocalVariable(name: "sm_name", scope: !119, file: !1, line: 232, type: !7)
!131 = !DILocalVariable(name: "composite", scope: !119, file: !1, line: 233, type: !7)
!132 = !DILocalVariable(name: "methods", scope: !119, file: !1, line: 241, type: !7)
!133 = !DILocalVariable(name: "mc", scope: !119, file: !1, line: 242, type: !7)
!134 = !DILocalVariable(name: "m", scope: !119, file: !1, line: 244, type: !7)
!135 = !DILocalVariable(name: "m_name", scope: !119, file: !1, line: 245, type: !7)
!136 = !DILocalVariable(name: "composite", scope: !119, file: !1, line: 246, type: !7)
!137 = !DILocation(line: 196, column: 5, scope: !119)
!138 = !DILocation(line: 196, scope: !119)
!139 = !DILocation(line: 197, column: 5, scope: !119)
!140 = !DILocation(line: 197, scope: !119)
!141 = !DILocation(line: 198, column: 5, scope: !119)
!142 = !DILocation(line: 198, scope: !119)
!143 = !DILocation(line: 204, column: 5, scope: !119)
!144 = !DILocation(line: 204, scope: !119)
!145 = !DILocation(line: 205, column: 5, scope: !119)
!146 = !DILocation(line: 206, column: 9, scope: !119)
!147 = !DILocation(line: 206, scope: !119)
!148 = !DILocation(line: 246, column: 21, scope: !119)
!149 = !DILocation(line: 253, column: 5, scope: !119)
!150 = !DILocation(line: 209, column: 17, scope: !119)
!151 = !DILocation(line: 209, scope: !119)
!152 = !DILocation(line: 215, column: 29, scope: !119)
!153 = !DILocation(line: 233, column: 21, scope: !119)
!154 = !DILocation(line: 228, column: 17, scope: !119)
!155 = !DILocation(line: 228, scope: !119)
!156 = !DILocation(line: 229, column: 17, scope: !119)
!157 = !DILocation(line: 229, scope: !119)
!158 = !DILocation(line: 230, column: 17, scope: !119)
!159 = !DILocation(line: 231, column: 21, scope: !119)
!160 = !DILocation(line: 231, scope: !119)
!161 = !DILocation(line: 232, column: 21, scope: !119)
!162 = !DILocation(line: 232, scope: !119)
!163 = !DILocation(line: 233, scope: !119)
!164 = !DILocation(line: 241, column: 17, scope: !119)
!165 = !DILocation(line: 241, scope: !119)
!166 = !DILocation(line: 242, column: 17, scope: !119)
!167 = !DILocation(line: 242, scope: !119)
!168 = !DILocation(line: 243, column: 17, scope: !119)
!169 = !DILocation(line: 244, column: 21, scope: !119)
!170 = !DILocation(line: 244, scope: !119)
!171 = !DILocation(line: 245, column: 21, scope: !119)
!172 = !DILocation(line: 245, scope: !119)
!173 = !DILocation(line: 246, scope: !119)
!174 = distinct !DISubprogram(name: "write_pieces", linkageName: "write_pieces", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176, !177, !178, !179, !180, !181}
!176 = !DILocalVariable(name: "fd", scope: !174, file: !1, line: 263, type: !7)
!177 = !DILocalVariable(name: "n", scope: !174, file: !1, line: 265, type: !7)
!178 = !DILocalVariable(name: "piece", scope: !174, file: !1, line: 267, type: !7)
!179 = !DILocalVariable(name: "plen", scope: !174, file: !1, line: 268, type: !7)
!180 = !DILocalVariable(name: "total", scope: !174, file: !1, line: 272, type: !7)
!181 = !DILocalVariable(name: "written", scope: !174, file: !1, line: 274, type: !7)
!182 = !DILocation(line: 263, column: 5, scope: !174)
!183 = !DILocation(line: 263, scope: !174)
!184 = !DILocation(line: 264, column: 17, scope: !174)
!185 = !DILocation(line: 265, column: 5, scope: !174)
!186 = !DILocation(line: 265, scope: !174)
!187 = !DILocation(line: 266, column: 5, scope: !174)
!188 = !DILocation(line: 267, column: 9, scope: !174)
!189 = !DILocation(line: 267, scope: !174)
!190 = !DILocation(line: 268, column: 9, scope: !174)
!191 = !DILocation(line: 268, scope: !174)
!192 = !DILocation(line: 279, column: 19, scope: !174)
!193 = !DILocation(line: 283, column: 5, scope: !174)
!194 = !DILocation(line: 270, column: 13, scope: !174)
!195 = !DILocation(line: 272, column: 9, scope: !174)
!196 = !DILocation(line: 272, scope: !174)
!197 = !DILocation(line: 273, column: 9, scope: !174)
!198 = !DILocation(line: 274, column: 13, scope: !174)
!199 = !DILocation(line: 274, scope: !174)
!200 = !DILocation(line: 277, column: 17, scope: !174)
!201 = distinct !DISubprogram(name: "emit_vlmeta", linkageName: "emit_vlmeta", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !202)
!202 = !{!203, !204}
!203 = !DILocalVariable(name: "pieces", scope: !201, file: !1, line: 293, type: !7)
!204 = !DILocalVariable(name: "ok", scope: !201, file: !1, line: 294, type: !7)
!205 = !DILocation(line: 293, column: 5, scope: !201)
!206 = !DILocation(line: 293, scope: !201)
!207 = !DILocation(line: 294, column: 5, scope: !201)
!208 = !DILocation(line: 294, scope: !201)
!209 = !DILocation(line: 299, column: 5, scope: !201)
