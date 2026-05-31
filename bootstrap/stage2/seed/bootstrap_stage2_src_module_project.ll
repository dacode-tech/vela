; ModuleID = 'bootstrap/stage2/src/module/project.vl'
source_filename = "bootstrap/stage2/src/module/project.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".ll\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c".vlmeta\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @make_output_path(i64 %0, i64 %1) !dbg !2 {
entry:
  %emit_dir = alloca i64, align 8
  store i64 %0, ptr %emit_dir, align 8
  %input_path = alloca i64, align 8
  store i64 %1, ptr %input_path, align 8
  %input_path1 = load i64, ptr %input_path, align 8, !dbg !16, !tbaa !17
  %call = call i64 @strlen(i64 %input_path1), !dbg !16
  %path_len = alloca i64, align 8, !dbg !16
  store i64 %call, ptr %path_len, align 8, !dbg !16
    #dbg_declare(ptr %path_len, !6, !DIExpression(), !21)
  %safe = alloca i64, align 8, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %safe, align 8, !dbg !22, !tbaa !17
    #dbg_declare(ptr %safe, !8, !DIExpression(), !23)
  %i = alloca i64, align 8, !dbg !24
  store i64 0, ptr %i, align 8, !dbg !24, !tbaa !17
    #dbg_declare(ptr %i, !9, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !26, !tbaa !17
  %lt = icmp slt i64 %i2, %call, !dbg !26
  %lt.i64 = zext i1 %lt to i64, !dbg !26
  %cond = trunc i64 %lt.i64 to i1, !dbg !26
  br i1 %cond, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %input_path3 = load i64, ptr %input_path, align 8, !dbg !27, !tbaa !17
  %i4 = load i64, ptr %i, align 8, !dbg !27, !tbaa !17
  %call5 = call i64 @byte_at(i64 %input_path3, i64 %i4), !dbg !27
  %c = alloca i64, align 8, !dbg !27
  store i64 %call5, ptr %c, align 8, !dbg !27
    #dbg_declare(ptr %c, !10, !DIExpression(), !28)
  %eq = icmp eq i64 %call5, 47, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond6, label %then, label %else, !dbg !27

while.end:                                        ; preds = %while.cond
  %safe13 = load i64, ptr %safe, align 8, !dbg !29, !tbaa !17
  %call14 = call i64 @strlen(i64 %safe13), !dbg !29
  %safe_len = alloca i64, align 8, !dbg !29
  store i64 %call14, ptr %safe_len, align 8, !dbg !29
    #dbg_declare(ptr %safe_len, !11, !DIExpression(), !30)
  %ge = icmp sge i64 %call14, 3, !dbg !29
  %ge.i64 = zext i1 %ge to i64, !dbg !29
  %cond15 = trunc i64 %ge.i64 to i1, !dbg !29
  br i1 %cond15, label %then16, label %else17, !dbg !29

then:                                             ; preds = %while.body
  %safe7 = load i64, ptr %safe, align 8, !dbg !31, !tbaa !17
  %call8 = call i64 @__vela_string_concat(i64 %safe7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !31
  store i64 %call8, ptr %safe, align 8, !dbg !31, !tbaa !17
  br label %merge, !dbg !31

else:                                             ; preds = %while.body
  %safe9 = load i64, ptr %safe, align 8, !dbg !32, !tbaa !17
  %call10 = call i64 @char_to_string(i64 %call5), !dbg !32
  %call11 = call i64 @__vela_string_concat(i64 %safe9, i64 %call10), !dbg !32
  store i64 %call11, ptr %safe, align 8, !dbg !32, !tbaa !17
  br label %merge, !dbg !32

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call11, %else ], !dbg !32
  %i12 = load i64, ptr %i, align 8, !dbg !33, !tbaa !17
  %add = add i64 %i12, 1, !dbg !33
  store i64 %add, ptr %i, align 8, !dbg !33, !tbaa !17
  br label %while.cond, !dbg !33

then16:                                           ; preds = %while.end
  %safe19 = load i64, ptr %safe, align 8, !dbg !34, !tbaa !17
  %sub = sub i64 %call14, 3, !dbg !34
  %call20 = call i64 @byte_at(i64 %safe19, i64 %sub), !dbg !34
  %e1 = alloca i64, align 8, !dbg !34
  store i64 %call20, ptr %e1, align 8, !dbg !34
    #dbg_declare(ptr %e1, !12, !DIExpression(), !35)
  %safe21 = load i64, ptr %safe, align 8, !dbg !36, !tbaa !17
  %sub22 = sub i64 %call14, 2, !dbg !36
  %call23 = call i64 @byte_at(i64 %safe21, i64 %sub22), !dbg !36
  %e2 = alloca i64, align 8, !dbg !36
  store i64 %call23, ptr %e2, align 8, !dbg !36
    #dbg_declare(ptr %e2, !13, !DIExpression(), !37)
  %safe24 = load i64, ptr %safe, align 8, !dbg !38, !tbaa !17
  %sub25 = sub i64 %call14, 1, !dbg !38
  %call26 = call i64 @byte_at(i64 %safe24, i64 %sub25), !dbg !38
  %e3 = alloca i64, align 8, !dbg !38
  store i64 %call26, ptr %e3, align 8, !dbg !38
    #dbg_declare(ptr %e3, !14, !DIExpression(), !39)
  %eq27 = icmp eq i64 %call20, 46, !dbg !38
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !38
  %and.l = trunc i64 %eq.i6428 to i1, !dbg !38
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !38

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !40

merge18:                                          ; preds = %else17, %merge41
  %ifval47 = phi i64 [ %ifval46, %merge41 ], [ 0, %else17 ], !dbg !40
  %result = alloca i64, align 8, !dbg !41
  %emit_dir48 = load i64, ptr %emit_dir, align 8, !dbg !41, !tbaa !17
  %call49 = call i64 @__vela_string_concat(i64 %emit_dir48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !41
  store i64 %call49, ptr %result, align 8, !dbg !41, !tbaa !17
    #dbg_declare(ptr %result, !15, !DIExpression(), !42)
  %result50 = load i64, ptr %result, align 8, !dbg !43, !tbaa !17
  %safe51 = load i64, ptr %safe, align 8, !dbg !43, !tbaa !17
  %call52 = call i64 @__vela_string_concat(i64 %result50, i64 %safe51), !dbg !43
  store i64 %call52, ptr %result, align 8, !dbg !43, !tbaa !17
  %result53 = load i64, ptr %result, align 8, !dbg !44, !tbaa !17
  ret i64 %result53, !dbg !44

and.rhs:                                          ; preds = %then16
  %eq29 = icmp eq i64 %call23, 118, !dbg !38
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !38
  %and.r = trunc i64 %eq.i6430 to i1, !dbg !38
  br label %and.merge, !dbg !38

and.merge:                                        ; preds = %and.rhs, %then16
  %and = phi i64 [ 0, %then16 ], [ %eq.i6430, %and.rhs ], !dbg !38
  %and.l31 = trunc i64 %and to i1, !dbg !38
  br i1 %and.l31, label %and.rhs32, label %and.merge33, !dbg !38

and.rhs32:                                        ; preds = %and.merge
  %eq34 = icmp eq i64 %call26, 108, !dbg !38
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !38
  %and.r36 = trunc i64 %eq.i6435 to i1, !dbg !38
  br label %and.merge33, !dbg !38

and.merge33:                                      ; preds = %and.rhs32, %and.merge
  %and37 = phi i64 [ 0, %and.merge ], [ %eq.i6435, %and.rhs32 ], !dbg !38
  %cond38 = trunc i64 %and37 to i1, !dbg !38
  br i1 %cond38, label %then39, label %else40, !dbg !38

then39:                                           ; preds = %and.merge33
  %safe42 = load i64, ptr %safe, align 8, !dbg !40, !tbaa !17
  %sub43 = sub i64 %call14, 3, !dbg !40
  %call44 = call i64 @substr(i64 %safe42, i64 0, i64 %sub43), !dbg !40
  %call45 = call i64 @__vela_string_concat(i64 %call44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !40
  store i64 %call45, ptr %safe, align 8, !dbg !40, !tbaa !17
  br label %merge41, !dbg !40

else40:                                           ; preds = %and.merge33
  br label %merge41, !dbg !40

merge41:                                          ; preds = %else40, %then39
  %ifval46 = phi i64 [ %call45, %then39 ], [ 0, %else40 ], !dbg !40
  br label %merge18, !dbg !40
}

declare i64 @char_to_string(i64)

declare i64 @substr(i64, i64, i64)

define i64 @make_meta_path(i64 %0, i64 %1) !dbg !45 {
entry:
  %meta_dir = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %meta_dir, align 8, !dbg !44
  %input_path = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %input_path, align 8, !dbg !44
  %input_path1 = load i64, ptr %input_path, align 8, !dbg !56, !tbaa !17
  %call = call i64 @strlen(i64 %input_path1), !dbg !56
  %path_len = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %path_len, align 8, !dbg !56
    #dbg_declare(ptr %path_len, !47, !DIExpression(), !57)
  %safe = alloca i64, align 8, !dbg !58
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %safe, align 8, !dbg !58, !tbaa !17
    #dbg_declare(ptr %safe, !48, !DIExpression(), !59)
  %i = alloca i64, align 8, !dbg !60
  store i64 0, ptr %i, align 8, !dbg !60, !tbaa !17
    #dbg_declare(ptr %i, !49, !DIExpression(), !61)
  br label %while.cond, !dbg !62

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !62, !tbaa !17
  %lt = icmp slt i64 %i2, %call, !dbg !62
  %lt.i64 = zext i1 %lt to i64, !dbg !62
  %cond = trunc i64 %lt.i64 to i1, !dbg !62
  br i1 %cond, label %while.body, label %while.end, !dbg !62

while.body:                                       ; preds = %while.cond
  %input_path3 = load i64, ptr %input_path, align 8, !dbg !63, !tbaa !17
  %i4 = load i64, ptr %i, align 8, !dbg !63, !tbaa !17
  %call5 = call i64 @byte_at(i64 %input_path3, i64 %i4), !dbg !63
  %c = alloca i64, align 8, !dbg !63
  store i64 %call5, ptr %c, align 8, !dbg !63
    #dbg_declare(ptr %c, !50, !DIExpression(), !64)
  %eq = icmp eq i64 %call5, 47, !dbg !63
  %eq.i64 = zext i1 %eq to i64, !dbg !63
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !63
  br i1 %cond6, label %then, label %else, !dbg !63

while.end:                                        ; preds = %while.cond
  %safe13 = load i64, ptr %safe, align 8, !dbg !65, !tbaa !17
  %call14 = call i64 @strlen(i64 %safe13), !dbg !65
  %safe_len = alloca i64, align 8, !dbg !65
  store i64 %call14, ptr %safe_len, align 8, !dbg !65
    #dbg_declare(ptr %safe_len, !51, !DIExpression(), !66)
  %ge = icmp sge i64 %call14, 3, !dbg !65
  %ge.i64 = zext i1 %ge to i64, !dbg !65
  %cond15 = trunc i64 %ge.i64 to i1, !dbg !65
  br i1 %cond15, label %then16, label %else17, !dbg !65

then:                                             ; preds = %while.body
  %safe7 = load i64, ptr %safe, align 8, !dbg !67, !tbaa !17
  %call8 = call i64 @__vela_string_concat(i64 %safe7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !67
  store i64 %call8, ptr %safe, align 8, !dbg !67, !tbaa !17
  br label %merge, !dbg !67

else:                                             ; preds = %while.body
  %safe9 = load i64, ptr %safe, align 8, !dbg !68, !tbaa !17
  %call10 = call i64 @char_to_string(i64 %call5), !dbg !68
  %call11 = call i64 @__vela_string_concat(i64 %safe9, i64 %call10), !dbg !68
  store i64 %call11, ptr %safe, align 8, !dbg !68, !tbaa !17
  br label %merge, !dbg !68

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call11, %else ], !dbg !68
  %i12 = load i64, ptr %i, align 8, !dbg !69, !tbaa !17
  %add = add i64 %i12, 1, !dbg !69
  store i64 %add, ptr %i, align 8, !dbg !69, !tbaa !17
  br label %while.cond, !dbg !69

then16:                                           ; preds = %while.end
  %safe19 = load i64, ptr %safe, align 8, !dbg !70, !tbaa !17
  %sub = sub i64 %call14, 3, !dbg !70
  %call20 = call i64 @byte_at(i64 %safe19, i64 %sub), !dbg !70
  %e1 = alloca i64, align 8, !dbg !70
  store i64 %call20, ptr %e1, align 8, !dbg !70
    #dbg_declare(ptr %e1, !52, !DIExpression(), !71)
  %safe21 = load i64, ptr %safe, align 8, !dbg !72, !tbaa !17
  %sub22 = sub i64 %call14, 2, !dbg !72
  %call23 = call i64 @byte_at(i64 %safe21, i64 %sub22), !dbg !72
  %e2 = alloca i64, align 8, !dbg !72
  store i64 %call23, ptr %e2, align 8, !dbg !72
    #dbg_declare(ptr %e2, !53, !DIExpression(), !73)
  %safe24 = load i64, ptr %safe, align 8, !dbg !74, !tbaa !17
  %sub25 = sub i64 %call14, 1, !dbg !74
  %call26 = call i64 @byte_at(i64 %safe24, i64 %sub25), !dbg !74
  %e3 = alloca i64, align 8, !dbg !74
  store i64 %call26, ptr %e3, align 8, !dbg !74
    #dbg_declare(ptr %e3, !54, !DIExpression(), !75)
  %eq27 = icmp eq i64 %call20, 46, !dbg !74
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !74
  %and.l = trunc i64 %eq.i6428 to i1, !dbg !74
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !74

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !76

merge18:                                          ; preds = %else17, %merge41
  %ifval47 = phi i64 [ %ifval46, %merge41 ], [ 0, %else17 ], !dbg !76
  %result = alloca i64, align 8, !dbg !77
  %meta_dir48 = load i64, ptr %meta_dir, align 8, !dbg !77, !tbaa !17
  %call49 = call i64 @__vela_string_concat(i64 %meta_dir48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !77
  store i64 %call49, ptr %result, align 8, !dbg !77, !tbaa !17
    #dbg_declare(ptr %result, !55, !DIExpression(), !78)
  %result50 = load i64, ptr %result, align 8, !dbg !79, !tbaa !17
  %safe51 = load i64, ptr %safe, align 8, !dbg !79, !tbaa !17
  %call52 = call i64 @__vela_string_concat(i64 %result50, i64 %safe51), !dbg !79
  store i64 %call52, ptr %result, align 8, !dbg !79, !tbaa !17
  %result53 = load i64, ptr %result, align 8, !dbg !80, !tbaa !17
  ret i64 %result53, !dbg !80

and.rhs:                                          ; preds = %then16
  %eq29 = icmp eq i64 %call23, 118, !dbg !74
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !74
  %and.r = trunc i64 %eq.i6430 to i1, !dbg !74
  br label %and.merge, !dbg !74

and.merge:                                        ; preds = %and.rhs, %then16
  %and = phi i64 [ 0, %then16 ], [ %eq.i6430, %and.rhs ], !dbg !74
  %and.l31 = trunc i64 %and to i1, !dbg !74
  br i1 %and.l31, label %and.rhs32, label %and.merge33, !dbg !74

and.rhs32:                                        ; preds = %and.merge
  %eq34 = icmp eq i64 %call26, 108, !dbg !74
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !74
  %and.r36 = trunc i64 %eq.i6435 to i1, !dbg !74
  br label %and.merge33, !dbg !74

and.merge33:                                      ; preds = %and.rhs32, %and.merge
  %and37 = phi i64 [ 0, %and.merge ], [ %eq.i6435, %and.rhs32 ], !dbg !74
  %cond38 = trunc i64 %and37 to i1, !dbg !74
  br i1 %cond38, label %then39, label %else40, !dbg !74

then39:                                           ; preds = %and.merge33
  %safe42 = load i64, ptr %safe, align 8, !dbg !76, !tbaa !17
  %sub43 = sub i64 %call14, 3, !dbg !76
  %call44 = call i64 @substr(i64 %safe42, i64 0, i64 %sub43), !dbg !76
  %call45 = call i64 @__vela_string_concat(i64 %call44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !76
  store i64 %call45, ptr %safe, align 8, !dbg !76, !tbaa !17
  br label %merge41, !dbg !76

else40:                                           ; preds = %and.merge33
  br label %merge41, !dbg !76

merge41:                                          ; preds = %else40, %then39
  %ifval46 = phi i64 [ %call45, %then39 ], [ 0, %else40 ], !dbg !76
  br label %merge18, !dbg !76
}

define i64 @parse_file_list(i64 %0) !dbg !81 {
entry:
  %content = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %content, align 8, !dbg !80
  %paths = alloca i64, align 8, !dbg !89
  %call = call i64 @List.new(), !dbg !89
  store i64 %call, ptr %paths, align 8, !dbg !89, !tbaa !17
    #dbg_declare(ptr %paths, !83, !DIExpression(), !90)
  %content1 = load i64, ptr %content, align 8, !dbg !91, !tbaa !17
  %call2 = call i64 @strlen(i64 %content1), !dbg !91
  %total = alloca i64, align 8, !dbg !91
  store i64 %call2, ptr %total, align 8, !dbg !91
    #dbg_declare(ptr %total, !84, !DIExpression(), !92)
  %line_start = alloca i64, align 8, !dbg !93
  store i64 0, ptr %line_start, align 8, !dbg !93, !tbaa !17
    #dbg_declare(ptr %line_start, !85, !DIExpression(), !94)
  %i = alloca i64, align 8, !dbg !95
  store i64 0, ptr %i, align 8, !dbg !95, !tbaa !17
    #dbg_declare(ptr %i, !86, !DIExpression(), !96)
  br label %while.cond, !dbg !97

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !97, !tbaa !17
  %lt = icmp slt i64 %i3, %call2, !dbg !97
  %lt.i64 = zext i1 %lt to i64, !dbg !97
  %cond = trunc i64 %lt.i64 to i1, !dbg !97
  br i1 %cond, label %while.body, label %while.end, !dbg !97

while.body:                                       ; preds = %while.cond
  %content4 = load i64, ptr %content, align 8, !dbg !97, !tbaa !17
  %i5 = load i64, ptr %i, align 8, !dbg !97, !tbaa !17
  %call6 = call i64 @byte_at(i64 %content4, i64 %i5), !dbg !97
  %eq = icmp eq i64 %call6, 10, !dbg !97
  %eq.i64 = zext i1 %eq to i64, !dbg !97
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !97
  br i1 %cond7, label %then, label %else, !dbg !97

while.end:                                        ; preds = %while.cond
  %line_start32 = load i64, ptr %line_start, align 8, !dbg !98, !tbaa !17
  %lt33 = icmp slt i64 %line_start32, %call2, !dbg !98
  %lt.i6434 = zext i1 %lt33 to i64, !dbg !98
  %cond35 = trunc i64 %lt.i6434 to i1, !dbg !98
  br i1 %cond35, label %then36, label %else37, !dbg !98

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !97, !tbaa !17
  %line_start9 = load i64, ptr %line_start, align 8, !dbg !97, !tbaa !17
  %gt = icmp sgt i64 %i8, %line_start9, !dbg !97
  %gt.i64 = zext i1 %gt to i64, !dbg !97
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !97
  br i1 %cond10, label %then11, label %else12, !dbg !97

else:                                             ; preds = %while.body
  br label %merge, !dbg !99

merge:                                            ; preds = %else, %merge13
  %ifval29 = phi i64 [ %add, %merge13 ], [ 0, %else ], !dbg !99
  %i30 = load i64, ptr %i, align 8, !dbg !98, !tbaa !17
  %add31 = add i64 %i30, 1, !dbg !98
  store i64 %add31, ptr %i, align 8, !dbg !98, !tbaa !17
  br label %while.cond, !dbg !98

then11:                                           ; preds = %then
  %content14 = load i64, ptr %content, align 8, !dbg !97, !tbaa !17
  %line_start15 = load i64, ptr %line_start, align 8, !dbg !97, !tbaa !17
  %call16 = call i64 @byte_at(i64 %content14, i64 %line_start15), !dbg !97
  %ne = icmp ne i64 %call16, 35, !dbg !97
  %ne.i64 = zext i1 %ne to i64, !dbg !97
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !97
  br i1 %cond17, label %then18, label %else19, !dbg !97

else12:                                           ; preds = %then
  br label %merge13, !dbg !100

merge13:                                          ; preds = %else12, %merge20
  %ifval27 = phi i64 [ %ifval, %merge20 ], [ 0, %else12 ], !dbg !100
  %i28 = load i64, ptr %i, align 8, !dbg !99, !tbaa !17
  %add = add i64 %i28, 1, !dbg !99
  store i64 %add, ptr %line_start, align 8, !dbg !99, !tbaa !17
  br label %merge, !dbg !99

then18:                                           ; preds = %then11
  %content21 = load i64, ptr %content, align 8, !dbg !100, !tbaa !17
  %line_start22 = load i64, ptr %line_start, align 8, !dbg !100, !tbaa !17
  %i23 = load i64, ptr %i, align 8, !dbg !100, !tbaa !17
  %call24 = call i64 @substr(i64 %content21, i64 %line_start22, i64 %i23), !dbg !100
  %line = alloca i64, align 8, !dbg !100
  store i64 %call24, ptr %line, align 8, !dbg !100
    #dbg_declare(ptr %line, !87, !DIExpression(), !101)
  %paths25 = load i64, ptr %paths, align 8, !dbg !100, !tbaa !17
  %call26 = call i64 @List.push(i64 %paths25, i64 %call24), !dbg !100
  br label %merge20, !dbg !100

else19:                                           ; preds = %then11
  br label %merge20, !dbg !100

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %call26, %then18 ], [ 0, %else19 ], !dbg !100
  br label %merge13, !dbg !100

then36:                                           ; preds = %while.end
  %content39 = load i64, ptr %content, align 8, !dbg !98, !tbaa !17
  %line_start40 = load i64, ptr %line_start, align 8, !dbg !98, !tbaa !17
  %call41 = call i64 @byte_at(i64 %content39, i64 %line_start40), !dbg !98
  %ne42 = icmp ne i64 %call41, 35, !dbg !98
  %ne.i6443 = zext i1 %ne42 to i64, !dbg !98
  %cond44 = trunc i64 %ne.i6443 to i1, !dbg !98
  br i1 %cond44, label %then45, label %else46, !dbg !98

else37:                                           ; preds = %while.end
  br label %merge38, !dbg !102

merge38:                                          ; preds = %else37, %merge47
  %ifval55 = phi i64 [ %ifval54, %merge47 ], [ 0, %else37 ], !dbg !102
  %paths56 = load i64, ptr %paths, align 8, !dbg !103, !tbaa !17
  ret i64 %paths56, !dbg !103

then45:                                           ; preds = %then36
  %content48 = load i64, ptr %content, align 8, !dbg !102, !tbaa !17
  %line_start49 = load i64, ptr %line_start, align 8, !dbg !102, !tbaa !17
  %call50 = call i64 @substr(i64 %content48, i64 %line_start49, i64 %call2), !dbg !102
  %line51 = alloca i64, align 8, !dbg !102
  store i64 %call50, ptr %line51, align 8, !dbg !102
    #dbg_declare(ptr %line51, !88, !DIExpression(), !104)
  %paths52 = load i64, ptr %paths, align 8, !dbg !102, !tbaa !17
  %call53 = call i64 @List.push(i64 %paths52, i64 %call50), !dbg !102
  br label %merge47, !dbg !102

else46:                                           ; preds = %then36
  br label %merge47, !dbg !102

merge47:                                          ; preds = %else46, %then45
  %ifval54 = phi i64 [ %call53, %then45 ], [ 0, %else46 ], !dbg !102
  br label %merge38, !dbg !102
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/module/project.vl", directory: ".")
!2 = distinct !DISubprogram(name: "make_output_path", linkageName: "make_output_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15}
!6 = !DILocalVariable(name: "path_len", scope: !2, file: !1, line: 18, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "safe", scope: !2, file: !1, line: 19, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 20, type: !7)
!10 = !DILocalVariable(name: "c", scope: !2, file: !1, line: 22, type: !7)
!11 = !DILocalVariable(name: "safe_len", scope: !2, file: !1, line: 31, type: !7)
!12 = !DILocalVariable(name: "e1", scope: !2, file: !1, line: 33, type: !7)
!13 = !DILocalVariable(name: "e2", scope: !2, file: !1, line: 34, type: !7)
!14 = !DILocalVariable(name: "e3", scope: !2, file: !1, line: 35, type: !7)
!15 = !DILocalVariable(name: "result", scope: !2, file: !1, line: 41, type: !7)
!16 = !DILocation(line: 18, column: 5, scope: !2)
!17 = !{!18, !18, i64 0}
!18 = !{!"vela_i64", !19, i64 0}
!19 = !{!"omnipotent_char", !20, i64 0}
!20 = !{!"Vela TBAA"}
!21 = !DILocation(line: 18, scope: !2)
!22 = !DILocation(line: 19, column: 5, scope: !2)
!23 = !DILocation(line: 19, scope: !2)
!24 = !DILocation(line: 20, column: 5, scope: !2)
!25 = !DILocation(line: 20, scope: !2)
!26 = !DILocation(line: 21, column: 5, scope: !2)
!27 = !DILocation(line: 22, column: 9, scope: !2)
!28 = !DILocation(line: 22, scope: !2)
!29 = !DILocation(line: 31, column: 5, scope: !2)
!30 = !DILocation(line: 31, scope: !2)
!31 = !DILocation(line: 24, column: 18, scope: !2)
!32 = !DILocation(line: 26, column: 18, scope: !2)
!33 = !DILocation(line: 28, column: 11, scope: !2)
!34 = !DILocation(line: 33, column: 9, scope: !2)
!35 = !DILocation(line: 33, scope: !2)
!36 = !DILocation(line: 34, column: 9, scope: !2)
!37 = !DILocation(line: 34, scope: !2)
!38 = !DILocation(line: 35, column: 9, scope: !2)
!39 = !DILocation(line: 35, scope: !2)
!40 = !DILocation(line: 38, column: 18, scope: !2)
!41 = !DILocation(line: 41, column: 5, scope: !2)
!42 = !DILocation(line: 41, scope: !2)
!43 = !DILocation(line: 42, column: 12, scope: !2)
!44 = !DILocation(line: 43, column: 5, scope: !2)
!45 = distinct !DISubprogram(name: "make_meta_path", linkageName: "make_meta_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48, !49, !50, !51, !52, !53, !54, !55}
!47 = !DILocalVariable(name: "path_len", scope: !45, file: !1, line: 51, type: !7)
!48 = !DILocalVariable(name: "safe", scope: !45, file: !1, line: 52, type: !7)
!49 = !DILocalVariable(name: "i", scope: !45, file: !1, line: 53, type: !7)
!50 = !DILocalVariable(name: "c", scope: !45, file: !1, line: 55, type: !7)
!51 = !DILocalVariable(name: "safe_len", scope: !45, file: !1, line: 63, type: !7)
!52 = !DILocalVariable(name: "e1", scope: !45, file: !1, line: 65, type: !7)
!53 = !DILocalVariable(name: "e2", scope: !45, file: !1, line: 66, type: !7)
!54 = !DILocalVariable(name: "e3", scope: !45, file: !1, line: 67, type: !7)
!55 = !DILocalVariable(name: "result", scope: !45, file: !1, line: 72, type: !7)
!56 = !DILocation(line: 51, column: 5, scope: !45)
!57 = !DILocation(line: 51, scope: !45)
!58 = !DILocation(line: 52, column: 5, scope: !45)
!59 = !DILocation(line: 52, scope: !45)
!60 = !DILocation(line: 53, column: 5, scope: !45)
!61 = !DILocation(line: 53, scope: !45)
!62 = !DILocation(line: 54, column: 5, scope: !45)
!63 = !DILocation(line: 55, column: 9, scope: !45)
!64 = !DILocation(line: 55, scope: !45)
!65 = !DILocation(line: 63, column: 5, scope: !45)
!66 = !DILocation(line: 63, scope: !45)
!67 = !DILocation(line: 57, column: 18, scope: !45)
!68 = !DILocation(line: 59, column: 18, scope: !45)
!69 = !DILocation(line: 61, column: 11, scope: !45)
!70 = !DILocation(line: 65, column: 9, scope: !45)
!71 = !DILocation(line: 65, scope: !45)
!72 = !DILocation(line: 66, column: 9, scope: !45)
!73 = !DILocation(line: 66, scope: !45)
!74 = !DILocation(line: 67, column: 9, scope: !45)
!75 = !DILocation(line: 67, scope: !45)
!76 = !DILocation(line: 69, column: 18, scope: !45)
!77 = !DILocation(line: 72, column: 5, scope: !45)
!78 = !DILocation(line: 72, scope: !45)
!79 = !DILocation(line: 73, column: 12, scope: !45)
!80 = !DILocation(line: 74, column: 5, scope: !45)
!81 = distinct !DISubprogram(name: "parse_file_list", linkageName: "parse_file_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85, !86, !87, !88}
!83 = !DILocalVariable(name: "paths", scope: !81, file: !1, line: 79, type: !7)
!84 = !DILocalVariable(name: "total", scope: !81, file: !1, line: 80, type: !7)
!85 = !DILocalVariable(name: "line_start", scope: !81, file: !1, line: 81, type: !7)
!86 = !DILocalVariable(name: "i", scope: !81, file: !1, line: 82, type: !7)
!87 = !DILocalVariable(name: "line", scope: !81, file: !1, line: 89, type: !7)
!88 = !DILocalVariable(name: "line", scope: !81, file: !1, line: 100, type: !7)
!89 = !DILocation(line: 79, column: 5, scope: !81)
!90 = !DILocation(line: 79, scope: !81)
!91 = !DILocation(line: 80, column: 5, scope: !81)
!92 = !DILocation(line: 80, scope: !81)
!93 = !DILocation(line: 81, column: 5, scope: !81)
!94 = !DILocation(line: 81, scope: !81)
!95 = !DILocation(line: 82, column: 5, scope: !81)
!96 = !DILocation(line: 82, scope: !81)
!97 = !DILocation(line: 83, column: 5, scope: !81)
!98 = !DILocation(line: 95, column: 11, scope: !81)
!99 = !DILocation(line: 93, column: 24, scope: !81)
!100 = !DILocation(line: 89, column: 21, scope: !81)
!101 = !DILocation(line: 89, scope: !81)
!102 = !DILocation(line: 100, column: 13, scope: !81)
!103 = !DILocation(line: 104, column: 5, scope: !81)
!104 = !DILocation(line: 100, scope: !81)
