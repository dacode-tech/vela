; ModuleID = 'bootstrap/stage2/src/manifest_meta.vl'
source_filename = "bootstrap/stage2/src/manifest_meta.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela: warning: could not open --dep-meta \00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"vela: loaded vlmeta: fn=\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" struct=\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" enum=\00" }>
@.vstr.8 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" skipped=\00" }>
@.vstr.9 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c" (P-LIVE-050 Phase 5b)\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fn\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__libc_open(i64, i64, i64)

declare i64 @__libc_read(i64, i64, i64)

declare i64 @__libc_close(i64)

declare i64 @__libc_lseek(i64, i64, i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @eprint(i64)

declare i64 @eprintln(i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @strlen(i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @abi_is_typed()

define i64 @read_dep_meta_file(i64 %0, i64 %1) !dbg !2 {
entry:
  %path_cstr = alloca i64, align 8
  store i64 %0, ptr %path_cstr, align 8
  %path = alloca i64, align 8
  store i64 %1, ptr %path, align 8
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !11, !tbaa !12
  %call = call i64 @__libc_open(i64 %path_cstr1, i64 0, i64 0), !dbg !11
  %fd = alloca i64, align 8, !dbg !11
  store i64 %call, ptr %fd, align 8, !dbg !11
    #dbg_declare(ptr %fd, !6, !DIExpression(), !16)
  %lt = icmp slt i64 %call, 0, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  %call2 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !11
  %path3 = load i64, ptr %path, align 8, !dbg !11, !tbaa !12
  %call4 = call i64 @eprintln(i64 %path3), !dbg !11
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %call5 = call i64 @__libc_lseek(i64 %call, i64 0, i64 2), !dbg !18
  %size = alloca i64, align 8, !dbg !18
  store i64 %call5, ptr %size, align 8, !dbg !18
    #dbg_declare(ptr %size, !8, !DIExpression(), !19)
  %call6 = call i64 @__libc_lseek(i64 %call, i64 0, i64 0), !dbg !18
  %le = icmp sle i64 %call5, 0, !dbg !18
  %le.i64 = zext i1 %le to i64, !dbg !18
  %cond7 = trunc i64 %le.i64 to i1, !dbg !18
  br i1 %cond7, label %then8, label %else9, !dbg !18

then8:                                            ; preds = %merge
  %call11 = call i64 @__libc_close(i64 %call), !dbg !18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !20

else9:                                            ; preds = %merge
  br label %merge10, !dbg !20

merge10:                                          ; preds = %else9
  %add = add i64 %call5, 1, !dbg !21
  %call12 = call i64 @__vela_page_alloc(i64 %add), !dbg !21
  %buf = alloca i64, align 8, !dbg !21
  store i64 %call12, ptr %buf, align 8, !dbg !21
    #dbg_declare(ptr %buf, !9, !DIExpression(), !22)
  %eq = icmp eq i64 %call12, 0, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond13, label %then14, label %else15, !dbg !21

then14:                                           ; preds = %merge10
  %call17 = call i64 @__libc_close(i64 %call), !dbg !21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !23

else15:                                           ; preds = %merge10
  br label %merge16, !dbg !23

merge16:                                          ; preds = %else15
  %call18 = call i64 @__libc_read(i64 %call, i64 %call12, i64 %call5), !dbg !24
  %n = alloca i64, align 8, !dbg !24
  store i64 %call18, ptr %n, align 8, !dbg !24
    #dbg_declare(ptr %n, !10, !DIExpression(), !25)
  %call19 = call i64 @__libc_close(i64 %call), !dbg !24
  %lt20 = icmp slt i64 %call18, 0, !dbg !26
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !26
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !26
  br i1 %cond22, label %then23, label %else24, !dbg !26

then23:                                           ; preds = %merge16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !27

else24:                                           ; preds = %merge16
  br label %merge25, !dbg !27

merge25:                                          ; preds = %else24
  %add26 = add i64 %call12, %call18, !dbg !27
  %mul = mul i64 0, %add26, !dbg !27
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call12, i64 %call18), !dbg !28
  ret i64 %strlit, !dbg !28
}

declare i64 @__vela_string_from_ptr_len(i64, i64)

define i64 @load_vlmeta(i64 %0, i64 %1) !dbg !29 {
entry:
  %ctx = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %ctx, align 8, !dbg !28
  %content = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %content, align 8, !dbg !28
  %content1 = load i64, ptr %content, align 8, !dbg !42, !tbaa !12
  %call = call i64 @strlen(i64 %content1), !dbg !42
  %clen = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %clen, align 8, !dbg !42
    #dbg_declare(ptr %clen, !31, !DIExpression(), !43)
  %eq = icmp eq i64 %call, 0, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i64 0, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %loaded_fn = alloca i64, align 8, !dbg !45
  store i64 0, ptr %loaded_fn, align 8, !dbg !45, !tbaa !12
    #dbg_declare(ptr %loaded_fn, !32, !DIExpression(), !46)
  %loaded_struct = alloca i64, align 8, !dbg !47
  store i64 0, ptr %loaded_struct, align 8, !dbg !47, !tbaa !12
    #dbg_declare(ptr %loaded_struct, !33, !DIExpression(), !48)
  %loaded_enum = alloca i64, align 8, !dbg !49
  store i64 0, ptr %loaded_enum, align 8, !dbg !49, !tbaa !12
    #dbg_declare(ptr %loaded_enum, !34, !DIExpression(), !50)
  %skipped = alloca i64, align 8, !dbg !51
  store i64 0, ptr %skipped, align 8, !dbg !51, !tbaa !12
    #dbg_declare(ptr %skipped, !35, !DIExpression(), !52)
  %line_start = alloca i64, align 8, !dbg !53
  store i64 0, ptr %line_start, align 8, !dbg !53, !tbaa !12
    #dbg_declare(ptr %line_start, !36, !DIExpression(), !54)
  %pos = alloca i64, align 8, !dbg !55
  store i64 0, ptr %pos, align 8, !dbg !55, !tbaa !12
    #dbg_declare(ptr %pos, !37, !DIExpression(), !56)
  br label %while.cond, !dbg !57

while.cond:                                       ; preds = %merge26, %merge
  %pos2 = load i64, ptr %pos, align 8, !dbg !57, !tbaa !12
  %le = icmp sle i64 %pos2, %call, !dbg !57
  %le.i64 = zext i1 %le to i64, !dbg !57
  %cond3 = trunc i64 %le.i64 to i1, !dbg !57
  br i1 %cond3, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !58
  store i64 0, ptr %is_nl, align 8, !dbg !58, !tbaa !12
    #dbg_declare(ptr %is_nl, !38, !DIExpression(), !59)
  %pos4 = load i64, ptr %pos, align 8, !dbg !58, !tbaa !12
  %lt = icmp slt i64 %pos4, %call, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond5, label %then6, label %else7, !dbg !58

while.end:                                        ; preds = %while.cond
  %loaded_fn80 = load i64, ptr %loaded_fn, align 8, !dbg !60, !tbaa !12
  %gt81 = icmp sgt i64 %loaded_fn80, 0, !dbg !60
  %gt.i6482 = zext i1 %gt81 to i64, !dbg !60
  %or.l83 = trunc i64 %gt.i6482 to i1, !dbg !60
  br i1 %or.l83, label %or.merge85, label %or.rhs84, !dbg !60

then6:                                            ; preds = %while.body
  %content9 = load i64, ptr %content, align 8, !dbg !58, !tbaa !12
  %pos10 = load i64, ptr %pos, align 8, !dbg !58, !tbaa !12
  %call11 = call i64 @byte_at(i64 %content9, i64 %pos10), !dbg !58
  %eq12 = icmp eq i64 %call11, 10, !dbg !58
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !58
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !58
  br i1 %cond14, label %then15, label %else16, !dbg !58

else7:                                            ; preds = %while.body
  br label %merge8, !dbg !61

merge8:                                           ; preds = %else7, %merge17
  %ifval18 = phi i64 [ %ifval, %merge17 ], [ 0, %else7 ], !dbg !61
  %pos19 = load i64, ptr %pos, align 8, !dbg !62, !tbaa !12
  %eq20 = icmp eq i64 %pos19, %call, !dbg !62
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !62
  %at_end = alloca i64, align 8, !dbg !62
  store i64 %eq.i6421, ptr %at_end, align 8, !dbg !62
    #dbg_declare(ptr %at_end, !39, !DIExpression(), !63)
  %is_nl22 = load i64, ptr %is_nl, align 8, !dbg !62, !tbaa !12
  %or.l = trunc i64 %is_nl22 to i1, !dbg !62
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !62

then15:                                           ; preds = %then6
  store i64 1, ptr %is_nl, align 8, !dbg !61, !tbaa !12
  br label %merge17, !dbg !61

else16:                                           ; preds = %then6
  br label %merge17, !dbg !61

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ 1, %then15 ], [ 0, %else16 ], !dbg !61
  br label %merge8, !dbg !61

or.rhs:                                           ; preds = %merge8
  br label %or.merge, !dbg !62

or.merge:                                         ; preds = %or.rhs, %merge8
  %or = phi i64 [ 1, %merge8 ], [ %eq.i6421, %or.rhs ], !dbg !62
  %cond23 = trunc i64 %or to i1, !dbg !62
  br i1 %cond23, label %then24, label %else25, !dbg !62

then24:                                           ; preds = %or.merge
  %pos27 = load i64, ptr %pos, align 8, !dbg !62, !tbaa !12
  %line_start28 = load i64, ptr %line_start, align 8, !dbg !62, !tbaa !12
  %gt = icmp sgt i64 %pos27, %line_start28, !dbg !62
  %gt.i64 = zext i1 %gt to i64, !dbg !62
  %cond29 = trunc i64 %gt.i64 to i1, !dbg !62
  br i1 %cond29, label %then30, label %else31, !dbg !62

else25:                                           ; preds = %or.merge
  br label %merge26, !dbg !64

merge26:                                          ; preds = %else25, %merge32
  %ifval77 = phi i64 [ %add76, %merge32 ], [ 0, %else25 ], !dbg !64
  %pos78 = load i64, ptr %pos, align 8, !dbg !60, !tbaa !12
  %add79 = add i64 %pos78, 1, !dbg !60
  store i64 %add79, ptr %pos, align 8, !dbg !60, !tbaa !12
  br label %while.cond, !dbg !60

then30:                                           ; preds = %then24
  %content33 = load i64, ptr %content, align 8, !dbg !65, !tbaa !12
  %line_start34 = load i64, ptr %line_start, align 8, !dbg !65, !tbaa !12
  %pos35 = load i64, ptr %pos, align 8, !dbg !65, !tbaa !12
  %call36 = call i64 @slice(i64 %content33, i64 %line_start34, i64 %pos35), !dbg !65
  %line = alloca i64, align 8, !dbg !65
  store i64 %call36, ptr %line, align 8, !dbg !65
    #dbg_declare(ptr %line, !40, !DIExpression(), !66)
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !67, !tbaa !12
  %call38 = call i64 @parse_vlmeta_line(i64 %ctx37, i64 %call36), !dbg !67
  %r = alloca i64, align 8, !dbg !67
  store i64 %call38, ptr %r, align 8, !dbg !67
    #dbg_declare(ptr %r, !41, !DIExpression(), !68)
  %eq39 = icmp eq i64 %call38, 1, !dbg !67
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !67
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !67
  br i1 %cond41, label %then42, label %else43, !dbg !67

else31:                                           ; preds = %then24
  br label %merge32, !dbg !69

merge32:                                          ; preds = %else31, %merge70
  %ifval74 = phi i64 [ %ifval73, %merge70 ], [ 0, %else31 ], !dbg !69
  %pos75 = load i64, ptr %pos, align 8, !dbg !64, !tbaa !12
  %add76 = add i64 %pos75, 1, !dbg !64
  store i64 %add76, ptr %line_start, align 8, !dbg !64, !tbaa !12
  br label %merge26, !dbg !64

then42:                                           ; preds = %then30
  %loaded_fn45 = load i64, ptr %loaded_fn, align 8, !dbg !70, !tbaa !12
  %add = add i64 %loaded_fn45, 1, !dbg !70
  store i64 %add, ptr %loaded_fn, align 8, !dbg !70, !tbaa !12
  br label %merge44, !dbg !70

else43:                                           ; preds = %then30
  br label %merge44, !dbg !70

merge44:                                          ; preds = %else43, %then42
  %ifval46 = phi i64 [ %add, %then42 ], [ 0, %else43 ], !dbg !70
  %eq47 = icmp eq i64 %call38, 2, !dbg !70
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !70
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !70
  br i1 %cond49, label %then50, label %else51, !dbg !70

then50:                                           ; preds = %merge44
  %loaded_struct53 = load i64, ptr %loaded_struct, align 8, !dbg !71, !tbaa !12
  %add54 = add i64 %loaded_struct53, 1, !dbg !71
  store i64 %add54, ptr %loaded_struct, align 8, !dbg !71, !tbaa !12
  br label %merge52, !dbg !71

else51:                                           ; preds = %merge44
  br label %merge52, !dbg !71

merge52:                                          ; preds = %else51, %then50
  %ifval55 = phi i64 [ %add54, %then50 ], [ 0, %else51 ], !dbg !71
  %eq56 = icmp eq i64 %call38, 3, !dbg !71
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !71
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !71
  br i1 %cond58, label %then59, label %else60, !dbg !71

then59:                                           ; preds = %merge52
  %loaded_enum62 = load i64, ptr %loaded_enum, align 8, !dbg !72, !tbaa !12
  %add63 = add i64 %loaded_enum62, 1, !dbg !72
  store i64 %add63, ptr %loaded_enum, align 8, !dbg !72, !tbaa !12
  br label %merge61, !dbg !72

else60:                                           ; preds = %merge52
  br label %merge61, !dbg !72

merge61:                                          ; preds = %else60, %then59
  %ifval64 = phi i64 [ %add63, %then59 ], [ 0, %else60 ], !dbg !72
  %eq65 = icmp eq i64 %call38, 4, !dbg !72
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !72
  %cond67 = trunc i64 %eq.i6466 to i1, !dbg !72
  br i1 %cond67, label %then68, label %else69, !dbg !72

then68:                                           ; preds = %merge61
  %skipped71 = load i64, ptr %skipped, align 8, !dbg !69, !tbaa !12
  %add72 = add i64 %skipped71, 1, !dbg !69
  store i64 %add72, ptr %skipped, align 8, !dbg !69, !tbaa !12
  br label %merge70, !dbg !69

else69:                                           ; preds = %merge61
  br label %merge70, !dbg !69

merge70:                                          ; preds = %else69, %then68
  %ifval73 = phi i64 [ %add72, %then68 ], [ 0, %else69 ], !dbg !69
  br label %merge32, !dbg !69

or.rhs84:                                         ; preds = %while.end
  %loaded_struct86 = load i64, ptr %loaded_struct, align 8, !dbg !60, !tbaa !12
  %gt87 = icmp sgt i64 %loaded_struct86, 0, !dbg !60
  %gt.i6488 = zext i1 %gt87 to i64, !dbg !60
  br label %or.merge85, !dbg !60

or.merge85:                                       ; preds = %or.rhs84, %while.end
  %or89 = phi i64 [ 1, %while.end ], [ %gt.i6488, %or.rhs84 ], !dbg !60
  %or.l90 = trunc i64 %or89 to i1, !dbg !60
  br i1 %or.l90, label %or.merge92, label %or.rhs91, !dbg !60

or.rhs91:                                         ; preds = %or.merge85
  %loaded_enum93 = load i64, ptr %loaded_enum, align 8, !dbg !60, !tbaa !12
  %gt94 = icmp sgt i64 %loaded_enum93, 0, !dbg !60
  %gt.i6495 = zext i1 %gt94 to i64, !dbg !60
  br label %or.merge92, !dbg !60

or.merge92:                                       ; preds = %or.rhs91, %or.merge85
  %or96 = phi i64 [ 1, %or.merge85 ], [ %gt.i6495, %or.rhs91 ], !dbg !60
  %or.l97 = trunc i64 %or96 to i1, !dbg !60
  br i1 %or.l97, label %or.merge99, label %or.rhs98, !dbg !60

or.rhs98:                                         ; preds = %or.merge92
  %skipped100 = load i64, ptr %skipped, align 8, !dbg !60, !tbaa !12
  %gt101 = icmp sgt i64 %skipped100, 0, !dbg !60
  %gt.i64102 = zext i1 %gt101 to i64, !dbg !60
  br label %or.merge99, !dbg !60

or.merge99:                                       ; preds = %or.rhs98, %or.merge92
  %or103 = phi i64 [ 1, %or.merge92 ], [ %gt.i64102, %or.rhs98 ], !dbg !60
  %cond104 = trunc i64 %or103 to i1, !dbg !60
  br i1 %cond104, label %then105, label %else106, !dbg !60

then105:                                          ; preds = %or.merge99
  %call108 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !60
  %loaded_fn109 = load i64, ptr %loaded_fn, align 8, !dbg !60, !tbaa !12
  %call110 = call i64 @__vela_i64_to_string(i64 %loaded_fn109), !dbg !60
  %call111 = call i64 @eprint(i64 %call110), !dbg !60
  %call112 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !60
  %loaded_struct113 = load i64, ptr %loaded_struct, align 8, !dbg !60, !tbaa !12
  %call114 = call i64 @__vela_i64_to_string(i64 %loaded_struct113), !dbg !60
  %call115 = call i64 @eprint(i64 %call114), !dbg !60
  %call116 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !60
  %loaded_enum117 = load i64, ptr %loaded_enum, align 8, !dbg !60, !tbaa !12
  %call118 = call i64 @__vela_i64_to_string(i64 %loaded_enum117), !dbg !60
  %call119 = call i64 @eprint(i64 %call118), !dbg !60
  %call120 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !60
  %skipped121 = load i64, ptr %skipped, align 8, !dbg !60, !tbaa !12
  %call122 = call i64 @__vela_i64_to_string(i64 %skipped121), !dbg !60
  %call123 = call i64 @eprint(i64 %call122), !dbg !60
  %call124 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !60
  br label %merge107, !dbg !60

else106:                                          ; preds = %or.merge99
  br label %merge107, !dbg !60

merge107:                                         ; preds = %else106, %then105
  %ifval125 = phi i64 [ %call124, %then105 ], [ 0, %else106 ], !dbg !60
  ret i64 %ifval125, !dbg !60
}

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

define internal i64 @parse_vlmeta_line(i64 %0, i64 %1) !dbg !73 {
entry:
  %ctx = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %ctx, align 8, !dbg !60
  %line_in = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %line_in, align 8, !dbg !60
  %llen = alloca i64, align 8, !dbg !81
  %line_in1 = load i64, ptr %line_in, align 8, !dbg !81, !tbaa !12
  %call = call i64 @strlen(i64 %line_in1), !dbg !81
  store i64 %call, ptr %llen, align 8, !dbg !81, !tbaa !12
    #dbg_declare(ptr %llen, !75, !DIExpression(), !82)
  %llen2 = load i64, ptr %llen, align 8, !dbg !81, !tbaa !12
  %eq = icmp eq i64 %llen2, 0, !dbg !81
  %eq.i64 = zext i1 %eq to i64, !dbg !81
  %cond = trunc i64 %eq.i64 to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret i64 0, !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %line_in3 = load i64, ptr %line_in, align 8, !dbg !83, !tbaa !12
  %call4 = call i64 @byte_at(i64 %line_in3, i64 0), !dbg !83
  %eq5 = icmp eq i64 %call4, 35, !dbg !83
  %eq.i646 = zext i1 %eq5 to i64, !dbg !83
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !83
  br i1 %cond7, label %then8, label %else9, !dbg !83

then8:                                            ; preds = %merge
  ret i64 0, !dbg !84

else9:                                            ; preds = %merge
  br label %merge10, !dbg !84

merge10:                                          ; preds = %else9
  %line = alloca i64, align 8, !dbg !85
  %line_in11 = load i64, ptr %line_in, align 8, !dbg !85, !tbaa !12
  store i64 %line_in11, ptr %line, align 8, !dbg !85, !tbaa !12
    #dbg_declare(ptr %line, !76, !DIExpression(), !86)
  %llen12 = load i64, ptr %llen, align 8, !dbg !85, !tbaa !12
  %gt = icmp sgt i64 %llen12, 0, !dbg !85
  %gt.i64 = zext i1 %gt to i64, !dbg !85
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !85
  br i1 %cond13, label %then14, label %else15, !dbg !85

then14:                                           ; preds = %merge10
  %line_in17 = load i64, ptr %line_in, align 8, !dbg !85, !tbaa !12
  %llen18 = load i64, ptr %llen, align 8, !dbg !85, !tbaa !12
  %sub = sub i64 %llen18, 1, !dbg !85
  %call19 = call i64 @byte_at(i64 %line_in17, i64 %sub), !dbg !85
  %eq20 = icmp eq i64 %call19, 13, !dbg !85
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !85
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !85
  br i1 %cond22, label %then23, label %else24, !dbg !85

else15:                                           ; preds = %merge10
  br label %merge16, !dbg !87

merge16:                                          ; preds = %else15, %merge25
  %ifval39 = phi i64 [ %ifval, %merge25 ], [ 0, %else15 ], !dbg !87
  %fields = alloca i64, align 8, !dbg !88
  %line40 = load i64, ptr %line, align 8, !dbg !88, !tbaa !12
  %llen41 = load i64, ptr %llen, align 8, !dbg !88, !tbaa !12
  %call42 = call i64 @split_tabs(i64 %line40, i64 %llen41), !dbg !88
  store i64 %call42, ptr %fields, align 8, !dbg !88, !tbaa !12
    #dbg_declare(ptr %fields, !77, !DIExpression(), !89)
  %fields43 = load i64, ptr %fields, align 8, !dbg !90, !tbaa !12
  %call44 = call i64 @List.len(i64 %fields43), !dbg !90
  %fc = alloca i64, align 8, !dbg !90
  store i64 %call44, ptr %fc, align 8, !dbg !90
    #dbg_declare(ptr %fc, !78, !DIExpression(), !91)
  %lt = icmp slt i64 %call44, 2, !dbg !90
  %lt.i64 = zext i1 %lt to i64, !dbg !90
  %cond45 = trunc i64 %lt.i64 to i1, !dbg !90
  br i1 %cond45, label %then46, label %else47, !dbg !90

then23:                                           ; preds = %then14
  %line_in26 = load i64, ptr %line_in, align 8, !dbg !92, !tbaa !12
  %llen27 = load i64, ptr %llen, align 8, !dbg !92, !tbaa !12
  %sub28 = sub i64 %llen27, 1, !dbg !92
  %call29 = call i64 @slice(i64 %line_in26, i64 0, i64 %sub28), !dbg !92
  store i64 %call29, ptr %line, align 8, !dbg !92, !tbaa !12
  %llen30 = load i64, ptr %llen, align 8, !dbg !93, !tbaa !12
  %sub31 = sub i64 %llen30, 1, !dbg !93
  store i64 %sub31, ptr %llen, align 8, !dbg !93, !tbaa !12
  %llen32 = load i64, ptr %llen, align 8, !dbg !93, !tbaa !12
  %eq33 = icmp eq i64 %llen32, 0, !dbg !93
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !93
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !93
  br i1 %cond35, label %then36, label %else37, !dbg !93

else24:                                           ; preds = %then14
  br label %merge25, !dbg !87

merge25:                                          ; preds = %else24, %merge38
  %ifval = phi i64 [ 0, %merge38 ], [ 0, %else24 ], !dbg !87
  br label %merge16, !dbg !87

then36:                                           ; preds = %then23
  ret i64 0, !dbg !87

else37:                                           ; preds = %then23
  br label %merge38, !dbg !87

merge38:                                          ; preds = %else37
  br label %merge25, !dbg !87

then46:                                           ; preds = %merge16
  ret i64 0, !dbg !94

else47:                                           ; preds = %merge16
  br label %merge48, !dbg !94

merge48:                                          ; preds = %else47
  %fields49 = load i64, ptr %fields, align 8, !dbg !95, !tbaa !12
  %idx = call i64 @List.__index(i64 %fields49, i64 0), !dbg !95
  %kind = alloca i64, align 8, !dbg !95
  store i64 %idx, ptr %kind, align 8, !dbg !95
    #dbg_declare(ptr %kind, !79, !DIExpression(), !96)
  %fields50 = load i64, ptr %fields, align 8, !dbg !97, !tbaa !12
  %idx51 = call i64 @List.__index(i64 %fields50, i64 1), !dbg !97
  %name = alloca i64, align 8, !dbg !97
  store i64 %idx51, ptr %name, align 8, !dbg !97
    #dbg_declare(ptr %name, !80, !DIExpression(), !98)
  %call52 = call i64 @strlen(i64 %idx51), !dbg !97
  %eq53 = icmp eq i64 %call52, 0, !dbg !97
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !97
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !97
  br i1 %cond55, label %then56, label %else57, !dbg !97

then56:                                           ; preds = %merge48
  ret i64 0, !dbg !99

else57:                                           ; preds = %merge48
  br label %merge58, !dbg !99

merge58:                                          ; preds = %else57
  %streq = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !99
  %cond59 = trunc i64 %streq to i1, !dbg !99
  br i1 %cond59, label %then60, label %else61, !dbg !99

then60:                                           ; preds = %merge58
  %lt63 = icmp slt i64 %call44, 3, !dbg !99
  %lt.i6464 = zext i1 %lt63 to i64, !dbg !99
  %cond65 = trunc i64 %lt.i6464 to i1, !dbg !99
  br i1 %cond65, label %then66, label %else67, !dbg !99

else61:                                           ; preds = %merge58
  br label %merge62, !dbg !100

merge62:                                          ; preds = %else61
  %streq72 = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !100
  %cond73 = trunc i64 %streq72 to i1, !dbg !100
  br i1 %cond73, label %then74, label %else75, !dbg !100

then66:                                           ; preds = %then60
  ret i64 0, !dbg !101

else67:                                           ; preds = %then60
  br label %merge68, !dbg !101

merge68:                                          ; preds = %else67
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !100, !tbaa !12
  %fields70 = load i64, ptr %fields, align 8, !dbg !100, !tbaa !12
  %ref = load ptr, ptr %fields, align 8, !dbg !100, !tbaa !102
  %call71 = call i64 @load_fn_record(i64 %ctx69, i64 %idx51, ptr %ref), !dbg !100
  ret i64 %call71, !dbg !100

then74:                                           ; preds = %merge62
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !104, !tbaa !12
  %fields78 = load i64, ptr %fields, align 8, !dbg !104, !tbaa !12
  %ref79 = load ptr, ptr %fields, align 8, !dbg !104, !tbaa !102
  %call80 = call i64 @load_struct_record(i64 %ctx77, i64 %idx51, ptr %ref79), !dbg !104
  ret i64 %call80, !dbg !104

else75:                                           ; preds = %merge62
  br label %merge76, !dbg !104

merge76:                                          ; preds = %else75
  %streq81 = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !104
  %cond82 = trunc i64 %streq81 to i1, !dbg !104
  br i1 %cond82, label %then83, label %else84, !dbg !104

then83:                                           ; preds = %merge76
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !105, !tbaa !12
  %fields87 = load i64, ptr %fields, align 8, !dbg !105, !tbaa !12
  %ref88 = load ptr, ptr %fields, align 8, !dbg !105, !tbaa !102
  %call89 = call i64 @load_enum_record(i64 %ctx86, i64 %idx51, ptr %ref88), !dbg !105
  ret i64 %call89, !dbg !105

else84:                                           ; preds = %merge76
  br label %merge85, !dbg !105

merge85:                                          ; preds = %else84
  ret i64 0, !dbg !106
}

define internal i64 @split_tabs(i64 %0, i64 %1) !dbg !107 {
entry:
  %line = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %line, align 8, !dbg !106
  %llen = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %llen, align 8, !dbg !106
  %fields = alloca i64, align 8, !dbg !114
  %call = call i64 @List.new(), !dbg !114
  store i64 %call, ptr %fields, align 8, !dbg !114, !tbaa !12
    #dbg_declare(ptr %fields, !109, !DIExpression(), !115)
  %fstart = alloca i64, align 8, !dbg !116
  store i64 0, ptr %fstart, align 8, !dbg !116, !tbaa !12
    #dbg_declare(ptr %fstart, !110, !DIExpression(), !117)
  %i = alloca i64, align 8, !dbg !118
  store i64 0, ptr %i, align 8, !dbg !118, !tbaa !12
    #dbg_declare(ptr %i, !111, !DIExpression(), !119)
  br label %while.cond, !dbg !120

while.cond:                                       ; preds = %merge20, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !120, !tbaa !12
  %llen2 = load i64, ptr %llen, align 8, !dbg !120, !tbaa !12
  %le = icmp sle i64 %i1, %llen2, !dbg !120
  %le.i64 = zext i1 %le to i64, !dbg !120
  %cond = trunc i64 %le.i64 to i1, !dbg !120
  br i1 %cond, label %while.body, label %while.end, !dbg !120

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !121, !tbaa !12
  %llen4 = load i64, ptr %llen, align 8, !dbg !121, !tbaa !12
  %eq = icmp eq i64 %i3, %llen4, !dbg !121
  %eq.i64 = zext i1 %eq to i64, !dbg !121
  %at_end = alloca i64, align 8, !dbg !121
  store i64 %eq.i64, ptr %at_end, align 8, !dbg !121
    #dbg_declare(ptr %at_end, !112, !DIExpression(), !122)
  %is_tab = alloca i64, align 8, !dbg !123
  store i64 0, ptr %is_tab, align 8, !dbg !123, !tbaa !12
    #dbg_declare(ptr %is_tab, !113, !DIExpression(), !124)
  %not.cmp = icmp eq i64 %eq.i64, 0, !dbg !123
  %not = zext i1 %not.cmp to i64, !dbg !123
  %cond5 = trunc i64 %not to i1, !dbg !123
  br i1 %cond5, label %then, label %else, !dbg !123

while.end:                                        ; preds = %while.cond
  %fields40 = load i64, ptr %fields, align 8, !dbg !125, !tbaa !12
  ret i64 %fields40, !dbg !125

then:                                             ; preds = %while.body
  %line6 = load i64, ptr %line, align 8, !dbg !123, !tbaa !12
  %i7 = load i64, ptr %i, align 8, !dbg !123, !tbaa !12
  %call8 = call i64 @byte_at(i64 %line6, i64 %i7), !dbg !123
  %eq9 = icmp eq i64 %call8, 9, !dbg !123
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !123
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !123
  br i1 %cond11, label %then12, label %else13, !dbg !123

else:                                             ; preds = %while.body
  br label %merge, !dbg !126

merge:                                            ; preds = %else, %merge14
  %ifval15 = phi i64 [ %ifval, %merge14 ], [ 0, %else ], !dbg !126
  %is_tab16 = load i64, ptr %is_tab, align 8, !dbg !126, !tbaa !12
  %or.l = trunc i64 %is_tab16 to i1, !dbg !126
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !126

then12:                                           ; preds = %then
  store i64 1, ptr %is_tab, align 8, !dbg !126, !tbaa !12
  br label %merge14, !dbg !126

else13:                                           ; preds = %then
  br label %merge14, !dbg !126

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ 1, %then12 ], [ 0, %else13 ], !dbg !126
  br label %merge, !dbg !126

or.rhs:                                           ; preds = %merge
  br label %or.merge, !dbg !126

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i64, %or.rhs ], !dbg !126
  %cond17 = trunc i64 %or to i1, !dbg !126
  br i1 %cond17, label %then18, label %else19, !dbg !126

then18:                                           ; preds = %or.merge
  %i21 = load i64, ptr %i, align 8, !dbg !126, !tbaa !12
  %fstart22 = load i64, ptr %fstart, align 8, !dbg !126, !tbaa !12
  %gt = icmp sgt i64 %i21, %fstart22, !dbg !126
  %gt.i64 = zext i1 %gt to i64, !dbg !126
  %cond23 = trunc i64 %gt.i64 to i1, !dbg !126
  br i1 %cond23, label %then24, label %else25, !dbg !126

else19:                                           ; preds = %or.merge
  br label %merge20, !dbg !127

merge20:                                          ; preds = %else19, %merge26
  %ifval37 = phi i64 [ %add, %merge26 ], [ 0, %else19 ], !dbg !127
  %i38 = load i64, ptr %i, align 8, !dbg !128, !tbaa !12
  %add39 = add i64 %i38, 1, !dbg !128
  store i64 %add39, ptr %i, align 8, !dbg !128, !tbaa !12
  br label %while.cond, !dbg !128

then24:                                           ; preds = %then18
  %fields27 = load i64, ptr %fields, align 8, !dbg !126, !tbaa !12
  %line28 = load i64, ptr %line, align 8, !dbg !126, !tbaa !12
  %fstart29 = load i64, ptr %fstart, align 8, !dbg !126, !tbaa !12
  %i30 = load i64, ptr %i, align 8, !dbg !126, !tbaa !12
  %call31 = call i64 @slice(i64 %line28, i64 %fstart29, i64 %i30), !dbg !126
  %call32 = call i64 @List.push(i64 %fields27, i64 %call31), !dbg !126
  br label %merge26, !dbg !126

else25:                                           ; preds = %then18
  %fields33 = load i64, ptr %fields, align 8, !dbg !126, !tbaa !12
  %call34 = call i64 @List.push(i64 %fields33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !126
  br label %merge26, !dbg !126

merge26:                                          ; preds = %else25, %then24
  %ifval35 = phi i64 [ %call32, %then24 ], [ %call34, %else25 ], !dbg !126
  %i36 = load i64, ptr %i, align 8, !dbg !127, !tbaa !12
  %add = add i64 %i36, 1, !dbg !127
  store i64 %add, ptr %fstart, align 8, !dbg !127, !tbaa !12
  br label %merge20, !dbg !127
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @load_fn_record(i64 %0, i64 %1, i64 %2) !dbg !129 {
entry:
  %ctx = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %ctx, align 8, !dbg !145
  %name = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %name, align 8, !dbg !145
  %fields = alloca i64, align 8, !dbg !145
  store i64 %2, ptr %fields, align 8, !dbg !145
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !12
  %name2 = load i64, ptr %name, align 8, !dbg !150, !tbaa !12
  %call = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx1, i64 %name2), !dbg !150
  %existing = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %existing, align 8, !dbg !150
    #dbg_declare(ptr %existing, !131, !DIExpression(), !151)
  %call3 = call i64 @strlen(i64 %call), !dbg !150
  %gt = icmp sgt i64 %call3, 0, !dbg !150
  %gt.i64 = zext i1 %gt to i64, !dbg !150
  %cond = trunc i64 %gt.i64 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  ret i64 4, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %fields4 = load i64, ptr %fields, align 8, !dbg !153, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %fields4, i64 2), !dbg !153
  %ret_raw = alloca i64, align 8, !dbg !153
  store i64 %tget, ptr %ret_raw, align 8, !dbg !153
    #dbg_declare(ptr %ret_raw, !132, !DIExpression(), !154)
  %call5 = call i64 @strlen(i64 %tget), !dbg !153
  %eq = icmp eq i64 %call5, 0, !dbg !153
  %eq.i64 = zext i1 %eq to i64, !dbg !153
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !153
  br i1 %cond6, label %then7, label %else8, !dbg !153

then7:                                            ; preds = %merge
  ret i64 0, !dbg !155

else8:                                            ; preds = %merge
  br label %merge9, !dbg !155

merge9:                                           ; preds = %else8
  %ret_norm = alloca i64, align 8, !dbg !156
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %ret_norm, align 8, !dbg !156, !tbaa !12
    #dbg_declare(ptr %ret_norm, !133, !DIExpression(), !157)
  %ret_unresolved = alloca i64, align 8, !dbg !158
  store i64 0, ptr %ret_unresolved, align 8, !dbg !158, !tbaa !12
    #dbg_declare(ptr %ret_unresolved, !134, !DIExpression(), !159)
  %streq = call i64 @str_eq(i64 %tget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !158
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !158
  %strne = zext i1 %strne.cmp to i64, !dbg !158
  %cond10 = trunc i64 %strne to i1, !dbg !158
  br i1 %cond10, label %then11, label %else12, !dbg !158

then11:                                           ; preds = %merge9
  %call14 = call i64 @normalize_type_name(i64 %tget), !dbg !160
  store i64 %call14, ptr %ret_norm, align 8, !dbg !160, !tbaa !12
  br label %merge13, !dbg !160

else12:                                           ; preds = %merge9
  store i64 1, ptr %ret_unresolved, align 8, !dbg !161, !tbaa !12
  br label %merge13, !dbg !161

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call14, %then11 ], [ 1, %else12 ], !dbg !161
  %ret_norm15 = load i64, ptr %ret_norm, align 8, !dbg !161, !tbaa !12
  %call16 = call i64 @strlen(i64 %ret_norm15), !dbg !161
  %gt17 = icmp sgt i64 %call16, 0, !dbg !161
  %gt.i6418 = zext i1 %gt17 to i64, !dbg !161
  %cond19 = trunc i64 %gt.i6418 to i1, !dbg !161
  br i1 %cond19, label %then20, label %else21, !dbg !161

then20:                                           ; preds = %merge13
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !161, !tbaa !12
  %name24 = load i64, ptr %name, align 8, !dbg !161, !tbaa !12
  %ret_norm25 = load i64, ptr %ret_norm, align 8, !dbg !161, !tbaa !12
  %call26 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx23, i64 %name24, i64 %ret_norm25), !dbg !161
  br label %merge22, !dbg !161

else21:                                           ; preds = %merge13
  br label %merge22, !dbg !161

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %call26, %then20 ], [ 0, %else21 ], !dbg !161
  %fields28 = load i64, ptr %fields, align 8, !dbg !162, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %fields28), !dbg !162
  %fc = alloca i64, align 8, !dbg !162
  store i64 %tlen, ptr %fc, align 8, !dbg !162
    #dbg_declare(ptr %fc, !135, !DIExpression(), !163)
  %sub = sub i64 %tlen, 3, !dbg !164
  %param_count = alloca i64, align 8, !dbg !164
  store i64 %sub, ptr %param_count, align 8, !dbg !164
    #dbg_declare(ptr %param_count, !136, !DIExpression(), !165)
  %typed_params = alloca i64, align 8, !dbg !166
  %call29 = call i64 @List.new(), !dbg !166
  store i64 %call29, ptr %typed_params, align 8, !dbg !166, !tbaa !12
    #dbg_declare(ptr %typed_params, !137, !DIExpression(), !167)
  %any_unresolved = alloca i64, align 8, !dbg !168
  store i64 0, ptr %any_unresolved, align 8, !dbg !168, !tbaa !12
    #dbg_declare(ptr %any_unresolved, !138, !DIExpression(), !169)
  %pi = alloca i64, align 8, !dbg !170
  store i64 0, ptr %pi, align 8, !dbg !170, !tbaa !12
    #dbg_declare(ptr %pi, !139, !DIExpression(), !171)
  br label %while.cond, !dbg !172

while.cond:                                       ; preds = %merge51, %merge22
  %pi30 = load i64, ptr %pi, align 8, !dbg !172, !tbaa !12
  %lt = icmp slt i64 %pi30, %sub, !dbg !172
  %lt.i64 = zext i1 %lt to i64, !dbg !172
  %cond31 = trunc i64 %lt.i64 to i1, !dbg !172
  br i1 %cond31, label %while.body, label %while.end, !dbg !172

while.body:                                       ; preds = %while.cond
  %fields32 = load i64, ptr %fields, align 8, !dbg !173, !tbaa !12
  %pi33 = load i64, ptr %pi, align 8, !dbg !173, !tbaa !12
  %add = add i64 %pi33, 3, !dbg !173
  %tget34 = call i64 @__typed_list_get_8(i64 %fields32, i64 %add), !dbg !173
  %ptype_raw = alloca i64, align 8, !dbg !173
  store i64 %tget34, ptr %ptype_raw, align 8, !dbg !173
    #dbg_declare(ptr %ptype_raw, !140, !DIExpression(), !174)
  %ptype = alloca i64, align 8, !dbg !175
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %ptype, align 8, !dbg !175, !tbaa !12
    #dbg_declare(ptr %ptype, !141, !DIExpression(), !176)
  %streq35 = call i64 @str_eq(i64 %tget34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !175
  %strne.cmp36 = icmp eq i64 %streq35, 0, !dbg !175
  %strne37 = zext i1 %strne.cmp36 to i64, !dbg !175
  %cond38 = trunc i64 %strne37 to i1, !dbg !175
  br i1 %cond38, label %then39, label %else40, !dbg !175

while.end:                                        ; preds = %while.cond
  %call67 = call i64 @abi_is_typed(), !dbg !177
  %ne = icmp ne i64 %call67, 0, !dbg !177
  %ne.i64 = zext i1 %ne to i64, !dbg !177
  %cond68 = trunc i64 %ne.i64 to i1, !dbg !177
  br i1 %cond68, label %then69, label %else70, !dbg !177

then39:                                           ; preds = %while.body
  %call42 = call i64 @normalize_type_name(i64 %tget34), !dbg !178
  store i64 %call42, ptr %ptype, align 8, !dbg !178, !tbaa !12
  br label %merge41, !dbg !178

else40:                                           ; preds = %while.body
  store i64 1, ptr %any_unresolved, align 8, !dbg !179, !tbaa !12
  br label %merge41, !dbg !179

merge41:                                          ; preds = %else40, %then39
  %ifval43 = phi i64 [ %call42, %then39 ], [ 1, %else40 ], !dbg !179
  %ptype44 = load i64, ptr %ptype, align 8, !dbg !179, !tbaa !12
  %call45 = call i64 @strlen(i64 %ptype44), !dbg !179
  %gt46 = icmp sgt i64 %call45, 0, !dbg !179
  %gt.i6447 = zext i1 %gt46 to i64, !dbg !179
  %cond48 = trunc i64 %gt.i6447 to i1, !dbg !179
  br i1 %cond48, label %then49, label %else50, !dbg !179

then49:                                           ; preds = %merge41
  %name52 = load i64, ptr %name, align 8, !dbg !180, !tbaa !12
  %pi53 = load i64, ptr %pi, align 8, !dbg !180, !tbaa !12
  %call54 = call i64 @__vela_i64_to_string(i64 %pi53), !dbg !180
  %call55 = call i64 @vela_str_concat3(i64 %name52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %call54), !dbg !180
  %key = alloca i64, align 8, !dbg !180
  store i64 %call55, ptr %key, align 8, !dbg !180
    #dbg_declare(ptr %key, !142, !DIExpression(), !181)
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !180, !tbaa !12
  %ptype57 = load i64, ptr %ptype, align 8, !dbg !180, !tbaa !12
  %call58 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx56, i64 %call55, i64 %ptype57), !dbg !180
  br label %merge51, !dbg !180

else50:                                           ; preds = %merge41
  br label %merge51, !dbg !180

merge51:                                          ; preds = %else50, %then49
  %ifval59 = phi i64 [ %call58, %then49 ], [ 0, %else50 ], !dbg !180
  %typed_params60 = load i64, ptr %typed_params, align 8, !dbg !180, !tbaa !12
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !180, !tbaa !12
  %ptype62 = load i64, ptr %ptype, align 8, !dbg !180, !tbaa !12
  %call63 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx61, i64 %ptype62), !dbg !180
  %call64 = call i64 @List.push(i64 %typed_params60, i64 %call63), !dbg !180
  %pi65 = load i64, ptr %pi, align 8, !dbg !177, !tbaa !12
  %add66 = add i64 %pi65, 1, !dbg !177
  store i64 %add66, ptr %pi, align 8, !dbg !177, !tbaa !12
  br label %while.cond, !dbg !177

then69:                                           ; preds = %while.end
  %any_unresolved72 = load i64, ptr %any_unresolved, align 8, !dbg !177, !tbaa !12
  %eq73 = icmp eq i64 %any_unresolved72, 0, !dbg !177
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !177
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !177
  br i1 %cond75, label %then76, label %else77, !dbg !177

else70:                                           ; preds = %while.end
  br label %merge71, !dbg !182

merge71:                                          ; preds = %else70, %merge78
  %ifval127 = phi i64 [ %ifval126, %merge78 ], [ 0, %else70 ], !dbg !182
  ret i64 1, !dbg !183

then76:                                           ; preds = %then69
  %ret_unresolved79 = load i64, ptr %ret_unresolved, align 8, !dbg !177, !tbaa !12
  %eq80 = icmp eq i64 %ret_unresolved79, 0, !dbg !177
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !177
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !177
  br i1 %cond82, label %then83, label %else84, !dbg !177

else77:                                           ; preds = %then69
  br label %merge78, !dbg !182

merge78:                                          ; preds = %else77, %merge85
  %ifval126 = phi i64 [ %ifval125, %merge85 ], [ 0, %else77 ], !dbg !182
  br label %merge71, !dbg !182

then83:                                           ; preds = %then76
  %typed_ret = alloca i64, align 8, !dbg !184
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !184, !tbaa !12
  %s.ptr = inttoptr i64 %ctx86 to ptr, !dbg !184
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !184
  %ty_void = load i64, ptr %field, align 8, !dbg !184
  store i64 %ty_void, ptr %typed_ret, align 8, !dbg !184, !tbaa !12
    #dbg_declare(ptr %typed_ret, !143, !DIExpression(), !185)
  %ret_norm87 = load i64, ptr %ret_norm, align 8, !dbg !184, !tbaa !12
  %call88 = call i64 @strlen(i64 %ret_norm87), !dbg !184
  %gt89 = icmp sgt i64 %call88, 0, !dbg !184
  %gt.i6490 = zext i1 %gt89 to i64, !dbg !184
  %cond91 = trunc i64 %gt.i6490 to i1, !dbg !184
  br i1 %cond91, label %then92, label %else93, !dbg !184

else84:                                           ; preds = %then76
  br label %merge85, !dbg !182

merge85:                                          ; preds = %else84, %merge119
  %ifval125 = phi i64 [ %ifval124, %merge119 ], [ 0, %else84 ], !dbg !182
  br label %merge78, !dbg !182

then92:                                           ; preds = %then83
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !186, !tbaa !12
  %ret_norm96 = load i64, ptr %ret_norm, align 8, !dbg !186, !tbaa !12
  %call97 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx95, i64 %ret_norm96), !dbg !186
  store i64 %call97, ptr %typed_ret, align 8, !dbg !186, !tbaa !12
  br label %merge94, !dbg !186

else93:                                           ; preds = %then83
  br label %merge94, !dbg !186

merge94:                                          ; preds = %else93, %then92
  %ifval98 = phi i64 [ %call97, %then92 ], [ 0, %else93 ], !dbg !186
  %typed_fn_ty = alloca i64, align 8, !dbg !187
  store i64 0, ptr %typed_fn_ty, align 8, !dbg !187, !tbaa !12
    #dbg_declare(ptr %typed_fn_ty, !144, !DIExpression(), !188)
  %gt99 = icmp sgt i64 %sub, 0, !dbg !187
  %gt.i64100 = zext i1 %gt99 to i64, !dbg !187
  %cond101 = trunc i64 %gt.i64100 to i1, !dbg !187
  br i1 %cond101, label %then102, label %else103, !dbg !187

then102:                                          ; preds = %merge94
  %typed_ret105 = load i64, ptr %typed_ret, align 8, !dbg !189, !tbaa !12
  %typed_params106 = load i64, ptr %typed_params, align 8, !dbg !189, !tbaa !12
  %call107 = call i64 @vela_make_fn_type_typed(i64 %typed_ret105, i64 %typed_params106, i64 0), !dbg !189
  store i64 %call107, ptr %typed_fn_ty, align 8, !dbg !189, !tbaa !12
  br label %merge104, !dbg !189

else103:                                          ; preds = %merge94
  %typed_ret108 = load i64, ptr %typed_ret, align 8, !dbg !182, !tbaa !12
  %call109 = call i64 @vela_make_fn_type_typed(i64 %typed_ret108, i64 0, i64 0), !dbg !182
  store i64 %call109, ptr %typed_fn_ty, align 8, !dbg !182, !tbaa !12
  br label %merge104, !dbg !182

merge104:                                         ; preds = %else103, %then102
  %ifval110 = phi i64 [ %call107, %then102 ], [ %call109, %else103 ], !dbg !182
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !182, !tbaa !12
  %name112 = load i64, ptr %name, align 8, !dbg !182, !tbaa !12
  %call113 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx111, i64 %name112), !dbg !182
  %eq114 = icmp eq i64 %call113, 0, !dbg !182
  %eq.i64115 = zext i1 %eq114 to i64, !dbg !182
  %cond116 = trunc i64 %eq.i64115 to i1, !dbg !182
  br i1 %cond116, label %then117, label %else118, !dbg !182

then117:                                          ; preds = %merge104
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !182, !tbaa !12
  %name121 = load i64, ptr %name, align 8, !dbg !182, !tbaa !12
  %typed_fn_ty122 = load i64, ptr %typed_fn_ty, align 8, !dbg !182, !tbaa !12
  %call123 = call i64 @CodegenCtx.register_fn_type(i64 %ctx120, i64 %name121, i64 %typed_fn_ty122), !dbg !182
  br label %merge119, !dbg !182

else118:                                          ; preds = %merge104
  br label %merge119, !dbg !182

merge119:                                         ; preds = %else118, %then117
  %ifval124 = phi i64 [ %call123, %then117 ], [ 0, %else118 ], !dbg !182
  br label %merge85, !dbg !182
}

define internal i64 @load_struct_record(i64 %0, i64 %1, i64 %2) !dbg !190 {
entry:
  %ctx = alloca i64, align 8, !dbg !183
  store i64 %0, ptr %ctx, align 8, !dbg !183
  %name = alloca i64, align 8, !dbg !183
  store i64 %1, ptr %name, align 8, !dbg !183
  %fields = alloca i64, align 8, !dbg !183
  store i64 %2, ptr %fields, align 8, !dbg !183
  %fields1 = load i64, ptr %fields, align 8, !dbg !198, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %fields1), !dbg !198
  %fc = alloca i64, align 8, !dbg !198
  store i64 %tlen, ptr %fc, align 8, !dbg !198
    #dbg_declare(ptr %fc, !192, !DIExpression(), !199)
  %lt = icmp slt i64 %tlen, 3, !dbg !198
  %lt.i64 = zext i1 %lt to i64, !dbg !198
  %cond = trunc i64 %lt.i64 to i1, !dbg !198
  br i1 %cond, label %then, label %else, !dbg !198

then:                                             ; preds = %entry
  ret i64 4, !dbg !200

else:                                             ; preds = %entry
  br label %merge, !dbg !200

merge:                                            ; preds = %else
  %fields2 = load i64, ptr %fields, align 8, !dbg !201, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %fields2, i64 2), !dbg !201
  %call = call i64 @parse_field_pair(i64 %tget), !dbg !201
  %first = alloca i64, align 8, !dbg !201
  store i64 %call, ptr %first, align 8, !dbg !201
    #dbg_declare(ptr %first, !193, !DIExpression(), !202)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !201
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !201
  %name3 = load i64, ptr %field, align 8, !dbg !201
  %call4 = call i64 @strlen(i64 %name3), !dbg !201
  %gt = icmp sgt i64 %call4, 0, !dbg !201
  %gt.i64 = zext i1 %gt to i64, !dbg !201
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !201
  br i1 %cond5, label %then6, label %else7, !dbg !201

then6:                                            ; preds = %merge
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !201, !tbaa !12
  %name10 = load i64, ptr %name, align 8, !dbg !201, !tbaa !12
  %s.ptr11 = inttoptr i64 %call to ptr, !dbg !201
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !201
  %name13 = load i64, ptr %field12, align 8, !dbg !201
  %call14 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx9, i64 %name10, i64 %name13), !dbg !201
  %ne = icmp ne i64 %call14, -1, !dbg !201
  %ne.i64 = zext i1 %ne to i64, !dbg !201
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !201
  br i1 %cond15, label %then16, label %else17, !dbg !201

else7:                                            ; preds = %merge
  br label %merge8, !dbg !203

merge8:                                           ; preds = %else7, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else7 ], !dbg !203
  %sub = sub i64 %tlen, 2, !dbg !204
  %field_count = alloca i64, align 8, !dbg !204
  store i64 %sub, ptr %field_count, align 8, !dbg !204
    #dbg_declare(ptr %field_count, !194, !DIExpression(), !205)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !204, !tbaa !12
  %name20 = load i64, ptr %name, align 8, !dbg !204, !tbaa !12
  %call21 = call i64 @CodegenCtx.register_struct_count(i64 %ctx19, i64 %name20, i64 %sub), !dbg !204
  %i = alloca i64, align 8, !dbg !206
  store i64 0, ptr %i, align 8, !dbg !206, !tbaa !12
    #dbg_declare(ptr %i, !195, !DIExpression(), !207)
  br label %while.cond, !dbg !208

then16:                                           ; preds = %then6
  ret i64 4, !dbg !203

else17:                                           ; preds = %then6
  br label %merge18, !dbg !203

merge18:                                          ; preds = %else17
  br label %merge8, !dbg !203

while.cond:                                       ; preds = %merge39, %merge8
  %i22 = load i64, ptr %i, align 8, !dbg !208, !tbaa !12
  %lt23 = icmp slt i64 %i22, %sub, !dbg !208
  %lt.i6424 = zext i1 %lt23 to i64, !dbg !208
  %cond25 = trunc i64 %lt.i6424 to i1, !dbg !208
  br i1 %cond25, label %while.body, label %while.end, !dbg !208

while.body:                                       ; preds = %while.cond
  %fields26 = load i64, ptr %fields, align 8, !dbg !209, !tbaa !12
  %i27 = load i64, ptr %i, align 8, !dbg !209, !tbaa !12
  %add = add i64 %i27, 2, !dbg !209
  %tget28 = call i64 @__typed_list_get_8(i64 %fields26, i64 %add), !dbg !209
  %call29 = call i64 @parse_field_pair(i64 %tget28), !dbg !209
  %pair = alloca i64, align 8, !dbg !209
  store i64 %call29, ptr %pair, align 8, !dbg !209
    #dbg_declare(ptr %pair, !196, !DIExpression(), !210)
  %s.ptr30 = inttoptr i64 %call29 to ptr, !dbg !209
  %field31 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !209
  %name32 = load i64, ptr %field31, align 8, !dbg !209
  %call33 = call i64 @strlen(i64 %name32), !dbg !209
  %gt34 = icmp sgt i64 %call33, 0, !dbg !209
  %gt.i6435 = zext i1 %gt34 to i64, !dbg !209
  %cond36 = trunc i64 %gt.i6435 to i1, !dbg !209
  br i1 %cond36, label %then37, label %else38, !dbg !209

while.end:                                        ; preds = %while.cond
  ret i64 2, !dbg !211

then37:                                           ; preds = %while.body
  %ftype = alloca i64, align 8, !dbg !212
  %s.ptr40 = inttoptr i64 %call29 to ptr, !dbg !212
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !212
  %type_str = load i64, ptr %field41, align 8, !dbg !212
  store i64 %type_str, ptr %ftype, align 8, !dbg !212, !tbaa !12
    #dbg_declare(ptr %ftype, !197, !DIExpression(), !213)
  %ftype42 = load i64, ptr %ftype, align 8, !dbg !212, !tbaa !12
  %streq = call i64 @str_eq(i64 %ftype42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !212
  %cond43 = trunc i64 %streq to i1, !dbg !212
  br i1 %cond43, label %then44, label %else45, !dbg !212

else38:                                           ; preds = %while.body
  br label %merge39, !dbg !214

merge39:                                          ; preds = %else38, %merge55
  %ifval76 = phi i64 [ %call75, %merge55 ], [ 0, %else38 ], !dbg !214
  %i77 = load i64, ptr %i, align 8, !dbg !215, !tbaa !12
  %add78 = add i64 %i77, 1, !dbg !215
  store i64 %add78, ptr %i, align 8, !dbg !215, !tbaa !12
  br label %while.cond, !dbg !215

then44:                                           ; preds = %then37
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %ftype, align 8, !dbg !216, !tbaa !12
  br label %merge46, !dbg !216

else45:                                           ; preds = %then37
  br label %merge46, !dbg !216

merge46:                                          ; preds = %else45, %then44
  %ifval47 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), %then44 ], [ 0, %else45 ], !dbg !216
  %ftype48 = load i64, ptr %ftype, align 8, !dbg !216, !tbaa !12
  %call49 = call i64 @strlen(i64 %ftype48), !dbg !216
  %gt50 = icmp sgt i64 %call49, 0, !dbg !216
  %gt.i6451 = zext i1 %gt50 to i64, !dbg !216
  %cond52 = trunc i64 %gt.i6451 to i1, !dbg !216
  br i1 %cond52, label %then53, label %else54, !dbg !216

then53:                                           ; preds = %merge46
  %ftype56 = load i64, ptr %ftype, align 8, !dbg !216, !tbaa !12
  %call57 = call i64 @byte_at(i64 %ftype56, i64 0), !dbg !216
  %eq = icmp eq i64 %call57, 38, !dbg !216
  %eq.i64 = zext i1 %eq to i64, !dbg !216
  %cond58 = trunc i64 %eq.i64 to i1, !dbg !216
  br i1 %cond58, label %then59, label %else60, !dbg !216

else54:                                           ; preds = %merge46
  br label %merge55, !dbg !214

merge55:                                          ; preds = %else54, %merge61
  %ifval67 = phi i64 [ %call66, %merge61 ], [ 0, %else54 ], !dbg !214
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !214, !tbaa !12
  %name69 = load i64, ptr %name, align 8, !dbg !214, !tbaa !12
  %s.ptr70 = inttoptr i64 %call29 to ptr, !dbg !214
  %field71 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr70, i32 0, i32 0, !dbg !214
  %name72 = load i64, ptr %field71, align 8, !dbg !214
  %i73 = load i64, ptr %i, align 8, !dbg !214, !tbaa !12
  %ftype74 = load i64, ptr %ftype, align 8, !dbg !214, !tbaa !12
  %call75 = call i64 @CodegenCtx.register_struct_field(i64 %ctx68, i64 %name69, i64 %name72, i64 %i73, i64 %ftype74), !dbg !214
  br label %merge39, !dbg !214

then59:                                           ; preds = %then53
  %ftype62 = load i64, ptr %ftype, align 8, !dbg !217, !tbaa !12
  %call63 = call i64 @strip_ref_prefix(i64 %ftype62), !dbg !217
  store i64 %call63, ptr %ftype, align 8, !dbg !217, !tbaa !12
  br label %merge61, !dbg !217

else60:                                           ; preds = %then53
  br label %merge61, !dbg !217

merge61:                                          ; preds = %else60, %then59
  %ifval64 = phi i64 [ %call63, %then59 ], [ 0, %else60 ], !dbg !217
  %ftype65 = load i64, ptr %ftype, align 8, !dbg !214, !tbaa !12
  %call66 = call i64 @normalize_generic(i64 %ftype65), !dbg !214
  store i64 %call66, ptr %ftype, align 8, !dbg !214, !tbaa !12
  br label %merge55, !dbg !214
}

define internal i64 @load_enum_record(i64 %0, i64 %1, i64 %2) !dbg !218 {
entry:
  %ctx = alloca i64, align 8, !dbg !224
  store i64 %0, ptr %ctx, align 8, !dbg !224
  %name = alloca i64, align 8, !dbg !224
  store i64 %1, ptr %name, align 8, !dbg !224
  %fields = alloca i64, align 8, !dbg !224
  store i64 %2, ptr %fields, align 8, !dbg !224
  %fields1 = load i64, ptr %fields, align 8, !dbg !229, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %fields1), !dbg !229
  %fc = alloca i64, align 8, !dbg !229
  store i64 %tlen, ptr %fc, align 8, !dbg !229
    #dbg_declare(ptr %fc, !220, !DIExpression(), !230)
  %lt = icmp slt i64 %tlen, 3, !dbg !229
  %lt.i64 = zext i1 %lt to i64, !dbg !229
  %cond = trunc i64 %lt.i64 to i1, !dbg !229
  br i1 %cond, label %then, label %else, !dbg !229

then:                                             ; preds = %entry
  ret i64 4, !dbg !231

else:                                             ; preds = %entry
  br label %merge, !dbg !231

merge:                                            ; preds = %else
  %fields2 = load i64, ptr %fields, align 8, !dbg !232, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %fields2, i64 2), !dbg !232
  %call = call i64 @parse_variant_pair(i64 %tget), !dbg !232
  %first = alloca i64, align 8, !dbg !232
  store i64 %call, ptr %first, align 8, !dbg !232
    #dbg_declare(ptr %first, !221, !DIExpression(), !233)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !232
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !232
  %name3 = load i64, ptr %field, align 8, !dbg !232
  %call4 = call i64 @strlen(i64 %name3), !dbg !232
  %gt = icmp sgt i64 %call4, 0, !dbg !232
  %gt.i64 = zext i1 %gt to i64, !dbg !232
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !232
  br i1 %cond5, label %then6, label %else7, !dbg !232

then6:                                            ; preds = %merge
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !12
  %name10 = load i64, ptr %name, align 8, !dbg !232, !tbaa !12
  %s.ptr11 = inttoptr i64 %call to ptr, !dbg !232
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !232
  %name13 = load i64, ptr %field12, align 8, !dbg !232
  %call14 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx9, i64 %name10, i64 %name13), !dbg !232
  %ne = icmp ne i64 %call14, -1, !dbg !232
  %ne.i64 = zext i1 %ne to i64, !dbg !232
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !232
  br i1 %cond15, label %then16, label %else17, !dbg !232

else7:                                            ; preds = %merge
  br label %merge8, !dbg !234

merge8:                                           ; preds = %else7, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else7 ], !dbg !234
  %i = alloca i64, align 8, !dbg !235
  store i64 0, ptr %i, align 8, !dbg !235, !tbaa !12
    #dbg_declare(ptr %i, !222, !DIExpression(), !236)
  br label %while.cond, !dbg !237

then16:                                           ; preds = %then6
  ret i64 4, !dbg !234

else17:                                           ; preds = %then6
  br label %merge18, !dbg !234

merge18:                                          ; preds = %else17
  br label %merge8, !dbg !234

while.cond:                                       ; preds = %merge37, %merge8
  %i19 = load i64, ptr %i, align 8, !dbg !237, !tbaa !12
  %add = add i64 %i19, 2, !dbg !237
  %lt20 = icmp slt i64 %add, %tlen, !dbg !237
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !237
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !237
  br i1 %cond22, label %while.body, label %while.end, !dbg !237

while.body:                                       ; preds = %while.cond
  %fields23 = load i64, ptr %fields, align 8, !dbg !238, !tbaa !12
  %i24 = load i64, ptr %i, align 8, !dbg !238, !tbaa !12
  %add25 = add i64 %i24, 2, !dbg !238
  %tget26 = call i64 @__typed_list_get_8(i64 %fields23, i64 %add25), !dbg !238
  %call27 = call i64 @parse_variant_pair(i64 %tget26), !dbg !238
  %pair = alloca i64, align 8, !dbg !238
  store i64 %call27, ptr %pair, align 8, !dbg !238
    #dbg_declare(ptr %pair, !223, !DIExpression(), !239)
  %s.ptr28 = inttoptr i64 %call27 to ptr, !dbg !238
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !238
  %name30 = load i64, ptr %field29, align 8, !dbg !238
  %call31 = call i64 @strlen(i64 %name30), !dbg !238
  %gt32 = icmp sgt i64 %call31, 0, !dbg !238
  %gt.i6433 = zext i1 %gt32 to i64, !dbg !238
  %cond34 = trunc i64 %gt.i6433 to i1, !dbg !238
  br i1 %cond34, label %then35, label %else36, !dbg !238

while.end:                                        ; preds = %while.cond
  ret i64 3, !dbg !240

then35:                                           ; preds = %while.body
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !238, !tbaa !12
  %name39 = load i64, ptr %name, align 8, !dbg !238, !tbaa !12
  %s.ptr40 = inttoptr i64 %call27 to ptr, !dbg !238
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !238
  %name42 = load i64, ptr %field41, align 8, !dbg !238
  %s.ptr43 = inttoptr i64 %call27 to ptr, !dbg !238
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !238
  %tag = load i64, ptr %field44, align 8, !dbg !238
  %s.ptr45 = inttoptr i64 %call27 to ptr, !dbg !238
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !238
  %payload = load i64, ptr %field46, align 8, !dbg !238
  %call47 = call i64 @CodegenCtx.register_enum_tag(i64 %ctx38, i64 %name39, i64 %name42, i64 %tag, i64 %payload), !dbg !238
  br label %merge37, !dbg !238

else36:                                           ; preds = %while.body
  br label %merge37, !dbg !238

merge37:                                          ; preds = %else36, %then35
  %ifval48 = phi i64 [ %call47, %then35 ], [ 0, %else36 ], !dbg !238
  %i49 = load i64, ptr %i, align 8, !dbg !241, !tbaa !12
  %add50 = add i64 %i49, 1, !dbg !241
  store i64 %add50, ptr %i, align 8, !dbg !241, !tbaa !12
  br label %while.cond, !dbg !241
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal i64 @normalize_type_name(i64 %0) !dbg !146 {
entry:
  %name = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %name, align 8, !dbg !125
  %name1 = load i64, ptr %name, align 8, !dbg !242, !tbaa !12
  %call = call i64 @strlen(i64 %name1), !dbg !242
  %nlen = alloca i64, align 8, !dbg !242
  store i64 %call, ptr %nlen, align 8, !dbg !242
    #dbg_declare(ptr %nlen, !148, !DIExpression(), !243)
  %eq = icmp eq i64 %call, 0, !dbg !242
  %eq.i64 = zext i1 %eq to i64, !dbg !242
  %cond = trunc i64 %eq.i64 to i1, !dbg !242
  br i1 %cond, label %then, label %else, !dbg !242

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !244

else:                                             ; preds = %entry
  br label %merge, !dbg !244

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !244, !tbaa !12
  %call3 = call i64 @byte_at(i64 %name2, i64 0), !dbg !244
  %eq4 = icmp eq i64 %call3, 38, !dbg !244
  %eq.i645 = zext i1 %eq4 to i64, !dbg !244
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !244
  br i1 %cond6, label %then7, label %else8, !dbg !244

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !245

else8:                                            ; preds = %merge
  br label %merge9, !dbg !245

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !246
  store i64 0, ptr %i, align 8, !dbg !246, !tbaa !12
    #dbg_declare(ptr %i, !149, !DIExpression(), !247)
  br label %while.cond, !dbg !248

while.cond:                                       ; preds = %merge20, %merge9
  %i10 = load i64, ptr %i, align 8, !dbg !248, !tbaa !12
  %lt = icmp slt i64 %i10, %call, !dbg !248
  %lt.i64 = zext i1 %lt to i64, !dbg !248
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !248
  br i1 %cond11, label %while.body, label %while.end, !dbg !248

while.body:                                       ; preds = %while.cond
  %name12 = load i64, ptr %name, align 8, !dbg !248, !tbaa !12
  %i13 = load i64, ptr %i, align 8, !dbg !248, !tbaa !12
  %call14 = call i64 @byte_at(i64 %name12, i64 %i13), !dbg !248
  %eq15 = icmp eq i64 %call14, 60, !dbg !248
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !248
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !248
  br i1 %cond17, label %then18, label %else19, !dbg !248

while.end:                                        ; preds = %while.cond
  %name25 = load i64, ptr %name, align 8, !dbg !145, !tbaa !12
  ret i64 %name25, !dbg !145

then18:                                           ; preds = %while.body
  %name21 = load i64, ptr %name, align 8, !dbg !249, !tbaa !12
  %i22 = load i64, ptr %i, align 8, !dbg !249, !tbaa !12
  %call23 = call i64 @slice(i64 %name21, i64 0, i64 %i22), !dbg !249
  ret i64 %call23, !dbg !249

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !249

merge20:                                          ; preds = %else19
  %i24 = load i64, ptr %i, align 8, !dbg !250, !tbaa !12
  %add = add i64 %i24, 1, !dbg !250
  store i64 %add, ptr %i, align 8, !dbg !250, !tbaa !12
  br label %while.cond, !dbg !250
}

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

declare i64 @__typed_list_len(i64)

declare i64 @CodegenCtx.resolve_vela_to_llvm_type(i64, i64)

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

declare i64 @CodegenCtx.register_fn_type(i64, i64, i64)

define internal i64 @parse_field_pair(i64 %0) !dbg !251 {
entry:
  %s = alloca i64, align 8, !dbg !240
  store i64 %0, ptr %s, align 8, !dbg !240
  %s1 = load i64, ptr %s, align 8, !dbg !259, !tbaa !12
  %call = call i64 @strlen(i64 %s1), !dbg !259
  %slen = alloca i64, align 8, !dbg !259
  store i64 %call, ptr %slen, align 8, !dbg !259
    #dbg_declare(ptr %slen, !253, !DIExpression(), !260)
  %colon = alloca i64, align 8, !dbg !261
  store i64 0, ptr %colon, align 8, !dbg !261, !tbaa !12
    #dbg_declare(ptr %colon, !254, !DIExpression(), !262)
  %found = alloca i64, align 8, !dbg !263
  store i64 0, ptr %found, align 8, !dbg !263, !tbaa !12
    #dbg_declare(ptr %found, !255, !DIExpression(), !264)
  %i = alloca i64, align 8, !dbg !265
  store i64 0, ptr %i, align 8, !dbg !265, !tbaa !12
    #dbg_declare(ptr %i, !256, !DIExpression(), !266)
  br label %while.cond, !dbg !267

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !267, !tbaa !12
  %lt = icmp slt i64 %i2, %call, !dbg !267
  %lt.i64 = zext i1 %lt to i64, !dbg !267
  %cond = trunc i64 %lt.i64 to i1, !dbg !267
  br i1 %cond, label %while.body, label %while.end, !dbg !267

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !267, !tbaa !12
  %i4 = load i64, ptr %i, align 8, !dbg !267, !tbaa !12
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !267
  %eq = icmp eq i64 %call5, 58, !dbg !267
  %eq.i64 = zext i1 %eq to i64, !dbg !267
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !267
  br i1 %cond6, label %then, label %else, !dbg !267

while.end:                                        ; preds = %while.cond
  %found9 = load i64, ptr %found, align 8, !dbg !268, !tbaa !12
  %not.cmp = icmp eq i64 %found9, 0, !dbg !268
  %not = zext i1 %not.cmp to i64, !dbg !268
  %cond10 = trunc i64 %not to i1, !dbg !268
  br i1 %cond10, label %then11, label %else12, !dbg !268

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !269, !tbaa !12
  store i64 %i7, ptr %colon, align 8, !dbg !269, !tbaa !12
  store i64 1, ptr %found, align 8, !dbg !270, !tbaa !12
  store i64 %call, ptr %i, align 8, !dbg !271, !tbaa !12
  br label %merge, !dbg !271

else:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !268, !tbaa !12
  %add = add i64 %i8, 1, !dbg !268
  store i64 %add, ptr %i, align 8, !dbg !268, !tbaa !12
  br label %merge, !dbg !268

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ %add, %else ], !dbg !268
  br label %while.cond, !dbg !268

then11:                                           ; preds = %while.end
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !272
  %s14 = load i64, ptr %s, align 8, !dbg !272, !tbaa !12
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !272
  store i64 %s14, ptr %field, align 8, !dbg !272
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !272
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field15, align 8, !dbg !272
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !272
  ret i64 %struct.i64, !dbg !272

else12:                                           ; preds = %while.end
  br label %merge13, !dbg !272

merge13:                                          ; preds = %else12
  %s16 = load i64, ptr %s, align 8, !dbg !273, !tbaa !12
  %colon17 = load i64, ptr %colon, align 8, !dbg !273, !tbaa !12
  %call18 = call i64 @slice(i64 %s16, i64 0, i64 %colon17), !dbg !273
  %fname = alloca i64, align 8, !dbg !273
  store i64 %call18, ptr %fname, align 8, !dbg !273
    #dbg_declare(ptr %fname, !257, !DIExpression(), !274)
  %ftype = alloca i64, align 8, !dbg !275
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %ftype, align 8, !dbg !275, !tbaa !12
    #dbg_declare(ptr %ftype, !258, !DIExpression(), !276)
  %colon19 = load i64, ptr %colon, align 8, !dbg !275, !tbaa !12
  %add20 = add i64 %colon19, 1, !dbg !275
  %lt21 = icmp slt i64 %add20, %call, !dbg !275
  %lt.i6422 = zext i1 %lt21 to i64, !dbg !275
  %cond23 = trunc i64 %lt.i6422 to i1, !dbg !275
  br i1 %cond23, label %then24, label %else25, !dbg !275

then24:                                           ; preds = %merge13
  %s27 = load i64, ptr %s, align 8, !dbg !277, !tbaa !12
  %colon28 = load i64, ptr %colon, align 8, !dbg !277, !tbaa !12
  %add29 = add i64 %colon28, 1, !dbg !277
  %call30 = call i64 @slice(i64 %s27, i64 %add29, i64 %call), !dbg !277
  store i64 %call30, ptr %ftype, align 8, !dbg !277, !tbaa !12
  br label %merge26, !dbg !277

else25:                                           ; preds = %merge13
  br label %merge26, !dbg !277

merge26:                                          ; preds = %else25, %then24
  %ifval31 = phi i64 [ %call30, %then24 ], [ 0, %else25 ], !dbg !277
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !278
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !278
  store i64 %call18, ptr %field33, align 8, !dbg !278
  %ftype34 = load i64, ptr %ftype, align 8, !dbg !278, !tbaa !12
  %field35 = getelementptr inbounds nuw { i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !278
  store i64 %ftype34, ptr %field35, align 8, !dbg !278
  %struct.i6436 = ptrtoint ptr %struct32 to i64, !dbg !278
  ret i64 %struct.i6436, !dbg !278
}

declare i64 @CodegenCtx.lookup_struct_field_index(i64, i64, i64)

declare i64 @CodegenCtx.register_struct_count(i64, i64, i64)

define internal i64 @strip_ref_prefix(i64 %0) !dbg !279 {
entry:
  %s = alloca i64, align 8, !dbg !211
  store i64 %0, ptr %s, align 8, !dbg !211
  %s1 = load i64, ptr %s, align 8, !dbg !283, !tbaa !12
  %call = call i64 @strlen(i64 %s1), !dbg !283
  %slen = alloca i64, align 8, !dbg !283
  store i64 %call, ptr %slen, align 8, !dbg !283
    #dbg_declare(ptr %slen, !281, !DIExpression(), !284)
  %eq = icmp eq i64 %call, 0, !dbg !283
  %eq.i64 = zext i1 %eq to i64, !dbg !283
  %cond = trunc i64 %eq.i64 to i1, !dbg !283
  br i1 %cond, label %then, label %else, !dbg !283

then:                                             ; preds = %entry
  %s2 = load i64, ptr %s, align 8, !dbg !285, !tbaa !12
  ret i64 %s2, !dbg !285

else:                                             ; preds = %entry
  br label %merge, !dbg !285

merge:                                            ; preds = %else
  %s3 = load i64, ptr %s, align 8, !dbg !285, !tbaa !12
  %call4 = call i64 @byte_at(i64 %s3, i64 0), !dbg !285
  %ne = icmp ne i64 %call4, 38, !dbg !285
  %ne.i64 = zext i1 %ne to i64, !dbg !285
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !285
  br i1 %cond5, label %then6, label %else7, !dbg !285

then6:                                            ; preds = %merge
  %s9 = load i64, ptr %s, align 8, !dbg !286, !tbaa !12
  ret i64 %s9, !dbg !286

else7:                                            ; preds = %merge
  br label %merge8, !dbg !286

merge8:                                           ; preds = %else7
  %start = alloca i64, align 8, !dbg !287
  store i64 1, ptr %start, align 8, !dbg !287, !tbaa !12
    #dbg_declare(ptr %start, !282, !DIExpression(), !288)
  %start10 = load i64, ptr %start, align 8, !dbg !287, !tbaa !12
  %add = add i64 %start10, 4, !dbg !287
  %le = icmp sle i64 %add, %call, !dbg !287
  %le.i64 = zext i1 %le to i64, !dbg !287
  %cond11 = trunc i64 %le.i64 to i1, !dbg !287
  br i1 %cond11, label %then12, label %else13, !dbg !287

then12:                                           ; preds = %merge8
  %s15 = load i64, ptr %s, align 8, !dbg !287, !tbaa !12
  %start16 = load i64, ptr %start, align 8, !dbg !287, !tbaa !12
  %call17 = call i64 @byte_at(i64 %s15, i64 %start16), !dbg !287
  %eq18 = icmp eq i64 %call17, 109, !dbg !287
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !287
  %and.l = trunc i64 %eq.i6419 to i1, !dbg !287
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !287

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !289

merge14:                                          ; preds = %else13, %merge51
  %ifval54 = phi i64 [ %ifval, %merge51 ], [ 0, %else13 ], !dbg !289
  %s55 = load i64, ptr %s, align 8, !dbg !290, !tbaa !12
  %start56 = load i64, ptr %start, align 8, !dbg !290, !tbaa !12
  %call57 = call i64 @slice(i64 %s55, i64 %start56, i64 %call), !dbg !290
  ret i64 %call57, !dbg !290

and.rhs:                                          ; preds = %then12
  %s20 = load i64, ptr %s, align 8, !dbg !287, !tbaa !12
  %start21 = load i64, ptr %start, align 8, !dbg !287, !tbaa !12
  %add22 = add i64 %start21, 1, !dbg !287
  %call23 = call i64 @byte_at(i64 %s20, i64 %add22), !dbg !287
  %eq24 = icmp eq i64 %call23, 117, !dbg !287
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !287
  %and.r = trunc i64 %eq.i6425 to i1, !dbg !287
  br label %and.merge, !dbg !287

and.merge:                                        ; preds = %and.rhs, %then12
  %and = phi i64 [ 0, %then12 ], [ %eq.i6425, %and.rhs ], !dbg !287
  %and.l26 = trunc i64 %and to i1, !dbg !287
  br i1 %and.l26, label %and.rhs27, label %and.merge28, !dbg !287

and.rhs27:                                        ; preds = %and.merge
  %s29 = load i64, ptr %s, align 8, !dbg !287, !tbaa !12
  %start30 = load i64, ptr %start, align 8, !dbg !287, !tbaa !12
  %add31 = add i64 %start30, 2, !dbg !287
  %call32 = call i64 @byte_at(i64 %s29, i64 %add31), !dbg !287
  %eq33 = icmp eq i64 %call32, 116, !dbg !287
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !287
  %and.r35 = trunc i64 %eq.i6434 to i1, !dbg !287
  br label %and.merge28, !dbg !287

and.merge28:                                      ; preds = %and.rhs27, %and.merge
  %and36 = phi i64 [ 0, %and.merge ], [ %eq.i6434, %and.rhs27 ], !dbg !287
  %and.l37 = trunc i64 %and36 to i1, !dbg !287
  br i1 %and.l37, label %and.rhs38, label %and.merge39, !dbg !287

and.rhs38:                                        ; preds = %and.merge28
  %s40 = load i64, ptr %s, align 8, !dbg !287, !tbaa !12
  %start41 = load i64, ptr %start, align 8, !dbg !287, !tbaa !12
  %add42 = add i64 %start41, 3, !dbg !287
  %call43 = call i64 @byte_at(i64 %s40, i64 %add42), !dbg !287
  %eq44 = icmp eq i64 %call43, 32, !dbg !287
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !287
  %and.r46 = trunc i64 %eq.i6445 to i1, !dbg !287
  br label %and.merge39, !dbg !287

and.merge39:                                      ; preds = %and.rhs38, %and.merge28
  %and47 = phi i64 [ 0, %and.merge28 ], [ %eq.i6445, %and.rhs38 ], !dbg !287
  %cond48 = trunc i64 %and47 to i1, !dbg !287
  br i1 %cond48, label %then49, label %else50, !dbg !287

then49:                                           ; preds = %and.merge39
  %start52 = load i64, ptr %start, align 8, !dbg !289, !tbaa !12
  %add53 = add i64 %start52, 4, !dbg !289
  store i64 %add53, ptr %start, align 8, !dbg !289, !tbaa !12
  br label %merge51, !dbg !289

else50:                                           ; preds = %and.merge39
  br label %merge51, !dbg !289

merge51:                                          ; preds = %else50, %then49
  %ifval = phi i64 [ %add53, %then49 ], [ 0, %else50 ], !dbg !289
  br label %merge14, !dbg !289
}

define internal i64 @normalize_generic(i64 %0) !dbg !225 {
entry:
  %s = alloca i64, align 8, !dbg !290
  store i64 %0, ptr %s, align 8, !dbg !290
  %s1 = load i64, ptr %s, align 8, !dbg !291, !tbaa !12
  %call = call i64 @strlen(i64 %s1), !dbg !291
  %slen = alloca i64, align 8, !dbg !291
  store i64 %call, ptr %slen, align 8, !dbg !291
    #dbg_declare(ptr %slen, !227, !DIExpression(), !292)
  %i = alloca i64, align 8, !dbg !293
  store i64 0, ptr %i, align 8, !dbg !293, !tbaa !12
    #dbg_declare(ptr %i, !228, !DIExpression(), !294)
  br label %while.cond, !dbg !295

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !295, !tbaa !12
  %lt = icmp slt i64 %i2, %call, !dbg !295
  %lt.i64 = zext i1 %lt to i64, !dbg !295
  %cond = trunc i64 %lt.i64 to i1, !dbg !295
  br i1 %cond, label %while.body, label %while.end, !dbg !295

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !295, !tbaa !12
  %i4 = load i64, ptr %i, align 8, !dbg !295, !tbaa !12
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !295
  %eq = icmp eq i64 %call5, 60, !dbg !295
  %eq.i64 = zext i1 %eq to i64, !dbg !295
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !295
  br i1 %cond6, label %then, label %else, !dbg !295

while.end:                                        ; preds = %while.cond
  %s11 = load i64, ptr %s, align 8, !dbg !224, !tbaa !12
  ret i64 %s11, !dbg !224

then:                                             ; preds = %while.body
  %s7 = load i64, ptr %s, align 8, !dbg !296, !tbaa !12
  %i8 = load i64, ptr %i, align 8, !dbg !296, !tbaa !12
  %call9 = call i64 @slice(i64 %s7, i64 0, i64 %i8), !dbg !296
  ret i64 %call9, !dbg !296

else:                                             ; preds = %while.body
  br label %merge, !dbg !296

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !297, !tbaa !12
  %add = add i64 %i10, 1, !dbg !297
  store i64 %add, ptr %i, align 8, !dbg !297, !tbaa !12
  br label %while.cond, !dbg !297
}

declare i64 @CodegenCtx.register_struct_field(i64, i64, i64, i64, i64)

define internal i64 @parse_variant_pair(i64 %0) !dbg !298 {
entry:
  %s = alloca i64, align 8, !dbg !278
  store i64 %0, ptr %s, align 8, !dbg !278
  %s1 = load i64, ptr %s, align 8, !dbg !310, !tbaa !12
  %call = call i64 @strlen(i64 %s1), !dbg !310
  %slen = alloca i64, align 8, !dbg !310
  store i64 %call, ptr %slen, align 8, !dbg !310
    #dbg_declare(ptr %slen, !300, !DIExpression(), !311)
  %eq = alloca i64, align 8, !dbg !312
  store i64 0, ptr %eq, align 8, !dbg !312, !tbaa !12
    #dbg_declare(ptr %eq, !301, !DIExpression(), !313)
  %found = alloca i64, align 8, !dbg !314
  store i64 0, ptr %found, align 8, !dbg !314, !tbaa !12
    #dbg_declare(ptr %found, !302, !DIExpression(), !315)
  %i = alloca i64, align 8, !dbg !316
  store i64 0, ptr %i, align 8, !dbg !316, !tbaa !12
    #dbg_declare(ptr %i, !303, !DIExpression(), !317)
  br label %while.cond, !dbg !318

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !318, !tbaa !12
  %lt = icmp slt i64 %i2, %call, !dbg !318
  %lt.i64 = zext i1 %lt to i64, !dbg !318
  %cond = trunc i64 %lt.i64 to i1, !dbg !318
  br i1 %cond, label %while.body, label %while.end, !dbg !318

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !318, !tbaa !12
  %i4 = load i64, ptr %i, align 8, !dbg !318, !tbaa !12
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !318
  %eq6 = icmp eq i64 %call5, 61, !dbg !318
  %eq.i64 = zext i1 %eq6 to i64, !dbg !318
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !318
  br i1 %cond7, label %then, label %else, !dbg !318

while.end:                                        ; preds = %while.cond
  %found10 = load i64, ptr %found, align 8, !dbg !319, !tbaa !12
  %not.cmp = icmp eq i64 %found10, 0, !dbg !319
  %not = zext i1 %not.cmp to i64, !dbg !319
  %cond11 = trunc i64 %not to i1, !dbg !319
  br i1 %cond11, label %then12, label %else13, !dbg !319

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !320, !tbaa !12
  store i64 %i8, ptr %eq, align 8, !dbg !320, !tbaa !12
  store i64 1, ptr %found, align 8, !dbg !321, !tbaa !12
  store i64 %call, ptr %i, align 8, !dbg !322, !tbaa !12
  br label %merge, !dbg !322

else:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !319, !tbaa !12
  %add = add i64 %i9, 1, !dbg !319
  store i64 %add, ptr %i, align 8, !dbg !319, !tbaa !12
  br label %merge, !dbg !319

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ %add, %else ], !dbg !319
  br label %while.cond, !dbg !319

then12:                                           ; preds = %while.end
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !323
  %s15 = load i64, ptr %s, align 8, !dbg !323, !tbaa !12
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !323
  store i64 %s15, ptr %field, align 8, !dbg !323
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !323
  store i64 0, ptr %field16, align 8, !dbg !323
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !323
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !323
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !323
  ret i64 %struct.i64, !dbg !323

else13:                                           ; preds = %while.end
  br label %merge14, !dbg !323

merge14:                                          ; preds = %else13
  %s18 = load i64, ptr %s, align 8, !dbg !324, !tbaa !12
  %eq19 = load i64, ptr %eq, align 8, !dbg !324, !tbaa !12
  %call20 = call i64 @slice(i64 %s18, i64 0, i64 %eq19), !dbg !324
  %vname = alloca i64, align 8, !dbg !324
  store i64 %call20, ptr %vname, align 8, !dbg !324
    #dbg_declare(ptr %vname, !304, !DIExpression(), !325)
  %tag = alloca i64, align 8, !dbg !326
  store i64 0, ptr %tag, align 8, !dbg !326, !tbaa !12
    #dbg_declare(ptr %tag, !305, !DIExpression(), !327)
  %payload = alloca i64, align 8, !dbg !328
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %payload, align 8, !dbg !328, !tbaa !12
    #dbg_declare(ptr %payload, !306, !DIExpression(), !329)
  %eq21 = load i64, ptr %eq, align 8, !dbg !328, !tbaa !12
  %add22 = add i64 %eq21, 1, !dbg !328
  %lt23 = icmp slt i64 %add22, %call, !dbg !328
  %lt.i6424 = zext i1 %lt23 to i64, !dbg !328
  %cond25 = trunc i64 %lt.i6424 to i1, !dbg !328
  br i1 %cond25, label %then26, label %else27, !dbg !328

then26:                                           ; preds = %merge14
  %at_pos = alloca i64, align 8, !dbg !330
  %eq29 = load i64, ptr %eq, align 8, !dbg !330, !tbaa !12
  %add30 = add i64 %eq29, 1, !dbg !330
  store i64 %add30, ptr %at_pos, align 8, !dbg !330, !tbaa !12
    #dbg_declare(ptr %at_pos, !307, !DIExpression(), !331)
  %at_found = alloca i64, align 8, !dbg !332
  store i64 0, ptr %at_found, align 8, !dbg !332, !tbaa !12
    #dbg_declare(ptr %at_found, !308, !DIExpression(), !333)
  %j = alloca i64, align 8, !dbg !334
  %eq31 = load i64, ptr %eq, align 8, !dbg !334, !tbaa !12
  %add32 = add i64 %eq31, 1, !dbg !334
  store i64 %add32, ptr %j, align 8, !dbg !334, !tbaa !12
    #dbg_declare(ptr %j, !309, !DIExpression(), !335)
  br label %while.cond33, !dbg !336

else27:                                           ; preds = %merge14
  br label %merge28, !dbg !337

merge28:                                          ; preds = %else27, %merge57
  %ifval83 = phi i64 [ %ifval82, %merge57 ], [ 0, %else27 ], !dbg !337
  %struct84 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !338
  %field85 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct84, i32 0, i32 0, !dbg !338
  store i64 %call20, ptr %field85, align 8, !dbg !338
  %tag86 = load i64, ptr %tag, align 8, !dbg !338, !tbaa !12
  %field87 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct84, i32 0, i32 1, !dbg !338
  store i64 %tag86, ptr %field87, align 8, !dbg !338
  %payload88 = load i64, ptr %payload, align 8, !dbg !338, !tbaa !12
  %field89 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct84, i32 0, i32 2, !dbg !338
  store i64 %payload88, ptr %field89, align 8, !dbg !338
  %struct.i6490 = ptrtoint ptr %struct84 to i64, !dbg !338
  ret i64 %struct.i6490, !dbg !338

while.cond33:                                     ; preds = %merge48, %then26
  %j36 = load i64, ptr %j, align 8, !dbg !336, !tbaa !12
  %lt37 = icmp slt i64 %j36, %call, !dbg !336
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !336
  %cond39 = trunc i64 %lt.i6438 to i1, !dbg !336
  br i1 %cond39, label %while.body34, label %while.end35, !dbg !336

while.body34:                                     ; preds = %while.cond33
  %s40 = load i64, ptr %s, align 8, !dbg !336, !tbaa !12
  %j41 = load i64, ptr %j, align 8, !dbg !336, !tbaa !12
  %call42 = call i64 @byte_at(i64 %s40, i64 %j41), !dbg !336
  %eq43 = icmp eq i64 %call42, 64, !dbg !336
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !336
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !336
  br i1 %cond45, label %then46, label %else47, !dbg !336

while.end35:                                      ; preds = %while.cond33
  %at_found53 = load i64, ptr %at_found, align 8, !dbg !339, !tbaa !12
  %cond54 = trunc i64 %at_found53 to i1, !dbg !339
  br i1 %cond54, label %then55, label %else56, !dbg !339

then46:                                           ; preds = %while.body34
  %j49 = load i64, ptr %j, align 8, !dbg !340, !tbaa !12
  store i64 %j49, ptr %at_pos, align 8, !dbg !340, !tbaa !12
  store i64 1, ptr %at_found, align 8, !dbg !341, !tbaa !12
  store i64 %call, ptr %j, align 8, !dbg !342, !tbaa !12
  br label %merge48, !dbg !342

else47:                                           ; preds = %while.body34
  %j50 = load i64, ptr %j, align 8, !dbg !339, !tbaa !12
  %add51 = add i64 %j50, 1, !dbg !339
  store i64 %add51, ptr %j, align 8, !dbg !339, !tbaa !12
  br label %merge48, !dbg !339

merge48:                                          ; preds = %else47, %then46
  %ifval52 = phi i64 [ %call, %then46 ], [ %add51, %else47 ], !dbg !339
  br label %while.cond33, !dbg !339

then55:                                           ; preds = %while.end35
  %s58 = load i64, ptr %s, align 8, !dbg !343, !tbaa !12
  %eq59 = load i64, ptr %eq, align 8, !dbg !343, !tbaa !12
  %add60 = add i64 %eq59, 1, !dbg !343
  %at_pos61 = load i64, ptr %at_pos, align 8, !dbg !343, !tbaa !12
  %call62 = call i64 @slice(i64 %s58, i64 %add60, i64 %at_pos61), !dbg !343
  %call63 = call i64 @parse_u64_str(i64 %call62), !dbg !343
  store i64 %call63, ptr %tag, align 8, !dbg !343, !tbaa !12
  %at_pos64 = load i64, ptr %at_pos, align 8, !dbg !343, !tbaa !12
  %add65 = add i64 %at_pos64, 1, !dbg !343
  %lt66 = icmp slt i64 %add65, %call, !dbg !343
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !343
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !343
  br i1 %cond68, label %then69, label %else70, !dbg !343

else56:                                           ; preds = %while.end35
  %s77 = load i64, ptr %s, align 8, !dbg !337, !tbaa !12
  %eq78 = load i64, ptr %eq, align 8, !dbg !337, !tbaa !12
  %add79 = add i64 %eq78, 1, !dbg !337
  %call80 = call i64 @slice(i64 %s77, i64 %add79, i64 %call), !dbg !337
  %call81 = call i64 @parse_u64_str(i64 %call80), !dbg !337
  store i64 %call81, ptr %tag, align 8, !dbg !337, !tbaa !12
  br label %merge57, !dbg !337

merge57:                                          ; preds = %else56, %merge71
  %ifval82 = phi i64 [ %ifval76, %merge71 ], [ %call81, %else56 ], !dbg !337
  br label %merge28, !dbg !337

then69:                                           ; preds = %then55
  %s72 = load i64, ptr %s, align 8, !dbg !344, !tbaa !12
  %at_pos73 = load i64, ptr %at_pos, align 8, !dbg !344, !tbaa !12
  %add74 = add i64 %at_pos73, 1, !dbg !344
  %call75 = call i64 @slice(i64 %s72, i64 %add74, i64 %call), !dbg !344
  store i64 %call75, ptr %payload, align 8, !dbg !344, !tbaa !12
  br label %merge71, !dbg !344

else70:                                           ; preds = %then55
  br label %merge71, !dbg !344

merge71:                                          ; preds = %else70, %then69
  %ifval76 = phi i64 [ %call75, %then69 ], [ 0, %else70 ], !dbg !344
  br label %merge57, !dbg !344
}

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @CodegenCtx.register_enum_tag(i64, i64, i64, i64, i64)

define i64 @FieldPair.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !240
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !240
  %name = load i64, ptr %f.ptr, align 8, !dbg !240
  ret i64 %name, !dbg !240
}

define i64 @FieldPair.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !240
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !240
  store i64 %1, ptr %f.ptr, align 8, !dbg !240
  ret i64 0, !dbg !240
}

define i64 @FieldPair.__field_get_type_str(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !240
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !240
  %type_str = load i64, ptr %f.ptr, align 8, !dbg !240
  ret i64 %type_str, !dbg !240
}

define i64 @FieldPair.__field_set_type_str(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !240
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !240
  store i64 %1, ptr %f.ptr, align 8, !dbg !240
  ret i64 0, !dbg !240
}

declare noalias ptr @malloc(i32)

define i64 @VariantPair.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !278
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !278
  %name = load i64, ptr %f.ptr, align 8, !dbg !278
  ret i64 %name, !dbg !278
}

define i64 @VariantPair.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !278
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !278
  store i64 %1, ptr %f.ptr, align 8, !dbg !278
  ret i64 0, !dbg !278
}

define i64 @VariantPair.__field_get_tag(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !278
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !278
  %tag = load i64, ptr %f.ptr, align 8, !dbg !278
  ret i64 %tag, !dbg !278
}

define i64 @VariantPair.__field_set_tag(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !278
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !278
  store i64 %1, ptr %f.ptr, align 8, !dbg !278
  ret i64 0, !dbg !278
}

define i64 @VariantPair.__field_get_payload(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !278
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !278
  %payload = load i64, ptr %f.ptr, align 8, !dbg !278
  ret i64 %payload, !dbg !278
}

define i64 @VariantPair.__field_set_payload(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !278
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !278
  store i64 %1, ptr %f.ptr, align 8, !dbg !278
  ret i64 0, !dbg !278
}

define internal i64 @parse_u64_str(i64 %0) !dbg !345 {
entry:
  %s = alloca i64, align 8, !dbg !338
  store i64 %0, ptr %s, align 8, !dbg !338
  %n = alloca i64, align 8, !dbg !351
  store i64 0, ptr %n, align 8, !dbg !351, !tbaa !12
    #dbg_declare(ptr %n, !347, !DIExpression(), !352)
  %i = alloca i64, align 8, !dbg !353
  store i64 0, ptr %i, align 8, !dbg !353, !tbaa !12
    #dbg_declare(ptr %i, !348, !DIExpression(), !354)
  %s1 = load i64, ptr %s, align 8, !dbg !355, !tbaa !12
  %call = call i64 @strlen(i64 %s1), !dbg !355
  %slen = alloca i64, align 8, !dbg !355
  store i64 %call, ptr %slen, align 8, !dbg !355
    #dbg_declare(ptr %slen, !349, !DIExpression(), !356)
  br label %while.cond, !dbg !357

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !357, !tbaa !12
  %lt = icmp slt i64 %i2, %call, !dbg !357
  %lt.i64 = zext i1 %lt to i64, !dbg !357
  %cond = trunc i64 %lt.i64 to i1, !dbg !357
  br i1 %cond, label %while.body, label %while.end, !dbg !357

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !358, !tbaa !12
  %i4 = load i64, ptr %i, align 8, !dbg !358, !tbaa !12
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !358
  %b = alloca i64, align 8, !dbg !358
  store i64 %call5, ptr %b, align 8, !dbg !358
    #dbg_declare(ptr %b, !350, !DIExpression(), !359)
  %lt6 = icmp slt i64 %call5, 48, !dbg !358
  %lt.i647 = zext i1 %lt6 to i64, !dbg !358
  %or.l = trunc i64 %lt.i647 to i1, !dbg !358
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !358

while.end:                                        ; preds = %while.cond
  %n13 = load i64, ptr %n, align 8, !dbg !360, !tbaa !12
  ret i64 %n13, !dbg !360

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %call5, 57, !dbg !358
  %gt.i64 = zext i1 %gt to i64, !dbg !358
  br label %or.merge, !dbg !358

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !358
  %cond8 = trunc i64 %or to i1, !dbg !358
  br i1 %cond8, label %then, label %else, !dbg !358

then:                                             ; preds = %or.merge
  %n9 = load i64, ptr %n, align 8, !dbg !361, !tbaa !12
  ret i64 %n9, !dbg !361

else:                                             ; preds = %or.merge
  br label %merge, !dbg !361

merge:                                            ; preds = %else
  %n10 = load i64, ptr %n, align 8, !dbg !362, !tbaa !12
  %mul = mul i64 %n10, 10, !dbg !362
  %sub = sub i64 %call5, 48, !dbg !362
  %add = add i64 %mul, %sub, !dbg !362
  store i64 %add, ptr %n, align 8, !dbg !362, !tbaa !12
  %i11 = load i64, ptr %i, align 8, !dbg !363, !tbaa !12
  %add12 = add i64 %i11, 1, !dbg !363
  store i64 %add12, ptr %i, align 8, !dbg !363, !tbaa !12
  br label %while.cond, !dbg !363
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/manifest_meta.vl", directory: ".")
!2 = distinct !DISubprogram(name: "read_dep_meta_file", linkageName: "read_dep_meta_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "fd", scope: !2, file: !1, line: 59, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "size", scope: !2, file: !1, line: 65, type: !7)
!9 = !DILocalVariable(name: "buf", scope: !2, file: !1, line: 71, type: !7)
!10 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 76, type: !7)
!11 = !DILocation(line: 59, column: 5, scope: !2)
!12 = !{!13, !13, i64 0}
!13 = !{!"vela_i64", !14, i64 0}
!14 = !{!"omnipotent_char", !15, i64 0}
!15 = !{!"Vela TBAA"}
!16 = !DILocation(line: 59, scope: !2)
!17 = !DILocation(line: 63, column: 9, scope: !2)
!18 = !DILocation(line: 65, column: 5, scope: !2)
!19 = !DILocation(line: 65, scope: !2)
!20 = !DILocation(line: 69, column: 9, scope: !2)
!21 = !DILocation(line: 71, column: 5, scope: !2)
!22 = !DILocation(line: 71, scope: !2)
!23 = !DILocation(line: 74, column: 9, scope: !2)
!24 = !DILocation(line: 76, column: 5, scope: !2)
!25 = !DILocation(line: 76, scope: !2)
!26 = !DILocation(line: 81, column: 16, scope: !2)
!27 = !DILocation(line: 79, column: 9, scope: !2)
!28 = !DILocation(line: 82, column: 5, scope: !2)
!29 = distinct !DISubprogram(name: "load_vlmeta", linkageName: "load_vlmeta", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41}
!31 = !DILocalVariable(name: "clen", scope: !29, file: !1, line: 92, type: !7)
!32 = !DILocalVariable(name: "loaded_fn", scope: !29, file: !1, line: 95, type: !7)
!33 = !DILocalVariable(name: "loaded_struct", scope: !29, file: !1, line: 96, type: !7)
!34 = !DILocalVariable(name: "loaded_enum", scope: !29, file: !1, line: 97, type: !7)
!35 = !DILocalVariable(name: "skipped", scope: !29, file: !1, line: 98, type: !7)
!36 = !DILocalVariable(name: "line_start", scope: !29, file: !1, line: 100, type: !7)
!37 = !DILocalVariable(name: "pos", scope: !29, file: !1, line: 101, type: !7)
!38 = !DILocalVariable(name: "is_nl", scope: !29, file: !1, line: 103, type: !7)
!39 = !DILocalVariable(name: "at_end", scope: !29, file: !1, line: 109, type: !7)
!40 = !DILocalVariable(name: "line", scope: !29, file: !1, line: 112, type: !7)
!41 = !DILocalVariable(name: "r", scope: !29, file: !1, line: 113, type: !7)
!42 = !DILocation(line: 92, column: 5, scope: !29)
!43 = !DILocation(line: 92, scope: !29)
!44 = !DILocation(line: 93, column: 20, scope: !29)
!45 = !DILocation(line: 95, column: 5, scope: !29)
!46 = !DILocation(line: 95, scope: !29)
!47 = !DILocation(line: 96, column: 5, scope: !29)
!48 = !DILocation(line: 96, scope: !29)
!49 = !DILocation(line: 97, column: 5, scope: !29)
!50 = !DILocation(line: 97, scope: !29)
!51 = !DILocation(line: 98, column: 5, scope: !29)
!52 = !DILocation(line: 98, scope: !29)
!53 = !DILocation(line: 100, column: 5, scope: !29)
!54 = !DILocation(line: 100, scope: !29)
!55 = !DILocation(line: 101, column: 5, scope: !29)
!56 = !DILocation(line: 101, scope: !29)
!57 = !DILocation(line: 102, column: 5, scope: !29)
!58 = !DILocation(line: 103, column: 9, scope: !29)
!59 = !DILocation(line: 103, scope: !29)
!60 = !DILocation(line: 121, column: 13, scope: !29)
!61 = !DILocation(line: 106, column: 23, scope: !29)
!62 = !DILocation(line: 109, column: 9, scope: !29)
!63 = !DILocation(line: 109, scope: !29)
!64 = !DILocation(line: 119, column: 24, scope: !29)
!65 = !DILocation(line: 112, column: 17, scope: !29)
!66 = !DILocation(line: 112, scope: !29)
!67 = !DILocation(line: 113, column: 17, scope: !29)
!68 = !DILocation(line: 113, scope: !29)
!69 = !DILocation(line: 117, column: 37, scope: !29)
!70 = !DILocation(line: 114, column: 39, scope: !29)
!71 = !DILocation(line: 115, column: 43, scope: !29)
!72 = !DILocation(line: 116, column: 41, scope: !29)
!73 = distinct !DISubprogram(name: "parse_vlmeta_line", linkageName: "parse_vlmeta_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76, !77, !78, !79, !80}
!75 = !DILocalVariable(name: "llen", scope: !73, file: !1, line: 142, type: !7)
!76 = !DILocalVariable(name: "line", scope: !73, file: !1, line: 146, type: !7)
!77 = !DILocalVariable(name: "fields", scope: !73, file: !1, line: 155, type: !7)
!78 = !DILocalVariable(name: "fc", scope: !73, file: !1, line: 156, type: !7)
!79 = !DILocalVariable(name: "kind", scope: !73, file: !1, line: 158, type: !7)
!80 = !DILocalVariable(name: "name", scope: !73, file: !1, line: 159, type: !7)
!81 = !DILocation(line: 142, column: 5, scope: !73)
!82 = !DILocation(line: 142, scope: !73)
!83 = !DILocation(line: 143, column: 20, scope: !73)
!84 = !DILocation(line: 144, column: 35, scope: !73)
!85 = !DILocation(line: 146, column: 5, scope: !73)
!86 = !DILocation(line: 146, scope: !73)
!87 = !DILocation(line: 151, column: 28, scope: !73)
!88 = !DILocation(line: 155, column: 5, scope: !73)
!89 = !DILocation(line: 155, scope: !73)
!90 = !DILocation(line: 156, column: 5, scope: !73)
!91 = !DILocation(line: 156, scope: !73)
!92 = !DILocation(line: 149, column: 18, scope: !73)
!93 = !DILocation(line: 150, column: 18, scope: !73)
!94 = !DILocation(line: 157, column: 17, scope: !73)
!95 = !DILocation(line: 158, column: 5, scope: !73)
!96 = !DILocation(line: 158, scope: !73)
!97 = !DILocation(line: 159, column: 5, scope: !73)
!98 = !DILocation(line: 159, scope: !73)
!99 = !DILocation(line: 160, column: 28, scope: !73)
!100 = !DILocation(line: 164, column: 9, scope: !73)
!101 = !DILocation(line: 163, column: 21, scope: !73)
!102 = !{!103, !103, i64 0}
!103 = !{!"vela_ptr", !14, i64 0}
!104 = !DILocation(line: 167, column: 9, scope: !73)
!105 = !DILocation(line: 170, column: 9, scope: !73)
!106 = !DILocation(line: 172, column: 5, scope: !73)
!107 = distinct !DISubprogram(name: "split_tabs", linkageName: "split_tabs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110, !111, !112, !113}
!109 = !DILocalVariable(name: "fields", scope: !107, file: !1, line: 177, type: !7)
!110 = !DILocalVariable(name: "fstart", scope: !107, file: !1, line: 178, type: !7)
!111 = !DILocalVariable(name: "i", scope: !107, file: !1, line: 179, type: !7)
!112 = !DILocalVariable(name: "at_end", scope: !107, file: !1, line: 181, type: !7)
!113 = !DILocalVariable(name: "is_tab", scope: !107, file: !1, line: 182, type: !7)
!114 = !DILocation(line: 177, column: 5, scope: !107)
!115 = !DILocation(line: 177, scope: !107)
!116 = !DILocation(line: 178, column: 5, scope: !107)
!117 = !DILocation(line: 178, scope: !107)
!118 = !DILocation(line: 179, column: 5, scope: !107)
!119 = !DILocation(line: 179, scope: !107)
!120 = !DILocation(line: 180, column: 5, scope: !107)
!121 = !DILocation(line: 181, column: 9, scope: !107)
!122 = !DILocation(line: 181, scope: !107)
!123 = !DILocation(line: 182, column: 9, scope: !107)
!124 = !DILocation(line: 182, scope: !107)
!125 = !DILocation(line: 198, column: 5, scope: !107)
!126 = !DILocation(line: 185, column: 24, scope: !107)
!127 = !DILocation(line: 194, column: 20, scope: !107)
!128 = !DILocation(line: 196, column: 11, scope: !107)
!129 = distinct !DISubprogram(name: "load_fn_record", linkageName: "load_fn_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144}
!131 = !DILocalVariable(name: "existing", scope: !129, file: !1, line: 236, type: !7)
!132 = !DILocalVariable(name: "ret_raw", scope: !129, file: !1, line: 239, type: !7)
!133 = !DILocalVariable(name: "ret_norm", scope: !129, file: !1, line: 242, type: !7)
!134 = !DILocalVariable(name: "ret_unresolved", scope: !129, file: !1, line: 243, type: !7)
!135 = !DILocalVariable(name: "fc", scope: !129, file: !1, line: 261, type: !7)
!136 = !DILocalVariable(name: "param_count", scope: !129, file: !1, line: 262, type: !7)
!137 = !DILocalVariable(name: "typed_params", scope: !129, file: !1, line: 263, type: !7)
!138 = !DILocalVariable(name: "any_unresolved", scope: !129, file: !1, line: 264, type: !7)
!139 = !DILocalVariable(name: "pi", scope: !129, file: !1, line: 265, type: !7)
!140 = !DILocalVariable(name: "ptype_raw", scope: !129, file: !1, line: 267, type: !7)
!141 = !DILocalVariable(name: "ptype", scope: !129, file: !1, line: 268, type: !7)
!142 = !DILocalVariable(name: "key", scope: !129, file: !1, line: 275, type: !7)
!143 = !DILocalVariable(name: "typed_ret", scope: !129, file: !1, line: 287, type: !7)
!144 = !DILocalVariable(name: "typed_fn_ty", scope: !129, file: !1, line: 291, type: !7)
!145 = !DILocation(line: 224, column: 5, scope: !146)
!146 = distinct !DISubprogram(name: "normalize_type_name", linkageName: "normalize_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149}
!148 = !DILocalVariable(name: "nlen", scope: !146, file: !1, line: 211, type: !7)
!149 = !DILocalVariable(name: "i", scope: !146, file: !1, line: 217, type: !7)
!150 = !DILocation(line: 236, column: 5, scope: !129)
!151 = !DILocation(line: 236, scope: !129)
!152 = !DILocation(line: 237, column: 31, scope: !129)
!153 = !DILocation(line: 239, column: 5, scope: !129)
!154 = !DILocation(line: 239, scope: !129)
!155 = !DILocation(line: 240, column: 31, scope: !129)
!156 = !DILocation(line: 242, column: 5, scope: !129)
!157 = !DILocation(line: 242, scope: !129)
!158 = !DILocation(line: 243, column: 5, scope: !129)
!159 = !DILocation(line: 243, scope: !129)
!160 = !DILocation(line: 245, column: 18, scope: !129)
!161 = !DILocation(line: 247, column: 24, scope: !129)
!162 = !DILocation(line: 261, column: 5, scope: !129)
!163 = !DILocation(line: 261, scope: !129)
!164 = !DILocation(line: 262, column: 5, scope: !129)
!165 = !DILocation(line: 262, scope: !129)
!166 = !DILocation(line: 263, column: 5, scope: !129)
!167 = !DILocation(line: 263, scope: !129)
!168 = !DILocation(line: 264, column: 5, scope: !129)
!169 = !DILocation(line: 264, scope: !129)
!170 = !DILocation(line: 265, column: 5, scope: !129)
!171 = !DILocation(line: 265, scope: !129)
!172 = !DILocation(line: 266, column: 5, scope: !129)
!173 = !DILocation(line: 267, column: 9, scope: !129)
!174 = !DILocation(line: 267, scope: !129)
!175 = !DILocation(line: 268, column: 9, scope: !129)
!176 = !DILocation(line: 268, scope: !129)
!177 = !DILocation(line: 281, column: 12, scope: !129)
!178 = !DILocation(line: 270, column: 19, scope: !129)
!179 = !DILocation(line: 272, column: 28, scope: !129)
!180 = !DILocation(line: 275, column: 13, scope: !129)
!181 = !DILocation(line: 275, scope: !129)
!182 = !DILocation(line: 295, column: 33, scope: !129)
!183 = !DILocation(line: 304, column: 5, scope: !129)
!184 = !DILocation(line: 287, column: 17, scope: !129)
!185 = !DILocation(line: 287, scope: !129)
!186 = !DILocation(line: 289, column: 31, scope: !129)
!187 = !DILocation(line: 291, column: 17, scope: !129)
!188 = !DILocation(line: 291, scope: !129)
!189 = !DILocation(line: 293, column: 33, scope: !129)
!190 = distinct !DISubprogram(name: "load_struct_record", linkageName: "load_struct_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192, !193, !194, !195, !196, !197}
!192 = !DILocalVariable(name: "fc", scope: !190, file: !1, line: 309, type: !7)
!193 = !DILocalVariable(name: "first", scope: !190, file: !1, line: 312, type: !7)
!194 = !DILocalVariable(name: "field_count", scope: !190, file: !1, line: 318, type: !7)
!195 = !DILocalVariable(name: "i", scope: !190, file: !1, line: 320, type: !7)
!196 = !DILocalVariable(name: "pair", scope: !190, file: !1, line: 322, type: !7)
!197 = !DILocalVariable(name: "ftype", scope: !190, file: !1, line: 324, type: !7)
!198 = !DILocation(line: 309, column: 5, scope: !190)
!199 = !DILocation(line: 309, scope: !190)
!200 = !DILocation(line: 310, column: 17, scope: !190)
!201 = !DILocation(line: 312, column: 5, scope: !190)
!202 = !DILocation(line: 312, scope: !190)
!203 = !DILocation(line: 315, column: 13, scope: !190)
!204 = !DILocation(line: 318, column: 5, scope: !190)
!205 = !DILocation(line: 318, scope: !190)
!206 = !DILocation(line: 320, column: 5, scope: !190)
!207 = !DILocation(line: 320, scope: !190)
!208 = !DILocation(line: 321, column: 5, scope: !190)
!209 = !DILocation(line: 322, column: 9, scope: !190)
!210 = !DILocation(line: 322, scope: !190)
!211 = !DILocation(line: 342, column: 5, scope: !190)
!212 = !DILocation(line: 324, column: 13, scope: !190)
!213 = !DILocation(line: 324, scope: !190)
!214 = !DILocation(line: 336, column: 23, scope: !190)
!215 = !DILocation(line: 340, column: 11, scope: !190)
!216 = !DILocation(line: 325, column: 48, scope: !190)
!217 = !DILocation(line: 334, column: 27, scope: !190)
!218 = distinct !DISubprogram(name: "load_enum_record", linkageName: "load_enum_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221, !222, !223}
!220 = !DILocalVariable(name: "fc", scope: !218, file: !1, line: 374, type: !7)
!221 = !DILocalVariable(name: "first", scope: !218, file: !1, line: 377, type: !7)
!222 = !DILocalVariable(name: "i", scope: !218, file: !1, line: 383, type: !7)
!223 = !DILocalVariable(name: "pair", scope: !218, file: !1, line: 385, type: !7)
!224 = !DILocation(line: 369, column: 5, scope: !225)
!225 = distinct !DISubprogram(name: "normalize_generic", linkageName: "normalize_generic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !226)
!226 = !{!227, !228}
!227 = !DILocalVariable(name: "slen", scope: !225, file: !1, line: 361, type: !7)
!228 = !DILocalVariable(name: "i", scope: !225, file: !1, line: 362, type: !7)
!229 = !DILocation(line: 374, column: 5, scope: !218)
!230 = !DILocation(line: 374, scope: !218)
!231 = !DILocation(line: 375, column: 17, scope: !218)
!232 = !DILocation(line: 377, column: 5, scope: !218)
!233 = !DILocation(line: 377, scope: !218)
!234 = !DILocation(line: 380, column: 13, scope: !218)
!235 = !DILocation(line: 383, column: 5, scope: !218)
!236 = !DILocation(line: 383, scope: !218)
!237 = !DILocation(line: 384, column: 5, scope: !218)
!238 = !DILocation(line: 385, column: 9, scope: !218)
!239 = !DILocation(line: 385, scope: !218)
!240 = !DILocation(line: 393, column: 5, scope: !218)
!241 = !DILocation(line: 391, column: 11, scope: !218)
!242 = !DILocation(line: 211, column: 5, scope: !146)
!243 = !DILocation(line: 211, scope: !146)
!244 = !DILocation(line: 212, column: 20, scope: !146)
!245 = !DILocation(line: 215, column: 32, scope: !146)
!246 = !DILocation(line: 217, column: 5, scope: !146)
!247 = !DILocation(line: 217, scope: !146)
!248 = !DILocation(line: 218, column: 5, scope: !146)
!249 = !DILocation(line: 220, column: 13, scope: !146)
!250 = !DILocation(line: 222, column: 11, scope: !146)
!251 = distinct !DISubprogram(name: "parse_field_pair", linkageName: "parse_field_pair", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !252)
!252 = !{!253, !254, !255, !256, !257, !258}
!253 = !DILocalVariable(name: "slen", scope: !251, file: !1, line: 406, type: !7)
!254 = !DILocalVariable(name: "colon", scope: !251, file: !1, line: 407, type: !7)
!255 = !DILocalVariable(name: "found", scope: !251, file: !1, line: 408, type: !7)
!256 = !DILocalVariable(name: "i", scope: !251, file: !1, line: 409, type: !7)
!257 = !DILocalVariable(name: "fname", scope: !251, file: !1, line: 422, type: !7)
!258 = !DILocalVariable(name: "ftype", scope: !251, file: !1, line: 423, type: !7)
!259 = !DILocation(line: 406, column: 5, scope: !251)
!260 = !DILocation(line: 406, scope: !251)
!261 = !DILocation(line: 407, column: 5, scope: !251)
!262 = !DILocation(line: 407, scope: !251)
!263 = !DILocation(line: 408, column: 5, scope: !251)
!264 = !DILocation(line: 408, scope: !251)
!265 = !DILocation(line: 409, column: 5, scope: !251)
!266 = !DILocation(line: 409, scope: !251)
!267 = !DILocation(line: 410, column: 5, scope: !251)
!268 = !DILocation(line: 416, column: 15, scope: !251)
!269 = !DILocation(line: 412, column: 19, scope: !251)
!270 = !DILocation(line: 413, column: 19, scope: !251)
!271 = !DILocation(line: 414, column: 15, scope: !251)
!272 = !DILocation(line: 420, column: 9, scope: !251)
!273 = !DILocation(line: 422, column: 5, scope: !251)
!274 = !DILocation(line: 422, scope: !251)
!275 = !DILocation(line: 423, column: 5, scope: !251)
!276 = !DILocation(line: 423, scope: !251)
!277 = !DILocation(line: 425, column: 15, scope: !251)
!278 = !DILocation(line: 427, column: 5, scope: !251)
!279 = distinct !DISubprogram(name: "strip_ref_prefix", linkageName: "strip_ref_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !280)
!280 = !{!281, !282}
!281 = !DILocalVariable(name: "slen", scope: !279, file: !1, line: 346, type: !7)
!282 = !DILocalVariable(name: "start", scope: !279, file: !1, line: 350, type: !7)
!283 = !DILocation(line: 346, column: 5, scope: !279)
!284 = !DILocation(line: 346, scope: !279)
!285 = !DILocation(line: 347, column: 20, scope: !279)
!286 = !DILocation(line: 348, column: 29, scope: !279)
!287 = !DILocation(line: 350, column: 5, scope: !279)
!288 = !DILocation(line: 350, scope: !279)
!289 = !DILocation(line: 354, column: 19, scope: !279)
!290 = !DILocation(line: 357, column: 5, scope: !279)
!291 = !DILocation(line: 361, column: 5, scope: !225)
!292 = !DILocation(line: 361, scope: !225)
!293 = !DILocation(line: 362, column: 5, scope: !225)
!294 = !DILocation(line: 362, scope: !225)
!295 = !DILocation(line: 363, column: 5, scope: !225)
!296 = !DILocation(line: 365, column: 13, scope: !225)
!297 = !DILocation(line: 367, column: 11, scope: !225)
!298 = distinct !DISubprogram(name: "parse_variant_pair", linkageName: "parse_variant_pair", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !299)
!299 = !{!300, !301, !302, !303, !304, !305, !306, !307, !308, !309}
!300 = !DILocalVariable(name: "slen", scope: !298, file: !1, line: 437, type: !7)
!301 = !DILocalVariable(name: "eq", scope: !298, file: !1, line: 438, type: !7)
!302 = !DILocalVariable(name: "found", scope: !298, file: !1, line: 439, type: !7)
!303 = !DILocalVariable(name: "i", scope: !298, file: !1, line: 440, type: !7)
!304 = !DILocalVariable(name: "vname", scope: !298, file: !1, line: 453, type: !7)
!305 = !DILocalVariable(name: "tag", scope: !298, file: !1, line: 454, type: !7)
!306 = !DILocalVariable(name: "payload", scope: !298, file: !1, line: 455, type: !7)
!307 = !DILocalVariable(name: "at_pos", scope: !298, file: !1, line: 459, type: !7)
!308 = !DILocalVariable(name: "at_found", scope: !298, file: !1, line: 460, type: !7)
!309 = !DILocalVariable(name: "j", scope: !298, file: !1, line: 461, type: !7)
!310 = !DILocation(line: 437, column: 5, scope: !298)
!311 = !DILocation(line: 437, scope: !298)
!312 = !DILocation(line: 438, column: 5, scope: !298)
!313 = !DILocation(line: 438, scope: !298)
!314 = !DILocation(line: 439, column: 5, scope: !298)
!315 = !DILocation(line: 439, scope: !298)
!316 = !DILocation(line: 440, column: 5, scope: !298)
!317 = !DILocation(line: 440, scope: !298)
!318 = !DILocation(line: 441, column: 5, scope: !298)
!319 = !DILocation(line: 447, column: 15, scope: !298)
!320 = !DILocation(line: 443, column: 16, scope: !298)
!321 = !DILocation(line: 444, column: 19, scope: !298)
!322 = !DILocation(line: 445, column: 15, scope: !298)
!323 = !DILocation(line: 451, column: 9, scope: !298)
!324 = !DILocation(line: 453, column: 5, scope: !298)
!325 = !DILocation(line: 453, scope: !298)
!326 = !DILocation(line: 454, column: 5, scope: !298)
!327 = !DILocation(line: 454, scope: !298)
!328 = !DILocation(line: 455, column: 5, scope: !298)
!329 = !DILocation(line: 455, scope: !298)
!330 = !DILocation(line: 459, column: 9, scope: !298)
!331 = !DILocation(line: 459, scope: !298)
!332 = !DILocation(line: 460, column: 9, scope: !298)
!333 = !DILocation(line: 460, scope: !298)
!334 = !DILocation(line: 461, column: 9, scope: !298)
!335 = !DILocation(line: 461, scope: !298)
!336 = !DILocation(line: 462, column: 9, scope: !298)
!337 = !DILocation(line: 477, column: 17, scope: !298)
!338 = !DILocation(line: 480, column: 5, scope: !298)
!339 = !DILocation(line: 468, column: 19, scope: !298)
!340 = !DILocation(line: 464, column: 24, scope: !298)
!341 = !DILocation(line: 465, column: 26, scope: !298)
!342 = !DILocation(line: 466, column: 19, scope: !298)
!343 = !DILocation(line: 472, column: 17, scope: !298)
!344 = !DILocation(line: 474, column: 25, scope: !298)
!345 = distinct !DISubprogram(name: "parse_u64_str", linkageName: "parse_u64_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !346)
!346 = !{!347, !348, !349, !350}
!347 = !DILocalVariable(name: "n", scope: !345, file: !1, line: 484, type: !7)
!348 = !DILocalVariable(name: "i", scope: !345, file: !1, line: 485, type: !7)
!349 = !DILocalVariable(name: "slen", scope: !345, file: !1, line: 486, type: !7)
!350 = !DILocalVariable(name: "b", scope: !345, file: !1, line: 488, type: !7)
!351 = !DILocation(line: 484, column: 5, scope: !345)
!352 = !DILocation(line: 484, scope: !345)
!353 = !DILocation(line: 485, column: 5, scope: !345)
!354 = !DILocation(line: 485, scope: !345)
!355 = !DILocation(line: 486, column: 5, scope: !345)
!356 = !DILocation(line: 486, scope: !345)
!357 = !DILocation(line: 487, column: 5, scope: !345)
!358 = !DILocation(line: 488, column: 9, scope: !345)
!359 = !DILocation(line: 488, scope: !345)
!360 = !DILocation(line: 495, column: 5, scope: !345)
!361 = !DILocation(line: 490, column: 13, scope: !345)
!362 = !DILocation(line: 492, column: 11, scope: !345)
!363 = !DILocation(line: 493, column: 11, scope: !345)
