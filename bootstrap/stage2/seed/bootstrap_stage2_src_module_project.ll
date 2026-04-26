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

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @make_output_path(ptr %0, ptr %1) !dbg !2 {
entry:
  %emit_dir = alloca ptr, align 8
  store ptr %0, ptr %emit_dir, align 8
  %input_path = alloca ptr, align 8
  store ptr %1, ptr %input_path, align 8
  %input_path1 = load ptr, ptr %input_path, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %input_path1 to i64, !dbg !16
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !16
  %call = call i64 @strlen(ptr %a.ptr), !dbg !16
  %path_len = alloca i64, align 8, !dbg !16
  store i64 %call, ptr %path_len, align 8, !dbg !16
    #dbg_declare(ptr %path_len, !6, !DIExpression(), !17)
  %safe = alloca ptr, align 8, !dbg !18
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %safe, align 8, !dbg !18
    #dbg_declare(ptr %safe, !8, !DIExpression(), !19)
  %i = alloca i64, align 8, !dbg !20
  store i64 0, ptr %i, align 8, !dbg !20
    #dbg_declare(ptr %i, !9, !DIExpression(), !21)
  br label %while.cond, !dbg !22

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !22
  %lt = icmp slt i64 %i2, %call, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond, label %while.body, label %while.end, !dbg !22

while.body:                                       ; preds = %while.cond
  %input_path3 = load ptr, ptr %input_path, align 8, !dbg !23
  %v.i644 = ptrtoint ptr %input_path3 to i64, !dbg !23
  %i5 = load i64, ptr %i, align 8, !dbg !23
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !23
  %call7 = call i64 @byte_at(ptr %a.ptr6, i64 %i5), !dbg !23
  %c = alloca i64, align 8, !dbg !23
  store i64 %call7, ptr %c, align 8, !dbg !23
    #dbg_declare(ptr %c, !10, !DIExpression(), !24)
  %eq = icmp eq i64 %call7, 47, !dbg !23
  %eq.i64 = zext i1 %eq to i64, !dbg !23
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !23
  br i1 %cond8, label %then, label %else, !dbg !23

while.end:                                        ; preds = %while.cond
  %safe21 = load ptr, ptr %safe, align 8, !dbg !25
  %v.i6422 = ptrtoint ptr %safe21 to i64, !dbg !25
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !25
  %call24 = call i64 @strlen(ptr %a.ptr23), !dbg !25
  %safe_len = alloca i64, align 8, !dbg !25
  store i64 %call24, ptr %safe_len, align 8, !dbg !25
    #dbg_declare(ptr %safe_len, !11, !DIExpression(), !26)
  %ge = icmp sge i64 %call24, 3, !dbg !25
  %ge.i64 = zext i1 %ge to i64, !dbg !25
  %cond25 = trunc i64 %ge.i64 to i1, !dbg !25
  br i1 %cond25, label %then26, label %else27, !dbg !25

then:                                             ; preds = %while.body
  %safe9 = load ptr, ptr %safe, align 8, !dbg !27
  %v.i6410 = ptrtoint ptr %safe9 to i64, !dbg !27
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !27
  %call12 = call ptr @__vela_string_concat(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !27
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !27
  store i64 %r.nat, ptr %safe, align 8, !dbg !27
  br label %merge, !dbg !27

else:                                             ; preds = %while.body
  %safe13 = load ptr, ptr %safe, align 8, !dbg !28
  %v.i6414 = ptrtoint ptr %safe13 to i64, !dbg !28
  %call15 = call i64 @char_to_string(i64 %call7), !dbg !28
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !28
  %a.ptr17 = inttoptr i64 %call15 to ptr, !dbg !28
  %call18 = call ptr @__vela_string_concat(ptr %a.ptr16, ptr %a.ptr17), !dbg !28
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !28
  store i64 %r.nat19, ptr %safe, align 8, !dbg !28
  br label %merge, !dbg !28

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ %r.nat19, %else ], !dbg !28
  %i20 = load i64, ptr %i, align 8, !dbg !29
  %add = add i64 %i20, 1, !dbg !29
  store i64 %add, ptr %i, align 8, !dbg !29
  br label %while.cond, !dbg !29

then26:                                           ; preds = %while.end
  %safe29 = load ptr, ptr %safe, align 8, !dbg !30
  %v.i6430 = ptrtoint ptr %safe29 to i64, !dbg !30
  %sub = sub i64 %call24, 3, !dbg !30
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !30
  %call32 = call i64 @byte_at(ptr %a.ptr31, i64 %sub), !dbg !30
  %e1 = alloca i64, align 8, !dbg !30
  store i64 %call32, ptr %e1, align 8, !dbg !30
    #dbg_declare(ptr %e1, !12, !DIExpression(), !31)
  %safe33 = load ptr, ptr %safe, align 8, !dbg !32
  %v.i6434 = ptrtoint ptr %safe33 to i64, !dbg !32
  %sub35 = sub i64 %call24, 2, !dbg !32
  %a.ptr36 = inttoptr i64 %v.i6434 to ptr, !dbg !32
  %call37 = call i64 @byte_at(ptr %a.ptr36, i64 %sub35), !dbg !32
  %e2 = alloca i64, align 8, !dbg !32
  store i64 %call37, ptr %e2, align 8, !dbg !32
    #dbg_declare(ptr %e2, !13, !DIExpression(), !33)
  %safe38 = load ptr, ptr %safe, align 8, !dbg !34
  %v.i6439 = ptrtoint ptr %safe38 to i64, !dbg !34
  %sub40 = sub i64 %call24, 1, !dbg !34
  %a.ptr41 = inttoptr i64 %v.i6439 to ptr, !dbg !34
  %call42 = call i64 @byte_at(ptr %a.ptr41, i64 %sub40), !dbg !34
  %e3 = alloca i64, align 8, !dbg !34
  store i64 %call42, ptr %e3, align 8, !dbg !34
    #dbg_declare(ptr %e3, !14, !DIExpression(), !35)
  %eq43 = icmp eq i64 %call32, 46, !dbg !34
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !34
  %and.l = trunc i64 %eq.i6444 to i1, !dbg !34
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !34

else27:                                           ; preds = %while.end
  br label %merge28, !dbg !36

merge28:                                          ; preds = %else27, %merge57
  %ifval66 = phi i64 [ %ifval65, %merge57 ], [ 0, %else27 ], !dbg !36
  %result = alloca ptr, align 8, !dbg !37
  %emit_dir67 = load ptr, ptr %emit_dir, align 8, !dbg !37
  %v.i6468 = ptrtoint ptr %emit_dir67 to i64, !dbg !37
  %a.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !37
  %call70 = call ptr @__vela_string_concat(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !37
  %r.nat71 = ptrtoint ptr %call70 to i64, !dbg !37
  store i64 %r.nat71, ptr %result, align 8, !dbg !37
    #dbg_declare(ptr %result, !15, !DIExpression(), !38)
  %result72 = load ptr, ptr %result, align 8, !dbg !39
  %v.i6473 = ptrtoint ptr %result72 to i64, !dbg !39
  %safe74 = load ptr, ptr %safe, align 8, !dbg !39
  %v.i6475 = ptrtoint ptr %safe74 to i64, !dbg !39
  %a.ptr76 = inttoptr i64 %v.i6473 to ptr, !dbg !39
  %a.ptr77 = inttoptr i64 %v.i6475 to ptr, !dbg !39
  %call78 = call ptr @__vela_string_concat(ptr %a.ptr76, ptr %a.ptr77), !dbg !39
  %r.nat79 = ptrtoint ptr %call78 to i64, !dbg !39
  store i64 %r.nat79, ptr %result, align 8, !dbg !39
  %result80 = load ptr, ptr %result, align 8, !dbg !40
  %v.i6481 = ptrtoint ptr %result80 to i64, !dbg !40
  %ret.ptr = inttoptr i64 %v.i6481 to ptr, !dbg !40
  ret ptr %ret.ptr, !dbg !40

and.rhs:                                          ; preds = %then26
  %eq45 = icmp eq i64 %call37, 118, !dbg !34
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !34
  %and.r = trunc i64 %eq.i6446 to i1, !dbg !34
  br label %and.merge, !dbg !34

and.merge:                                        ; preds = %and.rhs, %then26
  %and = phi i64 [ 0, %then26 ], [ %eq.i6446, %and.rhs ], !dbg !34
  %and.l47 = trunc i64 %and to i1, !dbg !34
  br i1 %and.l47, label %and.rhs48, label %and.merge49, !dbg !34

and.rhs48:                                        ; preds = %and.merge
  %eq50 = icmp eq i64 %call42, 108, !dbg !34
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !34
  %and.r52 = trunc i64 %eq.i6451 to i1, !dbg !34
  br label %and.merge49, !dbg !34

and.merge49:                                      ; preds = %and.rhs48, %and.merge
  %and53 = phi i64 [ 0, %and.merge ], [ %eq.i6451, %and.rhs48 ], !dbg !34
  %cond54 = trunc i64 %and53 to i1, !dbg !34
  br i1 %cond54, label %then55, label %else56, !dbg !34

then55:                                           ; preds = %and.merge49
  %safe58 = load ptr, ptr %safe, align 8, !dbg !36
  %v.i6459 = ptrtoint ptr %safe58 to i64, !dbg !36
  %sub60 = sub i64 %call24, 3, !dbg !36
  %call61 = call i64 @substr(i64 %v.i6459, i64 0, i64 %sub60), !dbg !36
  %a.ptr62 = inttoptr i64 %call61 to ptr, !dbg !36
  %call63 = call ptr @__vela_string_concat(ptr %a.ptr62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !36
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !36
  store i64 %r.nat64, ptr %safe, align 8, !dbg !36
  br label %merge57, !dbg !36

else56:                                           ; preds = %and.merge49
  br label %merge57, !dbg !36

merge57:                                          ; preds = %else56, %then55
  %ifval65 = phi i64 [ %r.nat64, %then55 ], [ 0, %else56 ], !dbg !36
  br label %merge28, !dbg !36
}

declare i64 @char_to_string(i64)

declare i64 @substr(i64, i64, i64)

define ptr @make_meta_path(ptr %0, ptr %1) !dbg !41 {
entry:
  %meta_dir = alloca ptr, align 8, !dbg !40
  store ptr %0, ptr %meta_dir, align 8, !dbg !40
  %input_path = alloca ptr, align 8, !dbg !40
  store ptr %1, ptr %input_path, align 8, !dbg !40
  %input_path1 = load ptr, ptr %input_path, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %input_path1 to i64, !dbg !52
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %call = call i64 @strlen(ptr %a.ptr), !dbg !52
  %path_len = alloca i64, align 8, !dbg !52
  store i64 %call, ptr %path_len, align 8, !dbg !52
    #dbg_declare(ptr %path_len, !43, !DIExpression(), !53)
  %safe = alloca ptr, align 8, !dbg !54
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %safe, align 8, !dbg !54
    #dbg_declare(ptr %safe, !44, !DIExpression(), !55)
  %i = alloca i64, align 8, !dbg !56
  store i64 0, ptr %i, align 8, !dbg !56
    #dbg_declare(ptr %i, !45, !DIExpression(), !57)
  br label %while.cond, !dbg !58

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !58
  %lt = icmp slt i64 %i2, %call, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond, label %while.body, label %while.end, !dbg !58

while.body:                                       ; preds = %while.cond
  %input_path3 = load ptr, ptr %input_path, align 8, !dbg !59
  %v.i644 = ptrtoint ptr %input_path3 to i64, !dbg !59
  %i5 = load i64, ptr %i, align 8, !dbg !59
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !59
  %call7 = call i64 @byte_at(ptr %a.ptr6, i64 %i5), !dbg !59
  %c = alloca i64, align 8, !dbg !59
  store i64 %call7, ptr %c, align 8, !dbg !59
    #dbg_declare(ptr %c, !46, !DIExpression(), !60)
  %eq = icmp eq i64 %call7, 47, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond8, label %then, label %else, !dbg !59

while.end:                                        ; preds = %while.cond
  %safe21 = load ptr, ptr %safe, align 8, !dbg !61
  %v.i6422 = ptrtoint ptr %safe21 to i64, !dbg !61
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !61
  %call24 = call i64 @strlen(ptr %a.ptr23), !dbg !61
  %safe_len = alloca i64, align 8, !dbg !61
  store i64 %call24, ptr %safe_len, align 8, !dbg !61
    #dbg_declare(ptr %safe_len, !47, !DIExpression(), !62)
  %ge = icmp sge i64 %call24, 3, !dbg !61
  %ge.i64 = zext i1 %ge to i64, !dbg !61
  %cond25 = trunc i64 %ge.i64 to i1, !dbg !61
  br i1 %cond25, label %then26, label %else27, !dbg !61

then:                                             ; preds = %while.body
  %safe9 = load ptr, ptr %safe, align 8, !dbg !63
  %v.i6410 = ptrtoint ptr %safe9 to i64, !dbg !63
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !63
  %call12 = call ptr @__vela_string_concat(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !63
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !63
  store i64 %r.nat, ptr %safe, align 8, !dbg !63
  br label %merge, !dbg !63

else:                                             ; preds = %while.body
  %safe13 = load ptr, ptr %safe, align 8, !dbg !64
  %v.i6414 = ptrtoint ptr %safe13 to i64, !dbg !64
  %call15 = call i64 @char_to_string(i64 %call7), !dbg !64
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !64
  %a.ptr17 = inttoptr i64 %call15 to ptr, !dbg !64
  %call18 = call ptr @__vela_string_concat(ptr %a.ptr16, ptr %a.ptr17), !dbg !64
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !64
  store i64 %r.nat19, ptr %safe, align 8, !dbg !64
  br label %merge, !dbg !64

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ %r.nat19, %else ], !dbg !64
  %i20 = load i64, ptr %i, align 8, !dbg !65
  %add = add i64 %i20, 1, !dbg !65
  store i64 %add, ptr %i, align 8, !dbg !65
  br label %while.cond, !dbg !65

then26:                                           ; preds = %while.end
  %safe29 = load ptr, ptr %safe, align 8, !dbg !66
  %v.i6430 = ptrtoint ptr %safe29 to i64, !dbg !66
  %sub = sub i64 %call24, 3, !dbg !66
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !66
  %call32 = call i64 @byte_at(ptr %a.ptr31, i64 %sub), !dbg !66
  %e1 = alloca i64, align 8, !dbg !66
  store i64 %call32, ptr %e1, align 8, !dbg !66
    #dbg_declare(ptr %e1, !48, !DIExpression(), !67)
  %safe33 = load ptr, ptr %safe, align 8, !dbg !68
  %v.i6434 = ptrtoint ptr %safe33 to i64, !dbg !68
  %sub35 = sub i64 %call24, 2, !dbg !68
  %a.ptr36 = inttoptr i64 %v.i6434 to ptr, !dbg !68
  %call37 = call i64 @byte_at(ptr %a.ptr36, i64 %sub35), !dbg !68
  %e2 = alloca i64, align 8, !dbg !68
  store i64 %call37, ptr %e2, align 8, !dbg !68
    #dbg_declare(ptr %e2, !49, !DIExpression(), !69)
  %safe38 = load ptr, ptr %safe, align 8, !dbg !70
  %v.i6439 = ptrtoint ptr %safe38 to i64, !dbg !70
  %sub40 = sub i64 %call24, 1, !dbg !70
  %a.ptr41 = inttoptr i64 %v.i6439 to ptr, !dbg !70
  %call42 = call i64 @byte_at(ptr %a.ptr41, i64 %sub40), !dbg !70
  %e3 = alloca i64, align 8, !dbg !70
  store i64 %call42, ptr %e3, align 8, !dbg !70
    #dbg_declare(ptr %e3, !50, !DIExpression(), !71)
  %eq43 = icmp eq i64 %call32, 46, !dbg !70
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !70
  %and.l = trunc i64 %eq.i6444 to i1, !dbg !70
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !70

else27:                                           ; preds = %while.end
  br label %merge28, !dbg !72

merge28:                                          ; preds = %else27, %merge57
  %ifval66 = phi i64 [ %ifval65, %merge57 ], [ 0, %else27 ], !dbg !72
  %result = alloca ptr, align 8, !dbg !73
  %meta_dir67 = load ptr, ptr %meta_dir, align 8, !dbg !73
  %v.i6468 = ptrtoint ptr %meta_dir67 to i64, !dbg !73
  %a.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !73
  %call70 = call ptr @__vela_string_concat(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !73
  %r.nat71 = ptrtoint ptr %call70 to i64, !dbg !73
  store i64 %r.nat71, ptr %result, align 8, !dbg !73
    #dbg_declare(ptr %result, !51, !DIExpression(), !74)
  %result72 = load ptr, ptr %result, align 8, !dbg !75
  %v.i6473 = ptrtoint ptr %result72 to i64, !dbg !75
  %safe74 = load ptr, ptr %safe, align 8, !dbg !75
  %v.i6475 = ptrtoint ptr %safe74 to i64, !dbg !75
  %a.ptr76 = inttoptr i64 %v.i6473 to ptr, !dbg !75
  %a.ptr77 = inttoptr i64 %v.i6475 to ptr, !dbg !75
  %call78 = call ptr @__vela_string_concat(ptr %a.ptr76, ptr %a.ptr77), !dbg !75
  %r.nat79 = ptrtoint ptr %call78 to i64, !dbg !75
  store i64 %r.nat79, ptr %result, align 8, !dbg !75
  %result80 = load ptr, ptr %result, align 8, !dbg !76
  %v.i6481 = ptrtoint ptr %result80 to i64, !dbg !76
  %ret.ptr = inttoptr i64 %v.i6481 to ptr, !dbg !76
  ret ptr %ret.ptr, !dbg !76

and.rhs:                                          ; preds = %then26
  %eq45 = icmp eq i64 %call37, 118, !dbg !70
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !70
  %and.r = trunc i64 %eq.i6446 to i1, !dbg !70
  br label %and.merge, !dbg !70

and.merge:                                        ; preds = %and.rhs, %then26
  %and = phi i64 [ 0, %then26 ], [ %eq.i6446, %and.rhs ], !dbg !70
  %and.l47 = trunc i64 %and to i1, !dbg !70
  br i1 %and.l47, label %and.rhs48, label %and.merge49, !dbg !70

and.rhs48:                                        ; preds = %and.merge
  %eq50 = icmp eq i64 %call42, 108, !dbg !70
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !70
  %and.r52 = trunc i64 %eq.i6451 to i1, !dbg !70
  br label %and.merge49, !dbg !70

and.merge49:                                      ; preds = %and.rhs48, %and.merge
  %and53 = phi i64 [ 0, %and.merge ], [ %eq.i6451, %and.rhs48 ], !dbg !70
  %cond54 = trunc i64 %and53 to i1, !dbg !70
  br i1 %cond54, label %then55, label %else56, !dbg !70

then55:                                           ; preds = %and.merge49
  %safe58 = load ptr, ptr %safe, align 8, !dbg !72
  %v.i6459 = ptrtoint ptr %safe58 to i64, !dbg !72
  %sub60 = sub i64 %call24, 3, !dbg !72
  %call61 = call i64 @substr(i64 %v.i6459, i64 0, i64 %sub60), !dbg !72
  %a.ptr62 = inttoptr i64 %call61 to ptr, !dbg !72
  %call63 = call ptr @__vela_string_concat(ptr %a.ptr62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !72
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !72
  store i64 %r.nat64, ptr %safe, align 8, !dbg !72
  br label %merge57, !dbg !72

else56:                                           ; preds = %and.merge49
  br label %merge57, !dbg !72

merge57:                                          ; preds = %else56, %then55
  %ifval65 = phi i64 [ %r.nat64, %then55 ], [ 0, %else56 ], !dbg !72
  br label %merge28, !dbg !72
}

define ptr @parse_file_list(ptr %0) !dbg !77 {
entry:
  %content = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %content, align 8, !dbg !76
  %paths = alloca i64, align 8, !dbg !85
  %call = call i64 @List.new(), !dbg !85
  store i64 %call, ptr %paths, align 8, !dbg !85
    #dbg_declare(ptr %paths, !79, !DIExpression(), !86)
  %content1 = load ptr, ptr %content, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !87
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %call2 = call i64 @strlen(ptr %a.ptr), !dbg !87
  %total = alloca i64, align 8, !dbg !87
  store i64 %call2, ptr %total, align 8, !dbg !87
    #dbg_declare(ptr %total, !80, !DIExpression(), !88)
  %line_start = alloca i64, align 8, !dbg !89
  store i64 0, ptr %line_start, align 8, !dbg !89
    #dbg_declare(ptr %line_start, !81, !DIExpression(), !90)
  %i = alloca i64, align 8, !dbg !91
  store i64 0, ptr %i, align 8, !dbg !91
    #dbg_declare(ptr %i, !82, !DIExpression(), !92)
  br label %while.cond, !dbg !93

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !93
  %lt = icmp slt i64 %i3, %call2, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond, label %while.body, label %while.end, !dbg !93

while.body:                                       ; preds = %while.cond
  %content4 = load ptr, ptr %content, align 8, !dbg !93
  %v.i645 = ptrtoint ptr %content4 to i64, !dbg !93
  %i6 = load i64, ptr %i, align 8, !dbg !93
  %a.ptr7 = inttoptr i64 %v.i645 to ptr, !dbg !93
  %call8 = call i64 @byte_at(ptr %a.ptr7, i64 %i6), !dbg !93
  %eq = icmp eq i64 %call8, 10, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond9, label %then, label %else, !dbg !93

while.end:                                        ; preds = %while.cond
  %line_start37 = load i64, ptr %line_start, align 8, !dbg !94
  %lt38 = icmp slt i64 %line_start37, %call2, !dbg !94
  %lt.i6439 = zext i1 %lt38 to i64, !dbg !94
  %cond40 = trunc i64 %lt.i6439 to i1, !dbg !94
  br i1 %cond40, label %then41, label %else42, !dbg !94

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !93
  %line_start11 = load i64, ptr %line_start, align 8, !dbg !93
  %gt = icmp sgt i64 %i10, %line_start11, !dbg !93
  %gt.i64 = zext i1 %gt to i64, !dbg !93
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !93
  br i1 %cond12, label %then13, label %else14, !dbg !93

else:                                             ; preds = %while.body
  br label %merge, !dbg !95

merge:                                            ; preds = %else, %merge15
  %ifval34 = phi i64 [ %add, %merge15 ], [ 0, %else ], !dbg !95
  %i35 = load i64, ptr %i, align 8, !dbg !94
  %add36 = add i64 %i35, 1, !dbg !94
  store i64 %add36, ptr %i, align 8, !dbg !94
  br label %while.cond, !dbg !94

then13:                                           ; preds = %then
  %content16 = load ptr, ptr %content, align 8, !dbg !93
  %v.i6417 = ptrtoint ptr %content16 to i64, !dbg !93
  %line_start18 = load i64, ptr %line_start, align 8, !dbg !93
  %a.ptr19 = inttoptr i64 %v.i6417 to ptr, !dbg !93
  %call20 = call i64 @byte_at(ptr %a.ptr19, i64 %line_start18), !dbg !93
  %ne = icmp ne i64 %call20, 35, !dbg !93
  %ne.i64 = zext i1 %ne to i64, !dbg !93
  %cond21 = trunc i64 %ne.i64 to i1, !dbg !93
  br i1 %cond21, label %then22, label %else23, !dbg !93

else14:                                           ; preds = %then
  br label %merge15, !dbg !96

merge15:                                          ; preds = %else14, %merge24
  %ifval32 = phi i64 [ %ifval, %merge24 ], [ 0, %else14 ], !dbg !96
  %i33 = load i64, ptr %i, align 8, !dbg !95
  %add = add i64 %i33, 1, !dbg !95
  store i64 %add, ptr %line_start, align 8, !dbg !95
  br label %merge, !dbg !95

then22:                                           ; preds = %then13
  %content25 = load ptr, ptr %content, align 8, !dbg !96
  %v.i6426 = ptrtoint ptr %content25 to i64, !dbg !96
  %line_start27 = load i64, ptr %line_start, align 8, !dbg !96
  %i28 = load i64, ptr %i, align 8, !dbg !96
  %call29 = call i64 @substr(i64 %v.i6426, i64 %line_start27, i64 %i28), !dbg !96
  %line = alloca i64, align 8, !dbg !96
  store i64 %call29, ptr %line, align 8, !dbg !96
    #dbg_declare(ptr %line, !83, !DIExpression(), !97)
  %paths30 = load i64, ptr %paths, align 8, !dbg !96
  %call31 = call i64 @List.push(i64 %paths30, i64 %call29), !dbg !96
  br label %merge24, !dbg !96

else23:                                           ; preds = %then13
  br label %merge24, !dbg !96

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ %call31, %then22 ], [ 0, %else23 ], !dbg !96
  br label %merge15, !dbg !96

then41:                                           ; preds = %while.end
  %content44 = load ptr, ptr %content, align 8, !dbg !94
  %v.i6445 = ptrtoint ptr %content44 to i64, !dbg !94
  %line_start46 = load i64, ptr %line_start, align 8, !dbg !94
  %a.ptr47 = inttoptr i64 %v.i6445 to ptr, !dbg !94
  %call48 = call i64 @byte_at(ptr %a.ptr47, i64 %line_start46), !dbg !94
  %ne49 = icmp ne i64 %call48, 35, !dbg !94
  %ne.i6450 = zext i1 %ne49 to i64, !dbg !94
  %cond51 = trunc i64 %ne.i6450 to i1, !dbg !94
  br i1 %cond51, label %then52, label %else53, !dbg !94

else42:                                           ; preds = %while.end
  br label %merge43, !dbg !98

merge43:                                          ; preds = %else42, %merge54
  %ifval63 = phi i64 [ %ifval62, %merge54 ], [ 0, %else42 ], !dbg !98
  %paths64 = load i64, ptr %paths, align 8, !dbg !99
  %ret.ptr = inttoptr i64 %paths64 to ptr, !dbg !99
  ret ptr %ret.ptr, !dbg !99

then52:                                           ; preds = %then41
  %content55 = load ptr, ptr %content, align 8, !dbg !98
  %v.i6456 = ptrtoint ptr %content55 to i64, !dbg !98
  %line_start57 = load i64, ptr %line_start, align 8, !dbg !98
  %call58 = call i64 @substr(i64 %v.i6456, i64 %line_start57, i64 %call2), !dbg !98
  %line59 = alloca i64, align 8, !dbg !98
  store i64 %call58, ptr %line59, align 8, !dbg !98
    #dbg_declare(ptr %line59, !84, !DIExpression(), !100)
  %paths60 = load i64, ptr %paths, align 8, !dbg !98
  %call61 = call i64 @List.push(i64 %paths60, i64 %call58), !dbg !98
  br label %merge54, !dbg !98

else53:                                           ; preds = %then41
  br label %merge54, !dbg !98

merge54:                                          ; preds = %else53, %then52
  %ifval62 = phi i64 [ %call61, %then52 ], [ 0, %else53 ], !dbg !98
  br label %merge43, !dbg !98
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
!17 = !DILocation(line: 18, scope: !2)
!18 = !DILocation(line: 19, column: 5, scope: !2)
!19 = !DILocation(line: 19, scope: !2)
!20 = !DILocation(line: 20, column: 5, scope: !2)
!21 = !DILocation(line: 20, scope: !2)
!22 = !DILocation(line: 21, column: 5, scope: !2)
!23 = !DILocation(line: 22, column: 9, scope: !2)
!24 = !DILocation(line: 22, scope: !2)
!25 = !DILocation(line: 31, column: 5, scope: !2)
!26 = !DILocation(line: 31, scope: !2)
!27 = !DILocation(line: 24, column: 18, scope: !2)
!28 = !DILocation(line: 26, column: 18, scope: !2)
!29 = !DILocation(line: 28, column: 11, scope: !2)
!30 = !DILocation(line: 33, column: 9, scope: !2)
!31 = !DILocation(line: 33, scope: !2)
!32 = !DILocation(line: 34, column: 9, scope: !2)
!33 = !DILocation(line: 34, scope: !2)
!34 = !DILocation(line: 35, column: 9, scope: !2)
!35 = !DILocation(line: 35, scope: !2)
!36 = !DILocation(line: 38, column: 18, scope: !2)
!37 = !DILocation(line: 41, column: 5, scope: !2)
!38 = !DILocation(line: 41, scope: !2)
!39 = !DILocation(line: 42, column: 12, scope: !2)
!40 = !DILocation(line: 43, column: 5, scope: !2)
!41 = distinct !DISubprogram(name: "make_meta_path", linkageName: "make_meta_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43, !44, !45, !46, !47, !48, !49, !50, !51}
!43 = !DILocalVariable(name: "path_len", scope: !41, file: !1, line: 51, type: !7)
!44 = !DILocalVariable(name: "safe", scope: !41, file: !1, line: 52, type: !7)
!45 = !DILocalVariable(name: "i", scope: !41, file: !1, line: 53, type: !7)
!46 = !DILocalVariable(name: "c", scope: !41, file: !1, line: 55, type: !7)
!47 = !DILocalVariable(name: "safe_len", scope: !41, file: !1, line: 63, type: !7)
!48 = !DILocalVariable(name: "e1", scope: !41, file: !1, line: 65, type: !7)
!49 = !DILocalVariable(name: "e2", scope: !41, file: !1, line: 66, type: !7)
!50 = !DILocalVariable(name: "e3", scope: !41, file: !1, line: 67, type: !7)
!51 = !DILocalVariable(name: "result", scope: !41, file: !1, line: 72, type: !7)
!52 = !DILocation(line: 51, column: 5, scope: !41)
!53 = !DILocation(line: 51, scope: !41)
!54 = !DILocation(line: 52, column: 5, scope: !41)
!55 = !DILocation(line: 52, scope: !41)
!56 = !DILocation(line: 53, column: 5, scope: !41)
!57 = !DILocation(line: 53, scope: !41)
!58 = !DILocation(line: 54, column: 5, scope: !41)
!59 = !DILocation(line: 55, column: 9, scope: !41)
!60 = !DILocation(line: 55, scope: !41)
!61 = !DILocation(line: 63, column: 5, scope: !41)
!62 = !DILocation(line: 63, scope: !41)
!63 = !DILocation(line: 57, column: 18, scope: !41)
!64 = !DILocation(line: 59, column: 18, scope: !41)
!65 = !DILocation(line: 61, column: 11, scope: !41)
!66 = !DILocation(line: 65, column: 9, scope: !41)
!67 = !DILocation(line: 65, scope: !41)
!68 = !DILocation(line: 66, column: 9, scope: !41)
!69 = !DILocation(line: 66, scope: !41)
!70 = !DILocation(line: 67, column: 9, scope: !41)
!71 = !DILocation(line: 67, scope: !41)
!72 = !DILocation(line: 69, column: 18, scope: !41)
!73 = !DILocation(line: 72, column: 5, scope: !41)
!74 = !DILocation(line: 72, scope: !41)
!75 = !DILocation(line: 73, column: 12, scope: !41)
!76 = !DILocation(line: 74, column: 5, scope: !41)
!77 = distinct !DISubprogram(name: "parse_file_list", linkageName: "parse_file_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81, !82, !83, !84}
!79 = !DILocalVariable(name: "paths", scope: !77, file: !1, line: 79, type: !7)
!80 = !DILocalVariable(name: "total", scope: !77, file: !1, line: 80, type: !7)
!81 = !DILocalVariable(name: "line_start", scope: !77, file: !1, line: 81, type: !7)
!82 = !DILocalVariable(name: "i", scope: !77, file: !1, line: 82, type: !7)
!83 = !DILocalVariable(name: "line", scope: !77, file: !1, line: 89, type: !7)
!84 = !DILocalVariable(name: "line", scope: !77, file: !1, line: 100, type: !7)
!85 = !DILocation(line: 79, column: 5, scope: !77)
!86 = !DILocation(line: 79, scope: !77)
!87 = !DILocation(line: 80, column: 5, scope: !77)
!88 = !DILocation(line: 80, scope: !77)
!89 = !DILocation(line: 81, column: 5, scope: !77)
!90 = !DILocation(line: 81, scope: !77)
!91 = !DILocation(line: 82, column: 5, scope: !77)
!92 = !DILocation(line: 82, scope: !77)
!93 = !DILocation(line: 83, column: 5, scope: !77)
!94 = !DILocation(line: 95, column: 11, scope: !77)
!95 = !DILocation(line: 93, column: 24, scope: !77)
!96 = !DILocation(line: 89, column: 21, scope: !77)
!97 = !DILocation(line: 89, scope: !77)
!98 = !DILocation(line: 100, column: 13, scope: !77)
!99 = !DILocation(line: 104, column: 5, scope: !77)
!100 = !DILocation(line: 100, scope: !77)
