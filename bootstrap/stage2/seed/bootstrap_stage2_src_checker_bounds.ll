; ModuleID = 'bootstrap/stage2/src/checker/bounds.vl'
source_filename = "bootstrap/stage2/src/checker/bounds.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"cannot index into type '\00" }>
@.vstr.1 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"'; expected array, slice, or string\00" }>
@.vstr.2 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"index must be an integer type, got '\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.4 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"negative index \00" }>
@.vstr.5 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c" is out of bounds\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"index \00" }>
@.vstr.7 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c" out of bounds for array of size \00" }>
@.vstr.8 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"cannot slice type '\00" }>
@.vstr.9 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"'; expected array, slice, or string\00" }>
@.vstr.10 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"slice lower bound must be integer, got '\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.12 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"slice upper bound must be integer, got '\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.14 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"negative slice lower bound \00" }>
@.vstr.15 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"negative slice upper bound \00" }>
@.vstr.16 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"slice bounds out of order: \00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" > \00" }>
@.vstr.18 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"slice upper bound \00" }>
@.vstr.19 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c" exceeds array size \00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>

define i64 @Checker.check_index_bounds(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 8
  %base_type = alloca i64, align 8
  store i64 %2, ptr %base_type, align 8
  %index_type = alloca i64, align 8
  store i64 %3, ptr %index_type, align 8
  %self1 = load i64, ptr %self, align 8, !tbaa !8
  %base_type2 = load i64, ptr %base_type, align 8, !tbaa !8
  %call = call i64 @Checker.is_indexable(i64 %self1, i64 %base_type2)
  %not.cmp = icmp eq i64 %call, 0
  %not = zext i1 %not.cmp to i64
  %cond = trunc i64 %not to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !tbaa !8
  %idx4 = load i64, ptr %idx, align 8, !tbaa !8
  %s.ptr = inttoptr i64 %idx4 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %lb_pos = load i64, ptr %field, align 8
  %base_type5 = load i64, ptr %base_type, align 8, !tbaa !8
  %call6 = call i64 @type_name(i64 %base_type5)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call6)
  %concat7 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64))
  %call8 = call i64 @Checker.error(i64 %self3, i64 %lb_pos, i64 %concat7)
  ret i64 0, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %index_type9 = load i64, ptr %index_type, align 8, !dbg !12, !tbaa !8
  %call10 = call i64 @is_integer(i64 %index_type9), !dbg !12
  %not.cmp11 = icmp eq i64 %call10, 0, !dbg !12
  %not12 = zext i1 %not.cmp11 to i64, !dbg !12
  %cond13 = trunc i64 %not12 to i1, !dbg !12
  br i1 %cond13, label %then14, label %else15, !dbg !12

then14:                                           ; preds = %merge
  %index_type17 = load i64, ptr %index_type, align 8, !dbg !12, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res, align 8, !dbg !12
  %tag = and i64 %index_type17, 255, !dbg !12
  %match.cmp = icmp eq i64 %tag, 1, !dbg !12
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !12

else15:                                           ; preds = %merge
  br label %merge16, !dbg !13

merge16:                                          ; preds = %else15
  %self32 = load i64, ptr %self, align 8, !dbg !14, !tbaa !8
  %idx33 = load i64, ptr %idx, align 8, !dbg !14, !tbaa !8
  %s.ptr34 = inttoptr i64 %idx33 to ptr, !dbg !14
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !14
  %index = load i64, ptr %field35, align 8, !dbg !14
  %call36 = call i64 @Checker.try_extract_int_literal(i64 %self32, i64 %index), !dbg !14
  %index_val = alloca i64, align 8, !dbg !14
  store i64 %call36, ptr %index_val, align 8, !dbg !14
    #dbg_declare(ptr %index_val, !6, !DIExpression(), !15)
  %match.res37 = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res37, align 8, !dbg !14
  %tag38 = and i64 %call36, 255, !dbg !14
  %tag.val = call i64 @Option.Some(), !dbg !14
  %match.cmp41 = icmp eq i64 %tag38, %tag.val, !dbg !14
  br i1 %match.cmp41, label %match.arm40, label %match.next42, !dbg !14

match.end:                                        ; preds = %match.arm21, %match.arm18, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  ret i64 0, !dbg !13

match.arm:                                        ; preds = %then14
  br label %match.end, !dbg !12

match.next:                                       ; preds = %then14
  %match.cmp19 = icmp eq i64 %tag, -1, !dbg !12
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !12

match.arm18:                                      ; preds = %match.next
  br label %match.end, !dbg !12

match.next20:                                     ; preds = %match.next
  br label %match.arm21, !dbg !12

match.arm21:                                      ; preds = %match.next20
  %self22 = load i64, ptr %self, align 8, !dbg !12, !tbaa !8
  %idx23 = load i64, ptr %idx, align 8, !dbg !12, !tbaa !8
  %s.ptr24 = inttoptr i64 %idx23 to ptr, !dbg !12
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !12
  %lb_pos26 = load i64, ptr %field25, align 8, !dbg !12
  %index_type27 = load i64, ptr %index_type, align 8, !dbg !12, !tbaa !8
  %call28 = call i64 @type_name(i64 %index_type27), !dbg !12
  %concat29 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call28), !dbg !12
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !12
  %call31 = call i64 @Checker.error(i64 %self22, i64 %lb_pos26, i64 %concat30), !dbg !12
  store i64 %call31, ptr %match.res, align 8, !dbg !12
  br label %match.end, !dbg !12

match.end39:                                      ; preds = %match.arm85, %match.next42, %match.end58
  %match.val88 = load i64, ptr %match.res37, align 8, !dbg !16
  ret i64 %match.val88, !dbg !16

match.arm40:                                      ; preds = %merge16
  %payload = ashr i64 %call36, 8, !dbg !14
  %lt = icmp slt i64 %payload, 0, !dbg !14
  %lt.i64 = zext i1 %lt to i64, !dbg !14
  %cond43 = trunc i64 %lt.i64 to i1, !dbg !14
  br i1 %cond43, label %then44, label %else45, !dbg !14

match.next42:                                     ; preds = %merge16
  %tag.val86 = call i64 @Option.None(), !dbg !16
  %match.cmp87 = icmp eq i64 %tag38, %tag.val86, !dbg !16
  br i1 %match.cmp87, label %match.arm85, label %match.end39, !dbg !16

then44:                                           ; preds = %match.arm40
  %self47 = load i64, ptr %self, align 8, !dbg !14, !tbaa !8
  %idx48 = load i64, ptr %idx, align 8, !dbg !14, !tbaa !8
  %s.ptr49 = inttoptr i64 %idx48 to ptr, !dbg !14
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 1, !dbg !14
  %lb_pos51 = load i64, ptr %field50, align 8, !dbg !14
  %istr = call i64 @__vela_i64_to_string(i64 %payload), !dbg !14
  %concat52 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %istr), !dbg !14
  %concat53 = call i64 @__vela_string_concat(i64 %concat52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !14
  %call54 = call i64 @Checker.error(i64 %self47, i64 %lb_pos51, i64 %concat53), !dbg !14
  ret i64 0, !dbg !16

else45:                                           ; preds = %match.arm40
  br label %merge46, !dbg !16

merge46:                                          ; preds = %else45
  %base_type55 = load i64, ptr %base_type, align 8, !dbg !16, !tbaa !8
  %match.res56 = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res56, align 8, !dbg !16
  %tag57 = and i64 %base_type55, 255, !dbg !16
  %match.cmp60 = icmp eq i64 %tag57, 4, !dbg !16
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !16

match.end58:                                      ; preds = %match.arm83, %merge68
  %match.val84 = load i64, ptr %match.res56, align 8, !dbg !16
  store i64 %match.val84, ptr %match.res37, align 8, !dbg !16
  br label %match.end39, !dbg !16

match.arm59:                                      ; preds = %merge46
  %payload62 = ashr i64 %base_type55, 8, !dbg !16
  %s.ptr63 = inttoptr i64 %payload62 to ptr, !dbg !16
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr63, i32 0, i32 0, !dbg !16
  %size = load i64, ptr %field64, align 8, !dbg !16
  %ge = icmp sge i64 %payload, %size, !dbg !16
  %ge.i64 = zext i1 %ge to i64, !dbg !16
  %cond65 = trunc i64 %ge.i64 to i1, !dbg !16
  br i1 %cond65, label %then66, label %else67, !dbg !16

match.next61:                                     ; preds = %merge46
  br label %match.arm83, !dbg !16

then66:                                           ; preds = %match.arm59
  %self69 = load i64, ptr %self, align 8, !dbg !16, !tbaa !8
  %idx70 = load i64, ptr %idx, align 8, !dbg !16, !tbaa !8
  %s.ptr71 = inttoptr i64 %idx70 to ptr, !dbg !16
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 1, !dbg !16
  %lb_pos73 = load i64, ptr %field72, align 8, !dbg !16
  %istr74 = call i64 @__vela_i64_to_string(i64 %payload), !dbg !16
  %concat75 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %istr74), !dbg !16
  %concat76 = call i64 @__vela_string_concat(i64 %concat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !16
  %s.ptr77 = inttoptr i64 %payload62 to ptr, !dbg !16
  %field78 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr77, i32 0, i32 0, !dbg !16
  %size79 = load i64, ptr %field78, align 8, !dbg !16
  %istr80 = call i64 @__vela_i64_to_string(i64 %size79), !dbg !16
  %concat81 = call i64 @__vela_string_concat(i64 %concat76, i64 %istr80), !dbg !16
  %call82 = call i64 @Checker.error(i64 %self69, i64 %lb_pos73, i64 %concat81), !dbg !16
  br label %merge68, !dbg !16

else67:                                           ; preds = %match.arm59
  br label %merge68, !dbg !16

merge68:                                          ; preds = %else67, %then66
  %ifval = phi i64 [ %call82, %then66 ], [ 0, %else67 ], !dbg !16
  store i64 %ifval, ptr %match.res56, align 8, !dbg !16
  br label %match.end58, !dbg !16

match.arm83:                                      ; preds = %match.next61
  br label %match.end58, !dbg !16

match.arm85:                                      ; preds = %match.next42
  br label %match.end39, !dbg !16
}

define i64 @Checker.is_indexable(i64 %0, i64 %1) !dbg !17 {
entry:
  %self = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %self, align 8, !dbg !18
  %t = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %t, align 8, !dbg !18
  %t1 = load i64, ptr %t, align 8, !dbg !18, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res, align 8, !dbg !18
  %tag = and i64 %t1, 255, !dbg !18
  %match.cmp = icmp eq i64 %tag, 4, !dbg !18
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !18

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  ret i64 %match.val, !dbg !23

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !18
  ret i64 1, !dbg !24

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !24

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %t1, 8, !dbg !24
  ret i64 1, !dbg !25

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 0, !dbg !25
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !25

match.arm6:                                       ; preds = %match.next4
  %payload9 = ashr i64 %t1, 8, !dbg !25
  %s.ptr = inttoptr i64 %payload9 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !26
  %name = load i64, ptr %field, align 8, !dbg !26
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !26
  ret i64 %streq, !dbg !26

match.next8:                                      ; preds = %match.next4
  %match.cmp11 = icmp eq i64 %tag, 2, !dbg !26
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !26

match.arm10:                                      ; preds = %match.next8
  %payload13 = ashr i64 %t1, 8, !dbg !26
  %self14 = load i64, ptr %self, align 8, !dbg !27, !tbaa !8
  %s.ptr15 = inttoptr i64 %payload13 to ptr, !dbg !27
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !27
  %elem = load i64, ptr %field16, align 8, !dbg !27
  %call = call i64 @Checker.is_indexable(i64 %self14, i64 %elem), !dbg !27
  ret i64 %call, !dbg !27

match.next12:                                     ; preds = %match.next8
  %match.cmp18 = icmp eq i64 %tag, 1, !dbg !27
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !27

match.arm17:                                      ; preds = %match.next12
  ret i64 1, !dbg !28

match.next19:                                     ; preds = %match.next12
  %match.cmp21 = icmp eq i64 %tag, -1, !dbg !28
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !28

match.arm20:                                      ; preds = %match.next19
  ret i64 1, !dbg !29

match.next22:                                     ; preds = %match.next19
  br label %match.arm23, !dbg !29

match.arm23:                                      ; preds = %match.next22
  ret i64 0, !dbg !23
}

declare i64 @Checker.error(i64, i64, i64)

declare i64 @type_name(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @is_integer(i64)

define i64 @Checker.try_extract_int_literal(i64 %0, i64 %1) !dbg !30 {
entry:
  %self = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %self, align 8, !dbg !33
  %e = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %e, align 8, !dbg !33
  %e1 = load i64, ptr %e, align 8, !dbg !33, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res, align 8, !dbg !33
  %tag = and i64 %e1, 255, !dbg !33
  %match.cmp = icmp eq i64 %tag, 1, !dbg !33
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !33

match.end:                                        ; preds = %match.end12
  %match.val39 = load i64, ptr %match.res, align 8, !dbg !35
  ret i64 %match.val39, !dbg !35

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !33
  %tag2 = call i64 @Option.Some(), !dbg !36
  %self3 = load i64, ptr %self, align 8, !dbg !36, !tbaa !8
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !36
  %value = load i64, ptr %field, align 8, !dbg !36
  %call = call i64 @Checker.parse_int_value(i64 %self3, i64 %value), !dbg !36
  %shl = shl i64 %call, 8, !dbg !36
  %enum = or i64 %shl, %tag2, !dbg !36
  ret i64 %enum, !dbg !36

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 6, !dbg !36
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !36

match.arm4:                                       ; preds = %match.next
  %payload7 = ashr i64 %e1, 8, !dbg !36
  %s.ptr8 = inttoptr i64 %payload7 to ptr, !dbg !36
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !36
  %op = load i64, ptr %field9, align 8, !dbg !36
  %match.res10 = alloca i64, align 8, !dbg !36
  store i64 0, ptr %match.res10, align 8, !dbg !36
  %tag11 = and i64 %op, 255, !dbg !36
  %match.cmp14 = icmp eq i64 %tag11, 74, !dbg !36
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !36

match.next6:                                      ; preds = %match.next
  br label %match.arm37, !dbg !37

match.end12:                                      ; preds = %match.end20
  %match.val36 = load i64, ptr %match.res10, align 8, !dbg !37
  store i64 %match.val36, ptr %match.res, align 8, !dbg !37
  br label %match.end, !dbg !37

match.arm13:                                      ; preds = %match.arm4
  %s.ptr16 = inttoptr i64 %payload7 to ptr, !dbg !36
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !36
  %x = load i64, ptr %field17, align 8, !dbg !36
  %match.res18 = alloca i64, align 8, !dbg !36
  store i64 0, ptr %match.res18, align 8, !dbg !36
  %tag19 = and i64 %x, 255, !dbg !36
  %match.cmp22 = icmp eq i64 %tag19, 1, !dbg !36
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !36

match.next15:                                     ; preds = %match.arm4
  br label %match.arm34, !dbg !38

match.end20:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res18, align 8, !dbg !38
  store i64 %match.val, ptr %match.res10, align 8, !dbg !38
  br label %match.end12, !dbg !38

match.arm21:                                      ; preds = %match.arm13
  %payload24 = ashr i64 %x, 8, !dbg !36
  %self25 = load i64, ptr %self, align 8, !dbg !39, !tbaa !8
  %s.ptr26 = inttoptr i64 %payload24 to ptr, !dbg !39
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !39
  %value28 = load i64, ptr %field27, align 8, !dbg !39
  %call29 = call i64 @Checker.parse_int_value(i64 %self25, i64 %value28), !dbg !39
  %val = alloca i64, align 8, !dbg !39
  store i64 %call29, ptr %val, align 8, !dbg !39
    #dbg_declare(ptr %val, !32, !DIExpression(), !40)
  %tag30 = call i64 @Option.Some(), !dbg !41
  %sub = sub i64 0, %call29, !dbg !41
  %shl31 = shl i64 %sub, 8, !dbg !41
  %enum32 = or i64 %shl31, %tag30, !dbg !41
  ret i64 %enum32, !dbg !41

match.next23:                                     ; preds = %match.arm13
  br label %match.arm33, !dbg !41

match.arm33:                                      ; preds = %match.next23
  %etag = call i64 @Option.None(), !dbg !38
  ret i64 %etag, !dbg !38

match.arm34:                                      ; preds = %match.next15
  %etag35 = call i64 @Option.None(), !dbg !37
  ret i64 %etag35, !dbg !37

match.arm37:                                      ; preds = %match.next6
  %etag38 = call i64 @Option.None(), !dbg !35
  ret i64 %etag38, !dbg !35
}

declare i64 @Option.Some()

declare i64 @__vela_i64_to_string(i64)

declare i64 @Option.None()

define i64 @Checker.check_slice_bounds(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !19 {
entry:
  %self = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %self, align 8, !dbg !16
  %sl = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %sl, align 8, !dbg !16
  %base_type = alloca i64, align 8, !dbg !16
  store i64 %2, ptr %base_type, align 8, !dbg !16
  %low_type = alloca i64, align 8, !dbg !16
  store i64 %3, ptr %low_type, align 8, !dbg !16
  %high_type = alloca i64, align 8, !dbg !16
  store i64 %4, ptr %high_type, align 8, !dbg !16
  %self1 = load i64, ptr %self, align 8, !dbg !16, !tbaa !8
  %base_type2 = load i64, ptr %base_type, align 8, !dbg !16, !tbaa !8
  %call = call i64 @Checker.is_indexable(i64 %self1, i64 %base_type2), !dbg !16
  %not.cmp = icmp eq i64 %call, 0, !dbg !16
  %not = zext i1 %not.cmp to i64, !dbg !16
  %cond = trunc i64 %not to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !16, !tbaa !8
  %sl4 = load i64, ptr %sl, align 8, !dbg !16, !tbaa !8
  %s.ptr = inttoptr i64 %sl4 to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  %lb_pos = load i64, ptr %field, align 8, !dbg !16
  %base_type5 = load i64, ptr %base_type, align 8, !dbg !16, !tbaa !8
  %call6 = call i64 @type_name(i64 %base_type5), !dbg !16
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call6), !dbg !16
  %concat7 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !16
  %call8 = call i64 @Checker.error(i64 %self3, i64 %lb_pos, i64 %concat7), !dbg !16
  ret i64 0, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %sl9 = load i64, ptr %sl, align 8, !dbg !42, !tbaa !8
  %s.ptr10 = inttoptr i64 %sl9 to ptr, !dbg !42
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !42
  %low = load i64, ptr %field11, align 8, !dbg !42
  %match.res = alloca i64, align 8, !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  %tag = and i64 %low, 255, !dbg !42
  %tag.val = call i64 @Option.Some(), !dbg !42
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !42
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !42

match.end:                                        ; preds = %match.arm41, %match.next, %merge19
  %match.val44 = load i64, ptr %match.res, align 8, !dbg !42
  %sl45 = load i64, ptr %sl, align 8, !dbg !42, !tbaa !8
  %s.ptr46 = inttoptr i64 %sl45 to ptr, !dbg !42
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 3, !dbg !42
  %high = load i64, ptr %field47, align 8, !dbg !42
  %match.res48 = alloca i64, align 8, !dbg !42
  store i64 0, ptr %match.res48, align 8, !dbg !42
  %tag49 = and i64 %high, 255, !dbg !42
  %tag.val52 = call i64 @Option.Some(), !dbg !42
  %match.cmp53 = icmp eq i64 %tag49, %tag.val52, !dbg !42
  br i1 %match.cmp53, label %match.arm51, label %match.next54, !dbg !42

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %low, 8, !dbg !42
  %low_type12 = load i64, ptr %low_type, align 8, !dbg !42, !tbaa !8
  %call13 = call i64 @is_integer(i64 %low_type12), !dbg !42
  %not.cmp14 = icmp eq i64 %call13, 0, !dbg !42
  %not15 = zext i1 %not.cmp14 to i64, !dbg !42
  %cond16 = trunc i64 %not15 to i1, !dbg !42
  br i1 %cond16, label %then17, label %else18, !dbg !42

match.next:                                       ; preds = %merge
  %tag.val42 = call i64 @Option.None(), !dbg !42
  %match.cmp43 = icmp eq i64 %tag, %tag.val42, !dbg !42
  br i1 %match.cmp43, label %match.arm41, label %match.end, !dbg !42

then17:                                           ; preds = %match.arm
  %low_type20 = load i64, ptr %low_type, align 8, !dbg !42, !tbaa !8
  %match.res21 = alloca i64, align 8, !dbg !42
  store i64 0, ptr %match.res21, align 8, !dbg !42
  %tag22 = and i64 %low_type20, 255, !dbg !42
  %match.cmp25 = icmp eq i64 %tag22, 1, !dbg !42
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !42

else18:                                           ; preds = %match.arm
  br label %merge19, !dbg !42

merge19:                                          ; preds = %else18, %match.end23
  %ifval = phi i64 [ %match.val, %match.end23 ], [ 0, %else18 ], !dbg !42
  store i64 %ifval, ptr %match.res, align 8, !dbg !42
  br label %match.end, !dbg !42

match.end23:                                      ; preds = %match.arm30, %match.arm27, %match.arm24
  %match.val = load i64, ptr %match.res21, align 8, !dbg !42
  br label %merge19, !dbg !42

match.arm24:                                      ; preds = %then17
  br label %match.end23, !dbg !42

match.next26:                                     ; preds = %then17
  %match.cmp28 = icmp eq i64 %tag22, -1, !dbg !42
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !42

match.arm27:                                      ; preds = %match.next26
  br label %match.end23, !dbg !42

match.next29:                                     ; preds = %match.next26
  br label %match.arm30, !dbg !42

match.arm30:                                      ; preds = %match.next29
  %self31 = load i64, ptr %self, align 8, !dbg !42, !tbaa !8
  %sl32 = load i64, ptr %sl, align 8, !dbg !42, !tbaa !8
  %s.ptr33 = inttoptr i64 %sl32 to ptr, !dbg !42
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !42
  %lb_pos35 = load i64, ptr %field34, align 8, !dbg !42
  %low_type36 = load i64, ptr %low_type, align 8, !dbg !42, !tbaa !8
  %call37 = call i64 @type_name(i64 %low_type36), !dbg !42
  %concat38 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call37), !dbg !42
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !42
  %call40 = call i64 @Checker.error(i64 %self31, i64 %lb_pos35, i64 %concat39), !dbg !42
  store i64 %call40, ptr %match.res21, align 8, !dbg !42
  br label %match.end23, !dbg !42

match.arm41:                                      ; preds = %match.next
  br label %match.end, !dbg !42

match.end50:                                      ; preds = %match.arm87, %match.next54, %merge63
  %match.val90 = load i64, ptr %match.res48, align 8, !dbg !42
  %low_val = alloca i64, align 8, !dbg !43
  %etag = call i64 @Option.None(), !dbg !43
  store i64 %etag, ptr %low_val, align 8, !dbg !43, !tbaa !8
    #dbg_declare(ptr %low_val, !21, !DIExpression(), !44)
  %high_val = alloca i64, align 8, !dbg !45
  %etag91 = call i64 @Option.None(), !dbg !45
  store i64 %etag91, ptr %high_val, align 8, !dbg !45, !tbaa !8
    #dbg_declare(ptr %high_val, !22, !DIExpression(), !46)
  %sl92 = load i64, ptr %sl, align 8, !dbg !45, !tbaa !8
  %s.ptr93 = inttoptr i64 %sl92 to ptr, !dbg !45
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 2, !dbg !45
  %low95 = load i64, ptr %field94, align 8, !dbg !45
  %match.res96 = alloca i64, align 8, !dbg !45
  store i64 0, ptr %match.res96, align 8, !dbg !45
  %tag97 = and i64 %low95, 255, !dbg !45
  %tag.val100 = call i64 @Option.Some(), !dbg !45
  %match.cmp101 = icmp eq i64 %tag97, %tag.val100, !dbg !45
  br i1 %match.cmp101, label %match.arm99, label %match.next102, !dbg !45

match.arm51:                                      ; preds = %match.end
  %payload55 = ashr i64 %high, 8, !dbg !42
  %high_type56 = load i64, ptr %high_type, align 8, !dbg !42, !tbaa !8
  %call57 = call i64 @is_integer(i64 %high_type56), !dbg !42
  %not.cmp58 = icmp eq i64 %call57, 0, !dbg !42
  %not59 = zext i1 %not.cmp58 to i64, !dbg !42
  %cond60 = trunc i64 %not59 to i1, !dbg !42
  br i1 %cond60, label %then61, label %else62, !dbg !42

match.next54:                                     ; preds = %match.end
  %tag.val88 = call i64 @Option.None(), !dbg !42
  %match.cmp89 = icmp eq i64 %tag49, %tag.val88, !dbg !42
  br i1 %match.cmp89, label %match.arm87, label %match.end50, !dbg !42

then61:                                           ; preds = %match.arm51
  %high_type64 = load i64, ptr %high_type, align 8, !dbg !42, !tbaa !8
  %match.res65 = alloca i64, align 8, !dbg !42
  store i64 0, ptr %match.res65, align 8, !dbg !42
  %tag66 = and i64 %high_type64, 255, !dbg !42
  %match.cmp69 = icmp eq i64 %tag66, 1, !dbg !42
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !42

else62:                                           ; preds = %match.arm51
  br label %merge63, !dbg !42

merge63:                                          ; preds = %else62, %match.end67
  %ifval86 = phi i64 [ %match.val85, %match.end67 ], [ 0, %else62 ], !dbg !42
  store i64 %ifval86, ptr %match.res48, align 8, !dbg !42
  br label %match.end50, !dbg !42

match.end67:                                      ; preds = %match.arm74, %match.arm71, %match.arm68
  %match.val85 = load i64, ptr %match.res65, align 8, !dbg !42
  br label %merge63, !dbg !42

match.arm68:                                      ; preds = %then61
  br label %match.end67, !dbg !42

match.next70:                                     ; preds = %then61
  %match.cmp72 = icmp eq i64 %tag66, -1, !dbg !42
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !42

match.arm71:                                      ; preds = %match.next70
  br label %match.end67, !dbg !42

match.next73:                                     ; preds = %match.next70
  br label %match.arm74, !dbg !42

match.arm74:                                      ; preds = %match.next73
  %self75 = load i64, ptr %self, align 8, !dbg !42, !tbaa !8
  %sl76 = load i64, ptr %sl, align 8, !dbg !42, !tbaa !8
  %s.ptr77 = inttoptr i64 %sl76 to ptr, !dbg !42
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 1, !dbg !42
  %lb_pos79 = load i64, ptr %field78, align 8, !dbg !42
  %high_type80 = load i64, ptr %high_type, align 8, !dbg !42, !tbaa !8
  %call81 = call i64 @type_name(i64 %high_type80), !dbg !42
  %concat82 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call81), !dbg !42
  %concat83 = call i64 @__vela_string_concat(i64 %concat82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !42
  %call84 = call i64 @Checker.error(i64 %self75, i64 %lb_pos79, i64 %concat83), !dbg !42
  store i64 %call84, ptr %match.res65, align 8, !dbg !42
  br label %match.end67, !dbg !42

match.arm87:                                      ; preds = %match.next54
  br label %match.end50, !dbg !42

match.end98:                                      ; preds = %match.arm131, %match.next102, %match.end109
  %match.val134 = load i64, ptr %match.res96, align 8, !dbg !47
  %sl135 = load i64, ptr %sl, align 8, !dbg !47, !tbaa !8
  %s.ptr136 = inttoptr i64 %sl135 to ptr, !dbg !47
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 3, !dbg !47
  %high138 = load i64, ptr %field137, align 8, !dbg !47
  %match.res139 = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res139, align 8, !dbg !47
  %tag140 = and i64 %high138, 255, !dbg !47
  %tag.val143 = call i64 @Option.Some(), !dbg !47
  %match.cmp144 = icmp eq i64 %tag140, %tag.val143, !dbg !47
  br i1 %match.cmp144, label %match.arm142, label %match.next145, !dbg !47

match.arm99:                                      ; preds = %match.end50
  %payload103 = ashr i64 %low95, 8, !dbg !45
  %self104 = load i64, ptr %self, align 8, !dbg !47, !tbaa !8
  %call105 = call i64 @Checker.try_extract_int_literal(i64 %self104, i64 %payload103), !dbg !47
  store i64 %call105, ptr %low_val, align 8, !dbg !47, !tbaa !8
  %low_val106 = load i64, ptr %low_val, align 8, !dbg !47, !tbaa !8
  %match.res107 = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res107, align 8, !dbg !47
  %tag108 = and i64 %low_val106, 255, !dbg !47
  %tag.val111 = call i64 @Option.Some(), !dbg !47
  %match.cmp112 = icmp eq i64 %tag108, %tag.val111, !dbg !47
  br i1 %match.cmp112, label %match.arm110, label %match.next113, !dbg !47

match.next102:                                    ; preds = %match.end50
  %tag.val132 = call i64 @Option.None(), !dbg !47
  %match.cmp133 = icmp eq i64 %tag97, %tag.val132, !dbg !47
  br i1 %match.cmp133, label %match.arm131, label %match.end98, !dbg !47

match.end109:                                     ; preds = %match.arm127, %match.next113, %merge118
  %match.val130 = load i64, ptr %match.res107, align 8, !dbg !47
  store i64 %match.val130, ptr %match.res96, align 8, !dbg !47
  br label %match.end98, !dbg !47

match.arm110:                                     ; preds = %match.arm99
  %payload114 = ashr i64 %low_val106, 8, !dbg !47
  %lt = icmp slt i64 %payload114, 0, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond115 = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond115, label %then116, label %else117, !dbg !47

match.next113:                                    ; preds = %match.arm99
  %tag.val128 = call i64 @Option.None(), !dbg !47
  %match.cmp129 = icmp eq i64 %tag108, %tag.val128, !dbg !47
  br i1 %match.cmp129, label %match.arm127, label %match.end109, !dbg !47

then116:                                          ; preds = %match.arm110
  %self119 = load i64, ptr %self, align 8, !dbg !47, !tbaa !8
  %sl120 = load i64, ptr %sl, align 8, !dbg !47, !tbaa !8
  %s.ptr121 = inttoptr i64 %sl120 to ptr, !dbg !47
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 1, !dbg !47
  %lb_pos123 = load i64, ptr %field122, align 8, !dbg !47
  %istr = call i64 @__vela_i64_to_string(i64 %payload114), !dbg !47
  %concat124 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %istr), !dbg !47
  %call125 = call i64 @Checker.error(i64 %self119, i64 %lb_pos123, i64 %concat124), !dbg !47
  br label %merge118, !dbg !47

else117:                                          ; preds = %match.arm110
  br label %merge118, !dbg !47

merge118:                                         ; preds = %else117, %then116
  %ifval126 = phi i64 [ %call125, %then116 ], [ 0, %else117 ], !dbg !47
  store i64 %ifval126, ptr %match.res107, align 8, !dbg !47
  br label %match.end109, !dbg !47

match.arm127:                                     ; preds = %match.next113
  br label %match.end109, !dbg !47

match.arm131:                                     ; preds = %match.next102
  br label %match.end98, !dbg !47

match.end141:                                     ; preds = %match.arm177, %match.next145, %match.end152
  %match.val180 = load i64, ptr %match.res139, align 8, !dbg !18
  %low_val181 = load i64, ptr %low_val, align 8, !dbg !18, !tbaa !8
  %match.res182 = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res182, align 8, !dbg !18
  %tag183 = and i64 %low_val181, 255, !dbg !18
  %tag.val186 = call i64 @Option.Some(), !dbg !18
  %match.cmp187 = icmp eq i64 %tag183, %tag.val186, !dbg !18
  br i1 %match.cmp187, label %match.arm185, label %match.next188, !dbg !18

match.arm142:                                     ; preds = %match.end98
  %payload146 = ashr i64 %high138, 8, !dbg !47
  %self147 = load i64, ptr %self, align 8, !dbg !18, !tbaa !8
  %call148 = call i64 @Checker.try_extract_int_literal(i64 %self147, i64 %payload146), !dbg !18
  store i64 %call148, ptr %high_val, align 8, !dbg !18, !tbaa !8
  %high_val149 = load i64, ptr %high_val, align 8, !dbg !18, !tbaa !8
  %match.res150 = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res150, align 8, !dbg !18
  %tag151 = and i64 %high_val149, 255, !dbg !18
  %tag.val154 = call i64 @Option.Some(), !dbg !18
  %match.cmp155 = icmp eq i64 %tag151, %tag.val154, !dbg !18
  br i1 %match.cmp155, label %match.arm153, label %match.next156, !dbg !18

match.next145:                                    ; preds = %match.end98
  %tag.val178 = call i64 @Option.None(), !dbg !18
  %match.cmp179 = icmp eq i64 %tag140, %tag.val178, !dbg !18
  br i1 %match.cmp179, label %match.arm177, label %match.end141, !dbg !18

match.end152:                                     ; preds = %match.arm173, %match.next156, %merge163
  %match.val176 = load i64, ptr %match.res150, align 8, !dbg !18
  store i64 %match.val176, ptr %match.res139, align 8, !dbg !18
  br label %match.end141, !dbg !18

match.arm153:                                     ; preds = %match.arm142
  %payload157 = ashr i64 %high_val149, 8, !dbg !18
  %lt158 = icmp slt i64 %payload157, 0, !dbg !18
  %lt.i64159 = zext i1 %lt158 to i64, !dbg !18
  %cond160 = trunc i64 %lt.i64159 to i1, !dbg !18
  br i1 %cond160, label %then161, label %else162, !dbg !18

match.next156:                                    ; preds = %match.arm142
  %tag.val174 = call i64 @Option.None(), !dbg !18
  %match.cmp175 = icmp eq i64 %tag151, %tag.val174, !dbg !18
  br i1 %match.cmp175, label %match.arm173, label %match.end152, !dbg !18

then161:                                          ; preds = %match.arm153
  %self164 = load i64, ptr %self, align 8, !dbg !18, !tbaa !8
  %sl165 = load i64, ptr %sl, align 8, !dbg !18, !tbaa !8
  %s.ptr166 = inttoptr i64 %sl165 to ptr, !dbg !18
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr166, i32 0, i32 1, !dbg !18
  %lb_pos168 = load i64, ptr %field167, align 8, !dbg !18
  %istr169 = call i64 @__vela_i64_to_string(i64 %payload157), !dbg !18
  %concat170 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %istr169), !dbg !18
  %call171 = call i64 @Checker.error(i64 %self164, i64 %lb_pos168, i64 %concat170), !dbg !18
  br label %merge163, !dbg !18

else162:                                          ; preds = %match.arm153
  br label %merge163, !dbg !18

merge163:                                         ; preds = %else162, %then161
  %ifval172 = phi i64 [ %call171, %then161 ], [ 0, %else162 ], !dbg !18
  store i64 %ifval172, ptr %match.res150, align 8, !dbg !18
  br label %match.end152, !dbg !18

match.arm173:                                     ; preds = %match.next156
  br label %match.end152, !dbg !18

match.arm177:                                     ; preds = %match.next145
  br label %match.end141, !dbg !18

match.end184:                                     ; preds = %match.arm219, %match.next188, %match.end193
  %match.val222 = load i64, ptr %match.res182, align 8, !dbg !18
  %high_val223 = load i64, ptr %high_val, align 8, !dbg !18, !tbaa !8
  %match.res224 = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res224, align 8, !dbg !18
  %tag225 = and i64 %high_val223, 255, !dbg !18
  %tag.val228 = call i64 @Option.Some(), !dbg !18
  %match.cmp229 = icmp eq i64 %tag225, %tag.val228, !dbg !18
  br i1 %match.cmp229, label %match.arm227, label %match.next230, !dbg !18

match.arm185:                                     ; preds = %match.end141
  %payload189 = ashr i64 %low_val181, 8, !dbg !18
  %high_val190 = load i64, ptr %high_val, align 8, !dbg !18, !tbaa !8
  %match.res191 = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res191, align 8, !dbg !18
  %tag192 = and i64 %high_val190, 255, !dbg !18
  %tag.val195 = call i64 @Option.Some(), !dbg !18
  %match.cmp196 = icmp eq i64 %tag192, %tag.val195, !dbg !18
  br i1 %match.cmp196, label %match.arm194, label %match.next197, !dbg !18

match.next188:                                    ; preds = %match.end141
  %tag.val220 = call i64 @Option.None(), !dbg !18
  %match.cmp221 = icmp eq i64 %tag183, %tag.val220, !dbg !18
  br i1 %match.cmp221, label %match.arm219, label %match.end184, !dbg !18

match.end193:                                     ; preds = %match.arm215, %match.next197, %merge202
  %match.val218 = load i64, ptr %match.res191, align 8, !dbg !18
  store i64 %match.val218, ptr %match.res182, align 8, !dbg !18
  br label %match.end184, !dbg !18

match.arm194:                                     ; preds = %match.arm185
  %payload198 = ashr i64 %high_val190, 8, !dbg !18
  %gt = icmp sgt i64 %payload189, %payload198, !dbg !18
  %gt.i64 = zext i1 %gt to i64, !dbg !18
  %cond199 = trunc i64 %gt.i64 to i1, !dbg !18
  br i1 %cond199, label %then200, label %else201, !dbg !18

match.next197:                                    ; preds = %match.arm185
  %tag.val216 = call i64 @Option.None(), !dbg !18
  %match.cmp217 = icmp eq i64 %tag192, %tag.val216, !dbg !18
  br i1 %match.cmp217, label %match.arm215, label %match.end193, !dbg !18

then200:                                          ; preds = %match.arm194
  %self203 = load i64, ptr %self, align 8, !dbg !18, !tbaa !8
  %sl204 = load i64, ptr %sl, align 8, !dbg !18, !tbaa !8
  %s.ptr205 = inttoptr i64 %sl204 to ptr, !dbg !18
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 1, !dbg !18
  %lb_pos207 = load i64, ptr %field206, align 8, !dbg !18
  %istr208 = call i64 @__vela_i64_to_string(i64 %payload189), !dbg !18
  %concat209 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %istr208), !dbg !18
  %concat210 = call i64 @__vela_string_concat(i64 %concat209, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !18
  %istr211 = call i64 @__vela_i64_to_string(i64 %payload198), !dbg !18
  %concat212 = call i64 @__vela_string_concat(i64 %concat210, i64 %istr211), !dbg !18
  %call213 = call i64 @Checker.error(i64 %self203, i64 %lb_pos207, i64 %concat212), !dbg !18
  br label %merge202, !dbg !18

else201:                                          ; preds = %match.arm194
  br label %merge202, !dbg !18

merge202:                                         ; preds = %else201, %then200
  %ifval214 = phi i64 [ %call213, %then200 ], [ 0, %else201 ], !dbg !18
  store i64 %ifval214, ptr %match.res191, align 8, !dbg !18
  br label %match.end193, !dbg !18

match.arm215:                                     ; preds = %match.next197
  br label %match.end193, !dbg !18

match.arm219:                                     ; preds = %match.next188
  br label %match.end184, !dbg !18

match.end226:                                     ; preds = %match.arm265, %match.next230, %match.end235
  %match.val268 = load i64, ptr %match.res224, align 8, !dbg !18
  ret i64 %match.val268, !dbg !18

match.arm227:                                     ; preds = %match.end184
  %payload231 = ashr i64 %high_val223, 8, !dbg !18
  %base_type232 = load i64, ptr %base_type, align 8, !dbg !18, !tbaa !8
  %match.res233 = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res233, align 8, !dbg !18
  %tag234 = and i64 %base_type232, 255, !dbg !18
  %match.cmp237 = icmp eq i64 %tag234, 4, !dbg !18
  br i1 %match.cmp237, label %match.arm236, label %match.next238, !dbg !18

match.next230:                                    ; preds = %match.end184
  %tag.val266 = call i64 @Option.None(), !dbg !18
  %match.cmp267 = icmp eq i64 %tag225, %tag.val266, !dbg !18
  br i1 %match.cmp267, label %match.arm265, label %match.end226, !dbg !18

match.end235:                                     ; preds = %match.arm263, %merge247
  %match.val264 = load i64, ptr %match.res233, align 8, !dbg !18
  store i64 %match.val264, ptr %match.res224, align 8, !dbg !18
  br label %match.end226, !dbg !18

match.arm236:                                     ; preds = %match.arm227
  %payload239 = ashr i64 %base_type232, 8, !dbg !18
  %s.ptr240 = inttoptr i64 %payload239 to ptr, !dbg !18
  %field241 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr240, i32 0, i32 0, !dbg !18
  %size = load i64, ptr %field241, align 8, !dbg !18
  %gt242 = icmp sgt i64 %payload231, %size, !dbg !18
  %gt.i64243 = zext i1 %gt242 to i64, !dbg !18
  %cond244 = trunc i64 %gt.i64243 to i1, !dbg !18
  br i1 %cond244, label %then245, label %else246, !dbg !18

match.next238:                                    ; preds = %match.arm227
  br label %match.arm263, !dbg !18

then245:                                          ; preds = %match.arm236
  %self248 = load i64, ptr %self, align 8, !dbg !18, !tbaa !8
  %sl249 = load i64, ptr %sl, align 8, !dbg !18, !tbaa !8
  %s.ptr250 = inttoptr i64 %sl249 to ptr, !dbg !18
  %field251 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr250, i32 0, i32 1, !dbg !18
  %lb_pos252 = load i64, ptr %field251, align 8, !dbg !18
  %istr253 = call i64 @__vela_i64_to_string(i64 %payload231), !dbg !18
  %concat254 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %istr253), !dbg !18
  %concat255 = call i64 @__vela_string_concat(i64 %concat254, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !18
  %s.ptr256 = inttoptr i64 %payload239 to ptr, !dbg !18
  %field257 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr256, i32 0, i32 0, !dbg !18
  %size258 = load i64, ptr %field257, align 8, !dbg !18
  %istr259 = call i64 @__vela_i64_to_string(i64 %size258), !dbg !18
  %concat260 = call i64 @__vela_string_concat(i64 %concat255, i64 %istr259), !dbg !18
  %call261 = call i64 @Checker.error(i64 %self248, i64 %lb_pos252, i64 %concat260), !dbg !18
  br label %merge247, !dbg !18

else246:                                          ; preds = %match.arm236
  br label %merge247, !dbg !18

merge247:                                         ; preds = %else246, %then245
  %ifval262 = phi i64 [ %call261, %then245 ], [ 0, %else246 ], !dbg !18
  store i64 %ifval262, ptr %match.res233, align 8, !dbg !18
  br label %match.end235, !dbg !18

match.arm263:                                     ; preds = %match.next238
  br label %match.end235, !dbg !18

match.arm265:                                     ; preds = %match.next230
  br label %match.end226, !dbg !18
}

declare i64 @str_eq(i64, i64)

define i64 @Checker.element_type(i64 %0, i64 %1) !dbg !34 {
entry:
  %self = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %self, align 8, !dbg !23
  %t = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %t, align 8, !dbg !23
  %t1 = load i64, ptr %t, align 8, !dbg !23, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !23
  store i64 0, ptr %match.res, align 8, !dbg !23
  %tag = and i64 %t1, 255, !dbg !23
  %match.cmp = icmp eq i64 %tag, 4, !dbg !23
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !23

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !33
  ret i64 %match.val, !dbg !33

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !23
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  %elem = load i64, ptr %field, align 8, !dbg !48
  ret i64 %elem, !dbg !48

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !48
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !48

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %t1, 8, !dbg !48
  %s.ptr6 = inttoptr i64 %payload5 to ptr, !dbg !49
  %field7 = getelementptr inbounds nuw { i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !49
  %elem8 = load i64, ptr %field7, align 8, !dbg !49
  ret i64 %elem8, !dbg !49

match.next4:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 0, !dbg !49
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !49

match.arm9:                                       ; preds = %match.next4
  %payload12 = ashr i64 %t1, 8, !dbg !49
  %s.ptr13 = inttoptr i64 %payload12 to ptr, !dbg !49
  %field14 = getelementptr inbounds nuw { i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !49
  %name = load i64, ptr %field14, align 8, !dbg !49
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !49
  %cond = trunc i64 %streq to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

match.next11:                                     ; preds = %match.next4
  %match.cmp17 = icmp eq i64 %tag, 2, !dbg !50
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !50

then:                                             ; preds = %match.arm9
  %call = call i64 @mk_byte(), !dbg !51
  ret i64 %call, !dbg !51

else:                                             ; preds = %match.arm9
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  %call15 = call i64 @mk_void(), !dbg !50
  ret i64 %call15, !dbg !50

match.arm16:                                      ; preds = %match.next11
  %payload19 = ashr i64 %t1, 8, !dbg !50
  %self20 = load i64, ptr %self, align 8, !dbg !52, !tbaa !8
  %s.ptr21 = inttoptr i64 %payload19 to ptr, !dbg !52
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !52
  %elem23 = load i64, ptr %field22, align 8, !dbg !52
  %call24 = call i64 @Checker.element_type(i64 %self20, i64 %elem23), !dbg !52
  ret i64 %call24, !dbg !52

match.next18:                                     ; preds = %match.next11
  br label %match.arm25, !dbg !52

match.arm25:                                      ; preds = %match.next18
  %call26 = call i64 @mk_void(), !dbg !33
  ret i64 %call26, !dbg !33
}

declare i64 @mk_byte()

declare i64 @mk_void()

define i64 @Checker.parse_int_value(i64 %0, i64 %1) !dbg !53 {
entry:
  %self = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %self, align 8, !dbg !35
  %s = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %s, align 8, !dbg !35
  %s1 = load i64, ptr %s, align 8, !dbg !59, !tbaa !8
  %call = call i64 @len(i64 %s1), !dbg !59
  %len = alloca i64, align 8, !dbg !59
  store i64 %call, ptr %len, align 8, !dbg !59
    #dbg_declare(ptr %len, !55, !DIExpression(), !60)
  %eq = icmp eq i64 %call, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret i64 0, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %ge = icmp sge i64 %call, 2, !dbg !61
  %ge.i64 = zext i1 %ge to i64, !dbg !61
  %cond2 = trunc i64 %ge.i64 to i1, !dbg !61
  br i1 %cond2, label %then3, label %else4, !dbg !61

then3:                                            ; preds = %merge
  %s6 = load i64, ptr %s, align 8, !dbg !61, !tbaa !8
  %chr = call i64 @byte_at(i64 %s6, i64 0), !dbg !61
  %eq7 = icmp eq i64 %chr, 48, !dbg !61
  %eq.i648 = zext i1 %eq7 to i64, !dbg !61
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !61
  br i1 %cond9, label %then10, label %else11, !dbg !61

else4:                                            ; preds = %merge
  br label %merge5, !dbg !62

merge5:                                           ; preds = %else4, %merge12
  %ifval41 = phi i64 [ %ifval, %merge12 ], [ 0, %else4 ], !dbg !62
  %result = alloca i64, align 8, !dbg !63
  store i64 0, ptr %result, align 8, !dbg !63, !tbaa !8
    #dbg_declare(ptr %result, !57, !DIExpression(), !64)
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65
  br label %for.cond, !dbg !65

then10:                                           ; preds = %then3
  %s13 = load i64, ptr %s, align 8, !dbg !66, !tbaa !8
  %chr14 = call i64 @byte_at(i64 %s13, i64 1), !dbg !66
  %second = alloca i64, align 8, !dbg !66
  store i64 %chr14, ptr %second, align 8, !dbg !66
    #dbg_declare(ptr %second, !56, !DIExpression(), !67)
  %eq15 = icmp eq i64 %chr14, 120, !dbg !66
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !66
  %or.l = trunc i64 %eq.i6416 to i1, !dbg !66
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !66

else11:                                           ; preds = %then3
  br label %merge12, !dbg !62

merge12:                                          ; preds = %else11, %merge37
  %ifval = phi i64 [ 0, %merge37 ], [ 0, %else11 ], !dbg !62
  br label %merge5, !dbg !62

or.rhs:                                           ; preds = %then10
  %eq17 = icmp eq i64 %chr14, 88, !dbg !66
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !66
  br label %or.merge, !dbg !66

or.merge:                                         ; preds = %or.rhs, %then10
  %or = phi i64 [ 1, %then10 ], [ %eq.i6418, %or.rhs ], !dbg !66
  %cond19 = trunc i64 %or to i1, !dbg !66
  br i1 %cond19, label %then20, label %else21, !dbg !66

then20:                                           ; preds = %or.merge
  %self23 = load i64, ptr %self, align 8, !dbg !68, !tbaa !8
  %s24 = load i64, ptr %s, align 8, !dbg !68, !tbaa !8
  %call25 = call i64 @Checker.parse_hex_value(i64 %self23, i64 %s24, i64 2), !dbg !68
  ret i64 %call25, !dbg !68

else21:                                           ; preds = %or.merge
  br label %merge22, !dbg !68

merge22:                                          ; preds = %else21
  %eq26 = icmp eq i64 %chr14, 98, !dbg !68
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !68
  %or.l28 = trunc i64 %eq.i6427 to i1, !dbg !68
  br i1 %or.l28, label %or.merge30, label %or.rhs29, !dbg !68

or.rhs29:                                         ; preds = %merge22
  %eq31 = icmp eq i64 %chr14, 66, !dbg !68
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !68
  br label %or.merge30, !dbg !68

or.merge30:                                       ; preds = %or.rhs29, %merge22
  %or33 = phi i64 [ 1, %merge22 ], [ %eq.i6432, %or.rhs29 ], !dbg !68
  %cond34 = trunc i64 %or33 to i1, !dbg !68
  br i1 %cond34, label %then35, label %else36, !dbg !68

then35:                                           ; preds = %or.merge30
  %self38 = load i64, ptr %self, align 8, !dbg !62, !tbaa !8
  %s39 = load i64, ptr %s, align 8, !dbg !62, !tbaa !8
  %call40 = call i64 @Checker.parse_binary_value(i64 %self38, i64 %s39, i64 2), !dbg !62
  ret i64 %call40, !dbg !62

else36:                                           ; preds = %or.merge30
  br label %merge37, !dbg !62

merge37:                                          ; preds = %else36
  br label %merge12, !dbg !62

for.cond:                                         ; preds = %for.inc, %merge5
  %i42 = load i64, ptr %i, align 8, !dbg !65
  %cmp = icmp slt i64 %i42, %call, !dbg !65
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %for.cond
  %s43 = load i64, ptr %s, align 8, !dbg !69, !tbaa !8
  %i44 = load i64, ptr %i, align 8, !dbg !69, !tbaa !8
  %chr45 = call i64 @byte_at(i64 %s43, i64 %i44), !dbg !69
  %c = alloca i64, align 8, !dbg !69
  store i64 %chr45, ptr %c, align 8, !dbg !69
    #dbg_declare(ptr %c, !58, !DIExpression(), !70)
  %eq46 = icmp eq i64 %chr45, 95, !dbg !69
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !69
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !69
  br i1 %cond48, label %then49, label %else50, !dbg !69

for.inc:                                          ; preds = %merge51
  %i.cur = load i64, ptr %i, align 8, !dbg !71
  %i.next = add i64 %i.cur, 1, !dbg !71
  store i64 %i.next, ptr %i, align 8, !dbg !71
  br label %for.cond, !dbg !71

for.end:                                          ; preds = %for.cond
  %result66 = load i64, ptr %result, align 8, !dbg !72, !tbaa !8
  ret i64 %result66, !dbg !72

then49:                                           ; preds = %for.body
  br label %merge51, !dbg !69

else50:                                           ; preds = %for.body
  %ge52 = icmp sge i64 %chr45, 48, !dbg !69
  %ge.i6453 = zext i1 %ge52 to i64, !dbg !69
  %cond54 = trunc i64 %ge.i6453 to i1, !dbg !69
  br i1 %cond54, label %then55, label %else56, !dbg !69

merge51:                                          ; preds = %merge57, %then49
  %ifval65 = phi i64 [ 0, %then49 ], [ %ifval64, %merge57 ], !dbg !71
  br label %for.inc, !dbg !71

then55:                                           ; preds = %else50
  %le = icmp sle i64 %chr45, 57, !dbg !69
  %le.i64 = zext i1 %le to i64, !dbg !69
  %cond58 = trunc i64 %le.i64 to i1, !dbg !69
  br i1 %cond58, label %then59, label %else60, !dbg !69

else56:                                           ; preds = %else50
  br label %merge57, !dbg !71

merge57:                                          ; preds = %else56, %merge61
  %ifval64 = phi i64 [ %ifval63, %merge61 ], [ 0, %else56 ], !dbg !71
  br label %merge51, !dbg !71

then59:                                           ; preds = %then55
  %result62 = load i64, ptr %result, align 8, !dbg !71, !tbaa !8
  %mul = mul i64 %result62, 10, !dbg !71
  %sub = sub i64 %chr45, 48, !dbg !71
  %add = add i64 %mul, %sub, !dbg !71
  store i64 %add, ptr %result, align 8, !dbg !71, !tbaa !8
  br label %merge61, !dbg !71

else60:                                           ; preds = %then55
  br label %merge61, !dbg !71

merge61:                                          ; preds = %else60, %then59
  %ifval63 = phi i64 [ %add, %then59 ], [ 0, %else60 ], !dbg !71
  br label %merge57, !dbg !71
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @Checker.parse_hex_value(i64 %0, i64 %1, i64 %2) !dbg !73 {
entry:
  %self = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %self, align 8, !dbg !72
  %s = alloca i64, align 8, !dbg !72
  store i64 %1, ptr %s, align 8, !dbg !72
  %start = alloca i64, align 8, !dbg !72
  store i64 %2, ptr %start, align 8, !dbg !72
  %result = alloca i64, align 8, !dbg !77
  store i64 0, ptr %result, align 8, !dbg !77, !tbaa !8
    #dbg_declare(ptr %result, !75, !DIExpression(), !78)
  %start1 = load i64, ptr %start, align 8, !dbg !79, !tbaa !8
  %s2 = load i64, ptr %s, align 8, !dbg !79, !tbaa !8
  %call = call i64 @len(i64 %s2), !dbg !79
  %i = alloca i64, align 8, !dbg !79
  store i64 %start1, ptr %i, align 8, !dbg !79
  br label %for.cond, !dbg !79

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !79
  %cmp = icmp slt i64 %i3, %call, !dbg !79
  br i1 %cmp, label %for.body, label %for.end, !dbg !79

for.body:                                         ; preds = %for.cond
  %s4 = load i64, ptr %s, align 8, !dbg !80, !tbaa !8
  %i5 = load i64, ptr %i, align 8, !dbg !80, !tbaa !8
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !80
  %c = alloca i64, align 8, !dbg !80
  store i64 %chr, ptr %c, align 8, !dbg !80
    #dbg_declare(ptr %c, !76, !DIExpression(), !81)
  %eq = icmp eq i64 %chr, 95, !dbg !80
  %eq.i64 = zext i1 %eq to i64, !dbg !80
  %cond = trunc i64 %eq.i64 to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !82
  %i.next = add i64 %i.cur, 1, !dbg !82
  store i64 %i.next, ptr %i, align 8, !dbg !82
  br label %for.cond, !dbg !82

for.end:                                          ; preds = %for.cond
  %result48 = load i64, ptr %result, align 8, !dbg !83, !tbaa !8
  ret i64 %result48, !dbg !83

then:                                             ; preds = %for.body
  br label %merge, !dbg !80

else:                                             ; preds = %for.body
  %ge = icmp sge i64 %chr, 48, !dbg !80
  %ge.i64 = zext i1 %ge to i64, !dbg !80
  %and.l = trunc i64 %ge.i64 to i1, !dbg !80
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !80

merge:                                            ; preds = %merge41, %then
  %ifval47 = phi i64 [ 0, %then ], [ %ifval46, %merge41 ], !dbg !82
  br label %for.inc, !dbg !82

and.rhs:                                          ; preds = %else
  %le = icmp sle i64 %chr, 57, !dbg !80
  %le.i64 = zext i1 %le to i64, !dbg !80
  %and.r = trunc i64 %le.i64 to i1, !dbg !80
  br label %and.merge, !dbg !80

and.merge:                                        ; preds = %and.rhs, %else
  %and = phi i64 [ 0, %else ], [ %le.i64, %and.rhs ], !dbg !80
  %cond6 = trunc i64 %and to i1, !dbg !80
  br i1 %cond6, label %then7, label %else8, !dbg !80

then7:                                            ; preds = %and.merge
  %result10 = load i64, ptr %result, align 8, !dbg !84, !tbaa !8
  %mul = mul i64 %result10, 16, !dbg !84
  %sub = sub i64 %chr, 48, !dbg !84
  %add = add i64 %mul, %sub, !dbg !84
  store i64 %add, ptr %result, align 8, !dbg !84, !tbaa !8
  br label %merge9, !dbg !84

else8:                                            ; preds = %and.merge
  br label %merge9, !dbg !84

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ %add, %then7 ], [ 0, %else8 ], !dbg !84
  %ge11 = icmp sge i64 %chr, 97, !dbg !84
  %ge.i6412 = zext i1 %ge11 to i64, !dbg !84
  %and.l13 = trunc i64 %ge.i6412 to i1, !dbg !84
  br i1 %and.l13, label %and.rhs14, label %and.merge15, !dbg !84

and.rhs14:                                        ; preds = %merge9
  %le16 = icmp sle i64 %chr, 102, !dbg !84
  %le.i6417 = zext i1 %le16 to i64, !dbg !84
  %and.r18 = trunc i64 %le.i6417 to i1, !dbg !84
  br label %and.merge15, !dbg !84

and.merge15:                                      ; preds = %and.rhs14, %merge9
  %and19 = phi i64 [ 0, %merge9 ], [ %le.i6417, %and.rhs14 ], !dbg !84
  %cond20 = trunc i64 %and19 to i1, !dbg !84
  br i1 %cond20, label %then21, label %else22, !dbg !84

then21:                                           ; preds = %and.merge15
  %result24 = load i64, ptr %result, align 8, !dbg !85, !tbaa !8
  %mul25 = mul i64 %result24, 16, !dbg !85
  %sub26 = sub i64 %chr, 87, !dbg !85
  %add27 = add i64 %mul25, %sub26, !dbg !85
  store i64 %add27, ptr %result, align 8, !dbg !85, !tbaa !8
  br label %merge23, !dbg !85

else22:                                           ; preds = %and.merge15
  br label %merge23, !dbg !85

merge23:                                          ; preds = %else22, %then21
  %ifval28 = phi i64 [ %add27, %then21 ], [ 0, %else22 ], !dbg !85
  %ge29 = icmp sge i64 %chr, 65, !dbg !85
  %ge.i6430 = zext i1 %ge29 to i64, !dbg !85
  %and.l31 = trunc i64 %ge.i6430 to i1, !dbg !85
  br i1 %and.l31, label %and.rhs32, label %and.merge33, !dbg !85

and.rhs32:                                        ; preds = %merge23
  %le34 = icmp sle i64 %chr, 70, !dbg !85
  %le.i6435 = zext i1 %le34 to i64, !dbg !85
  %and.r36 = trunc i64 %le.i6435 to i1, !dbg !85
  br label %and.merge33, !dbg !85

and.merge33:                                      ; preds = %and.rhs32, %merge23
  %and37 = phi i64 [ 0, %merge23 ], [ %le.i6435, %and.rhs32 ], !dbg !85
  %cond38 = trunc i64 %and37 to i1, !dbg !85
  br i1 %cond38, label %then39, label %else40, !dbg !85

then39:                                           ; preds = %and.merge33
  %result42 = load i64, ptr %result, align 8, !dbg !82, !tbaa !8
  %mul43 = mul i64 %result42, 16, !dbg !82
  %sub44 = sub i64 %chr, 55, !dbg !82
  %add45 = add i64 %mul43, %sub44, !dbg !82
  store i64 %add45, ptr %result, align 8, !dbg !82, !tbaa !8
  br label %merge41, !dbg !82

else40:                                           ; preds = %and.merge33
  br label %merge41, !dbg !82

merge41:                                          ; preds = %else40, %then39
  %ifval46 = phi i64 [ %add45, %then39 ], [ 0, %else40 ], !dbg !82
  br label %merge, !dbg !82
}

define i64 @Checker.parse_binary_value(i64 %0, i64 %1, i64 %2) !dbg !86 {
entry:
  %self = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %self, align 8, !dbg !83
  %s = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %s, align 8, !dbg !83
  %start = alloca i64, align 8, !dbg !83
  store i64 %2, ptr %start, align 8, !dbg !83
  %result = alloca i64, align 8, !dbg !90
  store i64 0, ptr %result, align 8, !dbg !90, !tbaa !8
    #dbg_declare(ptr %result, !88, !DIExpression(), !91)
  %start1 = load i64, ptr %start, align 8, !dbg !92, !tbaa !8
  %s2 = load i64, ptr %s, align 8, !dbg !92, !tbaa !8
  %call = call i64 @len(i64 %s2), !dbg !92
  %i = alloca i64, align 8, !dbg !92
  store i64 %start1, ptr %i, align 8, !dbg !92
  br label %for.cond, !dbg !92

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !92
  %cmp = icmp slt i64 %i3, %call, !dbg !92
  br i1 %cmp, label %for.body, label %for.end, !dbg !92

for.body:                                         ; preds = %for.cond
  %s4 = load i64, ptr %s, align 8, !dbg !93, !tbaa !8
  %i5 = load i64, ptr %i, align 8, !dbg !93, !tbaa !8
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !93
  %c = alloca i64, align 8, !dbg !93
  store i64 %chr, ptr %c, align 8, !dbg !93
    #dbg_declare(ptr %c, !89, !DIExpression(), !94)
  %eq = icmp eq i64 %chr, 95, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !95
  %i.next = add i64 %i.cur, 1, !dbg !95
  store i64 %i.next, ptr %i, align 8, !dbg !95
  br label %for.cond, !dbg !95

for.end:                                          ; preds = %for.cond
  %result23 = load i64, ptr %result, align 8, !dbg !96, !tbaa !8
  ret i64 %result23, !dbg !96

then:                                             ; preds = %for.body
  br label %merge, !dbg !93

else:                                             ; preds = %for.body
  %eq6 = icmp eq i64 %chr, 48, !dbg !93
  %eq.i647 = zext i1 %eq6 to i64, !dbg !93
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !93
  br i1 %cond8, label %then9, label %else10, !dbg !93

merge:                                            ; preds = %merge18, %then
  %ifval22 = phi i64 [ 0, %then ], [ %ifval21, %merge18 ], !dbg !95
  br label %for.inc, !dbg !95

then9:                                            ; preds = %else
  %result12 = load i64, ptr %result, align 8, !dbg !97, !tbaa !8
  %mul = mul i64 %result12, 2, !dbg !97
  store i64 %mul, ptr %result, align 8, !dbg !97, !tbaa !8
  br label %merge11, !dbg !97

else10:                                           ; preds = %else
  br label %merge11, !dbg !97

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %mul, %then9 ], [ 0, %else10 ], !dbg !97
  %eq13 = icmp eq i64 %chr, 49, !dbg !97
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !97
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !97
  br i1 %cond15, label %then16, label %else17, !dbg !97

then16:                                           ; preds = %merge11
  %result19 = load i64, ptr %result, align 8, !dbg !95, !tbaa !8
  %mul20 = mul i64 %result19, 2, !dbg !95
  %add = add i64 %mul20, 1, !dbg !95
  store i64 %add, ptr %result, align 8, !dbg !95, !tbaa !8
  br label %merge18, !dbg !95

else17:                                           ; preds = %merge11
  br label %merge18, !dbg !95

merge18:                                          ; preds = %else17, %then16
  %ifval21 = phi i64 [ %add, %then16 ], [ 0, %else17 ], !dbg !95
  br label %merge, !dbg !95
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/bounds.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.check_index_bounds", linkageName: "Checker.check_index_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "index_val", scope: !2, file: !1, line: 39, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = !DILocation(line: 24, column: 13, scope: !2)
!13 = !DILocation(line: 35, column: 13, scope: !2)
!14 = !DILocation(line: 39, column: 9, scope: !2)
!15 = !DILocation(line: 39, scope: !2)
!16 = !DILocation(line: 44, column: 21, scope: !2)
!17 = distinct !DISubprogram(name: "Checker.is_indexable", linkageName: "Checker.is_indexable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 123, column: 26, scope: !19)
!19 = distinct !DISubprogram(name: "Checker.check_slice_bounds", linkageName: "Checker.check_slice_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21, !22}
!21 = !DILocalVariable(name: "low_val", scope: !19, file: !1, line: 103, type: !7)
!22 = !DILocalVariable(name: "high_val", scope: !19, file: !1, line: 104, type: !7)
!23 = !DILocation(line: 180, column: 20, scope: !17)
!24 = !DILocation(line: 170, column: 32, scope: !17)
!25 = !DILocation(line: 171, column: 32, scope: !17)
!26 = !DILocation(line: 173, column: 17, scope: !17)
!27 = !DILocation(line: 176, column: 17, scope: !17)
!28 = !DILocation(line: 178, column: 28, scope: !17)
!29 = !DILocation(line: 179, column: 29, scope: !17)
!30 = distinct !DISubprogram(name: "Checker.try_extract_int_literal", linkageName: "Checker.try_extract_int_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "val", scope: !30, file: !1, line: 220, type: !7)
!33 = !DILocation(line: 203, column: 17, scope: !34)
!34 = distinct !DISubprogram(name: "Checker.element_type", linkageName: "Checker.element_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 229, column: 20, scope: !30)
!36 = !DILocation(line: 213, column: 17, scope: !30)
!37 = !DILocation(line: 226, column: 28, scope: !30)
!38 = !DILocation(line: 223, column: 36, scope: !30)
!39 = !DILocation(line: 220, column: 33, scope: !30)
!40 = !DILocation(line: 220, scope: !30)
!41 = !DILocation(line: 221, column: 33, scope: !30)
!42 = !DILocation(line: 68, column: 13, scope: !19)
!43 = !DILocation(line: 103, column: 9, scope: !19)
!44 = !DILocation(line: 103, scope: !19)
!45 = !DILocation(line: 104, column: 9, scope: !19)
!46 = !DILocation(line: 104, scope: !19)
!47 = !DILocation(line: 108, column: 25, scope: !19)
!48 = !DILocation(line: 188, column: 17, scope: !34)
!49 = !DILocation(line: 191, column: 17, scope: !34)
!50 = !DILocation(line: 197, column: 17, scope: !34)
!51 = !DILocation(line: 195, column: 21, scope: !34)
!52 = !DILocation(line: 200, column: 17, scope: !34)
!53 = distinct !DISubprogram(name: "Checker.parse_int_value", linkageName: "Checker.parse_int_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56, !57, !58}
!55 = !DILocalVariable(name: "len", scope: !53, file: !1, line: 238, type: !7)
!56 = !DILocalVariable(name: "second", scope: !53, file: !1, line: 246, type: !7)
!57 = !DILocalVariable(name: "result", scope: !53, file: !1, line: 257, type: !7)
!58 = !DILocalVariable(name: "c", scope: !53, file: !1, line: 259, type: !7)
!59 = !DILocation(line: 238, column: 9, scope: !53)
!60 = !DILocation(line: 238, scope: !53)
!61 = !DILocation(line: 240, column: 13, scope: !53)
!62 = !DILocation(line: 253, column: 21, scope: !53)
!63 = !DILocation(line: 257, column: 9, scope: !53)
!64 = !DILocation(line: 257, scope: !53)
!65 = !DILocation(line: 258, column: 9, scope: !53)
!66 = !DILocation(line: 246, column: 17, scope: !53)
!67 = !DILocation(line: 246, scope: !53)
!68 = !DILocation(line: 249, column: 21, scope: !53)
!69 = !DILocation(line: 259, column: 13, scope: !53)
!70 = !DILocation(line: 259, scope: !53)
!71 = !DILocation(line: 265, column: 32, scope: !53)
!72 = !DILocation(line: 270, column: 9, scope: !53)
!73 = distinct !DISubprogram(name: "Checker.parse_hex_value", linkageName: "Checker.parse_hex_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76}
!75 = !DILocalVariable(name: "result", scope: !73, file: !1, line: 274, type: !7)
!76 = !DILocalVariable(name: "c", scope: !73, file: !1, line: 276, type: !7)
!77 = !DILocation(line: 274, column: 9, scope: !73)
!78 = !DILocation(line: 274, scope: !73)
!79 = !DILocation(line: 275, column: 9, scope: !73)
!80 = !DILocation(line: 276, column: 13, scope: !73)
!81 = !DILocation(line: 276, scope: !73)
!82 = !DILocation(line: 287, column: 28, scope: !73)
!83 = !DILocation(line: 291, column: 9, scope: !73)
!84 = !DILocation(line: 281, column: 28, scope: !73)
!85 = !DILocation(line: 284, column: 28, scope: !73)
!86 = distinct !DISubprogram(name: "Checker.parse_binary_value", linkageName: "Checker.parse_binary_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89}
!88 = !DILocalVariable(name: "result", scope: !86, file: !1, line: 295, type: !7)
!89 = !DILocalVariable(name: "c", scope: !86, file: !1, line: 297, type: !7)
!90 = !DILocation(line: 295, column: 9, scope: !86)
!91 = !DILocation(line: 295, scope: !86)
!92 = !DILocation(line: 296, column: 9, scope: !86)
!93 = !DILocation(line: 297, column: 13, scope: !86)
!94 = !DILocation(line: 297, scope: !86)
!95 = !DILocation(line: 305, column: 28, scope: !86)
!96 = !DILocation(line: 309, column: 9, scope: !86)
!97 = !DILocation(line: 302, column: 28, scope: !86)
