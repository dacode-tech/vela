; ModuleID = 'bootstrap/stage2/src/checker/async_calls.vl'
source_filename = "bootstrap/stage2/src/checker/async_calls.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Decl = type { i8, i64 }
%Stmt = type { i8, i64 }
%Expr = type { i8, i64 }

@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"io\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"async\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"blocking\00" }>
@.vstr.4 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"'await' used outside async function (DEC-020)\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"async\00" }>
@.vstr.6 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"'await' applied to non-async callee '\00" }>
@.vstr.7 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"' (DEC-020)\00" }>

define internal i64 @make_empty_effect_set() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 0, ptr %field4, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @build_effect_set(ptr %0) !dbg !6 {
entry:
  %eff_opt = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %eff_opt, align 8, !dbg !5
  %set = alloca i64, align 8, !dbg !10
  %call = call i64 @make_empty_effect_set(), !dbg !10
  store i64 %call, ptr %set, align 8, !dbg !10
    #dbg_declare(ptr %set, !8, !DIExpression(), !11)
  %eff_opt1 = load i64, ptr %eff_opt, align 8, !dbg !10
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %eff_opt1, 255, !dbg !10
  %tag.val = call i64 @Option.Some(), !dbg !10
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.arm31, %match.next, %merge26
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  %set34 = load i64, ptr %set, align 8, !dbg !13
  %ret.ptr = inttoptr i64 %set34 to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %eff_opt1, 8, !dbg !10
  %call2 = call i64 @str_eq(i64 %payload, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !10
  %cond = trunc i64 %call2 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

match.next:                                       ; preds = %entry
  %tag.val32 = call i64 @Option.None(), !dbg !12
  %match.cmp33 = icmp eq i64 %tag, %tag.val32, !dbg !12
  br i1 %match.cmp33, label %match.arm31, label %match.end, !dbg !12

then:                                             ; preds = %match.arm
  %set3 = load i64, ptr %set, align 8, !dbg !14
  %s.ptr = inttoptr i64 %set3 to ptr, !dbg !14
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  store i64 1, ptr %field, align 8, !dbg !14
  br label %merge, !dbg !14

else:                                             ; preds = %match.arm
  br label %merge, !dbg !14

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !14
  %call4 = call i64 @str_eq(i64 %payload, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !14
  %cond5 = trunc i64 %call4 to i1, !dbg !14
  br i1 %cond5, label %then6, label %else7, !dbg !14

then6:                                            ; preds = %merge
  %set9 = load i64, ptr %set, align 8, !dbg !15
  %s.ptr10 = inttoptr i64 %set9 to ptr, !dbg !15
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !15
  store i64 1, ptr %field11, align 8, !dbg !15
  br label %merge8, !dbg !15

else7:                                            ; preds = %merge
  br label %merge8, !dbg !15

merge8:                                           ; preds = %else7, %then6
  %ifval12 = phi i64 [ 1, %then6 ], [ 0, %else7 ], !dbg !15
  %call13 = call i64 @str_eq(i64 %payload, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !15
  %cond14 = trunc i64 %call13 to i1, !dbg !15
  br i1 %cond14, label %then15, label %else16, !dbg !15

then15:                                           ; preds = %merge8
  %set18 = load i64, ptr %set, align 8, !dbg !16
  %s.ptr19 = inttoptr i64 %set18 to ptr, !dbg !16
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !16
  store i64 1, ptr %field20, align 8, !dbg !16
  br label %merge17, !dbg !16

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !16

merge17:                                          ; preds = %else16, %then15
  %ifval21 = phi i64 [ 1, %then15 ], [ 0, %else16 ], !dbg !16
  %call22 = call i64 @str_eq(i64 %payload, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !16
  %cond23 = trunc i64 %call22 to i1, !dbg !16
  br i1 %cond23, label %then24, label %else25, !dbg !16

then24:                                           ; preds = %merge17
  %set27 = load i64, ptr %set, align 8, !dbg !12
  %s.ptr28 = inttoptr i64 %set27 to ptr, !dbg !12
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !12
  store i64 1, ptr %field29, align 8, !dbg !12
  br label %merge26, !dbg !12

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !12

merge26:                                          ; preds = %else25, %then24
  %ifval30 = phi i64 [ 1, %then24 ], [ 0, %else25 ], !dbg !12
  store i64 %ifval30, ptr %match.res, align 8, !dbg !12
  br label %match.end, !dbg !12

match.arm31:                                      ; preds = %match.next
  br label %match.end, !dbg !12
}

declare i64 @Option.Some()

declare i64 @str_eq(ptr, ptr)

declare i64 @Option.None()

define internal i1 @async_ctx_is_async(i64 %0) !dbg !17 {
entry:
  %ctx = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %ctx, align 8, !dbg !13
  %is_async = alloca i64, align 8, !dbg !20
  store i64 0, ptr %is_async, align 8, !dbg !20
    #dbg_declare(ptr %is_async, !19, !DIExpression(), !21)
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !20
  %match.res = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res, align 8, !dbg !20
  %tag = and i64 %ctx1, 255, !dbg !20
  %tag.val = call i64 @AsyncContext.AsyncFunction(), !dbg !20
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !20
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !20

match.end:                                        ; preds = %match.arm10, %match.next9, %match.arm6, %match.arm2, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !22
  %is_async13 = load i64, ptr %is_async, align 8, !dbg !23
  %r.i1 = trunc i64 %is_async13 to i1, !dbg !23
  ret i1 %r.i1, !dbg !23

match.arm:                                        ; preds = %entry
  store i64 1, ptr %is_async, align 8, !dbg !24
  store i64 1, ptr %match.res, align 8, !dbg !24
  br label %match.end, !dbg !24

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @AsyncContext.TaskGroupBody(), !dbg !24
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !24
  br i1 %match.cmp4, label %match.arm2, label %match.next5, !dbg !24

match.arm2:                                       ; preds = %match.next
  store i64 1, ptr %is_async, align 8, !dbg !22
  store i64 1, ptr %match.res, align 8, !dbg !22
  br label %match.end, !dbg !22

match.next5:                                      ; preds = %match.next
  %tag.val7 = call i64 @AsyncContext.SyncFunction(), !dbg !22
  %match.cmp8 = icmp eq i64 %tag, %tag.val7, !dbg !22
  br i1 %match.cmp8, label %match.arm6, label %match.next9, !dbg !22

match.arm6:                                       ; preds = %match.next5
  br label %match.end, !dbg !22

match.next9:                                      ; preds = %match.next5
  %tag.val11 = call i64 @AsyncContext.TopLevel(), !dbg !22
  %match.cmp12 = icmp eq i64 %tag, %tag.val11, !dbg !22
  br i1 %match.cmp12, label %match.arm10, label %match.end, !dbg !22

match.arm10:                                      ; preds = %match.next9
  br label %match.end, !dbg !22
}

declare i64 @AsyncContext.AsyncFunction()

declare i64 @AsyncContext.TaskGroupBody()

declare i64 @AsyncContext.SyncFunction()

declare i64 @AsyncContext.TopLevel()

define void @Checker.check_async_calls(ptr %0, ptr %1) !dbg !25 {
entry:
  %self = alloca ptr, align 8, !dbg !23
  store ptr %0, ptr %self, align 8, !dbg !23
  %file = alloca ptr, align 8, !dbg !23
  store ptr %1, ptr %file, align 8, !dbg !23
  %emap = alloca i64, align 8, !dbg !42
  %call = call i64 @Map.new(), !dbg !42
  store i64 %call, ptr %emap, align 8, !dbg !42
    #dbg_declare(ptr %emap, !27, !DIExpression(), !43)
  %file1 = load i64, ptr %file, align 8, !dbg !44
  %xm.ptr = inttoptr i64 %file1 to ptr, !dbg !44
  %fget = call i64 @File.__field_get_decls(ptr %xm.ptr), !dbg !44
  %decls = alloca i64, align 8, !dbg !44
  store i64 %fget, ptr %decls, align 8, !dbg !44
    #dbg_declare(ptr %decls, !28, !DIExpression(), !45)
  %call2 = call i64 @List.len(i64 %fget), !dbg !46
  %dcount = alloca i64, align 8, !dbg !46
  store i64 %call2, ptr %dcount, align 8, !dbg !46
    #dbg_declare(ptr %dcount, !29, !DIExpression(), !47)
  %di = alloca i64, align 8, !dbg !48
  store i64 0, ptr %di, align 8, !dbg !48
    #dbg_declare(ptr %di, !30, !DIExpression(), !49)
  br label %while.cond, !dbg !50

while.cond:                                       ; preds = %match.end, %entry
  %di3 = load i64, ptr %di, align 8, !dbg !50
  %lt = icmp slt i64 %di3, %call2, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond, label %while.body, label %while.end, !dbg !50

while.body:                                       ; preds = %while.cond
  %di4 = load i64, ptr %di, align 8, !dbg !51
  %idx = call i64 @List.__index(i64 %fget, i64 %di4), !dbg !51
  %d = alloca i64, align 8, !dbg !51
  store i64 %idx, ptr %d, align 8, !dbg !51
    #dbg_declare(ptr %d, !31, !DIExpression(), !52)
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %is.null = icmp eq i64 %idx, 0, !dbg !51
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !51

while.end:                                        ; preds = %while.cond
  %di2 = alloca i64, align 8, !dbg !53
  store i64 0, ptr %di2, align 8, !dbg !53
    #dbg_declare(ptr %di2, !32, !DIExpression(), !54)
  br label %while.cond14, !dbg !55

tag.gep:                                          ; preds = %while.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !51
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !51
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !51
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !51
  br label %tag.done, !dbg !51

tag.null:                                         ; preds = %while.body
  %tag.mask = and i64 %idx, 255, !dbg !51
  br label %tag.done, !dbg !51

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !51
  %ctor.ptr = call ptr @Decl.Fn(), !dbg !51
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !51
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !51
  %ctag = zext i8 %ctag.i8 to i64, !dbg !51
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; preds = %match.arm12, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !51
  %di13 = load i64, ptr %di, align 8, !dbg !56
  %add = add i64 %di13, 1, !dbg !56
  store i64 %add, ptr %di, align 8, !dbg !56
  br label %while.cond, !dbg !56

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !51
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !51
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !51
  %emap5 = load i64, ptr %emap, align 8, !dbg !51
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !51
  %fget7 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr6), !dbg !51
  %xm.ptr8 = inttoptr i64 %payload to ptr, !dbg !51
  %fget9 = call i64 @FnDecl.__field_get_effect(ptr %xm.ptr8), !dbg !51
  %a.ptr = inttoptr i64 %fget9 to ptr, !dbg !51
  %call10 = call ptr @build_effect_set(ptr %a.ptr), !dbg !51
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !51
  %call11 = call i64 @Map.set(i64 %emap5, i64 %fget7, i64 %r.nat), !dbg !51
  store i64 %call11, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next:                                       ; preds = %tag.done
  br label %match.arm12, !dbg !51

match.arm12:                                      ; preds = %match.next
  br label %match.end, !dbg !51

while.cond14:                                     ; preds = %match.end34, %while.end
  %di217 = load i64, ptr %di2, align 8, !dbg !55
  %lt18 = icmp slt i64 %di217, %call2, !dbg !55
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !55
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !55
  br i1 %cond20, label %while.body15, label %while.end16, !dbg !55

while.body15:                                     ; preds = %while.cond14
  %di221 = load i64, ptr %di2, align 8, !dbg !57
  %idx22 = call i64 @List.__index(i64 %fget, i64 %di221), !dbg !57
  %d2 = alloca i64, align 8, !dbg !57
  store i64 %idx22, ptr %d2, align 8, !dbg !57
    #dbg_declare(ptr %d2, !33, !DIExpression(), !58)
  %match.res23 = alloca i64, align 8, !dbg !57
  store i64 0, ptr %match.res23, align 8, !dbg !57
  %is.null24 = icmp eq i64 %idx22, 0, !dbg !57
  br i1 %is.null24, label %tag.null26, label %tag.gep25, !dbg !57

while.end16:                                      ; preds = %while.cond14
  ret void, !dbg !59

tag.gep25:                                        ; preds = %while.body15
  %subj.ptr28 = inttoptr i64 %idx22 to ptr, !dbg !57
  %tag.ptr29 = getelementptr inbounds nuw %Decl, ptr %subj.ptr28, i32 0, i32 0, !dbg !57
  %tag.i830 = load i8, ptr %tag.ptr29, align 1, !dbg !57
  %tag.ext31 = zext i8 %tag.i830 to i64, !dbg !57
  br label %tag.done27, !dbg !57

tag.null26:                                       ; preds = %while.body15
  %tag.mask32 = and i64 %idx22, 255, !dbg !57
  br label %tag.done27, !dbg !57

tag.done27:                                       ; preds = %tag.null26, %tag.gep25
  %tag33 = phi i64 [ %tag.ext31, %tag.gep25 ], [ %tag.mask32, %tag.null26 ], !dbg !57
  %ctor.ptr36 = call ptr @Decl.Fn(), !dbg !57
  %ctag.ptr37 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr36, i32 0, i32 0, !dbg !57
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !57
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !57
  %match.cmp40 = icmp eq i64 %tag33, %ctag39, !dbg !57
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !57

match.end34:                                      ; preds = %match.arm112, %while.end97, %while.end65, %match.arm35
  %match.val113 = load i64, ptr %match.res23, align 8, !dbg !60
  %di2114 = load i64, ptr %di2, align 8, !dbg !59
  %add115 = add i64 %di2114, 1, !dbg !59
  store i64 %add115, ptr %di2, align 8, !dbg !59
  br label %while.cond14, !dbg !59

match.arm35:                                      ; preds = %tag.done27
  %subj.ptr242 = inttoptr i64 %idx22 to ptr, !dbg !57
  %pay.ptr43 = getelementptr inbounds nuw %Decl, ptr %subj.ptr242, i32 0, i32 1, !dbg !57
  %payload44 = load i64, ptr %pay.ptr43, align 8, !dbg !57
  %self45 = load i64, ptr %self, align 8, !dbg !57
  %emap46 = load i64, ptr %emap, align 8, !dbg !57
  %a.ptr47 = inttoptr i64 %self45 to ptr, !dbg !57
  %a.ptr48 = inttoptr i64 %payload44 to ptr, !dbg !57
  %a.ptr49 = inttoptr i64 %emap46 to ptr, !dbg !57
  call void @Checker.walk_fn_for_async(ptr %a.ptr47, ptr %a.ptr48, ptr %a.ptr49), !dbg !57
  store i64 0, ptr %match.res23, align 8, !dbg !57
  br label %match.end34, !dbg !57

match.next41:                                     ; preds = %tag.done27
  %ctor.ptr51 = call ptr @Decl.Struct(), !dbg !57
  %ctag.ptr52 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr51, i32 0, i32 0, !dbg !57
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !57
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !57
  %match.cmp55 = icmp eq i64 %tag33, %ctag54, !dbg !57
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !57

match.arm50:                                      ; preds = %match.next41
  %subj.ptr257 = inttoptr i64 %idx22 to ptr, !dbg !57
  %pay.ptr58 = getelementptr inbounds nuw %Decl, ptr %subj.ptr257, i32 0, i32 1, !dbg !57
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !57
  %xm.ptr60 = inttoptr i64 %payload59 to ptr, !dbg !61
  %fget61 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr60), !dbg !61
  %ms = alloca i64, align 8, !dbg !61
  store i64 %fget61, ptr %ms, align 8, !dbg !61
    #dbg_declare(ptr %ms, !34, !DIExpression(), !62)
  %call62 = call i64 @List.len(i64 %fget61), !dbg !63
  %mc = alloca i64, align 8, !dbg !63
  store i64 %call62, ptr %mc, align 8, !dbg !63
    #dbg_declare(ptr %mc, !35, !DIExpression(), !64)
  %mi = alloca i64, align 8, !dbg !65
  store i64 0, ptr %mi, align 8, !dbg !65
    #dbg_declare(ptr %mi, !36, !DIExpression(), !66)
  br label %while.cond63, !dbg !67

match.next56:                                     ; preds = %match.next41
  %ctor.ptr80 = call ptr @Decl.Impl(), !dbg !68
  %ctag.ptr81 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr80, i32 0, i32 0, !dbg !68
  %ctag.i882 = load i8, ptr %ctag.ptr81, align 1, !dbg !68
  %ctag83 = zext i8 %ctag.i882 to i64, !dbg !68
  %match.cmp84 = icmp eq i64 %tag33, %ctag83, !dbg !68
  br i1 %match.cmp84, label %match.arm79, label %match.next85, !dbg !68

while.cond63:                                     ; preds = %while.body64, %match.arm50
  %mi66 = load i64, ptr %mi, align 8, !dbg !67
  %lt67 = icmp slt i64 %mi66, %call62, !dbg !67
  %lt.i6468 = zext i1 %lt67 to i64, !dbg !67
  %cond69 = trunc i64 %lt.i6468 to i1, !dbg !67
  br i1 %cond69, label %while.body64, label %while.end65, !dbg !67

while.body64:                                     ; preds = %while.cond63
  %mi70 = load i64, ptr %mi, align 8, !dbg !69
  %idx71 = call i64 @List.__index(i64 %fget61, i64 %mi70), !dbg !69
  %m = alloca i64, align 8, !dbg !69
  store i64 %idx71, ptr %m, align 8, !dbg !69
    #dbg_declare(ptr %m, !37, !DIExpression(), !70)
  %self72 = load i64, ptr %self, align 8, !dbg !69
  %emap73 = load i64, ptr %emap, align 8, !dbg !69
  %a.ptr74 = inttoptr i64 %self72 to ptr, !dbg !69
  %a.ptr75 = inttoptr i64 %idx71 to ptr, !dbg !69
  %a.ptr76 = inttoptr i64 %emap73 to ptr, !dbg !69
  call void @Checker.walk_fn_for_async(ptr %a.ptr74, ptr %a.ptr75, ptr %a.ptr76), !dbg !69
  %mi77 = load i64, ptr %mi, align 8, !dbg !68
  %add78 = add i64 %mi77, 1, !dbg !68
  store i64 %add78, ptr %mi, align 8, !dbg !68
  br label %while.cond63, !dbg !68

while.end65:                                      ; preds = %while.cond63
  br label %match.end34, !dbg !68

match.arm79:                                      ; preds = %match.next56
  %subj.ptr286 = inttoptr i64 %idx22 to ptr, !dbg !68
  %pay.ptr87 = getelementptr inbounds nuw %Decl, ptr %subj.ptr286, i32 0, i32 1, !dbg !68
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !68
  %xm.ptr89 = inttoptr i64 %payload88 to ptr, !dbg !71
  %fget90 = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr89), !dbg !71
  %ms91 = alloca i64, align 8, !dbg !71
  store i64 %fget90, ptr %ms91, align 8, !dbg !71
    #dbg_declare(ptr %ms91, !38, !DIExpression(), !72)
  %call92 = call i64 @List.len(i64 %fget90), !dbg !73
  %mc93 = alloca i64, align 8, !dbg !73
  store i64 %call92, ptr %mc93, align 8, !dbg !73
    #dbg_declare(ptr %mc93, !39, !DIExpression(), !74)
  %mi94 = alloca i64, align 8, !dbg !75
  store i64 0, ptr %mi94, align 8, !dbg !75
    #dbg_declare(ptr %mi94, !40, !DIExpression(), !76)
  br label %while.cond95, !dbg !77

match.next85:                                     ; preds = %match.next56
  br label %match.arm112, !dbg !60

while.cond95:                                     ; preds = %while.body96, %match.arm79
  %mi98 = load i64, ptr %mi94, align 8, !dbg !77
  %lt99 = icmp slt i64 %mi98, %call92, !dbg !77
  %lt.i64100 = zext i1 %lt99 to i64, !dbg !77
  %cond101 = trunc i64 %lt.i64100 to i1, !dbg !77
  br i1 %cond101, label %while.body96, label %while.end97, !dbg !77

while.body96:                                     ; preds = %while.cond95
  %mi102 = load i64, ptr %mi94, align 8, !dbg !78
  %idx103 = call i64 @List.__index(i64 %fget90, i64 %mi102), !dbg !78
  %m104 = alloca i64, align 8, !dbg !78
  store i64 %idx103, ptr %m104, align 8, !dbg !78
    #dbg_declare(ptr %m104, !41, !DIExpression(), !79)
  %self105 = load i64, ptr %self, align 8, !dbg !78
  %emap106 = load i64, ptr %emap, align 8, !dbg !78
  %a.ptr107 = inttoptr i64 %self105 to ptr, !dbg !78
  %a.ptr108 = inttoptr i64 %idx103 to ptr, !dbg !78
  %a.ptr109 = inttoptr i64 %emap106 to ptr, !dbg !78
  call void @Checker.walk_fn_for_async(ptr %a.ptr107, ptr %a.ptr108, ptr %a.ptr109), !dbg !78
  %mi110 = load i64, ptr %mi94, align 8, !dbg !60
  %add111 = add i64 %mi110, 1, !dbg !60
  store i64 %add111, ptr %mi94, align 8, !dbg !60
  br label %while.cond95, !dbg !60

while.end97:                                      ; preds = %while.cond95
  br label %match.end34, !dbg !60

match.arm112:                                     ; preds = %match.next85
  br label %match.end34, !dbg !60
}

declare i64 @Map.new()

declare i64 @File.__field_get_decls(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @Decl.Fn()

declare i64 @Map.set(i64, i64, i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @FnDecl.__field_get_effect(i64)

define void @Checker.walk_fn_for_async(ptr %0, ptr %1, ptr %2) !dbg !80 {
entry:
  %self = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %self, align 8, !dbg !59
  %fd = alloca ptr, align 8, !dbg !59
  store ptr %1, ptr %fd, align 8, !dbg !59
  %emap = alloca i64, align 8, !dbg !59
  store ptr %2, ptr %emap, align 8, !dbg !59
  %fd1 = load i64, ptr %fd, align 8, !dbg !84
  %xm.ptr = inttoptr i64 %fd1 to ptr, !dbg !84
  %fget = call i64 @FnDecl.__field_get_effect(ptr %xm.ptr), !dbg !84
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !84
  %call = call ptr @build_effect_set(ptr %a.ptr), !dbg !84
  %r.nat = ptrtoint ptr %call to i64, !dbg !84
  %caller = alloca i64, align 8, !dbg !84
  store i64 %r.nat, ptr %caller, align 8, !dbg !84
    #dbg_declare(ptr %caller, !82, !DIExpression(), !85)
  %ctx = alloca i64, align 8, !dbg !86
  %etag = call i64 @AsyncContext.SyncFunction(), !dbg !86
  store i64 %etag, ptr %ctx, align 8, !dbg !86
    #dbg_declare(ptr %ctx, !83, !DIExpression(), !87)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !86
  %has_async = load i64, ptr %field, align 8, !dbg !86
  %cond = trunc i64 %has_async to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %entry
  %etag2 = call i64 @AsyncContext.AsyncFunction(), !dbg !88
  store i64 %etag2, ptr %ctx, align 8, !dbg !88
  br label %merge, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %etag2, %then ], [ 0, %else ], !dbg !88
  %self3 = load i64, ptr %self, align 8, !dbg !88
  %fd4 = load i64, ptr %fd, align 8, !dbg !88
  %xm.ptr5 = inttoptr i64 %fd4 to ptr, !dbg !88
  %fget6 = call i64 @FnDecl.__field_get_body_block(ptr %xm.ptr5), !dbg !88
  %emap7 = load i64, ptr %emap, align 8, !dbg !88
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !88
  %a.ptr9 = inttoptr i64 %self3 to ptr, !dbg !88
  %a.ptr10 = inttoptr i64 %fget6 to ptr, !dbg !88
  %a.ptr11 = inttoptr i64 %emap7 to ptr, !dbg !88
  %a.ptr12 = inttoptr i64 %ctx8 to ptr, !dbg !88
  call void @Checker.walk_async_block(ptr %a.ptr9, ptr %a.ptr10, ptr %a.ptr11, ptr %a.ptr12), !dbg !88
  ret void, !dbg !88
}

declare i64 @Decl.Struct()

declare i64 @StructDecl.__field_get_methods(i64)

declare i64 @Decl.Impl()

declare i64 @ImplDecl.__field_get_methods(i64)

define void @Checker.walk_async_block(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !89 {
entry:
  %self = alloca ptr, align 8, !dbg !88
  store ptr %0, ptr %self, align 8, !dbg !88
  %b = alloca ptr, align 8, !dbg !88
  store ptr %1, ptr %b, align 8, !dbg !88
  %emap = alloca i64, align 8, !dbg !88
  store ptr %2, ptr %emap, align 8, !dbg !88
  %ctx = alloca i64, align 8, !dbg !88
  store i64 %3, ptr %ctx, align 8, !dbg !88
  %b1 = load i64, ptr %b, align 8, !dbg !95
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !95
  %fget = call i64 @Block.__field_get_stmts(ptr %xm.ptr), !dbg !95
  %stmts = alloca i64, align 8, !dbg !95
  store i64 %fget, ptr %stmts, align 8, !dbg !95
    #dbg_declare(ptr %stmts, !91, !DIExpression(), !96)
  %call = call i64 @List.len(i64 %fget), !dbg !97
  %n = alloca i64, align 8, !dbg !97
  store i64 %call, ptr %n, align 8, !dbg !97
    #dbg_declare(ptr %n, !92, !DIExpression(), !98)
  %i = alloca i64, align 8, !dbg !99
  store i64 0, ptr %i, align 8, !dbg !99
    #dbg_declare(ptr %i, !93, !DIExpression(), !100)
  br label %while.cond, !dbg !101

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !101
  %lt = icmp slt i64 %i2, %call, !dbg !101
  %lt.i64 = zext i1 %lt to i64, !dbg !101
  %cond = trunc i64 %lt.i64 to i1, !dbg !101
  br i1 %cond, label %while.body, label %while.end, !dbg !101

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !102
  %idx = call i64 @List.__index(i64 %fget, i64 %i3), !dbg !102
  %s = alloca i64, align 8, !dbg !102
  store i64 %idx, ptr %s, align 8, !dbg !102
    #dbg_declare(ptr %s, !94, !DIExpression(), !103)
  %self4 = load i64, ptr %self, align 8, !dbg !102
  %emap5 = load i64, ptr %emap, align 8, !dbg !102
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !102
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !102
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !102
  %a.ptr8 = inttoptr i64 %emap5 to ptr, !dbg !102
  %a.ptr9 = inttoptr i64 %ctx6 to ptr, !dbg !102
  call void @Checker.walk_async_stmt(ptr %a.ptr, ptr %a.ptr7, ptr %a.ptr8, ptr %a.ptr9), !dbg !102
  %i10 = load i64, ptr %i, align 8, !dbg !104
  %add = add i64 %i10, 1, !dbg !104
  store i64 %add, ptr %i, align 8, !dbg !104
  br label %while.cond, !dbg !104

while.end:                                        ; preds = %while.cond
  ret void, !dbg !104
}

declare i64 @FnDecl.__field_get_body_block(i64)

declare i64 @Block.__field_get_stmts(i64)

define void @Checker.walk_async_stmt(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !105 {
entry:
  %self = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %self, align 8, !dbg !104
  %s = alloca ptr, align 8, !dbg !104
  store ptr %1, ptr %s, align 8, !dbg !104
  %emap = alloca i64, align 8, !dbg !104
  store ptr %2, ptr %emap, align 8, !dbg !104
  %ctx = alloca i64, align 8, !dbg !104
  store i64 %3, ptr %ctx, align 8, !dbg !104
  %s1 = load ptr, ptr %s, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !104
  %match.res = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  %is.null = icmp eq i64 %v.i64, 0, !dbg !104
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !104

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !104
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !104
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !104
  br label %tag.done, !dbg !104

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !104
  br label %tag.done, !dbg !104

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !104
  %ctor.ptr = call ptr @Stmt.Expr(), !dbg !104
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !104
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !104
  %ctag = zext i8 %ctag.i8 to i64, !dbg !104
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !104
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !104

match.end:                                        ; preds = %match.arm252, %match.next248, %match.arm242, %match.arm223, %match.arm204, %match.end178, %match.arm96, %match.end79, %match.arm37, %match.end22, %match.arm
  %match.val261 = load i64, ptr %match.res, align 8, !dbg !104
  ret void, !dbg !104

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !104
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !104
  %self2 = load i64, ptr %self, align 8, !dbg !104
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !104
  %fget = call i64 @ExprStmt.__field_get_expr(ptr %xm.ptr), !dbg !104
  %emap3 = load i64, ptr %emap, align 8, !dbg !104
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !104
  %a.ptr5 = inttoptr i64 %fget to ptr, !dbg !104
  %a.ptr6 = inttoptr i64 %emap3 to ptr, !dbg !104
  %a.ptr7 = inttoptr i64 %ctx4 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr, ptr %a.ptr5, ptr %a.ptr6, ptr %a.ptr7), !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  br label %match.end, !dbg !104

match.next:                                       ; preds = %tag.done
  %ctor.ptr9 = call ptr @Stmt.Return(), !dbg !104
  %ctag.ptr10 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr9, i32 0, i32 0, !dbg !104
  %ctag.i811 = load i8, ptr %ctag.ptr10, align 1, !dbg !104
  %ctag12 = zext i8 %ctag.i811 to i64, !dbg !104
  %match.cmp13 = icmp eq i64 %tag, %ctag12, !dbg !104
  br i1 %match.cmp13, label %match.arm8, label %match.next14, !dbg !104

match.arm8:                                       ; preds = %match.next
  %subj.ptr215 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr16 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr215, i32 0, i32 1, !dbg !104
  %payload17 = load i64, ptr %pay.ptr16, align 8, !dbg !104
  %xm.ptr18 = inttoptr i64 %payload17 to ptr, !dbg !104
  %fget19 = call i64 @ReturnStmt.__field_get_value(ptr %xm.ptr18), !dbg !104
  %match.res20 = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res20, align 8, !dbg !104
  %tag21 = and i64 %fget19, 255, !dbg !104
  %tag.val = call i64 @Option.Some(), !dbg !104
  %match.cmp24 = icmp eq i64 %tag21, %tag.val, !dbg !104
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !104

match.next14:                                     ; preds = %match.next
  %ctor.ptr38 = call ptr @Stmt.Assign(), !dbg !104
  %ctag.ptr39 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr38, i32 0, i32 0, !dbg !104
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !104
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !104
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !104
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !104

match.end22:                                      ; preds = %match.arm34, %match.next25, %match.arm23
  %match.val = load i64, ptr %match.res20, align 8, !dbg !104
  store i64 %match.val, ptr %match.res, align 8, !dbg !104
  br label %match.end, !dbg !104

match.arm23:                                      ; preds = %match.arm8
  %payload26 = ashr i64 %fget19, 8, !dbg !104
  %self27 = load i64, ptr %self, align 8, !dbg !104
  %emap28 = load i64, ptr %emap, align 8, !dbg !104
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr30 = inttoptr i64 %self27 to ptr, !dbg !104
  %a.ptr31 = inttoptr i64 %payload26 to ptr, !dbg !104
  %a.ptr32 = inttoptr i64 %emap28 to ptr, !dbg !104
  %a.ptr33 = inttoptr i64 %ctx29 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33), !dbg !104
  store i64 0, ptr %match.res20, align 8, !dbg !104
  br label %match.end22, !dbg !104

match.next25:                                     ; preds = %match.arm8
  %tag.val35 = call i64 @Option.None(), !dbg !104
  %match.cmp36 = icmp eq i64 %tag21, %tag.val35, !dbg !104
  br i1 %match.cmp36, label %match.arm34, label %match.end22, !dbg !104

match.arm34:                                      ; preds = %match.next25
  br label %match.end22, !dbg !104

match.arm37:                                      ; preds = %match.next14
  %subj.ptr244 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr45 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr244, i32 0, i32 1, !dbg !104
  %payload46 = load i64, ptr %pay.ptr45, align 8, !dbg !104
  %self47 = load i64, ptr %self, align 8, !dbg !104
  %xm.ptr48 = inttoptr i64 %payload46 to ptr, !dbg !104
  %fget49 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr48), !dbg !104
  %emap50 = load i64, ptr %emap, align 8, !dbg !104
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr52 = inttoptr i64 %self47 to ptr, !dbg !104
  %a.ptr53 = inttoptr i64 %fget49 to ptr, !dbg !104
  %a.ptr54 = inttoptr i64 %emap50 to ptr, !dbg !104
  %a.ptr55 = inttoptr i64 %ctx51 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr52, ptr %a.ptr53, ptr %a.ptr54, ptr %a.ptr55), !dbg !104
  %self56 = load i64, ptr %self, align 8, !dbg !104
  %xm.ptr57 = inttoptr i64 %payload46 to ptr, !dbg !104
  %fget58 = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr57), !dbg !104
  %emap59 = load i64, ptr %emap, align 8, !dbg !104
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr61 = inttoptr i64 %self56 to ptr, !dbg !104
  %a.ptr62 = inttoptr i64 %fget58 to ptr, !dbg !104
  %a.ptr63 = inttoptr i64 %emap59 to ptr, !dbg !104
  %a.ptr64 = inttoptr i64 %ctx60 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr61, ptr %a.ptr62, ptr %a.ptr63, ptr %a.ptr64), !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  br label %match.end, !dbg !104

match.next43:                                     ; preds = %match.next14
  %ctor.ptr66 = call ptr @Stmt.VarDecl(), !dbg !104
  %ctag.ptr67 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr66, i32 0, i32 0, !dbg !104
  %ctag.i868 = load i8, ptr %ctag.ptr67, align 1, !dbg !104
  %ctag69 = zext i8 %ctag.i868 to i64, !dbg !104
  %match.cmp70 = icmp eq i64 %tag, %ctag69, !dbg !104
  br i1 %match.cmp70, label %match.arm65, label %match.next71, !dbg !104

match.arm65:                                      ; preds = %match.next43
  %subj.ptr272 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr73 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr272, i32 0, i32 1, !dbg !104
  %payload74 = load i64, ptr %pay.ptr73, align 8, !dbg !104
  %xm.ptr75 = inttoptr i64 %payload74 to ptr, !dbg !104
  %fget76 = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr75), !dbg !104
  %match.res77 = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res77, align 8, !dbg !104
  %tag78 = and i64 %fget76, 255, !dbg !104
  %tag.val81 = call i64 @Option.Some(), !dbg !104
  %match.cmp82 = icmp eq i64 %tag78, %tag.val81, !dbg !104
  br i1 %match.cmp82, label %match.arm80, label %match.next83, !dbg !104

match.next71:                                     ; preds = %match.next43
  %ctor.ptr97 = call ptr @Stmt.ConstDecl(), !dbg !104
  %ctag.ptr98 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr97, i32 0, i32 0, !dbg !104
  %ctag.i899 = load i8, ptr %ctag.ptr98, align 1, !dbg !104
  %ctag100 = zext i8 %ctag.i899 to i64, !dbg !104
  %match.cmp101 = icmp eq i64 %tag, %ctag100, !dbg !104
  br i1 %match.cmp101, label %match.arm96, label %match.next102, !dbg !104

match.end79:                                      ; preds = %match.arm92, %match.next83, %match.arm80
  %match.val95 = load i64, ptr %match.res77, align 8, !dbg !104
  store i64 %match.val95, ptr %match.res, align 8, !dbg !104
  br label %match.end, !dbg !104

match.arm80:                                      ; preds = %match.arm65
  %payload84 = ashr i64 %fget76, 8, !dbg !104
  %self85 = load i64, ptr %self, align 8, !dbg !104
  %emap86 = load i64, ptr %emap, align 8, !dbg !104
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr88 = inttoptr i64 %self85 to ptr, !dbg !104
  %a.ptr89 = inttoptr i64 %payload84 to ptr, !dbg !104
  %a.ptr90 = inttoptr i64 %emap86 to ptr, !dbg !104
  %a.ptr91 = inttoptr i64 %ctx87 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr88, ptr %a.ptr89, ptr %a.ptr90, ptr %a.ptr91), !dbg !104
  store i64 0, ptr %match.res77, align 8, !dbg !104
  br label %match.end79, !dbg !104

match.next83:                                     ; preds = %match.arm65
  %tag.val93 = call i64 @Option.None(), !dbg !104
  %match.cmp94 = icmp eq i64 %tag78, %tag.val93, !dbg !104
  br i1 %match.cmp94, label %match.arm92, label %match.end79, !dbg !104

match.arm92:                                      ; preds = %match.next83
  br label %match.end79, !dbg !104

match.arm96:                                      ; preds = %match.next71
  %subj.ptr2103 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr104 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2103, i32 0, i32 1, !dbg !104
  %payload105 = load i64, ptr %pay.ptr104, align 8, !dbg !104
  %self106 = load i64, ptr %self, align 8, !dbg !104
  %xm.ptr107 = inttoptr i64 %payload105 to ptr, !dbg !104
  %fget108 = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr107), !dbg !104
  %emap109 = load i64, ptr %emap, align 8, !dbg !104
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr111 = inttoptr i64 %self106 to ptr, !dbg !104
  %a.ptr112 = inttoptr i64 %fget108 to ptr, !dbg !104
  %a.ptr113 = inttoptr i64 %emap109 to ptr, !dbg !104
  %a.ptr114 = inttoptr i64 %ctx110 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr111, ptr %a.ptr112, ptr %a.ptr113, ptr %a.ptr114), !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  br label %match.end, !dbg !104

match.next102:                                    ; preds = %match.next71
  %ctor.ptr116 = call ptr @Stmt.For(), !dbg !104
  %ctag.ptr117 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr116, i32 0, i32 0, !dbg !104
  %ctag.i8118 = load i8, ptr %ctag.ptr117, align 1, !dbg !104
  %ctag119 = zext i8 %ctag.i8118 to i64, !dbg !104
  %match.cmp120 = icmp eq i64 %tag, %ctag119, !dbg !104
  br i1 %match.cmp120, label %match.arm115, label %match.next121, !dbg !104

match.arm115:                                     ; preds = %match.next102
  %subj.ptr2122 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr123 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2122, i32 0, i32 1, !dbg !104
  %payload124 = load i64, ptr %pay.ptr123, align 8, !dbg !104
  %xm.ptr125 = inttoptr i64 %payload124 to ptr, !dbg !104
  %fget126 = call i64 @ForStmt.__field_get_iter(ptr %xm.ptr125), !dbg !104
  %match.res127 = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res127, align 8, !dbg !104
  %tag128 = and i64 %fget126, 255, !dbg !104
  %tag.val131 = call i64 @Option.Some(), !dbg !104
  %match.cmp132 = icmp eq i64 %tag128, %tag.val131, !dbg !104
  br i1 %match.cmp132, label %match.arm130, label %match.next133, !dbg !104

match.next121:                                    ; preds = %match.next102
  %ctor.ptr205 = call ptr @Stmt.Defer(), !dbg !104
  %ctag.ptr206 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr205, i32 0, i32 0, !dbg !104
  %ctag.i8207 = load i8, ptr %ctag.ptr206, align 1, !dbg !104
  %ctag208 = zext i8 %ctag.i8207 to i64, !dbg !104
  %match.cmp209 = icmp eq i64 %tag, %ctag208, !dbg !104
  br i1 %match.cmp209, label %match.arm204, label %match.next210, !dbg !104

match.end129:                                     ; preds = %match.arm142, %match.next133, %match.arm130
  %match.val145 = load i64, ptr %match.res127, align 8, !dbg !104
  %xm.ptr146 = inttoptr i64 %payload124 to ptr, !dbg !104
  %fget147 = call i64 @ForStmt.__field_get_range(ptr %xm.ptr146), !dbg !104
  %match.res148 = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res148, align 8, !dbg !104
  %tag149 = and i64 %fget147, 255, !dbg !104
  %tag.val152 = call i64 @Option.Some(), !dbg !104
  %match.cmp153 = icmp eq i64 %tag149, %tag.val152, !dbg !104
  br i1 %match.cmp153, label %match.arm151, label %match.next154, !dbg !104

match.arm130:                                     ; preds = %match.arm115
  %payload134 = ashr i64 %fget126, 8, !dbg !104
  %self135 = load i64, ptr %self, align 8, !dbg !104
  %emap136 = load i64, ptr %emap, align 8, !dbg !104
  %ctx137 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr138 = inttoptr i64 %self135 to ptr, !dbg !104
  %a.ptr139 = inttoptr i64 %payload134 to ptr, !dbg !104
  %a.ptr140 = inttoptr i64 %emap136 to ptr, !dbg !104
  %a.ptr141 = inttoptr i64 %ctx137 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr138, ptr %a.ptr139, ptr %a.ptr140, ptr %a.ptr141), !dbg !104
  store i64 0, ptr %match.res127, align 8, !dbg !104
  br label %match.end129, !dbg !104

match.next133:                                    ; preds = %match.arm115
  %tag.val143 = call i64 @Option.None(), !dbg !104
  %match.cmp144 = icmp eq i64 %tag128, %tag.val143, !dbg !104
  br i1 %match.cmp144, label %match.arm142, label %match.end129, !dbg !104

match.arm142:                                     ; preds = %match.next133
  br label %match.end129, !dbg !104

match.end150:                                     ; preds = %match.arm170, %match.next154, %match.arm151
  %match.val173 = load i64, ptr %match.res148, align 8, !dbg !104
  %xm.ptr174 = inttoptr i64 %payload124 to ptr, !dbg !104
  %fget175 = call i64 @ForStmt.__field_get_cond(ptr %xm.ptr174), !dbg !104
  %match.res176 = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res176, align 8, !dbg !104
  %tag177 = and i64 %fget175, 255, !dbg !104
  %tag.val180 = call i64 @Option.Some(), !dbg !104
  %match.cmp181 = icmp eq i64 %tag177, %tag.val180, !dbg !104
  br i1 %match.cmp181, label %match.arm179, label %match.next182, !dbg !104

match.arm151:                                     ; preds = %match.end129
  %payload155 = ashr i64 %fget147, 8, !dbg !104
  %self156 = load i64, ptr %self, align 8, !dbg !104
  %emap157 = load i64, ptr %emap, align 8, !dbg !104
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr159 = inttoptr i64 %self156 to ptr, !dbg !104
  %a.ptr160 = inttoptr i64 %payload155 to ptr, !dbg !104
  %a.ptr161 = inttoptr i64 %emap157 to ptr, !dbg !104
  %a.ptr162 = inttoptr i64 %ctx158 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr159, ptr %a.ptr160, ptr %a.ptr161, ptr %a.ptr162), !dbg !104
  %self163 = load i64, ptr %self, align 8, !dbg !104
  %emap164 = load i64, ptr %emap, align 8, !dbg !104
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr166 = inttoptr i64 %self163 to ptr, !dbg !104
  %a.ptr167 = inttoptr i64 %payload155 to ptr, !dbg !104
  %a.ptr168 = inttoptr i64 %emap164 to ptr, !dbg !104
  %a.ptr169 = inttoptr i64 %ctx165 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr166, ptr %a.ptr167, ptr %a.ptr168, ptr %a.ptr169), !dbg !104
  store i64 0, ptr %match.res148, align 8, !dbg !104
  br label %match.end150, !dbg !104

match.next154:                                    ; preds = %match.end129
  %tag.val171 = call i64 @Option.None(), !dbg !104
  %match.cmp172 = icmp eq i64 %tag149, %tag.val171, !dbg !104
  br i1 %match.cmp172, label %match.arm170, label %match.end150, !dbg !104

match.arm170:                                     ; preds = %match.next154
  br label %match.end150, !dbg !104

match.end178:                                     ; preds = %match.arm191, %match.next182, %match.arm179
  %match.val194 = load i64, ptr %match.res176, align 8, !dbg !104
  %self195 = load i64, ptr %self, align 8, !dbg !104
  %xm.ptr196 = inttoptr i64 %payload124 to ptr, !dbg !104
  %fget197 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr196), !dbg !104
  %emap198 = load i64, ptr %emap, align 8, !dbg !104
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr200 = inttoptr i64 %self195 to ptr, !dbg !104
  %a.ptr201 = inttoptr i64 %fget197 to ptr, !dbg !104
  %a.ptr202 = inttoptr i64 %emap198 to ptr, !dbg !104
  %a.ptr203 = inttoptr i64 %ctx199 to ptr, !dbg !104
  call void @Checker.walk_async_block(ptr %a.ptr200, ptr %a.ptr201, ptr %a.ptr202, ptr %a.ptr203), !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  br label %match.end, !dbg !104

match.arm179:                                     ; preds = %match.end150
  %payload183 = ashr i64 %fget175, 8, !dbg !104
  %self184 = load i64, ptr %self, align 8, !dbg !104
  %emap185 = load i64, ptr %emap, align 8, !dbg !104
  %ctx186 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr187 = inttoptr i64 %self184 to ptr, !dbg !104
  %a.ptr188 = inttoptr i64 %payload183 to ptr, !dbg !104
  %a.ptr189 = inttoptr i64 %emap185 to ptr, !dbg !104
  %a.ptr190 = inttoptr i64 %ctx186 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr187, ptr %a.ptr188, ptr %a.ptr189, ptr %a.ptr190), !dbg !104
  store i64 0, ptr %match.res176, align 8, !dbg !104
  br label %match.end178, !dbg !104

match.next182:                                    ; preds = %match.end150
  %tag.val192 = call i64 @Option.None(), !dbg !104
  %match.cmp193 = icmp eq i64 %tag177, %tag.val192, !dbg !104
  br i1 %match.cmp193, label %match.arm191, label %match.end178, !dbg !104

match.arm191:                                     ; preds = %match.next182
  br label %match.end178, !dbg !104

match.arm204:                                     ; preds = %match.next121
  %subj.ptr2211 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr212 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2211, i32 0, i32 1, !dbg !104
  %payload213 = load i64, ptr %pay.ptr212, align 8, !dbg !104
  %self214 = load i64, ptr %self, align 8, !dbg !104
  %xm.ptr215 = inttoptr i64 %payload213 to ptr, !dbg !104
  %fget216 = call i64 @DeferStmt.__field_get_call(ptr %xm.ptr215), !dbg !104
  %emap217 = load i64, ptr %emap, align 8, !dbg !104
  %ctx218 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr219 = inttoptr i64 %self214 to ptr, !dbg !104
  %a.ptr220 = inttoptr i64 %fget216 to ptr, !dbg !104
  %a.ptr221 = inttoptr i64 %emap217 to ptr, !dbg !104
  %a.ptr222 = inttoptr i64 %ctx218 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr219, ptr %a.ptr220, ptr %a.ptr221, ptr %a.ptr222), !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  br label %match.end, !dbg !104

match.next210:                                    ; preds = %match.next121
  %ctor.ptr224 = call ptr @Stmt.Errdefer(), !dbg !104
  %ctag.ptr225 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr224, i32 0, i32 0, !dbg !104
  %ctag.i8226 = load i8, ptr %ctag.ptr225, align 1, !dbg !104
  %ctag227 = zext i8 %ctag.i8226 to i64, !dbg !104
  %match.cmp228 = icmp eq i64 %tag, %ctag227, !dbg !104
  br i1 %match.cmp228, label %match.arm223, label %match.next229, !dbg !104

match.arm223:                                     ; preds = %match.next210
  %subj.ptr2230 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr231 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2230, i32 0, i32 1, !dbg !104
  %payload232 = load i64, ptr %pay.ptr231, align 8, !dbg !104
  %self233 = load i64, ptr %self, align 8, !dbg !104
  %xm.ptr234 = inttoptr i64 %payload232 to ptr, !dbg !104
  %fget235 = call i64 @ErrdeferStmt.__field_get_call(ptr %xm.ptr234), !dbg !104
  %emap236 = load i64, ptr %emap, align 8, !dbg !104
  %ctx237 = load i64, ptr %ctx, align 8, !dbg !104
  %a.ptr238 = inttoptr i64 %self233 to ptr, !dbg !104
  %a.ptr239 = inttoptr i64 %fget235 to ptr, !dbg !104
  %a.ptr240 = inttoptr i64 %emap236 to ptr, !dbg !104
  %a.ptr241 = inttoptr i64 %ctx237 to ptr, !dbg !104
  call void @Checker.walk_async_expr(ptr %a.ptr238, ptr %a.ptr239, ptr %a.ptr240, ptr %a.ptr241), !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  br label %match.end, !dbg !104

match.next229:                                    ; preds = %match.next210
  %ctor.ptr243 = call ptr @Stmt.Break(), !dbg !104
  %ctag.ptr244 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr243, i32 0, i32 0, !dbg !104
  %ctag.i8245 = load i8, ptr %ctag.ptr244, align 1, !dbg !104
  %ctag246 = zext i8 %ctag.i8245 to i64, !dbg !104
  %match.cmp247 = icmp eq i64 %tag, %ctag246, !dbg !104
  br i1 %match.cmp247, label %match.arm242, label %match.next248, !dbg !104

match.arm242:                                     ; preds = %match.next229
  %subj.ptr2249 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr250 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2249, i32 0, i32 1, !dbg !104
  %payload251 = load i64, ptr %pay.ptr250, align 8, !dbg !104
  br label %match.end, !dbg !104

match.next248:                                    ; preds = %match.next229
  %ctor.ptr253 = call ptr @Stmt.Continue(), !dbg !104
  %ctag.ptr254 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr253, i32 0, i32 0, !dbg !104
  %ctag.i8255 = load i8, ptr %ctag.ptr254, align 1, !dbg !104
  %ctag256 = zext i8 %ctag.i8255 to i64, !dbg !104
  %match.cmp257 = icmp eq i64 %tag, %ctag256, !dbg !104
  br i1 %match.cmp257, label %match.arm252, label %match.end, !dbg !104

match.arm252:                                     ; preds = %match.next248
  %subj.ptr2258 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr259 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2258, i32 0, i32 1, !dbg !104
  %payload260 = load i64, ptr %pay.ptr259, align 8, !dbg !104
  br label %match.end, !dbg !104
}

declare i64 @Stmt.Expr()

define void @Checker.walk_async_expr(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !106 {
entry:
  %self = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %self, align 8, !dbg !104
  %e = alloca ptr, align 8, !dbg !104
  store ptr %1, ptr %e, align 8, !dbg !104
  %emap = alloca i64, align 8, !dbg !104
  store ptr %2, ptr %emap, align 8, !dbg !104
  %ctx = alloca i64, align 8, !dbg !104
  store i64 %3, ptr %ctx, align 8, !dbg !104
  %e1 = load ptr, ptr %e, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !104
  %match.res = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  %is.null = icmp eq i64 %v.i64, 0, !dbg !104
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !104

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !104
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !104
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !104
  br label %tag.done, !dbg !104

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !104
  br label %tag.done, !dbg !104

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !104
  %ctor.ptr = call ptr @Expr.Call(), !dbg !104
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !104
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !104
  %ctag = zext i8 %ctag.i8 to i64, !dbg !104
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !104
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !104

match.end:                                        ; preds = %match.arm584, %match.arm559, %match.arm542, %match.arm523, %match.arm504, %while.end488, %match.end456, %match.arm392, %match.arm373, %match.arm345, %match.arm308, %match.end291, %match.arm219, %match.arm200, %while.end183, %match.arm140, %match.end124, %match.arm73, %match.arm45, %match.end24
  %match.val585 = load i64, ptr %match.res, align 8, !dbg !127
  ret void, !dbg !127

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !104
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !104
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !104
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !128
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !128
  %args = alloca i64, align 8, !dbg !128
  store i64 %fget, ptr %args, align 8, !dbg !128
    #dbg_declare(ptr %args, !108, !DIExpression(), !129)
  %call = call i64 @List.len(i64 %fget), !dbg !130
  %an = alloca i64, align 8, !dbg !130
  store i64 %call, ptr %an, align 8, !dbg !130
    #dbg_declare(ptr %an, !109, !DIExpression(), !131)
  %ai = alloca i64, align 8, !dbg !132
  store i64 0, ptr %ai, align 8, !dbg !132
    #dbg_declare(ptr %ai, !110, !DIExpression(), !133)
  br label %while.cond, !dbg !134

match.next:                                       ; preds = %tag.done
  %ctor.ptr46 = call ptr @Expr.Binary(), !dbg !135
  %ctag.ptr47 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr46, i32 0, i32 0, !dbg !135
  %ctag.i848 = load i8, ptr %ctag.ptr47, align 1, !dbg !135
  %ctag49 = zext i8 %ctag.i848 to i64, !dbg !135
  %match.cmp50 = icmp eq i64 %tag, %ctag49, !dbg !135
  br i1 %match.cmp50, label %match.arm45, label %match.next51, !dbg !135

while.cond:                                       ; preds = %while.body, %match.arm
  %ai2 = load i64, ptr %ai, align 8, !dbg !134
  %lt = icmp slt i64 %ai2, %call, !dbg !134
  %lt.i64 = zext i1 %lt to i64, !dbg !134
  %cond = trunc i64 %lt.i64 to i1, !dbg !134
  br i1 %cond, label %while.body, label %while.end, !dbg !134

while.body:                                       ; preds = %while.cond
  %ai3 = load i64, ptr %ai, align 8, !dbg !136
  %idx = call i64 @List.__index(i64 %fget, i64 %ai3), !dbg !136
  %a = alloca i64, align 8, !dbg !136
  store i64 %idx, ptr %a, align 8, !dbg !136
    #dbg_declare(ptr %a, !111, !DIExpression(), !137)
  %self4 = load i64, ptr %self, align 8, !dbg !136
  %emap5 = load i64, ptr %emap, align 8, !dbg !136
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !136
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !136
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !136
  %a.ptr8 = inttoptr i64 %emap5 to ptr, !dbg !136
  %a.ptr9 = inttoptr i64 %ctx6 to ptr, !dbg !136
  call void @Checker.walk_async_expr(ptr %a.ptr, ptr %a.ptr7, ptr %a.ptr8, ptr %a.ptr9), !dbg !136
  %ai10 = load i64, ptr %ai, align 8, !dbg !135
  %add = add i64 %ai10, 1, !dbg !135
  store i64 %add, ptr %ai, align 8, !dbg !135
  br label %while.cond, !dbg !135

while.end:                                        ; preds = %while.cond
  %xm.ptr11 = inttoptr i64 %payload to ptr, !dbg !135
  %fget12 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr11), !dbg !135
  %match.res13 = alloca i64, align 8, !dbg !135
  store i64 0, ptr %match.res13, align 8, !dbg !135
  %is.null14 = icmp eq i64 %fget12, 0, !dbg !135
  br i1 %is.null14, label %tag.null16, label %tag.gep15, !dbg !135

tag.gep15:                                        ; preds = %while.end
  %subj.ptr18 = inttoptr i64 %fget12 to ptr, !dbg !135
  %tag.ptr19 = getelementptr inbounds nuw %Expr, ptr %subj.ptr18, i32 0, i32 0, !dbg !135
  %tag.i820 = load i8, ptr %tag.ptr19, align 1, !dbg !135
  %tag.ext21 = zext i8 %tag.i820 to i64, !dbg !135
  br label %tag.done17, !dbg !135

tag.null16:                                       ; preds = %while.end
  %tag.mask22 = and i64 %fget12, 255, !dbg !135
  br label %tag.done17, !dbg !135

tag.done17:                                       ; preds = %tag.null16, %tag.gep15
  %tag23 = phi i64 [ %tag.ext21, %tag.gep15 ], [ %tag.mask22, %tag.null16 ], !dbg !135
  %ctor.ptr26 = call ptr @Expr.Ident(), !dbg !135
  %ctag.ptr27 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr26, i32 0, i32 0, !dbg !135
  %ctag.i828 = load i8, ptr %ctag.ptr27, align 1, !dbg !135
  %ctag29 = zext i8 %ctag.i828 to i64, !dbg !135
  %match.cmp30 = icmp eq i64 %tag23, %ctag29, !dbg !135
  br i1 %match.cmp30, label %match.arm25, label %match.next31, !dbg !135

match.end24:                                      ; preds = %match.arm35, %match.arm25
  %match.val = load i64, ptr %match.res13, align 8, !dbg !135
  store i64 %match.val, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135

match.arm25:                                      ; preds = %tag.done17
  %subj.ptr232 = inttoptr i64 %fget12 to ptr, !dbg !135
  %pay.ptr33 = getelementptr inbounds nuw %Expr, ptr %subj.ptr232, i32 0, i32 1, !dbg !135
  %payload34 = load i64, ptr %pay.ptr33, align 8, !dbg !135
  br label %match.end24, !dbg !135

match.next31:                                     ; preds = %tag.done17
  br label %match.arm35, !dbg !135

match.arm35:                                      ; preds = %match.next31
  %self36 = load i64, ptr %self, align 8, !dbg !135
  %xm.ptr37 = inttoptr i64 %payload to ptr, !dbg !135
  %fget38 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr37), !dbg !135
  %emap39 = load i64, ptr %emap, align 8, !dbg !135
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !135
  %a.ptr41 = inttoptr i64 %self36 to ptr, !dbg !135
  %a.ptr42 = inttoptr i64 %fget38 to ptr, !dbg !135
  %a.ptr43 = inttoptr i64 %emap39 to ptr, !dbg !135
  %a.ptr44 = inttoptr i64 %ctx40 to ptr, !dbg !135
  call void @Checker.walk_async_expr(ptr %a.ptr41, ptr %a.ptr42, ptr %a.ptr43, ptr %a.ptr44), !dbg !135
  store i64 0, ptr %match.res13, align 8, !dbg !135
  br label %match.end24, !dbg !135

match.arm45:                                      ; preds = %match.next
  %subj.ptr252 = inttoptr i64 %v.i64 to ptr, !dbg !135
  %pay.ptr53 = getelementptr inbounds nuw %Expr, ptr %subj.ptr252, i32 0, i32 1, !dbg !135
  %payload54 = load i64, ptr %pay.ptr53, align 8, !dbg !135
  %self55 = load i64, ptr %self, align 8, !dbg !135
  %xm.ptr56 = inttoptr i64 %payload54 to ptr, !dbg !135
  %fget57 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr56), !dbg !135
  %emap58 = load i64, ptr %emap, align 8, !dbg !135
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !135
  %a.ptr60 = inttoptr i64 %self55 to ptr, !dbg !135
  %a.ptr61 = inttoptr i64 %fget57 to ptr, !dbg !135
  %a.ptr62 = inttoptr i64 %emap58 to ptr, !dbg !135
  %a.ptr63 = inttoptr i64 %ctx59 to ptr, !dbg !135
  call void @Checker.walk_async_expr(ptr %a.ptr60, ptr %a.ptr61, ptr %a.ptr62, ptr %a.ptr63), !dbg !135
  %self64 = load i64, ptr %self, align 8, !dbg !135
  %xm.ptr65 = inttoptr i64 %payload54 to ptr, !dbg !135
  %fget66 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr65), !dbg !135
  %emap67 = load i64, ptr %emap, align 8, !dbg !135
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !135
  %a.ptr69 = inttoptr i64 %self64 to ptr, !dbg !135
  %a.ptr70 = inttoptr i64 %fget66 to ptr, !dbg !135
  %a.ptr71 = inttoptr i64 %emap67 to ptr, !dbg !135
  %a.ptr72 = inttoptr i64 %ctx68 to ptr, !dbg !135
  call void @Checker.walk_async_expr(ptr %a.ptr69, ptr %a.ptr70, ptr %a.ptr71, ptr %a.ptr72), !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135

match.next51:                                     ; preds = %match.next
  %ctor.ptr74 = call ptr @Expr.Unary(), !dbg !135
  %ctag.ptr75 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr74, i32 0, i32 0, !dbg !135
  %ctag.i876 = load i8, ptr %ctag.ptr75, align 1, !dbg !135
  %ctag77 = zext i8 %ctag.i876 to i64, !dbg !135
  %match.cmp78 = icmp eq i64 %tag, %ctag77, !dbg !135
  br i1 %match.cmp78, label %match.arm73, label %match.next79, !dbg !135

match.arm73:                                      ; preds = %match.next51
  %subj.ptr280 = inttoptr i64 %v.i64 to ptr, !dbg !135
  %pay.ptr81 = getelementptr inbounds nuw %Expr, ptr %subj.ptr280, i32 0, i32 1, !dbg !135
  %payload82 = load i64, ptr %pay.ptr81, align 8, !dbg !135
  %self83 = load i64, ptr %self, align 8, !dbg !135
  %xm.ptr84 = inttoptr i64 %payload82 to ptr, !dbg !135
  %fget85 = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr84), !dbg !135
  %emap86 = load i64, ptr %emap, align 8, !dbg !135
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !135
  %a.ptr88 = inttoptr i64 %self83 to ptr, !dbg !135
  %a.ptr89 = inttoptr i64 %fget85 to ptr, !dbg !135
  %a.ptr90 = inttoptr i64 %emap86 to ptr, !dbg !135
  %a.ptr91 = inttoptr i64 %ctx87 to ptr, !dbg !135
  call void @Checker.walk_async_expr(ptr %a.ptr88, ptr %a.ptr89, ptr %a.ptr90, ptr %a.ptr91), !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135

match.next79:                                     ; preds = %match.next51
  %ctor.ptr93 = call ptr @Expr.If(), !dbg !135
  %ctag.ptr94 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr93, i32 0, i32 0, !dbg !135
  %ctag.i895 = load i8, ptr %ctag.ptr94, align 1, !dbg !135
  %ctag96 = zext i8 %ctag.i895 to i64, !dbg !135
  %match.cmp97 = icmp eq i64 %tag, %ctag96, !dbg !135
  br i1 %match.cmp97, label %match.arm92, label %match.next98, !dbg !135

match.arm92:                                      ; preds = %match.next79
  %subj.ptr299 = inttoptr i64 %v.i64 to ptr, !dbg !135
  %pay.ptr100 = getelementptr inbounds nuw %Expr, ptr %subj.ptr299, i32 0, i32 1, !dbg !135
  %payload101 = load i64, ptr %pay.ptr100, align 8, !dbg !135
  %self102 = load i64, ptr %self, align 8, !dbg !135
  %xm.ptr103 = inttoptr i64 %payload101 to ptr, !dbg !135
  %fget104 = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr103), !dbg !135
  %emap105 = load i64, ptr %emap, align 8, !dbg !135
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !135
  %a.ptr107 = inttoptr i64 %self102 to ptr, !dbg !135
  %a.ptr108 = inttoptr i64 %fget104 to ptr, !dbg !135
  %a.ptr109 = inttoptr i64 %emap105 to ptr, !dbg !135
  %a.ptr110 = inttoptr i64 %ctx106 to ptr, !dbg !135
  call void @Checker.walk_async_expr(ptr %a.ptr107, ptr %a.ptr108, ptr %a.ptr109, ptr %a.ptr110), !dbg !135
  %self111 = load i64, ptr %self, align 8, !dbg !135
  %xm.ptr112 = inttoptr i64 %payload101 to ptr, !dbg !135
  %fget113 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr112), !dbg !135
  %emap114 = load i64, ptr %emap, align 8, !dbg !135
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !135
  %a.ptr116 = inttoptr i64 %self111 to ptr, !dbg !135
  %a.ptr117 = inttoptr i64 %fget113 to ptr, !dbg !135
  %a.ptr118 = inttoptr i64 %emap114 to ptr, !dbg !135
  %a.ptr119 = inttoptr i64 %ctx115 to ptr, !dbg !135
  call void @Checker.walk_async_block(ptr %a.ptr116, ptr %a.ptr117, ptr %a.ptr118, ptr %a.ptr119), !dbg !135
  %xm.ptr120 = inttoptr i64 %payload101 to ptr, !dbg !135
  %fget121 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr120), !dbg !135
  %match.res122 = alloca i64, align 8, !dbg !135
  store i64 0, ptr %match.res122, align 8, !dbg !135
  %tag123 = and i64 %fget121, 255, !dbg !135
  %tag.val = call i64 @Option.Some(), !dbg !135
  %match.cmp126 = icmp eq i64 %tag123, %tag.val, !dbg !135
  br i1 %match.cmp126, label %match.arm125, label %match.next127, !dbg !135

match.next98:                                     ; preds = %match.next79
  %ctor.ptr141 = call ptr @Expr.Block(), !dbg !135
  %ctag.ptr142 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr141, i32 0, i32 0, !dbg !135
  %ctag.i8143 = load i8, ptr %ctag.ptr142, align 1, !dbg !135
  %ctag144 = zext i8 %ctag.i8143 to i64, !dbg !135
  %match.cmp145 = icmp eq i64 %tag, %ctag144, !dbg !135
  br i1 %match.cmp145, label %match.arm140, label %match.next146, !dbg !135

match.end124:                                     ; preds = %match.arm136, %match.next127, %match.arm125
  %match.val139 = load i64, ptr %match.res122, align 8, !dbg !135
  store i64 %match.val139, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135

match.arm125:                                     ; preds = %match.arm92
  %payload128 = ashr i64 %fget121, 8, !dbg !135
  %self129 = load i64, ptr %self, align 8, !dbg !135
  %emap130 = load i64, ptr %emap, align 8, !dbg !135
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !135
  %a.ptr132 = inttoptr i64 %self129 to ptr, !dbg !135
  %a.ptr133 = inttoptr i64 %payload128 to ptr, !dbg !135
  %a.ptr134 = inttoptr i64 %emap130 to ptr, !dbg !135
  %a.ptr135 = inttoptr i64 %ctx131 to ptr, !dbg !135
  call void @Checker.walk_async_expr(ptr %a.ptr132, ptr %a.ptr133, ptr %a.ptr134, ptr %a.ptr135), !dbg !135
  store i64 0, ptr %match.res122, align 8, !dbg !135
  br label %match.end124, !dbg !135

match.next127:                                    ; preds = %match.arm92
  %tag.val137 = call i64 @Option.None(), !dbg !135
  %match.cmp138 = icmp eq i64 %tag123, %tag.val137, !dbg !135
  br i1 %match.cmp138, label %match.arm136, label %match.end124, !dbg !135

match.arm136:                                     ; preds = %match.next127
  br label %match.end124, !dbg !135

match.arm140:                                     ; preds = %match.next98
  %subj.ptr2147 = inttoptr i64 %v.i64 to ptr, !dbg !135
  %pay.ptr148 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2147, i32 0, i32 1, !dbg !135
  %payload149 = load i64, ptr %pay.ptr148, align 8, !dbg !135
  %self150 = load i64, ptr %self, align 8, !dbg !135
  %emap151 = load i64, ptr %emap, align 8, !dbg !135
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !135
  %a.ptr153 = inttoptr i64 %self150 to ptr, !dbg !135
  %a.ptr154 = inttoptr i64 %payload149 to ptr, !dbg !135
  %a.ptr155 = inttoptr i64 %emap151 to ptr, !dbg !135
  %a.ptr156 = inttoptr i64 %ctx152 to ptr, !dbg !135
  call void @Checker.walk_async_block(ptr %a.ptr153, ptr %a.ptr154, ptr %a.ptr155, ptr %a.ptr156), !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135

match.next146:                                    ; preds = %match.next98
  %ctor.ptr158 = call ptr @Expr.Match(), !dbg !135
  %ctag.ptr159 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr158, i32 0, i32 0, !dbg !135
  %ctag.i8160 = load i8, ptr %ctag.ptr159, align 1, !dbg !135
  %ctag161 = zext i8 %ctag.i8160 to i64, !dbg !135
  %match.cmp162 = icmp eq i64 %tag, %ctag161, !dbg !135
  br i1 %match.cmp162, label %match.arm157, label %match.next163, !dbg !135

match.arm157:                                     ; preds = %match.next146
  %subj.ptr2164 = inttoptr i64 %v.i64 to ptr, !dbg !135
  %pay.ptr165 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2164, i32 0, i32 1, !dbg !135
  %payload166 = load i64, ptr %pay.ptr165, align 8, !dbg !135
  %self167 = load i64, ptr %self, align 8, !dbg !135
  %xm.ptr168 = inttoptr i64 %payload166 to ptr, !dbg !135
  %fget169 = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr168), !dbg !135
  %emap170 = load i64, ptr %emap, align 8, !dbg !135
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !135
  %a.ptr172 = inttoptr i64 %self167 to ptr, !dbg !135
  %a.ptr173 = inttoptr i64 %fget169 to ptr, !dbg !135
  %a.ptr174 = inttoptr i64 %emap170 to ptr, !dbg !135
  %a.ptr175 = inttoptr i64 %ctx171 to ptr, !dbg !135
  call void @Checker.walk_async_expr(ptr %a.ptr172, ptr %a.ptr173, ptr %a.ptr174, ptr %a.ptr175), !dbg !135
  %xm.ptr176 = inttoptr i64 %payload166 to ptr, !dbg !138
  %fget177 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr176), !dbg !138
  %arms = alloca i64, align 8, !dbg !138
  store i64 %fget177, ptr %arms, align 8, !dbg !138
    #dbg_declare(ptr %arms, !112, !DIExpression(), !139)
  %call178 = call i64 @List.len(i64 %fget177), !dbg !140
  %an179 = alloca i64, align 8, !dbg !140
  store i64 %call178, ptr %an179, align 8, !dbg !140
    #dbg_declare(ptr %an179, !113, !DIExpression(), !141)
  %ai180 = alloca i64, align 8, !dbg !142
  store i64 0, ptr %ai180, align 8, !dbg !142
    #dbg_declare(ptr %ai180, !114, !DIExpression(), !143)
  br label %while.cond181, !dbg !144

match.next163:                                    ; preds = %match.next146
  %ctor.ptr201 = call ptr @Expr.Field(), !dbg !145
  %ctag.ptr202 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr201, i32 0, i32 0, !dbg !145
  %ctag.i8203 = load i8, ptr %ctag.ptr202, align 1, !dbg !145
  %ctag204 = zext i8 %ctag.i8203 to i64, !dbg !145
  %match.cmp205 = icmp eq i64 %tag, %ctag204, !dbg !145
  br i1 %match.cmp205, label %match.arm200, label %match.next206, !dbg !145

while.cond181:                                    ; preds = %while.body182, %match.arm157
  %ai184 = load i64, ptr %ai180, align 8, !dbg !144
  %lt185 = icmp slt i64 %ai184, %call178, !dbg !144
  %lt.i64186 = zext i1 %lt185 to i64, !dbg !144
  %cond187 = trunc i64 %lt.i64186 to i1, !dbg !144
  br i1 %cond187, label %while.body182, label %while.end183, !dbg !144

while.body182:                                    ; preds = %while.cond181
  %ai188 = load i64, ptr %ai180, align 8, !dbg !146
  %idx189 = call i64 @List.__index(i64 %fget177, i64 %ai188), !dbg !146
  %arm = alloca i64, align 8, !dbg !146
  store i64 %idx189, ptr %arm, align 8, !dbg !146
    #dbg_declare(ptr %arm, !115, !DIExpression(), !147)
  %call190 = call i64 @MatchArm.__field_get_body(i64 %idx189), !dbg !148
  %arm_body = alloca i64, align 8, !dbg !148
  store i64 %call190, ptr %arm_body, align 8, !dbg !148
    #dbg_declare(ptr %arm_body, !116, !DIExpression(), !149)
  %self191 = load i64, ptr %self, align 8, !dbg !148
  %emap192 = load i64, ptr %emap, align 8, !dbg !148
  %ctx193 = load i64, ptr %ctx, align 8, !dbg !148
  %a.ptr194 = inttoptr i64 %self191 to ptr, !dbg !148
  %a.ptr195 = inttoptr i64 %call190 to ptr, !dbg !148
  %a.ptr196 = inttoptr i64 %emap192 to ptr, !dbg !148
  %a.ptr197 = inttoptr i64 %ctx193 to ptr, !dbg !148
  call void @Checker.walk_async_expr(ptr %a.ptr194, ptr %a.ptr195, ptr %a.ptr196, ptr %a.ptr197), !dbg !148
  %ai198 = load i64, ptr %ai180, align 8, !dbg !145
  %add199 = add i64 %ai198, 1, !dbg !145
  store i64 %add199, ptr %ai180, align 8, !dbg !145
  br label %while.cond181, !dbg !145

while.end183:                                     ; preds = %while.cond181
  br label %match.end, !dbg !145

match.arm200:                                     ; preds = %match.next163
  %subj.ptr2207 = inttoptr i64 %v.i64 to ptr, !dbg !145
  %pay.ptr208 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2207, i32 0, i32 1, !dbg !145
  %payload209 = load i64, ptr %pay.ptr208, align 8, !dbg !145
  %self210 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr211 = inttoptr i64 %payload209 to ptr, !dbg !145
  %fget212 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr211), !dbg !145
  %emap213 = load i64, ptr %emap, align 8, !dbg !145
  %ctx214 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr215 = inttoptr i64 %self210 to ptr, !dbg !145
  %a.ptr216 = inttoptr i64 %fget212 to ptr, !dbg !145
  %a.ptr217 = inttoptr i64 %emap213 to ptr, !dbg !145
  %a.ptr218 = inttoptr i64 %ctx214 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr215, ptr %a.ptr216, ptr %a.ptr217, ptr %a.ptr218), !dbg !145
  store i64 0, ptr %match.res, align 8, !dbg !145
  br label %match.end, !dbg !145

match.next206:                                    ; preds = %match.next163
  %ctor.ptr220 = call ptr @Expr.Index(), !dbg !145
  %ctag.ptr221 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr220, i32 0, i32 0, !dbg !145
  %ctag.i8222 = load i8, ptr %ctag.ptr221, align 1, !dbg !145
  %ctag223 = zext i8 %ctag.i8222 to i64, !dbg !145
  %match.cmp224 = icmp eq i64 %tag, %ctag223, !dbg !145
  br i1 %match.cmp224, label %match.arm219, label %match.next225, !dbg !145

match.arm219:                                     ; preds = %match.next206
  %subj.ptr2226 = inttoptr i64 %v.i64 to ptr, !dbg !145
  %pay.ptr227 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2226, i32 0, i32 1, !dbg !145
  %payload228 = load i64, ptr %pay.ptr227, align 8, !dbg !145
  %self229 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr230 = inttoptr i64 %payload228 to ptr, !dbg !145
  %fget231 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr230), !dbg !145
  %emap232 = load i64, ptr %emap, align 8, !dbg !145
  %ctx233 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr234 = inttoptr i64 %self229 to ptr, !dbg !145
  %a.ptr235 = inttoptr i64 %fget231 to ptr, !dbg !145
  %a.ptr236 = inttoptr i64 %emap232 to ptr, !dbg !145
  %a.ptr237 = inttoptr i64 %ctx233 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr234, ptr %a.ptr235, ptr %a.ptr236, ptr %a.ptr237), !dbg !145
  %self238 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr239 = inttoptr i64 %payload228 to ptr, !dbg !145
  %fget240 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr239), !dbg !145
  %emap241 = load i64, ptr %emap, align 8, !dbg !145
  %ctx242 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr243 = inttoptr i64 %self238 to ptr, !dbg !145
  %a.ptr244 = inttoptr i64 %fget240 to ptr, !dbg !145
  %a.ptr245 = inttoptr i64 %emap241 to ptr, !dbg !145
  %a.ptr246 = inttoptr i64 %ctx242 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr243, ptr %a.ptr244, ptr %a.ptr245, ptr %a.ptr246), !dbg !145
  store i64 0, ptr %match.res, align 8, !dbg !145
  br label %match.end, !dbg !145

match.next225:                                    ; preds = %match.next206
  %ctor.ptr248 = call ptr @Expr.Slice(), !dbg !145
  %ctag.ptr249 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr248, i32 0, i32 0, !dbg !145
  %ctag.i8250 = load i8, ptr %ctag.ptr249, align 1, !dbg !145
  %ctag251 = zext i8 %ctag.i8250 to i64, !dbg !145
  %match.cmp252 = icmp eq i64 %tag, %ctag251, !dbg !145
  br i1 %match.cmp252, label %match.arm247, label %match.next253, !dbg !145

match.arm247:                                     ; preds = %match.next225
  %subj.ptr2254 = inttoptr i64 %v.i64 to ptr, !dbg !145
  %pay.ptr255 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2254, i32 0, i32 1, !dbg !145
  %payload256 = load i64, ptr %pay.ptr255, align 8, !dbg !145
  %self257 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr258 = inttoptr i64 %payload256 to ptr, !dbg !145
  %fget259 = call i64 @SliceExpr.__field_get_x(ptr %xm.ptr258), !dbg !145
  %emap260 = load i64, ptr %emap, align 8, !dbg !145
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr262 = inttoptr i64 %self257 to ptr, !dbg !145
  %a.ptr263 = inttoptr i64 %fget259 to ptr, !dbg !145
  %a.ptr264 = inttoptr i64 %emap260 to ptr, !dbg !145
  %a.ptr265 = inttoptr i64 %ctx261 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr262, ptr %a.ptr263, ptr %a.ptr264, ptr %a.ptr265), !dbg !145
  %xm.ptr266 = inttoptr i64 %payload256 to ptr, !dbg !145
  %fget267 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr266), !dbg !145
  %match.res268 = alloca i64, align 8, !dbg !145
  store i64 0, ptr %match.res268, align 8, !dbg !145
  %tag269 = and i64 %fget267, 255, !dbg !145
  %tag.val272 = call i64 @Option.Some(), !dbg !145
  %match.cmp273 = icmp eq i64 %tag269, %tag.val272, !dbg !145
  br i1 %match.cmp273, label %match.arm271, label %match.next274, !dbg !145

match.next253:                                    ; preds = %match.next225
  %ctor.ptr309 = call ptr @Expr.BitSlice(), !dbg !145
  %ctag.ptr310 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr309, i32 0, i32 0, !dbg !145
  %ctag.i8311 = load i8, ptr %ctag.ptr310, align 1, !dbg !145
  %ctag312 = zext i8 %ctag.i8311 to i64, !dbg !145
  %match.cmp313 = icmp eq i64 %tag, %ctag312, !dbg !145
  br i1 %match.cmp313, label %match.arm308, label %match.next314, !dbg !145

match.end270:                                     ; preds = %match.arm283, %match.next274, %match.arm271
  %match.val286 = load i64, ptr %match.res268, align 8, !dbg !145
  %xm.ptr287 = inttoptr i64 %payload256 to ptr, !dbg !145
  %fget288 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr287), !dbg !145
  %match.res289 = alloca i64, align 8, !dbg !145
  store i64 0, ptr %match.res289, align 8, !dbg !145
  %tag290 = and i64 %fget288, 255, !dbg !145
  %tag.val293 = call i64 @Option.Some(), !dbg !145
  %match.cmp294 = icmp eq i64 %tag290, %tag.val293, !dbg !145
  br i1 %match.cmp294, label %match.arm292, label %match.next295, !dbg !145

match.arm271:                                     ; preds = %match.arm247
  %payload275 = ashr i64 %fget267, 8, !dbg !145
  %self276 = load i64, ptr %self, align 8, !dbg !145
  %emap277 = load i64, ptr %emap, align 8, !dbg !145
  %ctx278 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr279 = inttoptr i64 %self276 to ptr, !dbg !145
  %a.ptr280 = inttoptr i64 %payload275 to ptr, !dbg !145
  %a.ptr281 = inttoptr i64 %emap277 to ptr, !dbg !145
  %a.ptr282 = inttoptr i64 %ctx278 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr279, ptr %a.ptr280, ptr %a.ptr281, ptr %a.ptr282), !dbg !145
  store i64 0, ptr %match.res268, align 8, !dbg !145
  br label %match.end270, !dbg !145

match.next274:                                    ; preds = %match.arm247
  %tag.val284 = call i64 @Option.None(), !dbg !145
  %match.cmp285 = icmp eq i64 %tag269, %tag.val284, !dbg !145
  br i1 %match.cmp285, label %match.arm283, label %match.end270, !dbg !145

match.arm283:                                     ; preds = %match.next274
  br label %match.end270, !dbg !145

match.end291:                                     ; preds = %match.arm304, %match.next295, %match.arm292
  %match.val307 = load i64, ptr %match.res289, align 8, !dbg !145
  store i64 %match.val307, ptr %match.res, align 8, !dbg !145
  br label %match.end, !dbg !145

match.arm292:                                     ; preds = %match.end270
  %payload296 = ashr i64 %fget288, 8, !dbg !145
  %self297 = load i64, ptr %self, align 8, !dbg !145
  %emap298 = load i64, ptr %emap, align 8, !dbg !145
  %ctx299 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr300 = inttoptr i64 %self297 to ptr, !dbg !145
  %a.ptr301 = inttoptr i64 %payload296 to ptr, !dbg !145
  %a.ptr302 = inttoptr i64 %emap298 to ptr, !dbg !145
  %a.ptr303 = inttoptr i64 %ctx299 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr300, ptr %a.ptr301, ptr %a.ptr302, ptr %a.ptr303), !dbg !145
  store i64 0, ptr %match.res289, align 8, !dbg !145
  br label %match.end291, !dbg !145

match.next295:                                    ; preds = %match.end270
  %tag.val305 = call i64 @Option.None(), !dbg !145
  %match.cmp306 = icmp eq i64 %tag290, %tag.val305, !dbg !145
  br i1 %match.cmp306, label %match.arm304, label %match.end291, !dbg !145

match.arm304:                                     ; preds = %match.next295
  br label %match.end291, !dbg !145

match.arm308:                                     ; preds = %match.next253
  %subj.ptr2315 = inttoptr i64 %v.i64 to ptr, !dbg !145
  %pay.ptr316 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2315, i32 0, i32 1, !dbg !145
  %payload317 = load i64, ptr %pay.ptr316, align 8, !dbg !145
  %self318 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr319 = inttoptr i64 %payload317 to ptr, !dbg !145
  %fget320 = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr319), !dbg !145
  %emap321 = load i64, ptr %emap, align 8, !dbg !145
  %ctx322 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr323 = inttoptr i64 %self318 to ptr, !dbg !145
  %a.ptr324 = inttoptr i64 %fget320 to ptr, !dbg !145
  %a.ptr325 = inttoptr i64 %emap321 to ptr, !dbg !145
  %a.ptr326 = inttoptr i64 %ctx322 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr323, ptr %a.ptr324, ptr %a.ptr325, ptr %a.ptr326), !dbg !145
  %self327 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr328 = inttoptr i64 %payload317 to ptr, !dbg !145
  %fget329 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr328), !dbg !145
  %emap330 = load i64, ptr %emap, align 8, !dbg !145
  %ctx331 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr332 = inttoptr i64 %self327 to ptr, !dbg !145
  %a.ptr333 = inttoptr i64 %fget329 to ptr, !dbg !145
  %a.ptr334 = inttoptr i64 %emap330 to ptr, !dbg !145
  %a.ptr335 = inttoptr i64 %ctx331 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr332, ptr %a.ptr333, ptr %a.ptr334, ptr %a.ptr335), !dbg !145
  %self336 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr337 = inttoptr i64 %payload317 to ptr, !dbg !145
  %fget338 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr337), !dbg !145
  %emap339 = load i64, ptr %emap, align 8, !dbg !145
  %ctx340 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr341 = inttoptr i64 %self336 to ptr, !dbg !145
  %a.ptr342 = inttoptr i64 %fget338 to ptr, !dbg !145
  %a.ptr343 = inttoptr i64 %emap339 to ptr, !dbg !145
  %a.ptr344 = inttoptr i64 %ctx340 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr341, ptr %a.ptr342, ptr %a.ptr343, ptr %a.ptr344), !dbg !145
  store i64 0, ptr %match.res, align 8, !dbg !145
  br label %match.end, !dbg !145

match.next314:                                    ; preds = %match.next253
  %ctor.ptr346 = call ptr @Expr.Range(), !dbg !145
  %ctag.ptr347 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr346, i32 0, i32 0, !dbg !145
  %ctag.i8348 = load i8, ptr %ctag.ptr347, align 1, !dbg !145
  %ctag349 = zext i8 %ctag.i8348 to i64, !dbg !145
  %match.cmp350 = icmp eq i64 %tag, %ctag349, !dbg !145
  br i1 %match.cmp350, label %match.arm345, label %match.next351, !dbg !145

match.arm345:                                     ; preds = %match.next314
  %subj.ptr2352 = inttoptr i64 %v.i64 to ptr, !dbg !145
  %pay.ptr353 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2352, i32 0, i32 1, !dbg !145
  %payload354 = load i64, ptr %pay.ptr353, align 8, !dbg !145
  %self355 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr356 = inttoptr i64 %payload354 to ptr, !dbg !145
  %fget357 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr356), !dbg !145
  %emap358 = load i64, ptr %emap, align 8, !dbg !145
  %ctx359 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr360 = inttoptr i64 %self355 to ptr, !dbg !145
  %a.ptr361 = inttoptr i64 %fget357 to ptr, !dbg !145
  %a.ptr362 = inttoptr i64 %emap358 to ptr, !dbg !145
  %a.ptr363 = inttoptr i64 %ctx359 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr360, ptr %a.ptr361, ptr %a.ptr362, ptr %a.ptr363), !dbg !145
  %self364 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr365 = inttoptr i64 %payload354 to ptr, !dbg !145
  %fget366 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr365), !dbg !145
  %emap367 = load i64, ptr %emap, align 8, !dbg !145
  %ctx368 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr369 = inttoptr i64 %self364 to ptr, !dbg !145
  %a.ptr370 = inttoptr i64 %fget366 to ptr, !dbg !145
  %a.ptr371 = inttoptr i64 %emap367 to ptr, !dbg !145
  %a.ptr372 = inttoptr i64 %ctx368 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr369, ptr %a.ptr370, ptr %a.ptr371, ptr %a.ptr372), !dbg !145
  store i64 0, ptr %match.res, align 8, !dbg !145
  br label %match.end, !dbg !145

match.next351:                                    ; preds = %match.next314
  %ctor.ptr374 = call ptr @Expr.Propagate(), !dbg !145
  %ctag.ptr375 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr374, i32 0, i32 0, !dbg !145
  %ctag.i8376 = load i8, ptr %ctag.ptr375, align 1, !dbg !145
  %ctag377 = zext i8 %ctag.i8376 to i64, !dbg !145
  %match.cmp378 = icmp eq i64 %tag, %ctag377, !dbg !145
  br i1 %match.cmp378, label %match.arm373, label %match.next379, !dbg !145

match.arm373:                                     ; preds = %match.next351
  %subj.ptr2380 = inttoptr i64 %v.i64 to ptr, !dbg !145
  %pay.ptr381 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2380, i32 0, i32 1, !dbg !145
  %payload382 = load i64, ptr %pay.ptr381, align 8, !dbg !145
  %self383 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr384 = inttoptr i64 %payload382 to ptr, !dbg !145
  %fget385 = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr384), !dbg !145
  %emap386 = load i64, ptr %emap, align 8, !dbg !145
  %ctx387 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr388 = inttoptr i64 %self383 to ptr, !dbg !145
  %a.ptr389 = inttoptr i64 %fget385 to ptr, !dbg !145
  %a.ptr390 = inttoptr i64 %emap386 to ptr, !dbg !145
  %a.ptr391 = inttoptr i64 %ctx387 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr388, ptr %a.ptr389, ptr %a.ptr390, ptr %a.ptr391), !dbg !145
  store i64 0, ptr %match.res, align 8, !dbg !145
  br label %match.end, !dbg !145

match.next379:                                    ; preds = %match.next351
  %ctor.ptr393 = call ptr @Expr.Fallback(), !dbg !145
  %ctag.ptr394 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr393, i32 0, i32 0, !dbg !145
  %ctag.i8395 = load i8, ptr %ctag.ptr394, align 1, !dbg !145
  %ctag396 = zext i8 %ctag.i8395 to i64, !dbg !145
  %match.cmp397 = icmp eq i64 %tag, %ctag396, !dbg !145
  br i1 %match.cmp397, label %match.arm392, label %match.next398, !dbg !145

match.arm392:                                     ; preds = %match.next379
  %subj.ptr2399 = inttoptr i64 %v.i64 to ptr, !dbg !145
  %pay.ptr400 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2399, i32 0, i32 1, !dbg !145
  %payload401 = load i64, ptr %pay.ptr400, align 8, !dbg !145
  %self402 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr403 = inttoptr i64 %payload401 to ptr, !dbg !145
  %fget404 = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr403), !dbg !145
  %emap405 = load i64, ptr %emap, align 8, !dbg !145
  %ctx406 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr407 = inttoptr i64 %self402 to ptr, !dbg !145
  %a.ptr408 = inttoptr i64 %fget404 to ptr, !dbg !145
  %a.ptr409 = inttoptr i64 %emap405 to ptr, !dbg !145
  %a.ptr410 = inttoptr i64 %ctx406 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr407, ptr %a.ptr408, ptr %a.ptr409, ptr %a.ptr410), !dbg !145
  %self411 = load i64, ptr %self, align 8, !dbg !145
  %xm.ptr412 = inttoptr i64 %payload401 to ptr, !dbg !145
  %fget413 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr412), !dbg !145
  %emap414 = load i64, ptr %emap, align 8, !dbg !145
  %ctx415 = load i64, ptr %ctx, align 8, !dbg !145
  %a.ptr416 = inttoptr i64 %self411 to ptr, !dbg !145
  %a.ptr417 = inttoptr i64 %fget413 to ptr, !dbg !145
  %a.ptr418 = inttoptr i64 %emap414 to ptr, !dbg !145
  %a.ptr419 = inttoptr i64 %ctx415 to ptr, !dbg !145
  call void @Checker.walk_async_expr(ptr %a.ptr416, ptr %a.ptr417, ptr %a.ptr418, ptr %a.ptr419), !dbg !145
  store i64 0, ptr %match.res, align 8, !dbg !145
  br label %match.end, !dbg !145

match.next398:                                    ; preds = %match.next379
  %ctor.ptr421 = call ptr @Expr.StructLiteral(), !dbg !145
  %ctag.ptr422 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr421, i32 0, i32 0, !dbg !145
  %ctag.i8423 = load i8, ptr %ctag.ptr422, align 1, !dbg !145
  %ctag424 = zext i8 %ctag.i8423 to i64, !dbg !145
  %match.cmp425 = icmp eq i64 %tag, %ctag424, !dbg !145
  br i1 %match.cmp425, label %match.arm420, label %match.next426, !dbg !145

match.arm420:                                     ; preds = %match.next398
  %subj.ptr2427 = inttoptr i64 %v.i64 to ptr, !dbg !145
  %pay.ptr428 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2427, i32 0, i32 1, !dbg !145
  %payload429 = load i64, ptr %pay.ptr428, align 8, !dbg !145
  %xm.ptr430 = inttoptr i64 %payload429 to ptr, !dbg !150
  %fget431 = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr430), !dbg !150
  %fields = alloca i64, align 8, !dbg !150
  store i64 %fget431, ptr %fields, align 8, !dbg !150
    #dbg_declare(ptr %fields, !117, !DIExpression(), !151)
  %call432 = call i64 @List.len(i64 %fget431), !dbg !152
  %fn_count = alloca i64, align 8, !dbg !152
  store i64 %call432, ptr %fn_count, align 8, !dbg !152
    #dbg_declare(ptr %fn_count, !118, !DIExpression(), !153)
  %fi = alloca i64, align 8, !dbg !154
  store i64 0, ptr %fi, align 8, !dbg !154
    #dbg_declare(ptr %fi, !119, !DIExpression(), !155)
  br label %while.cond433, !dbg !156

match.next426:                                    ; preds = %match.next398
  %ctor.ptr474 = call ptr @Expr.ArrayLiteral(), !dbg !157
  %ctag.ptr475 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr474, i32 0, i32 0, !dbg !157
  %ctag.i8476 = load i8, ptr %ctag.ptr475, align 1, !dbg !157
  %ctag477 = zext i8 %ctag.i8476 to i64, !dbg !157
  %match.cmp478 = icmp eq i64 %tag, %ctag477, !dbg !157
  br i1 %match.cmp478, label %match.arm473, label %match.next479, !dbg !157

while.cond433:                                    ; preds = %while.body434, %match.arm420
  %fi436 = load i64, ptr %fi, align 8, !dbg !156
  %lt437 = icmp slt i64 %fi436, %call432, !dbg !156
  %lt.i64438 = zext i1 %lt437 to i64, !dbg !156
  %cond439 = trunc i64 %lt.i64438 to i1, !dbg !156
  br i1 %cond439, label %while.body434, label %while.end435, !dbg !156

while.body434:                                    ; preds = %while.cond433
  %fi440 = load i64, ptr %fi, align 8, !dbg !158
  %idx441 = call i64 @List.__index(i64 %fget431, i64 %fi440), !dbg !158
  %f = alloca i64, align 8, !dbg !158
  store i64 %idx441, ptr %f, align 8, !dbg !158
    #dbg_declare(ptr %f, !120, !DIExpression(), !159)
  %call442 = call i64 @FieldInit.__field_get_value(i64 %idx441), !dbg !160
  %fval = alloca i64, align 8, !dbg !160
  store i64 %call442, ptr %fval, align 8, !dbg !160
    #dbg_declare(ptr %fval, !121, !DIExpression(), !161)
  %self443 = load i64, ptr %self, align 8, !dbg !160
  %emap444 = load i64, ptr %emap, align 8, !dbg !160
  %ctx445 = load i64, ptr %ctx, align 8, !dbg !160
  %a.ptr446 = inttoptr i64 %self443 to ptr, !dbg !160
  %a.ptr447 = inttoptr i64 %call442 to ptr, !dbg !160
  %a.ptr448 = inttoptr i64 %emap444 to ptr, !dbg !160
  %a.ptr449 = inttoptr i64 %ctx445 to ptr, !dbg !160
  call void @Checker.walk_async_expr(ptr %a.ptr446, ptr %a.ptr447, ptr %a.ptr448, ptr %a.ptr449), !dbg !160
  %fi450 = load i64, ptr %fi, align 8, !dbg !157
  %add451 = add i64 %fi450, 1, !dbg !157
  store i64 %add451, ptr %fi, align 8, !dbg !157
  br label %while.cond433, !dbg !157

while.end435:                                     ; preds = %while.cond433
  %xm.ptr452 = inttoptr i64 %payload429 to ptr, !dbg !157
  %fget453 = call i64 @StructLitExpr.__field_get_spread(ptr %xm.ptr452), !dbg !157
  %match.res454 = alloca i64, align 8, !dbg !157
  store i64 0, ptr %match.res454, align 8, !dbg !157
  %tag455 = and i64 %fget453, 255, !dbg !157
  %tag.val458 = call i64 @Option.Some(), !dbg !157
  %match.cmp459 = icmp eq i64 %tag455, %tag.val458, !dbg !157
  br i1 %match.cmp459, label %match.arm457, label %match.next460, !dbg !157

match.end456:                                     ; preds = %match.arm469, %match.next460, %match.arm457
  %match.val472 = load i64, ptr %match.res454, align 8, !dbg !157
  store i64 %match.val472, ptr %match.res, align 8, !dbg !157
  br label %match.end, !dbg !157

match.arm457:                                     ; preds = %while.end435
  %payload461 = ashr i64 %fget453, 8, !dbg !157
  %self462 = load i64, ptr %self, align 8, !dbg !157
  %emap463 = load i64, ptr %emap, align 8, !dbg !157
  %ctx464 = load i64, ptr %ctx, align 8, !dbg !157
  %a.ptr465 = inttoptr i64 %self462 to ptr, !dbg !157
  %a.ptr466 = inttoptr i64 %payload461 to ptr, !dbg !157
  %a.ptr467 = inttoptr i64 %emap463 to ptr, !dbg !157
  %a.ptr468 = inttoptr i64 %ctx464 to ptr, !dbg !157
  call void @Checker.walk_async_expr(ptr %a.ptr465, ptr %a.ptr466, ptr %a.ptr467, ptr %a.ptr468), !dbg !157
  store i64 0, ptr %match.res454, align 8, !dbg !157
  br label %match.end456, !dbg !157

match.next460:                                    ; preds = %while.end435
  %tag.val470 = call i64 @Option.None(), !dbg !157
  %match.cmp471 = icmp eq i64 %tag455, %tag.val470, !dbg !157
  br i1 %match.cmp471, label %match.arm469, label %match.end456, !dbg !157

match.arm469:                                     ; preds = %match.next460
  br label %match.end456, !dbg !157

match.arm473:                                     ; preds = %match.next426
  %subj.ptr2480 = inttoptr i64 %v.i64 to ptr, !dbg !157
  %pay.ptr481 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2480, i32 0, i32 1, !dbg !157
  %payload482 = load i64, ptr %pay.ptr481, align 8, !dbg !157
  %xm.ptr483 = inttoptr i64 %payload482 to ptr, !dbg !162
  %fget484 = call i64 @ArrayLitExpr.__field_get_elems(ptr %xm.ptr483), !dbg !162
  %elems = alloca i64, align 8, !dbg !162
  store i64 %fget484, ptr %elems, align 8, !dbg !162
    #dbg_declare(ptr %elems, !122, !DIExpression(), !163)
  %call485 = call i64 @List.len(i64 %fget484), !dbg !164
  %en = alloca i64, align 8, !dbg !164
  store i64 %call485, ptr %en, align 8, !dbg !164
    #dbg_declare(ptr %en, !123, !DIExpression(), !165)
  %ei = alloca i64, align 8, !dbg !166
  store i64 0, ptr %ei, align 8, !dbg !166
    #dbg_declare(ptr %ei, !124, !DIExpression(), !167)
  br label %while.cond486, !dbg !168

match.next479:                                    ; preds = %match.next426
  %ctor.ptr505 = call ptr @Expr.Closure(), !dbg !169
  %ctag.ptr506 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr505, i32 0, i32 0, !dbg !169
  %ctag.i8507 = load i8, ptr %ctag.ptr506, align 1, !dbg !169
  %ctag508 = zext i8 %ctag.i8507 to i64, !dbg !169
  %match.cmp509 = icmp eq i64 %tag, %ctag508, !dbg !169
  br i1 %match.cmp509, label %match.arm504, label %match.next510, !dbg !169

while.cond486:                                    ; preds = %while.body487, %match.arm473
  %ei489 = load i64, ptr %ei, align 8, !dbg !168
  %lt490 = icmp slt i64 %ei489, %call485, !dbg !168
  %lt.i64491 = zext i1 %lt490 to i64, !dbg !168
  %cond492 = trunc i64 %lt.i64491 to i1, !dbg !168
  br i1 %cond492, label %while.body487, label %while.end488, !dbg !168

while.body487:                                    ; preds = %while.cond486
  %ei493 = load i64, ptr %ei, align 8, !dbg !170
  %idx494 = call i64 @List.__index(i64 %fget484, i64 %ei493), !dbg !170
  %elem = alloca i64, align 8, !dbg !170
  store i64 %idx494, ptr %elem, align 8, !dbg !170
    #dbg_declare(ptr %elem, !125, !DIExpression(), !171)
  %self495 = load i64, ptr %self, align 8, !dbg !170
  %emap496 = load i64, ptr %emap, align 8, !dbg !170
  %ctx497 = load i64, ptr %ctx, align 8, !dbg !170
  %a.ptr498 = inttoptr i64 %self495 to ptr, !dbg !170
  %a.ptr499 = inttoptr i64 %idx494 to ptr, !dbg !170
  %a.ptr500 = inttoptr i64 %emap496 to ptr, !dbg !170
  %a.ptr501 = inttoptr i64 %ctx497 to ptr, !dbg !170
  call void @Checker.walk_async_expr(ptr %a.ptr498, ptr %a.ptr499, ptr %a.ptr500, ptr %a.ptr501), !dbg !170
  %ei502 = load i64, ptr %ei, align 8, !dbg !169
  %add503 = add i64 %ei502, 1, !dbg !169
  store i64 %add503, ptr %ei, align 8, !dbg !169
  br label %while.cond486, !dbg !169

while.end488:                                     ; preds = %while.cond486
  br label %match.end, !dbg !169

match.arm504:                                     ; preds = %match.next479
  %subj.ptr2511 = inttoptr i64 %v.i64 to ptr, !dbg !169
  %pay.ptr512 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2511, i32 0, i32 1, !dbg !169
  %payload513 = load i64, ptr %pay.ptr512, align 8, !dbg !169
  %self514 = load i64, ptr %self, align 8, !dbg !169
  %xm.ptr515 = inttoptr i64 %payload513 to ptr, !dbg !169
  %fget516 = call i64 @ClosureExpr.__field_get_body(ptr %xm.ptr515), !dbg !169
  %emap517 = load i64, ptr %emap, align 8, !dbg !169
  %ctx518 = load i64, ptr %ctx, align 8, !dbg !169
  %a.ptr519 = inttoptr i64 %self514 to ptr, !dbg !169
  %a.ptr520 = inttoptr i64 %fget516 to ptr, !dbg !169
  %a.ptr521 = inttoptr i64 %emap517 to ptr, !dbg !169
  %a.ptr522 = inttoptr i64 %ctx518 to ptr, !dbg !169
  call void @Checker.walk_async_expr(ptr %a.ptr519, ptr %a.ptr520, ptr %a.ptr521, ptr %a.ptr522), !dbg !169
  store i64 0, ptr %match.res, align 8, !dbg !169
  br label %match.end, !dbg !169

match.next510:                                    ; preds = %match.next479
  %ctor.ptr524 = call ptr @Expr.Spread(), !dbg !169
  %ctag.ptr525 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr524, i32 0, i32 0, !dbg !169
  %ctag.i8526 = load i8, ptr %ctag.ptr525, align 1, !dbg !169
  %ctag527 = zext i8 %ctag.i8526 to i64, !dbg !169
  %match.cmp528 = icmp eq i64 %tag, %ctag527, !dbg !169
  br i1 %match.cmp528, label %match.arm523, label %match.next529, !dbg !169

match.arm523:                                     ; preds = %match.next510
  %subj.ptr2530 = inttoptr i64 %v.i64 to ptr, !dbg !169
  %pay.ptr531 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2530, i32 0, i32 1, !dbg !169
  %payload532 = load i64, ptr %pay.ptr531, align 8, !dbg !169
  %self533 = load i64, ptr %self, align 8, !dbg !169
  %xm.ptr534 = inttoptr i64 %payload532 to ptr, !dbg !169
  %fget535 = call i64 @SpreadExpr.__field_get_x(ptr %xm.ptr534), !dbg !169
  %emap536 = load i64, ptr %emap, align 8, !dbg !169
  %ctx537 = load i64, ptr %ctx, align 8, !dbg !169
  %a.ptr538 = inttoptr i64 %self533 to ptr, !dbg !169
  %a.ptr539 = inttoptr i64 %fget535 to ptr, !dbg !169
  %a.ptr540 = inttoptr i64 %emap536 to ptr, !dbg !169
  %a.ptr541 = inttoptr i64 %ctx537 to ptr, !dbg !169
  call void @Checker.walk_async_expr(ptr %a.ptr538, ptr %a.ptr539, ptr %a.ptr540, ptr %a.ptr541), !dbg !169
  store i64 0, ptr %match.res, align 8, !dbg !169
  br label %match.end, !dbg !169

match.next529:                                    ; preds = %match.next510
  %ctor.ptr543 = call ptr @Expr.Unsafe(), !dbg !169
  %ctag.ptr544 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr543, i32 0, i32 0, !dbg !169
  %ctag.i8545 = load i8, ptr %ctag.ptr544, align 1, !dbg !169
  %ctag546 = zext i8 %ctag.i8545 to i64, !dbg !169
  %match.cmp547 = icmp eq i64 %tag, %ctag546, !dbg !169
  br i1 %match.cmp547, label %match.arm542, label %match.next548, !dbg !169

match.arm542:                                     ; preds = %match.next529
  %subj.ptr2549 = inttoptr i64 %v.i64 to ptr, !dbg !169
  %pay.ptr550 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2549, i32 0, i32 1, !dbg !169
  %payload551 = load i64, ptr %pay.ptr550, align 8, !dbg !169
  %self552 = load i64, ptr %self, align 8, !dbg !169
  %emap553 = load i64, ptr %emap, align 8, !dbg !169
  %ctx554 = load i64, ptr %ctx, align 8, !dbg !169
  %a.ptr555 = inttoptr i64 %self552 to ptr, !dbg !169
  %a.ptr556 = inttoptr i64 %payload551 to ptr, !dbg !169
  %a.ptr557 = inttoptr i64 %emap553 to ptr, !dbg !169
  %a.ptr558 = inttoptr i64 %ctx554 to ptr, !dbg !169
  call void @Checker.walk_async_block(ptr %a.ptr555, ptr %a.ptr556, ptr %a.ptr557, ptr %a.ptr558), !dbg !169
  store i64 0, ptr %match.res, align 8, !dbg !169
  br label %match.end, !dbg !169

match.next548:                                    ; preds = %match.next529
  %ctor.ptr560 = call ptr @Expr.Await(), !dbg !169
  %ctag.ptr561 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr560, i32 0, i32 0, !dbg !169
  %ctag.i8562 = load i8, ptr %ctag.ptr561, align 1, !dbg !169
  %ctag563 = zext i8 %ctag.i8562 to i64, !dbg !169
  %match.cmp564 = icmp eq i64 %tag, %ctag563, !dbg !169
  br i1 %match.cmp564, label %match.arm559, label %match.next565, !dbg !169

match.arm559:                                     ; preds = %match.next548
  %subj.ptr2566 = inttoptr i64 %v.i64 to ptr, !dbg !169
  %pay.ptr567 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2566, i32 0, i32 1, !dbg !169
  %payload568 = load i64, ptr %pay.ptr567, align 8, !dbg !169
  %call569 = call i64 @AwaitExpr.__field_get_inner(i64 %payload568), !dbg !127
  %inner = alloca i64, align 8, !dbg !127
  store i64 %call569, ptr %inner, align 8, !dbg !127
    #dbg_declare(ptr %inner, !126, !DIExpression(), !172)
  %self570 = load i64, ptr %self, align 8, !dbg !127
  %emap571 = load i64, ptr %emap, align 8, !dbg !127
  %ctx572 = load i64, ptr %ctx, align 8, !dbg !127
  %a.ptr573 = inttoptr i64 %self570 to ptr, !dbg !127
  %a.ptr574 = inttoptr i64 %payload568 to ptr, !dbg !127
  %a.ptr575 = inttoptr i64 %emap571 to ptr, !dbg !127
  %a.ptr576 = inttoptr i64 %ctx572 to ptr, !dbg !127
  call void @Checker.async_diag_for_await(ptr %a.ptr573, ptr %a.ptr574, ptr %a.ptr575, ptr %a.ptr576), !dbg !127
  %self577 = load i64, ptr %self, align 8, !dbg !127
  %emap578 = load i64, ptr %emap, align 8, !dbg !127
  %ctx579 = load i64, ptr %ctx, align 8, !dbg !127
  %a.ptr580 = inttoptr i64 %self577 to ptr, !dbg !127
  %a.ptr581 = inttoptr i64 %call569 to ptr, !dbg !127
  %a.ptr582 = inttoptr i64 %emap578 to ptr, !dbg !127
  %a.ptr583 = inttoptr i64 %ctx579 to ptr, !dbg !127
  call void @Checker.walk_async_expr(ptr %a.ptr580, ptr %a.ptr581, ptr %a.ptr582, ptr %a.ptr583), !dbg !127
  store i64 0, ptr %match.res, align 8, !dbg !127
  br label %match.end, !dbg !127

match.next565:                                    ; preds = %match.next548
  br label %match.arm584, !dbg !127

match.arm584:                                     ; preds = %match.next565
  br label %match.end, !dbg !127
}

declare i64 @ExprStmt.__field_get_expr(i64)

declare i64 @Stmt.Return()

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @Stmt.Assign()

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @AssignStmt.__field_get_value(i64)

declare i64 @Stmt.VarDecl()

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @Stmt.ConstDecl()

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @Stmt.For()

declare i64 @ForStmt.__field_get_iter(i64)

declare i64 @ForStmt.__field_get_range(i64)

declare i64 @ForStmt.__field_get_cond(i64)

declare i64 @ForStmt.__field_get_body(i64)

declare i64 @Stmt.Defer()

declare i64 @DeferStmt.__field_get_call(i64)

declare i64 @Stmt.Errdefer()

declare i64 @ErrdeferStmt.__field_get_call(i64)

declare i64 @Stmt.Break()

declare i64 @Stmt.Continue()

declare i64 @Expr.Call()

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @Expr.Ident()

declare i64 @Expr.Binary()

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare i64 @Expr.Unary()

declare i64 @UnaryExpr.__field_get_x(i64)

declare i64 @Expr.If()

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare i64 @Expr.Block()

declare i64 @Expr.Match()

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @Expr.Field()

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @Expr.Index()

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @IndexExpr.__field_get_index(i64)

declare i64 @Expr.Slice()

declare i64 @SliceExpr.__field_get_x(i64)

declare i64 @SliceExpr.__field_get_low(i64)

declare i64 @SliceExpr.__field_get_high(i64)

declare i64 @Expr.BitSlice()

declare i64 @BitSliceExpr.__field_get_x(i64)

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

declare i64 @Expr.Range()

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @Expr.Propagate()

declare i64 @PropagateExpr.__field_get_x(i64)

declare i64 @Expr.Fallback()

declare i64 @FallbackExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

declare i64 @Expr.StructLiteral()

declare i64 @StructLitExpr.__field_get_fields(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @StructLitExpr.__field_get_spread(i64)

declare i64 @Expr.ArrayLiteral()

declare i64 @ArrayLitExpr.__field_get_elems(i64)

declare i64 @Expr.Closure()

declare i64 @ClosureExpr.__field_get_body(i64)

declare i64 @Expr.Spread()

declare i64 @SpreadExpr.__field_get_x(i64)

declare i64 @Expr.Unsafe()

declare i64 @Expr.Await()

declare i64 @AwaitExpr.__field_get_inner(i64)

define void @Checker.async_diag_for_await(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !173 {
entry:
  %self = alloca ptr, align 8, !dbg !127
  store ptr %0, ptr %self, align 8, !dbg !127
  %aw = alloca ptr, align 8, !dbg !127
  store ptr %1, ptr %aw, align 8, !dbg !127
  %emap = alloca i64, align 8, !dbg !127
  store ptr %2, ptr %emap, align 8, !dbg !127
  %ctx = alloca i64, align 8, !dbg !127
  store i64 %3, ptr %ctx, align 8, !dbg !127
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !185
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !185
  %call = call i1 @async_ctx_is_async(ptr %a.ptr), !dbg !185
  %p.nat = zext i1 %call to i64, !dbg !185
  %in_async = alloca i64, align 8, !dbg !185
  store i64 %p.nat, ptr %in_async, align 8, !dbg !185
    #dbg_declare(ptr %in_async, !175, !DIExpression(), !186)
  %aw2 = load i64, ptr %aw, align 8, !dbg !187
  %call3 = call i64 @AwaitExpr.__field_get_inner(i64 %aw2), !dbg !187
  %inner = alloca i64, align 8, !dbg !187
  store i64 %call3, ptr %inner, align 8, !dbg !187
    #dbg_declare(ptr %inner, !176, !DIExpression(), !188)
  %aw4 = load i64, ptr %aw, align 8, !dbg !189
  %call5 = call i64 @AwaitExpr.__field_get_pos(i64 %aw4), !dbg !189
  %aw_pos = alloca i64, align 8, !dbg !189
  store i64 %call5, ptr %aw_pos, align 8, !dbg !189
    #dbg_declare(ptr %aw_pos, !177, !DIExpression(), !190)
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !189
  %not = zext i1 %not.cmp to i64, !dbg !189
  %cond = trunc i64 %not to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

then:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !189
  %call7 = call i64 @Checker.warning(i64 %self6, i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !189
  br label %merge, !dbg !189

else:                                             ; preds = %entry
  br label %merge, !dbg !189

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !189
  %match.res = alloca i64, align 8, !dbg !189
  store i64 0, ptr %match.res, align 8, !dbg !189
  %is.null = icmp eq i64 %call3, 0, !dbg !189
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !189

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %call3 to ptr, !dbg !189
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !189
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !189
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !189
  br label %tag.done, !dbg !189

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %call3, 255, !dbg !189
  br label %tag.done, !dbg !189

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !189
  %ctor.ptr = call ptr @Expr.Call(), !dbg !189
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !189
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !189
  %ctag = zext i8 %ctag.i8 to i64, !dbg !189
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !189
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !189

match.end:                                        ; preds = %match.arm109, %match.end19
  %match.val110 = load i64, ptr %match.res, align 8, !dbg !191
  ret void, !dbg !191

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call3 to ptr, !dbg !189
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !189
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !189
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !189
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !189
  %match.res8 = alloca i64, align 8, !dbg !189
  store i64 0, ptr %match.res8, align 8, !dbg !189
  %is.null9 = icmp eq i64 %fget, 0, !dbg !189
  br i1 %is.null9, label %tag.null11, label %tag.gep10, !dbg !189

match.next:                                       ; preds = %tag.done
  br label %match.arm109, !dbg !191

tag.gep10:                                        ; preds = %match.arm
  %subj.ptr13 = inttoptr i64 %fget to ptr, !dbg !189
  %tag.ptr14 = getelementptr inbounds nuw %Expr, ptr %subj.ptr13, i32 0, i32 0, !dbg !189
  %tag.i815 = load i8, ptr %tag.ptr14, align 1, !dbg !189
  %tag.ext16 = zext i8 %tag.i815 to i64, !dbg !189
  br label %tag.done12, !dbg !189

tag.null11:                                       ; preds = %match.arm
  %tag.mask17 = and i64 %fget, 255, !dbg !189
  br label %tag.done12, !dbg !189

tag.done12:                                       ; preds = %tag.null11, %tag.gep10
  %tag18 = phi i64 [ %tag.ext16, %tag.gep10 ], [ %tag.mask17, %tag.null11 ], !dbg !189
  %ctor.ptr21 = call ptr @Expr.Ident(), !dbg !189
  %ctag.ptr22 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr21, i32 0, i32 0, !dbg !189
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !189
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !189
  %match.cmp25 = icmp eq i64 %tag18, %ctag24, !dbg !189
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !189

match.end19:                                      ; preds = %match.arm107, %merge91
  %match.val108 = load i64, ptr %match.res8, align 8, !dbg !191
  store i64 %match.val108, ptr %match.res, align 8, !dbg !191
  br label %match.end, !dbg !191

match.arm20:                                      ; preds = %tag.done12
  %subj.ptr227 = inttoptr i64 %fget to ptr, !dbg !189
  %pay.ptr28 = getelementptr inbounds nuw %Expr, ptr %subj.ptr227, i32 0, i32 1, !dbg !189
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !189
  %resolved = alloca i64, align 8, !dbg !192
  store i64 0, ptr %resolved, align 8, !dbg !192
    #dbg_declare(ptr %resolved, !178, !DIExpression(), !193)
  %callee_async = alloca i64, align 8, !dbg !194
  store i64 0, ptr %callee_async, align 8, !dbg !194
    #dbg_declare(ptr %callee_async, !179, !DIExpression(), !195)
  %self30 = load i64, ptr %self, align 8, !dbg !196
  %xm.ptr31 = inttoptr i64 %self30 to ptr, !dbg !196
  %fget32 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr31), !dbg !196
  %xm.ptr33 = inttoptr i64 %payload29 to ptr, !dbg !196
  %fget34 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr33), !dbg !196
  %call35 = call i64 @Map.get(i64 %fget32, i64 %fget34), !dbg !196
  %gfound = alloca i64, align 8, !dbg !196
  store i64 %call35, ptr %gfound, align 8, !dbg !196
    #dbg_declare(ptr %gfound, !180, !DIExpression(), !197)
  %match.res36 = alloca i64, align 8, !dbg !196
  store i64 0, ptr %match.res36, align 8, !dbg !196
  %tag37 = and i64 %call35, 255, !dbg !196
  %tag.val = call i64 @Option.Some(), !dbg !196
  %match.cmp40 = icmp eq i64 %tag37, %tag.val, !dbg !196
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !196

match.next26:                                     ; preds = %tag.done12
  br label %match.arm107, !dbg !191

match.end38:                                      ; preds = %match.arm55, %match.next41, %while.end
  %match.val = load i64, ptr %match.res36, align 8, !dbg !198
  %resolved58 = load i64, ptr %resolved, align 8, !dbg !198
  %not.cmp59 = icmp eq i64 %resolved58, 0, !dbg !198
  %not60 = zext i1 %not.cmp59 to i64, !dbg !198
  %cond61 = trunc i64 %not60 to i1, !dbg !198
  br i1 %cond61, label %then62, label %else63, !dbg !198

match.arm39:                                      ; preds = %match.arm20
  %payload42 = ashr i64 %call35, 8, !dbg !196
  store i64 1, ptr %resolved, align 8, !dbg !199
  %call43 = call i64 @FuncTypeInfo.__field_get_effects(i64 %payload42), !dbg !200
  %effs = alloca i64, align 8, !dbg !200
  store i64 %call43, ptr %effs, align 8, !dbg !200
    #dbg_declare(ptr %effs, !181, !DIExpression(), !201)
  %call44 = call i64 @List.len(i64 %call43), !dbg !202
  %en = alloca i64, align 8, !dbg !202
  store i64 %call44, ptr %en, align 8, !dbg !202
    #dbg_declare(ptr %en, !182, !DIExpression(), !203)
  %ei = alloca i64, align 8, !dbg !204
  store i64 0, ptr %ei, align 8, !dbg !204
    #dbg_declare(ptr %ei, !183, !DIExpression(), !205)
  br label %while.cond, !dbg !206

match.next41:                                     ; preds = %match.arm20
  %tag.val56 = call i64 @Option.None(), !dbg !198
  %match.cmp57 = icmp eq i64 %tag37, %tag.val56, !dbg !198
  br i1 %match.cmp57, label %match.arm55, label %match.end38, !dbg !198

while.cond:                                       ; preds = %merge52, %match.arm39
  %ei45 = load i64, ptr %ei, align 8, !dbg !206
  %lt = icmp slt i64 %ei45, %call44, !dbg !206
  %lt.i64 = zext i1 %lt to i64, !dbg !206
  %cond46 = trunc i64 %lt.i64 to i1, !dbg !206
  br i1 %cond46, label %while.body, label %while.end, !dbg !206

while.body:                                       ; preds = %while.cond
  %ei47 = load i64, ptr %ei, align 8, !dbg !206
  %idx = call i64 @List.__index(i64 %call43, i64 %ei47), !dbg !206
  %call48 = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !206
  %cond49 = trunc i64 %call48 to i1, !dbg !206
  br i1 %cond49, label %then50, label %else51, !dbg !206

while.end:                                        ; preds = %while.cond
  br label %match.end38, !dbg !198

then50:                                           ; preds = %while.body
  store i64 1, ptr %callee_async, align 8, !dbg !207
  br label %merge52, !dbg !207

else51:                                           ; preds = %while.body
  br label %merge52, !dbg !207

merge52:                                          ; preds = %else51, %then50
  %ifval53 = phi i64 [ 1, %then50 ], [ 0, %else51 ], !dbg !207
  %ei54 = load i64, ptr %ei, align 8, !dbg !198
  %add = add i64 %ei54, 1, !dbg !198
  store i64 %add, ptr %ei, align 8, !dbg !198
  br label %while.cond, !dbg !198

match.arm55:                                      ; preds = %match.next41
  br label %match.end38, !dbg !198

then62:                                           ; preds = %match.end38
  %emap65 = load i64, ptr %emap, align 8, !dbg !208
  %xm.ptr66 = inttoptr i64 %payload29 to ptr, !dbg !208
  %fget67 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr66), !dbg !208
  %call68 = call i64 @Map.get(i64 %emap65, i64 %fget67), !dbg !208
  %lfound = alloca i64, align 8, !dbg !208
  store i64 %call68, ptr %lfound, align 8, !dbg !208
    #dbg_declare(ptr %lfound, !184, !DIExpression(), !209)
  %match.res69 = alloca i64, align 8, !dbg !208
  store i64 0, ptr %match.res69, align 8, !dbg !208
  %tag70 = and i64 %call68, 255, !dbg !208
  %tag.val73 = call i64 @Option.Some(), !dbg !208
  %match.cmp74 = icmp eq i64 %tag70, %tag.val73, !dbg !208
  br i1 %match.cmp74, label %match.arm72, label %match.next75, !dbg !208

else63:                                           ; preds = %match.end38
  br label %merge64, !dbg !191

merge64:                                          ; preds = %else63, %match.end71
  %ifval86 = phi i64 [ %match.val85, %match.end71 ], [ 0, %else63 ], !dbg !191
  %resolved87 = load i64, ptr %resolved, align 8, !dbg !191
  %cond88 = trunc i64 %resolved87 to i1, !dbg !191
  br i1 %cond88, label %then89, label %else90, !dbg !191

match.end71:                                      ; preds = %match.arm82, %match.next75, %merge80
  %match.val85 = load i64, ptr %match.res69, align 8, !dbg !191
  br label %merge64, !dbg !191

match.arm72:                                      ; preds = %then62
  %payload76 = ashr i64 %call68, 8, !dbg !208
  store i64 1, ptr %resolved, align 8, !dbg !210
  %cond77 = trunc i64 %payload76 to i1, !dbg !210
  br i1 %cond77, label %then78, label %else79, !dbg !210

match.next75:                                     ; preds = %then62
  %tag.val83 = call i64 @Option.None(), !dbg !191
  %match.cmp84 = icmp eq i64 %tag70, %tag.val83, !dbg !191
  br i1 %match.cmp84, label %match.arm82, label %match.end71, !dbg !191

then78:                                           ; preds = %match.arm72
  store i64 1, ptr %callee_async, align 8, !dbg !191
  br label %merge80, !dbg !191

else79:                                           ; preds = %match.arm72
  br label %merge80, !dbg !191

merge80:                                          ; preds = %else79, %then78
  %ifval81 = phi i64 [ 1, %then78 ], [ 0, %else79 ], !dbg !191
  store i64 %ifval81, ptr %match.res69, align 8, !dbg !191
  br label %match.end71, !dbg !191

match.arm82:                                      ; preds = %match.next75
  br label %match.end71, !dbg !191

then89:                                           ; preds = %merge64
  %callee_async92 = load i64, ptr %callee_async, align 8, !dbg !191
  %not.cmp93 = icmp eq i64 %callee_async92, 0, !dbg !191
  %not94 = zext i1 %not.cmp93 to i64, !dbg !191
  %cond95 = trunc i64 %not94 to i1, !dbg !191
  br i1 %cond95, label %then96, label %else97, !dbg !191

else90:                                           ; preds = %merge64
  br label %merge91, !dbg !191

merge91:                                          ; preds = %else90, %merge98
  %ifval106 = phi i64 [ %ifval105, %merge98 ], [ 0, %else90 ], !dbg !191
  store i64 %ifval106, ptr %match.res8, align 8, !dbg !191
  br label %match.end19, !dbg !191

then96:                                           ; preds = %then89
  %self99 = load i64, ptr %self, align 8, !dbg !191
  %xm.ptr100 = inttoptr i64 %payload to ptr, !dbg !191
  %fget101 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr100), !dbg !191
  %field = call i64 @IdentExpr.__field_get_name(i64 %payload29), !dbg !191
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %field), !dbg !191
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !191
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !191
  %call104 = call i64 @Checker.warning(i64 %self99, i64 %fget101, i64 %concat.i64103), !dbg !191
  br label %merge98, !dbg !191

else97:                                           ; preds = %then89
  br label %merge98, !dbg !191

merge98:                                          ; preds = %else97, %then96
  %ifval105 = phi i64 [ %call104, %then96 ], [ 0, %else97 ], !dbg !191
  br label %merge91, !dbg !191

match.arm107:                                     ; preds = %match.next26
  br label %match.end19, !dbg !191

match.arm109:                                     ; preds = %match.next
  br label %match.end, !dbg !191
}

declare i64 @AwaitExpr.__field_get_pos(i64)

declare i64 @Checker.warning(i64, i64, i64)

declare i64 @Map.get(i64, i64)

declare i64 @Checker.__field_get_funcs(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @FuncTypeInfo.__field_get_effects(i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

declare ptr @__vela_string_concat(ptr, ptr)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/async_calls.vl", directory: ".")
!2 = distinct !DISubprogram(name: "make_empty_effect_set", linkageName: "make_empty_effect_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 48, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "build_effect_set", linkageName: "build_effect_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8}
!8 = !DILocalVariable(name: "set", scope: !6, file: !1, line: 64, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocation(line: 64, column: 5, scope: !6)
!11 = !DILocation(line: 64, scope: !6)
!12 = !DILocation(line: 70, column: 57, scope: !6)
!13 = !DILocation(line: 74, column: 5, scope: !6)
!14 = !DILocation(line: 67, column: 45, scope: !6)
!15 = !DILocation(line: 68, column: 51, scope: !6)
!16 = !DILocation(line: 69, column: 51, scope: !6)
!17 = distinct !DISubprogram(name: "async_ctx_is_async", linkageName: "async_ctx_is_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19}
!19 = !DILocalVariable(name: "is_async", scope: !17, file: !1, line: 81, type: !9)
!20 = !DILocation(line: 81, column: 5, scope: !17)
!21 = !DILocation(line: 81, scope: !17)
!22 = !DILocation(line: 84, column: 50, scope: !17)
!23 = !DILocation(line: 88, column: 5, scope: !17)
!24 = !DILocation(line: 83, column: 50, scope: !17)
!25 = distinct !DISubprogram(name: "Checker.check_async_calls", linkageName: "Checker.check_async_calls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41}
!27 = !DILocalVariable(name: "emap", scope: !25, file: !1, line: 104, type: !9)
!28 = !DILocalVariable(name: "decls", scope: !25, file: !1, line: 105, type: !9)
!29 = !DILocalVariable(name: "dcount", scope: !25, file: !1, line: 106, type: !9)
!30 = !DILocalVariable(name: "di", scope: !25, file: !1, line: 111, type: !9)
!31 = !DILocalVariable(name: "d", scope: !25, file: !1, line: 113, type: !9)
!32 = !DILocalVariable(name: "di2", scope: !25, file: !1, line: 124, type: !9)
!33 = !DILocalVariable(name: "d2", scope: !25, file: !1, line: 126, type: !9)
!34 = !DILocalVariable(name: "ms", scope: !25, file: !1, line: 132, type: !9)
!35 = !DILocalVariable(name: "mc", scope: !25, file: !1, line: 133, type: !9)
!36 = !DILocalVariable(name: "mi", scope: !25, file: !1, line: 134, type: !9)
!37 = !DILocalVariable(name: "m", scope: !25, file: !1, line: 136, type: !9)
!38 = !DILocalVariable(name: "ms", scope: !25, file: !1, line: 142, type: !9)
!39 = !DILocalVariable(name: "mc", scope: !25, file: !1, line: 143, type: !9)
!40 = !DILocalVariable(name: "mi", scope: !25, file: !1, line: 144, type: !9)
!41 = !DILocalVariable(name: "m", scope: !25, file: !1, line: 146, type: !9)
!42 = !DILocation(line: 104, column: 9, scope: !25)
!43 = !DILocation(line: 104, scope: !25)
!44 = !DILocation(line: 105, column: 9, scope: !25)
!45 = !DILocation(line: 105, scope: !25)
!46 = !DILocation(line: 106, column: 9, scope: !25)
!47 = !DILocation(line: 106, scope: !25)
!48 = !DILocation(line: 111, column: 9, scope: !25)
!49 = !DILocation(line: 111, scope: !25)
!50 = !DILocation(line: 112, column: 9, scope: !25)
!51 = !DILocation(line: 113, column: 13, scope: !25)
!52 = !DILocation(line: 113, scope: !25)
!53 = !DILocation(line: 124, column: 9, scope: !25)
!54 = !DILocation(line: 124, scope: !25)
!55 = !DILocation(line: 125, column: 9, scope: !25)
!56 = !DILocation(line: 120, column: 16, scope: !25)
!57 = !DILocation(line: 126, column: 13, scope: !25)
!58 = !DILocation(line: 126, scope: !25)
!59 = !DILocation(line: 153, column: 17, scope: !25)
!60 = !DILocation(line: 148, column: 28, scope: !25)
!61 = !DILocation(line: 132, column: 21, scope: !25)
!62 = !DILocation(line: 132, scope: !25)
!63 = !DILocation(line: 133, column: 21, scope: !25)
!64 = !DILocation(line: 133, scope: !25)
!65 = !DILocation(line: 134, column: 21, scope: !25)
!66 = !DILocation(line: 134, scope: !25)
!67 = !DILocation(line: 135, column: 21, scope: !25)
!68 = !DILocation(line: 138, column: 28, scope: !25)
!69 = !DILocation(line: 136, column: 25, scope: !25)
!70 = !DILocation(line: 136, scope: !25)
!71 = !DILocation(line: 142, column: 21, scope: !25)
!72 = !DILocation(line: 142, scope: !25)
!73 = !DILocation(line: 143, column: 21, scope: !25)
!74 = !DILocation(line: 143, scope: !25)
!75 = !DILocation(line: 144, column: 21, scope: !25)
!76 = !DILocation(line: 144, scope: !25)
!77 = !DILocation(line: 145, column: 21, scope: !25)
!78 = !DILocation(line: 146, column: 25, scope: !25)
!79 = !DILocation(line: 146, scope: !25)
!80 = distinct !DISubprogram(name: "Checker.walk_fn_for_async", linkageName: "Checker.walk_fn_for_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "caller", scope: !80, file: !1, line: 158, type: !9)
!83 = !DILocalVariable(name: "ctx", scope: !80, file: !1, line: 159, type: !9)
!84 = !DILocation(line: 158, column: 9, scope: !80)
!85 = !DILocation(line: 158, scope: !80)
!86 = !DILocation(line: 159, column: 9, scope: !80)
!87 = !DILocation(line: 159, scope: !80)
!88 = !DILocation(line: 160, column: 35, scope: !80)
!89 = distinct !DISubprogram(name: "Checker.walk_async_block", linkageName: "Checker.walk_async_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91, !92, !93, !94}
!91 = !DILocalVariable(name: "stmts", scope: !89, file: !1, line: 165, type: !9)
!92 = !DILocalVariable(name: "n", scope: !89, file: !1, line: 166, type: !9)
!93 = !DILocalVariable(name: "i", scope: !89, file: !1, line: 167, type: !9)
!94 = !DILocalVariable(name: "s", scope: !89, file: !1, line: 169, type: !9)
!95 = !DILocation(line: 165, column: 9, scope: !89)
!96 = !DILocation(line: 165, scope: !89)
!97 = !DILocation(line: 166, column: 9, scope: !89)
!98 = !DILocation(line: 166, scope: !89)
!99 = !DILocation(line: 167, column: 9, scope: !89)
!100 = !DILocation(line: 167, scope: !89)
!101 = !DILocation(line: 168, column: 9, scope: !89)
!102 = !DILocation(line: 169, column: 13, scope: !89)
!103 = !DILocation(line: 169, scope: !89)
!104 = !DILocation(line: 171, column: 15, scope: !89)
!105 = distinct !DISubprogram(name: "Checker.walk_async_stmt", linkageName: "Checker.walk_async_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!106 = distinct !DISubprogram(name: "Checker.walk_async_expr", linkageName: "Checker.walk_async_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126}
!108 = !DILocalVariable(name: "args", scope: !106, file: !1, line: 224, type: !9)
!109 = !DILocalVariable(name: "an", scope: !106, file: !1, line: 225, type: !9)
!110 = !DILocalVariable(name: "ai", scope: !106, file: !1, line: 226, type: !9)
!111 = !DILocalVariable(name: "a", scope: !106, file: !1, line: 228, type: !9)
!112 = !DILocalVariable(name: "arms", scope: !106, file: !1, line: 255, type: !9)
!113 = !DILocalVariable(name: "an", scope: !106, file: !1, line: 256, type: !9)
!114 = !DILocalVariable(name: "ai", scope: !106, file: !1, line: 257, type: !9)
!115 = !DILocalVariable(name: "arm", scope: !106, file: !1, line: 259, type: !9)
!116 = !DILocalVariable(name: "arm_body", scope: !106, file: !1, line: 260, type: !9)
!117 = !DILocalVariable(name: "fields", scope: !106, file: !1, line: 296, type: !9)
!118 = !DILocalVariable(name: "fn_count", scope: !106, file: !1, line: 297, type: !9)
!119 = !DILocalVariable(name: "fi", scope: !106, file: !1, line: 298, type: !9)
!120 = !DILocalVariable(name: "f", scope: !106, file: !1, line: 300, type: !9)
!121 = !DILocalVariable(name: "fval", scope: !106, file: !1, line: 301, type: !9)
!122 = !DILocalVariable(name: "elems", scope: !106, file: !1, line: 311, type: !9)
!123 = !DILocalVariable(name: "en", scope: !106, file: !1, line: 312, type: !9)
!124 = !DILocalVariable(name: "ei", scope: !106, file: !1, line: 313, type: !9)
!125 = !DILocalVariable(name: "elem", scope: !106, file: !1, line: 315, type: !9)
!126 = !DILocalVariable(name: "inner", scope: !106, file: !1, line: 324, type: !9)
!127 = !DILocation(line: 324, column: 17, scope: !106)
!128 = !DILocation(line: 224, column: 17, scope: !106)
!129 = !DILocation(line: 224, scope: !106)
!130 = !DILocation(line: 225, column: 17, scope: !106)
!131 = !DILocation(line: 225, scope: !106)
!132 = !DILocation(line: 226, column: 17, scope: !106)
!133 = !DILocation(line: 226, scope: !106)
!134 = !DILocation(line: 227, column: 17, scope: !106)
!135 = !DILocation(line: 230, column: 24, scope: !106)
!136 = !DILocation(line: 228, column: 21, scope: !106)
!137 = !DILocation(line: 228, scope: !106)
!138 = !DILocation(line: 255, column: 17, scope: !106)
!139 = !DILocation(line: 255, scope: !106)
!140 = !DILocation(line: 256, column: 17, scope: !106)
!141 = !DILocation(line: 256, scope: !106)
!142 = !DILocation(line: 257, column: 17, scope: !106)
!143 = !DILocation(line: 257, scope: !106)
!144 = !DILocation(line: 258, column: 17, scope: !106)
!145 = !DILocation(line: 262, column: 24, scope: !106)
!146 = !DILocation(line: 259, column: 21, scope: !106)
!147 = !DILocation(line: 259, scope: !106)
!148 = !DILocation(line: 260, column: 21, scope: !106)
!149 = !DILocation(line: 260, scope: !106)
!150 = !DILocation(line: 296, column: 17, scope: !106)
!151 = !DILocation(line: 296, scope: !106)
!152 = !DILocation(line: 297, column: 17, scope: !106)
!153 = !DILocation(line: 297, scope: !106)
!154 = !DILocation(line: 298, column: 17, scope: !106)
!155 = !DILocation(line: 298, scope: !106)
!156 = !DILocation(line: 299, column: 17, scope: !106)
!157 = !DILocation(line: 303, column: 24, scope: !106)
!158 = !DILocation(line: 300, column: 21, scope: !106)
!159 = !DILocation(line: 300, scope: !106)
!160 = !DILocation(line: 301, column: 21, scope: !106)
!161 = !DILocation(line: 301, scope: !106)
!162 = !DILocation(line: 311, column: 17, scope: !106)
!163 = !DILocation(line: 311, scope: !106)
!164 = !DILocation(line: 312, column: 17, scope: !106)
!165 = !DILocation(line: 312, scope: !106)
!166 = !DILocation(line: 313, column: 17, scope: !106)
!167 = !DILocation(line: 313, scope: !106)
!168 = !DILocation(line: 314, column: 17, scope: !106)
!169 = !DILocation(line: 317, column: 24, scope: !106)
!170 = !DILocation(line: 315, column: 21, scope: !106)
!171 = !DILocation(line: 315, scope: !106)
!172 = !DILocation(line: 324, scope: !106)
!173 = distinct !DISubprogram(name: "Checker.async_diag_for_await", linkageName: "Checker.async_diag_for_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !174)
!174 = !{!175, !176, !177, !178, !179, !180, !181, !182, !183, !184}
!175 = !DILocalVariable(name: "in_async", scope: !173, file: !1, line: 351, type: !9)
!176 = !DILocalVariable(name: "inner", scope: !173, file: !1, line: 352, type: !9)
!177 = !DILocalVariable(name: "aw_pos", scope: !173, file: !1, line: 353, type: !9)
!178 = !DILocalVariable(name: "resolved", scope: !173, file: !1, line: 361, type: !9)
!179 = !DILocalVariable(name: "callee_async", scope: !173, file: !1, line: 362, type: !9)
!180 = !DILocalVariable(name: "gfound", scope: !173, file: !1, line: 363, type: !9)
!181 = !DILocalVariable(name: "effs", scope: !173, file: !1, line: 367, type: !9)
!182 = !DILocalVariable(name: "en", scope: !173, file: !1, line: 368, type: !9)
!183 = !DILocalVariable(name: "ei", scope: !173, file: !1, line: 369, type: !9)
!184 = !DILocalVariable(name: "lfound", scope: !173, file: !1, line: 378, type: !9)
!185 = !DILocation(line: 351, column: 9, scope: !173)
!186 = !DILocation(line: 351, scope: !173)
!187 = !DILocation(line: 352, column: 9, scope: !173)
!188 = !DILocation(line: 352, scope: !173)
!189 = !DILocation(line: 353, column: 9, scope: !173)
!190 = !DILocation(line: 353, scope: !173)
!191 = !DILocation(line: 382, column: 72, scope: !173)
!192 = !DILocation(line: 361, column: 25, scope: !173)
!193 = !DILocation(line: 361, scope: !173)
!194 = !DILocation(line: 362, column: 25, scope: !173)
!195 = !DILocation(line: 362, scope: !173)
!196 = !DILocation(line: 363, column: 25, scope: !173)
!197 = !DILocation(line: 363, scope: !173)
!198 = !DILocation(line: 372, column: 40, scope: !173)
!199 = !DILocation(line: 366, column: 42, scope: !173)
!200 = !DILocation(line: 367, column: 33, scope: !173)
!201 = !DILocation(line: 367, scope: !173)
!202 = !DILocation(line: 368, column: 33, scope: !173)
!203 = !DILocation(line: 368, scope: !173)
!204 = !DILocation(line: 369, column: 33, scope: !173)
!205 = !DILocation(line: 369, scope: !173)
!206 = !DILocation(line: 370, column: 33, scope: !173)
!207 = !DILocation(line: 371, column: 81, scope: !173)
!208 = !DILocation(line: 378, column: 29, scope: !173)
!209 = !DILocation(line: 378, scope: !173)
!210 = !DILocation(line: 381, column: 46, scope: !173)
