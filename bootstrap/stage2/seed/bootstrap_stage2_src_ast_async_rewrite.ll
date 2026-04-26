; ModuleID = 'bootstrap/stage2/src/ast/async_rewrite.vl'
source_filename = "bootstrap/stage2/src/ast/async_rewrite.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }
%Stmt = type { i8, i64 }
%Decl = type { i8, i64 }

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer

define ptr @extract_await_inner(ptr %0) !dbg !2 {
entry:
  %e = alloca ptr, align 8
  store ptr %0, ptr %e, align 8
  %e1 = load ptr, ptr %e, align 8
  %v.i64 = ptrtoint ptr %e1 to i64
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %v.i64, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @Expr.Await()
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.end65, %match.end25
  %match.val88 = load i64, ptr %match.res, align 8, !dbg !9
  %ret.ptr89 = inttoptr i64 %match.val88 to ptr, !dbg !9
  ret ptr %ret.ptr89, !dbg !9

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %tag2 = call i64 @Option.Some(), !dbg !10
  %call = call i64 @AwaitExpr.__field_get_inner(i64 %payload), !dbg !10
  %shl = shl i64 %call, 8, !dbg !10
  %enum = or i64 %shl, %tag2, !dbg !10
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @Expr.Propagate(), !dbg !10
  %ctag.ptr5 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr4, i32 0, i32 0, !dbg !10
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !10
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !10
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !10
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !10

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !10
  %pay.ptr11 = getelementptr inbounds nuw %Expr, ptr %subj.ptr210, i32 0, i32 1, !dbg !10
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !10
  %call13 = call i64 @PropagateExpr.__field_get_x(i64 %payload12), !dbg !11
  %px = alloca i64, align 8, !dbg !11
  store i64 %call13, ptr %px, align 8, !dbg !11
    #dbg_declare(ptr %px, !6, !DIExpression(), !12)
  %match.res14 = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res14, align 8, !dbg !11
  %is.null15 = icmp eq i64 %call13, 0, !dbg !11
  br i1 %is.null15, label %tag.null17, label %tag.gep16, !dbg !11

match.next9:                                      ; preds = %match.next
  %ctor.ptr44 = call ptr @Expr.Fallback(), !dbg !13
  %ctag.ptr45 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr44, i32 0, i32 0, !dbg !13
  %ctag.i846 = load i8, ptr %ctag.ptr45, align 1, !dbg !13
  %ctag47 = zext i8 %ctag.i846 to i64, !dbg !13
  %match.cmp48 = icmp eq i64 %tag, %ctag47, !dbg !13
  br i1 %match.cmp48, label %match.arm43, label %match.next49, !dbg !13

tag.gep16:                                        ; preds = %match.arm3
  %subj.ptr19 = inttoptr i64 %call13 to ptr, !dbg !11
  %tag.ptr20 = getelementptr inbounds nuw %Expr, ptr %subj.ptr19, i32 0, i32 0, !dbg !11
  %tag.i821 = load i8, ptr %tag.ptr20, align 1, !dbg !11
  %tag.ext22 = zext i8 %tag.i821 to i64, !dbg !11
  br label %tag.done18, !dbg !11

tag.null17:                                       ; preds = %match.arm3
  %tag.mask23 = and i64 %call13, 255, !dbg !11
  br label %tag.done18, !dbg !11

tag.done18:                                       ; preds = %tag.null17, %tag.gep16
  %tag24 = phi i64 [ %tag.ext22, %tag.gep16 ], [ %tag.mask23, %tag.null17 ], !dbg !11
  %ctor.ptr27 = call ptr @Expr.Await(), !dbg !11
  %ctag.ptr28 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr27, i32 0, i32 0, !dbg !11
  %ctag.i829 = load i8, ptr %ctag.ptr28, align 1, !dbg !11
  %ctag30 = zext i8 %ctag.i829 to i64, !dbg !11
  %match.cmp31 = icmp eq i64 %tag24, %ctag30, !dbg !11
  br i1 %match.cmp31, label %match.arm26, label %match.next32, !dbg !11

match.end25:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res14, align 8, !dbg !13
  store i64 %match.val, ptr %match.res, align 8, !dbg !13
  br label %match.end, !dbg !13

match.arm26:                                      ; preds = %tag.done18
  %subj.ptr233 = inttoptr i64 %call13 to ptr, !dbg !11
  %pay.ptr34 = getelementptr inbounds nuw %Expr, ptr %subj.ptr233, i32 0, i32 1, !dbg !11
  %payload35 = load i64, ptr %pay.ptr34, align 8, !dbg !11
  %tag36 = call i64 @Option.Some(), !dbg !14
  %call37 = call i64 @AwaitExpr.__field_get_inner(i64 %payload35), !dbg !14
  %shl38 = shl i64 %call37, 8, !dbg !14
  %enum39 = or i64 %shl38, %tag36, !dbg !14
  %ret.ptr40 = inttoptr i64 %enum39 to ptr, !dbg !14
  ret ptr %ret.ptr40, !dbg !14

match.next32:                                     ; preds = %tag.done18
  br label %match.arm41, !dbg !14

match.arm41:                                      ; preds = %match.next32
  %etag = call i64 @Option.None(), !dbg !13
  %ret.ptr42 = inttoptr i64 %etag to ptr, !dbg !13
  ret ptr %ret.ptr42, !dbg !13

match.arm43:                                      ; preds = %match.next9
  %subj.ptr250 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr51 = getelementptr inbounds nuw %Expr, ptr %subj.ptr250, i32 0, i32 1, !dbg !13
  %payload52 = load i64, ptr %pay.ptr51, align 8, !dbg !13
  %call53 = call i64 @FallbackExpr.__field_get_x(i64 %payload52), !dbg !15
  %fx = alloca i64, align 8, !dbg !15
  store i64 %call53, ptr %fx, align 8, !dbg !15
    #dbg_declare(ptr %fx, !8, !DIExpression(), !16)
  %match.res54 = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res54, align 8, !dbg !15
  %is.null55 = icmp eq i64 %call53, 0, !dbg !15
  br i1 %is.null55, label %tag.null57, label %tag.gep56, !dbg !15

match.next49:                                     ; preds = %match.next9
  br label %match.arm85, !dbg !17

tag.gep56:                                        ; preds = %match.arm43
  %subj.ptr59 = inttoptr i64 %call53 to ptr, !dbg !15
  %tag.ptr60 = getelementptr inbounds nuw %Expr, ptr %subj.ptr59, i32 0, i32 0, !dbg !15
  %tag.i861 = load i8, ptr %tag.ptr60, align 1, !dbg !15
  %tag.ext62 = zext i8 %tag.i861 to i64, !dbg !15
  br label %tag.done58, !dbg !15

tag.null57:                                       ; preds = %match.arm43
  %tag.mask63 = and i64 %call53, 255, !dbg !15
  br label %tag.done58, !dbg !15

tag.done58:                                       ; preds = %tag.null57, %tag.gep56
  %tag64 = phi i64 [ %tag.ext62, %tag.gep56 ], [ %tag.mask63, %tag.null57 ], !dbg !15
  %ctor.ptr67 = call ptr @Expr.Await(), !dbg !15
  %ctag.ptr68 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr67, i32 0, i32 0, !dbg !15
  %ctag.i869 = load i8, ptr %ctag.ptr68, align 1, !dbg !15
  %ctag70 = zext i8 %ctag.i869 to i64, !dbg !15
  %match.cmp71 = icmp eq i64 %tag64, %ctag70, !dbg !15
  br i1 %match.cmp71, label %match.arm66, label %match.next72, !dbg !15

match.end65:                                      ; No predecessors!
  %match.val84 = load i64, ptr %match.res54, align 8, !dbg !17
  store i64 %match.val84, ptr %match.res, align 8, !dbg !17
  br label %match.end, !dbg !17

match.arm66:                                      ; preds = %tag.done58
  %subj.ptr273 = inttoptr i64 %call53 to ptr, !dbg !15
  %pay.ptr74 = getelementptr inbounds nuw %Expr, ptr %subj.ptr273, i32 0, i32 1, !dbg !15
  %payload75 = load i64, ptr %pay.ptr74, align 8, !dbg !15
  %tag76 = call i64 @Option.Some(), !dbg !18
  %call77 = call i64 @AwaitExpr.__field_get_inner(i64 %payload75), !dbg !18
  %shl78 = shl i64 %call77, 8, !dbg !18
  %enum79 = or i64 %shl78, %tag76, !dbg !18
  %ret.ptr80 = inttoptr i64 %enum79 to ptr, !dbg !18
  ret ptr %ret.ptr80, !dbg !18

match.next72:                                     ; preds = %tag.done58
  br label %match.arm81, !dbg !18

match.arm81:                                      ; preds = %match.next72
  %etag82 = call i64 @Option.None(), !dbg !17
  %ret.ptr83 = inttoptr i64 %etag82 to ptr, !dbg !17
  ret ptr %ret.ptr83, !dbg !17

match.arm85:                                      ; preds = %match.next49
  %etag86 = call i64 @Option.None(), !dbg !9
  %ret.ptr87 = inttoptr i64 %etag86 to ptr, !dbg !9
  ret ptr %ret.ptr87, !dbg !9
}

declare i64 @Expr.Await()

declare i64 @Option.Some()

declare i64 @AwaitExpr.__field_get_inner(i64)

declare ptr @Expr.Propagate(i64)

declare i64 @PropagateExpr.__field_get_x(i64)

declare i64 @Option.None()

declare ptr @Expr.Fallback(i64)

declare i64 @FallbackExpr.__field_get_x(i64)

define i1 @expr_is_await_wrapper(ptr %0) !dbg !19 {
entry:
  %e = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %e, align 8, !dbg !9
  %e1 = load ptr, ptr %e, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !9
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !9
  %call = call ptr @extract_await_inner(ptr %a.ptr), !dbg !9
  %r.nat = ptrtoint ptr %call to i64, !dbg !9
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %r.nat, 255, !dbg !9
  %tag.val = call i64 @Option.Some(), !dbg !9
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  %r.i1 = trunc i64 %match.val to i1, !dbg !20
  ret i1 %r.i1, !dbg !20

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %r.nat, 8, !dbg !9
  ret i1 true, !dbg !21

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @Option.None(), !dbg !21
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !21
  br i1 %match.cmp4, label %match.arm2, label %match.end, !dbg !21

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !20
}

define i1 @expr_is_propagate_await(ptr %0) !dbg !22 {
entry:
  %e = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %e, align 8, !dbg !20
  %e1 = load ptr, ptr %e, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !20
  %match.res = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res, align 8, !dbg !20
  %is.null = icmp eq i64 %v.i64, 0, !dbg !20
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !20

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !20
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !20
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !20
  br label %tag.done, !dbg !20

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !20
  br label %tag.done, !dbg !20

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !20
  %ctor.ptr = call ptr @Expr.Propagate(), !dbg !20
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !20
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !20
  %ctag = zext i8 %ctag.i8 to i64, !dbg !20
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !20
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !20

match.end:                                        ; preds = %match.end13
  %match.val26 = load i64, ptr %match.res, align 8, !dbg !25
  %r.i1 = trunc i64 %match.val26 to i1, !dbg !25
  ret i1 %r.i1, !dbg !25

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !20
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !20
  %call = call i64 @PropagateExpr.__field_get_x(i64 %payload), !dbg !26
  %px = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %px, align 8, !dbg !26
    #dbg_declare(ptr %px, !24, !DIExpression(), !27)
  %match.res2 = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res2, align 8, !dbg !26
  %is.null3 = icmp eq i64 %call, 0, !dbg !26
  br i1 %is.null3, label %tag.null5, label %tag.gep4, !dbg !26

match.next:                                       ; preds = %tag.done
  br label %match.arm25, !dbg !28

tag.gep4:                                         ; preds = %match.arm
  %subj.ptr7 = inttoptr i64 %call to ptr, !dbg !26
  %tag.ptr8 = getelementptr inbounds nuw %Expr, ptr %subj.ptr7, i32 0, i32 0, !dbg !26
  %tag.i89 = load i8, ptr %tag.ptr8, align 1, !dbg !26
  %tag.ext10 = zext i8 %tag.i89 to i64, !dbg !26
  br label %tag.done6, !dbg !26

tag.null5:                                        ; preds = %match.arm
  %tag.mask11 = and i64 %call, 255, !dbg !26
  br label %tag.done6, !dbg !26

tag.done6:                                        ; preds = %tag.null5, %tag.gep4
  %tag12 = phi i64 [ %tag.ext10, %tag.gep4 ], [ %tag.mask11, %tag.null5 ], !dbg !26
  %ctor.ptr15 = call ptr @Expr.Await(), !dbg !26
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !26
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !26
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !26
  %match.cmp19 = icmp eq i64 %tag12, %ctag18, !dbg !26
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !26

match.end13:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !28
  store i64 %match.val, ptr %match.res, align 8, !dbg !28
  br label %match.end, !dbg !28

match.arm14:                                      ; preds = %tag.done6
  %subj.ptr221 = inttoptr i64 %call to ptr, !dbg !26
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !26
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !26
  ret i1 true, !dbg !29

match.next20:                                     ; preds = %tag.done6
  br label %match.arm24, !dbg !29

match.arm24:                                      ; preds = %match.next20
  ret i1 false, !dbg !28

match.arm25:                                      ; preds = %match.next
  ret i1 false, !dbg !25
}

define i1 @expr_is_fallback_await(ptr %0) !dbg !30 {
entry:
  %e = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %e, align 8, !dbg !25
  %e1 = load ptr, ptr %e, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !25
  %match.res = alloca i64, align 8, !dbg !25
  store i64 0, ptr %match.res, align 8, !dbg !25
  %is.null = icmp eq i64 %v.i64, 0, !dbg !25
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !25

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !25
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !25
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !25
  br label %tag.done, !dbg !25

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !25
  br label %tag.done, !dbg !25

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !25
  %ctor.ptr = call ptr @Expr.Fallback(), !dbg !25
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !25
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !25
  %ctag = zext i8 %ctag.i8 to i64, !dbg !25
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !25
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !25

match.end:                                        ; preds = %match.end13
  %match.val26 = load i64, ptr %match.res, align 8, !dbg !33
  %r.i1 = trunc i64 %match.val26 to i1, !dbg !33
  ret i1 %r.i1, !dbg !33

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !25
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !25
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !25
  %call = call i64 @FallbackExpr.__field_get_x(i64 %payload), !dbg !34
  %fx = alloca i64, align 8, !dbg !34
  store i64 %call, ptr %fx, align 8, !dbg !34
    #dbg_declare(ptr %fx, !32, !DIExpression(), !35)
  %match.res2 = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res2, align 8, !dbg !34
  %is.null3 = icmp eq i64 %call, 0, !dbg !34
  br i1 %is.null3, label %tag.null5, label %tag.gep4, !dbg !34

match.next:                                       ; preds = %tag.done
  br label %match.arm25, !dbg !36

tag.gep4:                                         ; preds = %match.arm
  %subj.ptr7 = inttoptr i64 %call to ptr, !dbg !34
  %tag.ptr8 = getelementptr inbounds nuw %Expr, ptr %subj.ptr7, i32 0, i32 0, !dbg !34
  %tag.i89 = load i8, ptr %tag.ptr8, align 1, !dbg !34
  %tag.ext10 = zext i8 %tag.i89 to i64, !dbg !34
  br label %tag.done6, !dbg !34

tag.null5:                                        ; preds = %match.arm
  %tag.mask11 = and i64 %call, 255, !dbg !34
  br label %tag.done6, !dbg !34

tag.done6:                                        ; preds = %tag.null5, %tag.gep4
  %tag12 = phi i64 [ %tag.ext10, %tag.gep4 ], [ %tag.mask11, %tag.null5 ], !dbg !34
  %ctor.ptr15 = call ptr @Expr.Await(), !dbg !34
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !34
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !34
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !34
  %match.cmp19 = icmp eq i64 %tag12, %ctag18, !dbg !34
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !34

match.end13:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !36
  store i64 %match.val, ptr %match.res, align 8, !dbg !36
  br label %match.end, !dbg !36

match.arm14:                                      ; preds = %tag.done6
  %subj.ptr221 = inttoptr i64 %call to ptr, !dbg !34
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !34
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !34
  ret i1 true, !dbg !37

match.next20:                                     ; preds = %tag.done6
  br label %match.arm24, !dbg !37

match.arm24:                                      ; preds = %match.next20
  ret i1 false, !dbg !36

match.arm25:                                      ; preds = %match.next
  ret i1 false, !dbg !33
}

define i1 @is_await_binding_stmt(ptr %0) !dbg !38 {
entry:
  %s = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %s, align 8, !dbg !33
  %s1 = load ptr, ptr %s, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !33
  %match.res = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res, align 8, !dbg !33
  %is.null = icmp eq i64 %v.i64, 0, !dbg !33
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !33

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !33
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !33
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !33
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !33
  br label %tag.done, !dbg !33

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !33
  br label %tag.done, !dbg !33

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !33
  %ctor.ptr = call ptr @Stmt.ConstDecl(), !dbg !33
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !33
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !33
  %ctag = zext i8 %ctag.i8 to i64, !dbg !33
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !33
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !33

match.end:                                        ; preds = %match.end16
  %match.val29 = load i64, ptr %match.res, align 8, !dbg !42
  %r.i130 = trunc i64 %match.val29 to i1, !dbg !42
  ret i1 %r.i130, !dbg !42

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !33
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !33
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !33
  %call = call i64 @ConstDeclStmt.__field_get_value(i64 %payload), !dbg !43
  %v = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %v, align 8, !dbg !43
    #dbg_declare(ptr %v, !40, !DIExpression(), !44)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !45
  %call2 = call i1 @expr_is_await_wrapper(ptr %a.ptr), !dbg !45
  %p.nat = zext i1 %call2 to i64, !dbg !45
  %r.i1 = trunc i64 %p.nat to i1, !dbg !45
  ret i1 %r.i1, !dbg !45

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @Stmt.VarDecl(), !dbg !45
  %ctag.ptr5 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr4, i32 0, i32 0, !dbg !45
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !45
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !45
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !45
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !45

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !45
  %pay.ptr11 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr210, i32 0, i32 1, !dbg !45
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !45
  %call13 = call i64 @VarDeclStmt.__field_get_value(i64 %payload12), !dbg !46
  %vv = alloca i64, align 8, !dbg !46
  store i64 %call13, ptr %vv, align 8, !dbg !46
    #dbg_declare(ptr %vv, !41, !DIExpression(), !47)
  %match.res14 = alloca i64, align 8, !dbg !46
  store i64 0, ptr %match.res14, align 8, !dbg !46
  %tag15 = and i64 %call13, 255, !dbg !46
  %tag.val = call i64 @Option.Some(), !dbg !46
  %match.cmp18 = icmp eq i64 %tag15, %tag.val, !dbg !46
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !46

match.next9:                                      ; preds = %match.next
  br label %match.arm28, !dbg !48

match.end16:                                      ; preds = %match.next19
  %match.val = load i64, ptr %match.res14, align 8, !dbg !48
  store i64 %match.val, ptr %match.res, align 8, !dbg !48
  br label %match.end, !dbg !48

match.arm17:                                      ; preds = %match.arm3
  %payload20 = ashr i64 %call13, 8, !dbg !46
  %a.ptr21 = inttoptr i64 %payload20 to ptr, !dbg !49
  %call22 = call i1 @expr_is_await_wrapper(ptr %a.ptr21), !dbg !49
  %p.nat23 = zext i1 %call22 to i64, !dbg !49
  %r.i124 = trunc i64 %p.nat23 to i1, !dbg !49
  ret i1 %r.i124, !dbg !49

match.next19:                                     ; preds = %match.arm3
  %tag.val26 = call i64 @Option.None(), !dbg !49
  %match.cmp27 = icmp eq i64 %tag15, %tag.val26, !dbg !49
  br i1 %match.cmp27, label %match.arm25, label %match.end16, !dbg !49

match.arm25:                                      ; preds = %match.next19
  ret i1 false, !dbg !48

match.arm28:                                      ; preds = %match.next9
  ret i1 false, !dbg !42
}

declare ptr @Stmt.ConstDecl(i64)

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare ptr @Stmt.VarDecl(i64)

declare i64 @VarDeclStmt.__field_get_value(i64)

define i1 @is_await_discard_stmt(ptr %0) !dbg !50 {
entry:
  %s = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %s, align 8, !dbg !42
  %s1 = load ptr, ptr %s, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !42
  %match.res = alloca i64, align 8, !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  %is.null = icmp eq i64 %v.i64, 0, !dbg !42
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !42

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !42
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !42
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !42
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !42
  br label %tag.done, !dbg !42

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !42
  br label %tag.done, !dbg !42

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !42
  %ctor.ptr = call ptr @Stmt.Expr(), !dbg !42
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !42
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !42
  %ctag = zext i8 %ctag.i8 to i64, !dbg !42
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !42
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !42

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !53
  %r.i14 = trunc i64 %match.val to i1, !dbg !53
  ret i1 %r.i14, !dbg !53

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !42
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !42
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !42
  %call = call i64 @ExprStmt.__field_get_expr(i64 %payload), !dbg !54
  %e = alloca i64, align 8, !dbg !54
  store i64 %call, ptr %e, align 8, !dbg !54
    #dbg_declare(ptr %e, !52, !DIExpression(), !55)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !56
  %call2 = call i1 @expr_is_await_wrapper(ptr %a.ptr), !dbg !56
  %p.nat = zext i1 %call2 to i64, !dbg !56
  %r.i1 = trunc i64 %p.nat to i1, !dbg !56
  ret i1 %r.i1, !dbg !56

match.next:                                       ; preds = %tag.done
  br label %match.arm3, !dbg !56

match.arm3:                                       ; preds = %match.next
  ret i1 false, !dbg !53
}

declare ptr @Stmt.Expr(i64)

declare i64 @ExprStmt.__field_get_expr(i64)

define i1 @is_await_stmt(ptr %0) !dbg !57 {
entry:
  %s = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %s, align 8, !dbg !53
  %s1 = load ptr, ptr %s, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !53
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %call = call i1 @is_await_binding_stmt(ptr %a.ptr), !dbg !53
  %p.nat = zext i1 %call to i64, !dbg !53
  %cond = trunc i64 %p.nat to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret i1 true, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %s2 = load ptr, ptr %s, align 8, !dbg !59
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !59
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !59
  %call5 = call i1 @is_await_discard_stmt(ptr %a.ptr4), !dbg !59
  %p.nat6 = zext i1 %call5 to i64, !dbg !59
  %r.i1 = trunc i64 %p.nat6 to i1, !dbg !59
  ret i1 %r.i1, !dbg !59
}

define i64 @count_awaits_top_level(ptr %0) !dbg !60 {
entry:
  %body = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %body, align 8, !dbg !59
  %n = alloca i64, align 8, !dbg !63
  store i64 0, ptr %n, align 8, !dbg !63
    #dbg_declare(ptr %n, !62, !DIExpression(), !64)
  %body1 = load i64, ptr %body, align 8, !dbg !65
  %xm.ptr = inttoptr i64 %body1 to ptr, !dbg !65
  %fget = call i64 @Block.__field_get_stmts(ptr %xm.ptr), !dbg !65
  %len = call i64 @List.len(i64 %fget), !dbg !65
  %__iter_i = alloca i64, align 8, !dbg !65
  %s = alloca i64, align 8, !dbg !65
  store i64 0, ptr %__iter_i, align 8, !dbg !65
  br label %iter.cond, !dbg !65

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !65
  %cmp = icmp slt i64 %i, %len, !dbg !65
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !65

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !65
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !65
  store i64 %elem, ptr %s, align 8, !dbg !65
  %s2 = load i64, ptr %s, align 8, !dbg !65
  %a.ptr = inttoptr i64 %s2 to ptr, !dbg !65
  %call = call i1 @is_await_stmt(ptr %a.ptr), !dbg !65
  %p.nat = zext i1 %call to i64, !dbg !65
  %cond = trunc i64 %p.nat to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

iter.inc:                                         ; preds = %merge
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !66
  %i.next = add i64 %i.inc, 1, !dbg !66
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !66
  br label %iter.cond, !dbg !66

iter.end:                                         ; preds = %iter.cond
  %n4 = load i64, ptr %n, align 8, !dbg !67
  ret i64 %n4, !dbg !67

then:                                             ; preds = %iter.body
  %n3 = load i64, ptr %n, align 8, !dbg !66
  %add = add i64 %n3, 1, !dbg !66
  store i64 %add, ptr %n, align 8, !dbg !66
  br label %merge, !dbg !66

else:                                             ; preds = %iter.body
  br label %merge, !dbg !66

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !66
  br label %iter.inc, !dbg !66
}

declare i64 @Block.__field_get_stmts(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define ptr @compute_lifted_locals(ptr %0) !dbg !68 {
entry:
  %body = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %body, align 8, !dbg !67
  %await_names = alloca i64, align 8, !dbg !78
  %call = call i64 @List.new(), !dbg !78
  store i64 %call, ptr %await_names, align 8, !dbg !78
    #dbg_declare(ptr %await_names, !70, !DIExpression(), !79)
  %body1 = load i64, ptr %body, align 8, !dbg !80
  %xm.ptr = inttoptr i64 %body1 to ptr, !dbg !80
  %fget = call i64 @Block.__field_get_stmts(ptr %xm.ptr), !dbg !80
  %len = call i64 @List.len(i64 %fget), !dbg !80
  %__iter_i = alloca i64, align 8, !dbg !80
  %s = alloca i64, align 8, !dbg !80
  store i64 0, ptr %__iter_i, align 8, !dbg !80
  br label %iter.cond, !dbg !80

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !80
  %cmp = icmp slt i64 %i, %len, !dbg !80
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !80

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !80
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !80
  store i64 %elem, ptr %s, align 8, !dbg !80
  %s2 = load i64, ptr %s, align 8, !dbg !80
  %match.res = alloca i64, align 8, !dbg !80
  store i64 0, ptr %match.res, align 8, !dbg !80
  %is.null = icmp eq i64 %s2, 0, !dbg !80
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !80

iter.inc:                                         ; preds = %match.end
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !81
  %i.next = add i64 %i.inc, 1, !dbg !81
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !81
  br label %iter.cond, !dbg !81

iter.end:                                         ; preds = %iter.cond
  %lifted = alloca i64, align 8, !dbg !82
  %call63 = call i64 @List.new(), !dbg !82
  store i64 %call63, ptr %lifted, align 8, !dbg !82
    #dbg_declare(ptr %lifted, !74, !DIExpression(), !83)
  %await_names64 = load i64, ptr %await_names, align 8, !dbg !84
  %call65 = call i64 @List.len(i64 %await_names64), !dbg !84
  %total = alloca i64, align 8, !dbg !84
  store i64 %call65, ptr %total, align 8, !dbg !84
    #dbg_declare(ptr %total, !75, !DIExpression(), !85)
  %eq = icmp eq i64 %call65, 0, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond66 = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond66, label %then67, label %else68, !dbg !84

tag.gep:                                          ; preds = %iter.body
  %subj.ptr = inttoptr i64 %s2 to ptr, !dbg !80
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !80
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !80
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !80
  br label %tag.done, !dbg !80

tag.null:                                         ; preds = %iter.body
  %tag.mask = and i64 %s2, 255, !dbg !80
  br label %tag.done, !dbg !80

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !80
  %ctor.ptr = call ptr @Stmt.ConstDecl(), !dbg !80
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !80
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !80
  %ctag = zext i8 %ctag.i8 to i64, !dbg !80
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !80
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !80

match.end:                                        ; preds = %match.arm61, %merge57, %match.end21, %merge
  %match.val62 = load i64, ptr %match.res, align 8, !dbg !81
  br label %iter.inc, !dbg !81

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %s2 to ptr, !dbg !80
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !80
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !80
  %call3 = call i64 @ConstDeclStmt.__field_get_value(i64 %payload), !dbg !86
  %cv = alloca i64, align 8, !dbg !86
  store i64 %call3, ptr %cv, align 8, !dbg !86
    #dbg_declare(ptr %cv, !71, !DIExpression(), !87)
  %a.ptr = inttoptr i64 %call3 to ptr, !dbg !86
  %call4 = call i1 @expr_is_await_wrapper(ptr %a.ptr), !dbg !86
  %p.nat = zext i1 %call4 to i64, !dbg !86
  %cond = trunc i64 %p.nat to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

match.next:                                       ; preds = %tag.done
  %ctor.ptr9 = call ptr @Stmt.VarDecl(), !dbg !86
  %ctag.ptr10 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr9, i32 0, i32 0, !dbg !86
  %ctag.i811 = load i8, ptr %ctag.ptr10, align 1, !dbg !86
  %ctag12 = zext i8 %ctag.i811 to i64, !dbg !86
  %match.cmp13 = icmp eq i64 %tag, %ctag12, !dbg !86
  br i1 %match.cmp13, label %match.arm8, label %match.next14, !dbg !86

then:                                             ; preds = %match.arm
  %await_names5 = load i64, ptr %await_names, align 8, !dbg !86
  %call6 = call i64 @ConstDeclStmt.__field_get_name(i64 %payload), !dbg !86
  %call7 = call i64 @List.push(i64 %await_names5, i64 %call6), !dbg !86
  br label %merge, !dbg !86

else:                                             ; preds = %match.arm
  br label %merge, !dbg !86

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !86
  store i64 %ifval, ptr %match.res, align 8, !dbg !86
  br label %match.end, !dbg !86

match.arm8:                                       ; preds = %match.next
  %subj.ptr215 = inttoptr i64 %s2 to ptr, !dbg !86
  %pay.ptr16 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr215, i32 0, i32 1, !dbg !86
  %payload17 = load i64, ptr %pay.ptr16, align 8, !dbg !86
  %call18 = call i64 @VarDeclStmt.__field_get_value(i64 %payload17), !dbg !88
  %vv = alloca i64, align 8, !dbg !88
  store i64 %call18, ptr %vv, align 8, !dbg !88
    #dbg_declare(ptr %vv, !72, !DIExpression(), !89)
  %match.res19 = alloca i64, align 8, !dbg !88
  store i64 0, ptr %match.res19, align 8, !dbg !88
  %tag20 = and i64 %call18, 255, !dbg !88
  %tag.val = call i64 @Option.Some(), !dbg !88
  %match.cmp23 = icmp eq i64 %tag20, %tag.val, !dbg !88
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !88

match.next14:                                     ; preds = %match.next
  %ctor.ptr41 = call ptr @Stmt.Expr(), !dbg !88
  %ctag.ptr42 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr41, i32 0, i32 0, !dbg !88
  %ctag.i843 = load i8, ptr %ctag.ptr42, align 1, !dbg !88
  %ctag44 = zext i8 %ctag.i843 to i64, !dbg !88
  %match.cmp45 = icmp eq i64 %tag, %ctag44, !dbg !88
  br i1 %match.cmp45, label %match.arm40, label %match.next46, !dbg !88

match.end21:                                      ; preds = %match.arm37, %match.next24, %merge32
  %match.val = load i64, ptr %match.res19, align 8, !dbg !88
  store i64 %match.val, ptr %match.res, align 8, !dbg !88
  br label %match.end, !dbg !88

match.arm22:                                      ; preds = %match.arm8
  %payload25 = ashr i64 %call18, 8, !dbg !88
  %a.ptr26 = inttoptr i64 %payload25 to ptr, !dbg !88
  %call27 = call i1 @expr_is_await_wrapper(ptr %a.ptr26), !dbg !88
  %p.nat28 = zext i1 %call27 to i64, !dbg !88
  %cond29 = trunc i64 %p.nat28 to i1, !dbg !88
  br i1 %cond29, label %then30, label %else31, !dbg !88

match.next24:                                     ; preds = %match.arm8
  %tag.val38 = call i64 @Option.None(), !dbg !88
  %match.cmp39 = icmp eq i64 %tag20, %tag.val38, !dbg !88
  br i1 %match.cmp39, label %match.arm37, label %match.end21, !dbg !88

then30:                                           ; preds = %match.arm22
  %await_names33 = load i64, ptr %await_names, align 8, !dbg !88
  %call34 = call i64 @VarDeclStmt.__field_get_name(i64 %payload17), !dbg !88
  %call35 = call i64 @List.push(i64 %await_names33, i64 %call34), !dbg !88
  br label %merge32, !dbg !88

else31:                                           ; preds = %match.arm22
  br label %merge32, !dbg !88

merge32:                                          ; preds = %else31, %then30
  %ifval36 = phi i64 [ %call35, %then30 ], [ 0, %else31 ], !dbg !88
  store i64 %ifval36, ptr %match.res19, align 8, !dbg !88
  br label %match.end21, !dbg !88

match.arm37:                                      ; preds = %match.next24
  br label %match.end21, !dbg !88

match.arm40:                                      ; preds = %match.next14
  %subj.ptr247 = inttoptr i64 %s2 to ptr, !dbg !88
  %pay.ptr48 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr247, i32 0, i32 1, !dbg !88
  %payload49 = load i64, ptr %pay.ptr48, align 8, !dbg !88
  %call50 = call i64 @ExprStmt.__field_get_expr(i64 %payload49), !dbg !81
  %ee = alloca i64, align 8, !dbg !81
  store i64 %call50, ptr %ee, align 8, !dbg !81
    #dbg_declare(ptr %ee, !73, !DIExpression(), !90)
  %a.ptr51 = inttoptr i64 %call50 to ptr, !dbg !81
  %call52 = call i1 @expr_is_await_wrapper(ptr %a.ptr51), !dbg !81
  %p.nat53 = zext i1 %call52 to i64, !dbg !81
  %cond54 = trunc i64 %p.nat53 to i1, !dbg !81
  br i1 %cond54, label %then55, label %else56, !dbg !81

match.next46:                                     ; preds = %match.next14
  br label %match.arm61, !dbg !81

then55:                                           ; preds = %match.arm40
  %await_names58 = load i64, ptr %await_names, align 8, !dbg !81
  %call59 = call i64 @List.push(i64 %await_names58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !81
  br label %merge57, !dbg !81

else56:                                           ; preds = %match.arm40
  br label %merge57, !dbg !81

merge57:                                          ; preds = %else56, %then55
  %ifval60 = phi i64 [ %call59, %then55 ], [ 0, %else56 ], !dbg !81
  store i64 %ifval60, ptr %match.res, align 8, !dbg !81
  br label %match.end, !dbg !81

match.arm61:                                      ; preds = %match.next46
  br label %match.end, !dbg !81

then67:                                           ; preds = %iter.end
  %lifted70 = load i64, ptr %lifted, align 8, !dbg !91
  %ret.ptr = inttoptr i64 %lifted70 to ptr, !dbg !91
  ret ptr %ret.ptr, !dbg !91

else68:                                           ; preds = %iter.end
  br label %merge69, !dbg !91

merge69:                                          ; preds = %else68
  %k = alloca i64, align 8, !dbg !92
  store i64 0, ptr %k, align 8, !dbg !92
    #dbg_declare(ptr %k, !76, !DIExpression(), !93)
  br label %while.cond, !dbg !94

while.cond:                                       ; preds = %merge81, %merge69
  %k71 = load i64, ptr %k, align 8, !dbg !94
  %sub = sub i64 %call65, 1, !dbg !94
  %lt = icmp slt i64 %k71, %sub, !dbg !94
  %lt.i64 = zext i1 %lt to i64, !dbg !94
  %cond72 = trunc i64 %lt.i64 to i1, !dbg !94
  br i1 %cond72, label %while.body, label %while.end, !dbg !94

while.body:                                       ; preds = %while.cond
  %await_names73 = load i64, ptr %await_names, align 8, !dbg !95
  %k74 = load i64, ptr %k, align 8, !dbg !95
  %idx = call i64 @List.__index(i64 %await_names73, i64 %k74), !dbg !95
  %nm = alloca i64, align 8, !dbg !95
  store i64 %idx, ptr %nm, align 8, !dbg !95
    #dbg_declare(ptr %nm, !77, !DIExpression(), !96)
  %call75 = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !95
  %eq76 = icmp eq i64 %call75, 0, !dbg !95
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !95
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !95
  br i1 %cond78, label %then79, label %else80, !dbg !95

while.end:                                        ; preds = %while.cond
  %lifted86 = load i64, ptr %lifted, align 8, !dbg !97
  %ret.ptr87 = inttoptr i64 %lifted86 to ptr, !dbg !97
  ret ptr %ret.ptr87, !dbg !97

then79:                                           ; preds = %while.body
  %lifted82 = load i64, ptr %lifted, align 8, !dbg !95
  %call83 = call i64 @List.push(i64 %lifted82, i64 %idx), !dbg !95
  br label %merge81, !dbg !95

else80:                                           ; preds = %while.body
  br label %merge81, !dbg !95

merge81:                                          ; preds = %else80, %then79
  %ifval84 = phi i64 [ %call83, %then79 ], [ 0, %else80 ], !dbg !95
  %k85 = load i64, ptr %k, align 8, !dbg !98
  %add = add i64 %k85, 1, !dbg !98
  store i64 %add, ptr %k, align 8, !dbg !98
  br label %while.cond, !dbg !98
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare i64 @VarDeclStmt.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

define ptr @collect_param_names(ptr %0) !dbg !99 {
entry:
  %fd = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %fd, align 8, !dbg !97
  %out = alloca i64, align 8, !dbg !102
  %call = call i64 @List.new(), !dbg !102
  store i64 %call, ptr %out, align 8, !dbg !102
    #dbg_declare(ptr %out, !101, !DIExpression(), !103)
  %fd1 = load i64, ptr %fd, align 8, !dbg !104
  %xm.ptr = inttoptr i64 %fd1 to ptr, !dbg !104
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !104
  %len = call i64 @List.len(i64 %fget), !dbg !104
  %__iter_i = alloca i64, align 8, !dbg !104
  %p = alloca i64, align 8, !dbg !104
  store i64 0, ptr %__iter_i, align 8, !dbg !104
  br label %iter.cond, !dbg !104

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !104
  %cmp = icmp slt i64 %i, %len, !dbg !104
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !104

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !104
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !104
  store i64 %elem, ptr %p, align 8, !dbg !104
  %out2 = load i64, ptr %out, align 8, !dbg !104
  %p3 = load i64, ptr %p, align 8, !dbg !104
  %call4 = call i64 @Param.__field_get_name(i64 %p3), !dbg !104
  %call5 = call i64 @List.push(i64 %out2, i64 %call4), !dbg !104
  br label %iter.inc, !dbg !104

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !104
  %i.next = add i64 %i.inc, 1, !dbg !104
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !104
  br label %iter.cond, !dbg !104

iter.end:                                         ; preds = %iter.cond
  %out6 = load i64, ptr %out, align 8, !dbg !105
  %ret.ptr = inttoptr i64 %out6 to ptr, !dbg !105
  ret ptr %ret.ptr, !dbg !105
}

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @Param.__field_get_name(i64)

define ptr @collect_async_names(ptr %0) !dbg !106 {
entry:
  %decls = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %decls, align 8, !dbg !105
  %out = alloca i64, align 8, !dbg !109
  %call = call i64 @List.new(), !dbg !109
  store i64 %call, ptr %out, align 8, !dbg !109
    #dbg_declare(ptr %out, !108, !DIExpression(), !110)
  %decls1 = load i64, ptr %decls, align 8, !dbg !111
  %len = call i64 @List.len(i64 %decls1), !dbg !111
  %__iter_i = alloca i64, align 8, !dbg !111
  %d = alloca i64, align 8, !dbg !111
  store i64 0, ptr %__iter_i, align 8, !dbg !111
  br label %iter.cond, !dbg !111

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !111
  %cmp = icmp slt i64 %i, %len, !dbg !111
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !111

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !111
  %elem = call i64 @List.__index(i64 %decls1, i64 %i.cur), !dbg !111
  store i64 %elem, ptr %d, align 8, !dbg !111
  %d2 = load ptr, ptr %d, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %d2 to i64, !dbg !111
  %match.res = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res, align 8, !dbg !111
  %is.null = icmp eq i64 %v.i64, 0, !dbg !111
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !111

iter.inc:                                         ; preds = %match.end
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !111
  %i.next = add i64 %i.inc, 1, !dbg !111
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !111
  br label %iter.cond, !dbg !111

iter.end:                                         ; preds = %iter.cond
  %out7 = load i64, ptr %out, align 8, !dbg !112
  %ret.ptr = inttoptr i64 %out7 to ptr, !dbg !112
  ret ptr %ret.ptr, !dbg !112

tag.gep:                                          ; preds = %iter.body
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !111
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !111
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !111
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !111
  br label %tag.done, !dbg !111

tag.null:                                         ; preds = %iter.body
  %tag.mask = and i64 %v.i64, 255, !dbg !111
  br label %tag.done, !dbg !111

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !111
  %ctor.ptr = call ptr @Decl.Fn(), !dbg !111
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !111
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !111
  %ctag = zext i8 %ctag.i8 to i64, !dbg !111
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !111
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !111

match.end:                                        ; preds = %match.arm6, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !111
  br label %iter.inc, !dbg !111

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !111
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !111
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !111
  %call3 = call i64 @is_async_fn(i64 %payload), !dbg !111
  %cond = trunc i64 %call3 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

match.next:                                       ; preds = %tag.done
  br label %match.arm6, !dbg !111

then:                                             ; preds = %match.arm
  %out4 = load i64, ptr %out, align 8, !dbg !111
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !111
  %fget = call i64 @FnDecl.__field_get_name(ptr %xm.ptr), !dbg !111
  %call5 = call i64 @List.push(i64 %out4, i64 %fget), !dbg !111
  br label %merge, !dbg !111

else:                                             ; preds = %match.arm
  br label %merge, !dbg !111

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !111
  store i64 %ifval, ptr %match.res, align 8, !dbg !111
  br label %match.end, !dbg !111

match.arm6:                                       ; preds = %match.next
  br label %match.end, !dbg !111
}

declare ptr @Decl.Fn(i64)

declare i64 @is_async_fn(i64)

declare i64 @FnDecl.__field_get_name(i64)

define ptr @rewrite_expr(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !113 {
entry:
  %e = alloca ptr, align 8, !dbg !112
  store ptr %0, ptr %e, align 8, !dbg !112
  %params = alloca ptr, align 8, !dbg !112
  store ptr %1, ptr %params, align 8, !dbg !112
  %lifted = alloca ptr, align 8, !dbg !112
  store ptr %2, ptr %lifted, align 8, !dbg !112
  %async_names = alloca ptr, align 8, !dbg !112
  store ptr %3, ptr %async_names, align 8, !dbg !112
  %e1 = load ptr, ptr %e, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !112
  %match.res = alloca i64, align 8, !dbg !112
  store i64 0, ptr %match.res, align 8, !dbg !112
  %is.null = icmp eq i64 %v.i64, 0, !dbg !112
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !112

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !112
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !112
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !112
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !112
  br label %tag.done, !dbg !112

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !112
  br label %tag.done, !dbg !112

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !112
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !112
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !112
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !112
  %ctag = zext i8 %ctag.i8 to i64, !dbg !112
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !112
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !112

match.end:                                        ; preds = %match.next1052
  %match.val1105 = load i64, ptr %match.res, align 8, !dbg !159
  %ret.ptr1106 = inttoptr i64 %match.val1105 to ptr, !dbg !159
  ret ptr %ret.ptr1106, !dbg !159

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !112
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !112
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !112
  %params2 = load i64, ptr %params, align 8, !dbg !112
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !112
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !112
  %call = call i64 @names_contains(i64 %params2, i64 %fget), !dbg !112
  %cond = trunc i64 %call to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

match.next:                                       ; preds = %tag.done
  %ctor.ptr29 = call ptr @Expr.IntLit(), !dbg !160
  %ctag.ptr30 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr29, i32 0, i32 0, !dbg !160
  %ctag.i831 = load i8, ptr %ctag.ptr30, align 1, !dbg !160
  %ctag32 = zext i8 %ctag.i831 to i64, !dbg !160
  %match.cmp33 = icmp eq i64 %tag, %ctag32, !dbg !160
  br i1 %match.cmp33, label %match.arm28, label %match.next34, !dbg !160

then:                                             ; preds = %match.arm
  %xm.ptr3 = inttoptr i64 %payload to ptr, !dbg !161
  %fget4 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr3), !dbg !161
  %call5 = call i64 @ast_arg_field_name(i64 %fget4), !dbg !161
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !161
  %fget7 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr6), !dbg !161
  %call8 = call i64 @mk_frame_field(i64 %call5, i64 %fget7), !dbg !161
  %ret.ptr = inttoptr i64 %call8 to ptr, !dbg !161
  ret ptr %ret.ptr, !dbg !161

else:                                             ; preds = %match.arm
  br label %merge, !dbg !161

merge:                                            ; preds = %else
  %lifted9 = load i64, ptr %lifted, align 8, !dbg !161
  %xm.ptr10 = inttoptr i64 %payload to ptr, !dbg !161
  %fget11 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr10), !dbg !161
  %call12 = call i64 @names_contains(i64 %lifted9, i64 %fget11), !dbg !161
  %cond13 = trunc i64 %call12 to i1, !dbg !161
  br i1 %cond13, label %then14, label %else15, !dbg !161

then14:                                           ; preds = %merge
  %xm.ptr17 = inttoptr i64 %payload to ptr, !dbg !162
  %fget18 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr17), !dbg !162
  %xm.ptr19 = inttoptr i64 %payload to ptr, !dbg !162
  %fget20 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr19), !dbg !162
  %call21 = call i64 @mk_frame_field(i64 %fget18, i64 %fget20), !dbg !162
  %ret.ptr22 = inttoptr i64 %call21 to ptr, !dbg !162
  ret ptr %ret.ptr22, !dbg !162

else15:                                           ; preds = %merge
  br label %merge16, !dbg !162

merge16:                                          ; preds = %else15
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !160
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !160
  %name = load i64, ptr %field, align 8, !dbg !160
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !160
  store i64 %name, ptr %field23, align 8, !dbg !160
  %s.ptr24 = inttoptr i64 %payload to ptr, !dbg !160
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !160
  %pos = load i64, ptr %field25, align 8, !dbg !160
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !160
  store i64 %pos, ptr %field26, align 8, !dbg !160
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !160
  %enum.ptr = call ptr @Expr.Ident(i64 %struct.i64), !dbg !160
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !160
  %ret.ptr27 = inttoptr i64 %enum.i64 to ptr, !dbg !160
  ret ptr %ret.ptr27, !dbg !160

match.arm28:                                      ; preds = %match.next
  %subj.ptr235 = inttoptr i64 %v.i64 to ptr, !dbg !160
  %pay.ptr36 = getelementptr inbounds nuw %Expr, ptr %subj.ptr235, i32 0, i32 1, !dbg !160
  %payload37 = load i64, ptr %pay.ptr36, align 8, !dbg !160
  %struct38 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !163
  %s.ptr39 = inttoptr i64 %payload37 to ptr, !dbg !163
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !163
  %value = load i64, ptr %field40, align 8, !dbg !163
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %struct38, i32 0, i32 0, !dbg !163
  store i64 %value, ptr %field41, align 8, !dbg !163
  %s.ptr42 = inttoptr i64 %payload37 to ptr, !dbg !163
  %field43 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !163
  %pos44 = load i64, ptr %field43, align 8, !dbg !163
  %field45 = getelementptr inbounds nuw { i64, i64 }, ptr %struct38, i32 0, i32 1, !dbg !163
  store i64 %pos44, ptr %field45, align 8, !dbg !163
  %struct.i6446 = ptrtoint ptr %struct38 to i64, !dbg !163
  %enum.ptr47 = call ptr @Expr.IntLit(i64 %struct.i6446), !dbg !163
  %enum.i6448 = ptrtoint ptr %enum.ptr47 to i64, !dbg !163
  %ret.ptr49 = inttoptr i64 %enum.i6448 to ptr, !dbg !163
  ret ptr %ret.ptr49, !dbg !163

match.next34:                                     ; preds = %match.next
  %ctor.ptr51 = call ptr @Expr.FloatLit(), !dbg !163
  %ctag.ptr52 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr51, i32 0, i32 0, !dbg !163
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !163
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !163
  %match.cmp55 = icmp eq i64 %tag, %ctag54, !dbg !163
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !163

match.arm50:                                      ; preds = %match.next34
  %subj.ptr257 = inttoptr i64 %v.i64 to ptr, !dbg !163
  %pay.ptr58 = getelementptr inbounds nuw %Expr, ptr %subj.ptr257, i32 0, i32 1, !dbg !163
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !163
  %struct60 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !164
  %s.ptr61 = inttoptr i64 %payload59 to ptr, !dbg !164
  %field62 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !164
  %value63 = load i64, ptr %field62, align 8, !dbg !164
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %struct60, i32 0, i32 0, !dbg !164
  store i64 %value63, ptr %field64, align 8, !dbg !164
  %s.ptr65 = inttoptr i64 %payload59 to ptr, !dbg !164
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !164
  %pos67 = load i64, ptr %field66, align 8, !dbg !164
  %field68 = getelementptr inbounds nuw { i64, i64 }, ptr %struct60, i32 0, i32 1, !dbg !164
  store i64 %pos67, ptr %field68, align 8, !dbg !164
  %struct.i6469 = ptrtoint ptr %struct60 to i64, !dbg !164
  %enum.ptr70 = call ptr @Expr.FloatLit(i64 %struct.i6469), !dbg !164
  %enum.i6471 = ptrtoint ptr %enum.ptr70 to i64, !dbg !164
  %ret.ptr72 = inttoptr i64 %enum.i6471 to ptr, !dbg !164
  ret ptr %ret.ptr72, !dbg !164

match.next56:                                     ; preds = %match.next34
  %ctor.ptr74 = call ptr @Expr.StringLit(), !dbg !164
  %ctag.ptr75 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr74, i32 0, i32 0, !dbg !164
  %ctag.i876 = load i8, ptr %ctag.ptr75, align 1, !dbg !164
  %ctag77 = zext i8 %ctag.i876 to i64, !dbg !164
  %match.cmp78 = icmp eq i64 %tag, %ctag77, !dbg !164
  br i1 %match.cmp78, label %match.arm73, label %match.next79, !dbg !164

match.arm73:                                      ; preds = %match.next56
  %subj.ptr280 = inttoptr i64 %v.i64 to ptr, !dbg !164
  %pay.ptr81 = getelementptr inbounds nuw %Expr, ptr %subj.ptr280, i32 0, i32 1, !dbg !164
  %payload82 = load i64, ptr %pay.ptr81, align 8, !dbg !164
  %struct83 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !165
  %s.ptr84 = inttoptr i64 %payload82 to ptr, !dbg !165
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 0, !dbg !165
  %value86 = load i64, ptr %field85, align 8, !dbg !165
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct83, i32 0, i32 0, !dbg !165
  store i64 %value86, ptr %field87, align 8, !dbg !165
  %s.ptr88 = inttoptr i64 %payload82 to ptr, !dbg !165
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 1, !dbg !165
  %pos90 = load i64, ptr %field89, align 8, !dbg !165
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct83, i32 0, i32 1, !dbg !165
  store i64 %pos90, ptr %field91, align 8, !dbg !165
  %s.ptr92 = inttoptr i64 %payload82 to ptr, !dbg !165
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 2, !dbg !165
  %raw = load i64, ptr %field93, align 8, !dbg !165
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct83, i32 0, i32 2, !dbg !165
  store i64 %raw, ptr %field94, align 8, !dbg !165
  %s.ptr95 = inttoptr i64 %payload82 to ptr, !dbg !165
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 3, !dbg !165
  %multiline = load i64, ptr %field96, align 8, !dbg !165
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct83, i32 0, i32 3, !dbg !165
  store i64 %multiline, ptr %field97, align 8, !dbg !165
  %struct.i6498 = ptrtoint ptr %struct83 to i64, !dbg !165
  %enum.ptr99 = call ptr @Expr.StringLit(i64 %struct.i6498), !dbg !165
  %enum.i64100 = ptrtoint ptr %enum.ptr99 to i64, !dbg !165
  %ret.ptr101 = inttoptr i64 %enum.i64100 to ptr, !dbg !165
  ret ptr %ret.ptr101, !dbg !165

match.next79:                                     ; preds = %match.next56
  %ctor.ptr103 = call ptr @Expr.BoolLit(), !dbg !165
  %ctag.ptr104 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr103, i32 0, i32 0, !dbg !165
  %ctag.i8105 = load i8, ptr %ctag.ptr104, align 1, !dbg !165
  %ctag106 = zext i8 %ctag.i8105 to i64, !dbg !165
  %match.cmp107 = icmp eq i64 %tag, %ctag106, !dbg !165
  br i1 %match.cmp107, label %match.arm102, label %match.next108, !dbg !165

match.arm102:                                     ; preds = %match.next79
  %subj.ptr2109 = inttoptr i64 %v.i64 to ptr, !dbg !165
  %pay.ptr110 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2109, i32 0, i32 1, !dbg !165
  %payload111 = load i64, ptr %pay.ptr110, align 8, !dbg !165
  %struct112 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !166
  %s.ptr113 = inttoptr i64 %payload111 to ptr, !dbg !166
  %field114 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr113, i32 0, i32 0, !dbg !166
  %value115 = load i64, ptr %field114, align 8, !dbg !166
  %field116 = getelementptr inbounds nuw { i64, i64 }, ptr %struct112, i32 0, i32 0, !dbg !166
  store i64 %value115, ptr %field116, align 8, !dbg !166
  %s.ptr117 = inttoptr i64 %payload111 to ptr, !dbg !166
  %field118 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr117, i32 0, i32 1, !dbg !166
  %pos119 = load i64, ptr %field118, align 8, !dbg !166
  %field120 = getelementptr inbounds nuw { i64, i64 }, ptr %struct112, i32 0, i32 1, !dbg !166
  store i64 %pos119, ptr %field120, align 8, !dbg !166
  %struct.i64121 = ptrtoint ptr %struct112 to i64, !dbg !166
  %enum.ptr122 = call ptr @Expr.BoolLit(i64 %struct.i64121), !dbg !166
  %enum.i64123 = ptrtoint ptr %enum.ptr122 to i64, !dbg !166
  %ret.ptr124 = inttoptr i64 %enum.i64123 to ptr, !dbg !166
  ret ptr %ret.ptr124, !dbg !166

match.next108:                                    ; preds = %match.next79
  %ctor.ptr126 = call ptr @Expr.Binary(), !dbg !166
  %ctag.ptr127 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr126, i32 0, i32 0, !dbg !166
  %ctag.i8128 = load i8, ptr %ctag.ptr127, align 1, !dbg !166
  %ctag129 = zext i8 %ctag.i8128 to i64, !dbg !166
  %match.cmp130 = icmp eq i64 %tag, %ctag129, !dbg !166
  br i1 %match.cmp130, label %match.arm125, label %match.next131, !dbg !166

match.arm125:                                     ; preds = %match.next108
  %subj.ptr2132 = inttoptr i64 %v.i64 to ptr, !dbg !166
  %pay.ptr133 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2132, i32 0, i32 1, !dbg !166
  %payload134 = load i64, ptr %pay.ptr133, align 8, !dbg !166
  %xm.ptr135 = inttoptr i64 %payload134 to ptr, !dbg !167
  %fget136 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr135), !dbg !167
  %params137 = load i64, ptr %params, align 8, !dbg !167
  %lifted138 = load i64, ptr %lifted, align 8, !dbg !167
  %async_names139 = load i64, ptr %async_names, align 8, !dbg !167
  %a.ptr = inttoptr i64 %fget136 to ptr, !dbg !167
  %a.ptr140 = inttoptr i64 %params137 to ptr, !dbg !167
  %a.ptr141 = inttoptr i64 %lifted138 to ptr, !dbg !167
  %a.ptr142 = inttoptr i64 %async_names139 to ptr, !dbg !167
  %call143 = call ptr @rewrite_expr(ptr %a.ptr, ptr %a.ptr140, ptr %a.ptr141, ptr %a.ptr142), !dbg !167
  %r.nat = ptrtoint ptr %call143 to i64, !dbg !167
  %nl = alloca i64, align 8, !dbg !167
  store i64 %r.nat, ptr %nl, align 8, !dbg !167
    #dbg_declare(ptr %nl, !115, !DIExpression(), !168)
  %xm.ptr144 = inttoptr i64 %payload134 to ptr, !dbg !169
  %fget145 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr144), !dbg !169
  %params146 = load i64, ptr %params, align 8, !dbg !169
  %lifted147 = load i64, ptr %lifted, align 8, !dbg !169
  %async_names148 = load i64, ptr %async_names, align 8, !dbg !169
  %a.ptr149 = inttoptr i64 %fget145 to ptr, !dbg !169
  %a.ptr150 = inttoptr i64 %params146 to ptr, !dbg !169
  %a.ptr151 = inttoptr i64 %lifted147 to ptr, !dbg !169
  %a.ptr152 = inttoptr i64 %async_names148 to ptr, !dbg !169
  %call153 = call ptr @rewrite_expr(ptr %a.ptr149, ptr %a.ptr150, ptr %a.ptr151, ptr %a.ptr152), !dbg !169
  %r.nat154 = ptrtoint ptr %call153 to i64, !dbg !169
  %nr = alloca i64, align 8, !dbg !169
  store i64 %r.nat154, ptr %nr, align 8, !dbg !169
    #dbg_declare(ptr %nr, !116, !DIExpression(), !170)
  %struct155 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !171
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct155, i32 0, i32 0, !dbg !171
  store i64 %r.nat, ptr %field156, align 8, !dbg !171
  %s.ptr157 = inttoptr i64 %payload134 to ptr, !dbg !171
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 1, !dbg !171
  %op = load i64, ptr %field158, align 8, !dbg !171
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct155, i32 0, i32 1, !dbg !171
  store i64 %op, ptr %field159, align 8, !dbg !171
  %s.ptr160 = inttoptr i64 %payload134 to ptr, !dbg !171
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 2, !dbg !171
  %op_pos = load i64, ptr %field161, align 8, !dbg !171
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct155, i32 0, i32 2, !dbg !171
  store i64 %op_pos, ptr %field162, align 8, !dbg !171
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct155, i32 0, i32 3, !dbg !171
  store i64 %r.nat154, ptr %field163, align 8, !dbg !171
  %struct.i64164 = ptrtoint ptr %struct155 to i64, !dbg !171
  %enum.ptr165 = call ptr @Expr.Binary(i64 %struct.i64164), !dbg !171
  %enum.i64166 = ptrtoint ptr %enum.ptr165 to i64, !dbg !171
  %ret.ptr167 = inttoptr i64 %enum.i64166 to ptr, !dbg !171
  ret ptr %ret.ptr167, !dbg !171

match.next131:                                    ; preds = %match.next108
  %ctor.ptr169 = call ptr @Expr.Unary(), !dbg !171
  %ctag.ptr170 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr169, i32 0, i32 0, !dbg !171
  %ctag.i8171 = load i8, ptr %ctag.ptr170, align 1, !dbg !171
  %ctag172 = zext i8 %ctag.i8171 to i64, !dbg !171
  %match.cmp173 = icmp eq i64 %tag, %ctag172, !dbg !171
  br i1 %match.cmp173, label %match.arm168, label %match.next174, !dbg !171

match.arm168:                                     ; preds = %match.next131
  %subj.ptr2175 = inttoptr i64 %v.i64 to ptr, !dbg !171
  %pay.ptr176 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2175, i32 0, i32 1, !dbg !171
  %payload177 = load i64, ptr %pay.ptr176, align 8, !dbg !171
  %xm.ptr178 = inttoptr i64 %payload177 to ptr, !dbg !172
  %fget179 = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr178), !dbg !172
  %params180 = load i64, ptr %params, align 8, !dbg !172
  %lifted181 = load i64, ptr %lifted, align 8, !dbg !172
  %async_names182 = load i64, ptr %async_names, align 8, !dbg !172
  %a.ptr183 = inttoptr i64 %fget179 to ptr, !dbg !172
  %a.ptr184 = inttoptr i64 %params180 to ptr, !dbg !172
  %a.ptr185 = inttoptr i64 %lifted181 to ptr, !dbg !172
  %a.ptr186 = inttoptr i64 %async_names182 to ptr, !dbg !172
  %call187 = call ptr @rewrite_expr(ptr %a.ptr183, ptr %a.ptr184, ptr %a.ptr185, ptr %a.ptr186), !dbg !172
  %r.nat188 = ptrtoint ptr %call187 to i64, !dbg !172
  %nx = alloca i64, align 8, !dbg !172
  store i64 %r.nat188, ptr %nx, align 8, !dbg !172
    #dbg_declare(ptr %nx, !117, !DIExpression(), !173)
  %struct189 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !174
  %s.ptr190 = inttoptr i64 %payload177 to ptr, !dbg !174
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 0, !dbg !174
  %op192 = load i64, ptr %field191, align 8, !dbg !174
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct189, i32 0, i32 0, !dbg !174
  store i64 %op192, ptr %field193, align 8, !dbg !174
  %s.ptr194 = inttoptr i64 %payload177 to ptr, !dbg !174
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 1, !dbg !174
  %op_pos196 = load i64, ptr %field195, align 8, !dbg !174
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct189, i32 0, i32 1, !dbg !174
  store i64 %op_pos196, ptr %field197, align 8, !dbg !174
  %field198 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct189, i32 0, i32 2, !dbg !174
  store i64 %r.nat188, ptr %field198, align 8, !dbg !174
  %s.ptr199 = inttoptr i64 %payload177 to ptr, !dbg !174
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr199, i32 0, i32 3, !dbg !174
  %is_mut = load i64, ptr %field200, align 8, !dbg !174
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct189, i32 0, i32 3, !dbg !174
  store i64 %is_mut, ptr %field201, align 8, !dbg !174
  %struct.i64202 = ptrtoint ptr %struct189 to i64, !dbg !174
  %enum.ptr203 = call ptr @Expr.Unary(i64 %struct.i64202), !dbg !174
  %enum.i64204 = ptrtoint ptr %enum.ptr203 to i64, !dbg !174
  %ret.ptr205 = inttoptr i64 %enum.i64204 to ptr, !dbg !174
  ret ptr %ret.ptr205, !dbg !174

match.next174:                                    ; preds = %match.next131
  %ctor.ptr207 = call ptr @Expr.Call(), !dbg !174
  %ctag.ptr208 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr207, i32 0, i32 0, !dbg !174
  %ctag.i8209 = load i8, ptr %ctag.ptr208, align 1, !dbg !174
  %ctag210 = zext i8 %ctag.i8209 to i64, !dbg !174
  %match.cmp211 = icmp eq i64 %tag, %ctag210, !dbg !174
  br i1 %match.cmp211, label %match.arm206, label %match.next212, !dbg !174

match.arm206:                                     ; preds = %match.next174
  %subj.ptr2213 = inttoptr i64 %v.i64 to ptr, !dbg !174
  %pay.ptr214 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2213, i32 0, i32 1, !dbg !174
  %payload215 = load i64, ptr %pay.ptr214, align 8, !dbg !174
  %new_func = alloca ptr, align 8, !dbg !175
  %xm.ptr216 = inttoptr i64 %payload215 to ptr, !dbg !175
  %fget217 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr216), !dbg !175
  %params218 = load i64, ptr %params, align 8, !dbg !175
  %lifted219 = load i64, ptr %lifted, align 8, !dbg !175
  %async_names220 = load i64, ptr %async_names, align 8, !dbg !175
  %a.ptr221 = inttoptr i64 %fget217 to ptr, !dbg !175
  %a.ptr222 = inttoptr i64 %params218 to ptr, !dbg !175
  %a.ptr223 = inttoptr i64 %lifted219 to ptr, !dbg !175
  %a.ptr224 = inttoptr i64 %async_names220 to ptr, !dbg !175
  %call225 = call ptr @rewrite_expr(ptr %a.ptr221, ptr %a.ptr222, ptr %a.ptr223, ptr %a.ptr224), !dbg !175
  %r.nat226 = ptrtoint ptr %call225 to i64, !dbg !175
  store i64 %r.nat226, ptr %new_func, align 8, !dbg !175
    #dbg_declare(ptr %new_func, !118, !DIExpression(), !176)
  %xm.ptr227 = inttoptr i64 %payload215 to ptr, !dbg !175
  %fget228 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr227), !dbg !175
  %match.res229 = alloca i64, align 8, !dbg !175
  store i64 0, ptr %match.res229, align 8, !dbg !175
  %is.null230 = icmp eq i64 %fget228, 0, !dbg !175
  br i1 %is.null230, label %tag.null232, label %tag.gep231, !dbg !175

match.next212:                                    ; preds = %match.next174
  %ctor.ptr304 = call ptr @Expr.Field(), !dbg !177
  %ctag.ptr305 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr304, i32 0, i32 0, !dbg !177
  %ctag.i8306 = load i8, ptr %ctag.ptr305, align 1, !dbg !177
  %ctag307 = zext i8 %ctag.i8306 to i64, !dbg !177
  %match.cmp308 = icmp eq i64 %tag, %ctag307, !dbg !177
  br i1 %match.cmp308, label %match.arm303, label %match.next309, !dbg !177

tag.gep231:                                       ; preds = %match.arm206
  %subj.ptr234 = inttoptr i64 %fget228 to ptr, !dbg !175
  %tag.ptr235 = getelementptr inbounds nuw %Expr, ptr %subj.ptr234, i32 0, i32 0, !dbg !175
  %tag.i8236 = load i8, ptr %tag.ptr235, align 1, !dbg !175
  %tag.ext237 = zext i8 %tag.i8236 to i64, !dbg !175
  br label %tag.done233, !dbg !175

tag.null232:                                      ; preds = %match.arm206
  %tag.mask238 = and i64 %fget228, 255, !dbg !175
  br label %tag.done233, !dbg !175

tag.done233:                                      ; preds = %tag.null232, %tag.gep231
  %tag239 = phi i64 [ %tag.ext237, %tag.gep231 ], [ %tag.mask238, %tag.null232 ], !dbg !175
  %ctor.ptr242 = call ptr @Expr.Ident(), !dbg !175
  %ctag.ptr243 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr242, i32 0, i32 0, !dbg !175
  %ctag.i8244 = load i8, ptr %ctag.ptr243, align 1, !dbg !175
  %ctag245 = zext i8 %ctag.i8244 to i64, !dbg !175
  %match.cmp246 = icmp eq i64 %tag239, %ctag245, !dbg !175
  br i1 %match.cmp246, label %match.arm241, label %match.next247, !dbg !175

match.end240:                                     ; preds = %match.arm268, %merge259
  %match.val = load i64, ptr %match.res229, align 8, !dbg !178
  %new_args = alloca i64, align 8, !dbg !179
  %call269 = call i64 @List.new(), !dbg !179
  store i64 %call269, ptr %new_args, align 8, !dbg !179
    #dbg_declare(ptr %new_args, !119, !DIExpression(), !180)
  %xm.ptr270 = inttoptr i64 %payload215 to ptr, !dbg !181
  %fget271 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr270), !dbg !181
  %len = call i64 @List.len(i64 %fget271), !dbg !181
  %__iter_i = alloca i64, align 8, !dbg !181
  %a = alloca i64, align 8, !dbg !181
  store i64 0, ptr %__iter_i, align 8, !dbg !181
  br label %iter.cond, !dbg !181

match.arm241:                                     ; preds = %tag.done233
  %subj.ptr2248 = inttoptr i64 %fget228 to ptr, !dbg !175
  %pay.ptr249 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2248, i32 0, i32 1, !dbg !175
  %payload250 = load i64, ptr %pay.ptr249, align 8, !dbg !175
  %async_names251 = load i64, ptr %async_names, align 8, !dbg !175
  %s.ptr252 = inttoptr i64 %payload250 to ptr, !dbg !175
  %field253 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr252, i32 0, i32 0, !dbg !175
  %name254 = load i64, ptr %field253, align 8, !dbg !175
  %call255 = call i64 @names_contains(i64 %async_names251, i64 %name254), !dbg !175
  %cond256 = trunc i64 %call255 to i1, !dbg !175
  br i1 %cond256, label %then257, label %else258, !dbg !175

match.next247:                                    ; preds = %tag.done233
  br label %match.arm268, !dbg !178

then257:                                          ; preds = %match.arm241
  %s.ptr260 = inttoptr i64 %payload250 to ptr, !dbg !178
  %field261 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr260, i32 0, i32 0, !dbg !178
  %name262 = load i64, ptr %field261, align 8, !dbg !178
  %call263 = call i64 @ast_ctor_fn_name(i64 %name262), !dbg !178
  %s.ptr264 = inttoptr i64 %payload250 to ptr, !dbg !178
  %field265 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr264, i32 0, i32 1, !dbg !178
  %pos266 = load i64, ptr %field265, align 8, !dbg !178
  %call267 = call i64 @mk_ident(i64 %call263, i64 %pos266), !dbg !178
  store i64 %call267, ptr %new_func, align 8, !dbg !178
  br label %merge259, !dbg !178

else258:                                          ; preds = %match.arm241
  br label %merge259, !dbg !178

merge259:                                         ; preds = %else258, %then257
  %ifval = phi i64 [ %call267, %then257 ], [ 0, %else258 ], !dbg !178
  store i64 %ifval, ptr %match.res229, align 8, !dbg !178
  br label %match.end240, !dbg !178

match.arm268:                                     ; preds = %match.next247
  br label %match.end240, !dbg !178

iter.cond:                                        ; preds = %iter.inc, %match.end240
  %i = load i64, ptr %__iter_i, align 8, !dbg !181
  %cmp = icmp slt i64 %i, %len, !dbg !181
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !181

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !181
  %elem = call i64 @List.__index(i64 %fget271, i64 %i.cur), !dbg !181
  store i64 %elem, ptr %a, align 8, !dbg !181
  %new_args272 = load i64, ptr %new_args, align 8, !dbg !181
  %a273 = load i64, ptr %a, align 8, !dbg !181
  %params274 = load i64, ptr %params, align 8, !dbg !181
  %lifted275 = load i64, ptr %lifted, align 8, !dbg !181
  %async_names276 = load i64, ptr %async_names, align 8, !dbg !181
  %a.ptr277 = inttoptr i64 %a273 to ptr, !dbg !181
  %a.ptr278 = inttoptr i64 %params274 to ptr, !dbg !181
  %a.ptr279 = inttoptr i64 %lifted275 to ptr, !dbg !181
  %a.ptr280 = inttoptr i64 %async_names276 to ptr, !dbg !181
  %call281 = call ptr @rewrite_expr(ptr %a.ptr277, ptr %a.ptr278, ptr %a.ptr279, ptr %a.ptr280), !dbg !181
  %r.nat282 = ptrtoint ptr %call281 to i64, !dbg !181
  %call283 = call i64 @List.push(i64 %new_args272, i64 %r.nat282), !dbg !181
  br label %iter.inc, !dbg !181

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !181
  %i.next = add i64 %i.inc, 1, !dbg !181
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !181
  br label %iter.cond, !dbg !181

iter.end:                                         ; preds = %iter.cond
  %struct284 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !177
  %new_func285 = load ptr, ptr %new_func, align 8, !dbg !177
  %v.i64286 = ptrtoint ptr %new_func285 to i64, !dbg !177
  %field287 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct284, i32 0, i32 0, !dbg !177
  store i64 %v.i64286, ptr %field287, align 8, !dbg !177
  %s.ptr288 = inttoptr i64 %payload215 to ptr, !dbg !177
  %field289 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr288, i32 0, i32 1, !dbg !177
  %lp_pos = load i64, ptr %field289, align 8, !dbg !177
  %field290 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct284, i32 0, i32 1, !dbg !177
  store i64 %lp_pos, ptr %field290, align 8, !dbg !177
  %new_args291 = load i64, ptr %new_args, align 8, !dbg !177
  %field292 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct284, i32 0, i32 2, !dbg !177
  store i64 %new_args291, ptr %field292, align 8, !dbg !177
  %s.ptr293 = inttoptr i64 %payload215 to ptr, !dbg !177
  %field294 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr293, i32 0, i32 3, !dbg !177
  %rp_pos = load i64, ptr %field294, align 8, !dbg !177
  %field295 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct284, i32 0, i32 3, !dbg !177
  store i64 %rp_pos, ptr %field295, align 8, !dbg !177
  %s.ptr296 = inttoptr i64 %payload215 to ptr, !dbg !177
  %field297 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr296, i32 0, i32 4, !dbg !177
  %type_args = load i64, ptr %field297, align 8, !dbg !177
  %field298 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct284, i32 0, i32 4, !dbg !177
  store i64 %type_args, ptr %field298, align 8, !dbg !177
  %struct.i64299 = ptrtoint ptr %struct284 to i64, !dbg !177
  %enum.ptr300 = call ptr @Expr.Call(i64 %struct.i64299), !dbg !177
  %enum.i64301 = ptrtoint ptr %enum.ptr300 to i64, !dbg !177
  %ret.ptr302 = inttoptr i64 %enum.i64301 to ptr, !dbg !177
  ret ptr %ret.ptr302, !dbg !177

match.arm303:                                     ; preds = %match.next212
  %subj.ptr2310 = inttoptr i64 %v.i64 to ptr, !dbg !177
  %pay.ptr311 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2310, i32 0, i32 1, !dbg !177
  %payload312 = load i64, ptr %pay.ptr311, align 8, !dbg !177
  %xm.ptr313 = inttoptr i64 %payload312 to ptr, !dbg !182
  %fget314 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr313), !dbg !182
  %params315 = load i64, ptr %params, align 8, !dbg !182
  %lifted316 = load i64, ptr %lifted, align 8, !dbg !182
  %async_names317 = load i64, ptr %async_names, align 8, !dbg !182
  %a.ptr318 = inttoptr i64 %fget314 to ptr, !dbg !182
  %a.ptr319 = inttoptr i64 %params315 to ptr, !dbg !182
  %a.ptr320 = inttoptr i64 %lifted316 to ptr, !dbg !182
  %a.ptr321 = inttoptr i64 %async_names317 to ptr, !dbg !182
  %call322 = call ptr @rewrite_expr(ptr %a.ptr318, ptr %a.ptr319, ptr %a.ptr320, ptr %a.ptr321), !dbg !182
  %r.nat323 = ptrtoint ptr %call322 to i64, !dbg !182
  %nx324 = alloca i64, align 8, !dbg !182
  store i64 %r.nat323, ptr %nx324, align 8, !dbg !182
    #dbg_declare(ptr %nx324, !120, !DIExpression(), !183)
  %struct325 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !184
  %field326 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct325, i32 0, i32 0, !dbg !184
  store i64 %r.nat323, ptr %field326, align 8, !dbg !184
  %s.ptr327 = inttoptr i64 %payload312 to ptr, !dbg !184
  %field328 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr327, i32 0, i32 1, !dbg !184
  %field329 = load i64, ptr %field328, align 8, !dbg !184
  %field330 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct325, i32 0, i32 1, !dbg !184
  store i64 %field329, ptr %field330, align 8, !dbg !184
  %s.ptr331 = inttoptr i64 %payload312 to ptr, !dbg !184
  %field332 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr331, i32 0, i32 2, !dbg !184
  %dot_pos = load i64, ptr %field332, align 8, !dbg !184
  %field333 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct325, i32 0, i32 2, !dbg !184
  store i64 %dot_pos, ptr %field333, align 8, !dbg !184
  %struct.i64334 = ptrtoint ptr %struct325 to i64, !dbg !184
  %enum.ptr335 = call ptr @Expr.Field(i64 %struct.i64334), !dbg !184
  %enum.i64336 = ptrtoint ptr %enum.ptr335 to i64, !dbg !184
  %ret.ptr337 = inttoptr i64 %enum.i64336 to ptr, !dbg !184
  ret ptr %ret.ptr337, !dbg !184

match.next309:                                    ; preds = %match.next212
  %ctor.ptr339 = call ptr @Expr.Index(), !dbg !184
  %ctag.ptr340 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr339, i32 0, i32 0, !dbg !184
  %ctag.i8341 = load i8, ptr %ctag.ptr340, align 1, !dbg !184
  %ctag342 = zext i8 %ctag.i8341 to i64, !dbg !184
  %match.cmp343 = icmp eq i64 %tag, %ctag342, !dbg !184
  br i1 %match.cmp343, label %match.arm338, label %match.next344, !dbg !184

match.arm338:                                     ; preds = %match.next309
  %subj.ptr2345 = inttoptr i64 %v.i64 to ptr, !dbg !184
  %pay.ptr346 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2345, i32 0, i32 1, !dbg !184
  %payload347 = load i64, ptr %pay.ptr346, align 8, !dbg !184
  %xm.ptr348 = inttoptr i64 %payload347 to ptr, !dbg !185
  %fget349 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr348), !dbg !185
  %params350 = load i64, ptr %params, align 8, !dbg !185
  %lifted351 = load i64, ptr %lifted, align 8, !dbg !185
  %async_names352 = load i64, ptr %async_names, align 8, !dbg !185
  %a.ptr353 = inttoptr i64 %fget349 to ptr, !dbg !185
  %a.ptr354 = inttoptr i64 %params350 to ptr, !dbg !185
  %a.ptr355 = inttoptr i64 %lifted351 to ptr, !dbg !185
  %a.ptr356 = inttoptr i64 %async_names352 to ptr, !dbg !185
  %call357 = call ptr @rewrite_expr(ptr %a.ptr353, ptr %a.ptr354, ptr %a.ptr355, ptr %a.ptr356), !dbg !185
  %r.nat358 = ptrtoint ptr %call357 to i64, !dbg !185
  %nx359 = alloca i64, align 8, !dbg !185
  store i64 %r.nat358, ptr %nx359, align 8, !dbg !185
    #dbg_declare(ptr %nx359, !121, !DIExpression(), !186)
  %xm.ptr360 = inttoptr i64 %payload347 to ptr, !dbg !187
  %fget361 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr360), !dbg !187
  %params362 = load i64, ptr %params, align 8, !dbg !187
  %lifted363 = load i64, ptr %lifted, align 8, !dbg !187
  %async_names364 = load i64, ptr %async_names, align 8, !dbg !187
  %a.ptr365 = inttoptr i64 %fget361 to ptr, !dbg !187
  %a.ptr366 = inttoptr i64 %params362 to ptr, !dbg !187
  %a.ptr367 = inttoptr i64 %lifted363 to ptr, !dbg !187
  %a.ptr368 = inttoptr i64 %async_names364 to ptr, !dbg !187
  %call369 = call ptr @rewrite_expr(ptr %a.ptr365, ptr %a.ptr366, ptr %a.ptr367, ptr %a.ptr368), !dbg !187
  %r.nat370 = ptrtoint ptr %call369 to i64, !dbg !187
  %ni = alloca i64, align 8, !dbg !187
  store i64 %r.nat370, ptr %ni, align 8, !dbg !187
    #dbg_declare(ptr %ni, !122, !DIExpression(), !188)
  %struct371 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !189
  %field372 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct371, i32 0, i32 0, !dbg !189
  store i64 %r.nat358, ptr %field372, align 8, !dbg !189
  %s.ptr373 = inttoptr i64 %payload347 to ptr, !dbg !189
  %field374 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr373, i32 0, i32 1, !dbg !189
  %lb_pos = load i64, ptr %field374, align 8, !dbg !189
  %field375 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct371, i32 0, i32 1, !dbg !189
  store i64 %lb_pos, ptr %field375, align 8, !dbg !189
  %field376 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct371, i32 0, i32 2, !dbg !189
  store i64 %r.nat370, ptr %field376, align 8, !dbg !189
  %s.ptr377 = inttoptr i64 %payload347 to ptr, !dbg !189
  %field378 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr377, i32 0, i32 3, !dbg !189
  %rb_pos = load i64, ptr %field378, align 8, !dbg !189
  %field379 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct371, i32 0, i32 3, !dbg !189
  store i64 %rb_pos, ptr %field379, align 8, !dbg !189
  %struct.i64380 = ptrtoint ptr %struct371 to i64, !dbg !189
  %enum.ptr381 = call ptr @Expr.Index(i64 %struct.i64380), !dbg !189
  %enum.i64382 = ptrtoint ptr %enum.ptr381 to i64, !dbg !189
  %ret.ptr383 = inttoptr i64 %enum.i64382 to ptr, !dbg !189
  ret ptr %ret.ptr383, !dbg !189

match.next344:                                    ; preds = %match.next309
  %ctor.ptr385 = call ptr @Expr.Slice(), !dbg !189
  %ctag.ptr386 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr385, i32 0, i32 0, !dbg !189
  %ctag.i8387 = load i8, ptr %ctag.ptr386, align 1, !dbg !189
  %ctag388 = zext i8 %ctag.i8387 to i64, !dbg !189
  %match.cmp389 = icmp eq i64 %tag, %ctag388, !dbg !189
  br i1 %match.cmp389, label %match.arm384, label %match.next390, !dbg !189

match.arm384:                                     ; preds = %match.next344
  %subj.ptr2391 = inttoptr i64 %v.i64 to ptr, !dbg !189
  %pay.ptr392 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2391, i32 0, i32 1, !dbg !189
  %payload393 = load i64, ptr %pay.ptr392, align 8, !dbg !189
  %xm.ptr394 = inttoptr i64 %payload393 to ptr, !dbg !190
  %fget395 = call i64 @SliceExpr.__field_get_x(ptr %xm.ptr394), !dbg !190
  %params396 = load i64, ptr %params, align 8, !dbg !190
  %lifted397 = load i64, ptr %lifted, align 8, !dbg !190
  %async_names398 = load i64, ptr %async_names, align 8, !dbg !190
  %a.ptr399 = inttoptr i64 %fget395 to ptr, !dbg !190
  %a.ptr400 = inttoptr i64 %params396 to ptr, !dbg !190
  %a.ptr401 = inttoptr i64 %lifted397 to ptr, !dbg !190
  %a.ptr402 = inttoptr i64 %async_names398 to ptr, !dbg !190
  %call403 = call ptr @rewrite_expr(ptr %a.ptr399, ptr %a.ptr400, ptr %a.ptr401, ptr %a.ptr402), !dbg !190
  %r.nat404 = ptrtoint ptr %call403 to i64, !dbg !190
  %nx405 = alloca i64, align 8, !dbg !190
  store i64 %r.nat404, ptr %nx405, align 8, !dbg !190
    #dbg_declare(ptr %nx405, !123, !DIExpression(), !191)
  %nlo = alloca i64, align 8, !dbg !192
  %etag = call i64 @Option.None(), !dbg !192
  store i64 %etag, ptr %nlo, align 8, !dbg !192
    #dbg_declare(ptr %nlo, !124, !DIExpression(), !193)
  %xm.ptr406 = inttoptr i64 %payload393 to ptr, !dbg !192
  %fget407 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr406), !dbg !192
  %match.res408 = alloca i64, align 8, !dbg !192
  store i64 0, ptr %match.res408, align 8, !dbg !192
  %tag409 = and i64 %fget407, 255, !dbg !192
  %tag.val = call i64 @Option.Some(), !dbg !192
  %match.cmp412 = icmp eq i64 %tag409, %tag.val, !dbg !192
  br i1 %match.cmp412, label %match.arm411, label %match.next413, !dbg !192

match.next390:                                    ; preds = %match.next344
  %ctor.ptr475 = call ptr @Expr.BitSlice(), !dbg !194
  %ctag.ptr476 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr475, i32 0, i32 0, !dbg !194
  %ctag.i8477 = load i8, ptr %ctag.ptr476, align 1, !dbg !194
  %ctag478 = zext i8 %ctag.i8477 to i64, !dbg !194
  %match.cmp479 = icmp eq i64 %tag, %ctag478, !dbg !194
  br i1 %match.cmp479, label %match.arm474, label %match.next480, !dbg !194

match.end410:                                     ; preds = %match.arm425, %match.next413, %match.arm411
  %match.val428 = load i64, ptr %match.res408, align 8, !dbg !195
  %nhi = alloca i64, align 8, !dbg !196
  %etag429 = call i64 @Option.None(), !dbg !196
  store i64 %etag429, ptr %nhi, align 8, !dbg !196
    #dbg_declare(ptr %nhi, !125, !DIExpression(), !197)
  %xm.ptr430 = inttoptr i64 %payload393 to ptr, !dbg !196
  %fget431 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr430), !dbg !196
  %match.res432 = alloca i64, align 8, !dbg !196
  store i64 0, ptr %match.res432, align 8, !dbg !196
  %tag433 = and i64 %fget431, 255, !dbg !196
  %tag.val436 = call i64 @Option.Some(), !dbg !196
  %match.cmp437 = icmp eq i64 %tag433, %tag.val436, !dbg !196
  br i1 %match.cmp437, label %match.arm435, label %match.next438, !dbg !196

match.arm411:                                     ; preds = %match.arm384
  %payload414 = ashr i64 %fget407, 8, !dbg !192
  %tag415 = call i64 @Option.Some(), !dbg !195
  %params416 = load i64, ptr %params, align 8, !dbg !195
  %lifted417 = load i64, ptr %lifted, align 8, !dbg !195
  %async_names418 = load i64, ptr %async_names, align 8, !dbg !195
  %a.ptr419 = inttoptr i64 %payload414 to ptr, !dbg !195
  %a.ptr420 = inttoptr i64 %params416 to ptr, !dbg !195
  %a.ptr421 = inttoptr i64 %lifted417 to ptr, !dbg !195
  %a.ptr422 = inttoptr i64 %async_names418 to ptr, !dbg !195
  %call423 = call ptr @rewrite_expr(ptr %a.ptr419, ptr %a.ptr420, ptr %a.ptr421, ptr %a.ptr422), !dbg !195
  %r.nat424 = ptrtoint ptr %call423 to i64, !dbg !195
  %shl = shl i64 %r.nat424, 8, !dbg !195
  %enum = or i64 %shl, %tag415, !dbg !195
  store i64 %enum, ptr %nlo, align 8, !dbg !195
  store i64 %enum, ptr %match.res408, align 8, !dbg !195
  br label %match.end410, !dbg !195

match.next413:                                    ; preds = %match.arm384
  %tag.val426 = call i64 @Option.None(), !dbg !195
  %match.cmp427 = icmp eq i64 %tag409, %tag.val426, !dbg !195
  br i1 %match.cmp427, label %match.arm425, label %match.end410, !dbg !195

match.arm425:                                     ; preds = %match.next413
  br label %match.end410, !dbg !195

match.end434:                                     ; preds = %match.arm452, %match.next438, %match.arm435
  %match.val455 = load i64, ptr %match.res432, align 8, !dbg !198
  %struct456 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !194
  %field457 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct456, i32 0, i32 0, !dbg !194
  store i64 %r.nat404, ptr %field457, align 8, !dbg !194
  %s.ptr458 = inttoptr i64 %payload393 to ptr, !dbg !194
  %field459 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr458, i32 0, i32 1, !dbg !194
  %lb_pos460 = load i64, ptr %field459, align 8, !dbg !194
  %field461 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct456, i32 0, i32 1, !dbg !194
  store i64 %lb_pos460, ptr %field461, align 8, !dbg !194
  %nlo462 = load i64, ptr %nlo, align 8, !dbg !194
  %field463 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct456, i32 0, i32 2, !dbg !194
  store i64 %nlo462, ptr %field463, align 8, !dbg !194
  %nhi464 = load i64, ptr %nhi, align 8, !dbg !194
  %field465 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct456, i32 0, i32 3, !dbg !194
  store i64 %nhi464, ptr %field465, align 8, !dbg !194
  %s.ptr466 = inttoptr i64 %payload393 to ptr, !dbg !194
  %field467 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr466, i32 0, i32 4, !dbg !194
  %rb_pos468 = load i64, ptr %field467, align 8, !dbg !194
  %field469 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct456, i32 0, i32 4, !dbg !194
  store i64 %rb_pos468, ptr %field469, align 8, !dbg !194
  %struct.i64470 = ptrtoint ptr %struct456 to i64, !dbg !194
  %enum.ptr471 = call ptr @Expr.Slice(i64 %struct.i64470), !dbg !194
  %enum.i64472 = ptrtoint ptr %enum.ptr471 to i64, !dbg !194
  %ret.ptr473 = inttoptr i64 %enum.i64472 to ptr, !dbg !194
  ret ptr %ret.ptr473, !dbg !194

match.arm435:                                     ; preds = %match.end410
  %payload439 = ashr i64 %fget431, 8, !dbg !196
  %tag440 = call i64 @Option.Some(), !dbg !198
  %params441 = load i64, ptr %params, align 8, !dbg !198
  %lifted442 = load i64, ptr %lifted, align 8, !dbg !198
  %async_names443 = load i64, ptr %async_names, align 8, !dbg !198
  %a.ptr444 = inttoptr i64 %payload439 to ptr, !dbg !198
  %a.ptr445 = inttoptr i64 %params441 to ptr, !dbg !198
  %a.ptr446 = inttoptr i64 %lifted442 to ptr, !dbg !198
  %a.ptr447 = inttoptr i64 %async_names443 to ptr, !dbg !198
  %call448 = call ptr @rewrite_expr(ptr %a.ptr444, ptr %a.ptr445, ptr %a.ptr446, ptr %a.ptr447), !dbg !198
  %r.nat449 = ptrtoint ptr %call448 to i64, !dbg !198
  %shl450 = shl i64 %r.nat449, 8, !dbg !198
  %enum451 = or i64 %shl450, %tag440, !dbg !198
  store i64 %enum451, ptr %nhi, align 8, !dbg !198
  store i64 %enum451, ptr %match.res432, align 8, !dbg !198
  br label %match.end434, !dbg !198

match.next438:                                    ; preds = %match.end410
  %tag.val453 = call i64 @Option.None(), !dbg !198
  %match.cmp454 = icmp eq i64 %tag433, %tag.val453, !dbg !198
  br i1 %match.cmp454, label %match.arm452, label %match.end434, !dbg !198

match.arm452:                                     ; preds = %match.next438
  br label %match.end434, !dbg !198

match.arm474:                                     ; preds = %match.next390
  %subj.ptr2481 = inttoptr i64 %v.i64 to ptr, !dbg !194
  %pay.ptr482 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2481, i32 0, i32 1, !dbg !194
  %payload483 = load i64, ptr %pay.ptr482, align 8, !dbg !194
  %xm.ptr484 = inttoptr i64 %payload483 to ptr, !dbg !199
  %fget485 = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr484), !dbg !199
  %params486 = load i64, ptr %params, align 8, !dbg !199
  %lifted487 = load i64, ptr %lifted, align 8, !dbg !199
  %async_names488 = load i64, ptr %async_names, align 8, !dbg !199
  %a.ptr489 = inttoptr i64 %fget485 to ptr, !dbg !199
  %a.ptr490 = inttoptr i64 %params486 to ptr, !dbg !199
  %a.ptr491 = inttoptr i64 %lifted487 to ptr, !dbg !199
  %a.ptr492 = inttoptr i64 %async_names488 to ptr, !dbg !199
  %call493 = call ptr @rewrite_expr(ptr %a.ptr489, ptr %a.ptr490, ptr %a.ptr491, ptr %a.ptr492), !dbg !199
  %r.nat494 = ptrtoint ptr %call493 to i64, !dbg !199
  %nx495 = alloca i64, align 8, !dbg !199
  store i64 %r.nat494, ptr %nx495, align 8, !dbg !199
    #dbg_declare(ptr %nx495, !126, !DIExpression(), !200)
  %xm.ptr496 = inttoptr i64 %payload483 to ptr, !dbg !201
  %fget497 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr496), !dbg !201
  %params498 = load i64, ptr %params, align 8, !dbg !201
  %lifted499 = load i64, ptr %lifted, align 8, !dbg !201
  %async_names500 = load i64, ptr %async_names, align 8, !dbg !201
  %a.ptr501 = inttoptr i64 %fget497 to ptr, !dbg !201
  %a.ptr502 = inttoptr i64 %params498 to ptr, !dbg !201
  %a.ptr503 = inttoptr i64 %lifted499 to ptr, !dbg !201
  %a.ptr504 = inttoptr i64 %async_names500 to ptr, !dbg !201
  %call505 = call ptr @rewrite_expr(ptr %a.ptr501, ptr %a.ptr502, ptr %a.ptr503, ptr %a.ptr504), !dbg !201
  %r.nat506 = ptrtoint ptr %call505 to i64, !dbg !201
  %nhi507 = alloca i64, align 8, !dbg !201
  store i64 %r.nat506, ptr %nhi507, align 8, !dbg !201
    #dbg_declare(ptr %nhi507, !127, !DIExpression(), !202)
  %xm.ptr508 = inttoptr i64 %payload483 to ptr, !dbg !203
  %fget509 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr508), !dbg !203
  %params510 = load i64, ptr %params, align 8, !dbg !203
  %lifted511 = load i64, ptr %lifted, align 8, !dbg !203
  %async_names512 = load i64, ptr %async_names, align 8, !dbg !203
  %a.ptr513 = inttoptr i64 %fget509 to ptr, !dbg !203
  %a.ptr514 = inttoptr i64 %params510 to ptr, !dbg !203
  %a.ptr515 = inttoptr i64 %lifted511 to ptr, !dbg !203
  %a.ptr516 = inttoptr i64 %async_names512 to ptr, !dbg !203
  %call517 = call ptr @rewrite_expr(ptr %a.ptr513, ptr %a.ptr514, ptr %a.ptr515, ptr %a.ptr516), !dbg !203
  %r.nat518 = ptrtoint ptr %call517 to i64, !dbg !203
  %nlo519 = alloca i64, align 8, !dbg !203
  store i64 %r.nat518, ptr %nlo519, align 8, !dbg !203
    #dbg_declare(ptr %nlo519, !128, !DIExpression(), !204)
  %struct520 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !205
  %field521 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct520, i32 0, i32 0, !dbg !205
  store i64 %r.nat494, ptr %field521, align 8, !dbg !205
  %s.ptr522 = inttoptr i64 %payload483 to ptr, !dbg !205
  %field523 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr522, i32 0, i32 1, !dbg !205
  %dot_pos524 = load i64, ptr %field523, align 8, !dbg !205
  %field525 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct520, i32 0, i32 1, !dbg !205
  store i64 %dot_pos524, ptr %field525, align 8, !dbg !205
  %field526 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct520, i32 0, i32 2, !dbg !205
  store i64 %r.nat506, ptr %field526, align 8, !dbg !205
  %field527 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct520, i32 0, i32 3, !dbg !205
  store i64 %r.nat518, ptr %field527, align 8, !dbg !205
  %struct.i64528 = ptrtoint ptr %struct520 to i64, !dbg !205
  %enum.ptr529 = call ptr @Expr.BitSlice(i64 %struct.i64528), !dbg !205
  %enum.i64530 = ptrtoint ptr %enum.ptr529 to i64, !dbg !205
  %ret.ptr531 = inttoptr i64 %enum.i64530 to ptr, !dbg !205
  ret ptr %ret.ptr531, !dbg !205

match.next480:                                    ; preds = %match.next390
  %ctor.ptr533 = call ptr @Expr.Propagate(), !dbg !205
  %ctag.ptr534 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr533, i32 0, i32 0, !dbg !205
  %ctag.i8535 = load i8, ptr %ctag.ptr534, align 1, !dbg !205
  %ctag536 = zext i8 %ctag.i8535 to i64, !dbg !205
  %match.cmp537 = icmp eq i64 %tag, %ctag536, !dbg !205
  br i1 %match.cmp537, label %match.arm532, label %match.next538, !dbg !205

match.arm532:                                     ; preds = %match.next480
  %subj.ptr2539 = inttoptr i64 %v.i64 to ptr, !dbg !205
  %pay.ptr540 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2539, i32 0, i32 1, !dbg !205
  %payload541 = load i64, ptr %pay.ptr540, align 8, !dbg !205
  %xm.ptr542 = inttoptr i64 %payload541 to ptr, !dbg !206
  %fget543 = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr542), !dbg !206
  %params544 = load i64, ptr %params, align 8, !dbg !206
  %lifted545 = load i64, ptr %lifted, align 8, !dbg !206
  %async_names546 = load i64, ptr %async_names, align 8, !dbg !206
  %a.ptr547 = inttoptr i64 %fget543 to ptr, !dbg !206
  %a.ptr548 = inttoptr i64 %params544 to ptr, !dbg !206
  %a.ptr549 = inttoptr i64 %lifted545 to ptr, !dbg !206
  %a.ptr550 = inttoptr i64 %async_names546 to ptr, !dbg !206
  %call551 = call ptr @rewrite_expr(ptr %a.ptr547, ptr %a.ptr548, ptr %a.ptr549, ptr %a.ptr550), !dbg !206
  %r.nat552 = ptrtoint ptr %call551 to i64, !dbg !206
  %nx553 = alloca i64, align 8, !dbg !206
  store i64 %r.nat552, ptr %nx553, align 8, !dbg !206
    #dbg_declare(ptr %nx553, !129, !DIExpression(), !207)
  %struct554 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !208
  %field555 = getelementptr inbounds nuw { i64, i64 }, ptr %struct554, i32 0, i32 0, !dbg !208
  store i64 %r.nat552, ptr %field555, align 8, !dbg !208
  %s.ptr556 = inttoptr i64 %payload541 to ptr, !dbg !208
  %field557 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr556, i32 0, i32 1, !dbg !208
  %pos558 = load i64, ptr %field557, align 8, !dbg !208
  %field559 = getelementptr inbounds nuw { i64, i64 }, ptr %struct554, i32 0, i32 1, !dbg !208
  store i64 %pos558, ptr %field559, align 8, !dbg !208
  %struct.i64560 = ptrtoint ptr %struct554 to i64, !dbg !208
  %enum.ptr561 = call ptr @Expr.Propagate(i64 %struct.i64560), !dbg !208
  %enum.i64562 = ptrtoint ptr %enum.ptr561 to i64, !dbg !208
  %ret.ptr563 = inttoptr i64 %enum.i64562 to ptr, !dbg !208
  ret ptr %ret.ptr563, !dbg !208

match.next538:                                    ; preds = %match.next480
  %ctor.ptr565 = call ptr @Expr.Fallback(), !dbg !208
  %ctag.ptr566 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr565, i32 0, i32 0, !dbg !208
  %ctag.i8567 = load i8, ptr %ctag.ptr566, align 1, !dbg !208
  %ctag568 = zext i8 %ctag.i8567 to i64, !dbg !208
  %match.cmp569 = icmp eq i64 %tag, %ctag568, !dbg !208
  br i1 %match.cmp569, label %match.arm564, label %match.next570, !dbg !208

match.arm564:                                     ; preds = %match.next538
  %subj.ptr2571 = inttoptr i64 %v.i64 to ptr, !dbg !208
  %pay.ptr572 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2571, i32 0, i32 1, !dbg !208
  %payload573 = load i64, ptr %pay.ptr572, align 8, !dbg !208
  %xm.ptr574 = inttoptr i64 %payload573 to ptr, !dbg !209
  %fget575 = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr574), !dbg !209
  %params576 = load i64, ptr %params, align 8, !dbg !209
  %lifted577 = load i64, ptr %lifted, align 8, !dbg !209
  %async_names578 = load i64, ptr %async_names, align 8, !dbg !209
  %a.ptr579 = inttoptr i64 %fget575 to ptr, !dbg !209
  %a.ptr580 = inttoptr i64 %params576 to ptr, !dbg !209
  %a.ptr581 = inttoptr i64 %lifted577 to ptr, !dbg !209
  %a.ptr582 = inttoptr i64 %async_names578 to ptr, !dbg !209
  %call583 = call ptr @rewrite_expr(ptr %a.ptr579, ptr %a.ptr580, ptr %a.ptr581, ptr %a.ptr582), !dbg !209
  %r.nat584 = ptrtoint ptr %call583 to i64, !dbg !209
  %nx585 = alloca i64, align 8, !dbg !209
  store i64 %r.nat584, ptr %nx585, align 8, !dbg !209
    #dbg_declare(ptr %nx585, !130, !DIExpression(), !210)
  %xm.ptr586 = inttoptr i64 %payload573 to ptr, !dbg !211
  %fget587 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr586), !dbg !211
  %params588 = load i64, ptr %params, align 8, !dbg !211
  %lifted589 = load i64, ptr %lifted, align 8, !dbg !211
  %async_names590 = load i64, ptr %async_names, align 8, !dbg !211
  %a.ptr591 = inttoptr i64 %fget587 to ptr, !dbg !211
  %a.ptr592 = inttoptr i64 %params588 to ptr, !dbg !211
  %a.ptr593 = inttoptr i64 %lifted589 to ptr, !dbg !211
  %a.ptr594 = inttoptr i64 %async_names590 to ptr, !dbg !211
  %call595 = call ptr @rewrite_expr(ptr %a.ptr591, ptr %a.ptr592, ptr %a.ptr593, ptr %a.ptr594), !dbg !211
  %r.nat596 = ptrtoint ptr %call595 to i64, !dbg !211
  %nd = alloca i64, align 8, !dbg !211
  store i64 %r.nat596, ptr %nd, align 8, !dbg !211
    #dbg_declare(ptr %nd, !131, !DIExpression(), !212)
  %struct597 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !213
  %field598 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct597, i32 0, i32 0, !dbg !213
  store i64 %r.nat584, ptr %field598, align 8, !dbg !213
  %s.ptr599 = inttoptr i64 %payload573 to ptr, !dbg !213
  %field600 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr599, i32 0, i32 1, !dbg !213
  %op_pos601 = load i64, ptr %field600, align 8, !dbg !213
  %field602 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct597, i32 0, i32 1, !dbg !213
  store i64 %op_pos601, ptr %field602, align 8, !dbg !213
  %s.ptr603 = inttoptr i64 %payload573 to ptr, !dbg !213
  %field604 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr603, i32 0, i32 2, !dbg !213
  %is_or = load i64, ptr %field604, align 8, !dbg !213
  %field605 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct597, i32 0, i32 2, !dbg !213
  store i64 %is_or, ptr %field605, align 8, !dbg !213
  %field606 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct597, i32 0, i32 3, !dbg !213
  store i64 %r.nat596, ptr %field606, align 8, !dbg !213
  %struct.i64607 = ptrtoint ptr %struct597 to i64, !dbg !213
  %enum.ptr608 = call ptr @Expr.Fallback(i64 %struct.i64607), !dbg !213
  %enum.i64609 = ptrtoint ptr %enum.ptr608 to i64, !dbg !213
  %ret.ptr610 = inttoptr i64 %enum.i64609 to ptr, !dbg !213
  ret ptr %ret.ptr610, !dbg !213

match.next570:                                    ; preds = %match.next538
  %ctor.ptr612 = call ptr @Expr.StructLiteral(), !dbg !213
  %ctag.ptr613 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr612, i32 0, i32 0, !dbg !213
  %ctag.i8614 = load i8, ptr %ctag.ptr613, align 1, !dbg !213
  %ctag615 = zext i8 %ctag.i8614 to i64, !dbg !213
  %match.cmp616 = icmp eq i64 %tag, %ctag615, !dbg !213
  br i1 %match.cmp616, label %match.arm611, label %match.next617, !dbg !213

match.arm611:                                     ; preds = %match.next570
  %subj.ptr2618 = inttoptr i64 %v.i64 to ptr, !dbg !213
  %pay.ptr619 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2618, i32 0, i32 1, !dbg !213
  %payload620 = load i64, ptr %pay.ptr619, align 8, !dbg !213
  %call621 = call i64 @StructLitExpr.__field_get_fields(i64 %payload620), !dbg !214
  %sl_fields = alloca i64, align 8, !dbg !214
  store i64 %call621, ptr %sl_fields, align 8, !dbg !214
    #dbg_declare(ptr %sl_fields, !132, !DIExpression(), !215)
  %new_fields = alloca i64, align 8, !dbg !216
  %call622 = call i64 @List.new(), !dbg !216
  store i64 %call622, ptr %new_fields, align 8, !dbg !216
    #dbg_declare(ptr %new_fields, !133, !DIExpression(), !217)
  %len623 = call i64 @List.len(i64 %call621), !dbg !218
  %__iter_i624 = alloca i64, align 8, !dbg !218
  %fi = alloca i64, align 8, !dbg !218
  store i64 0, ptr %__iter_i624, align 8, !dbg !218
  br label %iter.cond625, !dbg !218

match.next617:                                    ; preds = %match.next570
  %ctor.ptr708 = call ptr @Expr.ArrayLiteral(), !dbg !219
  %ctag.ptr709 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr708, i32 0, i32 0, !dbg !219
  %ctag.i8710 = load i8, ptr %ctag.ptr709, align 1, !dbg !219
  %ctag711 = zext i8 %ctag.i8710 to i64, !dbg !219
  %match.cmp712 = icmp eq i64 %tag, %ctag711, !dbg !219
  br i1 %match.cmp712, label %match.arm707, label %match.next713, !dbg !219

iter.cond625:                                     ; preds = %iter.inc627, %match.arm611
  %i629 = load i64, ptr %__iter_i624, align 8, !dbg !218
  %cmp630 = icmp slt i64 %i629, %len623, !dbg !218
  br i1 %cmp630, label %iter.body626, label %iter.end628, !dbg !218

iter.body626:                                     ; preds = %iter.cond625
  %i.cur631 = load i64, ptr %__iter_i624, align 8, !dbg !218
  %elem632 = call i64 @List.__index(i64 %call621, i64 %i.cur631), !dbg !218
  store i64 %elem632, ptr %fi, align 8, !dbg !218
  %fi633 = load i64, ptr %fi, align 8, !dbg !220
  %call634 = call i64 @FieldInit.__field_get_value(i64 %fi633), !dbg !220
  %fi_val = alloca i64, align 8, !dbg !220
  store i64 %call634, ptr %fi_val, align 8, !dbg !220
    #dbg_declare(ptr %fi_val, !134, !DIExpression(), !221)
  %params635 = load i64, ptr %params, align 8, !dbg !222
  %lifted636 = load i64, ptr %lifted, align 8, !dbg !222
  %async_names637 = load i64, ptr %async_names, align 8, !dbg !222
  %a.ptr638 = inttoptr i64 %call634 to ptr, !dbg !222
  %a.ptr639 = inttoptr i64 %params635 to ptr, !dbg !222
  %a.ptr640 = inttoptr i64 %lifted636 to ptr, !dbg !222
  %a.ptr641 = inttoptr i64 %async_names637 to ptr, !dbg !222
  %call642 = call ptr @rewrite_expr(ptr %a.ptr638, ptr %a.ptr639, ptr %a.ptr640, ptr %a.ptr641), !dbg !222
  %r.nat643 = ptrtoint ptr %call642 to i64, !dbg !222
  %nv = alloca i64, align 8, !dbg !222
  store i64 %r.nat643, ptr %nv, align 8, !dbg !222
    #dbg_declare(ptr %nv, !135, !DIExpression(), !223)
  %new_fields644 = load i64, ptr %new_fields, align 8, !dbg !222
  %struct645 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !222
  %fi646 = load i64, ptr %fi, align 8, !dbg !222
  %call647 = call i64 @FieldInit.__field_get_name(i64 %fi646), !dbg !222
  %field648 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct645, i32 0, i32 0, !dbg !222
  store i64 %call647, ptr %field648, align 8, !dbg !222
  %fi649 = load i64, ptr %fi, align 8, !dbg !222
  %call650 = call i64 @FieldInit.__field_get_pos(i64 %fi649), !dbg !222
  %field651 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct645, i32 0, i32 1, !dbg !222
  store i64 %call650, ptr %field651, align 8, !dbg !222
  %field652 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct645, i32 0, i32 2, !dbg !222
  store i64 %r.nat643, ptr %field652, align 8, !dbg !222
  %struct.i64653 = ptrtoint ptr %struct645 to i64, !dbg !222
  %call654 = call i64 @List.push(i64 %new_fields644, i64 %struct.i64653), !dbg !222
  br label %iter.inc627, !dbg !222

iter.inc627:                                      ; preds = %iter.body626
  %i.inc655 = load i64, ptr %__iter_i624, align 8, !dbg !222
  %i.next656 = add i64 %i.inc655, 1, !dbg !222
  store i64 %i.next656, ptr %__iter_i624, align 8, !dbg !222
  br label %iter.cond625, !dbg !222

iter.end628:                                      ; preds = %iter.cond625
  %new_spread = alloca i64, align 8, !dbg !224
  %etag657 = call i64 @Option.None(), !dbg !224
  store i64 %etag657, ptr %new_spread, align 8, !dbg !224
    #dbg_declare(ptr %new_spread, !136, !DIExpression(), !225)
  %xm.ptr658 = inttoptr i64 %payload620 to ptr, !dbg !224
  %fget659 = call i64 @StructLitExpr.__field_get_spread(ptr %xm.ptr658), !dbg !224
  %match.res660 = alloca i64, align 8, !dbg !224
  store i64 0, ptr %match.res660, align 8, !dbg !224
  %tag661 = and i64 %fget659, 255, !dbg !224
  %tag.val664 = call i64 @Option.Some(), !dbg !224
  %match.cmp665 = icmp eq i64 %tag661, %tag.val664, !dbg !224
  br i1 %match.cmp665, label %match.arm663, label %match.next666, !dbg !224

match.end662:                                     ; preds = %match.arm680, %match.next666, %match.arm663
  %match.val683 = load i64, ptr %match.res660, align 8, !dbg !226
  %struct684 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !219
  %s.ptr685 = inttoptr i64 %payload620 to ptr, !dbg !219
  %field686 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr685, i32 0, i32 0, !dbg !219
  %type_name = load i64, ptr %field686, align 8, !dbg !219
  %field687 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct684, i32 0, i32 0, !dbg !219
  store i64 %type_name, ptr %field687, align 8, !dbg !219
  %s.ptr688 = inttoptr i64 %payload620 to ptr, !dbg !219
  %field689 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr688, i32 0, i32 1, !dbg !219
  %type_pos = load i64, ptr %field689, align 8, !dbg !219
  %field690 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct684, i32 0, i32 1, !dbg !219
  store i64 %type_pos, ptr %field690, align 8, !dbg !219
  %s.ptr691 = inttoptr i64 %payload620 to ptr, !dbg !219
  %field692 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr691, i32 0, i32 2, !dbg !219
  %lb_pos693 = load i64, ptr %field692, align 8, !dbg !219
  %field694 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct684, i32 0, i32 2, !dbg !219
  store i64 %lb_pos693, ptr %field694, align 8, !dbg !219
  %new_fields695 = load i64, ptr %new_fields, align 8, !dbg !219
  %field696 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct684, i32 0, i32 3, !dbg !219
  store i64 %new_fields695, ptr %field696, align 8, !dbg !219
  %new_spread697 = load i64, ptr %new_spread, align 8, !dbg !219
  %field698 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct684, i32 0, i32 4, !dbg !219
  store i64 %new_spread697, ptr %field698, align 8, !dbg !219
  %s.ptr699 = inttoptr i64 %payload620 to ptr, !dbg !219
  %field700 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr699, i32 0, i32 5, !dbg !219
  %rb_pos701 = load i64, ptr %field700, align 8, !dbg !219
  %field702 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct684, i32 0, i32 5, !dbg !219
  store i64 %rb_pos701, ptr %field702, align 8, !dbg !219
  %struct.i64703 = ptrtoint ptr %struct684 to i64, !dbg !219
  %enum.ptr704 = call ptr @Expr.StructLiteral(i64 %struct.i64703), !dbg !219
  %enum.i64705 = ptrtoint ptr %enum.ptr704 to i64, !dbg !219
  %ret.ptr706 = inttoptr i64 %enum.i64705 to ptr, !dbg !219
  ret ptr %ret.ptr706, !dbg !219

match.arm663:                                     ; preds = %iter.end628
  %payload667 = ashr i64 %fget659, 8, !dbg !224
  %tag668 = call i64 @Option.Some(), !dbg !226
  %params669 = load i64, ptr %params, align 8, !dbg !226
  %lifted670 = load i64, ptr %lifted, align 8, !dbg !226
  %async_names671 = load i64, ptr %async_names, align 8, !dbg !226
  %a.ptr672 = inttoptr i64 %payload667 to ptr, !dbg !226
  %a.ptr673 = inttoptr i64 %params669 to ptr, !dbg !226
  %a.ptr674 = inttoptr i64 %lifted670 to ptr, !dbg !226
  %a.ptr675 = inttoptr i64 %async_names671 to ptr, !dbg !226
  %call676 = call ptr @rewrite_expr(ptr %a.ptr672, ptr %a.ptr673, ptr %a.ptr674, ptr %a.ptr675), !dbg !226
  %r.nat677 = ptrtoint ptr %call676 to i64, !dbg !226
  %shl678 = shl i64 %r.nat677, 8, !dbg !226
  %enum679 = or i64 %shl678, %tag668, !dbg !226
  store i64 %enum679, ptr %new_spread, align 8, !dbg !226
  store i64 %enum679, ptr %match.res660, align 8, !dbg !226
  br label %match.end662, !dbg !226

match.next666:                                    ; preds = %iter.end628
  %tag.val681 = call i64 @Option.None(), !dbg !226
  %match.cmp682 = icmp eq i64 %tag661, %tag.val681, !dbg !226
  br i1 %match.cmp682, label %match.arm680, label %match.end662, !dbg !226

match.arm680:                                     ; preds = %match.next666
  br label %match.end662, !dbg !226

match.arm707:                                     ; preds = %match.next617
  %subj.ptr2714 = inttoptr i64 %v.i64 to ptr, !dbg !219
  %pay.ptr715 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2714, i32 0, i32 1, !dbg !219
  %payload716 = load i64, ptr %pay.ptr715, align 8, !dbg !219
  %new_elems = alloca i64, align 8, !dbg !227
  %call717 = call i64 @List.new(), !dbg !227
  store i64 %call717, ptr %new_elems, align 8, !dbg !227
    #dbg_declare(ptr %new_elems, !137, !DIExpression(), !228)
  %xm.ptr718 = inttoptr i64 %payload716 to ptr, !dbg !229
  %fget719 = call i64 @ArrayLitExpr.__field_get_elems(ptr %xm.ptr718), !dbg !229
  %len720 = call i64 @List.len(i64 %fget719), !dbg !229
  %__iter_i721 = alloca i64, align 8, !dbg !229
  %el = alloca i64, align 8, !dbg !229
  store i64 0, ptr %__iter_i721, align 8, !dbg !229
  br label %iter.cond722, !dbg !229

match.next713:                                    ; preds = %match.next617
  %ctor.ptr760 = call ptr @Expr.If(), !dbg !230
  %ctag.ptr761 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr760, i32 0, i32 0, !dbg !230
  %ctag.i8762 = load i8, ptr %ctag.ptr761, align 1, !dbg !230
  %ctag763 = zext i8 %ctag.i8762 to i64, !dbg !230
  %match.cmp764 = icmp eq i64 %tag, %ctag763, !dbg !230
  br i1 %match.cmp764, label %match.arm759, label %match.next765, !dbg !230

iter.cond722:                                     ; preds = %iter.inc724, %match.arm707
  %i726 = load i64, ptr %__iter_i721, align 8, !dbg !229
  %cmp727 = icmp slt i64 %i726, %len720, !dbg !229
  br i1 %cmp727, label %iter.body723, label %iter.end725, !dbg !229

iter.body723:                                     ; preds = %iter.cond722
  %i.cur728 = load i64, ptr %__iter_i721, align 8, !dbg !229
  %elem729 = call i64 @List.__index(i64 %fget719, i64 %i.cur728), !dbg !229
  store i64 %elem729, ptr %el, align 8, !dbg !229
  %new_elems730 = load i64, ptr %new_elems, align 8, !dbg !229
  %el731 = load i64, ptr %el, align 8, !dbg !229
  %params732 = load i64, ptr %params, align 8, !dbg !229
  %lifted733 = load i64, ptr %lifted, align 8, !dbg !229
  %async_names734 = load i64, ptr %async_names, align 8, !dbg !229
  %a.ptr735 = inttoptr i64 %el731 to ptr, !dbg !229
  %a.ptr736 = inttoptr i64 %params732 to ptr, !dbg !229
  %a.ptr737 = inttoptr i64 %lifted733 to ptr, !dbg !229
  %a.ptr738 = inttoptr i64 %async_names734 to ptr, !dbg !229
  %call739 = call ptr @rewrite_expr(ptr %a.ptr735, ptr %a.ptr736, ptr %a.ptr737, ptr %a.ptr738), !dbg !229
  %r.nat740 = ptrtoint ptr %call739 to i64, !dbg !229
  %call741 = call i64 @List.push(i64 %new_elems730, i64 %r.nat740), !dbg !229
  br label %iter.inc724, !dbg !229

iter.inc724:                                      ; preds = %iter.body723
  %i.inc742 = load i64, ptr %__iter_i721, align 8, !dbg !229
  %i.next743 = add i64 %i.inc742, 1, !dbg !229
  store i64 %i.next743, ptr %__iter_i721, align 8, !dbg !229
  br label %iter.cond722, !dbg !229

iter.end725:                                      ; preds = %iter.cond722
  %struct744 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !230
  %s.ptr745 = inttoptr i64 %payload716 to ptr, !dbg !230
  %field746 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr745, i32 0, i32 0, !dbg !230
  %lb_pos747 = load i64, ptr %field746, align 8, !dbg !230
  %field748 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct744, i32 0, i32 0, !dbg !230
  store i64 %lb_pos747, ptr %field748, align 8, !dbg !230
  %new_elems749 = load i64, ptr %new_elems, align 8, !dbg !230
  %field750 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct744, i32 0, i32 1, !dbg !230
  store i64 %new_elems749, ptr %field750, align 8, !dbg !230
  %s.ptr751 = inttoptr i64 %payload716 to ptr, !dbg !230
  %field752 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr751, i32 0, i32 2, !dbg !230
  %rb_pos753 = load i64, ptr %field752, align 8, !dbg !230
  %field754 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct744, i32 0, i32 2, !dbg !230
  store i64 %rb_pos753, ptr %field754, align 8, !dbg !230
  %struct.i64755 = ptrtoint ptr %struct744 to i64, !dbg !230
  %enum.ptr756 = call ptr @Expr.ArrayLiteral(i64 %struct.i64755), !dbg !230
  %enum.i64757 = ptrtoint ptr %enum.ptr756 to i64, !dbg !230
  %ret.ptr758 = inttoptr i64 %enum.i64757 to ptr, !dbg !230
  ret ptr %ret.ptr758, !dbg !230

match.arm759:                                     ; preds = %match.next713
  %subj.ptr2766 = inttoptr i64 %v.i64 to ptr, !dbg !230
  %pay.ptr767 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2766, i32 0, i32 1, !dbg !230
  %payload768 = load i64, ptr %pay.ptr767, align 8, !dbg !230
  %xm.ptr769 = inttoptr i64 %payload768 to ptr, !dbg !231
  %fget770 = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr769), !dbg !231
  %params771 = load i64, ptr %params, align 8, !dbg !231
  %lifted772 = load i64, ptr %lifted, align 8, !dbg !231
  %async_names773 = load i64, ptr %async_names, align 8, !dbg !231
  %a.ptr774 = inttoptr i64 %fget770 to ptr, !dbg !231
  %a.ptr775 = inttoptr i64 %params771 to ptr, !dbg !231
  %a.ptr776 = inttoptr i64 %lifted772 to ptr, !dbg !231
  %a.ptr777 = inttoptr i64 %async_names773 to ptr, !dbg !231
  %call778 = call ptr @rewrite_expr(ptr %a.ptr774, ptr %a.ptr775, ptr %a.ptr776, ptr %a.ptr777), !dbg !231
  %r.nat779 = ptrtoint ptr %call778 to i64, !dbg !231
  %nc = alloca i64, align 8, !dbg !231
  store i64 %r.nat779, ptr %nc, align 8, !dbg !231
    #dbg_declare(ptr %nc, !138, !DIExpression(), !232)
  %xm.ptr780 = inttoptr i64 %payload768 to ptr, !dbg !233
  %fget781 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr780), !dbg !233
  %params782 = load i64, ptr %params, align 8, !dbg !233
  %lifted783 = load i64, ptr %lifted, align 8, !dbg !233
  %async_names784 = load i64, ptr %async_names, align 8, !dbg !233
  %a.ptr785 = inttoptr i64 %fget781 to ptr, !dbg !233
  %a.ptr786 = inttoptr i64 %params782 to ptr, !dbg !233
  %a.ptr787 = inttoptr i64 %lifted783 to ptr, !dbg !233
  %a.ptr788 = inttoptr i64 %async_names784 to ptr, !dbg !233
  %call789 = call i64 @rewrite_block(ptr %a.ptr785, ptr %a.ptr786, ptr %a.ptr787, ptr %a.ptr788), !dbg !233
  %nb = alloca i64, align 8, !dbg !233
  store i64 %call789, ptr %nb, align 8, !dbg !233
    #dbg_declare(ptr %nb, !139, !DIExpression(), !234)
  %new_else = alloca i64, align 8, !dbg !235
  %etag790 = call i64 @Option.None(), !dbg !235
  store i64 %etag790, ptr %new_else, align 8, !dbg !235
    #dbg_declare(ptr %new_else, !140, !DIExpression(), !236)
  %xm.ptr791 = inttoptr i64 %payload768 to ptr, !dbg !235
  %fget792 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr791), !dbg !235
  %match.res793 = alloca i64, align 8, !dbg !235
  store i64 0, ptr %match.res793, align 8, !dbg !235
  %tag794 = and i64 %fget792, 255, !dbg !235
  %tag.val797 = call i64 @Option.Some(), !dbg !235
  %match.cmp798 = icmp eq i64 %tag794, %tag.val797, !dbg !235
  br i1 %match.cmp798, label %match.arm796, label %match.next799, !dbg !235

match.next765:                                    ; preds = %match.next713
  %ctor.ptr831 = call ptr @Expr.Match(), !dbg !237
  %ctag.ptr832 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr831, i32 0, i32 0, !dbg !237
  %ctag.i8833 = load i8, ptr %ctag.ptr832, align 1, !dbg !237
  %ctag834 = zext i8 %ctag.i8833 to i64, !dbg !237
  %match.cmp835 = icmp eq i64 %tag, %ctag834, !dbg !237
  br i1 %match.cmp835, label %match.arm830, label %match.next836, !dbg !237

match.end795:                                     ; preds = %match.arm813, %match.next799, %match.arm796
  %match.val816 = load i64, ptr %match.res793, align 8, !dbg !238
  %struct817 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !237
  %s.ptr818 = inttoptr i64 %payload768 to ptr, !dbg !237
  %field819 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr818, i32 0, i32 0, !dbg !237
  %pos820 = load i64, ptr %field819, align 8, !dbg !237
  %field821 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct817, i32 0, i32 0, !dbg !237
  store i64 %pos820, ptr %field821, align 8, !dbg !237
  %field822 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct817, i32 0, i32 1, !dbg !237
  store i64 %r.nat779, ptr %field822, align 8, !dbg !237
  %field823 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct817, i32 0, i32 2, !dbg !237
  store i64 %call789, ptr %field823, align 8, !dbg !237
  %new_else824 = load i64, ptr %new_else, align 8, !dbg !237
  %field825 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct817, i32 0, i32 3, !dbg !237
  store i64 %new_else824, ptr %field825, align 8, !dbg !237
  %struct.i64826 = ptrtoint ptr %struct817 to i64, !dbg !237
  %enum.ptr827 = call ptr @Expr.If(i64 %struct.i64826), !dbg !237
  %enum.i64828 = ptrtoint ptr %enum.ptr827 to i64, !dbg !237
  %ret.ptr829 = inttoptr i64 %enum.i64828 to ptr, !dbg !237
  ret ptr %ret.ptr829, !dbg !237

match.arm796:                                     ; preds = %match.arm759
  %payload800 = ashr i64 %fget792, 8, !dbg !235
  %tag801 = call i64 @Option.Some(), !dbg !238
  %params802 = load i64, ptr %params, align 8, !dbg !238
  %lifted803 = load i64, ptr %lifted, align 8, !dbg !238
  %async_names804 = load i64, ptr %async_names, align 8, !dbg !238
  %a.ptr805 = inttoptr i64 %payload800 to ptr, !dbg !238
  %a.ptr806 = inttoptr i64 %params802 to ptr, !dbg !238
  %a.ptr807 = inttoptr i64 %lifted803 to ptr, !dbg !238
  %a.ptr808 = inttoptr i64 %async_names804 to ptr, !dbg !238
  %call809 = call ptr @rewrite_expr(ptr %a.ptr805, ptr %a.ptr806, ptr %a.ptr807, ptr %a.ptr808), !dbg !238
  %r.nat810 = ptrtoint ptr %call809 to i64, !dbg !238
  %shl811 = shl i64 %r.nat810, 8, !dbg !238
  %enum812 = or i64 %shl811, %tag801, !dbg !238
  store i64 %enum812, ptr %new_else, align 8, !dbg !238
  store i64 %enum812, ptr %match.res793, align 8, !dbg !238
  br label %match.end795, !dbg !238

match.next799:                                    ; preds = %match.arm759
  %tag.val814 = call i64 @Option.None(), !dbg !238
  %match.cmp815 = icmp eq i64 %tag794, %tag.val814, !dbg !238
  br i1 %match.cmp815, label %match.arm813, label %match.end795, !dbg !238

match.arm813:                                     ; preds = %match.next799
  br label %match.end795, !dbg !238

match.arm830:                                     ; preds = %match.next765
  %subj.ptr2837 = inttoptr i64 %v.i64 to ptr, !dbg !237
  %pay.ptr838 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2837, i32 0, i32 1, !dbg !237
  %payload839 = load i64, ptr %pay.ptr838, align 8, !dbg !237
  %xm.ptr840 = inttoptr i64 %payload839 to ptr, !dbg !239
  %fget841 = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr840), !dbg !239
  %params842 = load i64, ptr %params, align 8, !dbg !239
  %lifted843 = load i64, ptr %lifted, align 8, !dbg !239
  %async_names844 = load i64, ptr %async_names, align 8, !dbg !239
  %a.ptr845 = inttoptr i64 %fget841 to ptr, !dbg !239
  %a.ptr846 = inttoptr i64 %params842 to ptr, !dbg !239
  %a.ptr847 = inttoptr i64 %lifted843 to ptr, !dbg !239
  %a.ptr848 = inttoptr i64 %async_names844 to ptr, !dbg !239
  %call849 = call ptr @rewrite_expr(ptr %a.ptr845, ptr %a.ptr846, ptr %a.ptr847, ptr %a.ptr848), !dbg !239
  %r.nat850 = ptrtoint ptr %call849 to i64, !dbg !239
  %nsub = alloca i64, align 8, !dbg !239
  store i64 %r.nat850, ptr %nsub, align 8, !dbg !239
    #dbg_declare(ptr %nsub, !141, !DIExpression(), !240)
  %new_arms = alloca i64, align 8, !dbg !241
  %call851 = call i64 @List.new(), !dbg !241
  store i64 %call851, ptr %new_arms, align 8, !dbg !241
    #dbg_declare(ptr %new_arms, !142, !DIExpression(), !242)
  %xm.ptr852 = inttoptr i64 %payload839 to ptr, !dbg !243
  %fget853 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr852), !dbg !243
  %len854 = call i64 @List.len(i64 %fget853), !dbg !243
  %__iter_i855 = alloca i64, align 8, !dbg !243
  %arm = alloca i64, align 8, !dbg !243
  store i64 0, ptr %__iter_i855, align 8, !dbg !243
  br label %iter.cond856, !dbg !243

match.next836:                                    ; preds = %match.next765
  %ctor.ptr909 = call ptr @Expr.Block(), !dbg !244
  %ctag.ptr910 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr909, i32 0, i32 0, !dbg !244
  %ctag.i8911 = load i8, ptr %ctag.ptr910, align 1, !dbg !244
  %ctag912 = zext i8 %ctag.i8911 to i64, !dbg !244
  %match.cmp913 = icmp eq i64 %tag, %ctag912, !dbg !244
  br i1 %match.cmp913, label %match.arm908, label %match.next914, !dbg !244

iter.cond856:                                     ; preds = %iter.inc858, %match.arm830
  %i860 = load i64, ptr %__iter_i855, align 8, !dbg !243
  %cmp861 = icmp slt i64 %i860, %len854, !dbg !243
  br i1 %cmp861, label %iter.body857, label %iter.end859, !dbg !243

iter.body857:                                     ; preds = %iter.cond856
  %i.cur862 = load i64, ptr %__iter_i855, align 8, !dbg !243
  %elem863 = call i64 @List.__index(i64 %fget853, i64 %i.cur862), !dbg !243
  store i64 %elem863, ptr %arm, align 8, !dbg !243
  %call864 = call i64 @List.new(), !dbg !245
  %empty = alloca i64, align 8, !dbg !245
  store i64 %call864, ptr %empty, align 8, !dbg !245
    #dbg_declare(ptr %empty, !143, !DIExpression(), !246)
  %arm865 = load i64, ptr %arm, align 8, !dbg !247
  %call866 = call i64 @MatchArm.__field_get_pattern(i64 %arm865), !dbg !247
  %arm_pat = alloca i64, align 8, !dbg !247
  store i64 %call866, ptr %arm_pat, align 8, !dbg !247
    #dbg_declare(ptr %arm_pat, !144, !DIExpression(), !248)
  %arm867 = load i64, ptr %arm, align 8, !dbg !249
  %call868 = call i64 @MatchArm.__field_get_body(i64 %arm867), !dbg !249
  %arm_body = alloca i64, align 8, !dbg !249
  store i64 %call868, ptr %arm_body, align 8, !dbg !249
    #dbg_declare(ptr %arm_body, !145, !DIExpression(), !250)
  %arm869 = load i64, ptr %arm, align 8, !dbg !251
  %call870 = call i64 @MatchArm.__field_get_arrow_pos(i64 %arm869), !dbg !251
  %arm_arrow = alloca i64, align 8, !dbg !251
  store i64 %call870, ptr %arm_arrow, align 8, !dbg !251
    #dbg_declare(ptr %arm_arrow, !146, !DIExpression(), !252)
  %async_names871 = load i64, ptr %async_names, align 8, !dbg !253
  %a.ptr872 = inttoptr i64 %call866 to ptr, !dbg !253
  %a.ptr873 = inttoptr i64 %call864 to ptr, !dbg !253
  %a.ptr874 = inttoptr i64 %call864 to ptr, !dbg !253
  %a.ptr875 = inttoptr i64 %async_names871 to ptr, !dbg !253
  %call876 = call ptr @rewrite_expr(ptr %a.ptr872, ptr %a.ptr873, ptr %a.ptr874, ptr %a.ptr875), !dbg !253
  %r.nat877 = ptrtoint ptr %call876 to i64, !dbg !253
  %npat = alloca i64, align 8, !dbg !253
  store i64 %r.nat877, ptr %npat, align 8, !dbg !253
    #dbg_declare(ptr %npat, !147, !DIExpression(), !254)
  %params878 = load i64, ptr %params, align 8, !dbg !255
  %lifted879 = load i64, ptr %lifted, align 8, !dbg !255
  %async_names880 = load i64, ptr %async_names, align 8, !dbg !255
  %a.ptr881 = inttoptr i64 %call868 to ptr, !dbg !255
  %a.ptr882 = inttoptr i64 %params878 to ptr, !dbg !255
  %a.ptr883 = inttoptr i64 %lifted879 to ptr, !dbg !255
  %a.ptr884 = inttoptr i64 %async_names880 to ptr, !dbg !255
  %call885 = call ptr @rewrite_expr(ptr %a.ptr881, ptr %a.ptr882, ptr %a.ptr883, ptr %a.ptr884), !dbg !255
  %r.nat886 = ptrtoint ptr %call885 to i64, !dbg !255
  %nbody = alloca i64, align 8, !dbg !255
  store i64 %r.nat886, ptr %nbody, align 8, !dbg !255
    #dbg_declare(ptr %nbody, !148, !DIExpression(), !256)
  %new_arms887 = load i64, ptr %new_arms, align 8, !dbg !255
  %struct888 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !255
  %field889 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct888, i32 0, i32 0, !dbg !255
  store i64 %r.nat877, ptr %field889, align 8, !dbg !255
  %field890 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct888, i32 0, i32 1, !dbg !255
  store i64 %call870, ptr %field890, align 8, !dbg !255
  %field891 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct888, i32 0, i32 2, !dbg !255
  store i64 %r.nat886, ptr %field891, align 8, !dbg !255
  %struct.i64892 = ptrtoint ptr %struct888 to i64, !dbg !255
  %call893 = call i64 @List.push(i64 %new_arms887, i64 %struct.i64892), !dbg !255
  br label %iter.inc858, !dbg !255

iter.inc858:                                      ; preds = %iter.body857
  %i.inc894 = load i64, ptr %__iter_i855, align 8, !dbg !255
  %i.next895 = add i64 %i.inc894, 1, !dbg !255
  store i64 %i.next895, ptr %__iter_i855, align 8, !dbg !255
  br label %iter.cond856, !dbg !255

iter.end859:                                      ; preds = %iter.cond856
  %struct896 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !244
  %s.ptr897 = inttoptr i64 %payload839 to ptr, !dbg !244
  %field898 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr897, i32 0, i32 0, !dbg !244
  %pos899 = load i64, ptr %field898, align 8, !dbg !244
  %field900 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct896, i32 0, i32 0, !dbg !244
  store i64 %pos899, ptr %field900, align 8, !dbg !244
  %field901 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct896, i32 0, i32 1, !dbg !244
  store i64 %r.nat850, ptr %field901, align 8, !dbg !244
  %new_arms902 = load i64, ptr %new_arms, align 8, !dbg !244
  %field903 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct896, i32 0, i32 2, !dbg !244
  store i64 %new_arms902, ptr %field903, align 8, !dbg !244
  %struct.i64904 = ptrtoint ptr %struct896 to i64, !dbg !244
  %enum.ptr905 = call ptr @Expr.Match(i64 %struct.i64904), !dbg !244
  %enum.i64906 = ptrtoint ptr %enum.ptr905 to i64, !dbg !244
  %ret.ptr907 = inttoptr i64 %enum.i64906 to ptr, !dbg !244
  ret ptr %ret.ptr907, !dbg !244

match.arm908:                                     ; preds = %match.next836
  %subj.ptr2915 = inttoptr i64 %v.i64 to ptr, !dbg !244
  %pay.ptr916 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2915, i32 0, i32 1, !dbg !244
  %payload917 = load i64, ptr %pay.ptr916, align 8, !dbg !244
  %params918 = load i64, ptr %params, align 8, !dbg !257
  %lifted919 = load i64, ptr %lifted, align 8, !dbg !257
  %async_names920 = load i64, ptr %async_names, align 8, !dbg !257
  %a.ptr921 = inttoptr i64 %payload917 to ptr, !dbg !257
  %a.ptr922 = inttoptr i64 %params918 to ptr, !dbg !257
  %a.ptr923 = inttoptr i64 %lifted919 to ptr, !dbg !257
  %a.ptr924 = inttoptr i64 %async_names920 to ptr, !dbg !257
  %call925 = call i64 @rewrite_block(ptr %a.ptr921, ptr %a.ptr922, ptr %a.ptr923, ptr %a.ptr924), !dbg !257
  %nb926 = alloca i64, align 8, !dbg !257
  store i64 %call925, ptr %nb926, align 8, !dbg !257
    #dbg_declare(ptr %nb926, !149, !DIExpression(), !258)
  %enum.ptr927 = call ptr @Expr.Block(i64 %call925), !dbg !259
  %enum.i64928 = ptrtoint ptr %enum.ptr927 to i64, !dbg !259
  %ret.ptr929 = inttoptr i64 %enum.i64928 to ptr, !dbg !259
  ret ptr %ret.ptr929, !dbg !259

match.next914:                                    ; preds = %match.next836
  %ctor.ptr931 = call ptr @Expr.Range(), !dbg !259
  %ctag.ptr932 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr931, i32 0, i32 0, !dbg !259
  %ctag.i8933 = load i8, ptr %ctag.ptr932, align 1, !dbg !259
  %ctag934 = zext i8 %ctag.i8933 to i64, !dbg !259
  %match.cmp935 = icmp eq i64 %tag, %ctag934, !dbg !259
  br i1 %match.cmp935, label %match.arm930, label %match.next936, !dbg !259

match.arm930:                                     ; preds = %match.next914
  %subj.ptr2937 = inttoptr i64 %v.i64 to ptr, !dbg !259
  %pay.ptr938 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2937, i32 0, i32 1, !dbg !259
  %payload939 = load i64, ptr %pay.ptr938, align 8, !dbg !259
  %xm.ptr940 = inttoptr i64 %payload939 to ptr, !dbg !260
  %fget941 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr940), !dbg !260
  %params942 = load i64, ptr %params, align 8, !dbg !260
  %lifted943 = load i64, ptr %lifted, align 8, !dbg !260
  %async_names944 = load i64, ptr %async_names, align 8, !dbg !260
  %a.ptr945 = inttoptr i64 %fget941 to ptr, !dbg !260
  %a.ptr946 = inttoptr i64 %params942 to ptr, !dbg !260
  %a.ptr947 = inttoptr i64 %lifted943 to ptr, !dbg !260
  %a.ptr948 = inttoptr i64 %async_names944 to ptr, !dbg !260
  %call949 = call ptr @rewrite_expr(ptr %a.ptr945, ptr %a.ptr946, ptr %a.ptr947, ptr %a.ptr948), !dbg !260
  %r.nat950 = ptrtoint ptr %call949 to i64, !dbg !260
  %ns = alloca i64, align 8, !dbg !260
  store i64 %r.nat950, ptr %ns, align 8, !dbg !260
    #dbg_declare(ptr %ns, !150, !DIExpression(), !261)
  %xm.ptr951 = inttoptr i64 %payload939 to ptr, !dbg !262
  %fget952 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr951), !dbg !262
  %params953 = load i64, ptr %params, align 8, !dbg !262
  %lifted954 = load i64, ptr %lifted, align 8, !dbg !262
  %async_names955 = load i64, ptr %async_names, align 8, !dbg !262
  %a.ptr956 = inttoptr i64 %fget952 to ptr, !dbg !262
  %a.ptr957 = inttoptr i64 %params953 to ptr, !dbg !262
  %a.ptr958 = inttoptr i64 %lifted954 to ptr, !dbg !262
  %a.ptr959 = inttoptr i64 %async_names955 to ptr, !dbg !262
  %call960 = call ptr @rewrite_expr(ptr %a.ptr956, ptr %a.ptr957, ptr %a.ptr958, ptr %a.ptr959), !dbg !262
  %r.nat961 = ptrtoint ptr %call960 to i64, !dbg !262
  %ne = alloca i64, align 8, !dbg !262
  store i64 %r.nat961, ptr %ne, align 8, !dbg !262
    #dbg_declare(ptr %ne, !151, !DIExpression(), !263)
  %call962 = call i64 @RangeExpr.__field_get_inclusive(i64 %payload939), !dbg !264
  %rinc = alloca i64, align 8, !dbg !264
  store i64 %call962, ptr %rinc, align 8, !dbg !264
    #dbg_declare(ptr %rinc, !152, !DIExpression(), !265)
  %struct963 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !266
  %field964 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct963, i32 0, i32 0, !dbg !266
  store i64 %r.nat950, ptr %field964, align 8, !dbg !266
  %s.ptr965 = inttoptr i64 %payload939 to ptr, !dbg !266
  %field966 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr965, i32 0, i32 1, !dbg !266
  %pos967 = load i64, ptr %field966, align 8, !dbg !266
  %field968 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct963, i32 0, i32 1, !dbg !266
  store i64 %pos967, ptr %field968, align 8, !dbg !266
  %field969 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct963, i32 0, i32 2, !dbg !266
  store i64 %call962, ptr %field969, align 8, !dbg !266
  %field970 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct963, i32 0, i32 3, !dbg !266
  store i64 %r.nat961, ptr %field970, align 8, !dbg !266
  %struct.i64971 = ptrtoint ptr %struct963 to i64, !dbg !266
  %enum.ptr972 = call ptr @Expr.Range(i64 %struct.i64971), !dbg !266
  %enum.i64973 = ptrtoint ptr %enum.ptr972 to i64, !dbg !266
  %ret.ptr974 = inttoptr i64 %enum.i64973 to ptr, !dbg !266
  ret ptr %ret.ptr974, !dbg !266

match.next936:                                    ; preds = %match.next914
  %ctor.ptr976 = call ptr @Expr.Closure(), !dbg !266
  %ctag.ptr977 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr976, i32 0, i32 0, !dbg !266
  %ctag.i8978 = load i8, ptr %ctag.ptr977, align 1, !dbg !266
  %ctag979 = zext i8 %ctag.i8978 to i64, !dbg !266
  %match.cmp980 = icmp eq i64 %tag, %ctag979, !dbg !266
  br i1 %match.cmp980, label %match.arm975, label %match.next981, !dbg !266

match.arm975:                                     ; preds = %match.next936
  %subj.ptr2982 = inttoptr i64 %v.i64 to ptr, !dbg !266
  %pay.ptr983 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2982, i32 0, i32 1, !dbg !266
  %payload984 = load i64, ptr %pay.ptr983, align 8, !dbg !266
  %xm.ptr985 = inttoptr i64 %payload984 to ptr, !dbg !267
  %fget986 = call i64 @ClosureExpr.__field_get_body(ptr %xm.ptr985), !dbg !267
  %params987 = load i64, ptr %params, align 8, !dbg !267
  %lifted988 = load i64, ptr %lifted, align 8, !dbg !267
  %async_names989 = load i64, ptr %async_names, align 8, !dbg !267
  %a.ptr990 = inttoptr i64 %fget986 to ptr, !dbg !267
  %a.ptr991 = inttoptr i64 %params987 to ptr, !dbg !267
  %a.ptr992 = inttoptr i64 %lifted988 to ptr, !dbg !267
  %a.ptr993 = inttoptr i64 %async_names989 to ptr, !dbg !267
  %call994 = call ptr @rewrite_expr(ptr %a.ptr990, ptr %a.ptr991, ptr %a.ptr992, ptr %a.ptr993), !dbg !267
  %r.nat995 = ptrtoint ptr %call994 to i64, !dbg !267
  %nbody996 = alloca i64, align 8, !dbg !267
  store i64 %r.nat995, ptr %nbody996, align 8, !dbg !267
    #dbg_declare(ptr %nbody996, !153, !DIExpression(), !268)
  %struct997 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !269
  %s.ptr998 = inttoptr i64 %payload984 to ptr, !dbg !269
  %field999 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr998, i32 0, i32 0, !dbg !269
  %pos1000 = load i64, ptr %field999, align 8, !dbg !269
  %field1001 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct997, i32 0, i32 0, !dbg !269
  store i64 %pos1000, ptr %field1001, align 8, !dbg !269
  %s.ptr1002 = inttoptr i64 %payload984 to ptr, !dbg !269
  %field1003 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr1002, i32 0, i32 1, !dbg !269
  %params1004 = load i64, ptr %field1003, align 8, !dbg !269
  %field1005 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct997, i32 0, i32 1, !dbg !269
  store i64 %params1004, ptr %field1005, align 8, !dbg !269
  %s.ptr1006 = inttoptr i64 %payload984 to ptr, !dbg !269
  %field1007 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr1006, i32 0, i32 2, !dbg !269
  %ret_type = load i64, ptr %field1007, align 8, !dbg !269
  %field1008 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct997, i32 0, i32 2, !dbg !269
  store i64 %ret_type, ptr %field1008, align 8, !dbg !269
  %field1009 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct997, i32 0, i32 3, !dbg !269
  store i64 %r.nat995, ptr %field1009, align 8, !dbg !269
  %struct.i641010 = ptrtoint ptr %struct997 to i64, !dbg !269
  %enum.ptr1011 = call ptr @Expr.Closure(i64 %struct.i641010), !dbg !269
  %enum.i641012 = ptrtoint ptr %enum.ptr1011 to i64, !dbg !269
  %ret.ptr1013 = inttoptr i64 %enum.i641012 to ptr, !dbg !269
  ret ptr %ret.ptr1013, !dbg !269

match.next981:                                    ; preds = %match.next936
  %ctor.ptr1015 = call ptr @Expr.Spread(), !dbg !269
  %ctag.ptr1016 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1015, i32 0, i32 0, !dbg !269
  %ctag.i81017 = load i8, ptr %ctag.ptr1016, align 1, !dbg !269
  %ctag1018 = zext i8 %ctag.i81017 to i64, !dbg !269
  %match.cmp1019 = icmp eq i64 %tag, %ctag1018, !dbg !269
  br i1 %match.cmp1019, label %match.arm1014, label %match.next1020, !dbg !269

match.arm1014:                                    ; preds = %match.next981
  %subj.ptr21021 = inttoptr i64 %v.i64 to ptr, !dbg !269
  %pay.ptr1022 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21021, i32 0, i32 1, !dbg !269
  %payload1023 = load i64, ptr %pay.ptr1022, align 8, !dbg !269
  %xm.ptr1024 = inttoptr i64 %payload1023 to ptr, !dbg !270
  %fget1025 = call i64 @SpreadExpr.__field_get_x(ptr %xm.ptr1024), !dbg !270
  %params1026 = load i64, ptr %params, align 8, !dbg !270
  %lifted1027 = load i64, ptr %lifted, align 8, !dbg !270
  %async_names1028 = load i64, ptr %async_names, align 8, !dbg !270
  %a.ptr1029 = inttoptr i64 %fget1025 to ptr, !dbg !270
  %a.ptr1030 = inttoptr i64 %params1026 to ptr, !dbg !270
  %a.ptr1031 = inttoptr i64 %lifted1027 to ptr, !dbg !270
  %a.ptr1032 = inttoptr i64 %async_names1028 to ptr, !dbg !270
  %call1033 = call ptr @rewrite_expr(ptr %a.ptr1029, ptr %a.ptr1030, ptr %a.ptr1031, ptr %a.ptr1032), !dbg !270
  %r.nat1034 = ptrtoint ptr %call1033 to i64, !dbg !270
  %nx1035 = alloca i64, align 8, !dbg !270
  store i64 %r.nat1034, ptr %nx1035, align 8, !dbg !270
    #dbg_declare(ptr %nx1035, !154, !DIExpression(), !271)
  %struct1036 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !272
  %s.ptr1037 = inttoptr i64 %payload1023 to ptr, !dbg !272
  %field1038 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr1037, i32 0, i32 0, !dbg !272
  %pos1039 = load i64, ptr %field1038, align 8, !dbg !272
  %field1040 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1036, i32 0, i32 0, !dbg !272
  store i64 %pos1039, ptr %field1040, align 8, !dbg !272
  %field1041 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1036, i32 0, i32 1, !dbg !272
  store i64 %r.nat1034, ptr %field1041, align 8, !dbg !272
  %struct.i641042 = ptrtoint ptr %struct1036 to i64, !dbg !272
  %enum.ptr1043 = call ptr @Expr.Spread(i64 %struct.i641042), !dbg !272
  %enum.i641044 = ptrtoint ptr %enum.ptr1043 to i64, !dbg !272
  %ret.ptr1045 = inttoptr i64 %enum.i641044 to ptr, !dbg !272
  ret ptr %ret.ptr1045, !dbg !272

match.next1020:                                   ; preds = %match.next981
  %ctor.ptr1047 = call ptr @Expr.Unsafe(), !dbg !272
  %ctag.ptr1048 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1047, i32 0, i32 0, !dbg !272
  %ctag.i81049 = load i8, ptr %ctag.ptr1048, align 1, !dbg !272
  %ctag1050 = zext i8 %ctag.i81049 to i64, !dbg !272
  %match.cmp1051 = icmp eq i64 %tag, %ctag1050, !dbg !272
  br i1 %match.cmp1051, label %match.arm1046, label %match.next1052, !dbg !272

match.arm1046:                                    ; preds = %match.next1020
  %subj.ptr21053 = inttoptr i64 %v.i64 to ptr, !dbg !272
  %pay.ptr1054 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21053, i32 0, i32 1, !dbg !272
  %payload1055 = load i64, ptr %pay.ptr1054, align 8, !dbg !272
  %f.ptr = inttoptr i64 %payload1055 to ptr, !dbg !273
  %fget1056 = call i64 @ClosureExpr.__field_get_body(ptr %f.ptr), !dbg !273
  %params1057 = load i64, ptr %params, align 8, !dbg !273
  %lifted1058 = load i64, ptr %lifted, align 8, !dbg !273
  %async_names1059 = load i64, ptr %async_names, align 8, !dbg !273
  %a.ptr1060 = inttoptr i64 %fget1056 to ptr, !dbg !273
  %a.ptr1061 = inttoptr i64 %params1057 to ptr, !dbg !273
  %a.ptr1062 = inttoptr i64 %lifted1058 to ptr, !dbg !273
  %a.ptr1063 = inttoptr i64 %async_names1059 to ptr, !dbg !273
  %call1064 = call i64 @rewrite_block(ptr %a.ptr1060, ptr %a.ptr1061, ptr %a.ptr1062, ptr %a.ptr1063), !dbg !273
  %nb1065 = alloca i64, align 8, !dbg !273
  store i64 %call1064, ptr %nb1065, align 8, !dbg !273
    #dbg_declare(ptr %nb1065, !155, !DIExpression(), !274)
  %call1066 = call i64 @UnsafeExpr.__field_get_reason(i64 %payload1055), !dbg !275
  %ureason = alloca i64, align 8, !dbg !275
  store i64 %call1066, ptr %ureason, align 8, !dbg !275
    #dbg_declare(ptr %ureason, !156, !DIExpression(), !276)
  %struct1067 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !277
  %f.ptr1068 = inttoptr i64 %payload1055 to ptr, !dbg !277
  %fget1069 = call i64 @FieldInit.__field_get_pos(ptr %f.ptr1068), !dbg !277
  %field1070 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1067, i32 0, i32 0, !dbg !277
  store i64 %fget1069, ptr %field1070, align 8, !dbg !277
  %field1071 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1067, i32 0, i32 1, !dbg !277
  store i64 %call1066, ptr %field1071, align 8, !dbg !277
  %field1072 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1067, i32 0, i32 2, !dbg !277
  store i64 %call1064, ptr %field1072, align 8, !dbg !277
  %struct.i641073 = ptrtoint ptr %struct1067 to i64, !dbg !277
  %enum.ptr1074 = call ptr @Expr.Unsafe(i64 %struct.i641073), !dbg !277
  %enum.i641075 = ptrtoint ptr %enum.ptr1074 to i64, !dbg !277
  %ret.ptr1076 = inttoptr i64 %enum.i641075 to ptr, !dbg !277
  ret ptr %ret.ptr1076, !dbg !277

match.next1052:                                   ; preds = %match.next1020
  %ctor.ptr1078 = call ptr @Expr.Await(), !dbg !277
  %ctag.ptr1079 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr1078, i32 0, i32 0, !dbg !277
  %ctag.i81080 = load i8, ptr %ctag.ptr1079, align 1, !dbg !277
  %ctag1081 = zext i8 %ctag.i81080 to i64, !dbg !277
  %match.cmp1082 = icmp eq i64 %tag, %ctag1081, !dbg !277
  br i1 %match.cmp1082, label %match.arm1077, label %match.end, !dbg !277

match.arm1077:                                    ; preds = %match.next1052
  %subj.ptr21083 = inttoptr i64 %v.i64 to ptr, !dbg !277
  %pay.ptr1084 = getelementptr inbounds nuw %Expr, ptr %subj.ptr21083, i32 0, i32 1, !dbg !277
  %payload1085 = load i64, ptr %pay.ptr1084, align 8, !dbg !277
  %call1086 = call i64 @AwaitExpr.__field_get_inner(i64 %payload1085), !dbg !278
  %inner_ref = alloca i64, align 8, !dbg !278
  store i64 %call1086, ptr %inner_ref, align 8, !dbg !278
    #dbg_declare(ptr %inner_ref, !157, !DIExpression(), !279)
  %params1087 = load i64, ptr %params, align 8, !dbg !280
  %lifted1088 = load i64, ptr %lifted, align 8, !dbg !280
  %async_names1089 = load i64, ptr %async_names, align 8, !dbg !280
  %a.ptr1090 = inttoptr i64 %call1086 to ptr, !dbg !280
  %a.ptr1091 = inttoptr i64 %params1087 to ptr, !dbg !280
  %a.ptr1092 = inttoptr i64 %lifted1088 to ptr, !dbg !280
  %a.ptr1093 = inttoptr i64 %async_names1089 to ptr, !dbg !280
  %call1094 = call ptr @rewrite_expr(ptr %a.ptr1090, ptr %a.ptr1091, ptr %a.ptr1092, ptr %a.ptr1093), !dbg !280
  %r.nat1095 = ptrtoint ptr %call1094 to i64, !dbg !280
  %ni1096 = alloca i64, align 8, !dbg !280
  store i64 %r.nat1095, ptr %ni1096, align 8, !dbg !280
    #dbg_declare(ptr %ni1096, !158, !DIExpression(), !281)
  %struct1097 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !159
  %field1098 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1097, i32 0, i32 0, !dbg !159
  store i64 %r.nat1095, ptr %field1098, align 8, !dbg !159
  %call1099 = call i64 @AwaitExpr.__field_get_pos(i64 %payload1085), !dbg !159
  %field1100 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1097, i32 0, i32 1, !dbg !159
  store i64 %call1099, ptr %field1100, align 8, !dbg !159
  %struct.i641101 = ptrtoint ptr %struct1097 to i64, !dbg !159
  %enum.ptr1102 = call ptr @Expr.Await(i64 %struct.i641101), !dbg !159
  %enum.i641103 = ptrtoint ptr %enum.ptr1102 to i64, !dbg !159
  %ret.ptr1104 = inttoptr i64 %enum.i641103 to ptr, !dbg !159
  ret ptr %ret.ptr1104, !dbg !159
}

declare ptr @Expr.Ident(i64)

declare i64 @names_contains(i64, i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @mk_frame_field(i64, i64)

declare i64 @ast_arg_field_name(i64)

declare i64 @IdentExpr.__field_get_pos(i64)

declare noalias ptr @malloc(i32)

declare ptr @Expr.IntLit(i64)

declare ptr @Expr.FloatLit(i64)

declare ptr @Expr.StringLit(i64)

declare ptr @Expr.BoolLit(i64)

declare ptr @Expr.Binary(i64)

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare ptr @Expr.Unary(i64)

declare i64 @UnaryExpr.__field_get_x(i64)

declare ptr @Expr.Call(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @mk_ident(i64, i64)

declare i64 @ast_ctor_fn_name(i64)

declare i64 @CallExpr.__field_get_args(i64)

declare ptr @Expr.Field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare ptr @Expr.Index(i64)

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @IndexExpr.__field_get_index(i64)

declare ptr @Expr.Slice(i64)

declare i64 @SliceExpr.__field_get_x(i64)

declare i64 @SliceExpr.__field_get_low(i64)

declare i64 @SliceExpr.__field_get_high(i64)

declare ptr @Expr.BitSlice(i64)

declare i64 @BitSliceExpr.__field_get_x(i64)

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

declare ptr @Expr.StructLiteral(i64)

declare i64 @StructLitExpr.__field_get_fields(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @FieldInit.__field_get_name(i64)

declare i64 @FieldInit.__field_get_pos(i64)

declare i64 @StructLitExpr.__field_get_spread(i64)

declare ptr @Expr.ArrayLiteral(i64)

declare i64 @ArrayLitExpr.__field_get_elems(i64)

declare ptr @Expr.If(i64)

declare i64 @IfExpr.__field_get_cond(i64)

define i64 @rewrite_block(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !282 {
entry:
  %b = alloca ptr, align 8, !dbg !285
  store ptr %0, ptr %b, align 8, !dbg !285
  %params = alloca ptr, align 8, !dbg !285
  store ptr %1, ptr %params, align 8, !dbg !285
  %lifted = alloca ptr, align 8, !dbg !285
  store ptr %2, ptr %lifted, align 8, !dbg !285
  %async_names = alloca ptr, align 8, !dbg !285
  store ptr %3, ptr %async_names, align 8, !dbg !285
  %out = alloca i64, align 8, !dbg !314
  %call = call i64 @List.new(), !dbg !314
  store i64 %call, ptr %out, align 8, !dbg !314
    #dbg_declare(ptr %out, !284, !DIExpression(), !315)
  %b1 = load i64, ptr %b, align 8, !dbg !316
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !316
  %fget = call i64 @Block.__field_get_stmts(ptr %xm.ptr), !dbg !316
  %len = call i64 @List.len(i64 %fget), !dbg !316
  %__iter_i = alloca i64, align 8, !dbg !316
  %s = alloca i64, align 8, !dbg !316
  store i64 0, ptr %__iter_i, align 8, !dbg !316
  br label %iter.cond, !dbg !316

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !316
  %cmp = icmp slt i64 %i, %len, !dbg !316
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !316

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !316
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !316
  store i64 %elem, ptr %s, align 8, !dbg !316
  %out2 = load i64, ptr %out, align 8, !dbg !316
  %s3 = load i64, ptr %s, align 8, !dbg !316
  %params4 = load i64, ptr %params, align 8, !dbg !316
  %lifted5 = load i64, ptr %lifted, align 8, !dbg !316
  %async_names6 = load i64, ptr %async_names, align 8, !dbg !316
  %a.ptr = inttoptr i64 %s3 to ptr, !dbg !316
  %a.ptr7 = inttoptr i64 %params4 to ptr, !dbg !316
  %a.ptr8 = inttoptr i64 %lifted5 to ptr, !dbg !316
  %a.ptr9 = inttoptr i64 %async_names6 to ptr, !dbg !316
  %call10 = call ptr @rewrite_stmt(ptr %a.ptr, ptr %a.ptr7, ptr %a.ptr8, ptr %a.ptr9), !dbg !316
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !316
  %call11 = call i64 @List.push(i64 %out2, i64 %r.nat), !dbg !316
  br label %iter.inc, !dbg !316

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !316
  %i.next = add i64 %i.inc, 1, !dbg !316
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !316
  br label %iter.cond, !dbg !316

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !317
  %out12 = load i64, ptr %out, align 8, !dbg !317
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !317
  store i64 %out12, ptr %field, align 8, !dbg !317
  %b13 = load i64, ptr %b, align 8, !dbg !317
  %s.ptr = inttoptr i64 %b13 to ptr, !dbg !317
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !317
  %lb_pos = load i64, ptr %field14, align 8, !dbg !317
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !317
  store i64 %lb_pos, ptr %field15, align 8, !dbg !317
  %b16 = load i64, ptr %b, align 8, !dbg !317
  %s.ptr17 = inttoptr i64 %b16 to ptr, !dbg !317
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !317
  %rb_pos = load i64, ptr %field18, align 8, !dbg !317
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !317
  store i64 %rb_pos, ptr %field19, align 8, !dbg !317
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !317
  ret i64 %struct.i64, !dbg !317
}

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare ptr @Expr.Match(i64)

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @MatchArm.__field_get_pattern(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @MatchArm.__field_get_arrow_pos(i64)

declare ptr @Expr.Block(i64)

declare ptr @Expr.Range(i64)

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @RangeExpr.__field_get_inclusive(i64)

declare ptr @Expr.Closure(i64)

declare i64 @ClosureExpr.__field_get_body(i64)

declare ptr @Expr.Spread(i64)

declare i64 @SpreadExpr.__field_get_x(i64)

declare i64 @Expr.Unsafe()

declare i64 @UnsafeExpr.__field_get_reason(i64)

declare i64 @AwaitExpr.__field_get_pos(i64)

define ptr @rewrite_stmt(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !286 {
entry:
  %s = alloca ptr, align 8, !dbg !159
  store ptr %0, ptr %s, align 8, !dbg !159
  %params = alloca ptr, align 8, !dbg !159
  store ptr %1, ptr %params, align 8, !dbg !159
  %lifted = alloca ptr, align 8, !dbg !159
  store ptr %2, ptr %lifted, align 8, !dbg !159
  %async_names = alloca ptr, align 8, !dbg !159
  store ptr %3, ptr %async_names, align 8, !dbg !159
  %s1 = load ptr, ptr %s, align 8, !dbg !159
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !159
  %match.res = alloca i64, align 8, !dbg !159
  store i64 0, ptr %match.res, align 8, !dbg !159
  %is.null = icmp eq i64 %v.i64, 0, !dbg !159
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !159

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !159
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !159
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !159
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !159
  br label %tag.done, !dbg !159

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !159
  br label %tag.done, !dbg !159

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !159
  %ctor.ptr = call ptr @Stmt.Expr(), !dbg !159
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !159
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !159
  %ctag = zext i8 %ctag.i8 to i64, !dbg !159
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !159
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !159

match.end:                                        ; preds = %match.next380, %match.end113, %match.end23
  %match.val436 = load i64, ptr %match.res, align 8, !dbg !285
  %ret.ptr437 = inttoptr i64 %match.val436 to ptr, !dbg !285
  ret ptr %ret.ptr437, !dbg !285

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !159
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !159
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !159
  %call = call i64 @ExprStmt.__field_get_expr(i64 %payload), !dbg !318
  %orig_expr = alloca i64, align 8, !dbg !318
  store i64 %call, ptr %orig_expr, align 8, !dbg !318
    #dbg_declare(ptr %orig_expr, !288, !DIExpression(), !319)
  %params2 = load i64, ptr %params, align 8, !dbg !320
  %lifted3 = load i64, ptr %lifted, align 8, !dbg !320
  %async_names4 = load i64, ptr %async_names, align 8, !dbg !320
  %a.ptr = inttoptr i64 %call to ptr, !dbg !320
  %a.ptr5 = inttoptr i64 %params2 to ptr, !dbg !320
  %a.ptr6 = inttoptr i64 %lifted3 to ptr, !dbg !320
  %a.ptr7 = inttoptr i64 %async_names4 to ptr, !dbg !320
  %call8 = call ptr @rewrite_expr(ptr %a.ptr, ptr %a.ptr5, ptr %a.ptr6, ptr %a.ptr7), !dbg !320
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !320
  %ne = alloca i64, align 8, !dbg !320
  store i64 %r.nat, ptr %ne, align 8, !dbg !320
    #dbg_declare(ptr %ne, !289, !DIExpression(), !321)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !322
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !322
  store i64 %r.nat, ptr %field, align 8, !dbg !322
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !322
  %enum.ptr = call ptr @Stmt.Expr(i64 %struct.i64), !dbg !322
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !322
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !322
  ret ptr %ret.ptr, !dbg !322

match.next:                                       ; preds = %tag.done
  %ctor.ptr10 = call ptr @Stmt.Return(), !dbg !322
  %ctag.ptr11 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr10, i32 0, i32 0, !dbg !322
  %ctag.i812 = load i8, ptr %ctag.ptr11, align 1, !dbg !322
  %ctag13 = zext i8 %ctag.i812 to i64, !dbg !322
  %match.cmp14 = icmp eq i64 %tag, %ctag13, !dbg !322
  br i1 %match.cmp14, label %match.arm9, label %match.next15, !dbg !322

match.arm9:                                       ; preds = %match.next
  %subj.ptr216 = inttoptr i64 %v.i64 to ptr, !dbg !322
  %pay.ptr17 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr216, i32 0, i32 1, !dbg !322
  %payload18 = load i64, ptr %pay.ptr17, align 8, !dbg !322
  %call19 = call i64 @ReturnStmt.__field_get_value(i64 %payload18), !dbg !323
  %rv_opt = alloca i64, align 8, !dbg !323
  store i64 %call19, ptr %rv_opt, align 8, !dbg !323
    #dbg_declare(ptr %rv_opt, !290, !DIExpression(), !324)
  %call20 = call i64 @ReturnStmt.__field_get_pos(i64 %payload18), !dbg !325
  %rpos = alloca i64, align 8, !dbg !325
  store i64 %call20, ptr %rpos, align 8, !dbg !325
    #dbg_declare(ptr %rpos, !291, !DIExpression(), !326)
  %match.res21 = alloca i64, align 8, !dbg !325
  store i64 0, ptr %match.res21, align 8, !dbg !325
  %tag22 = and i64 %call19, 255, !dbg !325
  %tag.val = call i64 @Option.Some(), !dbg !325
  %match.cmp25 = icmp eq i64 %tag22, %tag.val, !dbg !325
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !325

match.next15:                                     ; preds = %match.next
  %ctor.ptr56 = call ptr @Stmt.Assign(), !dbg !327
  %ctag.ptr57 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr56, i32 0, i32 0, !dbg !327
  %ctag.i858 = load i8, ptr %ctag.ptr57, align 1, !dbg !327
  %ctag59 = zext i8 %ctag.i858 to i64, !dbg !327
  %match.cmp60 = icmp eq i64 %tag, %ctag59, !dbg !327
  br i1 %match.cmp60, label %match.arm55, label %match.next61, !dbg !327

match.end23:                                      ; preds = %match.next26
  %match.val = load i64, ptr %match.res21, align 8, !dbg !327
  store i64 %match.val, ptr %match.res, align 8, !dbg !327
  br label %match.end, !dbg !327

match.arm24:                                      ; preds = %match.arm9
  %payload27 = ashr i64 %call19, 8, !dbg !325
  %params28 = load i64, ptr %params, align 8, !dbg !328
  %lifted29 = load i64, ptr %lifted, align 8, !dbg !328
  %async_names30 = load i64, ptr %async_names, align 8, !dbg !328
  %a.ptr31 = inttoptr i64 %payload27 to ptr, !dbg !328
  %a.ptr32 = inttoptr i64 %params28 to ptr, !dbg !328
  %a.ptr33 = inttoptr i64 %lifted29 to ptr, !dbg !328
  %a.ptr34 = inttoptr i64 %async_names30 to ptr, !dbg !328
  %call35 = call ptr @rewrite_expr(ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33, ptr %a.ptr34), !dbg !328
  %r.nat36 = ptrtoint ptr %call35 to i64, !dbg !328
  %nv = alloca i64, align 8, !dbg !328
  store i64 %r.nat36, ptr %nv, align 8, !dbg !328
    #dbg_declare(ptr %nv, !292, !DIExpression(), !329)
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !330
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !330
  store i64 %call20, ptr %field38, align 8, !dbg !330
  %tag39 = call i64 @Option.Some(), !dbg !330
  %shl = shl i64 %r.nat36, 8, !dbg !330
  %enum = or i64 %shl, %tag39, !dbg !330
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !330
  store i64 %enum, ptr %field40, align 8, !dbg !330
  %struct.i6441 = ptrtoint ptr %struct37 to i64, !dbg !330
  %enum.ptr42 = call ptr @Stmt.Return(i64 %struct.i6441), !dbg !330
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !330
  %ret.ptr44 = inttoptr i64 %enum.i6443 to ptr, !dbg !330
  ret ptr %ret.ptr44, !dbg !330

match.next26:                                     ; preds = %match.arm9
  %tag.val46 = call i64 @Option.None(), !dbg !330
  %match.cmp47 = icmp eq i64 %tag22, %tag.val46, !dbg !330
  br i1 %match.cmp47, label %match.arm45, label %match.end23, !dbg !330

match.arm45:                                      ; preds = %match.next26
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !327
  %field49 = getelementptr inbounds nuw { i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !327
  store i64 %call20, ptr %field49, align 8, !dbg !327
  %etag = call i64 @Option.None(), !dbg !327
  %field50 = getelementptr inbounds nuw { i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !327
  store i64 %etag, ptr %field50, align 8, !dbg !327
  %struct.i6451 = ptrtoint ptr %struct48 to i64, !dbg !327
  %enum.ptr52 = call ptr @Stmt.Return(i64 %struct.i6451), !dbg !327
  %enum.i6453 = ptrtoint ptr %enum.ptr52 to i64, !dbg !327
  %ret.ptr54 = inttoptr i64 %enum.i6453 to ptr, !dbg !327
  ret ptr %ret.ptr54, !dbg !327

match.arm55:                                      ; preds = %match.next15
  %subj.ptr262 = inttoptr i64 %v.i64 to ptr, !dbg !327
  %pay.ptr63 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr262, i32 0, i32 1, !dbg !327
  %payload64 = load i64, ptr %pay.ptr63, align 8, !dbg !327
  %call65 = call i64 @AssignStmt.__field_get_target(i64 %payload64), !dbg !331
  %tgt = alloca i64, align 8, !dbg !331
  store i64 %call65, ptr %tgt, align 8, !dbg !331
    #dbg_declare(ptr %tgt, !293, !DIExpression(), !332)
  %call66 = call i64 @AssignStmt.__field_get_value(i64 %payload64), !dbg !333
  %val = alloca i64, align 8, !dbg !333
  store i64 %call66, ptr %val, align 8, !dbg !333
    #dbg_declare(ptr %val, !294, !DIExpression(), !334)
  %params67 = load i64, ptr %params, align 8, !dbg !335
  %lifted68 = load i64, ptr %lifted, align 8, !dbg !335
  %async_names69 = load i64, ptr %async_names, align 8, !dbg !335
  %a.ptr70 = inttoptr i64 %call65 to ptr, !dbg !335
  %a.ptr71 = inttoptr i64 %params67 to ptr, !dbg !335
  %a.ptr72 = inttoptr i64 %lifted68 to ptr, !dbg !335
  %a.ptr73 = inttoptr i64 %async_names69 to ptr, !dbg !335
  %call74 = call ptr @rewrite_expr(ptr %a.ptr70, ptr %a.ptr71, ptr %a.ptr72, ptr %a.ptr73), !dbg !335
  %r.nat75 = ptrtoint ptr %call74 to i64, !dbg !335
  %nt = alloca i64, align 8, !dbg !335
  store i64 %r.nat75, ptr %nt, align 8, !dbg !335
    #dbg_declare(ptr %nt, !295, !DIExpression(), !336)
  %params76 = load i64, ptr %params, align 8, !dbg !337
  %lifted77 = load i64, ptr %lifted, align 8, !dbg !337
  %async_names78 = load i64, ptr %async_names, align 8, !dbg !337
  %a.ptr79 = inttoptr i64 %call66 to ptr, !dbg !337
  %a.ptr80 = inttoptr i64 %params76 to ptr, !dbg !337
  %a.ptr81 = inttoptr i64 %lifted77 to ptr, !dbg !337
  %a.ptr82 = inttoptr i64 %async_names78 to ptr, !dbg !337
  %call83 = call ptr @rewrite_expr(ptr %a.ptr79, ptr %a.ptr80, ptr %a.ptr81, ptr %a.ptr82), !dbg !337
  %r.nat84 = ptrtoint ptr %call83 to i64, !dbg !337
  %nv85 = alloca i64, align 8, !dbg !337
  store i64 %r.nat84, ptr %nv85, align 8, !dbg !337
    #dbg_declare(ptr %nv85, !296, !DIExpression(), !338)
  %struct86 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !339
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct86, i32 0, i32 0, !dbg !339
  store i64 %r.nat75, ptr %field87, align 8, !dbg !339
  %call88 = call i64 @AssignStmt.__field_get_op(i64 %payload64), !dbg !339
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct86, i32 0, i32 1, !dbg !339
  store i64 %call88, ptr %field89, align 8, !dbg !339
  %call90 = call i64 @AssignStmt.__field_get_op_pos(i64 %payload64), !dbg !339
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct86, i32 0, i32 2, !dbg !339
  store i64 %call90, ptr %field91, align 8, !dbg !339
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct86, i32 0, i32 3, !dbg !339
  store i64 %r.nat84, ptr %field92, align 8, !dbg !339
  %struct.i6493 = ptrtoint ptr %struct86 to i64, !dbg !339
  %enum.ptr94 = call ptr @Stmt.Assign(i64 %struct.i6493), !dbg !339
  %enum.i6495 = ptrtoint ptr %enum.ptr94 to i64, !dbg !339
  %ret.ptr96 = inttoptr i64 %enum.i6495 to ptr, !dbg !339
  ret ptr %ret.ptr96, !dbg !339

match.next61:                                     ; preds = %match.next15
  %ctor.ptr98 = call ptr @Stmt.VarDecl(), !dbg !339
  %ctag.ptr99 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr98, i32 0, i32 0, !dbg !339
  %ctag.i8100 = load i8, ptr %ctag.ptr99, align 1, !dbg !339
  %ctag101 = zext i8 %ctag.i8100 to i64, !dbg !339
  %match.cmp102 = icmp eq i64 %tag, %ctag101, !dbg !339
  br i1 %match.cmp102, label %match.arm97, label %match.next103, !dbg !339

match.arm97:                                      ; preds = %match.next61
  %subj.ptr2104 = inttoptr i64 %v.i64 to ptr, !dbg !339
  %pay.ptr105 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2104, i32 0, i32 1, !dbg !339
  %payload106 = load i64, ptr %pay.ptr105, align 8, !dbg !339
  %call107 = call i64 @VarDeclStmt.__field_get_value(i64 %payload106), !dbg !340
  %vd_val = alloca i64, align 8, !dbg !340
  store i64 %call107, ptr %vd_val, align 8, !dbg !340
    #dbg_declare(ptr %vd_val, !297, !DIExpression(), !341)
  %call108 = call i64 @VarDeclStmt.__field_get_pos(i64 %payload106), !dbg !342
  %vd_pos = alloca i64, align 8, !dbg !342
  store i64 %call108, ptr %vd_pos, align 8, !dbg !342
    #dbg_declare(ptr %vd_pos, !298, !DIExpression(), !343)
  %call109 = call i64 @VarDeclStmt.__field_get_name(i64 %payload106), !dbg !344
  %vd_name = alloca i64, align 8, !dbg !344
  store i64 %call109, ptr %vd_name, align 8, !dbg !344
    #dbg_declare(ptr %vd_name, !299, !DIExpression(), !345)
  %call110 = call i64 @VarDeclStmt.__field_get_type_expr(i64 %payload106), !dbg !346
  %vd_te = alloca i64, align 8, !dbg !346
  store i64 %call110, ptr %vd_te, align 8, !dbg !346
    #dbg_declare(ptr %vd_te, !300, !DIExpression(), !347)
  %match.res111 = alloca i64, align 8, !dbg !346
  store i64 0, ptr %match.res111, align 8, !dbg !346
  %tag112 = and i64 %call107, 255, !dbg !346
  %tag.val115 = call i64 @Option.Some(), !dbg !346
  %match.cmp116 = icmp eq i64 %tag112, %tag.val115, !dbg !346
  br i1 %match.cmp116, label %match.arm114, label %match.next117, !dbg !346

match.next103:                                    ; preds = %match.next61
  %ctor.ptr156 = call ptr @Stmt.ConstDecl(), !dbg !348
  %ctag.ptr157 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr156, i32 0, i32 0, !dbg !348
  %ctag.i8158 = load i8, ptr %ctag.ptr157, align 1, !dbg !348
  %ctag159 = zext i8 %ctag.i8158 to i64, !dbg !348
  %match.cmp160 = icmp eq i64 %tag, %ctag159, !dbg !348
  br i1 %match.cmp160, label %match.arm155, label %match.next161, !dbg !348

match.end113:                                     ; preds = %match.next117
  %match.val154 = load i64, ptr %match.res111, align 8, !dbg !348
  store i64 %match.val154, ptr %match.res, align 8, !dbg !348
  br label %match.end, !dbg !348

match.arm114:                                     ; preds = %match.arm97
  %payload118 = ashr i64 %call107, 8, !dbg !346
  %params119 = load i64, ptr %params, align 8, !dbg !349
  %lifted120 = load i64, ptr %lifted, align 8, !dbg !349
  %async_names121 = load i64, ptr %async_names, align 8, !dbg !349
  %a.ptr122 = inttoptr i64 %payload118 to ptr, !dbg !349
  %a.ptr123 = inttoptr i64 %params119 to ptr, !dbg !349
  %a.ptr124 = inttoptr i64 %lifted120 to ptr, !dbg !349
  %a.ptr125 = inttoptr i64 %async_names121 to ptr, !dbg !349
  %call126 = call ptr @rewrite_expr(ptr %a.ptr122, ptr %a.ptr123, ptr %a.ptr124, ptr %a.ptr125), !dbg !349
  %r.nat127 = ptrtoint ptr %call126 to i64, !dbg !349
  %nv128 = alloca i64, align 8, !dbg !349
  store i64 %r.nat127, ptr %nv128, align 8, !dbg !349
    #dbg_declare(ptr %nv128, !301, !DIExpression(), !350)
  %struct129 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !351
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 0, !dbg !351
  store i64 %call108, ptr %field130, align 8, !dbg !351
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 1, !dbg !351
  store i64 %call109, ptr %field131, align 8, !dbg !351
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 2, !dbg !351
  store i64 %call110, ptr %field132, align 8, !dbg !351
  %tag133 = call i64 @Option.Some(), !dbg !351
  %shl134 = shl i64 %r.nat127, 8, !dbg !351
  %enum135 = or i64 %shl134, %tag133, !dbg !351
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 3, !dbg !351
  store i64 %enum135, ptr %field136, align 8, !dbg !351
  %struct.i64137 = ptrtoint ptr %struct129 to i64, !dbg !351
  %enum.ptr138 = call ptr @Stmt.VarDecl(i64 %struct.i64137), !dbg !351
  %enum.i64139 = ptrtoint ptr %enum.ptr138 to i64, !dbg !351
  %ret.ptr140 = inttoptr i64 %enum.i64139 to ptr, !dbg !351
  ret ptr %ret.ptr140, !dbg !351

match.next117:                                    ; preds = %match.arm97
  %tag.val142 = call i64 @Option.None(), !dbg !351
  %match.cmp143 = icmp eq i64 %tag112, %tag.val142, !dbg !351
  br i1 %match.cmp143, label %match.arm141, label %match.end113, !dbg !351

match.arm141:                                     ; preds = %match.next117
  %struct144 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !348
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct144, i32 0, i32 0, !dbg !348
  store i64 %call108, ptr %field145, align 8, !dbg !348
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct144, i32 0, i32 1, !dbg !348
  store i64 %call109, ptr %field146, align 8, !dbg !348
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct144, i32 0, i32 2, !dbg !348
  store i64 %call110, ptr %field147, align 8, !dbg !348
  %etag148 = call i64 @Option.None(), !dbg !348
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct144, i32 0, i32 3, !dbg !348
  store i64 %etag148, ptr %field149, align 8, !dbg !348
  %struct.i64150 = ptrtoint ptr %struct144 to i64, !dbg !348
  %enum.ptr151 = call ptr @Stmt.VarDecl(i64 %struct.i64150), !dbg !348
  %enum.i64152 = ptrtoint ptr %enum.ptr151 to i64, !dbg !348
  %ret.ptr153 = inttoptr i64 %enum.i64152 to ptr, !dbg !348
  ret ptr %ret.ptr153, !dbg !348

match.arm155:                                     ; preds = %match.next103
  %subj.ptr2162 = inttoptr i64 %v.i64 to ptr, !dbg !348
  %pay.ptr163 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2162, i32 0, i32 1, !dbg !348
  %payload164 = load i64, ptr %pay.ptr163, align 8, !dbg !348
  %call165 = call i64 @ConstDeclStmt.__field_get_value(i64 %payload164), !dbg !352
  %cd_val = alloca i64, align 8, !dbg !352
  store i64 %call165, ptr %cd_val, align 8, !dbg !352
    #dbg_declare(ptr %cd_val, !302, !DIExpression(), !353)
  %params166 = load i64, ptr %params, align 8, !dbg !354
  %lifted167 = load i64, ptr %lifted, align 8, !dbg !354
  %async_names168 = load i64, ptr %async_names, align 8, !dbg !354
  %a.ptr169 = inttoptr i64 %call165 to ptr, !dbg !354
  %a.ptr170 = inttoptr i64 %params166 to ptr, !dbg !354
  %a.ptr171 = inttoptr i64 %lifted167 to ptr, !dbg !354
  %a.ptr172 = inttoptr i64 %async_names168 to ptr, !dbg !354
  %call173 = call ptr @rewrite_expr(ptr %a.ptr169, ptr %a.ptr170, ptr %a.ptr171, ptr %a.ptr172), !dbg !354
  %r.nat174 = ptrtoint ptr %call173 to i64, !dbg !354
  %nv175 = alloca i64, align 8, !dbg !354
  store i64 %r.nat174, ptr %nv175, align 8, !dbg !354
    #dbg_declare(ptr %nv175, !303, !DIExpression(), !355)
  %struct176 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !356
  %call177 = call i64 @ConstDeclStmt.__field_get_pos(i64 %payload164), !dbg !356
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct176, i32 0, i32 0, !dbg !356
  store i64 %call177, ptr %field178, align 8, !dbg !356
  %call179 = call i64 @ConstDeclStmt.__field_get_name(i64 %payload164), !dbg !356
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct176, i32 0, i32 1, !dbg !356
  store i64 %call179, ptr %field180, align 8, !dbg !356
  %call181 = call i64 @ConstDeclStmt.__field_get_type_expr(i64 %payload164), !dbg !356
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct176, i32 0, i32 2, !dbg !356
  store i64 %call181, ptr %field182, align 8, !dbg !356
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct176, i32 0, i32 3, !dbg !356
  store i64 %r.nat174, ptr %field183, align 8, !dbg !356
  %struct.i64184 = ptrtoint ptr %struct176 to i64, !dbg !356
  %enum.ptr185 = call ptr @Stmt.ConstDecl(i64 %struct.i64184), !dbg !356
  %enum.i64186 = ptrtoint ptr %enum.ptr185 to i64, !dbg !356
  %ret.ptr187 = inttoptr i64 %enum.i64186 to ptr, !dbg !356
  ret ptr %ret.ptr187, !dbg !356

match.next161:                                    ; preds = %match.next103
  %ctor.ptr189 = call ptr @Stmt.For(), !dbg !356
  %ctag.ptr190 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr189, i32 0, i32 0, !dbg !356
  %ctag.i8191 = load i8, ptr %ctag.ptr190, align 1, !dbg !356
  %ctag192 = zext i8 %ctag.i8191 to i64, !dbg !356
  %match.cmp193 = icmp eq i64 %tag, %ctag192, !dbg !356
  br i1 %match.cmp193, label %match.arm188, label %match.next194, !dbg !356

match.arm188:                                     ; preds = %match.next161
  %subj.ptr2195 = inttoptr i64 %v.i64 to ptr, !dbg !356
  %pay.ptr196 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2195, i32 0, i32 1, !dbg !356
  %payload197 = load i64, ptr %pay.ptr196, align 8, !dbg !356
  %new_cond = alloca i64, align 8, !dbg !357
  %etag198 = call i64 @Option.None(), !dbg !357
  store i64 %etag198, ptr %new_cond, align 8, !dbg !357
    #dbg_declare(ptr %new_cond, !304, !DIExpression(), !358)
  %xm.ptr = inttoptr i64 %payload197 to ptr, !dbg !357
  %fget = call i64 @ForStmt.__field_get_cond(ptr %xm.ptr), !dbg !357
  %match.res199 = alloca i64, align 8, !dbg !357
  store i64 0, ptr %match.res199, align 8, !dbg !357
  %tag200 = and i64 %fget, 255, !dbg !357
  %tag.val203 = call i64 @Option.Some(), !dbg !357
  %match.cmp204 = icmp eq i64 %tag200, %tag.val203, !dbg !357
  br i1 %match.cmp204, label %match.arm202, label %match.next205, !dbg !357

match.next194:                                    ; preds = %match.next161
  %ctor.ptr337 = call ptr @Stmt.Break(), !dbg !359
  %ctag.ptr338 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr337, i32 0, i32 0, !dbg !359
  %ctag.i8339 = load i8, ptr %ctag.ptr338, align 1, !dbg !359
  %ctag340 = zext i8 %ctag.i8339 to i64, !dbg !359
  %match.cmp341 = icmp eq i64 %tag, %ctag340, !dbg !359
  br i1 %match.cmp341, label %match.arm336, label %match.next342, !dbg !359

match.end201:                                     ; preds = %match.arm219, %match.next205, %match.arm202
  %match.val222 = load i64, ptr %match.res199, align 8, !dbg !360
  %new_iter = alloca i64, align 8, !dbg !361
  %etag223 = call i64 @Option.None(), !dbg !361
  store i64 %etag223, ptr %new_iter, align 8, !dbg !361
    #dbg_declare(ptr %new_iter, !305, !DIExpression(), !362)
  %xm.ptr224 = inttoptr i64 %payload197 to ptr, !dbg !361
  %fget225 = call i64 @ForStmt.__field_get_iter(ptr %xm.ptr224), !dbg !361
  %match.res226 = alloca i64, align 8, !dbg !361
  store i64 0, ptr %match.res226, align 8, !dbg !361
  %tag227 = and i64 %fget225, 255, !dbg !361
  %tag.val230 = call i64 @Option.Some(), !dbg !361
  %match.cmp231 = icmp eq i64 %tag227, %tag.val230, !dbg !361
  br i1 %match.cmp231, label %match.arm229, label %match.next232, !dbg !361

match.arm202:                                     ; preds = %match.arm188
  %payload206 = ashr i64 %fget, 8, !dbg !357
  %tag207 = call i64 @Option.Some(), !dbg !360
  %params208 = load i64, ptr %params, align 8, !dbg !360
  %lifted209 = load i64, ptr %lifted, align 8, !dbg !360
  %async_names210 = load i64, ptr %async_names, align 8, !dbg !360
  %a.ptr211 = inttoptr i64 %payload206 to ptr, !dbg !360
  %a.ptr212 = inttoptr i64 %params208 to ptr, !dbg !360
  %a.ptr213 = inttoptr i64 %lifted209 to ptr, !dbg !360
  %a.ptr214 = inttoptr i64 %async_names210 to ptr, !dbg !360
  %call215 = call ptr @rewrite_expr(ptr %a.ptr211, ptr %a.ptr212, ptr %a.ptr213, ptr %a.ptr214), !dbg !360
  %r.nat216 = ptrtoint ptr %call215 to i64, !dbg !360
  %shl217 = shl i64 %r.nat216, 8, !dbg !360
  %enum218 = or i64 %shl217, %tag207, !dbg !360
  store i64 %enum218, ptr %new_cond, align 8, !dbg !360
  store i64 %enum218, ptr %match.res199, align 8, !dbg !360
  br label %match.end201, !dbg !360

match.next205:                                    ; preds = %match.arm188
  %tag.val220 = call i64 @Option.None(), !dbg !360
  %match.cmp221 = icmp eq i64 %tag200, %tag.val220, !dbg !360
  br i1 %match.cmp221, label %match.arm219, label %match.end201, !dbg !360

match.arm219:                                     ; preds = %match.next205
  br label %match.end201, !dbg !360

match.end228:                                     ; preds = %match.arm256, %match.next232, %match.arm229
  %match.val259 = load i64, ptr %match.res226, align 8, !dbg !363
  %new_range = alloca i64, align 8, !dbg !364
  %etag260 = call i64 @Option.None(), !dbg !364
  store i64 %etag260, ptr %new_range, align 8, !dbg !364
    #dbg_declare(ptr %new_range, !307, !DIExpression(), !365)
  %xm.ptr261 = inttoptr i64 %payload197 to ptr, !dbg !364
  %fget262 = call i64 @ForStmt.__field_get_range(ptr %xm.ptr261), !dbg !364
  %match.res263 = alloca i64, align 8, !dbg !364
  store i64 0, ptr %match.res263, align 8, !dbg !364
  %tag264 = and i64 %fget262, 255, !dbg !364
  %tag.val267 = call i64 @Option.Some(), !dbg !364
  %match.cmp268 = icmp eq i64 %tag264, %tag.val267, !dbg !364
  br i1 %match.cmp268, label %match.arm266, label %match.next269, !dbg !364

match.arm229:                                     ; preds = %match.end201
  %payload233 = ashr i64 %fget225, 8, !dbg !361
  %f.ptr = inttoptr i64 %payload233 to ptr, !dbg !366
  %fget234 = call i64 @ExprStmt.__field_get_expr(ptr %f.ptr), !dbg !366
  %params235 = load i64, ptr %params, align 8, !dbg !366
  %lifted236 = load i64, ptr %lifted, align 8, !dbg !366
  %async_names237 = load i64, ptr %async_names, align 8, !dbg !366
  %a.ptr238 = inttoptr i64 %fget234 to ptr, !dbg !366
  %a.ptr239 = inttoptr i64 %params235 to ptr, !dbg !366
  %a.ptr240 = inttoptr i64 %lifted236 to ptr, !dbg !366
  %a.ptr241 = inttoptr i64 %async_names237 to ptr, !dbg !366
  %call242 = call ptr @rewrite_expr(ptr %a.ptr238, ptr %a.ptr239, ptr %a.ptr240, ptr %a.ptr241), !dbg !366
  %r.nat243 = ptrtoint ptr %call242 to i64, !dbg !366
  %ie = alloca i64, align 8, !dbg !366
  store i64 %r.nat243, ptr %ie, align 8, !dbg !366
    #dbg_declare(ptr %ie, !306, !DIExpression(), !367)
  %tag244 = call i64 @Option.Some(), !dbg !363
  %struct245 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !363
  %f.ptr246 = inttoptr i64 %payload233 to ptr, !dbg !363
  %fget247 = call i64 @ConstDeclStmt.__field_get_name(ptr %f.ptr246), !dbg !363
  %field248 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct245, i32 0, i32 0, !dbg !363
  store i64 %fget247, ptr %field248, align 8, !dbg !363
  %f.ptr249 = inttoptr i64 %payload233 to ptr, !dbg !363
  %fget250 = call i64 @ConstDeclStmt.__field_get_pos(ptr %f.ptr249), !dbg !363
  %field251 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct245, i32 0, i32 1, !dbg !363
  store i64 %fget250, ptr %field251, align 8, !dbg !363
  %field252 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct245, i32 0, i32 2, !dbg !363
  store i64 %r.nat243, ptr %field252, align 8, !dbg !363
  %struct.i64253 = ptrtoint ptr %struct245 to i64, !dbg !363
  %shl254 = shl i64 %struct.i64253, 8, !dbg !363
  %enum255 = or i64 %shl254, %tag244, !dbg !363
  store i64 %enum255, ptr %new_iter, align 8, !dbg !363
  store i64 %enum255, ptr %match.res226, align 8, !dbg !363
  br label %match.end228, !dbg !363

match.next232:                                    ; preds = %match.end201
  %tag.val257 = call i64 @Option.None(), !dbg !363
  %match.cmp258 = icmp eq i64 %tag227, %tag.val257, !dbg !363
  br i1 %match.cmp258, label %match.arm256, label %match.end228, !dbg !363

match.arm256:                                     ; preds = %match.next232
  br label %match.end228, !dbg !363

match.end265:                                     ; preds = %match.arm308, %match.next269, %match.arm266
  %match.val311 = load i64, ptr %match.res263, align 8, !dbg !368
  %xm.ptr312 = inttoptr i64 %payload197 to ptr, !dbg !369
  %fget313 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr312), !dbg !369
  %params314 = load i64, ptr %params, align 8, !dbg !369
  %lifted315 = load i64, ptr %lifted, align 8, !dbg !369
  %async_names316 = load i64, ptr %async_names, align 8, !dbg !369
  %a.ptr317 = inttoptr i64 %fget313 to ptr, !dbg !369
  %a.ptr318 = inttoptr i64 %params314 to ptr, !dbg !369
  %a.ptr319 = inttoptr i64 %lifted315 to ptr, !dbg !369
  %a.ptr320 = inttoptr i64 %async_names316 to ptr, !dbg !369
  %call321 = call i64 @rewrite_block(ptr %a.ptr317, ptr %a.ptr318, ptr %a.ptr319, ptr %a.ptr320), !dbg !369
  %nb = alloca i64, align 8, !dbg !369
  store i64 %call321, ptr %nb, align 8, !dbg !369
    #dbg_declare(ptr %nb, !311, !DIExpression(), !370)
  %struct322 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !359
  %s.ptr = inttoptr i64 %payload197 to ptr, !dbg !359
  %field323 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !359
  %pos = load i64, ptr %field323, align 8, !dbg !359
  %field324 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct322, i32 0, i32 0, !dbg !359
  store i64 %pos, ptr %field324, align 8, !dbg !359
  %new_iter325 = load i64, ptr %new_iter, align 8, !dbg !359
  %field326 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct322, i32 0, i32 1, !dbg !359
  store i64 %new_iter325, ptr %field326, align 8, !dbg !359
  %new_range327 = load i64, ptr %new_range, align 8, !dbg !359
  %field328 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct322, i32 0, i32 2, !dbg !359
  store i64 %new_range327, ptr %field328, align 8, !dbg !359
  %new_cond329 = load i64, ptr %new_cond, align 8, !dbg !359
  %field330 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct322, i32 0, i32 3, !dbg !359
  store i64 %new_cond329, ptr %field330, align 8, !dbg !359
  %field331 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct322, i32 0, i32 4, !dbg !359
  store i64 %call321, ptr %field331, align 8, !dbg !359
  %struct.i64332 = ptrtoint ptr %struct322 to i64, !dbg !359
  %enum.ptr333 = call ptr @Stmt.For(i64 %struct.i64332), !dbg !359
  %enum.i64334 = ptrtoint ptr %enum.ptr333 to i64, !dbg !359
  %ret.ptr335 = inttoptr i64 %enum.i64334 to ptr, !dbg !359
  ret ptr %ret.ptr335, !dbg !359

match.arm266:                                     ; preds = %match.end228
  %payload270 = ashr i64 %fget262, 8, !dbg !364
  %f.ptr271 = inttoptr i64 %payload270 to ptr, !dbg !371
  %fget272 = call i64 @RangeExpr.__field_get_start(ptr %f.ptr271), !dbg !371
  %params273 = load i64, ptr %params, align 8, !dbg !371
  %lifted274 = load i64, ptr %lifted, align 8, !dbg !371
  %async_names275 = load i64, ptr %async_names, align 8, !dbg !371
  %a.ptr276 = inttoptr i64 %fget272 to ptr, !dbg !371
  %a.ptr277 = inttoptr i64 %params273 to ptr, !dbg !371
  %a.ptr278 = inttoptr i64 %lifted274 to ptr, !dbg !371
  %a.ptr279 = inttoptr i64 %async_names275 to ptr, !dbg !371
  %call280 = call ptr @rewrite_expr(ptr %a.ptr276, ptr %a.ptr277, ptr %a.ptr278, ptr %a.ptr279), !dbg !371
  %r.nat281 = ptrtoint ptr %call280 to i64, !dbg !371
  %rs = alloca i64, align 8, !dbg !371
  store i64 %r.nat281, ptr %rs, align 8, !dbg !371
    #dbg_declare(ptr %rs, !308, !DIExpression(), !372)
  %f.ptr282 = inttoptr i64 %payload270 to ptr, !dbg !373
  %fget283 = call i64 @RangeExpr.__field_get_end(ptr %f.ptr282), !dbg !373
  %params284 = load i64, ptr %params, align 8, !dbg !373
  %lifted285 = load i64, ptr %lifted, align 8, !dbg !373
  %async_names286 = load i64, ptr %async_names, align 8, !dbg !373
  %a.ptr287 = inttoptr i64 %fget283 to ptr, !dbg !373
  %a.ptr288 = inttoptr i64 %params284 to ptr, !dbg !373
  %a.ptr289 = inttoptr i64 %lifted285 to ptr, !dbg !373
  %a.ptr290 = inttoptr i64 %async_names286 to ptr, !dbg !373
  %call291 = call ptr @rewrite_expr(ptr %a.ptr287, ptr %a.ptr288, ptr %a.ptr289, ptr %a.ptr290), !dbg !373
  %r.nat292 = ptrtoint ptr %call291 to i64, !dbg !373
  %re = alloca i64, align 8, !dbg !373
  store i64 %r.nat292, ptr %re, align 8, !dbg !373
    #dbg_declare(ptr %re, !309, !DIExpression(), !374)
  %call293 = call i64 @ForRange.__field_get_inclusive(i64 %payload270), !dbg !375
  %fr_inc = alloca i64, align 8, !dbg !375
  store i64 %call293, ptr %fr_inc, align 8, !dbg !375
    #dbg_declare(ptr %fr_inc, !310, !DIExpression(), !376)
  %tag294 = call i64 @Option.Some(), !dbg !368
  %struct295 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !368
  %f.ptr296 = inttoptr i64 %payload270 to ptr, !dbg !368
  %fget297 = call i64 @ConstDeclStmt.__field_get_name(ptr %f.ptr296), !dbg !368
  %field298 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct295, i32 0, i32 0, !dbg !368
  store i64 %fget297, ptr %field298, align 8, !dbg !368
  %f.ptr299 = inttoptr i64 %payload270 to ptr, !dbg !368
  %fget300 = call i64 @ConstDeclStmt.__field_get_pos(ptr %f.ptr299), !dbg !368
  %field301 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct295, i32 0, i32 1, !dbg !368
  store i64 %fget300, ptr %field301, align 8, !dbg !368
  %field302 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct295, i32 0, i32 2, !dbg !368
  store i64 %r.nat281, ptr %field302, align 8, !dbg !368
  %field303 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct295, i32 0, i32 3, !dbg !368
  store i64 %r.nat292, ptr %field303, align 8, !dbg !368
  %field304 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct295, i32 0, i32 4, !dbg !368
  store i64 %call293, ptr %field304, align 8, !dbg !368
  %struct.i64305 = ptrtoint ptr %struct295 to i64, !dbg !368
  %shl306 = shl i64 %struct.i64305, 8, !dbg !368
  %enum307 = or i64 %shl306, %tag294, !dbg !368
  store i64 %enum307, ptr %new_range, align 8, !dbg !368
  store i64 %enum307, ptr %match.res263, align 8, !dbg !368
  br label %match.end265, !dbg !368

match.next269:                                    ; preds = %match.end228
  %tag.val309 = call i64 @Option.None(), !dbg !368
  %match.cmp310 = icmp eq i64 %tag264, %tag.val309, !dbg !368
  br i1 %match.cmp310, label %match.arm308, label %match.end265, !dbg !368

match.arm308:                                     ; preds = %match.next269
  br label %match.end265, !dbg !368

match.arm336:                                     ; preds = %match.next194
  %subj.ptr2343 = inttoptr i64 %v.i64 to ptr, !dbg !359
  %pay.ptr344 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2343, i32 0, i32 1, !dbg !359
  %payload345 = load i64, ptr %pay.ptr344, align 8, !dbg !359
  %struct346 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !377
  %s.ptr347 = inttoptr i64 %payload345 to ptr, !dbg !377
  %field348 = getelementptr inbounds nuw { i64 }, ptr %s.ptr347, i32 0, i32 0, !dbg !377
  %pos349 = load i64, ptr %field348, align 8, !dbg !377
  %field350 = getelementptr inbounds nuw { i64 }, ptr %struct346, i32 0, i32 0, !dbg !377
  store i64 %pos349, ptr %field350, align 8, !dbg !377
  %struct.i64351 = ptrtoint ptr %struct346 to i64, !dbg !377
  %enum.ptr352 = call ptr @Stmt.Break(i64 %struct.i64351), !dbg !377
  %enum.i64353 = ptrtoint ptr %enum.ptr352 to i64, !dbg !377
  %ret.ptr354 = inttoptr i64 %enum.i64353 to ptr, !dbg !377
  ret ptr %ret.ptr354, !dbg !377

match.next342:                                    ; preds = %match.next194
  %ctor.ptr356 = call ptr @Stmt.Continue(), !dbg !377
  %ctag.ptr357 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr356, i32 0, i32 0, !dbg !377
  %ctag.i8358 = load i8, ptr %ctag.ptr357, align 1, !dbg !377
  %ctag359 = zext i8 %ctag.i8358 to i64, !dbg !377
  %match.cmp360 = icmp eq i64 %tag, %ctag359, !dbg !377
  br i1 %match.cmp360, label %match.arm355, label %match.next361, !dbg !377

match.arm355:                                     ; preds = %match.next342
  %subj.ptr2362 = inttoptr i64 %v.i64 to ptr, !dbg !377
  %pay.ptr363 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2362, i32 0, i32 1, !dbg !377
  %payload364 = load i64, ptr %pay.ptr363, align 8, !dbg !377
  %struct365 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !378
  %s.ptr366 = inttoptr i64 %payload364 to ptr, !dbg !378
  %field367 = getelementptr inbounds nuw { i64 }, ptr %s.ptr366, i32 0, i32 0, !dbg !378
  %pos368 = load i64, ptr %field367, align 8, !dbg !378
  %field369 = getelementptr inbounds nuw { i64 }, ptr %struct365, i32 0, i32 0, !dbg !378
  store i64 %pos368, ptr %field369, align 8, !dbg !378
  %struct.i64370 = ptrtoint ptr %struct365 to i64, !dbg !378
  %enum.ptr371 = call ptr @Stmt.Continue(i64 %struct.i64370), !dbg !378
  %enum.i64372 = ptrtoint ptr %enum.ptr371 to i64, !dbg !378
  %ret.ptr373 = inttoptr i64 %enum.i64372 to ptr, !dbg !378
  ret ptr %ret.ptr373, !dbg !378

match.next361:                                    ; preds = %match.next342
  %ctor.ptr375 = call ptr @Stmt.Defer(), !dbg !378
  %ctag.ptr376 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr375, i32 0, i32 0, !dbg !378
  %ctag.i8377 = load i8, ptr %ctag.ptr376, align 1, !dbg !378
  %ctag378 = zext i8 %ctag.i8377 to i64, !dbg !378
  %match.cmp379 = icmp eq i64 %tag, %ctag378, !dbg !378
  br i1 %match.cmp379, label %match.arm374, label %match.next380, !dbg !378

match.arm374:                                     ; preds = %match.next361
  %subj.ptr2381 = inttoptr i64 %v.i64 to ptr, !dbg !378
  %pay.ptr382 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2381, i32 0, i32 1, !dbg !378
  %payload383 = load i64, ptr %pay.ptr382, align 8, !dbg !378
  %xm.ptr384 = inttoptr i64 %payload383 to ptr, !dbg !379
  %fget385 = call i64 @DeferStmt.__field_get_call(ptr %xm.ptr384), !dbg !379
  %params386 = load i64, ptr %params, align 8, !dbg !379
  %lifted387 = load i64, ptr %lifted, align 8, !dbg !379
  %async_names388 = load i64, ptr %async_names, align 8, !dbg !379
  %a.ptr389 = inttoptr i64 %fget385 to ptr, !dbg !379
  %a.ptr390 = inttoptr i64 %params386 to ptr, !dbg !379
  %a.ptr391 = inttoptr i64 %lifted387 to ptr, !dbg !379
  %a.ptr392 = inttoptr i64 %async_names388 to ptr, !dbg !379
  %call393 = call ptr @rewrite_expr(ptr %a.ptr389, ptr %a.ptr390, ptr %a.ptr391, ptr %a.ptr392), !dbg !379
  %r.nat394 = ptrtoint ptr %call393 to i64, !dbg !379
  %nc = alloca i64, align 8, !dbg !379
  store i64 %r.nat394, ptr %nc, align 8, !dbg !379
    #dbg_declare(ptr %nc, !312, !DIExpression(), !380)
  %struct395 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !381
  %s.ptr396 = inttoptr i64 %payload383 to ptr, !dbg !381
  %field397 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr396, i32 0, i32 0, !dbg !381
  %pos398 = load i64, ptr %field397, align 8, !dbg !381
  %field399 = getelementptr inbounds nuw { i64, i64 }, ptr %struct395, i32 0, i32 0, !dbg !381
  store i64 %pos398, ptr %field399, align 8, !dbg !381
  %field400 = getelementptr inbounds nuw { i64, i64 }, ptr %struct395, i32 0, i32 1, !dbg !381
  store i64 %r.nat394, ptr %field400, align 8, !dbg !381
  %struct.i64401 = ptrtoint ptr %struct395 to i64, !dbg !381
  %enum.ptr402 = call ptr @Stmt.Defer(i64 %struct.i64401), !dbg !381
  %enum.i64403 = ptrtoint ptr %enum.ptr402 to i64, !dbg !381
  %ret.ptr404 = inttoptr i64 %enum.i64403 to ptr, !dbg !381
  ret ptr %ret.ptr404, !dbg !381

match.next380:                                    ; preds = %match.next361
  %ctor.ptr406 = call ptr @Stmt.Errdefer(), !dbg !381
  %ctag.ptr407 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr406, i32 0, i32 0, !dbg !381
  %ctag.i8408 = load i8, ptr %ctag.ptr407, align 1, !dbg !381
  %ctag409 = zext i8 %ctag.i8408 to i64, !dbg !381
  %match.cmp410 = icmp eq i64 %tag, %ctag409, !dbg !381
  br i1 %match.cmp410, label %match.arm405, label %match.end, !dbg !381

match.arm405:                                     ; preds = %match.next380
  %subj.ptr2411 = inttoptr i64 %v.i64 to ptr, !dbg !381
  %pay.ptr412 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2411, i32 0, i32 1, !dbg !381
  %payload413 = load i64, ptr %pay.ptr412, align 8, !dbg !381
  %xm.ptr414 = inttoptr i64 %payload413 to ptr, !dbg !382
  %fget415 = call i64 @ErrdeferStmt.__field_get_call(ptr %xm.ptr414), !dbg !382
  %params416 = load i64, ptr %params, align 8, !dbg !382
  %lifted417 = load i64, ptr %lifted, align 8, !dbg !382
  %async_names418 = load i64, ptr %async_names, align 8, !dbg !382
  %a.ptr419 = inttoptr i64 %fget415 to ptr, !dbg !382
  %a.ptr420 = inttoptr i64 %params416 to ptr, !dbg !382
  %a.ptr421 = inttoptr i64 %lifted417 to ptr, !dbg !382
  %a.ptr422 = inttoptr i64 %async_names418 to ptr, !dbg !382
  %call423 = call ptr @rewrite_expr(ptr %a.ptr419, ptr %a.ptr420, ptr %a.ptr421, ptr %a.ptr422), !dbg !382
  %r.nat424 = ptrtoint ptr %call423 to i64, !dbg !382
  %nc425 = alloca i64, align 8, !dbg !382
  store i64 %r.nat424, ptr %nc425, align 8, !dbg !382
    #dbg_declare(ptr %nc425, !313, !DIExpression(), !383)
  %struct426 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !285
  %s.ptr427 = inttoptr i64 %payload413 to ptr, !dbg !285
  %field428 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr427, i32 0, i32 0, !dbg !285
  %pos429 = load i64, ptr %field428, align 8, !dbg !285
  %field430 = getelementptr inbounds nuw { i64, i64 }, ptr %struct426, i32 0, i32 0, !dbg !285
  store i64 %pos429, ptr %field430, align 8, !dbg !285
  %field431 = getelementptr inbounds nuw { i64, i64 }, ptr %struct426, i32 0, i32 1, !dbg !285
  store i64 %r.nat424, ptr %field431, align 8, !dbg !285
  %struct.i64432 = ptrtoint ptr %struct426 to i64, !dbg !285
  %enum.ptr433 = call ptr @Stmt.Errdefer(i64 %struct.i64432), !dbg !285
  %enum.i64434 = ptrtoint ptr %enum.ptr433 to i64, !dbg !285
  %ret.ptr435 = inttoptr i64 %enum.i64434 to ptr, !dbg !285
  ret ptr %ret.ptr435, !dbg !285
}

declare ptr @Stmt.Return(i64)

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @ReturnStmt.__field_get_pos(i64)

declare ptr @Stmt.Assign(i64)

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @AssignStmt.__field_get_value(i64)

declare i64 @AssignStmt.__field_get_op(i64)

declare i64 @AssignStmt.__field_get_op_pos(i64)

declare i64 @VarDeclStmt.__field_get_pos(i64)

declare i64 @VarDeclStmt.__field_get_type_expr(i64)

declare i64 @ConstDeclStmt.__field_get_pos(i64)

declare i64 @ConstDeclStmt.__field_get_type_expr(i64)

declare ptr @Stmt.For(i64)

declare i64 @ForStmt.__field_get_cond(i64)

declare i64 @ForStmt.__field_get_iter(i64)

declare i64 @ForStmt.__field_get_range(i64)

declare i64 @ForRange.__field_get_inclusive(i64)

declare i64 @ForStmt.__field_get_body(i64)

declare ptr @Stmt.Break(i64)

declare ptr @Stmt.Continue(i64)

declare ptr @Stmt.Defer(i64)

declare i64 @DeferStmt.__field_get_call(i64)

declare ptr @Stmt.Errdefer(i64)

declare i64 @ErrdeferStmt.__field_get_call(i64)

define ptr @rewrite_sync_expr(ptr %0, ptr %1) !dbg !384 {
entry:
  %e = alloca ptr, align 8, !dbg !317
  store ptr %0, ptr %e, align 8, !dbg !317
  %async_names = alloca ptr, align 8, !dbg !317
  store ptr %1, ptr %async_names, align 8, !dbg !317
  %call = call i64 @List.new(), !dbg !387
  %empty = alloca i64, align 8, !dbg !387
  store i64 %call, ptr %empty, align 8, !dbg !387
    #dbg_declare(ptr %empty, !386, !DIExpression(), !388)
  %e1 = load ptr, ptr %e, align 8, !dbg !389
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !389
  %async_names2 = load i64, ptr %async_names, align 8, !dbg !389
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !389
  %a.ptr3 = inttoptr i64 %call to ptr, !dbg !389
  %a.ptr4 = inttoptr i64 %call to ptr, !dbg !389
  %a.ptr5 = inttoptr i64 %async_names2 to ptr, !dbg !389
  %call6 = call ptr @rewrite_expr(ptr %a.ptr, ptr %a.ptr3, ptr %a.ptr4, ptr %a.ptr5), !dbg !389
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !389
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !389
  ret ptr %ret.ptr, !dbg !389
}

define ptr @rewrite_sync_stmt(ptr %0, ptr %1) !dbg !390 {
entry:
  %s = alloca ptr, align 8, !dbg !389
  store ptr %0, ptr %s, align 8, !dbg !389
  %async_names = alloca ptr, align 8, !dbg !389
  store ptr %1, ptr %async_names, align 8, !dbg !389
  %call = call i64 @List.new(), !dbg !393
  %empty = alloca i64, align 8, !dbg !393
  store i64 %call, ptr %empty, align 8, !dbg !393
    #dbg_declare(ptr %empty, !392, !DIExpression(), !394)
  %s1 = load ptr, ptr %s, align 8, !dbg !395
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !395
  %async_names2 = load i64, ptr %async_names, align 8, !dbg !395
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !395
  %a.ptr3 = inttoptr i64 %call to ptr, !dbg !395
  %a.ptr4 = inttoptr i64 %call to ptr, !dbg !395
  %a.ptr5 = inttoptr i64 %async_names2 to ptr, !dbg !395
  %call6 = call ptr @rewrite_stmt(ptr %a.ptr, ptr %a.ptr3, ptr %a.ptr4, ptr %a.ptr5), !dbg !395
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !395
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !395
  ret ptr %ret.ptr, !dbg !395
}

define ptr @rewrite_sync_block(ptr %0, ptr %1) !dbg !396 {
entry:
  %b = alloca ptr, align 8, !dbg !395
  store ptr %0, ptr %b, align 8, !dbg !395
  %async_names = alloca ptr, align 8, !dbg !395
  store ptr %1, ptr %async_names, align 8, !dbg !395
  %call = call i64 @List.new(), !dbg !399
  %empty = alloca i64, align 8, !dbg !399
  store i64 %call, ptr %empty, align 8, !dbg !399
    #dbg_declare(ptr %empty, !398, !DIExpression(), !400)
  %b1 = load i64, ptr %b, align 8, !dbg !401
  %async_names2 = load i64, ptr %async_names, align 8, !dbg !401
  %a.ptr = inttoptr i64 %b1 to ptr, !dbg !401
  %a.ptr3 = inttoptr i64 %call to ptr, !dbg !401
  %a.ptr4 = inttoptr i64 %call to ptr, !dbg !401
  %a.ptr5 = inttoptr i64 %async_names2 to ptr, !dbg !401
  %call6 = call i64 @rewrite_block(ptr %a.ptr, ptr %a.ptr3, ptr %a.ptr4, ptr %a.ptr5), !dbg !401
  %ret.ptr = inttoptr i64 %call6 to ptr, !dbg !401
  ret ptr %ret.ptr, !dbg !401
}

define ptr @copy_expr(ptr %0) !dbg !402 {
entry:
  %e = alloca ptr, align 8, !dbg !401
  store ptr %0, ptr %e, align 8, !dbg !401
  %call = call i64 @List.new(), !dbg !405
  %empty = alloca i64, align 8, !dbg !405
  store i64 %call, ptr %empty, align 8, !dbg !405
    #dbg_declare(ptr %empty, !404, !DIExpression(), !406)
  %e1 = load ptr, ptr %e, align 8, !dbg !407
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !407
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !407
  %a.ptr2 = inttoptr i64 %call to ptr, !dbg !407
  %a.ptr3 = inttoptr i64 %call to ptr, !dbg !407
  %a.ptr4 = inttoptr i64 %call to ptr, !dbg !407
  %call5 = call ptr @rewrite_expr(ptr %a.ptr, ptr %a.ptr2, ptr %a.ptr3, ptr %a.ptr4), !dbg !407
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !407
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !407
  ret ptr %ret.ptr, !dbg !407
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ast/async_rewrite.vl", directory: ".")
!2 = distinct !DISubprogram(name: "extract_await_inner", linkageName: "extract_await_inner", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "px", scope: !2, file: !1, line: 54, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fx", scope: !2, file: !1, line: 63, type: !7)
!9 = !DILocation(line: 71, column: 16, scope: !2)
!10 = !DILocation(line: 51, column: 13, scope: !2)
!11 = !DILocation(line: 54, column: 13, scope: !2)
!12 = !DILocation(line: 54, scope: !2)
!13 = !DILocation(line: 59, column: 24, scope: !2)
!14 = !DILocation(line: 57, column: 21, scope: !2)
!15 = !DILocation(line: 63, column: 13, scope: !2)
!16 = !DILocation(line: 63, scope: !2)
!17 = !DILocation(line: 68, column: 24, scope: !2)
!18 = !DILocation(line: 66, column: 21, scope: !2)
!19 = distinct !DISubprogram(name: "expr_is_await_wrapper", linkageName: "expr_is_await_wrapper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 78, column: 26, scope: !19)
!21 = !DILocation(line: 77, column: 29, scope: !19)
!22 = distinct !DISubprogram(name: "expr_is_propagate_await", linkageName: "expr_is_propagate_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24}
!24 = !DILocalVariable(name: "px", scope: !22, file: !1, line: 85, type: !7)
!25 = !DILocation(line: 91, column: 16, scope: !22)
!26 = !DILocation(line: 85, column: 13, scope: !22)
!27 = !DILocation(line: 85, scope: !22)
!28 = !DILocation(line: 88, column: 24, scope: !22)
!29 = !DILocation(line: 87, column: 36, scope: !22)
!30 = distinct !DISubprogram(name: "expr_is_fallback_await", linkageName: "expr_is_fallback_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "fx", scope: !30, file: !1, line: 98, type: !7)
!33 = !DILocation(line: 104, column: 16, scope: !30)
!34 = !DILocation(line: 98, column: 13, scope: !30)
!35 = !DILocation(line: 98, scope: !30)
!36 = !DILocation(line: 101, column: 24, scope: !30)
!37 = !DILocation(line: 100, column: 36, scope: !30)
!38 = distinct !DISubprogram(name: "is_await_binding_stmt", linkageName: "is_await_binding_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41}
!40 = !DILocalVariable(name: "v", scope: !38, file: !1, line: 115, type: !7)
!41 = !DILocalVariable(name: "vv", scope: !38, file: !1, line: 119, type: !7)
!42 = !DILocation(line: 125, column: 16, scope: !38)
!43 = !DILocation(line: 115, column: 13, scope: !38)
!44 = !DILocation(line: 115, scope: !38)
!45 = !DILocation(line: 116, column: 13, scope: !38)
!46 = !DILocation(line: 119, column: 13, scope: !38)
!47 = !DILocation(line: 119, scope: !38)
!48 = !DILocation(line: 122, column: 34, scope: !38)
!49 = !DILocation(line: 121, column: 37, scope: !38)
!50 = distinct !DISubprogram(name: "is_await_discard_stmt", linkageName: "is_await_discard_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52}
!52 = !DILocalVariable(name: "e", scope: !50, file: !1, line: 132, type: !7)
!53 = !DILocation(line: 135, column: 16, scope: !50)
!54 = !DILocation(line: 132, column: 13, scope: !50)
!55 = !DILocation(line: 132, scope: !50)
!56 = !DILocation(line: 133, column: 13, scope: !50)
!57 = distinct !DISubprogram(name: "is_await_stmt", linkageName: "is_await_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 140, column: 35, scope: !57)
!59 = !DILocation(line: 141, column: 5, scope: !57)
!60 = distinct !DISubprogram(name: "count_awaits_top_level", linkageName: "count_awaits_top_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62}
!62 = !DILocalVariable(name: "n", scope: !60, file: !1, line: 145, type: !7)
!63 = !DILocation(line: 145, column: 5, scope: !60)
!64 = !DILocation(line: 145, scope: !60)
!65 = !DILocation(line: 146, column: 5, scope: !60)
!66 = !DILocation(line: 147, column: 34, scope: !60)
!67 = !DILocation(line: 149, column: 5, scope: !60)
!68 = distinct !DISubprogram(name: "compute_lifted_locals", linkageName: "compute_lifted_locals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70, !71, !72, !73, !74, !75, !76, !77}
!70 = !DILocalVariable(name: "await_names", scope: !68, file: !1, line: 157, type: !7)
!71 = !DILocalVariable(name: "cv", scope: !68, file: !1, line: 161, type: !7)
!72 = !DILocalVariable(name: "vv", scope: !68, file: !1, line: 167, type: !7)
!73 = !DILocalVariable(name: "ee", scope: !68, file: !1, line: 178, type: !7)
!74 = !DILocalVariable(name: "lifted", scope: !68, file: !1, line: 189, type: !7)
!75 = !DILocalVariable(name: "total", scope: !68, file: !1, line: 190, type: !7)
!76 = !DILocalVariable(name: "k", scope: !68, file: !1, line: 192, type: !7)
!77 = !DILocalVariable(name: "nm", scope: !68, file: !1, line: 194, type: !7)
!78 = !DILocation(line: 157, column: 5, scope: !68)
!79 = !DILocation(line: 157, scope: !68)
!80 = !DILocation(line: 158, column: 5, scope: !68)
!81 = !DILocation(line: 178, column: 17, scope: !68)
!82 = !DILocation(line: 189, column: 5, scope: !68)
!83 = !DILocation(line: 189, scope: !68)
!84 = !DILocation(line: 190, column: 5, scope: !68)
!85 = !DILocation(line: 190, scope: !68)
!86 = !DILocation(line: 161, column: 17, scope: !68)
!87 = !DILocation(line: 161, scope: !68)
!88 = !DILocation(line: 167, column: 17, scope: !68)
!89 = !DILocation(line: 167, scope: !68)
!90 = !DILocation(line: 178, scope: !68)
!91 = !DILocation(line: 191, column: 21, scope: !68)
!92 = !DILocation(line: 192, column: 5, scope: !68)
!93 = !DILocation(line: 192, scope: !68)
!94 = !DILocation(line: 193, column: 5, scope: !68)
!95 = !DILocation(line: 194, column: 9, scope: !68)
!96 = !DILocation(line: 194, scope: !68)
!97 = !DILocation(line: 198, column: 5, scope: !68)
!98 = !DILocation(line: 196, column: 11, scope: !68)
!99 = distinct !DISubprogram(name: "collect_param_names", linkageName: "collect_param_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101}
!101 = !DILocalVariable(name: "out", scope: !99, file: !1, line: 202, type: !7)
!102 = !DILocation(line: 202, column: 5, scope: !99)
!103 = !DILocation(line: 202, scope: !99)
!104 = !DILocation(line: 203, column: 5, scope: !99)
!105 = !DILocation(line: 206, column: 5, scope: !99)
!106 = distinct !DISubprogram(name: "collect_async_names", linkageName: "collect_async_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108}
!108 = !DILocalVariable(name: "out", scope: !106, file: !1, line: 210, type: !7)
!109 = !DILocation(line: 210, column: 5, scope: !106)
!110 = !DILocation(line: 210, scope: !106)
!111 = !DILocation(line: 211, column: 5, scope: !106)
!112 = !DILocation(line: 219, column: 5, scope: !106)
!113 = distinct !DISubprogram(name: "rewrite_expr", linkageName: "rewrite_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158}
!115 = !DILocalVariable(name: "nl", scope: !113, file: !1, line: 260, type: !7)
!116 = !DILocalVariable(name: "nr", scope: !113, file: !1, line: 261, type: !7)
!117 = !DILocalVariable(name: "nx", scope: !113, file: !1, line: 267, type: !7)
!118 = !DILocalVariable(name: "new_func", scope: !113, file: !1, line: 273, type: !7)
!119 = !DILocalVariable(name: "new_args", scope: !113, file: !1, line: 282, type: !7)
!120 = !DILocalVariable(name: "nx", scope: !113, file: !1, line: 293, type: !7)
!121 = !DILocalVariable(name: "nx", scope: !113, file: !1, line: 299, type: !7)
!122 = !DILocalVariable(name: "ni", scope: !113, file: !1, line: 300, type: !7)
!123 = !DILocalVariable(name: "nx", scope: !113, file: !1, line: 306, type: !7)
!124 = !DILocalVariable(name: "nlo", scope: !113, file: !1, line: 307, type: !7)
!125 = !DILocalVariable(name: "nhi", scope: !113, file: !1, line: 314, type: !7)
!126 = !DILocalVariable(name: "nx", scope: !113, file: !1, line: 326, type: !7)
!127 = !DILocalVariable(name: "nhi", scope: !113, file: !1, line: 327, type: !7)
!128 = !DILocalVariable(name: "nlo", scope: !113, file: !1, line: 328, type: !7)
!129 = !DILocalVariable(name: "nx", scope: !113, file: !1, line: 334, type: !7)
!130 = !DILocalVariable(name: "nx", scope: !113, file: !1, line: 338, type: !7)
!131 = !DILocalVariable(name: "nd", scope: !113, file: !1, line: 339, type: !7)
!132 = !DILocalVariable(name: "sl_fields", scope: !113, file: !1, line: 345, type: !7)
!133 = !DILocalVariable(name: "new_fields", scope: !113, file: !1, line: 346, type: !7)
!134 = !DILocalVariable(name: "fi_val", scope: !113, file: !1, line: 348, type: !7)
!135 = !DILocalVariable(name: "nv", scope: !113, file: !1, line: 349, type: !7)
!136 = !DILocalVariable(name: "new_spread", scope: !113, file: !1, line: 356, type: !7)
!137 = !DILocalVariable(name: "new_elems", scope: !113, file: !1, line: 371, type: !7)
!138 = !DILocalVariable(name: "nc", scope: !113, file: !1, line: 380, type: !7)
!139 = !DILocalVariable(name: "nb", scope: !113, file: !1, line: 381, type: !7)
!140 = !DILocalVariable(name: "new_else", scope: !113, file: !1, line: 382, type: !7)
!141 = !DILocalVariable(name: "nsub", scope: !113, file: !1, line: 396, type: !7)
!142 = !DILocalVariable(name: "new_arms", scope: !113, file: !1, line: 397, type: !7)
!143 = !DILocalVariable(name: "empty", scope: !113, file: !1, line: 403, type: !7)
!144 = !DILocalVariable(name: "arm_pat", scope: !113, file: !1, line: 404, type: !7)
!145 = !DILocalVariable(name: "arm_body", scope: !113, file: !1, line: 405, type: !7)
!146 = !DILocalVariable(name: "arm_arrow", scope: !113, file: !1, line: 406, type: !7)
!147 = !DILocalVariable(name: "npat", scope: !113, file: !1, line: 407, type: !7)
!148 = !DILocalVariable(name: "nbody", scope: !113, file: !1, line: 408, type: !7)
!149 = !DILocalVariable(name: "nb", scope: !113, file: !1, line: 418, type: !7)
!150 = !DILocalVariable(name: "ns", scope: !113, file: !1, line: 422, type: !7)
!151 = !DILocalVariable(name: "ne", scope: !113, file: !1, line: 423, type: !7)
!152 = !DILocalVariable(name: "rinc", scope: !113, file: !1, line: 424, type: !7)
!153 = !DILocalVariable(name: "nbody", scope: !113, file: !1, line: 437, type: !7)
!154 = !DILocalVariable(name: "nx", scope: !113, file: !1, line: 444, type: !7)
!155 = !DILocalVariable(name: "nb", scope: !113, file: !1, line: 448, type: !7)
!156 = !DILocalVariable(name: "ureason", scope: !113, file: !1, line: 449, type: !7)
!157 = !DILocalVariable(name: "inner_ref", scope: !113, file: !1, line: 455, type: !7)
!158 = !DILocalVariable(name: "ni", scope: !113, file: !1, line: 456, type: !7)
!159 = !DILocation(line: 457, column: 13, scope: !113)
!160 = !DILocation(line: 242, column: 13, scope: !113)
!161 = !DILocation(line: 237, column: 17, scope: !113)
!162 = !DILocation(line: 240, column: 17, scope: !113)
!163 = !DILocation(line: 245, column: 13, scope: !113)
!164 = !DILocation(line: 248, column: 13, scope: !113)
!165 = !DILocation(line: 251, column: 13, scope: !113)
!166 = !DILocation(line: 257, column: 13, scope: !113)
!167 = !DILocation(line: 260, column: 13, scope: !113)
!168 = !DILocation(line: 260, scope: !113)
!169 = !DILocation(line: 261, column: 13, scope: !113)
!170 = !DILocation(line: 261, scope: !113)
!171 = !DILocation(line: 262, column: 13, scope: !113)
!172 = !DILocation(line: 267, column: 13, scope: !113)
!173 = !DILocation(line: 267, scope: !113)
!174 = !DILocation(line: 268, column: 13, scope: !113)
!175 = !DILocation(line: 273, column: 13, scope: !113)
!176 = !DILocation(line: 273, scope: !113)
!177 = !DILocation(line: 286, column: 13, scope: !113)
!178 = !DILocation(line: 277, column: 34, scope: !113)
!179 = !DILocation(line: 282, column: 13, scope: !113)
!180 = !DILocation(line: 282, scope: !113)
!181 = !DILocation(line: 283, column: 13, scope: !113)
!182 = !DILocation(line: 293, column: 13, scope: !113)
!183 = !DILocation(line: 293, scope: !113)
!184 = !DILocation(line: 294, column: 13, scope: !113)
!185 = !DILocation(line: 299, column: 13, scope: !113)
!186 = !DILocation(line: 299, scope: !113)
!187 = !DILocation(line: 300, column: 13, scope: !113)
!188 = !DILocation(line: 300, scope: !113)
!189 = !DILocation(line: 301, column: 13, scope: !113)
!190 = !DILocation(line: 306, column: 13, scope: !113)
!191 = !DILocation(line: 306, scope: !113)
!192 = !DILocation(line: 307, column: 13, scope: !113)
!193 = !DILocation(line: 307, scope: !113)
!194 = !DILocation(line: 321, column: 13, scope: !113)
!195 = !DILocation(line: 310, column: 25, scope: !113)
!196 = !DILocation(line: 314, column: 13, scope: !113)
!197 = !DILocation(line: 314, scope: !113)
!198 = !DILocation(line: 317, column: 25, scope: !113)
!199 = !DILocation(line: 326, column: 13, scope: !113)
!200 = !DILocation(line: 326, scope: !113)
!201 = !DILocation(line: 327, column: 13, scope: !113)
!202 = !DILocation(line: 327, scope: !113)
!203 = !DILocation(line: 328, column: 13, scope: !113)
!204 = !DILocation(line: 328, scope: !113)
!205 = !DILocation(line: 329, column: 13, scope: !113)
!206 = !DILocation(line: 334, column: 13, scope: !113)
!207 = !DILocation(line: 334, scope: !113)
!208 = !DILocation(line: 335, column: 13, scope: !113)
!209 = !DILocation(line: 338, column: 13, scope: !113)
!210 = !DILocation(line: 338, scope: !113)
!211 = !DILocation(line: 339, column: 13, scope: !113)
!212 = !DILocation(line: 339, scope: !113)
!213 = !DILocation(line: 340, column: 13, scope: !113)
!214 = !DILocation(line: 345, column: 13, scope: !113)
!215 = !DILocation(line: 345, scope: !113)
!216 = !DILocation(line: 346, column: 13, scope: !113)
!217 = !DILocation(line: 346, scope: !113)
!218 = !DILocation(line: 347, column: 13, scope: !113)
!219 = !DILocation(line: 364, column: 13, scope: !113)
!220 = !DILocation(line: 348, column: 17, scope: !113)
!221 = !DILocation(line: 348, scope: !113)
!222 = !DILocation(line: 349, column: 17, scope: !113)
!223 = !DILocation(line: 349, scope: !113)
!224 = !DILocation(line: 356, column: 13, scope: !113)
!225 = !DILocation(line: 356, scope: !113)
!226 = !DILocation(line: 359, column: 32, scope: !113)
!227 = !DILocation(line: 371, column: 13, scope: !113)
!228 = !DILocation(line: 371, scope: !113)
!229 = !DILocation(line: 372, column: 13, scope: !113)
!230 = !DILocation(line: 375, column: 13, scope: !113)
!231 = !DILocation(line: 380, column: 13, scope: !113)
!232 = !DILocation(line: 380, scope: !113)
!233 = !DILocation(line: 381, column: 13, scope: !113)
!234 = !DILocation(line: 381, scope: !113)
!235 = !DILocation(line: 382, column: 13, scope: !113)
!236 = !DILocation(line: 382, scope: !113)
!237 = !DILocation(line: 390, column: 13, scope: !113)
!238 = !DILocation(line: 385, column: 30, scope: !113)
!239 = !DILocation(line: 396, column: 13, scope: !113)
!240 = !DILocation(line: 396, scope: !113)
!241 = !DILocation(line: 397, column: 13, scope: !113)
!242 = !DILocation(line: 397, scope: !113)
!243 = !DILocation(line: 398, column: 13, scope: !113)
!244 = !DILocation(line: 413, column: 13, scope: !113)
!245 = !DILocation(line: 403, column: 17, scope: !113)
!246 = !DILocation(line: 403, scope: !113)
!247 = !DILocation(line: 404, column: 17, scope: !113)
!248 = !DILocation(line: 404, scope: !113)
!249 = !DILocation(line: 405, column: 17, scope: !113)
!250 = !DILocation(line: 405, scope: !113)
!251 = !DILocation(line: 406, column: 17, scope: !113)
!252 = !DILocation(line: 406, scope: !113)
!253 = !DILocation(line: 407, column: 17, scope: !113)
!254 = !DILocation(line: 407, scope: !113)
!255 = !DILocation(line: 408, column: 17, scope: !113)
!256 = !DILocation(line: 408, scope: !113)
!257 = !DILocation(line: 418, column: 13, scope: !113)
!258 = !DILocation(line: 418, scope: !113)
!259 = !DILocation(line: 419, column: 13, scope: !113)
!260 = !DILocation(line: 422, column: 13, scope: !113)
!261 = !DILocation(line: 422, scope: !113)
!262 = !DILocation(line: 423, column: 13, scope: !113)
!263 = !DILocation(line: 423, scope: !113)
!264 = !DILocation(line: 424, column: 13, scope: !113)
!265 = !DILocation(line: 424, scope: !113)
!266 = !DILocation(line: 425, column: 13, scope: !113)
!267 = !DILocation(line: 437, column: 13, scope: !113)
!268 = !DILocation(line: 437, scope: !113)
!269 = !DILocation(line: 438, column: 13, scope: !113)
!270 = !DILocation(line: 444, column: 13, scope: !113)
!271 = !DILocation(line: 444, scope: !113)
!272 = !DILocation(line: 445, column: 13, scope: !113)
!273 = !DILocation(line: 448, column: 13, scope: !113)
!274 = !DILocation(line: 448, scope: !113)
!275 = !DILocation(line: 449, column: 13, scope: !113)
!276 = !DILocation(line: 449, scope: !113)
!277 = !DILocation(line: 450, column: 13, scope: !113)
!278 = !DILocation(line: 455, column: 13, scope: !113)
!279 = !DILocation(line: 455, scope: !113)
!280 = !DILocation(line: 456, column: 13, scope: !113)
!281 = !DILocation(line: 456, scope: !113)
!282 = distinct !DISubprogram(name: "rewrite_block", linkageName: "rewrite_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !283)
!283 = !{!284}
!284 = !DILocalVariable(name: "out", scope: !282, file: !1, line: 585, type: !7)
!285 = !DILocation(line: 578, column: 13, scope: !286)
!286 = distinct !DISubprogram(name: "rewrite_stmt", linkageName: "rewrite_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !287)
!287 = !{!288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313}
!288 = !DILocalVariable(name: "orig_expr", scope: !286, file: !1, line: 468, type: !7)
!289 = !DILocalVariable(name: "ne", scope: !286, file: !1, line: 469, type: !7)
!290 = !DILocalVariable(name: "rv_opt", scope: !286, file: !1, line: 473, type: !7)
!291 = !DILocalVariable(name: "rpos", scope: !286, file: !1, line: 474, type: !7)
!292 = !DILocalVariable(name: "nv", scope: !286, file: !1, line: 477, type: !7)
!293 = !DILocalVariable(name: "tgt", scope: !286, file: !1, line: 490, type: !7)
!294 = !DILocalVariable(name: "val", scope: !286, file: !1, line: 491, type: !7)
!295 = !DILocalVariable(name: "nt", scope: !286, file: !1, line: 492, type: !7)
!296 = !DILocalVariable(name: "nv", scope: !286, file: !1, line: 493, type: !7)
!297 = !DILocalVariable(name: "vd_val", scope: !286, file: !1, line: 502, type: !7)
!298 = !DILocalVariable(name: "vd_pos", scope: !286, file: !1, line: 503, type: !7)
!299 = !DILocalVariable(name: "vd_name", scope: !286, file: !1, line: 504, type: !7)
!300 = !DILocalVariable(name: "vd_te", scope: !286, file: !1, line: 505, type: !7)
!301 = !DILocalVariable(name: "nv", scope: !286, file: !1, line: 508, type: !7)
!302 = !DILocalVariable(name: "cd_val", scope: !286, file: !1, line: 523, type: !7)
!303 = !DILocalVariable(name: "nv", scope: !286, file: !1, line: 524, type: !7)
!304 = !DILocalVariable(name: "new_cond", scope: !286, file: !1, line: 533, type: !7)
!305 = !DILocalVariable(name: "new_iter", scope: !286, file: !1, line: 541, type: !7)
!306 = !DILocalVariable(name: "ie", scope: !286, file: !1, line: 544, type: !7)
!307 = !DILocalVariable(name: "new_range", scope: !286, file: !1, line: 551, type: !7)
!308 = !DILocalVariable(name: "rs", scope: !286, file: !1, line: 554, type: !7)
!309 = !DILocalVariable(name: "re", scope: !286, file: !1, line: 555, type: !7)
!310 = !DILocalVariable(name: "fr_inc", scope: !286, file: !1, line: 556, type: !7)
!311 = !DILocalVariable(name: "nb", scope: !286, file: !1, line: 564, type: !7)
!312 = !DILocalVariable(name: "nc", scope: !286, file: !1, line: 573, type: !7)
!313 = !DILocalVariable(name: "nc", scope: !286, file: !1, line: 577, type: !7)
!314 = !DILocation(line: 585, column: 5, scope: !282)
!315 = !DILocation(line: 585, scope: !282)
!316 = !DILocation(line: 586, column: 5, scope: !282)
!317 = !DILocation(line: 589, column: 5, scope: !282)
!318 = !DILocation(line: 468, column: 13, scope: !286)
!319 = !DILocation(line: 468, scope: !286)
!320 = !DILocation(line: 469, column: 13, scope: !286)
!321 = !DILocation(line: 469, scope: !286)
!322 = !DILocation(line: 470, column: 13, scope: !286)
!323 = !DILocation(line: 473, column: 13, scope: !286)
!324 = !DILocation(line: 473, scope: !286)
!325 = !DILocation(line: 474, column: 13, scope: !286)
!326 = !DILocation(line: 474, scope: !286)
!327 = !DILocation(line: 483, column: 21, scope: !286)
!328 = !DILocation(line: 477, column: 21, scope: !286)
!329 = !DILocation(line: 477, scope: !286)
!330 = !DILocation(line: 478, column: 21, scope: !286)
!331 = !DILocation(line: 490, column: 13, scope: !286)
!332 = !DILocation(line: 490, scope: !286)
!333 = !DILocation(line: 491, column: 13, scope: !286)
!334 = !DILocation(line: 491, scope: !286)
!335 = !DILocation(line: 492, column: 13, scope: !286)
!336 = !DILocation(line: 492, scope: !286)
!337 = !DILocation(line: 493, column: 13, scope: !286)
!338 = !DILocation(line: 493, scope: !286)
!339 = !DILocation(line: 494, column: 13, scope: !286)
!340 = !DILocation(line: 502, column: 13, scope: !286)
!341 = !DILocation(line: 502, scope: !286)
!342 = !DILocation(line: 503, column: 13, scope: !286)
!343 = !DILocation(line: 503, scope: !286)
!344 = !DILocation(line: 504, column: 13, scope: !286)
!345 = !DILocation(line: 504, scope: !286)
!346 = !DILocation(line: 505, column: 13, scope: !286)
!347 = !DILocation(line: 505, scope: !286)
!348 = !DILocation(line: 515, column: 21, scope: !286)
!349 = !DILocation(line: 508, column: 21, scope: !286)
!350 = !DILocation(line: 508, scope: !286)
!351 = !DILocation(line: 509, column: 21, scope: !286)
!352 = !DILocation(line: 523, column: 13, scope: !286)
!353 = !DILocation(line: 523, scope: !286)
!354 = !DILocation(line: 524, column: 13, scope: !286)
!355 = !DILocation(line: 524, scope: !286)
!356 = !DILocation(line: 525, column: 13, scope: !286)
!357 = !DILocation(line: 533, column: 13, scope: !286)
!358 = !DILocation(line: 533, scope: !286)
!359 = !DILocation(line: 565, column: 13, scope: !286)
!360 = !DILocation(line: 536, column: 30, scope: !286)
!361 = !DILocation(line: 541, column: 13, scope: !286)
!362 = !DILocation(line: 541, scope: !286)
!363 = !DILocation(line: 545, column: 30, scope: !286)
!364 = !DILocation(line: 551, column: 13, scope: !286)
!365 = !DILocation(line: 551, scope: !286)
!366 = !DILocation(line: 544, column: 21, scope: !286)
!367 = !DILocation(line: 544, scope: !286)
!368 = !DILocation(line: 557, column: 31, scope: !286)
!369 = !DILocation(line: 564, column: 13, scope: !286)
!370 = !DILocation(line: 564, scope: !286)
!371 = !DILocation(line: 554, column: 21, scope: !286)
!372 = !DILocation(line: 554, scope: !286)
!373 = !DILocation(line: 555, column: 21, scope: !286)
!374 = !DILocation(line: 555, scope: !286)
!375 = !DILocation(line: 556, column: 21, scope: !286)
!376 = !DILocation(line: 556, scope: !286)
!377 = !DILocation(line: 570, column: 28, scope: !286)
!378 = !DILocation(line: 571, column: 31, scope: !286)
!379 = !DILocation(line: 573, column: 13, scope: !286)
!380 = !DILocation(line: 573, scope: !286)
!381 = !DILocation(line: 574, column: 13, scope: !286)
!382 = !DILocation(line: 577, column: 13, scope: !286)
!383 = !DILocation(line: 577, scope: !286)
!384 = distinct !DISubprogram(name: "rewrite_sync_expr", linkageName: "rewrite_sync_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !385)
!385 = !{!386}
!386 = !DILocalVariable(name: "empty", scope: !384, file: !1, line: 598, type: !7)
!387 = !DILocation(line: 598, column: 5, scope: !384)
!388 = !DILocation(line: 598, scope: !384)
!389 = !DILocation(line: 599, column: 5, scope: !384)
!390 = distinct !DISubprogram(name: "rewrite_sync_stmt", linkageName: "rewrite_sync_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !391)
!391 = !{!392}
!392 = !DILocalVariable(name: "empty", scope: !390, file: !1, line: 603, type: !7)
!393 = !DILocation(line: 603, column: 5, scope: !390)
!394 = !DILocation(line: 603, scope: !390)
!395 = !DILocation(line: 604, column: 5, scope: !390)
!396 = distinct !DISubprogram(name: "rewrite_sync_block", linkageName: "rewrite_sync_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !397)
!397 = !{!398}
!398 = !DILocalVariable(name: "empty", scope: !396, file: !1, line: 608, type: !7)
!399 = !DILocation(line: 608, column: 5, scope: !396)
!400 = !DILocation(line: 608, scope: !396)
!401 = !DILocation(line: 609, column: 5, scope: !396)
!402 = distinct !DISubprogram(name: "copy_expr", linkageName: "copy_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !403)
!403 = !{!404}
!404 = !DILocalVariable(name: "empty", scope: !402, file: !1, line: 613, type: !7)
!405 = !DILocation(line: 613, column: 5, scope: !402)
!406 = !DILocation(line: 613, scope: !402)
!407 = !DILocation(line: 614, column: 5, scope: !402)
