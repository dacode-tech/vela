; ModuleID = 'bootstrap/stage2/src/checker/async_calls.vl'
source_filename = "bootstrap/stage2/src/checker/async_calls.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

define i64 @build_effect_set(i64 %0) !dbg !6 {
entry:
  %eff_opt = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %eff_opt, align 8, !dbg !5
  %set = alloca i64, align 8, !dbg !10
  %call = call i64 @make_empty_effect_set(), !dbg !10
  store i64 %call, ptr %set, align 8, !dbg !10, !tbaa !11
    #dbg_declare(ptr %set, !8, !DIExpression(), !15)
  %eff_opt1 = load i64, ptr %eff_opt, align 8, !dbg !10, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %eff_opt1, 255, !dbg !10
  %tag.val = call i64 @Option.Some(), !dbg !10
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.arm31, %match.next, %merge26
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  %set34 = load i64, ptr %set, align 8, !dbg !17, !tbaa !11
  ret i64 %set34, !dbg !17

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %eff_opt1, 8, !dbg !10
  %call2 = call i64 @str_eq(i64 %payload, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !10
  %cond = trunc i64 %call2 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

match.next:                                       ; preds = %entry
  %tag.val32 = call i64 @Option.None(), !dbg !16
  %match.cmp33 = icmp eq i64 %tag, %tag.val32, !dbg !16
  br i1 %match.cmp33, label %match.arm31, label %match.end, !dbg !16

then:                                             ; preds = %match.arm
  %set3 = load i64, ptr %set, align 8, !dbg !18, !tbaa !11
  %s.ptr = inttoptr i64 %set3 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !18
  store i64 1, ptr %field, align 8, !dbg !18
  br label %merge, !dbg !18

else:                                             ; preds = %match.arm
  br label %merge, !dbg !18

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !18
  %call4 = call i64 @str_eq(i64 %payload, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !18
  %cond5 = trunc i64 %call4 to i1, !dbg !18
  br i1 %cond5, label %then6, label %else7, !dbg !18

then6:                                            ; preds = %merge
  %set9 = load i64, ptr %set, align 8, !dbg !19, !tbaa !11
  %s.ptr10 = inttoptr i64 %set9 to ptr, !dbg !19
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !19
  store i64 1, ptr %field11, align 8, !dbg !19
  br label %merge8, !dbg !19

else7:                                            ; preds = %merge
  br label %merge8, !dbg !19

merge8:                                           ; preds = %else7, %then6
  %ifval12 = phi i64 [ 1, %then6 ], [ 0, %else7 ], !dbg !19
  %call13 = call i64 @str_eq(i64 %payload, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !19
  %cond14 = trunc i64 %call13 to i1, !dbg !19
  br i1 %cond14, label %then15, label %else16, !dbg !19

then15:                                           ; preds = %merge8
  %set18 = load i64, ptr %set, align 8, !dbg !20, !tbaa !11
  %s.ptr19 = inttoptr i64 %set18 to ptr, !dbg !20
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !20
  store i64 1, ptr %field20, align 8, !dbg !20
  br label %merge17, !dbg !20

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !20

merge17:                                          ; preds = %else16, %then15
  %ifval21 = phi i64 [ 1, %then15 ], [ 0, %else16 ], !dbg !20
  %call22 = call i64 @str_eq(i64 %payload, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !20
  %cond23 = trunc i64 %call22 to i1, !dbg !20
  br i1 %cond23, label %then24, label %else25, !dbg !20

then24:                                           ; preds = %merge17
  %set27 = load i64, ptr %set, align 8, !dbg !16, !tbaa !11
  %s.ptr28 = inttoptr i64 %set27 to ptr, !dbg !16
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !16
  store i64 1, ptr %field29, align 8, !dbg !16
  br label %merge26, !dbg !16

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !16

merge26:                                          ; preds = %else25, %then24
  %ifval30 = phi i64 [ 1, %then24 ], [ 0, %else25 ], !dbg !16
  store i64 %ifval30, ptr %match.res, align 8, !dbg !16
  br label %match.end, !dbg !16

match.arm31:                                      ; preds = %match.next
  br label %match.end, !dbg !16
}

declare i64 @Option.Some()

declare i64 @str_eq(i64, i64)

declare i64 @Option.None()

define internal i64 @async_ctx_is_async(i64 %0) !dbg !21 {
entry:
  %ctx = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %ctx, align 8, !dbg !17
  %is_async = alloca i64, align 8, !dbg !24
  store i64 0, ptr %is_async, align 8, !dbg !24, !tbaa !11
    #dbg_declare(ptr %is_async, !23, !DIExpression(), !25)
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !24, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !24
  store i64 0, ptr %match.res, align 8, !dbg !24
  %tag = and i64 %ctx1, 255, !dbg !24
  %match.cmp = icmp eq i64 %tag, 1, !dbg !24
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !24

match.end:                                        ; preds = %match.arm8, %match.next7, %match.arm5, %match.arm2, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !26
  %is_async10 = load i64, ptr %is_async, align 8, !dbg !27, !tbaa !11
  ret i64 %is_async10, !dbg !27

match.arm:                                        ; preds = %entry
  store i64 1, ptr %is_async, align 8, !dbg !28, !tbaa !11
  store i64 1, ptr %match.res, align 8, !dbg !28
  br label %match.end, !dbg !28

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !28
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !28

match.arm2:                                       ; preds = %match.next
  store i64 1, ptr %is_async, align 8, !dbg !26, !tbaa !11
  store i64 1, ptr %match.res, align 8, !dbg !26
  br label %match.end, !dbg !26

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 0, !dbg !26
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !26

match.arm5:                                       ; preds = %match.next4
  br label %match.end, !dbg !26

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !26
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !26

match.arm8:                                       ; preds = %match.next7
  br label %match.end, !dbg !26
}

define i64 @Checker.check_async_calls(i64 %0, i64 %1) !dbg !29 {
entry:
  %self = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %self, align 8, !dbg !27
  %file = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %file, align 8, !dbg !27
  %emap = alloca i64, align 8, !dbg !46
  %call = call i64 @Map.new(), !dbg !46
  store i64 %call, ptr %emap, align 8, !dbg !46, !tbaa !11
    #dbg_declare(ptr %emap, !31, !DIExpression(), !47)
  %file1 = load i64, ptr %file, align 8, !dbg !48, !tbaa !11
  %s.ptr = inttoptr i64 %file1 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  %decls = load i64, ptr %field, align 8, !dbg !48
  %decls2 = alloca i64, align 8, !dbg !48
  store i64 %decls, ptr %decls2, align 8, !dbg !48
    #dbg_declare(ptr %decls2, !32, !DIExpression(), !49)
  %call3 = call i64 @List.len(i64 %decls), !dbg !50
  %dcount = alloca i64, align 8, !dbg !50
  store i64 %call3, ptr %dcount, align 8, !dbg !50
    #dbg_declare(ptr %dcount, !33, !DIExpression(), !51)
  %di = alloca i64, align 8, !dbg !52
  store i64 0, ptr %di, align 8, !dbg !52, !tbaa !11
    #dbg_declare(ptr %di, !34, !DIExpression(), !53)
  br label %while.cond, !dbg !54

while.cond:                                       ; preds = %match.end, %entry
  %di4 = load i64, ptr %di, align 8, !dbg !54, !tbaa !11
  %lt = icmp slt i64 %di4, %call3, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond, label %while.body, label %while.end, !dbg !54

while.body:                                       ; preds = %while.cond
  %di5 = load i64, ptr %di, align 8, !dbg !55, !tbaa !11
  %idx = call i64 @List.__index(i64 %decls, i64 %di5), !dbg !55
  %d = alloca i64, align 8, !dbg !55
  store i64 %idx, ptr %d, align 8, !dbg !55
    #dbg_declare(ptr %d, !35, !DIExpression(), !56)
  %match.res = alloca i64, align 8, !dbg !55
  store i64 0, ptr %match.res, align 8, !dbg !55
  %tag = and i64 %idx, 255, !dbg !55
  %match.cmp = icmp eq i64 %tag, 0, !dbg !55
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !55

while.end:                                        ; preds = %while.cond
  %di2 = alloca i64, align 8, !dbg !57
  store i64 0, ptr %di2, align 8, !dbg !57, !tbaa !11
    #dbg_declare(ptr %di2, !36, !DIExpression(), !58)
  br label %while.cond15, !dbg !59

match.end:                                        ; preds = %match.arm13, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !55
  %di14 = load i64, ptr %di, align 8, !dbg !60, !tbaa !11
  %add = add i64 %di14, 1, !dbg !60
  store i64 %add, ptr %di, align 8, !dbg !60, !tbaa !11
  br label %while.cond, !dbg !60

match.arm:                                        ; preds = %while.body
  %payload = ashr i64 %idx, 8, !dbg !55
  %emap6 = load i64, ptr %emap, align 8, !dbg !55, !tbaa !11
  %s.ptr7 = inttoptr i64 %payload to ptr, !dbg !55
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !55
  %name = load i64, ptr %field8, align 8, !dbg !55
  %s.ptr9 = inttoptr i64 %payload to ptr, !dbg !55
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 10, !dbg !55
  %effect = load i64, ptr %field10, align 8, !dbg !55
  %call11 = call i64 @build_effect_set(i64 %effect), !dbg !55
  %call12 = call i64 @Map.set(i64 %emap6, i64 %name, i64 %call11), !dbg !55
  store i64 %call12, ptr %match.res, align 8, !dbg !55
  br label %match.end, !dbg !55

match.next:                                       ; preds = %while.body
  br label %match.arm13, !dbg !55

match.arm13:                                      ; preds = %match.next
  br label %match.end, !dbg !55

while.cond15:                                     ; preds = %match.end26, %while.end
  %di218 = load i64, ptr %di2, align 8, !dbg !59, !tbaa !11
  %lt19 = icmp slt i64 %di218, %call3, !dbg !59
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !59
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !59
  br i1 %cond21, label %while.body16, label %while.end17, !dbg !59

while.body16:                                     ; preds = %while.cond15
  %di222 = load i64, ptr %di2, align 8, !dbg !61, !tbaa !11
  %idx23 = call i64 @List.__index(i64 %decls, i64 %di222), !dbg !61
  %d2 = alloca i64, align 8, !dbg !61
  store i64 %idx23, ptr %d2, align 8, !dbg !61
    #dbg_declare(ptr %d2, !37, !DIExpression(), !62)
  %match.res24 = alloca i64, align 8, !dbg !61
  store i64 0, ptr %match.res24, align 8, !dbg !61
  %tag25 = and i64 %idx23, 255, !dbg !61
  %match.cmp28 = icmp eq i64 %tag25, 0, !dbg !61
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !61

while.end17:                                      ; preds = %while.cond15
  ret i64 0, !dbg !63

match.end26:                                      ; preds = %match.arm81, %while.end68, %while.end43, %match.arm27
  %match.val82 = load i64, ptr %match.res24, align 8, !dbg !64
  %di283 = load i64, ptr %di2, align 8, !dbg !63, !tbaa !11
  %add84 = add i64 %di283, 1, !dbg !63
  store i64 %add84, ptr %di2, align 8, !dbg !63, !tbaa !11
  br label %while.cond15, !dbg !63

match.arm27:                                      ; preds = %while.body16
  %payload30 = ashr i64 %idx23, 8, !dbg !61
  %self31 = load i64, ptr %self, align 8, !dbg !61, !tbaa !11
  %emap32 = load i64, ptr %emap, align 8, !dbg !61, !tbaa !11
  %call33 = call i64 @Checker.walk_fn_for_async(i64 %self31, i64 %payload30, i64 %emap32), !dbg !61
  store i64 %call33, ptr %match.res24, align 8, !dbg !61
  br label %match.end26, !dbg !61

match.next29:                                     ; preds = %while.body16
  %match.cmp35 = icmp eq i64 %tag25, 1, !dbg !61
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !61

match.arm34:                                      ; preds = %match.next29
  %payload37 = ashr i64 %idx23, 8, !dbg !61
  %s.ptr38 = inttoptr i64 %payload37 to ptr, !dbg !65
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 5, !dbg !65
  %methods = load i64, ptr %field39, align 8, !dbg !65
  %ms = alloca i64, align 8, !dbg !65
  store i64 %methods, ptr %ms, align 8, !dbg !65
    #dbg_declare(ptr %ms, !38, !DIExpression(), !66)
  %call40 = call i64 @List.len(i64 %methods), !dbg !67
  %mc = alloca i64, align 8, !dbg !67
  store i64 %call40, ptr %mc, align 8, !dbg !67
    #dbg_declare(ptr %mc, !39, !DIExpression(), !68)
  %mi = alloca i64, align 8, !dbg !69
  store i64 0, ptr %mi, align 8, !dbg !69, !tbaa !11
    #dbg_declare(ptr %mi, !40, !DIExpression(), !70)
  br label %while.cond41, !dbg !71

match.next36:                                     ; preds = %match.next29
  %match.cmp56 = icmp eq i64 %tag25, 6, !dbg !72
  br i1 %match.cmp56, label %match.arm55, label %match.next57, !dbg !72

while.cond41:                                     ; preds = %while.body42, %match.arm34
  %mi44 = load i64, ptr %mi, align 8, !dbg !71, !tbaa !11
  %lt45 = icmp slt i64 %mi44, %call40, !dbg !71
  %lt.i6446 = zext i1 %lt45 to i64, !dbg !71
  %cond47 = trunc i64 %lt.i6446 to i1, !dbg !71
  br i1 %cond47, label %while.body42, label %while.end43, !dbg !71

while.body42:                                     ; preds = %while.cond41
  %mi48 = load i64, ptr %mi, align 8, !dbg !73, !tbaa !11
  %idx49 = call i64 @List.__index(i64 %methods, i64 %mi48), !dbg !73
  %m = alloca i64, align 8, !dbg !73
  store i64 %idx49, ptr %m, align 8, !dbg !73
    #dbg_declare(ptr %m, !41, !DIExpression(), !74)
  %self50 = load i64, ptr %self, align 8, !dbg !73, !tbaa !11
  %emap51 = load i64, ptr %emap, align 8, !dbg !73, !tbaa !11
  %call52 = call i64 @Checker.walk_fn_for_async(i64 %self50, i64 %idx49, i64 %emap51), !dbg !73
  %mi53 = load i64, ptr %mi, align 8, !dbg !72, !tbaa !11
  %add54 = add i64 %mi53, 1, !dbg !72
  store i64 %add54, ptr %mi, align 8, !dbg !72, !tbaa !11
  br label %while.cond41, !dbg !72

while.end43:                                      ; preds = %while.cond41
  br label %match.end26, !dbg !72

match.arm55:                                      ; preds = %match.next36
  %payload58 = ashr i64 %idx23, 8, !dbg !72
  %s.ptr59 = inttoptr i64 %payload58 to ptr, !dbg !75
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 5, !dbg !75
  %methods61 = load i64, ptr %field60, align 8, !dbg !75
  %ms62 = alloca i64, align 8, !dbg !75
  store i64 %methods61, ptr %ms62, align 8, !dbg !75
    #dbg_declare(ptr %ms62, !42, !DIExpression(), !76)
  %call63 = call i64 @List.len(i64 %methods61), !dbg !77
  %mc64 = alloca i64, align 8, !dbg !77
  store i64 %call63, ptr %mc64, align 8, !dbg !77
    #dbg_declare(ptr %mc64, !43, !DIExpression(), !78)
  %mi65 = alloca i64, align 8, !dbg !79
  store i64 0, ptr %mi65, align 8, !dbg !79, !tbaa !11
    #dbg_declare(ptr %mi65, !44, !DIExpression(), !80)
  br label %while.cond66, !dbg !81

match.next57:                                     ; preds = %match.next36
  br label %match.arm81, !dbg !64

while.cond66:                                     ; preds = %while.body67, %match.arm55
  %mi69 = load i64, ptr %mi65, align 8, !dbg !81, !tbaa !11
  %lt70 = icmp slt i64 %mi69, %call63, !dbg !81
  %lt.i6471 = zext i1 %lt70 to i64, !dbg !81
  %cond72 = trunc i64 %lt.i6471 to i1, !dbg !81
  br i1 %cond72, label %while.body67, label %while.end68, !dbg !81

while.body67:                                     ; preds = %while.cond66
  %mi73 = load i64, ptr %mi65, align 8, !dbg !82, !tbaa !11
  %idx74 = call i64 @List.__index(i64 %methods61, i64 %mi73), !dbg !82
  %m75 = alloca i64, align 8, !dbg !82
  store i64 %idx74, ptr %m75, align 8, !dbg !82
    #dbg_declare(ptr %m75, !45, !DIExpression(), !83)
  %self76 = load i64, ptr %self, align 8, !dbg !82, !tbaa !11
  %emap77 = load i64, ptr %emap, align 8, !dbg !82, !tbaa !11
  %call78 = call i64 @Checker.walk_fn_for_async(i64 %self76, i64 %idx74, i64 %emap77), !dbg !82
  %mi79 = load i64, ptr %mi65, align 8, !dbg !64, !tbaa !11
  %add80 = add i64 %mi79, 1, !dbg !64
  store i64 %add80, ptr %mi65, align 8, !dbg !64, !tbaa !11
  br label %while.cond66, !dbg !64

while.end68:                                      ; preds = %while.cond66
  br label %match.end26, !dbg !64

match.arm81:                                      ; preds = %match.next57
  br label %match.end26, !dbg !64
}

declare i64 @Map.new()

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @Map.set(i64, i64, i64)

define i64 @Checker.walk_fn_for_async(i64 %0, i64 %1, i64 %2) !dbg !84 {
entry:
  %self = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %self, align 8, !dbg !63
  %fd = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %fd, align 8, !dbg !63
  %emap = alloca i64, align 8, !dbg !63
  store i64 %2, ptr %emap, align 8, !dbg !63
  %fd1 = load i64, ptr %fd, align 8, !dbg !88, !tbaa !11
  %s.ptr = inttoptr i64 %fd1 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !88
  %effect = load i64, ptr %field, align 8, !dbg !88
  %call = call i64 @build_effect_set(i64 %effect), !dbg !88
  %caller = alloca i64, align 8, !dbg !88
  store i64 %call, ptr %caller, align 8, !dbg !88
    #dbg_declare(ptr %caller, !86, !DIExpression(), !89)
  %ctx = alloca i64, align 8, !dbg !90
  store i64 0, ptr %ctx, align 8, !dbg !90, !tbaa !11
    #dbg_declare(ptr %ctx, !87, !DIExpression(), !91)
  %call2 = call i64 @EffectSet.__field_get_has_async(i64 %call), !dbg !90
  %cond = trunc i64 %call2 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  store i64 1, ptr %ctx, align 8, !dbg !92, !tbaa !11
  br label %merge, !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !92
  %self3 = load i64, ptr %self, align 8, !dbg !92, !tbaa !11
  %fd4 = load i64, ptr %fd, align 8, !dbg !92, !tbaa !11
  %s.ptr5 = inttoptr i64 %fd4 to ptr, !dbg !92
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 8, !dbg !92
  %body_block = load i64, ptr %field6, align 8, !dbg !92
  %emap7 = load i64, ptr %emap, align 8, !dbg !92, !tbaa !11
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !92, !tbaa !11
  %call9 = call i64 @Checker.walk_async_block(i64 %self3, i64 %body_block, i64 %emap7, i64 %ctx8), !dbg !92
  ret i64 %call9, !dbg !92
}

declare i64 @EffectSet.__field_get_has_async(i64)

define i64 @Checker.walk_async_block(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !93 {
entry:
  %self = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %self, align 8, !dbg !92
  %b = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %b, align 8, !dbg !92
  %emap = alloca i64, align 8, !dbg !92
  store i64 %2, ptr %emap, align 8, !dbg !92
  %ctx = alloca i64, align 8, !dbg !92
  store i64 %3, ptr %ctx, align 8, !dbg !92
  %b1 = load i64, ptr %b, align 8, !dbg !99, !tbaa !11
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !99
  %stmts = load i64, ptr %field, align 8, !dbg !99
  %stmts2 = alloca i64, align 8, !dbg !99
  store i64 %stmts, ptr %stmts2, align 8, !dbg !99
    #dbg_declare(ptr %stmts2, !95, !DIExpression(), !100)
  %call = call i64 @List.len(i64 %stmts), !dbg !101
  %n = alloca i64, align 8, !dbg !101
  store i64 %call, ptr %n, align 8, !dbg !101
    #dbg_declare(ptr %n, !96, !DIExpression(), !102)
  %i = alloca i64, align 8, !dbg !103
  store i64 0, ptr %i, align 8, !dbg !103, !tbaa !11
    #dbg_declare(ptr %i, !97, !DIExpression(), !104)
  br label %while.cond, !dbg !105

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !105, !tbaa !11
  %lt = icmp slt i64 %i3, %call, !dbg !105
  %lt.i64 = zext i1 %lt to i64, !dbg !105
  %cond = trunc i64 %lt.i64 to i1, !dbg !105
  br i1 %cond, label %while.body, label %while.end, !dbg !105

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !106, !tbaa !11
  %idx = call i64 @List.__index(i64 %stmts, i64 %i4), !dbg !106
  %s = alloca i64, align 8, !dbg !106
  store i64 %idx, ptr %s, align 8, !dbg !106
    #dbg_declare(ptr %s, !98, !DIExpression(), !107)
  %self5 = load i64, ptr %self, align 8, !dbg !106, !tbaa !11
  %emap6 = load i64, ptr %emap, align 8, !dbg !106, !tbaa !11
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !106, !tbaa !11
  %call8 = call i64 @Checker.walk_async_stmt(i64 %self5, i64 %idx, i64 %emap6, i64 %ctx7), !dbg !106
  %i9 = load i64, ptr %i, align 8, !dbg !108, !tbaa !11
  %add = add i64 %i9, 1, !dbg !108
  store i64 %add, ptr %i, align 8, !dbg !108, !tbaa !11
  br label %while.cond, !dbg !108

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !108
}

define i64 @Checker.walk_async_stmt(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !109 {
entry:
  %self = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %self, align 8, !dbg !108
  %s = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %s, align 8, !dbg !108
  %emap = alloca i64, align 8, !dbg !108
  store i64 %2, ptr %emap, align 8, !dbg !108
  %ctx = alloca i64, align 8, !dbg !108
  store i64 %3, ptr %ctx, align 8, !dbg !108
  %s1 = load i64, ptr %s, align 8, !dbg !108, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !108
  store i64 0, ptr %match.res, align 8, !dbg !108
  %tag = and i64 %s1, 255, !dbg !108
  %match.cmp = icmp eq i64 %tag, 0, !dbg !108
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !108

match.end:                                        ; preds = %match.arm173, %match.next171, %match.arm169, %match.arm158, %match.arm147, %match.end127, %match.arm65, %match.end51, %match.arm25, %match.end13, %match.arm
  %match.val176 = load i64, ptr %match.res, align 8, !dbg !114
  ret i64 %match.val176, !dbg !114

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !108
  %self2 = load i64, ptr %self, align 8, !dbg !108, !tbaa !11
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !108
  %expr = load i64, ptr %field, align 8, !dbg !108
  %emap3 = load i64, ptr %emap, align 8, !dbg !108, !tbaa !11
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !11
  %call = call i64 @Checker.walk_async_expr(i64 %self2, i64 %expr, i64 %emap3, i64 %ctx4), !dbg !108
  store i64 %call, ptr %match.res, align 8, !dbg !108
  br label %match.end, !dbg !108

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !108
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !108

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %s1, 8, !dbg !108
  %s.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !108
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !108
  %value = load i64, ptr %field10, align 8, !dbg !108
  %match.res11 = alloca i64, align 8, !dbg !108
  store i64 0, ptr %match.res11, align 8, !dbg !108
  %tag12 = and i64 %value, 255, !dbg !108
  %tag.val = call i64 @Option.Some(), !dbg !108
  %match.cmp15 = icmp eq i64 %tag12, %tag.val, !dbg !108
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !108

match.next7:                                      ; preds = %match.next
  %match.cmp26 = icmp eq i64 %tag, 2, !dbg !108
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !108

match.end13:                                      ; preds = %match.arm22, %match.next16, %match.arm14
  %match.val = load i64, ptr %match.res11, align 8, !dbg !108
  store i64 %match.val, ptr %match.res, align 8, !dbg !108
  br label %match.end, !dbg !108

match.arm14:                                      ; preds = %match.arm5
  %payload17 = ashr i64 %value, 8, !dbg !108
  %self18 = load i64, ptr %self, align 8, !dbg !108, !tbaa !11
  %emap19 = load i64, ptr %emap, align 8, !dbg !108, !tbaa !11
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !11
  %call21 = call i64 @Checker.walk_async_expr(i64 %self18, i64 %payload17, i64 %emap19, i64 %ctx20), !dbg !108
  store i64 %call21, ptr %match.res11, align 8, !dbg !108
  br label %match.end13, !dbg !108

match.next16:                                     ; preds = %match.arm5
  %tag.val23 = call i64 @Option.None(), !dbg !108
  %match.cmp24 = icmp eq i64 %tag12, %tag.val23, !dbg !108
  br i1 %match.cmp24, label %match.arm22, label %match.end13, !dbg !108

match.arm22:                                      ; preds = %match.next16
  br label %match.end13, !dbg !108

match.arm25:                                      ; preds = %match.next7
  %payload28 = ashr i64 %s1, 8, !dbg !108
  %self29 = load i64, ptr %self, align 8, !dbg !108, !tbaa !11
  %s.ptr30 = inttoptr i64 %payload28 to ptr, !dbg !108
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !108
  %target = load i64, ptr %field31, align 8, !dbg !108
  %emap32 = load i64, ptr %emap, align 8, !dbg !108, !tbaa !11
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !11
  %call34 = call i64 @Checker.walk_async_expr(i64 %self29, i64 %target, i64 %emap32, i64 %ctx33), !dbg !108
  %self35 = load i64, ptr %self, align 8, !dbg !108, !tbaa !11
  %s.ptr36 = inttoptr i64 %payload28 to ptr, !dbg !108
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 3, !dbg !108
  %value38 = load i64, ptr %field37, align 8, !dbg !108
  %emap39 = load i64, ptr %emap, align 8, !dbg !108, !tbaa !11
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !11
  %call41 = call i64 @Checker.walk_async_expr(i64 %self35, i64 %value38, i64 %emap39, i64 %ctx40), !dbg !108
  store i64 %call41, ptr %match.res, align 8, !dbg !108
  br label %match.end, !dbg !108

match.next27:                                     ; preds = %match.next7
  %match.cmp43 = icmp eq i64 %tag, 3, !dbg !108
  br i1 %match.cmp43, label %match.arm42, label %match.next44, !dbg !108

match.arm42:                                      ; preds = %match.next27
  %payload45 = ashr i64 %s1, 8, !dbg !108
  %s.ptr46 = inttoptr i64 %payload45 to ptr, !dbg !108
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 3, !dbg !108
  %value48 = load i64, ptr %field47, align 8, !dbg !108
  %match.res49 = alloca i64, align 8, !dbg !108
  store i64 0, ptr %match.res49, align 8, !dbg !108
  %tag50 = and i64 %value48, 255, !dbg !108
  %tag.val53 = call i64 @Option.Some(), !dbg !108
  %match.cmp54 = icmp eq i64 %tag50, %tag.val53, !dbg !108
  br i1 %match.cmp54, label %match.arm52, label %match.next55, !dbg !108

match.next44:                                     ; preds = %match.next27
  %match.cmp66 = icmp eq i64 %tag, 4, !dbg !108
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !108

match.end51:                                      ; preds = %match.arm61, %match.next55, %match.arm52
  %match.val64 = load i64, ptr %match.res49, align 8, !dbg !108
  store i64 %match.val64, ptr %match.res, align 8, !dbg !108
  br label %match.end, !dbg !108

match.arm52:                                      ; preds = %match.arm42
  %payload56 = ashr i64 %value48, 8, !dbg !108
  %self57 = load i64, ptr %self, align 8, !dbg !108, !tbaa !11
  %emap58 = load i64, ptr %emap, align 8, !dbg !108, !tbaa !11
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !11
  %call60 = call i64 @Checker.walk_async_expr(i64 %self57, i64 %payload56, i64 %emap58, i64 %ctx59), !dbg !108
  store i64 %call60, ptr %match.res49, align 8, !dbg !108
  br label %match.end51, !dbg !108

match.next55:                                     ; preds = %match.arm42
  %tag.val62 = call i64 @Option.None(), !dbg !108
  %match.cmp63 = icmp eq i64 %tag50, %tag.val62, !dbg !108
  br i1 %match.cmp63, label %match.arm61, label %match.end51, !dbg !108

match.arm61:                                      ; preds = %match.next55
  br label %match.end51, !dbg !108

match.arm65:                                      ; preds = %match.next44
  %payload68 = ashr i64 %s1, 8, !dbg !108
  %self69 = load i64, ptr %self, align 8, !dbg !108, !tbaa !11
  %s.ptr70 = inttoptr i64 %payload68 to ptr, !dbg !108
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 3, !dbg !108
  %value72 = load i64, ptr %field71, align 8, !dbg !108
  %emap73 = load i64, ptr %emap, align 8, !dbg !108, !tbaa !11
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !11
  %call75 = call i64 @Checker.walk_async_expr(i64 %self69, i64 %value72, i64 %emap73, i64 %ctx74), !dbg !108
  store i64 %call75, ptr %match.res, align 8, !dbg !108
  br label %match.end, !dbg !108

match.next67:                                     ; preds = %match.next44
  %match.cmp77 = icmp eq i64 %tag, 5, !dbg !108
  br i1 %match.cmp77, label %match.arm76, label %match.next78, !dbg !108

match.arm76:                                      ; preds = %match.next67
  %payload79 = ashr i64 %s1, 8, !dbg !108
  %s.ptr80 = inttoptr i64 %payload79 to ptr, !dbg !108
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 1, !dbg !108
  %iter = load i64, ptr %field81, align 8, !dbg !108
  %match.res82 = alloca i64, align 8, !dbg !108
  store i64 0, ptr %match.res82, align 8, !dbg !108
  %tag83 = and i64 %iter, 255, !dbg !108
  %tag.val86 = call i64 @Option.Some(), !dbg !108
  %match.cmp87 = icmp eq i64 %tag83, %tag.val86, !dbg !108
  br i1 %match.cmp87, label %match.arm85, label %match.next88, !dbg !108

match.next78:                                     ; preds = %match.next67
  %match.cmp148 = icmp eq i64 %tag, 8, !dbg !114
  br i1 %match.cmp148, label %match.arm147, label %match.next149, !dbg !114

match.end84:                                      ; preds = %match.arm95, %match.next88, %match.arm85
  %match.val98 = load i64, ptr %match.res82, align 8, !dbg !115
  %s.ptr99 = inttoptr i64 %payload79 to ptr, !dbg !115
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 2, !dbg !115
  %range = load i64, ptr %field100, align 8, !dbg !115
  %match.res101 = alloca i64, align 8, !dbg !115
  store i64 0, ptr %match.res101, align 8, !dbg !115
  %tag102 = and i64 %range, 255, !dbg !115
  %tag.val105 = call i64 @Option.Some(), !dbg !115
  %match.cmp106 = icmp eq i64 %tag102, %tag.val105, !dbg !115
  br i1 %match.cmp106, label %match.arm104, label %match.next107, !dbg !115

match.arm85:                                      ; preds = %match.arm76
  %payload89 = ashr i64 %iter, 8, !dbg !108
  %call90 = call i64 @ForIter.__field_get_expr(i64 %payload89), !dbg !115
  %it_expr = alloca i64, align 8, !dbg !115
  store i64 %call90, ptr %it_expr, align 8, !dbg !115
    #dbg_declare(ptr %it_expr, !111, !DIExpression(), !116)
  %self91 = load i64, ptr %self, align 8, !dbg !115, !tbaa !11
  %emap92 = load i64, ptr %emap, align 8, !dbg !115, !tbaa !11
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !115, !tbaa !11
  %call94 = call i64 @Checker.walk_async_expr(i64 %self91, i64 %call90, i64 %emap92, i64 %ctx93), !dbg !115
  store i64 %call94, ptr %match.res82, align 8, !dbg !115
  br label %match.end84, !dbg !115

match.next88:                                     ; preds = %match.arm76
  %tag.val96 = call i64 @Option.None(), !dbg !115
  %match.cmp97 = icmp eq i64 %tag83, %tag.val96, !dbg !115
  br i1 %match.cmp97, label %match.arm95, label %match.end84, !dbg !115

match.arm95:                                      ; preds = %match.next88
  br label %match.end84, !dbg !115

match.end103:                                     ; preds = %match.arm119, %match.next107, %match.arm104
  %match.val122 = load i64, ptr %match.res101, align 8, !dbg !114
  %s.ptr123 = inttoptr i64 %payload79 to ptr, !dbg !114
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 3, !dbg !114
  %cond = load i64, ptr %field124, align 8, !dbg !114
  %match.res125 = alloca i64, align 8, !dbg !114
  store i64 0, ptr %match.res125, align 8, !dbg !114
  %tag126 = and i64 %cond, 255, !dbg !114
  %tag.val129 = call i64 @Option.Some(), !dbg !114
  %match.cmp130 = icmp eq i64 %tag126, %tag.val129, !dbg !114
  br i1 %match.cmp130, label %match.arm128, label %match.next131, !dbg !114

match.arm104:                                     ; preds = %match.end84
  %payload108 = ashr i64 %range, 8, !dbg !115
  %call109 = call i64 @ForRange.__field_get_start(i64 %payload108), !dbg !117
  %rg_start = alloca i64, align 8, !dbg !117
  store i64 %call109, ptr %rg_start, align 8, !dbg !117
    #dbg_declare(ptr %rg_start, !112, !DIExpression(), !118)
  %call110 = call i64 @ForRange.__field_get_end(i64 %payload108), !dbg !114
  %rg_end = alloca i64, align 8, !dbg !114
  store i64 %call110, ptr %rg_end, align 8, !dbg !114
    #dbg_declare(ptr %rg_end, !113, !DIExpression(), !119)
  %self111 = load i64, ptr %self, align 8, !dbg !114, !tbaa !11
  %emap112 = load i64, ptr %emap, align 8, !dbg !114, !tbaa !11
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !11
  %call114 = call i64 @Checker.walk_async_expr(i64 %self111, i64 %call109, i64 %emap112, i64 %ctx113), !dbg !114
  %self115 = load i64, ptr %self, align 8, !dbg !114, !tbaa !11
  %emap116 = load i64, ptr %emap, align 8, !dbg !114, !tbaa !11
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !11
  %call118 = call i64 @Checker.walk_async_expr(i64 %self115, i64 %call110, i64 %emap116, i64 %ctx117), !dbg !114
  store i64 %call118, ptr %match.res101, align 8, !dbg !114
  br label %match.end103, !dbg !114

match.next107:                                    ; preds = %match.end84
  %tag.val120 = call i64 @Option.None(), !dbg !114
  %match.cmp121 = icmp eq i64 %tag102, %tag.val120, !dbg !114
  br i1 %match.cmp121, label %match.arm119, label %match.end103, !dbg !114

match.arm119:                                     ; preds = %match.next107
  br label %match.end103, !dbg !114

match.end127:                                     ; preds = %match.arm137, %match.next131, %match.arm128
  %match.val140 = load i64, ptr %match.res125, align 8, !dbg !114
  %self141 = load i64, ptr %self, align 8, !dbg !114, !tbaa !11
  %s.ptr142 = inttoptr i64 %payload79 to ptr, !dbg !114
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 4, !dbg !114
  %body = load i64, ptr %field143, align 8, !dbg !114
  %emap144 = load i64, ptr %emap, align 8, !dbg !114, !tbaa !11
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !11
  %call146 = call i64 @Checker.walk_async_block(i64 %self141, i64 %body, i64 %emap144, i64 %ctx145), !dbg !114
  store i64 %call146, ptr %match.res, align 8, !dbg !114
  br label %match.end, !dbg !114

match.arm128:                                     ; preds = %match.end103
  %payload132 = ashr i64 %cond, 8, !dbg !114
  %self133 = load i64, ptr %self, align 8, !dbg !114, !tbaa !11
  %emap134 = load i64, ptr %emap, align 8, !dbg !114, !tbaa !11
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !11
  %call136 = call i64 @Checker.walk_async_expr(i64 %self133, i64 %payload132, i64 %emap134, i64 %ctx135), !dbg !114
  store i64 %call136, ptr %match.res125, align 8, !dbg !114
  br label %match.end127, !dbg !114

match.next131:                                    ; preds = %match.end103
  %tag.val138 = call i64 @Option.None(), !dbg !114
  %match.cmp139 = icmp eq i64 %tag126, %tag.val138, !dbg !114
  br i1 %match.cmp139, label %match.arm137, label %match.end127, !dbg !114

match.arm137:                                     ; preds = %match.next131
  br label %match.end127, !dbg !114

match.arm147:                                     ; preds = %match.next78
  %payload150 = ashr i64 %s1, 8, !dbg !114
  %self151 = load i64, ptr %self, align 8, !dbg !114, !tbaa !11
  %s.ptr152 = inttoptr i64 %payload150 to ptr, !dbg !114
  %field153 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr152, i32 0, i32 1, !dbg !114
  %call154 = load i64, ptr %field153, align 8, !dbg !114
  %emap155 = load i64, ptr %emap, align 8, !dbg !114, !tbaa !11
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !11
  %call157 = call i64 @Checker.walk_async_expr(i64 %self151, i64 %call154, i64 %emap155, i64 %ctx156), !dbg !114
  store i64 %call157, ptr %match.res, align 8, !dbg !114
  br label %match.end, !dbg !114

match.next149:                                    ; preds = %match.next78
  %match.cmp159 = icmp eq i64 %tag, 9, !dbg !114
  br i1 %match.cmp159, label %match.arm158, label %match.next160, !dbg !114

match.arm158:                                     ; preds = %match.next149
  %payload161 = ashr i64 %s1, 8, !dbg !114
  %self162 = load i64, ptr %self, align 8, !dbg !114, !tbaa !11
  %s.ptr163 = inttoptr i64 %payload161 to ptr, !dbg !114
  %field164 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr163, i32 0, i32 1, !dbg !114
  %call165 = load i64, ptr %field164, align 8, !dbg !114
  %emap166 = load i64, ptr %emap, align 8, !dbg !114, !tbaa !11
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !11
  %call168 = call i64 @Checker.walk_async_expr(i64 %self162, i64 %call165, i64 %emap166, i64 %ctx167), !dbg !114
  store i64 %call168, ptr %match.res, align 8, !dbg !114
  br label %match.end, !dbg !114

match.next160:                                    ; preds = %match.next149
  %match.cmp170 = icmp eq i64 %tag, 6, !dbg !114
  br i1 %match.cmp170, label %match.arm169, label %match.next171, !dbg !114

match.arm169:                                     ; preds = %match.next160
  %payload172 = ashr i64 %s1, 8, !dbg !114
  br label %match.end, !dbg !114

match.next171:                                    ; preds = %match.next160
  %match.cmp174 = icmp eq i64 %tag, 7, !dbg !114
  br i1 %match.cmp174, label %match.arm173, label %match.end, !dbg !114

match.arm173:                                     ; preds = %match.next171
  %payload175 = ashr i64 %s1, 8, !dbg !114
  br label %match.end, !dbg !114
}

define i64 @Checker.walk_async_expr(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !120 {
entry:
  %self = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %self, align 8, !dbg !114
  %e = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %e, align 8, !dbg !114
  %emap = alloca i64, align 8, !dbg !114
  store i64 %2, ptr %emap, align 8, !dbg !114
  %ctx = alloca i64, align 8, !dbg !114
  store i64 %3, ptr %ctx, align 8, !dbg !114
  %e1 = load i64, ptr %e, align 8, !dbg !114, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !114
  store i64 0, ptr %match.res, align 8, !dbg !114
  %tag = and i64 %e1, 255, !dbg !114
  %match.cmp = icmp eq i64 %tag, 7, !dbg !114
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !114

match.end:                                        ; preds = %match.arm377, %match.arm364, %match.arm355, %match.arm344, %match.arm334, %while.end321, %match.end297, %match.arm252, %match.arm241, %match.arm225, %match.arm202, %match.end188, %match.arm138, %match.arm127, %while.end113, %match.arm87, %match.end74, %match.arm43, %match.arm27, %match.end14
  %match.val378 = load i64, ptr %match.res, align 8, !dbg !142
  ret i64 %match.val378, !dbg !142

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !114
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !143
  %args = load i64, ptr %field, align 8, !dbg !143
  %args2 = alloca i64, align 8, !dbg !143
  store i64 %args, ptr %args2, align 8, !dbg !143
    #dbg_declare(ptr %args2, !122, !DIExpression(), !144)
  %call = call i64 @List.len(i64 %args), !dbg !145
  %an = alloca i64, align 8, !dbg !145
  store i64 %call, ptr %an, align 8, !dbg !145
    #dbg_declare(ptr %an, !123, !DIExpression(), !146)
  %ai = alloca i64, align 8, !dbg !147
  store i64 0, ptr %ai, align 8, !dbg !147, !tbaa !11
    #dbg_declare(ptr %ai, !124, !DIExpression(), !148)
  br label %while.cond, !dbg !149

match.next:                                       ; preds = %entry
  %match.cmp28 = icmp eq i64 %tag, 5, !dbg !150
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !150

while.cond:                                       ; preds = %while.body, %match.arm
  %ai3 = load i64, ptr %ai, align 8, !dbg !149, !tbaa !11
  %lt = icmp slt i64 %ai3, %call, !dbg !149
  %lt.i64 = zext i1 %lt to i64, !dbg !149
  %cond = trunc i64 %lt.i64 to i1, !dbg !149
  br i1 %cond, label %while.body, label %while.end, !dbg !149

while.body:                                       ; preds = %while.cond
  %ai4 = load i64, ptr %ai, align 8, !dbg !151, !tbaa !11
  %idx = call i64 @List.__index(i64 %args, i64 %ai4), !dbg !151
  %a = alloca i64, align 8, !dbg !151
  store i64 %idx, ptr %a, align 8, !dbg !151
    #dbg_declare(ptr %a, !125, !DIExpression(), !152)
  %self5 = load i64, ptr %self, align 8, !dbg !151, !tbaa !11
  %emap6 = load i64, ptr %emap, align 8, !dbg !151, !tbaa !11
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !151, !tbaa !11
  %call8 = call i64 @Checker.walk_async_expr(i64 %self5, i64 %idx, i64 %emap6, i64 %ctx7), !dbg !151
  %ai9 = load i64, ptr %ai, align 8, !dbg !150, !tbaa !11
  %add = add i64 %ai9, 1, !dbg !150
  store i64 %add, ptr %ai, align 8, !dbg !150, !tbaa !11
  br label %while.cond, !dbg !150

while.end:                                        ; preds = %while.cond
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !150
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !150
  %func = load i64, ptr %field11, align 8, !dbg !150
  %match.res12 = alloca i64, align 8, !dbg !150
  store i64 0, ptr %match.res12, align 8, !dbg !150
  %tag13 = and i64 %func, 255, !dbg !150
  %match.cmp16 = icmp eq i64 %tag13, 0, !dbg !150
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !150

match.end14:                                      ; preds = %match.arm19, %match.arm15
  %match.val = load i64, ptr %match.res12, align 8, !dbg !150
  store i64 %match.val, ptr %match.res, align 8, !dbg !150
  br label %match.end, !dbg !150

match.arm15:                                      ; preds = %while.end
  %payload18 = ashr i64 %func, 8, !dbg !150
  br label %match.end14, !dbg !150

match.next17:                                     ; preds = %while.end
  br label %match.arm19, !dbg !150

match.arm19:                                      ; preds = %match.next17
  %self20 = load i64, ptr %self, align 8, !dbg !150, !tbaa !11
  %s.ptr21 = inttoptr i64 %payload to ptr, !dbg !150
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !150
  %func23 = load i64, ptr %field22, align 8, !dbg !150
  %emap24 = load i64, ptr %emap, align 8, !dbg !150, !tbaa !11
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %call26 = call i64 @Checker.walk_async_expr(i64 %self20, i64 %func23, i64 %emap24, i64 %ctx25), !dbg !150
  store i64 %call26, ptr %match.res12, align 8, !dbg !150
  br label %match.end14, !dbg !150

match.arm27:                                      ; preds = %match.next
  %payload30 = ashr i64 %e1, 8, !dbg !150
  %self31 = load i64, ptr %self, align 8, !dbg !150, !tbaa !11
  %s.ptr32 = inttoptr i64 %payload30 to ptr, !dbg !150
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !150
  %left = load i64, ptr %field33, align 8, !dbg !150
  %emap34 = load i64, ptr %emap, align 8, !dbg !150, !tbaa !11
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %call36 = call i64 @Checker.walk_async_expr(i64 %self31, i64 %left, i64 %emap34, i64 %ctx35), !dbg !150
  %self37 = load i64, ptr %self, align 8, !dbg !150, !tbaa !11
  %s.ptr38 = inttoptr i64 %payload30 to ptr, !dbg !150
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !150
  %right = load i64, ptr %field39, align 8, !dbg !150
  %emap40 = load i64, ptr %emap, align 8, !dbg !150, !tbaa !11
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %call42 = call i64 @Checker.walk_async_expr(i64 %self37, i64 %right, i64 %emap40, i64 %ctx41), !dbg !150
  store i64 %call42, ptr %match.res, align 8, !dbg !150
  br label %match.end, !dbg !150

match.next29:                                     ; preds = %match.next
  %match.cmp44 = icmp eq i64 %tag, 6, !dbg !150
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !150

match.arm43:                                      ; preds = %match.next29
  %payload46 = ashr i64 %e1, 8, !dbg !150
  %self47 = load i64, ptr %self, align 8, !dbg !150, !tbaa !11
  %s.ptr48 = inttoptr i64 %payload46 to ptr, !dbg !150
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !150
  %x = load i64, ptr %field49, align 8, !dbg !150
  %emap50 = load i64, ptr %emap, align 8, !dbg !150, !tbaa !11
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %call52 = call i64 @Checker.walk_async_expr(i64 %self47, i64 %x, i64 %emap50, i64 %ctx51), !dbg !150
  store i64 %call52, ptr %match.res, align 8, !dbg !150
  br label %match.end, !dbg !150

match.next45:                                     ; preds = %match.next29
  %match.cmp54 = icmp eq i64 %tag, 16, !dbg !150
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !150

match.arm53:                                      ; preds = %match.next45
  %payload56 = ashr i64 %e1, 8, !dbg !150
  %self57 = load i64, ptr %self, align 8, !dbg !150, !tbaa !11
  %s.ptr58 = inttoptr i64 %payload56 to ptr, !dbg !150
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !150
  %cond60 = load i64, ptr %field59, align 8, !dbg !150
  %emap61 = load i64, ptr %emap, align 8, !dbg !150, !tbaa !11
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %call63 = call i64 @Checker.walk_async_expr(i64 %self57, i64 %cond60, i64 %emap61, i64 %ctx62), !dbg !150
  %self64 = load i64, ptr %self, align 8, !dbg !150, !tbaa !11
  %s.ptr65 = inttoptr i64 %payload56 to ptr, !dbg !150
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 2, !dbg !150
  %then_block = load i64, ptr %field66, align 8, !dbg !150
  %emap67 = load i64, ptr %emap, align 8, !dbg !150, !tbaa !11
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %call69 = call i64 @Checker.walk_async_block(i64 %self64, i64 %then_block, i64 %emap67, i64 %ctx68), !dbg !150
  %s.ptr70 = inttoptr i64 %payload56 to ptr, !dbg !150
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 3, !dbg !150
  %else_branch = load i64, ptr %field71, align 8, !dbg !150
  %match.res72 = alloca i64, align 8, !dbg !150
  store i64 0, ptr %match.res72, align 8, !dbg !150
  %tag73 = and i64 %else_branch, 255, !dbg !150
  %tag.val = call i64 @Option.Some(), !dbg !150
  %match.cmp76 = icmp eq i64 %tag73, %tag.val, !dbg !150
  br i1 %match.cmp76, label %match.arm75, label %match.next77, !dbg !150

match.next55:                                     ; preds = %match.next45
  %match.cmp88 = icmp eq i64 %tag, 18, !dbg !150
  br i1 %match.cmp88, label %match.arm87, label %match.next89, !dbg !150

match.end74:                                      ; preds = %match.arm83, %match.next77, %match.arm75
  %match.val86 = load i64, ptr %match.res72, align 8, !dbg !150
  store i64 %match.val86, ptr %match.res, align 8, !dbg !150
  br label %match.end, !dbg !150

match.arm75:                                      ; preds = %match.arm53
  %payload78 = ashr i64 %else_branch, 8, !dbg !150
  %self79 = load i64, ptr %self, align 8, !dbg !150, !tbaa !11
  %emap80 = load i64, ptr %emap, align 8, !dbg !150, !tbaa !11
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %call82 = call i64 @Checker.walk_async_expr(i64 %self79, i64 %payload78, i64 %emap80, i64 %ctx81), !dbg !150
  store i64 %call82, ptr %match.res72, align 8, !dbg !150
  br label %match.end74, !dbg !150

match.next77:                                     ; preds = %match.arm53
  %tag.val84 = call i64 @Option.None(), !dbg !150
  %match.cmp85 = icmp eq i64 %tag73, %tag.val84, !dbg !150
  br i1 %match.cmp85, label %match.arm83, label %match.end74, !dbg !150

match.arm83:                                      ; preds = %match.next77
  br label %match.end74, !dbg !150

match.arm87:                                      ; preds = %match.next55
  %payload90 = ashr i64 %e1, 8, !dbg !150
  %self91 = load i64, ptr %self, align 8, !dbg !150, !tbaa !11
  %emap92 = load i64, ptr %emap, align 8, !dbg !150, !tbaa !11
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %call94 = call i64 @Checker.walk_async_block(i64 %self91, i64 %payload90, i64 %emap92, i64 %ctx93), !dbg !150
  store i64 %call94, ptr %match.res, align 8, !dbg !150
  br label %match.end, !dbg !150

match.next89:                                     ; preds = %match.next55
  %match.cmp96 = icmp eq i64 %tag, 17, !dbg !150
  br i1 %match.cmp96, label %match.arm95, label %match.next97, !dbg !150

match.arm95:                                      ; preds = %match.next89
  %payload98 = ashr i64 %e1, 8, !dbg !150
  %self99 = load i64, ptr %self, align 8, !dbg !150, !tbaa !11
  %s.ptr100 = inttoptr i64 %payload98 to ptr, !dbg !150
  %field101 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 1, !dbg !150
  %subject = load i64, ptr %field101, align 8, !dbg !150
  %emap102 = load i64, ptr %emap, align 8, !dbg !150, !tbaa !11
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !11
  %call104 = call i64 @Checker.walk_async_expr(i64 %self99, i64 %subject, i64 %emap102, i64 %ctx103), !dbg !150
  %s.ptr105 = inttoptr i64 %payload98 to ptr, !dbg !153
  %field106 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 2, !dbg !153
  %arms = load i64, ptr %field106, align 8, !dbg !153
  %arms107 = alloca i64, align 8, !dbg !153
  store i64 %arms, ptr %arms107, align 8, !dbg !153
    #dbg_declare(ptr %arms107, !126, !DIExpression(), !154)
  %call108 = call i64 @List.len(i64 %arms), !dbg !155
  %an109 = alloca i64, align 8, !dbg !155
  store i64 %call108, ptr %an109, align 8, !dbg !155
    #dbg_declare(ptr %an109, !127, !DIExpression(), !156)
  %ai110 = alloca i64, align 8, !dbg !157
  store i64 0, ptr %ai110, align 8, !dbg !157, !tbaa !11
    #dbg_declare(ptr %ai110, !128, !DIExpression(), !158)
  br label %while.cond111, !dbg !159

match.next97:                                     ; preds = %match.next89
  %match.cmp128 = icmp eq i64 %tag, 8, !dbg !160
  br i1 %match.cmp128, label %match.arm127, label %match.next129, !dbg !160

while.cond111:                                    ; preds = %while.body112, %match.arm95
  %ai114 = load i64, ptr %ai110, align 8, !dbg !159, !tbaa !11
  %lt115 = icmp slt i64 %ai114, %call108, !dbg !159
  %lt.i64116 = zext i1 %lt115 to i64, !dbg !159
  %cond117 = trunc i64 %lt.i64116 to i1, !dbg !159
  br i1 %cond117, label %while.body112, label %while.end113, !dbg !159

while.body112:                                    ; preds = %while.cond111
  %ai118 = load i64, ptr %ai110, align 8, !dbg !161, !tbaa !11
  %idx119 = call i64 @List.__index(i64 %arms, i64 %ai118), !dbg !161
  %arm = alloca i64, align 8, !dbg !161
  store i64 %idx119, ptr %arm, align 8, !dbg !161
    #dbg_declare(ptr %arm, !129, !DIExpression(), !162)
  %call120 = call i64 @MatchArm.__field_get_body(i64 %idx119), !dbg !163
  %arm_body = alloca i64, align 8, !dbg !163
  store i64 %call120, ptr %arm_body, align 8, !dbg !163
    #dbg_declare(ptr %arm_body, !130, !DIExpression(), !164)
  %self121 = load i64, ptr %self, align 8, !dbg !163, !tbaa !11
  %emap122 = load i64, ptr %emap, align 8, !dbg !163, !tbaa !11
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !163, !tbaa !11
  %call124 = call i64 @Checker.walk_async_expr(i64 %self121, i64 %call120, i64 %emap122, i64 %ctx123), !dbg !163
  %ai125 = load i64, ptr %ai110, align 8, !dbg !160, !tbaa !11
  %add126 = add i64 %ai125, 1, !dbg !160
  store i64 %add126, ptr %ai110, align 8, !dbg !160, !tbaa !11
  br label %while.cond111, !dbg !160

while.end113:                                     ; preds = %while.cond111
  br label %match.end, !dbg !160

match.arm127:                                     ; preds = %match.next97
  %payload130 = ashr i64 %e1, 8, !dbg !160
  %self131 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr132 = inttoptr i64 %payload130 to ptr, !dbg !160
  %field133 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 0, !dbg !160
  %x134 = load i64, ptr %field133, align 8, !dbg !160
  %emap135 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call137 = call i64 @Checker.walk_async_expr(i64 %self131, i64 %x134, i64 %emap135, i64 %ctx136), !dbg !160
  store i64 %call137, ptr %match.res, align 8, !dbg !160
  br label %match.end, !dbg !160

match.next129:                                    ; preds = %match.next97
  %match.cmp139 = icmp eq i64 %tag, 9, !dbg !160
  br i1 %match.cmp139, label %match.arm138, label %match.next140, !dbg !160

match.arm138:                                     ; preds = %match.next129
  %payload141 = ashr i64 %e1, 8, !dbg !160
  %self142 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr143 = inttoptr i64 %payload141 to ptr, !dbg !160
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 0, !dbg !160
  %x145 = load i64, ptr %field144, align 8, !dbg !160
  %emap146 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx147 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call148 = call i64 @Checker.walk_async_expr(i64 %self142, i64 %x145, i64 %emap146, i64 %ctx147), !dbg !160
  %self149 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr150 = inttoptr i64 %payload141 to ptr, !dbg !160
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 2, !dbg !160
  %index = load i64, ptr %field151, align 8, !dbg !160
  %emap152 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call154 = call i64 @Checker.walk_async_expr(i64 %self149, i64 %index, i64 %emap152, i64 %ctx153), !dbg !160
  store i64 %call154, ptr %match.res, align 8, !dbg !160
  br label %match.end, !dbg !160

match.next140:                                    ; preds = %match.next129
  %match.cmp156 = icmp eq i64 %tag, 10, !dbg !160
  br i1 %match.cmp156, label %match.arm155, label %match.next157, !dbg !160

match.arm155:                                     ; preds = %match.next140
  %payload158 = ashr i64 %e1, 8, !dbg !160
  %self159 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr160 = inttoptr i64 %payload158 to ptr, !dbg !160
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 0, !dbg !160
  %x162 = load i64, ptr %field161, align 8, !dbg !160
  %emap163 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call165 = call i64 @Checker.walk_async_expr(i64 %self159, i64 %x162, i64 %emap163, i64 %ctx164), !dbg !160
  %s.ptr166 = inttoptr i64 %payload158 to ptr, !dbg !160
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr166, i32 0, i32 2, !dbg !160
  %low = load i64, ptr %field167, align 8, !dbg !160
  %match.res168 = alloca i64, align 8, !dbg !160
  store i64 0, ptr %match.res168, align 8, !dbg !160
  %tag169 = and i64 %low, 255, !dbg !160
  %tag.val172 = call i64 @Option.Some(), !dbg !160
  %match.cmp173 = icmp eq i64 %tag169, %tag.val172, !dbg !160
  br i1 %match.cmp173, label %match.arm171, label %match.next174, !dbg !160

match.next157:                                    ; preds = %match.next140
  %match.cmp203 = icmp eq i64 %tag, 11, !dbg !160
  br i1 %match.cmp203, label %match.arm202, label %match.next204, !dbg !160

match.end170:                                     ; preds = %match.arm180, %match.next174, %match.arm171
  %match.val183 = load i64, ptr %match.res168, align 8, !dbg !160
  %s.ptr184 = inttoptr i64 %payload158 to ptr, !dbg !160
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr184, i32 0, i32 3, !dbg !160
  %high = load i64, ptr %field185, align 8, !dbg !160
  %match.res186 = alloca i64, align 8, !dbg !160
  store i64 0, ptr %match.res186, align 8, !dbg !160
  %tag187 = and i64 %high, 255, !dbg !160
  %tag.val190 = call i64 @Option.Some(), !dbg !160
  %match.cmp191 = icmp eq i64 %tag187, %tag.val190, !dbg !160
  br i1 %match.cmp191, label %match.arm189, label %match.next192, !dbg !160

match.arm171:                                     ; preds = %match.arm155
  %payload175 = ashr i64 %low, 8, !dbg !160
  %self176 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %emap177 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call179 = call i64 @Checker.walk_async_expr(i64 %self176, i64 %payload175, i64 %emap177, i64 %ctx178), !dbg !160
  store i64 %call179, ptr %match.res168, align 8, !dbg !160
  br label %match.end170, !dbg !160

match.next174:                                    ; preds = %match.arm155
  %tag.val181 = call i64 @Option.None(), !dbg !160
  %match.cmp182 = icmp eq i64 %tag169, %tag.val181, !dbg !160
  br i1 %match.cmp182, label %match.arm180, label %match.end170, !dbg !160

match.arm180:                                     ; preds = %match.next174
  br label %match.end170, !dbg !160

match.end188:                                     ; preds = %match.arm198, %match.next192, %match.arm189
  %match.val201 = load i64, ptr %match.res186, align 8, !dbg !160
  store i64 %match.val201, ptr %match.res, align 8, !dbg !160
  br label %match.end, !dbg !160

match.arm189:                                     ; preds = %match.end170
  %payload193 = ashr i64 %high, 8, !dbg !160
  %self194 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %emap195 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call197 = call i64 @Checker.walk_async_expr(i64 %self194, i64 %payload193, i64 %emap195, i64 %ctx196), !dbg !160
  store i64 %call197, ptr %match.res186, align 8, !dbg !160
  br label %match.end188, !dbg !160

match.next192:                                    ; preds = %match.end170
  %tag.val199 = call i64 @Option.None(), !dbg !160
  %match.cmp200 = icmp eq i64 %tag187, %tag.val199, !dbg !160
  br i1 %match.cmp200, label %match.arm198, label %match.end188, !dbg !160

match.arm198:                                     ; preds = %match.next192
  br label %match.end188, !dbg !160

match.arm202:                                     ; preds = %match.next157
  %payload205 = ashr i64 %e1, 8, !dbg !160
  %self206 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr207 = inttoptr i64 %payload205 to ptr, !dbg !160
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 0, !dbg !160
  %x209 = load i64, ptr %field208, align 8, !dbg !160
  %emap210 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx211 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call212 = call i64 @Checker.walk_async_expr(i64 %self206, i64 %x209, i64 %emap210, i64 %ctx211), !dbg !160
  %self213 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr214 = inttoptr i64 %payload205 to ptr, !dbg !160
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr214, i32 0, i32 2, !dbg !160
  %hi = load i64, ptr %field215, align 8, !dbg !160
  %emap216 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx217 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call218 = call i64 @Checker.walk_async_expr(i64 %self213, i64 %hi, i64 %emap216, i64 %ctx217), !dbg !160
  %self219 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr220 = inttoptr i64 %payload205 to ptr, !dbg !160
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr220, i32 0, i32 3, !dbg !160
  %lo = load i64, ptr %field221, align 8, !dbg !160
  %emap222 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx223 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call224 = call i64 @Checker.walk_async_expr(i64 %self219, i64 %lo, i64 %emap222, i64 %ctx223), !dbg !160
  store i64 %call224, ptr %match.res, align 8, !dbg !160
  br label %match.end, !dbg !160

match.next204:                                    ; preds = %match.next157
  %match.cmp226 = icmp eq i64 %tag, 19, !dbg !160
  br i1 %match.cmp226, label %match.arm225, label %match.next227, !dbg !160

match.arm225:                                     ; preds = %match.next204
  %payload228 = ashr i64 %e1, 8, !dbg !160
  %self229 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr230 = inttoptr i64 %payload228 to ptr, !dbg !160
  %field231 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr230, i32 0, i32 0, !dbg !160
  %start = load i64, ptr %field231, align 8, !dbg !160
  %emap232 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx233 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call234 = call i64 @Checker.walk_async_expr(i64 %self229, i64 %start, i64 %emap232, i64 %ctx233), !dbg !160
  %self235 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr236 = inttoptr i64 %payload228 to ptr, !dbg !160
  %field237 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr236, i32 0, i32 3, !dbg !160
  %end = load i64, ptr %field237, align 8, !dbg !160
  %emap238 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx239 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call240 = call i64 @Checker.walk_async_expr(i64 %self235, i64 %end, i64 %emap238, i64 %ctx239), !dbg !160
  store i64 %call240, ptr %match.res, align 8, !dbg !160
  br label %match.end, !dbg !160

match.next227:                                    ; preds = %match.next204
  %match.cmp242 = icmp eq i64 %tag, 12, !dbg !160
  br i1 %match.cmp242, label %match.arm241, label %match.next243, !dbg !160

match.arm241:                                     ; preds = %match.next227
  %payload244 = ashr i64 %e1, 8, !dbg !160
  %self245 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr246 = inttoptr i64 %payload244 to ptr, !dbg !160
  %field247 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr246, i32 0, i32 0, !dbg !160
  %x248 = load i64, ptr %field247, align 8, !dbg !160
  %emap249 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx250 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call251 = call i64 @Checker.walk_async_expr(i64 %self245, i64 %x248, i64 %emap249, i64 %ctx250), !dbg !160
  store i64 %call251, ptr %match.res, align 8, !dbg !160
  br label %match.end, !dbg !160

match.next243:                                    ; preds = %match.next227
  %match.cmp253 = icmp eq i64 %tag, 13, !dbg !160
  br i1 %match.cmp253, label %match.arm252, label %match.next254, !dbg !160

match.arm252:                                     ; preds = %match.next243
  %payload255 = ashr i64 %e1, 8, !dbg !160
  %self256 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr257 = inttoptr i64 %payload255 to ptr, !dbg !160
  %field258 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr257, i32 0, i32 0, !dbg !160
  %x259 = load i64, ptr %field258, align 8, !dbg !160
  %emap260 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call262 = call i64 @Checker.walk_async_expr(i64 %self256, i64 %x259, i64 %emap260, i64 %ctx261), !dbg !160
  %self263 = load i64, ptr %self, align 8, !dbg !160, !tbaa !11
  %s.ptr264 = inttoptr i64 %payload255 to ptr, !dbg !160
  %field265 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr264, i32 0, i32 3, !dbg !160
  %default = load i64, ptr %field265, align 8, !dbg !160
  %emap266 = load i64, ptr %emap, align 8, !dbg !160, !tbaa !11
  %ctx267 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !11
  %call268 = call i64 @Checker.walk_async_expr(i64 %self263, i64 %default, i64 %emap266, i64 %ctx267), !dbg !160
  store i64 %call268, ptr %match.res, align 8, !dbg !160
  br label %match.end, !dbg !160

match.next254:                                    ; preds = %match.next243
  %match.cmp270 = icmp eq i64 %tag, 14, !dbg !160
  br i1 %match.cmp270, label %match.arm269, label %match.next271, !dbg !160

match.arm269:                                     ; preds = %match.next254
  %payload272 = ashr i64 %e1, 8, !dbg !160
  %s.ptr273 = inttoptr i64 %payload272 to ptr, !dbg !165
  %field274 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr273, i32 0, i32 3, !dbg !165
  %fields = load i64, ptr %field274, align 8, !dbg !165
  %fields275 = alloca i64, align 8, !dbg !165
  store i64 %fields, ptr %fields275, align 8, !dbg !165
    #dbg_declare(ptr %fields275, !131, !DIExpression(), !166)
  %call276 = call i64 @List.len(i64 %fields), !dbg !167
  %fn_count = alloca i64, align 8, !dbg !167
  store i64 %call276, ptr %fn_count, align 8, !dbg !167
    #dbg_declare(ptr %fn_count, !132, !DIExpression(), !168)
  %fi = alloca i64, align 8, !dbg !169
  store i64 0, ptr %fi, align 8, !dbg !169, !tbaa !11
    #dbg_declare(ptr %fi, !133, !DIExpression(), !170)
  br label %while.cond277, !dbg !171

match.next271:                                    ; preds = %match.next254
  %match.cmp312 = icmp eq i64 %tag, 15, !dbg !172
  br i1 %match.cmp312, label %match.arm311, label %match.next313, !dbg !172

while.cond277:                                    ; preds = %while.body278, %match.arm269
  %fi280 = load i64, ptr %fi, align 8, !dbg !171, !tbaa !11
  %lt281 = icmp slt i64 %fi280, %call276, !dbg !171
  %lt.i64282 = zext i1 %lt281 to i64, !dbg !171
  %cond283 = trunc i64 %lt.i64282 to i1, !dbg !171
  br i1 %cond283, label %while.body278, label %while.end279, !dbg !171

while.body278:                                    ; preds = %while.cond277
  %fi284 = load i64, ptr %fi, align 8, !dbg !173, !tbaa !11
  %idx285 = call i64 @List.__index(i64 %fields, i64 %fi284), !dbg !173
  %f = alloca i64, align 8, !dbg !173
  store i64 %idx285, ptr %f, align 8, !dbg !173
    #dbg_declare(ptr %f, !134, !DIExpression(), !174)
  %call286 = call i64 @FieldInit.__field_get_value(i64 %idx285), !dbg !175
  %fval = alloca i64, align 8, !dbg !175
  store i64 %call286, ptr %fval, align 8, !dbg !175
    #dbg_declare(ptr %fval, !135, !DIExpression(), !176)
  %self287 = load i64, ptr %self, align 8, !dbg !175, !tbaa !11
  %emap288 = load i64, ptr %emap, align 8, !dbg !175, !tbaa !11
  %ctx289 = load i64, ptr %ctx, align 8, !dbg !175, !tbaa !11
  %call290 = call i64 @Checker.walk_async_expr(i64 %self287, i64 %call286, i64 %emap288, i64 %ctx289), !dbg !175
  %fi291 = load i64, ptr %fi, align 8, !dbg !172, !tbaa !11
  %add292 = add i64 %fi291, 1, !dbg !172
  store i64 %add292, ptr %fi, align 8, !dbg !172, !tbaa !11
  br label %while.cond277, !dbg !172

while.end279:                                     ; preds = %while.cond277
  %s.ptr293 = inttoptr i64 %payload272 to ptr, !dbg !172
  %field294 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr293, i32 0, i32 4, !dbg !172
  %spread = load i64, ptr %field294, align 8, !dbg !172
  %match.res295 = alloca i64, align 8, !dbg !172
  store i64 0, ptr %match.res295, align 8, !dbg !172
  %tag296 = and i64 %spread, 255, !dbg !172
  %tag.val299 = call i64 @Option.Some(), !dbg !172
  %match.cmp300 = icmp eq i64 %tag296, %tag.val299, !dbg !172
  br i1 %match.cmp300, label %match.arm298, label %match.next301, !dbg !172

match.end297:                                     ; preds = %match.arm307, %match.next301, %match.arm298
  %match.val310 = load i64, ptr %match.res295, align 8, !dbg !172
  store i64 %match.val310, ptr %match.res, align 8, !dbg !172
  br label %match.end, !dbg !172

match.arm298:                                     ; preds = %while.end279
  %payload302 = ashr i64 %spread, 8, !dbg !172
  %self303 = load i64, ptr %self, align 8, !dbg !172, !tbaa !11
  %emap304 = load i64, ptr %emap, align 8, !dbg !172, !tbaa !11
  %ctx305 = load i64, ptr %ctx, align 8, !dbg !172, !tbaa !11
  %call306 = call i64 @Checker.walk_async_expr(i64 %self303, i64 %payload302, i64 %emap304, i64 %ctx305), !dbg !172
  store i64 %call306, ptr %match.res295, align 8, !dbg !172
  br label %match.end297, !dbg !172

match.next301:                                    ; preds = %while.end279
  %tag.val308 = call i64 @Option.None(), !dbg !172
  %match.cmp309 = icmp eq i64 %tag296, %tag.val308, !dbg !172
  br i1 %match.cmp309, label %match.arm307, label %match.end297, !dbg !172

match.arm307:                                     ; preds = %match.next301
  br label %match.end297, !dbg !172

match.arm311:                                     ; preds = %match.next271
  %payload314 = ashr i64 %e1, 8, !dbg !172
  %s.ptr315 = inttoptr i64 %payload314 to ptr, !dbg !177
  %field316 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr315, i32 0, i32 1, !dbg !177
  %elems = load i64, ptr %field316, align 8, !dbg !177
  %elems317 = alloca i64, align 8, !dbg !177
  store i64 %elems, ptr %elems317, align 8, !dbg !177
    #dbg_declare(ptr %elems317, !136, !DIExpression(), !178)
  %call318 = call i64 @List.len(i64 %elems), !dbg !179
  %en = alloca i64, align 8, !dbg !179
  store i64 %call318, ptr %en, align 8, !dbg !179
    #dbg_declare(ptr %en, !137, !DIExpression(), !180)
  %ei = alloca i64, align 8, !dbg !181
  store i64 0, ptr %ei, align 8, !dbg !181, !tbaa !11
    #dbg_declare(ptr %ei, !138, !DIExpression(), !182)
  br label %while.cond319, !dbg !183

match.next313:                                    ; preds = %match.next271
  %match.cmp335 = icmp eq i64 %tag, 20, !dbg !184
  br i1 %match.cmp335, label %match.arm334, label %match.next336, !dbg !184

while.cond319:                                    ; preds = %while.body320, %match.arm311
  %ei322 = load i64, ptr %ei, align 8, !dbg !183, !tbaa !11
  %lt323 = icmp slt i64 %ei322, %call318, !dbg !183
  %lt.i64324 = zext i1 %lt323 to i64, !dbg !183
  %cond325 = trunc i64 %lt.i64324 to i1, !dbg !183
  br i1 %cond325, label %while.body320, label %while.end321, !dbg !183

while.body320:                                    ; preds = %while.cond319
  %ei326 = load i64, ptr %ei, align 8, !dbg !185, !tbaa !11
  %idx327 = call i64 @List.__index(i64 %elems, i64 %ei326), !dbg !185
  %elem = alloca i64, align 8, !dbg !185
  store i64 %idx327, ptr %elem, align 8, !dbg !185
    #dbg_declare(ptr %elem, !139, !DIExpression(), !186)
  %self328 = load i64, ptr %self, align 8, !dbg !185, !tbaa !11
  %emap329 = load i64, ptr %emap, align 8, !dbg !185, !tbaa !11
  %ctx330 = load i64, ptr %ctx, align 8, !dbg !185, !tbaa !11
  %call331 = call i64 @Checker.walk_async_expr(i64 %self328, i64 %idx327, i64 %emap329, i64 %ctx330), !dbg !185
  %ei332 = load i64, ptr %ei, align 8, !dbg !184, !tbaa !11
  %add333 = add i64 %ei332, 1, !dbg !184
  store i64 %add333, ptr %ei, align 8, !dbg !184, !tbaa !11
  br label %while.cond319, !dbg !184

while.end321:                                     ; preds = %while.cond319
  br label %match.end, !dbg !184

match.arm334:                                     ; preds = %match.next313
  %payload337 = ashr i64 %e1, 8, !dbg !184
  %self338 = load i64, ptr %self, align 8, !dbg !184, !tbaa !11
  %s.ptr339 = inttoptr i64 %payload337 to ptr, !dbg !184
  %field340 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr339, i32 0, i32 3, !dbg !184
  %body = load i64, ptr %field340, align 8, !dbg !184
  %emap341 = load i64, ptr %emap, align 8, !dbg !184, !tbaa !11
  %ctx342 = load i64, ptr %ctx, align 8, !dbg !184, !tbaa !11
  %call343 = call i64 @Checker.walk_async_expr(i64 %self338, i64 %body, i64 %emap341, i64 %ctx342), !dbg !184
  store i64 %call343, ptr %match.res, align 8, !dbg !184
  br label %match.end, !dbg !184

match.next336:                                    ; preds = %match.next313
  %match.cmp345 = icmp eq i64 %tag, 21, !dbg !184
  br i1 %match.cmp345, label %match.arm344, label %match.next346, !dbg !184

match.arm344:                                     ; preds = %match.next336
  %payload347 = ashr i64 %e1, 8, !dbg !184
  %self348 = load i64, ptr %self, align 8, !dbg !184, !tbaa !11
  %s.ptr349 = inttoptr i64 %payload347 to ptr, !dbg !184
  %field350 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr349, i32 0, i32 1, !dbg !184
  %x351 = load i64, ptr %field350, align 8, !dbg !184
  %emap352 = load i64, ptr %emap, align 8, !dbg !184, !tbaa !11
  %ctx353 = load i64, ptr %ctx, align 8, !dbg !184, !tbaa !11
  %call354 = call i64 @Checker.walk_async_expr(i64 %self348, i64 %x351, i64 %emap352, i64 %ctx353), !dbg !184
  store i64 %call354, ptr %match.res, align 8, !dbg !184
  br label %match.end, !dbg !184

match.next346:                                    ; preds = %match.next336
  %match.cmp356 = icmp eq i64 %tag, 22, !dbg !184
  br i1 %match.cmp356, label %match.arm355, label %match.next357, !dbg !184

match.arm355:                                     ; preds = %match.next346
  %payload358 = ashr i64 %e1, 8, !dbg !184
  %call359 = call i64 @UnsafeExpr.__field_get_body(i64 %payload358), !dbg !187
  %ux_body = alloca i64, align 8, !dbg !187
  store i64 %call359, ptr %ux_body, align 8, !dbg !187
    #dbg_declare(ptr %ux_body, !140, !DIExpression(), !188)
  %self360 = load i64, ptr %self, align 8, !dbg !187, !tbaa !11
  %emap361 = load i64, ptr %emap, align 8, !dbg !187, !tbaa !11
  %ctx362 = load i64, ptr %ctx, align 8, !dbg !187, !tbaa !11
  %call363 = call i64 @Checker.walk_async_block(i64 %self360, i64 %call359, i64 %emap361, i64 %ctx362), !dbg !187
  store i64 %call363, ptr %match.res, align 8, !dbg !187
  br label %match.end, !dbg !187

match.next357:                                    ; preds = %match.next346
  %match.cmp365 = icmp eq i64 %tag, 23, !dbg !187
  br i1 %match.cmp365, label %match.arm364, label %match.next366, !dbg !187

match.arm364:                                     ; preds = %match.next357
  %payload367 = ashr i64 %e1, 8, !dbg !187
  %call368 = call i64 @AwaitExpr.__field_get_inner(i64 %payload367), !dbg !142
  %inner = alloca i64, align 8, !dbg !142
  store i64 %call368, ptr %inner, align 8, !dbg !142
    #dbg_declare(ptr %inner, !141, !DIExpression(), !189)
  %self369 = load i64, ptr %self, align 8, !dbg !142, !tbaa !11
  %emap370 = load i64, ptr %emap, align 8, !dbg !142, !tbaa !11
  %ctx371 = load i64, ptr %ctx, align 8, !dbg !142, !tbaa !11
  %call372 = call i64 @Checker.async_diag_for_await(i64 %self369, i64 %payload367, i64 %emap370, i64 %ctx371), !dbg !142
  %self373 = load i64, ptr %self, align 8, !dbg !142, !tbaa !11
  %emap374 = load i64, ptr %emap, align 8, !dbg !142, !tbaa !11
  %ctx375 = load i64, ptr %ctx, align 8, !dbg !142, !tbaa !11
  %call376 = call i64 @Checker.walk_async_expr(i64 %self373, i64 %call368, i64 %emap374, i64 %ctx375), !dbg !142
  store i64 %call376, ptr %match.res, align 8, !dbg !142
  br label %match.end, !dbg !142

match.next366:                                    ; preds = %match.next357
  br label %match.arm377, !dbg !142

match.arm377:                                     ; preds = %match.next366
  br label %match.end, !dbg !142
}

declare i64 @ForIter.__field_get_expr(i64)

declare i64 @ForRange.__field_get_start(i64)

declare i64 @ForRange.__field_get_end(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @UnsafeExpr.__field_get_body(i64)

declare i64 @AwaitExpr.__field_get_inner(i64)

define i64 @Checker.async_diag_for_await(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !190 {
entry:
  %self = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %self, align 8, !dbg !142
  %aw = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %aw, align 8, !dbg !142
  %emap = alloca i64, align 8, !dbg !142
  store i64 %2, ptr %emap, align 8, !dbg !142
  %ctx = alloca i64, align 8, !dbg !142
  store i64 %3, ptr %ctx, align 8, !dbg !142
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !202, !tbaa !11
  %call = call i64 @async_ctx_is_async(i64 %ctx1), !dbg !202
  %in_async = alloca i64, align 8, !dbg !202
  store i64 %call, ptr %in_async, align 8, !dbg !202
    #dbg_declare(ptr %in_async, !192, !DIExpression(), !203)
  %aw2 = load i64, ptr %aw, align 8, !dbg !204, !tbaa !11
  %call3 = call i64 @AwaitExpr.__field_get_inner(i64 %aw2), !dbg !204
  %inner = alloca i64, align 8, !dbg !204
  store i64 %call3, ptr %inner, align 8, !dbg !204
    #dbg_declare(ptr %inner, !193, !DIExpression(), !205)
  %aw4 = load i64, ptr %aw, align 8, !dbg !206, !tbaa !11
  %call5 = call i64 @AwaitExpr.__field_get_pos(i64 %aw4), !dbg !206
  %aw_pos = alloca i64, align 8, !dbg !206
  store i64 %call5, ptr %aw_pos, align 8, !dbg !206
    #dbg_declare(ptr %aw_pos, !194, !DIExpression(), !207)
  %not.cmp = icmp eq i64 %call, 0, !dbg !206
  %not = zext i1 %not.cmp to i64, !dbg !206
  %cond = trunc i64 %not to i1, !dbg !206
  br i1 %cond, label %then, label %else, !dbg !206

then:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !206, !tbaa !11
  %call7 = call i64 @Checker.warning(i64 %self6, i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !206
  br label %merge, !dbg !206

else:                                             ; preds = %entry
  br label %merge, !dbg !206

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !206
  %match.res = alloca i64, align 8, !dbg !206
  store i64 0, ptr %match.res, align 8, !dbg !206
  %tag = and i64 %call3, 255, !dbg !206
  %match.cmp = icmp eq i64 %tag, 7, !dbg !206
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !206

match.end:                                        ; preds = %match.arm97, %match.end10
  %match.val98 = load i64, ptr %match.res, align 8, !dbg !208
  ret i64 %match.val98, !dbg !208

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %call3, 8, !dbg !206
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !206
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !206
  %func = load i64, ptr %field, align 8, !dbg !206
  %match.res8 = alloca i64, align 8, !dbg !206
  store i64 0, ptr %match.res8, align 8, !dbg !206
  %tag9 = and i64 %func, 255, !dbg !206
  %match.cmp12 = icmp eq i64 %tag9, 0, !dbg !206
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !206

match.next:                                       ; preds = %merge
  br label %match.arm97, !dbg !208

match.end10:                                      ; preds = %match.arm95, %merge77
  %match.val96 = load i64, ptr %match.res8, align 8, !dbg !208
  store i64 %match.val96, ptr %match.res, align 8, !dbg !208
  br label %match.end, !dbg !208

match.arm11:                                      ; preds = %match.arm
  %payload14 = ashr i64 %func, 8, !dbg !206
  %resolved = alloca i64, align 8, !dbg !209
  store i64 0, ptr %resolved, align 8, !dbg !209, !tbaa !11
    #dbg_declare(ptr %resolved, !195, !DIExpression(), !210)
  %callee_async = alloca i64, align 8, !dbg !211
  store i64 0, ptr %callee_async, align 8, !dbg !211, !tbaa !11
    #dbg_declare(ptr %callee_async, !196, !DIExpression(), !212)
  %self15 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %s.ptr16 = inttoptr i64 %self15 to ptr, !dbg !213
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !213
  %funcs = load i64, ptr %field17, align 8, !dbg !213
  %s.ptr18 = inttoptr i64 %payload14 to ptr, !dbg !213
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !213
  %name = load i64, ptr %field19, align 8, !dbg !213
  %call20 = call i64 @Map.get(i64 %funcs, i64 %name), !dbg !213
  %gfound = alloca i64, align 8, !dbg !213
  store i64 %call20, ptr %gfound, align 8, !dbg !213
    #dbg_declare(ptr %gfound, !197, !DIExpression(), !214)
  %match.res21 = alloca i64, align 8, !dbg !213
  store i64 0, ptr %match.res21, align 8, !dbg !213
  %tag22 = and i64 %call20, 255, !dbg !213
  %tag.val = call i64 @Option.Some(), !dbg !213
  %match.cmp25 = icmp eq i64 %tag22, %tag.val, !dbg !213
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !213

match.next13:                                     ; preds = %match.arm
  br label %match.arm95, !dbg !208

match.end23:                                      ; preds = %match.arm40, %match.next26, %while.end
  %match.val = load i64, ptr %match.res21, align 8, !dbg !215
  %resolved43 = load i64, ptr %resolved, align 8, !dbg !215, !tbaa !11
  %not.cmp44 = icmp eq i64 %resolved43, 0, !dbg !215
  %not45 = zext i1 %not.cmp44 to i64, !dbg !215
  %cond46 = trunc i64 %not45 to i1, !dbg !215
  br i1 %cond46, label %then47, label %else48, !dbg !215

match.arm24:                                      ; preds = %match.arm11
  %payload27 = ashr i64 %call20, 8, !dbg !213
  store i64 1, ptr %resolved, align 8, !dbg !216, !tbaa !11
  %call28 = call i64 @FuncTypeInfo.__field_get_effects(i64 %payload27), !dbg !217
  %effs = alloca i64, align 8, !dbg !217
  store i64 %call28, ptr %effs, align 8, !dbg !217
    #dbg_declare(ptr %effs, !198, !DIExpression(), !218)
  %call29 = call i64 @List.len(i64 %call28), !dbg !219
  %en = alloca i64, align 8, !dbg !219
  store i64 %call29, ptr %en, align 8, !dbg !219
    #dbg_declare(ptr %en, !199, !DIExpression(), !220)
  %ei = alloca i64, align 8, !dbg !221
  store i64 0, ptr %ei, align 8, !dbg !221, !tbaa !11
    #dbg_declare(ptr %ei, !200, !DIExpression(), !222)
  br label %while.cond, !dbg !223

match.next26:                                     ; preds = %match.arm11
  %tag.val41 = call i64 @Option.None(), !dbg !215
  %match.cmp42 = icmp eq i64 %tag22, %tag.val41, !dbg !215
  br i1 %match.cmp42, label %match.arm40, label %match.end23, !dbg !215

while.cond:                                       ; preds = %merge37, %match.arm24
  %ei30 = load i64, ptr %ei, align 8, !dbg !223, !tbaa !11
  %lt = icmp slt i64 %ei30, %call29, !dbg !223
  %lt.i64 = zext i1 %lt to i64, !dbg !223
  %cond31 = trunc i64 %lt.i64 to i1, !dbg !223
  br i1 %cond31, label %while.body, label %while.end, !dbg !223

while.body:                                       ; preds = %while.cond
  %ei32 = load i64, ptr %ei, align 8, !dbg !223, !tbaa !11
  %idx = call i64 @List.__index(i64 %call28, i64 %ei32), !dbg !223
  %call33 = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !223
  %cond34 = trunc i64 %call33 to i1, !dbg !223
  br i1 %cond34, label %then35, label %else36, !dbg !223

while.end:                                        ; preds = %while.cond
  br label %match.end23, !dbg !215

then35:                                           ; preds = %while.body
  store i64 1, ptr %callee_async, align 8, !dbg !224, !tbaa !11
  br label %merge37, !dbg !224

else36:                                           ; preds = %while.body
  br label %merge37, !dbg !224

merge37:                                          ; preds = %else36, %then35
  %ifval38 = phi i64 [ 1, %then35 ], [ 0, %else36 ], !dbg !224
  %ei39 = load i64, ptr %ei, align 8, !dbg !215, !tbaa !11
  %add = add i64 %ei39, 1, !dbg !215
  store i64 %add, ptr %ei, align 8, !dbg !215, !tbaa !11
  br label %while.cond, !dbg !215

match.arm40:                                      ; preds = %match.next26
  br label %match.end23, !dbg !215

then47:                                           ; preds = %match.end23
  %emap50 = load i64, ptr %emap, align 8, !dbg !225, !tbaa !11
  %s.ptr51 = inttoptr i64 %payload14 to ptr, !dbg !225
  %field52 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !225
  %name53 = load i64, ptr %field52, align 8, !dbg !225
  %mget = call i64 @__typed_map_get_8(i64 %emap50, i64 %name53), !dbg !225
  %lfound = alloca i64, align 8, !dbg !225
  store i64 %mget, ptr %lfound, align 8, !dbg !225
    #dbg_declare(ptr %lfound, !201, !DIExpression(), !226)
  %match.res54 = alloca i64, align 8, !dbg !225
  store i64 0, ptr %match.res54, align 8, !dbg !225
  %tag55 = and i64 %mget, 255, !dbg !225
  %tag.val58 = call i64 @Option.Some(), !dbg !225
  %match.cmp59 = icmp eq i64 %tag55, %tag.val58, !dbg !225
  br i1 %match.cmp59, label %match.arm57, label %match.next60, !dbg !225

else48:                                           ; preds = %match.end23
  br label %merge49, !dbg !208

merge49:                                          ; preds = %else48, %match.end56
  %ifval72 = phi i64 [ %match.val71, %match.end56 ], [ 0, %else48 ], !dbg !208
  %resolved73 = load i64, ptr %resolved, align 8, !dbg !208, !tbaa !11
  %cond74 = trunc i64 %resolved73 to i1, !dbg !208
  br i1 %cond74, label %then75, label %else76, !dbg !208

match.end56:                                      ; preds = %match.arm68, %match.next60, %merge66
  %match.val71 = load i64, ptr %match.res54, align 8, !dbg !208
  br label %merge49, !dbg !208

match.arm57:                                      ; preds = %then47
  %payload61 = ashr i64 %mget, 8, !dbg !225
  store i64 1, ptr %resolved, align 8, !dbg !227, !tbaa !11
  %call62 = call i64 @EffectSet.__field_get_has_async(i64 %payload61), !dbg !227
  %cond63 = trunc i64 %call62 to i1, !dbg !227
  br i1 %cond63, label %then64, label %else65, !dbg !227

match.next60:                                     ; preds = %then47
  %tag.val69 = call i64 @Option.None(), !dbg !208
  %match.cmp70 = icmp eq i64 %tag55, %tag.val69, !dbg !208
  br i1 %match.cmp70, label %match.arm68, label %match.end56, !dbg !208

then64:                                           ; preds = %match.arm57
  store i64 1, ptr %callee_async, align 8, !dbg !208, !tbaa !11
  br label %merge66, !dbg !208

else65:                                           ; preds = %match.arm57
  br label %merge66, !dbg !208

merge66:                                          ; preds = %else65, %then64
  %ifval67 = phi i64 [ 1, %then64 ], [ 0, %else65 ], !dbg !208
  store i64 %ifval67, ptr %match.res54, align 8, !dbg !208
  br label %match.end56, !dbg !208

match.arm68:                                      ; preds = %match.next60
  br label %match.end56, !dbg !208

then75:                                           ; preds = %merge49
  %callee_async78 = load i64, ptr %callee_async, align 8, !dbg !208, !tbaa !11
  %not.cmp79 = icmp eq i64 %callee_async78, 0, !dbg !208
  %not80 = zext i1 %not.cmp79 to i64, !dbg !208
  %cond81 = trunc i64 %not80 to i1, !dbg !208
  br i1 %cond81, label %then82, label %else83, !dbg !208

else76:                                           ; preds = %merge49
  br label %merge77, !dbg !208

merge77:                                          ; preds = %else76, %merge84
  %ifval94 = phi i64 [ %ifval93, %merge84 ], [ 0, %else76 ], !dbg !208
  store i64 %ifval94, ptr %match.res8, align 8, !dbg !208
  br label %match.end10, !dbg !208

then82:                                           ; preds = %then75
  %self85 = load i64, ptr %self, align 8, !dbg !208, !tbaa !11
  %s.ptr86 = inttoptr i64 %payload to ptr, !dbg !208
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 1, !dbg !208
  %lp_pos = load i64, ptr %field87, align 8, !dbg !208
  %s.ptr88 = inttoptr i64 %payload14 to ptr, !dbg !208
  %field89 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr88, i32 0, i32 0, !dbg !208
  %name90 = load i64, ptr %field89, align 8, !dbg !208
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %name90), !dbg !208
  %concat91 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !208
  %call92 = call i64 @Checker.warning(i64 %self85, i64 %lp_pos, i64 %concat91), !dbg !208
  br label %merge84, !dbg !208

else83:                                           ; preds = %then75
  br label %merge84, !dbg !208

merge84:                                          ; preds = %else83, %then82
  %ifval93 = phi i64 [ %call92, %then82 ], [ 0, %else83 ], !dbg !208
  br label %merge77, !dbg !208

match.arm95:                                      ; preds = %match.next13
  br label %match.end10, !dbg !208

match.arm97:                                      ; preds = %match.next
  br label %match.end, !dbg !208
}

declare i64 @AwaitExpr.__field_get_pos(i64)

declare i64 @Checker.warning(i64, i64, i64)

declare i64 @Map.get(i64, i64)

declare i64 @FuncTypeInfo.__field_get_effects(i64)

declare i64 @__typed_map_get_8(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/async_calls.vl", directory: ".")
!2 = distinct !DISubprogram(name: "make_empty_effect_set", linkageName: "make_empty_effect_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 49, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "build_effect_set", linkageName: "build_effect_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8}
!8 = !DILocalVariable(name: "set", scope: !6, file: !1, line: 65, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocation(line: 65, column: 5, scope: !6)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 65, scope: !6)
!16 = !DILocation(line: 71, column: 57, scope: !6)
!17 = !DILocation(line: 75, column: 5, scope: !6)
!18 = !DILocation(line: 68, column: 45, scope: !6)
!19 = !DILocation(line: 69, column: 51, scope: !6)
!20 = !DILocation(line: 70, column: 51, scope: !6)
!21 = distinct !DISubprogram(name: "async_ctx_is_async", linkageName: "async_ctx_is_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23}
!23 = !DILocalVariable(name: "is_async", scope: !21, file: !1, line: 82, type: !9)
!24 = !DILocation(line: 82, column: 5, scope: !21)
!25 = !DILocation(line: 82, scope: !21)
!26 = !DILocation(line: 85, column: 50, scope: !21)
!27 = !DILocation(line: 89, column: 5, scope: !21)
!28 = !DILocation(line: 84, column: 50, scope: !21)
!29 = distinct !DISubprogram(name: "Checker.check_async_calls", linkageName: "Checker.check_async_calls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45}
!31 = !DILocalVariable(name: "emap", scope: !29, file: !1, line: 105, type: !9)
!32 = !DILocalVariable(name: "decls", scope: !29, file: !1, line: 106, type: !9)
!33 = !DILocalVariable(name: "dcount", scope: !29, file: !1, line: 107, type: !9)
!34 = !DILocalVariable(name: "di", scope: !29, file: !1, line: 112, type: !9)
!35 = !DILocalVariable(name: "d", scope: !29, file: !1, line: 114, type: !9)
!36 = !DILocalVariable(name: "di2", scope: !29, file: !1, line: 125, type: !9)
!37 = !DILocalVariable(name: "d2", scope: !29, file: !1, line: 127, type: !9)
!38 = !DILocalVariable(name: "ms", scope: !29, file: !1, line: 133, type: !9)
!39 = !DILocalVariable(name: "mc", scope: !29, file: !1, line: 134, type: !9)
!40 = !DILocalVariable(name: "mi", scope: !29, file: !1, line: 135, type: !9)
!41 = !DILocalVariable(name: "m", scope: !29, file: !1, line: 137, type: !9)
!42 = !DILocalVariable(name: "ms", scope: !29, file: !1, line: 143, type: !9)
!43 = !DILocalVariable(name: "mc", scope: !29, file: !1, line: 144, type: !9)
!44 = !DILocalVariable(name: "mi", scope: !29, file: !1, line: 145, type: !9)
!45 = !DILocalVariable(name: "m", scope: !29, file: !1, line: 147, type: !9)
!46 = !DILocation(line: 105, column: 9, scope: !29)
!47 = !DILocation(line: 105, scope: !29)
!48 = !DILocation(line: 106, column: 9, scope: !29)
!49 = !DILocation(line: 106, scope: !29)
!50 = !DILocation(line: 107, column: 9, scope: !29)
!51 = !DILocation(line: 107, scope: !29)
!52 = !DILocation(line: 112, column: 9, scope: !29)
!53 = !DILocation(line: 112, scope: !29)
!54 = !DILocation(line: 113, column: 9, scope: !29)
!55 = !DILocation(line: 114, column: 13, scope: !29)
!56 = !DILocation(line: 114, scope: !29)
!57 = !DILocation(line: 125, column: 9, scope: !29)
!58 = !DILocation(line: 125, scope: !29)
!59 = !DILocation(line: 126, column: 9, scope: !29)
!60 = !DILocation(line: 121, column: 16, scope: !29)
!61 = !DILocation(line: 127, column: 13, scope: !29)
!62 = !DILocation(line: 127, scope: !29)
!63 = !DILocation(line: 154, column: 17, scope: !29)
!64 = !DILocation(line: 149, column: 28, scope: !29)
!65 = !DILocation(line: 133, column: 21, scope: !29)
!66 = !DILocation(line: 133, scope: !29)
!67 = !DILocation(line: 134, column: 21, scope: !29)
!68 = !DILocation(line: 134, scope: !29)
!69 = !DILocation(line: 135, column: 21, scope: !29)
!70 = !DILocation(line: 135, scope: !29)
!71 = !DILocation(line: 136, column: 21, scope: !29)
!72 = !DILocation(line: 139, column: 28, scope: !29)
!73 = !DILocation(line: 137, column: 25, scope: !29)
!74 = !DILocation(line: 137, scope: !29)
!75 = !DILocation(line: 143, column: 21, scope: !29)
!76 = !DILocation(line: 143, scope: !29)
!77 = !DILocation(line: 144, column: 21, scope: !29)
!78 = !DILocation(line: 144, scope: !29)
!79 = !DILocation(line: 145, column: 21, scope: !29)
!80 = !DILocation(line: 145, scope: !29)
!81 = !DILocation(line: 146, column: 21, scope: !29)
!82 = !DILocation(line: 147, column: 25, scope: !29)
!83 = !DILocation(line: 147, scope: !29)
!84 = distinct !DISubprogram(name: "Checker.walk_fn_for_async", linkageName: "Checker.walk_fn_for_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87}
!86 = !DILocalVariable(name: "caller", scope: !84, file: !1, line: 159, type: !9)
!87 = !DILocalVariable(name: "ctx", scope: !84, file: !1, line: 160, type: !9)
!88 = !DILocation(line: 159, column: 9, scope: !84)
!89 = !DILocation(line: 159, scope: !84)
!90 = !DILocation(line: 160, column: 9, scope: !84)
!91 = !DILocation(line: 160, scope: !84)
!92 = !DILocation(line: 163, column: 58, scope: !84)
!93 = distinct !DISubprogram(name: "Checker.walk_async_block", linkageName: "Checker.walk_async_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97, !98}
!95 = !DILocalVariable(name: "stmts", scope: !93, file: !1, line: 168, type: !9)
!96 = !DILocalVariable(name: "n", scope: !93, file: !1, line: 169, type: !9)
!97 = !DILocalVariable(name: "i", scope: !93, file: !1, line: 170, type: !9)
!98 = !DILocalVariable(name: "s", scope: !93, file: !1, line: 172, type: !9)
!99 = !DILocation(line: 168, column: 9, scope: !93)
!100 = !DILocation(line: 168, scope: !93)
!101 = !DILocation(line: 169, column: 9, scope: !93)
!102 = !DILocation(line: 169, scope: !93)
!103 = !DILocation(line: 170, column: 9, scope: !93)
!104 = !DILocation(line: 170, scope: !93)
!105 = !DILocation(line: 171, column: 9, scope: !93)
!106 = !DILocation(line: 172, column: 13, scope: !93)
!107 = !DILocation(line: 172, scope: !93)
!108 = !DILocation(line: 174, column: 15, scope: !93)
!109 = distinct !DISubprogram(name: "Checker.walk_async_stmt", linkageName: "Checker.walk_async_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113}
!111 = !DILocalVariable(name: "it_expr", scope: !109, file: !1, line: 202, type: !9)
!112 = !DILocalVariable(name: "rg_start", scope: !109, file: !1, line: 209, type: !9)
!113 = !DILocalVariable(name: "rg_end", scope: !109, file: !1, line: 210, type: !9)
!114 = !DILocation(line: 210, column: 25, scope: !109)
!115 = !DILocation(line: 202, column: 25, scope: !109)
!116 = !DILocation(line: 202, scope: !109)
!117 = !DILocation(line: 209, column: 25, scope: !109)
!118 = !DILocation(line: 209, scope: !109)
!119 = !DILocation(line: 210, scope: !109)
!120 = distinct !DISubprogram(name: "Checker.walk_async_expr", linkageName: "Checker.walk_async_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141}
!122 = !DILocalVariable(name: "args", scope: !120, file: !1, line: 233, type: !9)
!123 = !DILocalVariable(name: "an", scope: !120, file: !1, line: 234, type: !9)
!124 = !DILocalVariable(name: "ai", scope: !120, file: !1, line: 235, type: !9)
!125 = !DILocalVariable(name: "a", scope: !120, file: !1, line: 237, type: !9)
!126 = !DILocalVariable(name: "arms", scope: !120, file: !1, line: 264, type: !9)
!127 = !DILocalVariable(name: "an", scope: !120, file: !1, line: 265, type: !9)
!128 = !DILocalVariable(name: "ai", scope: !120, file: !1, line: 266, type: !9)
!129 = !DILocalVariable(name: "arm", scope: !120, file: !1, line: 268, type: !9)
!130 = !DILocalVariable(name: "arm_body", scope: !120, file: !1, line: 269, type: !9)
!131 = !DILocalVariable(name: "fields", scope: !120, file: !1, line: 305, type: !9)
!132 = !DILocalVariable(name: "fn_count", scope: !120, file: !1, line: 306, type: !9)
!133 = !DILocalVariable(name: "fi", scope: !120, file: !1, line: 307, type: !9)
!134 = !DILocalVariable(name: "f", scope: !120, file: !1, line: 309, type: !9)
!135 = !DILocalVariable(name: "fval", scope: !120, file: !1, line: 310, type: !9)
!136 = !DILocalVariable(name: "elems", scope: !120, file: !1, line: 320, type: !9)
!137 = !DILocalVariable(name: "en", scope: !120, file: !1, line: 321, type: !9)
!138 = !DILocalVariable(name: "ei", scope: !120, file: !1, line: 322, type: !9)
!139 = !DILocalVariable(name: "elem", scope: !120, file: !1, line: 324, type: !9)
!140 = !DILocalVariable(name: "ux_body", scope: !120, file: !1, line: 334, type: !9)
!141 = !DILocalVariable(name: "inner", scope: !120, file: !1, line: 338, type: !9)
!142 = !DILocation(line: 338, column: 17, scope: !120)
!143 = !DILocation(line: 233, column: 17, scope: !120)
!144 = !DILocation(line: 233, scope: !120)
!145 = !DILocation(line: 234, column: 17, scope: !120)
!146 = !DILocation(line: 234, scope: !120)
!147 = !DILocation(line: 235, column: 17, scope: !120)
!148 = !DILocation(line: 235, scope: !120)
!149 = !DILocation(line: 236, column: 17, scope: !120)
!150 = !DILocation(line: 239, column: 24, scope: !120)
!151 = !DILocation(line: 237, column: 21, scope: !120)
!152 = !DILocation(line: 237, scope: !120)
!153 = !DILocation(line: 264, column: 17, scope: !120)
!154 = !DILocation(line: 264, scope: !120)
!155 = !DILocation(line: 265, column: 17, scope: !120)
!156 = !DILocation(line: 265, scope: !120)
!157 = !DILocation(line: 266, column: 17, scope: !120)
!158 = !DILocation(line: 266, scope: !120)
!159 = !DILocation(line: 267, column: 17, scope: !120)
!160 = !DILocation(line: 271, column: 24, scope: !120)
!161 = !DILocation(line: 268, column: 21, scope: !120)
!162 = !DILocation(line: 268, scope: !120)
!163 = !DILocation(line: 269, column: 21, scope: !120)
!164 = !DILocation(line: 269, scope: !120)
!165 = !DILocation(line: 305, column: 17, scope: !120)
!166 = !DILocation(line: 305, scope: !120)
!167 = !DILocation(line: 306, column: 17, scope: !120)
!168 = !DILocation(line: 306, scope: !120)
!169 = !DILocation(line: 307, column: 17, scope: !120)
!170 = !DILocation(line: 307, scope: !120)
!171 = !DILocation(line: 308, column: 17, scope: !120)
!172 = !DILocation(line: 312, column: 24, scope: !120)
!173 = !DILocation(line: 309, column: 21, scope: !120)
!174 = !DILocation(line: 309, scope: !120)
!175 = !DILocation(line: 310, column: 21, scope: !120)
!176 = !DILocation(line: 310, scope: !120)
!177 = !DILocation(line: 320, column: 17, scope: !120)
!178 = !DILocation(line: 320, scope: !120)
!179 = !DILocation(line: 321, column: 17, scope: !120)
!180 = !DILocation(line: 321, scope: !120)
!181 = !DILocation(line: 322, column: 17, scope: !120)
!182 = !DILocation(line: 322, scope: !120)
!183 = !DILocation(line: 323, column: 17, scope: !120)
!184 = !DILocation(line: 326, column: 24, scope: !120)
!185 = !DILocation(line: 324, column: 21, scope: !120)
!186 = !DILocation(line: 324, scope: !120)
!187 = !DILocation(line: 334, column: 17, scope: !120)
!188 = !DILocation(line: 334, scope: !120)
!189 = !DILocation(line: 338, scope: !120)
!190 = distinct !DISubprogram(name: "Checker.async_diag_for_await", linkageName: "Checker.async_diag_for_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192, !193, !194, !195, !196, !197, !198, !199, !200, !201}
!192 = !DILocalVariable(name: "in_async", scope: !190, file: !1, line: 365, type: !9)
!193 = !DILocalVariable(name: "inner", scope: !190, file: !1, line: 366, type: !9)
!194 = !DILocalVariable(name: "aw_pos", scope: !190, file: !1, line: 367, type: !9)
!195 = !DILocalVariable(name: "resolved", scope: !190, file: !1, line: 375, type: !9)
!196 = !DILocalVariable(name: "callee_async", scope: !190, file: !1, line: 376, type: !9)
!197 = !DILocalVariable(name: "gfound", scope: !190, file: !1, line: 377, type: !9)
!198 = !DILocalVariable(name: "effs", scope: !190, file: !1, line: 381, type: !9)
!199 = !DILocalVariable(name: "en", scope: !190, file: !1, line: 382, type: !9)
!200 = !DILocalVariable(name: "ei", scope: !190, file: !1, line: 383, type: !9)
!201 = !DILocalVariable(name: "lfound", scope: !190, file: !1, line: 392, type: !9)
!202 = !DILocation(line: 365, column: 9, scope: !190)
!203 = !DILocation(line: 365, scope: !190)
!204 = !DILocation(line: 366, column: 9, scope: !190)
!205 = !DILocation(line: 366, scope: !190)
!206 = !DILocation(line: 367, column: 9, scope: !190)
!207 = !DILocation(line: 367, scope: !190)
!208 = !DILocation(line: 399, column: 95, scope: !190)
!209 = !DILocation(line: 375, column: 25, scope: !190)
!210 = !DILocation(line: 375, scope: !190)
!211 = !DILocation(line: 376, column: 25, scope: !190)
!212 = !DILocation(line: 376, scope: !190)
!213 = !DILocation(line: 377, column: 25, scope: !190)
!214 = !DILocation(line: 377, scope: !190)
!215 = !DILocation(line: 386, column: 40, scope: !190)
!216 = !DILocation(line: 380, column: 42, scope: !190)
!217 = !DILocation(line: 381, column: 33, scope: !190)
!218 = !DILocation(line: 381, scope: !190)
!219 = !DILocation(line: 382, column: 33, scope: !190)
!220 = !DILocation(line: 382, scope: !190)
!221 = !DILocation(line: 383, column: 33, scope: !190)
!222 = !DILocation(line: 383, scope: !190)
!223 = !DILocation(line: 384, column: 33, scope: !190)
!224 = !DILocation(line: 385, column: 81, scope: !190)
!225 = !DILocation(line: 392, column: 29, scope: !190)
!226 = !DILocation(line: 392, scope: !190)
!227 = !DILocation(line: 395, column: 46, scope: !190)
