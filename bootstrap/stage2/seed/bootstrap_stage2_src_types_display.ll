; ModuleID = 'bootstrap/stage2/src/types/display.vl'
source_filename = "bootstrap/stage2/src/types/display.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Type = type { i8, i64 }

@.vstr = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"primitive type \00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"void type\00" }>
@.vstr.2 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"mutable reference to \00" }>
@.vstr.3 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"type_name(&r.elem)}\00" }>
@.vstr.4 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"reference to \00" }>
@.vstr.5 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"type_name(&r.elem)}\00" }>
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"slice of \00" }>
@.vstr.7 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"type_name(&s.elem)}\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"array[\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"] of \00" }>
@.vstr.10 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"type_name(&a.elem)}\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.12 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fields\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"struct \00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" with \00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"variant\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"variants\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum \00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" with \00" }>
@.vstr.19 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"function type \00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"effect\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"effects\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" with \00" }>
@.vstr.23 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"type argument\00" }>
@.vstr.24 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type arguments\00" }>
@.vstr.25 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"generic instance \00" }>
@.vstr.26 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" with \00" }>
@.vstr.27 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"type parameter \00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" + \00" }>
@.vstr.29 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"type parameter \00" }>
@.vstr.30 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c" constrained by \00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"method\00" }>
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"methods\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"trait \00" }>
@.vstr.34 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" with \00" }>
@.vstr.35 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"error type\00" }>
@.vstr.36 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"primitive\00" }>
@.vstr.37 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.38 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"reference\00" }>
@.vstr.39 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.43 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"function\00" }>
@.vstr.44 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"generic instance\00" }>
@.vstr.45 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"type parameter\00" }>
@.vstr.46 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.48 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"expected \00" }>
@.vstr.49 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"type_name(expected)}\00" }>
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c", got \00" }>
@.vstr.51 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"type_name(got)}\00" }>
@.vstr.52 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.53 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"type_name(&types[i])}\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.61 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"fields[i].name}\00" }>
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.63 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"type_name(&fields[i].typ)}\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.65 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" | \00" }>
@.vstr.67 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"format_variant(&variants[i])}\00" }>
@.vstr.68 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"format_param_list(&variant.types)}\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"1 \00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>

define ptr @type_description(ptr %0) !dbg !2 {
entry:
  %t = alloca ptr, align 8
  store ptr %0, ptr %t, align 8
  %t1 = load ptr, ptr %t, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !15
  %call = call i64 @type_name(i64 %v.i64), !dbg !15
  %name = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %name, align 8, !dbg !15
    #dbg_declare(ptr %name, !6, !DIExpression(), !16)
  %t2 = load ptr, ptr %t, align 8, !dbg !15
  %v.i643 = ptrtoint ptr %t2 to i64, !dbg !15
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %is.null = icmp eq i64 %v.i643, 0, !dbg !15
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !15

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i643 to ptr, !dbg !15
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !15
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !15
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !15
  br label %tag.done, !dbg !15

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i643, 255, !dbg !15
  br label %tag.done, !dbg !15

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !15
  %ctor.ptr = call ptr @Type.Prim(), !dbg !15
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !15
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !15
  %ctag = zext i8 %ctag.i8 to i64, !dbg !15
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.next203
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  %ret.ptr227 = inttoptr i64 %match.val to ptr, !dbg !17
  ret ptr %ret.ptr227, !dbg !17

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i643 to ptr, !dbg !15
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !15
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !15
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !18
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !18
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !18
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !18
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !18
  ret ptr %ret.ptr, !dbg !18

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Type.Void(), !dbg !18
  %ctag.ptr6 = getelementptr inbounds nuw %Type, ptr %ctor.ptr5, i32 0, i32 0, !dbg !18
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !18
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !18
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !18
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !18

match.arm4:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next10:                                     ; preds = %match.next
  %ctor.ptr12 = call ptr @Type.Ref(), !dbg !19
  %ctag.ptr13 = getelementptr inbounds nuw %Type, ptr %ctor.ptr12, i32 0, i32 0, !dbg !19
  %ctag.i814 = load i8, ptr %ctag.ptr13, align 1, !dbg !19
  %ctag15 = zext i8 %ctag.i814 to i64, !dbg !19
  %match.cmp16 = icmp eq i64 %tag, %ctag15, !dbg !19
  br i1 %match.cmp16, label %match.arm11, label %match.next17, !dbg !19

match.arm11:                                      ; preds = %match.next10
  %subj.ptr218 = inttoptr i64 %v.i643 to ptr, !dbg !19
  %pay.ptr19 = getelementptr inbounds nuw %Type, ptr %subj.ptr218, i32 0, i32 1, !dbg !19
  %payload20 = load i64, ptr %pay.ptr19, align 8, !dbg !19
  %xm.ptr = inttoptr i64 %payload20 to ptr, !dbg !19
  %fget = call i64 @RefTypeInfo.__field_get_mutable(ptr %xm.ptr), !dbg !19
  %cond = trunc i64 %fget to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

match.next17:                                     ; preds = %match.next10
  %ctor.ptr28 = call ptr @Type.Slice(), !dbg !20
  %ctag.ptr29 = getelementptr inbounds nuw %Type, ptr %ctor.ptr28, i32 0, i32 0, !dbg !20
  %ctag.i830 = load i8, ptr %ctag.ptr29, align 1, !dbg !20
  %ctag31 = zext i8 %ctag.i830 to i64, !dbg !20
  %match.cmp32 = icmp eq i64 %tag, %ctag31, !dbg !20
  br i1 %match.cmp32, label %match.arm27, label %match.next33, !dbg !20

then:                                             ; preds = %match.arm11
  %concat21 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !21
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !21
  %ret.ptr23 = inttoptr i64 %concat.i6422 to ptr, !dbg !21
  ret ptr %ret.ptr23, !dbg !21

else:                                             ; preds = %match.arm11
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %concat24 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !20
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !20
  %ret.ptr26 = inttoptr i64 %concat.i6425 to ptr, !dbg !20
  ret ptr %ret.ptr26, !dbg !20

match.arm27:                                      ; preds = %match.next17
  %subj.ptr234 = inttoptr i64 %v.i643 to ptr, !dbg !20
  %pay.ptr35 = getelementptr inbounds nuw %Type, ptr %subj.ptr234, i32 0, i32 1, !dbg !20
  %payload36 = load i64, ptr %pay.ptr35, align 8, !dbg !20
  %concat37 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !22
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !22
  %ret.ptr39 = inttoptr i64 %concat.i6438 to ptr, !dbg !22
  ret ptr %ret.ptr39, !dbg !22

match.next33:                                     ; preds = %match.next17
  %ctor.ptr41 = call ptr @Type.Array(), !dbg !22
  %ctag.ptr42 = getelementptr inbounds nuw %Type, ptr %ctor.ptr41, i32 0, i32 0, !dbg !22
  %ctag.i843 = load i8, ptr %ctag.ptr42, align 1, !dbg !22
  %ctag44 = zext i8 %ctag.i843 to i64, !dbg !22
  %match.cmp45 = icmp eq i64 %tag, %ctag44, !dbg !22
  br i1 %match.cmp45, label %match.arm40, label %match.next46, !dbg !22

match.arm40:                                      ; preds = %match.next33
  %subj.ptr247 = inttoptr i64 %v.i643 to ptr, !dbg !22
  %pay.ptr48 = getelementptr inbounds nuw %Type, ptr %subj.ptr247, i32 0, i32 1, !dbg !22
  %payload49 = load i64, ptr %pay.ptr48, align 8, !dbg !22
  %field = call i64 @ArrayTypeInfo.__field_get_size(i64 %payload49), !dbg !23
  %istr50 = call ptr @__vela_i64_to_string(i64 %field), !dbg !23
  %istr.i6451 = ptrtoint ptr %istr50 to i64, !dbg !23
  %concat52 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %istr.i6451), !dbg !23
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !23
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !23
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !23
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !23
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !23
  %ret.ptr58 = inttoptr i64 %concat.i6457 to ptr, !dbg !23
  ret ptr %ret.ptr58, !dbg !23

match.next46:                                     ; preds = %match.next33
  %ctor.ptr60 = call ptr @Type.Struct(), !dbg !23
  %ctag.ptr61 = getelementptr inbounds nuw %Type, ptr %ctor.ptr60, i32 0, i32 0, !dbg !23
  %ctag.i862 = load i8, ptr %ctag.ptr61, align 1, !dbg !23
  %ctag63 = zext i8 %ctag.i862 to i64, !dbg !23
  %match.cmp64 = icmp eq i64 %tag, %ctag63, !dbg !23
  br i1 %match.cmp64, label %match.arm59, label %match.next65, !dbg !23

match.arm59:                                      ; preds = %match.next46
  %subj.ptr266 = inttoptr i64 %v.i643 to ptr, !dbg !23
  %pay.ptr67 = getelementptr inbounds nuw %Type, ptr %subj.ptr266, i32 0, i32 1, !dbg !23
  %payload68 = load i64, ptr %pay.ptr67, align 8, !dbg !23
  %xm.ptr69 = inttoptr i64 %payload68 to ptr, !dbg !24
  %fget70 = call i64 @StructTypeInfo.__field_get_fields(ptr %xm.ptr69), !dbg !24
  %call71 = call i64 @List.len(i64 %fget70), !dbg !24
  %call72 = call ptr @count_phrase(i64 %call71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !24
  %r.nat = ptrtoint ptr %call72 to i64, !dbg !24
  %fields = alloca i64, align 8, !dbg !24
  store i64 %r.nat, ptr %fields, align 8, !dbg !24
    #dbg_declare(ptr %fields, !8, !DIExpression(), !25)
  %istr73 = call ptr @__vela_i64_to_string(i64 %call), !dbg !26
  %istr.i6474 = ptrtoint ptr %istr73 to i64, !dbg !26
  %concat75 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %istr.i6474), !dbg !26
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !26
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6476, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !26
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !26
  %concat79 = call ptr @__vela_string_concat(i64 %concat.i6478, i64 %r.nat), !dbg !26
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !26
  %ret.ptr81 = inttoptr i64 %concat.i6480 to ptr, !dbg !26
  ret ptr %ret.ptr81, !dbg !26

match.next65:                                     ; preds = %match.next46
  %ctor.ptr83 = call ptr @Type.Enum(), !dbg !26
  %ctag.ptr84 = getelementptr inbounds nuw %Type, ptr %ctor.ptr83, i32 0, i32 0, !dbg !26
  %ctag.i885 = load i8, ptr %ctag.ptr84, align 1, !dbg !26
  %ctag86 = zext i8 %ctag.i885 to i64, !dbg !26
  %match.cmp87 = icmp eq i64 %tag, %ctag86, !dbg !26
  br i1 %match.cmp87, label %match.arm82, label %match.next88, !dbg !26

match.arm82:                                      ; preds = %match.next65
  %subj.ptr289 = inttoptr i64 %v.i643 to ptr, !dbg !26
  %pay.ptr90 = getelementptr inbounds nuw %Type, ptr %subj.ptr289, i32 0, i32 1, !dbg !26
  %payload91 = load i64, ptr %pay.ptr90, align 8, !dbg !26
  %xm.ptr92 = inttoptr i64 %payload91 to ptr, !dbg !27
  %fget93 = call i64 @EnumTypeInfo.__field_get_variants(ptr %xm.ptr92), !dbg !27
  %call94 = call i64 @List.len(i64 %fget93), !dbg !27
  %call95 = call ptr @count_phrase(i64 %call94, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !27
  %r.nat96 = ptrtoint ptr %call95 to i64, !dbg !27
  %variants = alloca i64, align 8, !dbg !27
  store i64 %r.nat96, ptr %variants, align 8, !dbg !27
    #dbg_declare(ptr %variants, !9, !DIExpression(), !28)
  %istr97 = call ptr @__vela_i64_to_string(i64 %call), !dbg !29
  %istr.i6498 = ptrtoint ptr %istr97 to i64, !dbg !29
  %concat99 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %istr.i6498), !dbg !29
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !29
  %concat101 = call ptr @__vela_string_concat(i64 %concat.i64100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !29
  %concat.i64102 = ptrtoint ptr %concat101 to i64, !dbg !29
  %concat103 = call ptr @__vela_string_concat(i64 %concat.i64102, i64 %r.nat96), !dbg !29
  %concat.i64104 = ptrtoint ptr %concat103 to i64, !dbg !29
  %ret.ptr105 = inttoptr i64 %concat.i64104 to ptr, !dbg !29
  ret ptr %ret.ptr105, !dbg !29

match.next88:                                     ; preds = %match.next65
  %ctor.ptr107 = call ptr @Type.Func(), !dbg !29
  %ctag.ptr108 = getelementptr inbounds nuw %Type, ptr %ctor.ptr107, i32 0, i32 0, !dbg !29
  %ctag.i8109 = load i8, ptr %ctag.ptr108, align 1, !dbg !29
  %ctag110 = zext i8 %ctag.i8109 to i64, !dbg !29
  %match.cmp111 = icmp eq i64 %tag, %ctag110, !dbg !29
  br i1 %match.cmp111, label %match.arm106, label %match.next112, !dbg !29

match.arm106:                                     ; preds = %match.next88
  %subj.ptr2113 = inttoptr i64 %v.i643 to ptr, !dbg !29
  %pay.ptr114 = getelementptr inbounds nuw %Type, ptr %subj.ptr2113, i32 0, i32 1, !dbg !29
  %payload115 = load i64, ptr %pay.ptr114, align 8, !dbg !29
  %desc = alloca ptr, align 8, !dbg !30
  %istr116 = call ptr @__vela_i64_to_string(i64 %call), !dbg !30
  %istr.i64117 = ptrtoint ptr %istr116 to i64, !dbg !30
  %concat118 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %istr.i64117), !dbg !30
  %concat.i64119 = ptrtoint ptr %concat118 to i64, !dbg !30
  store i64 %concat.i64119, ptr %desc, align 8, !dbg !30
    #dbg_declare(ptr %desc, !10, !DIExpression(), !31)
  %xm.ptr120 = inttoptr i64 %payload115 to ptr, !dbg !30
  %fget121 = call i64 @FuncTypeInfo.__field_get_effects(ptr %xm.ptr120), !dbg !30
  %call122 = call i64 @List.len(i64 %fget121), !dbg !30
  %gt = icmp sgt i64 %call122, 0, !dbg !30
  %gt.i64 = zext i1 %gt to i64, !dbg !30
  %cond123 = trunc i64 %gt.i64 to i1, !dbg !30
  br i1 %cond123, label %then124, label %else125, !dbg !30

match.next112:                                    ; preds = %match.next88
  %ctor.ptr141 = call ptr @Type.GenericInst(), !dbg !32
  %ctag.ptr142 = getelementptr inbounds nuw %Type, ptr %ctor.ptr141, i32 0, i32 0, !dbg !32
  %ctag.i8143 = load i8, ptr %ctag.ptr142, align 1, !dbg !32
  %ctag144 = zext i8 %ctag.i8143 to i64, !dbg !32
  %match.cmp145 = icmp eq i64 %tag, %ctag144, !dbg !32
  br i1 %match.cmp145, label %match.arm140, label %match.next146, !dbg !32

then124:                                          ; preds = %match.arm106
  %xm.ptr127 = inttoptr i64 %payload115 to ptr, !dbg !33
  %fget128 = call i64 @FuncTypeInfo.__field_get_effects(ptr %xm.ptr127), !dbg !33
  %call129 = call i64 @List.len(i64 %fget128), !dbg !33
  %call130 = call ptr @count_phrase(i64 %call129, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !33
  %r.nat131 = ptrtoint ptr %call130 to i64, !dbg !33
  %effects = alloca i64, align 8, !dbg !33
  store i64 %r.nat131, ptr %effects, align 8, !dbg !33
    #dbg_declare(ptr %effects, !11, !DIExpression(), !34)
  %desc132 = load ptr, ptr %desc, align 8, !dbg !35
  %concat133 = call ptr @__vela_string_concat(ptr %desc132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !35
  %concat.i64134 = ptrtoint ptr %concat133 to i64, !dbg !35
  %concat135 = call ptr @__vela_string_concat(i64 %concat.i64134, i64 %r.nat131), !dbg !35
  %concat.i64136 = ptrtoint ptr %concat135 to i64, !dbg !35
  store i64 %concat.i64136, ptr %desc, align 8, !dbg !35
  br label %merge126, !dbg !35

else125:                                          ; preds = %match.arm106
  br label %merge126, !dbg !35

merge126:                                         ; preds = %else125, %then124
  %ifval = phi i64 [ %concat.i64136, %then124 ], [ 0, %else125 ], !dbg !35
  %desc137 = load ptr, ptr %desc, align 8, !dbg !32
  %v.i64138 = ptrtoint ptr %desc137 to i64, !dbg !32
  %ret.ptr139 = inttoptr i64 %v.i64138 to ptr, !dbg !32
  ret ptr %ret.ptr139, !dbg !32

match.arm140:                                     ; preds = %match.next112
  %subj.ptr2147 = inttoptr i64 %v.i643 to ptr, !dbg !32
  %pay.ptr148 = getelementptr inbounds nuw %Type, ptr %subj.ptr2147, i32 0, i32 1, !dbg !32
  %payload149 = load i64, ptr %pay.ptr148, align 8, !dbg !32
  %xm.ptr150 = inttoptr i64 %payload149 to ptr, !dbg !36
  %fget151 = call i64 @GenericInstInfo.__field_get_args(ptr %xm.ptr150), !dbg !36
  %call152 = call i64 @List.len(i64 %fget151), !dbg !36
  %call153 = call ptr @count_phrase(i64 %call152, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !36
  %r.nat154 = ptrtoint ptr %call153 to i64, !dbg !36
  %args = alloca i64, align 8, !dbg !36
  store i64 %r.nat154, ptr %args, align 8, !dbg !36
    #dbg_declare(ptr %args, !12, !DIExpression(), !37)
  %istr155 = call ptr @__vela_i64_to_string(i64 %call), !dbg !38
  %istr.i64156 = ptrtoint ptr %istr155 to i64, !dbg !38
  %concat157 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %istr.i64156), !dbg !38
  %concat.i64158 = ptrtoint ptr %concat157 to i64, !dbg !38
  %concat159 = call ptr @__vela_string_concat(i64 %concat.i64158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !38
  %concat.i64160 = ptrtoint ptr %concat159 to i64, !dbg !38
  %concat161 = call ptr @__vela_string_concat(i64 %concat.i64160, i64 %r.nat154), !dbg !38
  %concat.i64162 = ptrtoint ptr %concat161 to i64, !dbg !38
  %ret.ptr163 = inttoptr i64 %concat.i64162 to ptr, !dbg !38
  ret ptr %ret.ptr163, !dbg !38

match.next146:                                    ; preds = %match.next112
  %ctor.ptr165 = call ptr @Type.TypeParam(), !dbg !38
  %ctag.ptr166 = getelementptr inbounds nuw %Type, ptr %ctor.ptr165, i32 0, i32 0, !dbg !38
  %ctag.i8167 = load i8, ptr %ctag.ptr166, align 1, !dbg !38
  %ctag168 = zext i8 %ctag.i8167 to i64, !dbg !38
  %match.cmp169 = icmp eq i64 %tag, %ctag168, !dbg !38
  br i1 %match.cmp169, label %match.arm164, label %match.next170, !dbg !38

match.arm164:                                     ; preds = %match.next146
  %subj.ptr2171 = inttoptr i64 %v.i643 to ptr, !dbg !38
  %pay.ptr172 = getelementptr inbounds nuw %Type, ptr %subj.ptr2171, i32 0, i32 1, !dbg !38
  %payload173 = load i64, ptr %pay.ptr172, align 8, !dbg !38
  %xm.ptr174 = inttoptr i64 %payload173 to ptr, !dbg !38
  %fget175 = call i64 @TypeParamInfo.__field_get_bounds(ptr %xm.ptr174), !dbg !38
  %call176 = call i64 @List.len(i64 %fget175), !dbg !38
  %eq = icmp eq i64 %call176, 0, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond177 = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond177, label %then178, label %else179, !dbg !38

match.next170:                                    ; preds = %match.next146
  %ctor.ptr198 = call ptr @Type.Trait(), !dbg !39
  %ctag.ptr199 = getelementptr inbounds nuw %Type, ptr %ctor.ptr198, i32 0, i32 0, !dbg !39
  %ctag.i8200 = load i8, ptr %ctag.ptr199, align 1, !dbg !39
  %ctag201 = zext i8 %ctag.i8200 to i64, !dbg !39
  %match.cmp202 = icmp eq i64 %tag, %ctag201, !dbg !39
  br i1 %match.cmp202, label %match.arm197, label %match.next203, !dbg !39

then178:                                          ; preds = %match.arm164
  %field181 = call i64 @TypeParamInfo.__field_get_name(i64 %payload173), !dbg !40
  %concat182 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %field181), !dbg !40
  %concat.i64183 = ptrtoint ptr %concat182 to i64, !dbg !40
  %ret.ptr184 = inttoptr i64 %concat.i64183 to ptr, !dbg !40
  ret ptr %ret.ptr184, !dbg !40

else179:                                          ; preds = %match.arm164
  br label %merge180, !dbg !40

merge180:                                         ; preds = %else179
  %xm.ptr185 = inttoptr i64 %payload173 to ptr, !dbg !41
  %fget186 = call i64 @TypeParamInfo.__field_get_bounds(ptr %xm.ptr185), !dbg !41
  %a.ptr = inttoptr i64 %fget186 to ptr, !dbg !41
  %call187 = call ptr @format_type_list(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !41
  %r.nat188 = ptrtoint ptr %call187 to i64, !dbg !41
  %bounds = alloca i64, align 8, !dbg !41
  store i64 %r.nat188, ptr %bounds, align 8, !dbg !41
    #dbg_declare(ptr %bounds, !13, !DIExpression(), !42)
  %field189 = call i64 @TypeParamInfo.__field_get_name(i64 %payload173), !dbg !39
  %concat190 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %field189), !dbg !39
  %concat.i64191 = ptrtoint ptr %concat190 to i64, !dbg !39
  %concat192 = call ptr @__vela_string_concat(i64 %concat.i64191, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !39
  %concat.i64193 = ptrtoint ptr %concat192 to i64, !dbg !39
  %concat194 = call ptr @__vela_string_concat(i64 %concat.i64193, i64 %r.nat188), !dbg !39
  %concat.i64195 = ptrtoint ptr %concat194 to i64, !dbg !39
  %ret.ptr196 = inttoptr i64 %concat.i64195 to ptr, !dbg !39
  ret ptr %ret.ptr196, !dbg !39

match.arm197:                                     ; preds = %match.next170
  %subj.ptr2204 = inttoptr i64 %v.i643 to ptr, !dbg !39
  %pay.ptr205 = getelementptr inbounds nuw %Type, ptr %subj.ptr2204, i32 0, i32 1, !dbg !39
  %payload206 = load i64, ptr %pay.ptr205, align 8, !dbg !39
  %xm.ptr207 = inttoptr i64 %payload206 to ptr, !dbg !43
  %fget208 = call i64 @TraitTypeInfo.__field_get_methods(ptr %xm.ptr207), !dbg !43
  %call209 = call i64 @List.len(i64 %fget208), !dbg !43
  %call210 = call ptr @count_phrase(i64 %call209, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !43
  %r.nat211 = ptrtoint ptr %call210 to i64, !dbg !43
  %methods = alloca i64, align 8, !dbg !43
  store i64 %r.nat211, ptr %methods, align 8, !dbg !43
    #dbg_declare(ptr %methods, !14, !DIExpression(), !44)
  %istr212 = call ptr @__vela_i64_to_string(i64 %call), !dbg !45
  %istr.i64213 = ptrtoint ptr %istr212 to i64, !dbg !45
  %concat214 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %istr.i64213), !dbg !45
  %concat.i64215 = ptrtoint ptr %concat214 to i64, !dbg !45
  %concat216 = call ptr @__vela_string_concat(i64 %concat.i64215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !45
  %concat.i64217 = ptrtoint ptr %concat216 to i64, !dbg !45
  %concat218 = call ptr @__vela_string_concat(i64 %concat.i64217, i64 %r.nat211), !dbg !45
  %concat.i64219 = ptrtoint ptr %concat218 to i64, !dbg !45
  %ret.ptr220 = inttoptr i64 %concat.i64219 to ptr, !dbg !45
  ret ptr %ret.ptr220, !dbg !45

match.next203:                                    ; preds = %match.next170
  %ctor.ptr222 = call ptr @Type.Error(), !dbg !45
  %ctag.ptr223 = getelementptr inbounds nuw %Type, ptr %ctor.ptr222, i32 0, i32 0, !dbg !45
  %ctag.i8224 = load i8, ptr %ctag.ptr223, align 1, !dbg !45
  %ctag225 = zext i8 %ctag.i8224 to i64, !dbg !45
  %match.cmp226 = icmp eq i64 %tag, %ctag225, !dbg !45
  br i1 %match.cmp226, label %match.arm221, label %match.end, !dbg !45

match.arm221:                                     ; preds = %match.next203
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !17
}

declare i64 @type_name(i64)

declare ptr @Type.Prim(i64)

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @Type.Void()

declare ptr @Type.Ref(i64)

declare i64 @RefTypeInfo.__field_get_mutable(i64)

declare ptr @Type.Slice(i64)

declare ptr @Type.Array(i64)

declare i64 @ArrayTypeInfo.__field_get_size(i64)

declare ptr @Type.Struct(i64)

define internal ptr @count_phrase(i64 %0, ptr %1, ptr %2) !dbg !46 {
entry:
  %count = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %count, align 8, !dbg !47
  %singular = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %singular, align 8, !dbg !47
  %plural = alloca ptr, align 8, !dbg !47
  store ptr %2, ptr %plural, align 8, !dbg !47
  %count1 = load i64, ptr %count, align 8, !dbg !47
  %eq = icmp eq i64 %count1, 1, !dbg !47
  %eq.i64 = zext i1 %eq to i64, !dbg !47
  %cond = trunc i64 %eq.i64 to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  %singular2 = load ptr, ptr %singular, align 8, !dbg !49
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), ptr %singular2), !dbg !49
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !49
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !49
  ret ptr %ret.ptr, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %count3 = load i64, ptr %count, align 8, !dbg !50
  %istr = call ptr @__vela_i64_to_string(i64 %count3), !dbg !50
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !50
  %concat4 = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !50
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !50
  %plural6 = load ptr, ptr %plural, align 8, !dbg !50
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %plural6), !dbg !50
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !50
  %ret.ptr9 = inttoptr i64 %concat.i648 to ptr, !dbg !50
  ret ptr %ret.ptr9, !dbg !50
}

declare i64 @List.len(i64)

declare i64 @StructTypeInfo.__field_get_fields(i64)

declare ptr @Type.Enum(i64)

declare i64 @EnumTypeInfo.__field_get_variants(i64)

declare ptr @Type.Func(i64)

declare i64 @FuncTypeInfo.__field_get_effects(i64)

declare ptr @Type.GenericInst(i64)

declare i64 @GenericInstInfo.__field_get_args(i64)

declare ptr @Type.TypeParam(i64)

declare i64 @TypeParamInfo.__field_get_bounds(i64)

declare i64 @TypeParamInfo.__field_get_name(i64)

define ptr @format_type_list(ptr %0, ptr %1) !dbg !51 {
entry:
  %types = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %types, align 8, !dbg !54
  %separator = alloca ptr, align 8, !dbg !54
  store ptr %1, ptr %separator, align 8, !dbg !54
  %out = alloca ptr, align 8, !dbg !56
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !56
    #dbg_declare(ptr %out, !53, !DIExpression(), !57)
  %types1 = load i64, ptr %types, align 8, !dbg !58
  %call = call i64 @List.len(i64 %types1), !dbg !58
  %i = alloca i64, align 8, !dbg !58
  store i64 0, ptr %i, align 8, !dbg !58
  br label %for.cond, !dbg !58

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !58
  %cmp = icmp slt i64 %i2, %call, !dbg !58
  br i1 %cmp, label %for.body, label %for.end, !dbg !58

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !58
  %gt = icmp sgt i64 %i3, 0, !dbg !58
  %gt.i64 = zext i1 %gt to i64, !dbg !58
  %cond = trunc i64 %gt.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !59
  %i.next = add i64 %i.cur, 1, !dbg !59
  store i64 %i.next, ptr %i, align 8, !dbg !59
  br label %for.cond, !dbg !59

for.end:                                          ; preds = %for.cond
  %out9 = load ptr, ptr %out, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %out9 to i64, !dbg !60
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !60
  ret ptr %ret.ptr, !dbg !60

then:                                             ; preds = %for.body
  %out4 = load ptr, ptr %out, align 8, !dbg !61
  %separator5 = load ptr, ptr %separator, align 8, !dbg !61
  %concat = call ptr @__vela_string_concat(ptr %out4, ptr %separator5), !dbg !61
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !61
  store i64 %concat.i64, ptr %out, align 8, !dbg !61
  br label %merge, !dbg !61

else:                                             ; preds = %for.body
  br label %merge, !dbg !61

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ 0, %else ], !dbg !61
  %out6 = load ptr, ptr %out, align 8, !dbg !59
  %concat7 = call ptr @__vela_string_concat(ptr %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !59
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !59
  store i64 %concat.i648, ptr %out, align 8, !dbg !59
  br label %for.inc, !dbg !59
}

declare ptr @Type.Trait(i64)

declare i64 @TraitTypeInfo.__field_get_methods(i64)

declare i64 @Type.Error()

define ptr @type_kind_name(ptr %0) !dbg !62 {
entry:
  %t = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %t, align 8, !dbg !17
  %t1 = load ptr, ptr %t, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !17
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %is.null = icmp eq i64 %v.i64, 0, !dbg !17
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !17

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !17
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !17
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !17
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !17
  br label %tag.done, !dbg !17

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !17
  br label %tag.done, !dbg !17

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !17
  %ctor.ptr = call ptr @Type.Prim(), !dbg !17
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !17
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !17
  %ctag = zext i8 %ctag.i8 to i64, !dbg !17
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next95
  %match.val = load i64, ptr %match.res, align 8, !dbg !63
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !63
  ret ptr %ret.ptr, !dbg !63

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !17
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !17
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !17
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !64

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Void(), !dbg !64
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !64
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !64
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !64
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !64
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !64

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !65

match.next8:                                      ; preds = %match.next
  %ctor.ptr10 = call ptr @Type.Ref(), !dbg !65
  %ctag.ptr11 = getelementptr inbounds nuw %Type, ptr %ctor.ptr10, i32 0, i32 0, !dbg !65
  %ctag.i812 = load i8, ptr %ctag.ptr11, align 1, !dbg !65
  %ctag13 = zext i8 %ctag.i812 to i64, !dbg !65
  %match.cmp14 = icmp eq i64 %tag, %ctag13, !dbg !65
  br i1 %match.cmp14, label %match.arm9, label %match.next15, !dbg !65

match.arm9:                                       ; preds = %match.next8
  %subj.ptr216 = inttoptr i64 %v.i64 to ptr, !dbg !65
  %pay.ptr17 = getelementptr inbounds nuw %Type, ptr %subj.ptr216, i32 0, i32 1, !dbg !65
  %payload18 = load i64, ptr %pay.ptr17, align 8, !dbg !65
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !66

match.next15:                                     ; preds = %match.next8
  %ctor.ptr20 = call ptr @Type.Slice(), !dbg !66
  %ctag.ptr21 = getelementptr inbounds nuw %Type, ptr %ctor.ptr20, i32 0, i32 0, !dbg !66
  %ctag.i822 = load i8, ptr %ctag.ptr21, align 1, !dbg !66
  %ctag23 = zext i8 %ctag.i822 to i64, !dbg !66
  %match.cmp24 = icmp eq i64 %tag, %ctag23, !dbg !66
  br i1 %match.cmp24, label %match.arm19, label %match.next25, !dbg !66

match.arm19:                                      ; preds = %match.next15
  %subj.ptr226 = inttoptr i64 %v.i64 to ptr, !dbg !66
  %pay.ptr27 = getelementptr inbounds nuw %Type, ptr %subj.ptr226, i32 0, i32 1, !dbg !66
  %payload28 = load i64, ptr %pay.ptr27, align 8, !dbg !66
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !67

match.next25:                                     ; preds = %match.next15
  %ctor.ptr30 = call ptr @Type.Array(), !dbg !67
  %ctag.ptr31 = getelementptr inbounds nuw %Type, ptr %ctor.ptr30, i32 0, i32 0, !dbg !67
  %ctag.i832 = load i8, ptr %ctag.ptr31, align 1, !dbg !67
  %ctag33 = zext i8 %ctag.i832 to i64, !dbg !67
  %match.cmp34 = icmp eq i64 %tag, %ctag33, !dbg !67
  br i1 %match.cmp34, label %match.arm29, label %match.next35, !dbg !67

match.arm29:                                      ; preds = %match.next25
  %subj.ptr236 = inttoptr i64 %v.i64 to ptr, !dbg !67
  %pay.ptr37 = getelementptr inbounds nuw %Type, ptr %subj.ptr236, i32 0, i32 1, !dbg !67
  %payload38 = load i64, ptr %pay.ptr37, align 8, !dbg !67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !68

match.next35:                                     ; preds = %match.next25
  %ctor.ptr40 = call ptr @Type.Struct(), !dbg !68
  %ctag.ptr41 = getelementptr inbounds nuw %Type, ptr %ctor.ptr40, i32 0, i32 0, !dbg !68
  %ctag.i842 = load i8, ptr %ctag.ptr41, align 1, !dbg !68
  %ctag43 = zext i8 %ctag.i842 to i64, !dbg !68
  %match.cmp44 = icmp eq i64 %tag, %ctag43, !dbg !68
  br i1 %match.cmp44, label %match.arm39, label %match.next45, !dbg !68

match.arm39:                                      ; preds = %match.next35
  %subj.ptr246 = inttoptr i64 %v.i64 to ptr, !dbg !68
  %pay.ptr47 = getelementptr inbounds nuw %Type, ptr %subj.ptr246, i32 0, i32 1, !dbg !68
  %payload48 = load i64, ptr %pay.ptr47, align 8, !dbg !68
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !69

match.next45:                                     ; preds = %match.next35
  %ctor.ptr50 = call ptr @Type.Enum(), !dbg !69
  %ctag.ptr51 = getelementptr inbounds nuw %Type, ptr %ctor.ptr50, i32 0, i32 0, !dbg !69
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !69
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !69
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !69
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !69

match.arm49:                                      ; preds = %match.next45
  %subj.ptr256 = inttoptr i64 %v.i64 to ptr, !dbg !69
  %pay.ptr57 = getelementptr inbounds nuw %Type, ptr %subj.ptr256, i32 0, i32 1, !dbg !69
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !69
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !70

match.next55:                                     ; preds = %match.next45
  %ctor.ptr60 = call ptr @Type.Func(), !dbg !70
  %ctag.ptr61 = getelementptr inbounds nuw %Type, ptr %ctor.ptr60, i32 0, i32 0, !dbg !70
  %ctag.i862 = load i8, ptr %ctag.ptr61, align 1, !dbg !70
  %ctag63 = zext i8 %ctag.i862 to i64, !dbg !70
  %match.cmp64 = icmp eq i64 %tag, %ctag63, !dbg !70
  br i1 %match.cmp64, label %match.arm59, label %match.next65, !dbg !70

match.arm59:                                      ; preds = %match.next55
  %subj.ptr266 = inttoptr i64 %v.i64 to ptr, !dbg !70
  %pay.ptr67 = getelementptr inbounds nuw %Type, ptr %subj.ptr266, i32 0, i32 1, !dbg !70
  %payload68 = load i64, ptr %pay.ptr67, align 8, !dbg !70
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !71

match.next65:                                     ; preds = %match.next55
  %ctor.ptr70 = call ptr @Type.GenericInst(), !dbg !71
  %ctag.ptr71 = getelementptr inbounds nuw %Type, ptr %ctor.ptr70, i32 0, i32 0, !dbg !71
  %ctag.i872 = load i8, ptr %ctag.ptr71, align 1, !dbg !71
  %ctag73 = zext i8 %ctag.i872 to i64, !dbg !71
  %match.cmp74 = icmp eq i64 %tag, %ctag73, !dbg !71
  br i1 %match.cmp74, label %match.arm69, label %match.next75, !dbg !71

match.arm69:                                      ; preds = %match.next65
  %subj.ptr276 = inttoptr i64 %v.i64 to ptr, !dbg !71
  %pay.ptr77 = getelementptr inbounds nuw %Type, ptr %subj.ptr276, i32 0, i32 1, !dbg !71
  %payload78 = load i64, ptr %pay.ptr77, align 8, !dbg !71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !72

match.next75:                                     ; preds = %match.next65
  %ctor.ptr80 = call ptr @Type.TypeParam(), !dbg !72
  %ctag.ptr81 = getelementptr inbounds nuw %Type, ptr %ctor.ptr80, i32 0, i32 0, !dbg !72
  %ctag.i882 = load i8, ptr %ctag.ptr81, align 1, !dbg !72
  %ctag83 = zext i8 %ctag.i882 to i64, !dbg !72
  %match.cmp84 = icmp eq i64 %tag, %ctag83, !dbg !72
  br i1 %match.cmp84, label %match.arm79, label %match.next85, !dbg !72

match.arm79:                                      ; preds = %match.next75
  %subj.ptr286 = inttoptr i64 %v.i64 to ptr, !dbg !72
  %pay.ptr87 = getelementptr inbounds nuw %Type, ptr %subj.ptr286, i32 0, i32 1, !dbg !72
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !72
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !73

match.next85:                                     ; preds = %match.next75
  %ctor.ptr90 = call ptr @Type.Trait(), !dbg !73
  %ctag.ptr91 = getelementptr inbounds nuw %Type, ptr %ctor.ptr90, i32 0, i32 0, !dbg !73
  %ctag.i892 = load i8, ptr %ctag.ptr91, align 1, !dbg !73
  %ctag93 = zext i8 %ctag.i892 to i64, !dbg !73
  %match.cmp94 = icmp eq i64 %tag, %ctag93, !dbg !73
  br i1 %match.cmp94, label %match.arm89, label %match.next95, !dbg !73

match.arm89:                                      ; preds = %match.next85
  %subj.ptr296 = inttoptr i64 %v.i64 to ptr, !dbg !73
  %pay.ptr97 = getelementptr inbounds nuw %Type, ptr %subj.ptr296, i32 0, i32 1, !dbg !73
  %payload98 = load i64, ptr %pay.ptr97, align 8, !dbg !73
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !74

match.next95:                                     ; preds = %match.next85
  %ctor.ptr100 = call ptr @Type.Error(), !dbg !74
  %ctag.ptr101 = getelementptr inbounds nuw %Type, ptr %ctor.ptr100, i32 0, i32 0, !dbg !74
  %ctag.i8102 = load i8, ptr %ctag.ptr101, align 1, !dbg !74
  %ctag103 = zext i8 %ctag.i8102 to i64, !dbg !74
  %match.cmp104 = icmp eq i64 %tag, %ctag103, !dbg !74
  br i1 %match.cmp104, label %match.arm99, label %match.end, !dbg !74

match.arm99:                                      ; preds = %match.next95
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !63
}

define ptr @format_type_mismatch(ptr %0, ptr %1) !dbg !55 {
entry:
  %expected = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %expected, align 8, !dbg !63
  %got = alloca ptr, align 8, !dbg !63
  store ptr %1, ptr %got, align 8, !dbg !63
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !54
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !54
  %concat1 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !54
  %concat.i642 = ptrtoint ptr %concat1 to i64, !dbg !54
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i642, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !54
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !54
  %ret.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !54
  ret ptr %ret.ptr, !dbg !54
}

define ptr @format_param_list(ptr %0) !dbg !75 {
entry:
  %params = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %params, align 8, !dbg !60
  %params1 = load i64, ptr %params, align 8, !dbg !78
  %a.ptr = inttoptr i64 %params1 to ptr, !dbg !78
  %call = call ptr @format_type_list(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !78
  %r.nat = ptrtoint ptr %call to i64, !dbg !78
  %items = alloca i64, align 8, !dbg !78
  store i64 %r.nat, ptr %items, align 8, !dbg !78
    #dbg_declare(ptr %items, !77, !DIExpression(), !79)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %r.nat), !dbg !80
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !80
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !80
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !80
  %ret.ptr = inttoptr i64 %concat.i643 to ptr, !dbg !80
  ret ptr %ret.ptr, !dbg !80
}

define ptr @format_field_list(ptr %0) !dbg !81 {
entry:
  %fields = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %fields, align 8, !dbg !80
  %lb = alloca i64, align 8, !dbg !86
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !86
    #dbg_declare(ptr %lb, !83, !DIExpression(), !87)
  %rb = alloca i64, align 8, !dbg !88
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !88
    #dbg_declare(ptr %rb, !84, !DIExpression(), !89)
  %fields1 = load i64, ptr %fields, align 8, !dbg !88
  %call = call i64 @List.len(i64 %fields1), !dbg !88
  %eq = icmp eq i64 %call, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !90
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !90
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !90
  ret ptr %ret.ptr, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %out = alloca ptr, align 8, !dbg !91
  %concat2 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !91
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !91
  store i64 %concat.i643, ptr %out, align 8, !dbg !91
    #dbg_declare(ptr %out, !85, !DIExpression(), !92)
  %fields4 = load i64, ptr %fields, align 8, !dbg !93
  %call5 = call i64 @List.len(i64 %fields4), !dbg !93
  %i = alloca i64, align 8, !dbg !93
  store i64 0, ptr %i, align 8, !dbg !93
  br label %for.cond, !dbg !93

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !93
  %cmp = icmp slt i64 %i6, %call5, !dbg !93
  br i1 %cmp, label %for.body, label %for.end, !dbg !93

for.body:                                         ; preds = %for.cond
  %i7 = load i64, ptr %i, align 8, !dbg !93
  %gt = icmp sgt i64 %i7, 0, !dbg !93
  %gt.i64 = zext i1 %gt to i64, !dbg !93
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !93
  br i1 %cond8, label %then9, label %else10, !dbg !93

for.inc:                                          ; preds = %merge11
  %i.cur = load i64, ptr %i, align 8, !dbg !94
  %i.next = add i64 %i.cur, 1, !dbg !94
  store i64 %i.next, ptr %i, align 8, !dbg !94
  br label %for.cond, !dbg !94

for.end:                                          ; preds = %for.cond
  %out22 = load ptr, ptr %out, align 8, !dbg !95
  %concat23 = call ptr @__vela_string_concat(ptr %out22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !95
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !95
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !95
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !95
  %ret.ptr27 = inttoptr i64 %concat.i6426 to ptr, !dbg !95
  ret ptr %ret.ptr27, !dbg !95

then9:                                            ; preds = %for.body
  %out12 = load ptr, ptr %out, align 8, !dbg !96
  %concat13 = call ptr @__vela_string_concat(ptr %out12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !96
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !96
  store i64 %concat.i6414, ptr %out, align 8, !dbg !96
  br label %merge11, !dbg !96

else10:                                           ; preds = %for.body
  br label %merge11, !dbg !96

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %concat.i6414, %then9 ], [ 0, %else10 ], !dbg !96
  %out15 = load ptr, ptr %out, align 8, !dbg !94
  %concat16 = call ptr @__vela_string_concat(ptr %out15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !94
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !94
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !94
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !94
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !94
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !94
  store i64 %concat.i6421, ptr %out, align 8, !dbg !94
  br label %for.inc, !dbg !94
}

define ptr @format_variant_list(ptr %0) !dbg !97 {
entry:
  %variants = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %variants, align 8, !dbg !95
  %out = alloca ptr, align 8, !dbg !100
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !100
    #dbg_declare(ptr %out, !99, !DIExpression(), !101)
  %variants1 = load i64, ptr %variants, align 8, !dbg !102
  %call = call i64 @List.len(i64 %variants1), !dbg !102
  %i = alloca i64, align 8, !dbg !102
  store i64 0, ptr %i, align 8, !dbg !102
  br label %for.cond, !dbg !102

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !102
  %cmp = icmp slt i64 %i2, %call, !dbg !102
  br i1 %cmp, label %for.body, label %for.end, !dbg !102

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !102
  %gt = icmp sgt i64 %i3, 0, !dbg !102
  %gt.i64 = zext i1 %gt to i64, !dbg !102
  %cond = trunc i64 %gt.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !103
  %i.next = add i64 %i.cur, 1, !dbg !103
  store i64 %i.next, ptr %i, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.end:                                          ; preds = %for.cond
  %out8 = load ptr, ptr %out, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %out8 to i64, !dbg !104
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  ret ptr %ret.ptr, !dbg !104

then:                                             ; preds = %for.body
  %out4 = load ptr, ptr %out, align 8, !dbg !105
  %concat = call ptr @__vela_string_concat(ptr %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !105
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !105
  store i64 %concat.i64, ptr %out, align 8, !dbg !105
  br label %merge, !dbg !105

else:                                             ; preds = %for.body
  br label %merge, !dbg !105

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ 0, %else ], !dbg !105
  %out5 = load ptr, ptr %out, align 8, !dbg !103
  %concat6 = call ptr @__vela_string_concat(ptr %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !103
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !103
  store i64 %concat.i647, ptr %out, align 8, !dbg !103
  br label %for.inc, !dbg !103
}

define internal ptr @format_variant(ptr %0) !dbg !48 {
entry:
  %variant = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %variant, align 8, !dbg !104
  %variant1 = load i64, ptr %variant, align 8, !dbg !104
  %xm.ptr = inttoptr i64 %variant1 to ptr, !dbg !104
  %fget = call i64 @VariantInfo.__field_get_types(ptr %xm.ptr), !dbg !104
  %call = call i64 @List.len(i64 %fget), !dbg !104
  %eq = icmp eq i64 %call, 0, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  %variant2 = load i64, ptr %variant, align 8, !dbg !106
  %xm.ptr3 = inttoptr i64 %variant2 to ptr, !dbg !106
  %fget4 = call i64 @VariantInfo.__field_get_name(ptr %xm.ptr3), !dbg !106
  %ret.ptr = inttoptr i64 %fget4 to ptr, !dbg !106
  ret ptr %ret.ptr, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %variant5 = load i64, ptr %variant, align 8, !dbg !47
  %field = call i64 @VariantInfo.__field_get_name(i64 %variant5), !dbg !47
  %concat = call ptr @__vela_string_concat(i64 %field, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !47
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !47
  %ret.ptr6 = inttoptr i64 %concat.i64 to ptr, !dbg !47
  ret ptr %ret.ptr6, !dbg !47
}

declare i64 @VariantInfo.__field_get_types(i64)

declare i64 @VariantInfo.__field_get_name(i64)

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
!16 = !DILocation(line: 11, scope: !2)
!17 = !DILocation(line: 63, column: 13, scope: !2)
!18 = !DILocation(line: 14, column: 13, scope: !2)
!19 = !DILocation(line: 17, column: 13, scope: !2)
!20 = !DILocation(line: 23, column: 13, scope: !2)
!21 = !DILocation(line: 21, column: 17, scope: !2)
!22 = !DILocation(line: 26, column: 13, scope: !2)
!23 = !DILocation(line: 29, column: 13, scope: !2)
!24 = !DILocation(line: 32, column: 13, scope: !2)
!25 = !DILocation(line: 32, scope: !2)
!26 = !DILocation(line: 33, column: 13, scope: !2)
!27 = !DILocation(line: 36, column: 13, scope: !2)
!28 = !DILocation(line: 36, scope: !2)
!29 = !DILocation(line: 37, column: 13, scope: !2)
!30 = !DILocation(line: 40, column: 13, scope: !2)
!31 = !DILocation(line: 40, scope: !2)
!32 = !DILocation(line: 45, column: 13, scope: !2)
!33 = !DILocation(line: 42, column: 17, scope: !2)
!34 = !DILocation(line: 42, scope: !2)
!35 = !DILocation(line: 43, column: 22, scope: !2)
!36 = !DILocation(line: 48, column: 13, scope: !2)
!37 = !DILocation(line: 48, scope: !2)
!38 = !DILocation(line: 49, column: 13, scope: !2)
!39 = !DILocation(line: 56, column: 13, scope: !2)
!40 = !DILocation(line: 53, column: 17, scope: !2)
!41 = !DILocation(line: 55, column: 13, scope: !2)
!42 = !DILocation(line: 55, scope: !2)
!43 = !DILocation(line: 59, column: 13, scope: !2)
!44 = !DILocation(line: 59, scope: !2)
!45 = !DILocation(line: 60, column: 13, scope: !2)
!46 = distinct !DISubprogram(name: "count_phrase", linkageName: "count_phrase", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 161, column: 5, scope: !48)
!48 = distinct !DISubprogram(name: "format_variant", linkageName: "format_variant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 166, column: 9, scope: !46)
!50 = !DILocation(line: 168, column: 5, scope: !46)
!51 = distinct !DISubprogram(name: "format_type_list", linkageName: "format_type_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53}
!53 = !DILocalVariable(name: "out", scope: !51, file: !1, line: 114, type: !7)
!54 = !DILocation(line: 110, column: 5, scope: !55)
!55 = distinct !DISubprogram(name: "format_type_mismatch", linkageName: "format_type_mismatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 114, column: 5, scope: !51)
!57 = !DILocation(line: 114, scope: !51)
!58 = !DILocation(line: 115, column: 5, scope: !51)
!59 = !DILocation(line: 119, column: 13, scope: !51)
!60 = !DILocation(line: 121, column: 5, scope: !51)
!61 = !DILocation(line: 117, column: 17, scope: !51)
!62 = distinct !DISubprogram(name: "type_kind_name", linkageName: "type_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 104, column: 13, scope: !62)
!64 = !DILocation(line: 71, column: 13, scope: !62)
!65 = !DILocation(line: 74, column: 13, scope: !62)
!66 = !DILocation(line: 77, column: 13, scope: !62)
!67 = !DILocation(line: 80, column: 13, scope: !62)
!68 = !DILocation(line: 83, column: 13, scope: !62)
!69 = !DILocation(line: 86, column: 13, scope: !62)
!70 = !DILocation(line: 89, column: 13, scope: !62)
!71 = !DILocation(line: 92, column: 13, scope: !62)
!72 = !DILocation(line: 95, column: 13, scope: !62)
!73 = !DILocation(line: 98, column: 13, scope: !62)
!74 = !DILocation(line: 101, column: 13, scope: !62)
!75 = distinct !DISubprogram(name: "format_param_list", linkageName: "format_param_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77}
!77 = !DILocalVariable(name: "items", scope: !75, file: !1, line: 125, type: !7)
!78 = !DILocation(line: 125, column: 5, scope: !75)
!79 = !DILocation(line: 125, scope: !75)
!80 = !DILocation(line: 126, column: 5, scope: !75)
!81 = distinct !DISubprogram(name: "format_field_list", linkageName: "format_field_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85}
!83 = !DILocalVariable(name: "lb", scope: !81, file: !1, line: 130, type: !7)
!84 = !DILocalVariable(name: "rb", scope: !81, file: !1, line: 131, type: !7)
!85 = !DILocalVariable(name: "out", scope: !81, file: !1, line: 136, type: !7)
!86 = !DILocation(line: 130, column: 5, scope: !81)
!87 = !DILocation(line: 130, scope: !81)
!88 = !DILocation(line: 131, column: 5, scope: !81)
!89 = !DILocation(line: 131, scope: !81)
!90 = !DILocation(line: 133, column: 9, scope: !81)
!91 = !DILocation(line: 136, column: 5, scope: !81)
!92 = !DILocation(line: 136, scope: !81)
!93 = !DILocation(line: 137, column: 5, scope: !81)
!94 = !DILocation(line: 141, column: 13, scope: !81)
!95 = !DILocation(line: 143, column: 5, scope: !81)
!96 = !DILocation(line: 139, column: 17, scope: !81)
!97 = distinct !DISubprogram(name: "format_variant_list", linkageName: "format_variant_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99}
!99 = !DILocalVariable(name: "out", scope: !97, file: !1, line: 147, type: !7)
!100 = !DILocation(line: 147, column: 5, scope: !97)
!101 = !DILocation(line: 147, scope: !97)
!102 = !DILocation(line: 148, column: 5, scope: !97)
!103 = !DILocation(line: 152, column: 13, scope: !97)
!104 = !DILocation(line: 154, column: 5, scope: !97)
!105 = !DILocation(line: 150, column: 17, scope: !97)
!106 = !DILocation(line: 159, column: 9, scope: !48)
