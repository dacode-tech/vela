; ModuleID = 'bootstrap/stage2/src/types/display.vl'
source_filename = "bootstrap/stage2/src/types/display.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"primitive type \00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"void type\00" }>
@.vstr.2 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"mutable reference to \00" }>
@.vstr.3 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"reference to \00" }>
@.vstr.4 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"slice of \00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"array[\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"] of \00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fields\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"struct \00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" with \00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"variant\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"variants\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum \00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" with \00" }>
@.vstr.15 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"function type \00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"effect\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"effects\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" with \00" }>
@.vstr.19 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"type argument\00" }>
@.vstr.20 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type arguments\00" }>
@.vstr.21 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"generic instance \00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" with \00" }>
@.vstr.23 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"type parameter \00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" + \00" }>
@.vstr.25 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"type parameter \00" }>
@.vstr.26 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c" constrained by \00" }>
@.vstr.27 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"method\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"methods\00" }>
@.vstr.29 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"trait \00" }>
@.vstr.30 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" with \00" }>
@.vstr.31 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"error type\00" }>
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"primitive\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"reference\00" }>
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.36 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.37 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.39 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"function\00" }>
@.vstr.40 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"generic instance\00" }>
@.vstr.41 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type parameter\00" }>
@.vstr.42 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.43 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.44 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"expected \00" }>
@.vstr.45 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c", got \00" }>
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.47 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.56 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" | \00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"1 \00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>

define i64 @type_description(i64 %0) !dbg !2 {
entry:
  %t = alloca i64, align 8
  store i64 %0, ptr %t, align 8
  %t1 = load i64, ptr %t, align 8, !dbg !15, !tbaa !16
  %call = call i64 @type_name(i64 %t1), !dbg !15
  %name = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %name, align 8, !dbg !15
    #dbg_declare(ptr %name, !6, !DIExpression(), !20)
  %t2 = load i64, ptr %t, align 8, !dbg !15, !tbaa !16
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %tag = and i64 %t2, 255, !dbg !15
  %match.cmp = icmp eq i64 %tag, 0, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.next128
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  ret i64 %match.val, !dbg !21

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t2, 8, !dbg !15
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call), !dbg !22
  ret i64 %concat, !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !22

match.arm3:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !23

match.next5:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !23

match.arm6:                                       ; preds = %match.next5
  %payload9 = ashr i64 %t2, 8, !dbg !23
  %s.ptr = inttoptr i64 %payload9 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !23
  %mutable = load i64, ptr %field, align 8, !dbg !23
  %cond = trunc i64 %mutable to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

match.next8:                                      ; preds = %match.next5
  %match.cmp20 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !24

then:                                             ; preds = %match.arm6
  %s.ptr10 = inttoptr i64 %payload9 to ptr, !dbg !25
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !25
  %elem = load i64, ptr %field11, align 8, !dbg !25
  %call12 = call i64 @type_name(i64 %elem), !dbg !25
  %concat13 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call12), !dbg !25
  ret i64 %concat13, !dbg !25

else:                                             ; preds = %match.arm6
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %s.ptr14 = inttoptr i64 %payload9 to ptr, !dbg !24
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !24
  %elem16 = load i64, ptr %field15, align 8, !dbg !24
  %call17 = call i64 @type_name(i64 %elem16), !dbg !24
  %concat18 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call17), !dbg !24
  ret i64 %concat18, !dbg !24

match.arm19:                                      ; preds = %match.next8
  %payload22 = ashr i64 %t2, 8, !dbg !24
  %s.ptr23 = inttoptr i64 %payload22 to ptr, !dbg !26
  %field24 = getelementptr inbounds nuw { i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !26
  %elem25 = load i64, ptr %field24, align 8, !dbg !26
  %call26 = call i64 @type_name(i64 %elem25), !dbg !26
  %concat27 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call26), !dbg !26
  ret i64 %concat27, !dbg !26

match.next21:                                     ; preds = %match.next8
  %match.cmp29 = icmp eq i64 %tag, 4, !dbg !26
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !26

match.arm28:                                      ; preds = %match.next21
  %payload31 = ashr i64 %t2, 8, !dbg !26
  %s.ptr32 = inttoptr i64 %payload31 to ptr, !dbg !27
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !27
  %size = load i64, ptr %field33, align 8, !dbg !27
  %istr = call i64 @__vela_i64_to_string(i64 %size), !dbg !27
  %concat34 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr), !dbg !27
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !27
  %s.ptr36 = inttoptr i64 %payload31 to ptr, !dbg !27
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !27
  %elem38 = load i64, ptr %field37, align 8, !dbg !27
  %call39 = call i64 @type_name(i64 %elem38), !dbg !27
  %concat40 = call i64 @__vela_string_concat(i64 %concat35, i64 %call39), !dbg !27
  ret i64 %concat40, !dbg !27

match.next30:                                     ; preds = %match.next21
  %match.cmp42 = icmp eq i64 %tag, 5, !dbg !27
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !27

match.arm41:                                      ; preds = %match.next30
  %payload44 = ashr i64 %t2, 8, !dbg !27
  %s.ptr45 = inttoptr i64 %payload44 to ptr, !dbg !28
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !28
  %fields = load i64, ptr %field46, align 8, !dbg !28
  %call47 = call i64 @List.len(i64 %fields), !dbg !28
  %call48 = call i64 @count_phrase(i64 %call47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !28
  %fields49 = alloca i64, align 8, !dbg !28
  store i64 %call48, ptr %fields49, align 8, !dbg !28
    #dbg_declare(ptr %fields49, !8, !DIExpression(), !29)
  %concat50 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call), !dbg !30
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !30
  %concat52 = call i64 @__vela_string_concat(i64 %concat51, i64 %call48), !dbg !30
  ret i64 %concat52, !dbg !30

match.next43:                                     ; preds = %match.next30
  %match.cmp54 = icmp eq i64 %tag, 6, !dbg !30
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !30

match.arm53:                                      ; preds = %match.next43
  %payload56 = ashr i64 %t2, 8, !dbg !30
  %s.ptr57 = inttoptr i64 %payload56 to ptr, !dbg !31
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !31
  %variants = load i64, ptr %field58, align 8, !dbg !31
  %call59 = call i64 @List.len(i64 %variants), !dbg !31
  %call60 = call i64 @count_phrase(i64 %call59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !31
  %variants61 = alloca i64, align 8, !dbg !31
  store i64 %call60, ptr %variants61, align 8, !dbg !31
    #dbg_declare(ptr %variants61, !9, !DIExpression(), !32)
  %concat62 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call), !dbg !33
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !33
  %concat64 = call i64 @__vela_string_concat(i64 %concat63, i64 %call60), !dbg !33
  ret i64 %concat64, !dbg !33

match.next55:                                     ; preds = %match.next43
  %match.cmp66 = icmp eq i64 %tag, 7, !dbg !33
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !33

match.arm65:                                      ; preds = %match.next55
  %payload68 = ashr i64 %t2, 8, !dbg !33
  %desc = alloca i64, align 8, !dbg !34
  %concat69 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call), !dbg !34
  store i64 %concat69, ptr %desc, align 8, !dbg !34, !tbaa !16
    #dbg_declare(ptr %desc, !10, !DIExpression(), !35)
  %s.ptr70 = inttoptr i64 %payload68 to ptr, !dbg !34
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 4, !dbg !34
  %effects = load i64, ptr %field71, align 8, !dbg !34
  %call72 = call i64 @List.len(i64 %effects), !dbg !34
  %gt = icmp sgt i64 %call72, 0, !dbg !34
  %gt.i64 = zext i1 %gt to i64, !dbg !34
  %cond73 = trunc i64 %gt.i64 to i1, !dbg !34
  br i1 %cond73, label %then74, label %else75, !dbg !34

match.next67:                                     ; preds = %match.next55
  %match.cmp89 = icmp eq i64 %tag, 8, !dbg !36
  br i1 %match.cmp89, label %match.arm88, label %match.next90, !dbg !36

then74:                                           ; preds = %match.arm65
  %s.ptr77 = inttoptr i64 %payload68 to ptr, !dbg !37
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 4, !dbg !37
  %effects79 = load i64, ptr %field78, align 8, !dbg !37
  %call80 = call i64 @List.len(i64 %effects79), !dbg !37
  %call81 = call i64 @count_phrase(i64 %call80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !37
  %effects82 = alloca i64, align 8, !dbg !37
  store i64 %call81, ptr %effects82, align 8, !dbg !37
    #dbg_declare(ptr %effects82, !11, !DIExpression(), !38)
  %desc83 = load i64, ptr %desc, align 8, !dbg !39, !tbaa !16
  %istr84 = call i64 @__vela_i64_to_string(i64 %desc83), !dbg !39
  %concat85 = call i64 @__vela_string_concat(i64 %istr84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !39
  %concat86 = call i64 @__vela_string_concat(i64 %concat85, i64 %call81), !dbg !39
  store i64 %concat86, ptr %desc, align 8, !dbg !39, !tbaa !16
  br label %merge76, !dbg !39

else75:                                           ; preds = %match.arm65
  br label %merge76, !dbg !39

merge76:                                          ; preds = %else75, %then74
  %ifval = phi i64 [ %concat86, %then74 ], [ 0, %else75 ], !dbg !39
  %desc87 = load i64, ptr %desc, align 8, !dbg !36, !tbaa !16
  ret i64 %desc87, !dbg !36

match.arm88:                                      ; preds = %match.next67
  %payload91 = ashr i64 %t2, 8, !dbg !36
  %s.ptr92 = inttoptr i64 %payload91 to ptr, !dbg !40
  %field93 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr92, i32 0, i32 1, !dbg !40
  %args = load i64, ptr %field93, align 8, !dbg !40
  %call94 = call i64 @List.len(i64 %args), !dbg !40
  %call95 = call i64 @count_phrase(i64 %call94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !40
  %args96 = alloca i64, align 8, !dbg !40
  store i64 %call95, ptr %args96, align 8, !dbg !40
    #dbg_declare(ptr %args96, !12, !DIExpression(), !41)
  %concat97 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call), !dbg !42
  %concat98 = call i64 @__vela_string_concat(i64 %concat97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !42
  %concat99 = call i64 @__vela_string_concat(i64 %concat98, i64 %call95), !dbg !42
  ret i64 %concat99, !dbg !42

match.next90:                                     ; preds = %match.next67
  %match.cmp101 = icmp eq i64 %tag, 9, !dbg !42
  br i1 %match.cmp101, label %match.arm100, label %match.next102, !dbg !42

match.arm100:                                     ; preds = %match.next90
  %payload103 = ashr i64 %t2, 8, !dbg !42
  %s.ptr104 = inttoptr i64 %payload103 to ptr, !dbg !42
  %field105 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr104, i32 0, i32 1, !dbg !42
  %bounds = load i64, ptr %field105, align 8, !dbg !42
  %call106 = call i64 @List.len(i64 %bounds), !dbg !42
  %eq = icmp eq i64 %call106, 0, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond107 = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond107, label %then108, label %else109, !dbg !42

match.next102:                                    ; preds = %match.next90
  %match.cmp127 = icmp eq i64 %tag, 10, !dbg !43
  br i1 %match.cmp127, label %match.arm126, label %match.next128, !dbg !43

then108:                                          ; preds = %match.arm100
  %s.ptr111 = inttoptr i64 %payload103 to ptr, !dbg !44
  %field112 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr111, i32 0, i32 0, !dbg !44
  %name113 = load i64, ptr %field112, align 8, !dbg !44
  %concat114 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %name113), !dbg !44
  ret i64 %concat114, !dbg !44

else109:                                          ; preds = %match.arm100
  br label %merge110, !dbg !44

merge110:                                         ; preds = %else109
  %s.ptr115 = inttoptr i64 %payload103 to ptr, !dbg !45
  %field116 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr115, i32 0, i32 1, !dbg !45
  %bounds117 = load i64, ptr %field116, align 8, !dbg !45
  %call118 = call i64 @format_type_list(i64 %bounds117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !45
  %bounds119 = alloca i64, align 8, !dbg !45
  store i64 %call118, ptr %bounds119, align 8, !dbg !45
    #dbg_declare(ptr %bounds119, !13, !DIExpression(), !46)
  %s.ptr120 = inttoptr i64 %payload103 to ptr, !dbg !43
  %field121 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr120, i32 0, i32 0, !dbg !43
  %name122 = load i64, ptr %field121, align 8, !dbg !43
  %concat123 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %name122), !dbg !43
  %concat124 = call i64 @__vela_string_concat(i64 %concat123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !43
  %concat125 = call i64 @__vela_string_concat(i64 %concat124, i64 %call118), !dbg !43
  ret i64 %concat125, !dbg !43

match.arm126:                                     ; preds = %match.next102
  %payload129 = ashr i64 %t2, 8, !dbg !43
  %s.ptr130 = inttoptr i64 %payload129 to ptr, !dbg !47
  %field131 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 1, !dbg !47
  %methods = load i64, ptr %field131, align 8, !dbg !47
  %call132 = call i64 @List.len(i64 %methods), !dbg !47
  %call133 = call i64 @count_phrase(i64 %call132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !47
  %methods134 = alloca i64, align 8, !dbg !47
  store i64 %call133, ptr %methods134, align 8, !dbg !47
    #dbg_declare(ptr %methods134, !14, !DIExpression(), !48)
  %concat135 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call), !dbg !49
  %concat136 = call i64 @__vela_string_concat(i64 %concat135, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !49
  %concat137 = call i64 @__vela_string_concat(i64 %concat136, i64 %call133), !dbg !49
  ret i64 %concat137, !dbg !49

match.next128:                                    ; preds = %match.next102
  %match.cmp139 = icmp eq i64 %tag, 11, !dbg !49
  br i1 %match.cmp139, label %match.arm138, label %match.end, !dbg !49

match.arm138:                                     ; preds = %match.next128
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !21
}

declare i64 @type_name(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define internal i64 @count_phrase(i64 %0, i64 %1, i64 %2) !dbg !50 {
entry:
  %count = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %count, align 8, !dbg !51
  %singular = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %singular, align 8, !dbg !51
  %plural = alloca i64, align 8, !dbg !51
  store i64 %2, ptr %plural, align 8, !dbg !51
  %count1 = load i64, ptr %count, align 8, !dbg !51, !tbaa !16
  %eq = icmp eq i64 %count1, 1, !dbg !51
  %eq.i64 = zext i1 %eq to i64, !dbg !51
  %cond = trunc i64 %eq.i64 to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  %singular2 = load i64, ptr %singular, align 8, !dbg !53, !tbaa !16
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 %singular2), !dbg !53
  ret i64 %concat, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %count3 = load i64, ptr %count, align 8, !dbg !54, !tbaa !16
  %istr = call i64 @__vela_i64_to_string(i64 %count3), !dbg !54
  %concat4 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !54
  %plural5 = load i64, ptr %plural, align 8, !dbg !54, !tbaa !16
  %concat6 = call i64 @__vela_string_concat(i64 %concat4, i64 %plural5), !dbg !54
  ret i64 %concat6, !dbg !54
}

declare i64 @List.len(i64)

define i64 @format_type_list(i64 %0, i64 %1) !dbg !55 {
entry:
  %types = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %types, align 8, !dbg !58
  %separator = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %separator, align 8, !dbg !58
  %out = alloca i64, align 8, !dbg !60
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !60, !tbaa !16
    #dbg_declare(ptr %out, !57, !DIExpression(), !61)
  %types1 = load i64, ptr %types, align 8, !dbg !62, !tbaa !16
  %tlen = call i64 @__typed_list_len(i64 %types1), !dbg !62
  %i = alloca i64, align 8, !dbg !62
  store i64 0, ptr %i, align 8, !dbg !62
  br label %for.cond, !dbg !62

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !62
  %cmp = icmp slt i64 %i2, %tlen, !dbg !62
  br i1 %cmp, label %for.body, label %for.end, !dbg !62

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !62, !tbaa !16
  %gt = icmp sgt i64 %i3, 0, !dbg !62
  %gt.i64 = zext i1 %gt to i64, !dbg !62
  %cond = trunc i64 %gt.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !63
  %i.next = add i64 %i.cur, 1, !dbg !63
  store i64 %i.next, ptr %i, align 8, !dbg !63
  br label %for.cond, !dbg !63

for.end:                                          ; preds = %for.cond
  %out10 = load i64, ptr %out, align 8, !dbg !64, !tbaa !16
  ret i64 %out10, !dbg !64

then:                                             ; preds = %for.body
  %out4 = load i64, ptr %out, align 8, !dbg !65, !tbaa !16
  %separator5 = load i64, ptr %separator, align 8, !dbg !65, !tbaa !16
  %concat = call i64 @__vela_string_concat(i64 %out4, i64 %separator5), !dbg !65
  store i64 %concat, ptr %out, align 8, !dbg !65, !tbaa !16
  br label %merge, !dbg !65

else:                                             ; preds = %for.body
  br label %merge, !dbg !65

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !65
  %out6 = load i64, ptr %out, align 8, !dbg !63, !tbaa !16
  %types7 = load i64, ptr %types, align 8, !dbg !63, !tbaa !16
  %i8 = load i64, ptr %i, align 8, !dbg !63, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %types7, i64 %i8), !dbg !63
  %call = call i64 @type_name(i64 %tget), !dbg !63
  %concat9 = call i64 @__vela_string_concat(i64 %out6, i64 %call), !dbg !63
  store i64 %concat9, ptr %out, align 8, !dbg !63, !tbaa !16
  br label %for.inc, !dbg !63
}

define i64 @type_kind_name(i64 %0) !dbg !66 {
entry:
  %t = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %t, align 8, !dbg !21
  %t1 = load i64, ptr %t, align 8, !dbg !21, !tbaa !16
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %t1, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; preds = %match.next39
  %match.val = load i64, ptr %match.res, align 8, !dbg !67
  ret i64 %match.val, !dbg !67

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !68

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !68
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !68

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !69

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !69
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !69

match.arm5:                                       ; preds = %match.next4
  %payload8 = ashr i64 %t1, 8, !dbg !69
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !70

match.next7:                                      ; preds = %match.next4
  %match.cmp10 = icmp eq i64 %tag, 3, !dbg !70
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !70

match.arm9:                                       ; preds = %match.next7
  %payload12 = ashr i64 %t1, 8, !dbg !70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !71

match.next11:                                     ; preds = %match.next7
  %match.cmp14 = icmp eq i64 %tag, 4, !dbg !71
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !71

match.arm13:                                      ; preds = %match.next11
  %payload16 = ashr i64 %t1, 8, !dbg !71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !72

match.next15:                                     ; preds = %match.next11
  %match.cmp18 = icmp eq i64 %tag, 5, !dbg !72
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !72

match.arm17:                                      ; preds = %match.next15
  %payload20 = ashr i64 %t1, 8, !dbg !72
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !73

match.next19:                                     ; preds = %match.next15
  %match.cmp22 = icmp eq i64 %tag, 6, !dbg !73
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !73

match.arm21:                                      ; preds = %match.next19
  %payload24 = ashr i64 %t1, 8, !dbg !73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !74

match.next23:                                     ; preds = %match.next19
  %match.cmp26 = icmp eq i64 %tag, 7, !dbg !74
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !74

match.arm25:                                      ; preds = %match.next23
  %payload28 = ashr i64 %t1, 8, !dbg !74
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !75

match.next27:                                     ; preds = %match.next23
  %match.cmp30 = icmp eq i64 %tag, 8, !dbg !75
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !75

match.arm29:                                      ; preds = %match.next27
  %payload32 = ashr i64 %t1, 8, !dbg !75
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !76

match.next31:                                     ; preds = %match.next27
  %match.cmp34 = icmp eq i64 %tag, 9, !dbg !76
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !76

match.arm33:                                      ; preds = %match.next31
  %payload36 = ashr i64 %t1, 8, !dbg !76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !77

match.next35:                                     ; preds = %match.next31
  %match.cmp38 = icmp eq i64 %tag, 10, !dbg !77
  br i1 %match.cmp38, label %match.arm37, label %match.next39, !dbg !77

match.arm37:                                      ; preds = %match.next35
  %payload40 = ashr i64 %t1, 8, !dbg !77
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !78

match.next39:                                     ; preds = %match.next35
  %match.cmp42 = icmp eq i64 %tag, 11, !dbg !78
  br i1 %match.cmp42, label %match.arm41, label %match.end, !dbg !78

match.arm41:                                      ; preds = %match.next39
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !67
}

define i64 @format_type_mismatch(i64 %0, i64 %1) !dbg !59 {
entry:
  %expected = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %expected, align 8, !dbg !67
  %got = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %got, align 8, !dbg !67
  %expected1 = load i64, ptr %expected, align 8, !dbg !58, !tbaa !16
  %call = call i64 @type_name(i64 %expected1), !dbg !58
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %call), !dbg !58
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !58
  %got3 = load i64, ptr %got, align 8, !dbg !58, !tbaa !16
  %call4 = call i64 @type_name(i64 %got3), !dbg !58
  %concat5 = call i64 @__vela_string_concat(i64 %concat2, i64 %call4), !dbg !58
  ret i64 %concat5, !dbg !58
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @format_param_list(i64 %0) !dbg !79 {
entry:
  %params = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %params, align 8, !dbg !64
  %params1 = load i64, ptr %params, align 8, !dbg !82, !tbaa !16
  %call = call i64 @format_type_list(i64 %params1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !82
  %items = alloca i64, align 8, !dbg !82
  store i64 %call, ptr %items, align 8, !dbg !82
    #dbg_declare(ptr %items, !81, !DIExpression(), !83)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %call), !dbg !84
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !84
  ret i64 %concat2, !dbg !84
}

define i64 @format_field_list(i64 %0) !dbg !85 {
entry:
  %fields = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %fields, align 8, !dbg !84
  %lb = alloca i64, align 8, !dbg !90
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !90
    #dbg_declare(ptr %lb, !87, !DIExpression(), !91)
  %rb = alloca i64, align 8, !dbg !92
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !92
    #dbg_declare(ptr %rb, !88, !DIExpression(), !93)
  %fields1 = load i64, ptr %fields, align 8, !dbg !92, !tbaa !16
  %tlen = call i64 @__typed_list_len(i64 %fields1), !dbg !92
  %eq = icmp eq i64 %tlen, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !94
  ret i64 %concat, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %out = alloca i64, align 8, !dbg !95
  %concat2 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !95
  store i64 %concat2, ptr %out, align 8, !dbg !95, !tbaa !16
    #dbg_declare(ptr %out, !89, !DIExpression(), !96)
  %fields3 = load i64, ptr %fields, align 8, !dbg !97, !tbaa !16
  %tlen4 = call i64 @__typed_list_len(i64 %fields3), !dbg !97
  %i = alloca i64, align 8, !dbg !97
  store i64 0, ptr %i, align 8, !dbg !97
  br label %for.cond, !dbg !97

for.cond:                                         ; preds = %for.inc, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !97
  %cmp = icmp slt i64 %i5, %tlen4, !dbg !97
  br i1 %cmp, label %for.body, label %for.end, !dbg !97

for.body:                                         ; preds = %for.cond
  %i6 = load i64, ptr %i, align 8, !dbg !97, !tbaa !16
  %gt = icmp sgt i64 %i6, 0, !dbg !97
  %gt.i64 = zext i1 %gt to i64, !dbg !97
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !97
  br i1 %cond7, label %then8, label %else9, !dbg !97

for.inc:                                          ; preds = %merge10
  %i.cur = load i64, ptr %i, align 8, !dbg !98
  %i.next = add i64 %i.cur, 1, !dbg !98
  store i64 %i.next, ptr %i, align 8, !dbg !98
  br label %for.cond, !dbg !98

for.end:                                          ; preds = %for.cond
  %out25 = load i64, ptr %out, align 8, !dbg !99, !tbaa !16
  %istr26 = call i64 @__vela_i64_to_string(i64 %out25), !dbg !99
  %concat27 = call i64 @__vela_string_concat(i64 %istr26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !99
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !99
  ret i64 %concat28, !dbg !99

then8:                                            ; preds = %for.body
  %out11 = load i64, ptr %out, align 8, !dbg !100, !tbaa !16
  %istr = call i64 @__vela_i64_to_string(i64 %out11), !dbg !100
  %concat12 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !100
  store i64 %concat12, ptr %out, align 8, !dbg !100, !tbaa !16
  br label %merge10, !dbg !100

else9:                                            ; preds = %for.body
  br label %merge10, !dbg !100

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %concat12, %then8 ], [ 0, %else9 ], !dbg !100
  %out13 = load i64, ptr %out, align 8, !dbg !98, !tbaa !16
  %istr14 = call i64 @__vela_i64_to_string(i64 %out13), !dbg !98
  %fields15 = load i64, ptr %fields, align 8, !dbg !98, !tbaa !16
  %i16 = load i64, ptr %i, align 8, !dbg !98, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %fields15, i64 %i16), !dbg !98
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !98
  %name = load i64, ptr %field, align 8, !dbg !98
  %concat17 = call i64 @__vela_string_concat(i64 %istr14, i64 %name), !dbg !98
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !98
  %fields19 = load i64, ptr %fields, align 8, !dbg !98, !tbaa !16
  %i20 = load i64, ptr %i, align 8, !dbg !98, !tbaa !16
  %tget21 = call i64 @__typed_list_get_8(i64 %fields19, i64 %i20), !dbg !98
  %s.ptr22 = inttoptr i64 %tget21 to ptr, !dbg !98
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !98
  %typ = load i64, ptr %field23, align 8, !dbg !98
  %call = call i64 @type_name(i64 %typ), !dbg !98
  %concat24 = call i64 @__vela_string_concat(i64 %concat18, i64 %call), !dbg !98
  store i64 %concat24, ptr %out, align 8, !dbg !98, !tbaa !16
  br label %for.inc, !dbg !98
}

define i64 @format_variant_list(i64 %0) !dbg !101 {
entry:
  %variants = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %variants, align 8, !dbg !99
  %out = alloca i64, align 8, !dbg !104
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !104, !tbaa !16
    #dbg_declare(ptr %out, !103, !DIExpression(), !105)
  %variants1 = load i64, ptr %variants, align 8, !dbg !106, !tbaa !16
  %tlen = call i64 @__typed_list_len(i64 %variants1), !dbg !106
  %i = alloca i64, align 8, !dbg !106
  store i64 0, ptr %i, align 8, !dbg !106
  br label %for.cond, !dbg !106

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !106
  %cmp = icmp slt i64 %i2, %tlen, !dbg !106
  br i1 %cmp, label %for.body, label %for.end, !dbg !106

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !106, !tbaa !16
  %gt = icmp sgt i64 %i3, 0, !dbg !106
  %gt.i64 = zext i1 %gt to i64, !dbg !106
  %cond = trunc i64 %gt.i64 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !107
  %i.next = add i64 %i.cur, 1, !dbg !107
  store i64 %i.next, ptr %i, align 8, !dbg !107
  br label %for.cond, !dbg !107

for.end:                                          ; preds = %for.cond
  %out9 = load i64, ptr %out, align 8, !dbg !108, !tbaa !16
  ret i64 %out9, !dbg !108

then:                                             ; preds = %for.body
  %out4 = load i64, ptr %out, align 8, !dbg !109, !tbaa !16
  %concat = call i64 @__vela_string_concat(i64 %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !109
  store i64 %concat, ptr %out, align 8, !dbg !109, !tbaa !16
  br label %merge, !dbg !109

else:                                             ; preds = %for.body
  br label %merge, !dbg !109

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !109
  %out5 = load i64, ptr %out, align 8, !dbg !107, !tbaa !16
  %variants6 = load i64, ptr %variants, align 8, !dbg !107, !tbaa !16
  %i7 = load i64, ptr %i, align 8, !dbg !107, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %variants6, i64 %i7), !dbg !107
  %call = call i64 @format_variant(i64 %tget), !dbg !107
  %concat8 = call i64 @__vela_string_concat(i64 %out5, i64 %call), !dbg !107
  store i64 %concat8, ptr %out, align 8, !dbg !107, !tbaa !16
  br label %for.inc, !dbg !107
}

define internal i64 @format_variant(i64 %0) !dbg !52 {
entry:
  %variant = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %variant, align 8, !dbg !108
  %variant1 = load i64, ptr %variant, align 8, !dbg !108, !tbaa !16
  %s.ptr = inttoptr i64 %variant1 to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !108
  %types = load i64, ptr %field, align 8, !dbg !108
  %call = call i64 @List.len(i64 %types), !dbg !108
  %eq = icmp eq i64 %call, 0, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

then:                                             ; preds = %entry
  %variant2 = load i64, ptr %variant, align 8, !dbg !110, !tbaa !16
  %s.ptr3 = inttoptr i64 %variant2 to ptr, !dbg !110
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !110
  %name = load i64, ptr %field4, align 8, !dbg !110
  ret i64 %name, !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  %variant5 = load i64, ptr %variant, align 8, !dbg !51, !tbaa !16
  %s.ptr6 = inttoptr i64 %variant5 to ptr, !dbg !51
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !51
  %name8 = load i64, ptr %field7, align 8, !dbg !51
  %variant9 = load i64, ptr %variant, align 8, !dbg !51, !tbaa !16
  %s.ptr10 = inttoptr i64 %variant9 to ptr, !dbg !51
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !51
  %types12 = load i64, ptr %field11, align 8, !dbg !51
  %call13 = call i64 @format_param_list(i64 %types12), !dbg !51
  %concat = call i64 @__vela_string_concat(i64 %name8, i64 %call13), !dbg !51
  ret i64 %concat, !dbg !51
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/types/display.vl", directory: ".")
!2 = distinct !DISubprogram(name: "type_description", linkageName: "type_description", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14}
!6 = !DILocalVariable(name: "name", scope: !2, file: !1, line: 11, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fields", scope: !2, file: !1, line: 32, type: !7)
!9 = !DILocalVariable(name: "variants", scope: !2, file: !1, line: 36, type: !7)
!10 = !DILocalVariable(name: "desc", scope: !2, file: !1, line: 40, type: !7)
!11 = !DILocalVariable(name: "effects", scope: !2, file: !1, line: 42, type: !7)
!12 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 48, type: !7)
!13 = !DILocalVariable(name: "bounds", scope: !2, file: !1, line: 55, type: !7)
!14 = !DILocalVariable(name: "methods", scope: !2, file: !1, line: 59, type: !7)
!15 = !DILocation(line: 11, column: 5, scope: !2)
!16 = !{!17, !17, i64 0}
!17 = !{!"vela_i64", !18, i64 0}
!18 = !{!"omnipotent_char", !19, i64 0}
!19 = !{!"Vela TBAA"}
!20 = !DILocation(line: 11, scope: !2)
!21 = !DILocation(line: 63, column: 13, scope: !2)
!22 = !DILocation(line: 14, column: 13, scope: !2)
!23 = !DILocation(line: 17, column: 13, scope: !2)
!24 = !DILocation(line: 23, column: 13, scope: !2)
!25 = !DILocation(line: 21, column: 17, scope: !2)
!26 = !DILocation(line: 26, column: 13, scope: !2)
!27 = !DILocation(line: 29, column: 13, scope: !2)
!28 = !DILocation(line: 32, column: 13, scope: !2)
!29 = !DILocation(line: 32, scope: !2)
!30 = !DILocation(line: 33, column: 13, scope: !2)
!31 = !DILocation(line: 36, column: 13, scope: !2)
!32 = !DILocation(line: 36, scope: !2)
!33 = !DILocation(line: 37, column: 13, scope: !2)
!34 = !DILocation(line: 40, column: 13, scope: !2)
!35 = !DILocation(line: 40, scope: !2)
!36 = !DILocation(line: 45, column: 13, scope: !2)
!37 = !DILocation(line: 42, column: 17, scope: !2)
!38 = !DILocation(line: 42, scope: !2)
!39 = !DILocation(line: 43, column: 22, scope: !2)
!40 = !DILocation(line: 48, column: 13, scope: !2)
!41 = !DILocation(line: 48, scope: !2)
!42 = !DILocation(line: 49, column: 13, scope: !2)
!43 = !DILocation(line: 56, column: 13, scope: !2)
!44 = !DILocation(line: 53, column: 17, scope: !2)
!45 = !DILocation(line: 55, column: 13, scope: !2)
!46 = !DILocation(line: 55, scope: !2)
!47 = !DILocation(line: 59, column: 13, scope: !2)
!48 = !DILocation(line: 59, scope: !2)
!49 = !DILocation(line: 60, column: 13, scope: !2)
!50 = distinct !DISubprogram(name: "count_phrase", linkageName: "count_phrase", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 161, column: 5, scope: !52)
!52 = distinct !DISubprogram(name: "format_variant", linkageName: "format_variant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 166, column: 9, scope: !50)
!54 = !DILocation(line: 168, column: 5, scope: !50)
!55 = distinct !DISubprogram(name: "format_type_list", linkageName: "format_type_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57}
!57 = !DILocalVariable(name: "out", scope: !55, file: !1, line: 114, type: !7)
!58 = !DILocation(line: 110, column: 5, scope: !59)
!59 = distinct !DISubprogram(name: "format_type_mismatch", linkageName: "format_type_mismatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 114, column: 5, scope: !55)
!61 = !DILocation(line: 114, scope: !55)
!62 = !DILocation(line: 115, column: 5, scope: !55)
!63 = !DILocation(line: 119, column: 13, scope: !55)
!64 = !DILocation(line: 121, column: 5, scope: !55)
!65 = !DILocation(line: 117, column: 17, scope: !55)
!66 = distinct !DISubprogram(name: "type_kind_name", linkageName: "type_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 104, column: 13, scope: !66)
!68 = !DILocation(line: 71, column: 13, scope: !66)
!69 = !DILocation(line: 74, column: 13, scope: !66)
!70 = !DILocation(line: 77, column: 13, scope: !66)
!71 = !DILocation(line: 80, column: 13, scope: !66)
!72 = !DILocation(line: 83, column: 13, scope: !66)
!73 = !DILocation(line: 86, column: 13, scope: !66)
!74 = !DILocation(line: 89, column: 13, scope: !66)
!75 = !DILocation(line: 92, column: 13, scope: !66)
!76 = !DILocation(line: 95, column: 13, scope: !66)
!77 = !DILocation(line: 98, column: 13, scope: !66)
!78 = !DILocation(line: 101, column: 13, scope: !66)
!79 = distinct !DISubprogram(name: "format_param_list", linkageName: "format_param_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81}
!81 = !DILocalVariable(name: "items", scope: !79, file: !1, line: 125, type: !7)
!82 = !DILocation(line: 125, column: 5, scope: !79)
!83 = !DILocation(line: 125, scope: !79)
!84 = !DILocation(line: 126, column: 5, scope: !79)
!85 = distinct !DISubprogram(name: "format_field_list", linkageName: "format_field_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88, !89}
!87 = !DILocalVariable(name: "lb", scope: !85, file: !1, line: 130, type: !7)
!88 = !DILocalVariable(name: "rb", scope: !85, file: !1, line: 131, type: !7)
!89 = !DILocalVariable(name: "out", scope: !85, file: !1, line: 136, type: !7)
!90 = !DILocation(line: 130, column: 5, scope: !85)
!91 = !DILocation(line: 130, scope: !85)
!92 = !DILocation(line: 131, column: 5, scope: !85)
!93 = !DILocation(line: 131, scope: !85)
!94 = !DILocation(line: 133, column: 9, scope: !85)
!95 = !DILocation(line: 136, column: 5, scope: !85)
!96 = !DILocation(line: 136, scope: !85)
!97 = !DILocation(line: 137, column: 5, scope: !85)
!98 = !DILocation(line: 141, column: 13, scope: !85)
!99 = !DILocation(line: 143, column: 5, scope: !85)
!100 = !DILocation(line: 139, column: 17, scope: !85)
!101 = distinct !DISubprogram(name: "format_variant_list", linkageName: "format_variant_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103}
!103 = !DILocalVariable(name: "out", scope: !101, file: !1, line: 147, type: !7)
!104 = !DILocation(line: 147, column: 5, scope: !101)
!105 = !DILocation(line: 147, scope: !101)
!106 = !DILocation(line: 148, column: 5, scope: !101)
!107 = !DILocation(line: 152, column: 13, scope: !101)
!108 = !DILocation(line: 154, column: 5, scope: !101)
!109 = !DILocation(line: 150, column: 17, scope: !101)
!110 = !DILocation(line: 159, column: 9, scope: !52)
