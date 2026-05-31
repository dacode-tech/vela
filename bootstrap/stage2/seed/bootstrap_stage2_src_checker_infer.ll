; ModuleID = 'bootstrap/stage2/src/checker/infer.vl'
source_filename = "bootstrap/stage2/src/checker/infer.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>

declare i64 @str_eq(i64, i64)

declare i64 @mono_type_name(i64)

define internal i64 @mono_infer_list_set(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %orig = alloca i64, align 8
  store i64 %0, ptr %orig, align 8
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 8
  %value = alloca i64, align 8
  store i64 %2, ptr %value, align 8
  %result = alloca i64, align 8, !dbg !10
  %call = call i64 @List.new(), !dbg !10
  store i64 %call, ptr %result, align 8, !dbg !10, !tbaa !11
    #dbg_declare(ptr %result, !6, !DIExpression(), !15)
  %orig1 = load i64, ptr %orig, align 8, !dbg !16, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %orig1), !dbg !16
  %n = alloca i64, align 8, !dbg !16
  store i64 %tlen, ptr %n, align 8, !dbg !16
    #dbg_declare(ptr %n, !8, !DIExpression(), !17)
  %i = alloca i64, align 8, !dbg !18
  store i64 0, ptr %i, align 8, !dbg !18, !tbaa !11
    #dbg_declare(ptr %i, !9, !DIExpression(), !19)
  br label %while.cond, !dbg !20

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !20, !tbaa !11
  %lt = icmp slt i64 %i2, %tlen, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %cond = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %cond, label %while.body, label %while.end, !dbg !20

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !20, !tbaa !11
  %idx4 = load i64, ptr %idx, align 8, !dbg !20, !tbaa !11
  %eq = icmp eq i64 %i3, %idx4, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !20
  br i1 %cond5, label %then, label %else, !dbg !20

while.end:                                        ; preds = %while.cond
  %result14 = load i64, ptr %result, align 8, !dbg !21, !tbaa !11
  ret i64 %result14, !dbg !21

then:                                             ; preds = %while.body
  %result6 = load i64, ptr %result, align 8, !dbg !20, !tbaa !11
  %value7 = load i64, ptr %value, align 8, !dbg !20, !tbaa !11
  %call8 = call i64 @List.push(i64 %result6, i64 %value7), !dbg !20
  br label %merge, !dbg !20

else:                                             ; preds = %while.body
  %result9 = load i64, ptr %result, align 8, !dbg !20, !tbaa !11
  %orig10 = load i64, ptr %orig, align 8, !dbg !20, !tbaa !11
  %i11 = load i64, ptr %i, align 8, !dbg !20, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %orig10, i64 %i11), !dbg !20
  %call12 = call i64 @List.push(i64 %result9, i64 %tget), !dbg !20
  br label %merge, !dbg !20

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call12, %else ], !dbg !20
  %i13 = load i64, ptr %i, align 8, !dbg !22, !tbaa !11
  %add = add i64 %i13, 1, !dbg !22
  store i64 %add, ptr %i, align 8, !dbg !22, !tbaa !11
  br label %while.cond, !dbg !22
}

declare i64 @List.new()

declare i64 @__typed_list_len(i64)

declare i64 @List.push(i64, i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @mono_infer_type_args(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !23 {
entry:
  %param_names = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %param_names, align 8, !dbg !21
  %param_types = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %param_types, align 8, !dbg !21
  %arg_types = alloca i64, align 8, !dbg !21
  store i64 %2, ptr %arg_types, align 8, !dbg !21
  %type_param_names = alloca i64, align 8, !dbg !21
  store i64 %3, ptr %type_param_names, align 8, !dbg !21
  %type_param_names1 = load i64, ptr %type_param_names, align 8, !dbg !32, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %type_param_names1), !dbg !32
  %tp_count = alloca i64, align 8, !dbg !32
  store i64 %tlen, ptr %tp_count, align 8, !dbg !32
    #dbg_declare(ptr %tp_count, !25, !DIExpression(), !33)
  %bindings = alloca i64, align 8, !dbg !34
  %call = call i64 @List.new(), !dbg !34
  store i64 %call, ptr %bindings, align 8, !dbg !34, !tbaa !11
    #dbg_declare(ptr %bindings, !26, !DIExpression(), !35)
  %k = alloca i64, align 8, !dbg !36
  store i64 0, ptr %k, align 8, !dbg !36, !tbaa !11
    #dbg_declare(ptr %k, !27, !DIExpression(), !37)
  br label %while.cond, !dbg !38

while.cond:                                       ; preds = %while.body, %entry
  %k2 = load i64, ptr %k, align 8, !dbg !38, !tbaa !11
  %lt = icmp slt i64 %k2, %tlen, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %cond = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %cond, label %while.body, label %while.end, !dbg !38

while.body:                                       ; preds = %while.cond
  %bindings3 = load i64, ptr %bindings, align 8, !dbg !38, !tbaa !11
  %call4 = call i64 @List.push(i64 %bindings3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !38
  %k5 = load i64, ptr %k, align 8, !dbg !39, !tbaa !11
  %add = add i64 %k5, 1, !dbg !39
  store i64 %add, ptr %k, align 8, !dbg !39, !tbaa !11
  br label %while.cond, !dbg !39

while.end:                                        ; preds = %while.cond
  %param_types6 = load i64, ptr %param_types, align 8, !dbg !40, !tbaa !11
  %tlen7 = call i64 @__typed_list_len(i64 %param_types6), !dbg !40
  %pt_count = alloca i64, align 8, !dbg !40
  store i64 %tlen7, ptr %pt_count, align 8, !dbg !40
    #dbg_declare(ptr %pt_count, !28, !DIExpression(), !41)
  %arg_types8 = load i64, ptr %arg_types, align 8, !dbg !42, !tbaa !11
  %tlen9 = call i64 @__typed_list_len(i64 %arg_types8), !dbg !42
  %at_count = alloca i64, align 8, !dbg !42
  store i64 %tlen9, ptr %at_count, align 8, !dbg !42
    #dbg_declare(ptr %at_count, !29, !DIExpression(), !43)
  %count = alloca i64, align 8, !dbg !44
  store i64 %tlen7, ptr %count, align 8, !dbg !44, !tbaa !11
    #dbg_declare(ptr %count, !30, !DIExpression(), !45)
  %count10 = load i64, ptr %count, align 8, !dbg !44, !tbaa !11
  %lt11 = icmp slt i64 %tlen9, %count10, !dbg !44
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !44
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !44
  br i1 %cond13, label %then, label %else, !dbg !44

then:                                             ; preds = %while.end
  store i64 %tlen9, ptr %count, align 8, !dbg !46, !tbaa !11
  br label %merge, !dbg !46

else:                                             ; preds = %while.end
  br label %merge, !dbg !46

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %tlen9, %then ], [ 0, %else ], !dbg !46
  %i = alloca i64, align 8, !dbg !47
  store i64 0, ptr %i, align 8, !dbg !47, !tbaa !11
    #dbg_declare(ptr %i, !31, !DIExpression(), !48)
  br label %while.cond14, !dbg !49

while.cond14:                                     ; preds = %while.body15, %merge
  %i17 = load i64, ptr %i, align 8, !dbg !49, !tbaa !11
  %count18 = load i64, ptr %count, align 8, !dbg !49, !tbaa !11
  %lt19 = icmp slt i64 %i17, %count18, !dbg !49
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !49
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !49
  br i1 %cond21, label %while.body15, label %while.end16, !dbg !49

while.body15:                                     ; preds = %while.cond14
  %param_types22 = load i64, ptr %param_types, align 8, !dbg !50, !tbaa !11
  %i23 = load i64, ptr %i, align 8, !dbg !50, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %param_types22, i64 %i23), !dbg !50
  %arg_types24 = load i64, ptr %arg_types, align 8, !dbg !50, !tbaa !11
  %i25 = load i64, ptr %i, align 8, !dbg !50, !tbaa !11
  %tget26 = call i64 @__typed_list_get_8(i64 %arg_types24, i64 %i25), !dbg !50
  %type_param_names27 = load i64, ptr %type_param_names, align 8, !dbg !50, !tbaa !11
  %bindings28 = load i64, ptr %bindings, align 8, !dbg !50, !tbaa !11
  %ref = load ptr, ptr %bindings, align 8, !dbg !50, !tbaa !51
  %call29 = call i64 @mono_infer_match_type(i64 %tget, i64 %tget26, i64 %type_param_names27, ptr %ref), !dbg !50
  store i64 %call29, ptr %bindings, align 8, !dbg !50, !tbaa !11
  %i30 = load i64, ptr %i, align 8, !dbg !53, !tbaa !11
  %add31 = add i64 %i30, 1, !dbg !53
  store i64 %add31, ptr %i, align 8, !dbg !53, !tbaa !11
  br label %while.cond14, !dbg !53

while.end16:                                      ; preds = %while.cond14
  %bindings32 = load i64, ptr %bindings, align 8, !dbg !54, !tbaa !11
  ret i64 %bindings32, !dbg !54
}

define i64 @mono_infer_match_type(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !55 {
entry:
  %param_type = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %param_type, align 8, !dbg !71
  %arg_type = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %arg_type, align 8, !dbg !71
  %type_param_names = alloca i64, align 8, !dbg !71
  store i64 %2, ptr %type_param_names, align 8, !dbg !71
  %bindings = alloca i64, align 8, !dbg !71
  store i64 %3, ptr %bindings, align 8, !dbg !71
  %param_type1 = load i64, ptr %param_type, align 8, !dbg !71, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !71
  store i64 0, ptr %match.res, align 8, !dbg !71
  %tag = and i64 %param_type1, 255, !dbg !71
  %match.cmp = icmp eq i64 %tag, 9, !dbg !71
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !71

match.end:                                        ; preds = %match.next262, %match.end174, %match.end105, %match.end80, %match.end55, %match.end32
  %match.val270 = load i64, ptr %match.res, align 8, !dbg !79
  ret i64 %match.val270, !dbg !79

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %param_type1, 8, !dbg !71
  %type_param_names2 = load i64, ptr %type_param_names, align 8, !dbg !80, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %type_param_names2), !dbg !80
  %tp_count = alloca i64, align 8, !dbg !80
  store i64 %tlen, ptr %tp_count, align 8, !dbg !80
    #dbg_declare(ptr %tp_count, !57, !DIExpression(), !81)
  %idx = alloca i64, align 8, !dbg !82
  store i64 0, ptr %idx, align 8, !dbg !82, !tbaa !11
    #dbg_declare(ptr %idx, !58, !DIExpression(), !83)
  br label %while.cond, !dbg !84

match.next:                                       ; preds = %entry
  %match.cmp26 = icmp eq i64 %tag, 2, !dbg !85
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !85

while.cond:                                       ; preds = %merge, %match.arm
  %idx3 = load i64, ptr %idx, align 8, !dbg !84, !tbaa !11
  %lt = icmp slt i64 %idx3, %tlen, !dbg !84
  %lt.i64 = zext i1 %lt to i64, !dbg !84
  %cond = trunc i64 %lt.i64 to i1, !dbg !84
  br i1 %cond, label %while.body, label %while.end, !dbg !84

while.body:                                       ; preds = %while.cond
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !84
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !84
  %name = load i64, ptr %field, align 8, !dbg !84
  %type_param_names4 = load i64, ptr %type_param_names, align 8, !dbg !84, !tbaa !11
  %idx5 = load i64, ptr %idx, align 8, !dbg !84, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %type_param_names4, i64 %idx5), !dbg !84
  %call = call i64 @str_eq(i64 %name, i64 %tget), !dbg !84
  %cond6 = trunc i64 %call to i1, !dbg !84
  br i1 %cond6, label %then, label %else, !dbg !84

while.end:                                        ; preds = %while.cond
  %bindings23 = load i64, ptr %bindings, align 8, !dbg !85, !tbaa !11
  %call24 = call i64 @mono_infer_copy_list(i64 %bindings23), !dbg !85
  ret i64 %call24, !dbg !85

then:                                             ; preds = %while.body
  %bindings7 = load i64, ptr %bindings, align 8, !dbg !86, !tbaa !11
  %idx8 = load i64, ptr %idx, align 8, !dbg !86, !tbaa !11
  %tget9 = call i64 @__typed_list_get_8(i64 %bindings7, i64 %idx8), !dbg !86
  %current = alloca i64, align 8, !dbg !86
  store i64 %tget9, ptr %current, align 8, !dbg !86
    #dbg_declare(ptr %current, !59, !DIExpression(), !87)
  %call10 = call i64 @str_eq(i64 %tget9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !86
  %cond11 = trunc i64 %call10 to i1, !dbg !86
  br i1 %cond11, label %then12, label %else13, !dbg !86

else:                                             ; preds = %while.body
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %idx22 = load i64, ptr %idx, align 8, !dbg !89, !tbaa !11
  %add = add i64 %idx22, 1, !dbg !89
  store i64 %add, ptr %idx, align 8, !dbg !89, !tbaa !11
  br label %while.cond, !dbg !89

then12:                                           ; preds = %then
  %arg_type15 = load i64, ptr %arg_type, align 8, !dbg !90, !tbaa !11
  %call16 = call i64 @mono_type_name(i64 %arg_type15), !dbg !90
  %resolved = alloca i64, align 8, !dbg !90
  store i64 %call16, ptr %resolved, align 8, !dbg !90
    #dbg_declare(ptr %resolved, !60, !DIExpression(), !91)
  %bindings17 = load i64, ptr %bindings, align 8, !dbg !92, !tbaa !11
  %idx18 = load i64, ptr %idx, align 8, !dbg !92, !tbaa !11
  %call19 = call i64 @mono_infer_list_set(i64 %bindings17, i64 %idx18, i64 %call16), !dbg !92
  ret i64 %call19, !dbg !92

else13:                                           ; preds = %then
  br label %merge14, !dbg !92

merge14:                                          ; preds = %else13
  %bindings20 = load i64, ptr %bindings, align 8, !dbg !88, !tbaa !11
  %call21 = call i64 @mono_infer_copy_list(i64 %bindings20), !dbg !88
  ret i64 %call21, !dbg !88

match.arm25:                                      ; preds = %match.next
  %payload28 = ashr i64 %param_type1, 8, !dbg !85
  %arg_type29 = load i64, ptr %arg_type, align 8, !dbg !85, !tbaa !11
  %match.res30 = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res30, align 8, !dbg !85
  %tag31 = and i64 %arg_type29, 255, !dbg !85
  %match.cmp34 = icmp eq i64 %tag31, 2, !dbg !85
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !85

match.next27:                                     ; preds = %match.next
  %match.cmp49 = icmp eq i64 %tag, 3, !dbg !93
  br i1 %match.cmp49, label %match.arm48, label %match.next50, !dbg !93

match.end32:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res30, align 8, !dbg !93
  store i64 %match.val, ptr %match.res, align 8, !dbg !93
  br label %match.end, !dbg !93

match.arm33:                                      ; preds = %match.arm25
  %payload36 = ashr i64 %arg_type29, 8, !dbg !85
  %s.ptr37 = inttoptr i64 %payload28 to ptr, !dbg !94
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !94
  %elem = load i64, ptr %field38, align 8, !dbg !94
  %s.ptr39 = inttoptr i64 %payload36 to ptr, !dbg !94
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr39, i32 0, i32 1, !dbg !94
  %elem41 = load i64, ptr %field40, align 8, !dbg !94
  %type_param_names42 = load i64, ptr %type_param_names, align 8, !dbg !94, !tbaa !11
  %bindings43 = load i64, ptr %bindings, align 8, !dbg !94, !tbaa !11
  %call44 = call i64 @mono_infer_match_type(i64 %elem, i64 %elem41, i64 %type_param_names42, i64 %bindings43), !dbg !94
  ret i64 %call44, !dbg !94

match.next35:                                     ; preds = %match.arm25
  br label %match.arm45, !dbg !94

match.arm45:                                      ; preds = %match.next35
  %bindings46 = load i64, ptr %bindings, align 8, !dbg !93, !tbaa !11
  %call47 = call i64 @mono_infer_copy_list(i64 %bindings46), !dbg !93
  ret i64 %call47, !dbg !93

match.arm48:                                      ; preds = %match.next27
  %payload51 = ashr i64 %param_type1, 8, !dbg !93
  %arg_type52 = load i64, ptr %arg_type, align 8, !dbg !93, !tbaa !11
  %match.res53 = alloca i64, align 8, !dbg !93
  store i64 0, ptr %match.res53, align 8, !dbg !93
  %tag54 = and i64 %arg_type52, 255, !dbg !93
  %match.cmp57 = icmp eq i64 %tag54, 3, !dbg !93
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !93

match.next50:                                     ; preds = %match.next27
  %match.cmp74 = icmp eq i64 %tag, 4, !dbg !95
  br i1 %match.cmp74, label %match.arm73, label %match.next75, !dbg !95

match.end55:                                      ; No predecessors!
  %match.val72 = load i64, ptr %match.res53, align 8, !dbg !95
  store i64 %match.val72, ptr %match.res, align 8, !dbg !95
  br label %match.end, !dbg !95

match.arm56:                                      ; preds = %match.arm48
  %payload59 = ashr i64 %arg_type52, 8, !dbg !93
  %s.ptr60 = inttoptr i64 %payload51 to ptr, !dbg !96
  %field61 = getelementptr inbounds nuw { i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !96
  %elem62 = load i64, ptr %field61, align 8, !dbg !96
  %s.ptr63 = inttoptr i64 %payload59 to ptr, !dbg !96
  %field64 = getelementptr inbounds nuw { i64 }, ptr %s.ptr63, i32 0, i32 0, !dbg !96
  %elem65 = load i64, ptr %field64, align 8, !dbg !96
  %type_param_names66 = load i64, ptr %type_param_names, align 8, !dbg !96, !tbaa !11
  %bindings67 = load i64, ptr %bindings, align 8, !dbg !96, !tbaa !11
  %call68 = call i64 @mono_infer_match_type(i64 %elem62, i64 %elem65, i64 %type_param_names66, i64 %bindings67), !dbg !96
  ret i64 %call68, !dbg !96

match.next58:                                     ; preds = %match.arm48
  br label %match.arm69, !dbg !96

match.arm69:                                      ; preds = %match.next58
  %bindings70 = load i64, ptr %bindings, align 8, !dbg !95, !tbaa !11
  %call71 = call i64 @mono_infer_copy_list(i64 %bindings70), !dbg !95
  ret i64 %call71, !dbg !95

match.arm73:                                      ; preds = %match.next50
  %payload76 = ashr i64 %param_type1, 8, !dbg !95
  %arg_type77 = load i64, ptr %arg_type, align 8, !dbg !95, !tbaa !11
  %match.res78 = alloca i64, align 8, !dbg !95
  store i64 0, ptr %match.res78, align 8, !dbg !95
  %tag79 = and i64 %arg_type77, 255, !dbg !95
  %match.cmp82 = icmp eq i64 %tag79, 4, !dbg !95
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !95

match.next75:                                     ; preds = %match.next50
  %match.cmp99 = icmp eq i64 %tag, 8, !dbg !97
  br i1 %match.cmp99, label %match.arm98, label %match.next100, !dbg !97

match.end80:                                      ; No predecessors!
  %match.val97 = load i64, ptr %match.res78, align 8, !dbg !97
  store i64 %match.val97, ptr %match.res, align 8, !dbg !97
  br label %match.end, !dbg !97

match.arm81:                                      ; preds = %match.arm73
  %payload84 = ashr i64 %arg_type77, 8, !dbg !95
  %s.ptr85 = inttoptr i64 %payload76 to ptr, !dbg !98
  %field86 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr85, i32 0, i32 1, !dbg !98
  %elem87 = load i64, ptr %field86, align 8, !dbg !98
  %s.ptr88 = inttoptr i64 %payload84 to ptr, !dbg !98
  %field89 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr88, i32 0, i32 1, !dbg !98
  %elem90 = load i64, ptr %field89, align 8, !dbg !98
  %type_param_names91 = load i64, ptr %type_param_names, align 8, !dbg !98, !tbaa !11
  %bindings92 = load i64, ptr %bindings, align 8, !dbg !98, !tbaa !11
  %call93 = call i64 @mono_infer_match_type(i64 %elem87, i64 %elem90, i64 %type_param_names91, i64 %bindings92), !dbg !98
  ret i64 %call93, !dbg !98

match.next83:                                     ; preds = %match.arm73
  br label %match.arm94, !dbg !98

match.arm94:                                      ; preds = %match.next83
  %bindings95 = load i64, ptr %bindings, align 8, !dbg !97, !tbaa !11
  %call96 = call i64 @mono_infer_copy_list(i64 %bindings95), !dbg !97
  ret i64 %call96, !dbg !97

match.arm98:                                      ; preds = %match.next75
  %payload101 = ashr i64 %param_type1, 8, !dbg !97
  %arg_type102 = load i64, ptr %arg_type, align 8, !dbg !97, !tbaa !11
  %match.res103 = alloca i64, align 8, !dbg !97
  store i64 0, ptr %match.res103, align 8, !dbg !97
  %tag104 = and i64 %arg_type102, 255, !dbg !97
  %match.cmp107 = icmp eq i64 %tag104, 8, !dbg !97
  br i1 %match.cmp107, label %match.arm106, label %match.next108, !dbg !97

match.next100:                                    ; preds = %match.next75
  %match.cmp168 = icmp eq i64 %tag, 7, !dbg !99
  br i1 %match.cmp168, label %match.arm167, label %match.next169, !dbg !99

match.end105:                                     ; No predecessors!
  %match.val166 = load i64, ptr %match.res103, align 8, !dbg !99
  store i64 %match.val166, ptr %match.res, align 8, !dbg !99
  br label %match.end, !dbg !99

match.arm106:                                     ; preds = %match.arm98
  %payload109 = ashr i64 %arg_type102, 8, !dbg !97
  %s.ptr110 = inttoptr i64 %payload101 to ptr, !dbg !97
  %field111 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !97
  %name112 = load i64, ptr %field111, align 8, !dbg !97
  %s.ptr113 = inttoptr i64 %payload109 to ptr, !dbg !97
  %field114 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr113, i32 0, i32 0, !dbg !97
  %name115 = load i64, ptr %field114, align 8, !dbg !97
  %call116 = call i64 @str_eq(i64 %name112, i64 %name115), !dbg !97
  %cond117 = trunc i64 %call116 to i1, !dbg !97
  br i1 %cond117, label %then118, label %else119, !dbg !97

match.next108:                                    ; preds = %match.arm98
  br label %match.arm163, !dbg !100

then118:                                          ; preds = %match.arm106
  %s.ptr121 = inttoptr i64 %payload101 to ptr, !dbg !101
  %field122 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr121, i32 0, i32 1, !dbg !101
  %args = load i64, ptr %field122, align 8, !dbg !101
  %call123 = call i64 @List.len(i64 %args), !dbg !101
  %g_count = alloca i64, align 8, !dbg !101
  store i64 %call123, ptr %g_count, align 8, !dbg !101
    #dbg_declare(ptr %g_count, !61, !DIExpression(), !102)
  %s.ptr124 = inttoptr i64 %payload109 to ptr, !dbg !103
  %field125 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr124, i32 0, i32 1, !dbg !103
  %args126 = load i64, ptr %field125, align 8, !dbg !103
  %call127 = call i64 @List.len(i64 %args126), !dbg !103
  %ag_count = alloca i64, align 8, !dbg !103
  store i64 %call127, ptr %ag_count, align 8, !dbg !103
    #dbg_declare(ptr %ag_count, !62, !DIExpression(), !104)
  %n = alloca i64, align 8, !dbg !105
  store i64 %call123, ptr %n, align 8, !dbg !105, !tbaa !11
    #dbg_declare(ptr %n, !63, !DIExpression(), !106)
  %n128 = load i64, ptr %n, align 8, !dbg !105, !tbaa !11
  %lt129 = icmp slt i64 %call127, %n128, !dbg !105
  %lt.i64130 = zext i1 %lt129 to i64, !dbg !105
  %cond131 = trunc i64 %lt.i64130 to i1, !dbg !105
  br i1 %cond131, label %then132, label %else133, !dbg !105

else119:                                          ; preds = %match.arm106
  br label %merge120, !dbg !107

merge120:                                         ; preds = %else119
  %bindings161 = load i64, ptr %bindings, align 8, !dbg !100, !tbaa !11
  %call162 = call i64 @mono_infer_copy_list(i64 %bindings161), !dbg !100
  ret i64 %call162, !dbg !100

then132:                                          ; preds = %then118
  store i64 %call127, ptr %n, align 8, !dbg !108, !tbaa !11
  br label %merge134, !dbg !108

else133:                                          ; preds = %then118
  br label %merge134, !dbg !108

merge134:                                         ; preds = %else133, %then132
  %ifval = phi i64 [ %call127, %then132 ], [ 0, %else133 ], !dbg !108
  %updated = alloca i64, align 8, !dbg !109
  %bindings135 = load i64, ptr %bindings, align 8, !dbg !109, !tbaa !11
  %call136 = call i64 @mono_infer_copy_list(i64 %bindings135), !dbg !109
  store i64 %call136, ptr %updated, align 8, !dbg !109, !tbaa !11
    #dbg_declare(ptr %updated, !64, !DIExpression(), !110)
  %j = alloca i64, align 8, !dbg !111
  store i64 0, ptr %j, align 8, !dbg !111, !tbaa !11
    #dbg_declare(ptr %j, !65, !DIExpression(), !112)
  br label %while.cond137, !dbg !113

while.cond137:                                    ; preds = %while.body138, %merge134
  %j140 = load i64, ptr %j, align 8, !dbg !113, !tbaa !11
  %n141 = load i64, ptr %n, align 8, !dbg !113, !tbaa !11
  %lt142 = icmp slt i64 %j140, %n141, !dbg !113
  %lt.i64143 = zext i1 %lt142 to i64, !dbg !113
  %cond144 = trunc i64 %lt.i64143 to i1, !dbg !113
  br i1 %cond144, label %while.body138, label %while.end139, !dbg !113

while.body138:                                    ; preds = %while.cond137
  %s.ptr145 = inttoptr i64 %payload101 to ptr, !dbg !114
  %field146 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr145, i32 0, i32 1, !dbg !114
  %args147 = load i64, ptr %field146, align 8, !dbg !114
  %j148 = load i64, ptr %j, align 8, !dbg !114, !tbaa !11
  %idx149 = call i64 @List.__index(i64 %args147, i64 %j148), !dbg !114
  %s.ptr150 = inttoptr i64 %payload109 to ptr, !dbg !114
  %field151 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr150, i32 0, i32 1, !dbg !114
  %args152 = load i64, ptr %field151, align 8, !dbg !114
  %j153 = load i64, ptr %j, align 8, !dbg !114, !tbaa !11
  %idx154 = call i64 @List.__index(i64 %args152, i64 %j153), !dbg !114
  %type_param_names155 = load i64, ptr %type_param_names, align 8, !dbg !114, !tbaa !11
  %updated156 = load i64, ptr %updated, align 8, !dbg !114, !tbaa !11
  %ref = load ptr, ptr %updated, align 8, !dbg !114, !tbaa !51
  %call157 = call i64 @mono_infer_match_type(i64 %idx149, i64 %idx154, i64 %type_param_names155, ptr %ref), !dbg !114
  store i64 %call157, ptr %updated, align 8, !dbg !114, !tbaa !11
  %j158 = load i64, ptr %j, align 8, !dbg !115, !tbaa !11
  %add159 = add i64 %j158, 1, !dbg !115
  store i64 %add159, ptr %j, align 8, !dbg !115, !tbaa !11
  br label %while.cond137, !dbg !115

while.end139:                                     ; preds = %while.cond137
  %updated160 = load i64, ptr %updated, align 8, !dbg !107, !tbaa !11
  ret i64 %updated160, !dbg !107

match.arm163:                                     ; preds = %match.next108
  %bindings164 = load i64, ptr %bindings, align 8, !dbg !99, !tbaa !11
  %call165 = call i64 @mono_infer_copy_list(i64 %bindings164), !dbg !99
  ret i64 %call165, !dbg !99

match.arm167:                                     ; preds = %match.next100
  %payload170 = ashr i64 %param_type1, 8, !dbg !99
  %arg_type171 = load i64, ptr %arg_type, align 8, !dbg !99, !tbaa !11
  %match.res172 = alloca i64, align 8, !dbg !99
  store i64 0, ptr %match.res172, align 8, !dbg !99
  %tag173 = and i64 %arg_type171, 255, !dbg !99
  %match.cmp176 = icmp eq i64 %tag173, 7, !dbg !99
  br i1 %match.cmp176, label %match.arm175, label %match.next177, !dbg !99

match.next169:                                    ; preds = %match.next100
  %match.cmp238 = icmp eq i64 %tag, 0, !dbg !116
  br i1 %match.cmp238, label %match.arm237, label %match.next239, !dbg !116

match.end174:                                     ; No predecessors!
  %match.val236 = load i64, ptr %match.res172, align 8, !dbg !116
  store i64 %match.val236, ptr %match.res, align 8, !dbg !116
  br label %match.end, !dbg !116

match.arm175:                                     ; preds = %match.arm167
  %payload178 = ashr i64 %arg_type171, 8, !dbg !99
  %s.ptr179 = inttoptr i64 %payload170 to ptr, !dbg !117
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 1, !dbg !117
  %params = load i64, ptr %field180, align 8, !dbg !117
  %call181 = call i64 @List.len(i64 %params), !dbg !117
  %fp_count = alloca i64, align 8, !dbg !117
  store i64 %call181, ptr %fp_count, align 8, !dbg !117
    #dbg_declare(ptr %fp_count, !66, !DIExpression(), !118)
  %s.ptr182 = inttoptr i64 %payload178 to ptr, !dbg !119
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 1, !dbg !119
  %params184 = load i64, ptr %field183, align 8, !dbg !119
  %call185 = call i64 @List.len(i64 %params184), !dbg !119
  %afp_count = alloca i64, align 8, !dbg !119
  store i64 %call185, ptr %afp_count, align 8, !dbg !119
    #dbg_declare(ptr %afp_count, !67, !DIExpression(), !120)
  %n186 = alloca i64, align 8, !dbg !121
  store i64 %call181, ptr %n186, align 8, !dbg !121, !tbaa !11
    #dbg_declare(ptr %n186, !68, !DIExpression(), !122)
  %n187 = load i64, ptr %n186, align 8, !dbg !121, !tbaa !11
  %lt188 = icmp slt i64 %call185, %n187, !dbg !121
  %lt.i64189 = zext i1 %lt188 to i64, !dbg !121
  %cond190 = trunc i64 %lt.i64189 to i1, !dbg !121
  br i1 %cond190, label %then191, label %else192, !dbg !121

match.next177:                                    ; preds = %match.arm167
  br label %match.arm233, !dbg !123

then191:                                          ; preds = %match.arm175
  store i64 %call185, ptr %n186, align 8, !dbg !124, !tbaa !11
  br label %merge193, !dbg !124

else192:                                          ; preds = %match.arm175
  br label %merge193, !dbg !124

merge193:                                         ; preds = %else192, %then191
  %ifval194 = phi i64 [ %call185, %then191 ], [ 0, %else192 ], !dbg !124
  %updated195 = alloca i64, align 8, !dbg !125
  %bindings196 = load i64, ptr %bindings, align 8, !dbg !125, !tbaa !11
  %call197 = call i64 @mono_infer_copy_list(i64 %bindings196), !dbg !125
  store i64 %call197, ptr %updated195, align 8, !dbg !125, !tbaa !11
    #dbg_declare(ptr %updated195, !69, !DIExpression(), !126)
  %j198 = alloca i64, align 8, !dbg !127
  store i64 0, ptr %j198, align 8, !dbg !127, !tbaa !11
    #dbg_declare(ptr %j198, !70, !DIExpression(), !128)
  br label %while.cond199, !dbg !129

while.cond199:                                    ; preds = %while.body200, %merge193
  %j202 = load i64, ptr %j198, align 8, !dbg !129, !tbaa !11
  %n203 = load i64, ptr %n186, align 8, !dbg !129, !tbaa !11
  %lt204 = icmp slt i64 %j202, %n203, !dbg !129
  %lt.i64205 = zext i1 %lt204 to i64, !dbg !129
  %cond206 = trunc i64 %lt.i64205 to i1, !dbg !129
  br i1 %cond206, label %while.body200, label %while.end201, !dbg !129

while.body200:                                    ; preds = %while.cond199
  %s.ptr207 = inttoptr i64 %payload170 to ptr, !dbg !130
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 1, !dbg !130
  %params209 = load i64, ptr %field208, align 8, !dbg !130
  %j210 = load i64, ptr %j198, align 8, !dbg !130, !tbaa !11
  %idx211 = call i64 @List.__index(i64 %params209, i64 %j210), !dbg !130
  %s.ptr212 = inttoptr i64 %payload178 to ptr, !dbg !130
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr212, i32 0, i32 1, !dbg !130
  %params214 = load i64, ptr %field213, align 8, !dbg !130
  %j215 = load i64, ptr %j198, align 8, !dbg !130, !tbaa !11
  %idx216 = call i64 @List.__index(i64 %params214, i64 %j215), !dbg !130
  %type_param_names217 = load i64, ptr %type_param_names, align 8, !dbg !130, !tbaa !11
  %updated218 = load i64, ptr %updated195, align 8, !dbg !130, !tbaa !11
  %ref219 = load ptr, ptr %updated195, align 8, !dbg !130, !tbaa !51
  %call220 = call i64 @mono_infer_match_type(i64 %idx211, i64 %idx216, i64 %type_param_names217, ptr %ref219), !dbg !130
  store i64 %call220, ptr %updated195, align 8, !dbg !130, !tbaa !11
  %j221 = load i64, ptr %j198, align 8, !dbg !131, !tbaa !11
  %add222 = add i64 %j221, 1, !dbg !131
  store i64 %add222, ptr %j198, align 8, !dbg !131, !tbaa !11
  br label %while.cond199, !dbg !131

while.end201:                                     ; preds = %while.cond199
  %s.ptr223 = inttoptr i64 %payload170 to ptr, !dbg !132
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr223, i32 0, i32 2, !dbg !132
  %ret = load i64, ptr %field224, align 8, !dbg !132
  %s.ptr225 = inttoptr i64 %payload178 to ptr, !dbg !132
  %field226 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr225, i32 0, i32 2, !dbg !132
  %ret227 = load i64, ptr %field226, align 8, !dbg !132
  %type_param_names228 = load i64, ptr %type_param_names, align 8, !dbg !132, !tbaa !11
  %updated229 = load i64, ptr %updated195, align 8, !dbg !132, !tbaa !11
  %ref230 = load ptr, ptr %updated195, align 8, !dbg !132, !tbaa !51
  %call231 = call i64 @mono_infer_match_type(i64 %ret, i64 %ret227, i64 %type_param_names228, ptr %ref230), !dbg !132
  store i64 %call231, ptr %updated195, align 8, !dbg !132, !tbaa !11
  %updated232 = load i64, ptr %updated195, align 8, !dbg !123, !tbaa !11
  ret i64 %updated232, !dbg !123

match.arm233:                                     ; preds = %match.next177
  %bindings234 = load i64, ptr %bindings, align 8, !dbg !116, !tbaa !11
  %call235 = call i64 @mono_infer_copy_list(i64 %bindings234), !dbg !116
  ret i64 %call235, !dbg !116

match.arm237:                                     ; preds = %match.next169
  %payload240 = ashr i64 %param_type1, 8, !dbg !116
  %bindings241 = load i64, ptr %bindings, align 8, !dbg !133, !tbaa !11
  %call242 = call i64 @mono_infer_copy_list(i64 %bindings241), !dbg !133
  ret i64 %call242, !dbg !133

match.next239:                                    ; preds = %match.next169
  %match.cmp244 = icmp eq i64 %tag, 1, !dbg !133
  br i1 %match.cmp244, label %match.arm243, label %match.next245, !dbg !133

match.arm243:                                     ; preds = %match.next239
  %bindings246 = load i64, ptr %bindings, align 8, !dbg !134, !tbaa !11
  %call247 = call i64 @mono_infer_copy_list(i64 %bindings246), !dbg !134
  ret i64 %call247, !dbg !134

match.next245:                                    ; preds = %match.next239
  %match.cmp249 = icmp eq i64 %tag, 5, !dbg !134
  br i1 %match.cmp249, label %match.arm248, label %match.next250, !dbg !134

match.arm248:                                     ; preds = %match.next245
  %payload251 = ashr i64 %param_type1, 8, !dbg !134
  %bindings252 = load i64, ptr %bindings, align 8, !dbg !135, !tbaa !11
  %call253 = call i64 @mono_infer_copy_list(i64 %bindings252), !dbg !135
  ret i64 %call253, !dbg !135

match.next250:                                    ; preds = %match.next245
  %match.cmp255 = icmp eq i64 %tag, 6, !dbg !135
  br i1 %match.cmp255, label %match.arm254, label %match.next256, !dbg !135

match.arm254:                                     ; preds = %match.next250
  %payload257 = ashr i64 %param_type1, 8, !dbg !135
  %bindings258 = load i64, ptr %bindings, align 8, !dbg !136, !tbaa !11
  %call259 = call i64 @mono_infer_copy_list(i64 %bindings258), !dbg !136
  ret i64 %call259, !dbg !136

match.next256:                                    ; preds = %match.next250
  %match.cmp261 = icmp eq i64 %tag, 10, !dbg !136
  br i1 %match.cmp261, label %match.arm260, label %match.next262, !dbg !136

match.arm260:                                     ; preds = %match.next256
  %payload263 = ashr i64 %param_type1, 8, !dbg !136
  %bindings264 = load i64, ptr %bindings, align 8, !dbg !137, !tbaa !11
  %call265 = call i64 @mono_infer_copy_list(i64 %bindings264), !dbg !137
  ret i64 %call265, !dbg !137

match.next262:                                    ; preds = %match.next256
  %match.cmp267 = icmp eq i64 %tag, 11, !dbg !137
  br i1 %match.cmp267, label %match.arm266, label %match.end, !dbg !137

match.arm266:                                     ; preds = %match.next262
  %bindings268 = load i64, ptr %bindings, align 8, !dbg !79, !tbaa !11
  %call269 = call i64 @mono_infer_copy_list(i64 %bindings268), !dbg !79
  ret i64 %call269, !dbg !79
}

define i64 @mono_infer_from_explicit(i64 %0, i64 %1) !dbg !72 {
entry:
  %explicit_type_args = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %explicit_type_args, align 8, !dbg !54
  %type_param_names = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %type_param_names, align 8, !dbg !54
  %result = alloca i64, align 8, !dbg !138
  %call = call i64 @List.new(), !dbg !138
  store i64 %call, ptr %result, align 8, !dbg !138, !tbaa !11
    #dbg_declare(ptr %result, !74, !DIExpression(), !139)
  %explicit_type_args1 = load i64, ptr %explicit_type_args, align 8, !dbg !140, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %explicit_type_args1), !dbg !140
  %n = alloca i64, align 8, !dbg !140
  store i64 %tlen, ptr %n, align 8, !dbg !140
    #dbg_declare(ptr %n, !75, !DIExpression(), !141)
  %i = alloca i64, align 8, !dbg !142
  store i64 0, ptr %i, align 8, !dbg !142, !tbaa !11
    #dbg_declare(ptr %i, !76, !DIExpression(), !143)
  br label %while.cond, !dbg !144

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !144, !tbaa !11
  %lt = icmp slt i64 %i2, %tlen, !dbg !144
  %lt.i64 = zext i1 %lt to i64, !dbg !144
  %cond = trunc i64 %lt.i64 to i1, !dbg !144
  br i1 %cond, label %while.body, label %while.end, !dbg !144

while.body:                                       ; preds = %while.cond
  %explicit_type_args3 = load i64, ptr %explicit_type_args, align 8, !dbg !145, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !145, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %explicit_type_args3, i64 %i4), !dbg !145
  %call5 = call i64 @mono_type_name(i64 %tget), !dbg !145
  %name = alloca i64, align 8, !dbg !145
  store i64 %call5, ptr %name, align 8, !dbg !145
    #dbg_declare(ptr %name, !77, !DIExpression(), !146)
  %result6 = load i64, ptr %result, align 8, !dbg !145, !tbaa !11
  %call7 = call i64 @List.push(i64 %result6, i64 %call5), !dbg !145
  %i8 = load i64, ptr %i, align 8, !dbg !147, !tbaa !11
  %add = add i64 %i8, 1, !dbg !147
  store i64 %add, ptr %i, align 8, !dbg !147, !tbaa !11
  br label %while.cond, !dbg !147

while.end:                                        ; preds = %while.cond
  %type_param_names9 = load i64, ptr %type_param_names, align 8, !dbg !148, !tbaa !11
  %tlen10 = call i64 @__typed_list_len(i64 %type_param_names9), !dbg !148
  %tp_count = alloca i64, align 8, !dbg !148
  store i64 %tlen10, ptr %tp_count, align 8, !dbg !148
    #dbg_declare(ptr %tp_count, !78, !DIExpression(), !149)
  br label %while.cond11, !dbg !150

while.cond11:                                     ; preds = %while.body12, %while.end
  %i14 = load i64, ptr %i, align 8, !dbg !150, !tbaa !11
  %lt15 = icmp slt i64 %i14, %tlen10, !dbg !150
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !150
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !150
  br i1 %cond17, label %while.body12, label %while.end13, !dbg !150

while.body12:                                     ; preds = %while.cond11
  %result18 = load i64, ptr %result, align 8, !dbg !150, !tbaa !11
  %call19 = call i64 @List.push(i64 %result18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !150
  %i20 = load i64, ptr %i, align 8, !dbg !151, !tbaa !11
  %add21 = add i64 %i20, 1, !dbg !151
  store i64 %add21, ptr %i, align 8, !dbg !151, !tbaa !11
  br label %while.cond11, !dbg !151

while.end13:                                      ; preds = %while.cond11
  %result22 = load i64, ptr %result, align 8, !dbg !71, !tbaa !11
  ret i64 %result22, !dbg !71
}

define internal i64 @mono_infer_copy_list(i64 %0) !dbg !152 {
entry:
  %src = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %src, align 8, !dbg !79
  %result = alloca i64, align 8, !dbg !157
  %call = call i64 @List.new(), !dbg !157
  store i64 %call, ptr %result, align 8, !dbg !157, !tbaa !11
    #dbg_declare(ptr %result, !154, !DIExpression(), !158)
  %src1 = load i64, ptr %src, align 8, !dbg !159, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %src1), !dbg !159
  %n = alloca i64, align 8, !dbg !159
  store i64 %tlen, ptr %n, align 8, !dbg !159
    #dbg_declare(ptr %n, !155, !DIExpression(), !160)
  %i = alloca i64, align 8, !dbg !161
  store i64 0, ptr %i, align 8, !dbg !161, !tbaa !11
    #dbg_declare(ptr %i, !156, !DIExpression(), !162)
  br label %while.cond, !dbg !163

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !163, !tbaa !11
  %lt = icmp slt i64 %i2, %tlen, !dbg !163
  %lt.i64 = zext i1 %lt to i64, !dbg !163
  %cond = trunc i64 %lt.i64 to i1, !dbg !163
  br i1 %cond, label %while.body, label %while.end, !dbg !163

while.body:                                       ; preds = %while.cond
  %result3 = load i64, ptr %result, align 8, !dbg !163, !tbaa !11
  %src4 = load i64, ptr %src, align 8, !dbg !163, !tbaa !11
  %i5 = load i64, ptr %i, align 8, !dbg !163, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %src4, i64 %i5), !dbg !163
  %call6 = call i64 @List.push(i64 %result3, i64 %tget), !dbg !163
  %i7 = load i64, ptr %i, align 8, !dbg !164, !tbaa !11
  %add = add i64 %i7, 1, !dbg !164
  store i64 %add, ptr %i, align 8, !dbg !164, !tbaa !11
  br label %while.cond, !dbg !164

while.end:                                        ; preds = %while.cond
  %result8 = load i64, ptr %result, align 8, !dbg !165, !tbaa !11
  ret i64 %result8, !dbg !165
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @mono_infer_is_resolved(i64 %0) !dbg !166 {
entry:
  %bindings = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %bindings, align 8, !dbg !165
  %bindings1 = load i64, ptr %bindings, align 8, !dbg !170, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %bindings1), !dbg !170
  %n = alloca i64, align 8, !dbg !170
  store i64 %tlen, ptr %n, align 8, !dbg !170
    #dbg_declare(ptr %n, !168, !DIExpression(), !171)
  %i = alloca i64, align 8, !dbg !172
  store i64 0, ptr %i, align 8, !dbg !172, !tbaa !11
    #dbg_declare(ptr %i, !169, !DIExpression(), !173)
  br label %while.cond, !dbg !174

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !174, !tbaa !11
  %lt = icmp slt i64 %i2, %tlen, !dbg !174
  %lt.i64 = zext i1 %lt to i64, !dbg !174
  %cond = trunc i64 %lt.i64 to i1, !dbg !174
  br i1 %cond, label %while.body, label %while.end, !dbg !174

while.body:                                       ; preds = %while.cond
  %bindings3 = load i64, ptr %bindings, align 8, !dbg !174, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !174, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %bindings3, i64 %i4), !dbg !174
  %call = call i64 @str_eq(i64 %tget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !174
  %cond5 = trunc i64 %call to i1, !dbg !174
  br i1 %cond5, label %then, label %else, !dbg !174

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !175

then:                                             ; preds = %while.body
  ret i64 0, !dbg !176

else:                                             ; preds = %while.body
  br label %merge, !dbg !176

merge:                                            ; preds = %else
  %i6 = load i64, ptr %i, align 8, !dbg !177, !tbaa !11
  %add = add i64 %i6, 1, !dbg !177
  store i64 %add, ptr %i, align 8, !dbg !177, !tbaa !11
  br label %while.cond, !dbg !177
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/infer.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mono_infer_list_set", linkageName: "mono_infer_list_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "result", scope: !2, file: !1, line: 17, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 18, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 19, type: !7)
!10 = !DILocation(line: 17, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 17, scope: !2)
!16 = !DILocation(line: 18, column: 5, scope: !2)
!17 = !DILocation(line: 18, scope: !2)
!18 = !DILocation(line: 19, column: 5, scope: !2)
!19 = !DILocation(line: 19, scope: !2)
!20 = !DILocation(line: 20, column: 5, scope: !2)
!21 = !DILocation(line: 28, column: 5, scope: !2)
!22 = !DILocation(line: 26, column: 11, scope: !2)
!23 = distinct !DISubprogram(name: "mono_infer_type_args", linkageName: "mono_infer_type_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26, !27, !28, !29, !30, !31}
!25 = !DILocalVariable(name: "tp_count", scope: !23, file: !1, line: 42, type: !7)
!26 = !DILocalVariable(name: "bindings", scope: !23, file: !1, line: 43, type: !7)
!27 = !DILocalVariable(name: "k", scope: !23, file: !1, line: 44, type: !7)
!28 = !DILocalVariable(name: "pt_count", scope: !23, file: !1, line: 51, type: !7)
!29 = !DILocalVariable(name: "at_count", scope: !23, file: !1, line: 52, type: !7)
!30 = !DILocalVariable(name: "count", scope: !23, file: !1, line: 54, type: !7)
!31 = !DILocalVariable(name: "i", scope: !23, file: !1, line: 58, type: !7)
!32 = !DILocation(line: 42, column: 5, scope: !23)
!33 = !DILocation(line: 42, scope: !23)
!34 = !DILocation(line: 43, column: 5, scope: !23)
!35 = !DILocation(line: 43, scope: !23)
!36 = !DILocation(line: 44, column: 5, scope: !23)
!37 = !DILocation(line: 44, scope: !23)
!38 = !DILocation(line: 45, column: 5, scope: !23)
!39 = !DILocation(line: 47, column: 11, scope: !23)
!40 = !DILocation(line: 51, column: 5, scope: !23)
!41 = !DILocation(line: 51, scope: !23)
!42 = !DILocation(line: 52, column: 5, scope: !23)
!43 = !DILocation(line: 52, scope: !23)
!44 = !DILocation(line: 54, column: 5, scope: !23)
!45 = !DILocation(line: 54, scope: !23)
!46 = !DILocation(line: 56, column: 15, scope: !23)
!47 = !DILocation(line: 58, column: 5, scope: !23)
!48 = !DILocation(line: 58, scope: !23)
!49 = !DILocation(line: 59, column: 5, scope: !23)
!50 = !DILocation(line: 60, column: 18, scope: !23)
!51 = !{!52, !52, i64 0}
!52 = !{!"vela_ptr", !13, i64 0}
!53 = !DILocation(line: 61, column: 11, scope: !23)
!54 = !DILocation(line: 64, column: 5, scope: !23)
!55 = distinct !DISubprogram(name: "mono_infer_match_type", linkageName: "mono_infer_match_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70}
!57 = !DILocalVariable(name: "tp_count", scope: !55, file: !1, line: 93, type: !7)
!58 = !DILocalVariable(name: "idx", scope: !55, file: !1, line: 94, type: !7)
!59 = !DILocalVariable(name: "current", scope: !55, file: !1, line: 97, type: !7)
!60 = !DILocalVariable(name: "resolved", scope: !55, file: !1, line: 99, type: !7)
!61 = !DILocalVariable(name: "g_count", scope: !55, file: !1, line: 142, type: !7)
!62 = !DILocalVariable(name: "ag_count", scope: !55, file: !1, line: 143, type: !7)
!63 = !DILocalVariable(name: "n", scope: !55, file: !1, line: 144, type: !7)
!64 = !DILocalVariable(name: "updated", scope: !55, file: !1, line: 148, type: !7)
!65 = !DILocalVariable(name: "j", scope: !55, file: !1, line: 149, type: !7)
!66 = !DILocalVariable(name: "fp_count", scope: !55, file: !1, line: 166, type: !7)
!67 = !DILocalVariable(name: "afp_count", scope: !55, file: !1, line: 167, type: !7)
!68 = !DILocalVariable(name: "n", scope: !55, file: !1, line: 168, type: !7)
!69 = !DILocalVariable(name: "updated", scope: !55, file: !1, line: 172, type: !7)
!70 = !DILocalVariable(name: "j", scope: !55, file: !1, line: 173, type: !7)
!71 = !DILocation(line: 83, column: 5, scope: !72)
!72 = distinct !DISubprogram(name: "mono_infer_from_explicit", linkageName: "mono_infer_from_explicit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !73)
!73 = !{!74, !75, !76, !77, !78}
!74 = !DILocalVariable(name: "result", scope: !72, file: !1, line: 69, type: !7)
!75 = !DILocalVariable(name: "n", scope: !72, file: !1, line: 70, type: !7)
!76 = !DILocalVariable(name: "i", scope: !72, file: !1, line: 71, type: !7)
!77 = !DILocalVariable(name: "name", scope: !72, file: !1, line: 73, type: !7)
!78 = !DILocalVariable(name: "tp_count", scope: !72, file: !1, line: 78, type: !7)
!79 = !DILocation(line: 202, column: 13, scope: !55)
!80 = !DILocation(line: 93, column: 13, scope: !55)
!81 = !DILocation(line: 93, scope: !55)
!82 = !DILocation(line: 94, column: 13, scope: !55)
!83 = !DILocation(line: 94, scope: !55)
!84 = !DILocation(line: 95, column: 13, scope: !55)
!85 = !DILocation(line: 106, column: 13, scope: !55)
!86 = !DILocation(line: 97, column: 21, scope: !55)
!87 = !DILocation(line: 97, scope: !55)
!88 = !DILocation(line: 102, column: 21, scope: !55)
!89 = !DILocation(line: 104, column: 21, scope: !55)
!90 = !DILocation(line: 99, column: 25, scope: !55)
!91 = !DILocation(line: 99, scope: !55)
!92 = !DILocation(line: 100, column: 25, scope: !55)
!93 = !DILocation(line: 114, column: 21, scope: !55)
!94 = !DILocation(line: 111, column: 21, scope: !55)
!95 = !DILocation(line: 124, column: 21, scope: !55)
!96 = !DILocation(line: 121, column: 21, scope: !55)
!97 = !DILocation(line: 134, column: 21, scope: !55)
!98 = !DILocation(line: 131, column: 21, scope: !55)
!99 = !DILocation(line: 159, column: 21, scope: !55)
!100 = !DILocation(line: 156, column: 21, scope: !55)
!101 = !DILocation(line: 142, column: 25, scope: !55)
!102 = !DILocation(line: 142, scope: !55)
!103 = !DILocation(line: 143, column: 25, scope: !55)
!104 = !DILocation(line: 143, scope: !55)
!105 = !DILocation(line: 144, column: 25, scope: !55)
!106 = !DILocation(line: 144, scope: !55)
!107 = !DILocation(line: 154, column: 25, scope: !55)
!108 = !DILocation(line: 146, column: 31, scope: !55)
!109 = !DILocation(line: 148, column: 25, scope: !55)
!110 = !DILocation(line: 148, scope: !55)
!111 = !DILocation(line: 149, column: 25, scope: !55)
!112 = !DILocation(line: 149, scope: !55)
!113 = !DILocation(line: 150, column: 25, scope: !55)
!114 = !DILocation(line: 151, column: 37, scope: !55)
!115 = !DILocation(line: 152, column: 31, scope: !55)
!116 = !DILocation(line: 182, column: 21, scope: !55)
!117 = !DILocation(line: 166, column: 21, scope: !55)
!118 = !DILocation(line: 166, scope: !55)
!119 = !DILocation(line: 167, column: 21, scope: !55)
!120 = !DILocation(line: 167, scope: !55)
!121 = !DILocation(line: 168, column: 21, scope: !55)
!122 = !DILocation(line: 168, scope: !55)
!123 = !DILocation(line: 179, column: 21, scope: !55)
!124 = !DILocation(line: 170, column: 27, scope: !55)
!125 = !DILocation(line: 172, column: 21, scope: !55)
!126 = !DILocation(line: 172, scope: !55)
!127 = !DILocation(line: 173, column: 21, scope: !55)
!128 = !DILocation(line: 173, scope: !55)
!129 = !DILocation(line: 174, column: 21, scope: !55)
!130 = !DILocation(line: 175, column: 33, scope: !55)
!131 = !DILocation(line: 176, column: 27, scope: !55)
!132 = !DILocation(line: 178, column: 29, scope: !55)
!133 = !DILocation(line: 187, column: 13, scope: !55)
!134 = !DILocation(line: 190, column: 13, scope: !55)
!135 = !DILocation(line: 193, column: 13, scope: !55)
!136 = !DILocation(line: 196, column: 13, scope: !55)
!137 = !DILocation(line: 199, column: 13, scope: !55)
!138 = !DILocation(line: 69, column: 5, scope: !72)
!139 = !DILocation(line: 69, scope: !72)
!140 = !DILocation(line: 70, column: 5, scope: !72)
!141 = !DILocation(line: 70, scope: !72)
!142 = !DILocation(line: 71, column: 5, scope: !72)
!143 = !DILocation(line: 71, scope: !72)
!144 = !DILocation(line: 72, column: 5, scope: !72)
!145 = !DILocation(line: 73, column: 9, scope: !72)
!146 = !DILocation(line: 73, scope: !72)
!147 = !DILocation(line: 75, column: 11, scope: !72)
!148 = !DILocation(line: 78, column: 5, scope: !72)
!149 = !DILocation(line: 78, scope: !72)
!150 = !DILocation(line: 79, column: 5, scope: !72)
!151 = !DILocation(line: 81, column: 11, scope: !72)
!152 = distinct !DISubprogram(name: "mono_infer_copy_list", linkageName: "mono_infer_copy_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !153)
!153 = !{!154, !155, !156}
!154 = !DILocalVariable(name: "result", scope: !152, file: !1, line: 209, type: !7)
!155 = !DILocalVariable(name: "n", scope: !152, file: !1, line: 210, type: !7)
!156 = !DILocalVariable(name: "i", scope: !152, file: !1, line: 211, type: !7)
!157 = !DILocation(line: 209, column: 5, scope: !152)
!158 = !DILocation(line: 209, scope: !152)
!159 = !DILocation(line: 210, column: 5, scope: !152)
!160 = !DILocation(line: 210, scope: !152)
!161 = !DILocation(line: 211, column: 5, scope: !152)
!162 = !DILocation(line: 211, scope: !152)
!163 = !DILocation(line: 212, column: 5, scope: !152)
!164 = !DILocation(line: 214, column: 11, scope: !152)
!165 = !DILocation(line: 216, column: 5, scope: !152)
!166 = distinct !DISubprogram(name: "mono_infer_is_resolved", linkageName: "mono_infer_is_resolved", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168, !169}
!168 = !DILocalVariable(name: "n", scope: !166, file: !1, line: 221, type: !7)
!169 = !DILocalVariable(name: "i", scope: !166, file: !1, line: 222, type: !7)
!170 = !DILocation(line: 221, column: 5, scope: !166)
!171 = !DILocation(line: 221, scope: !166)
!172 = !DILocation(line: 222, column: 5, scope: !166)
!173 = !DILocation(line: 222, scope: !166)
!174 = !DILocation(line: 223, column: 5, scope: !166)
!175 = !DILocation(line: 229, column: 5, scope: !166)
!176 = !DILocation(line: 225, column: 13, scope: !166)
!177 = !DILocation(line: 227, column: 11, scope: !166)
