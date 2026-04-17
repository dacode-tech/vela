; ModuleID = 'bootstrap/stage2/src/tools/configure/configure_tui.vl'
source_filename = "bootstrap/stage2/src/tools/configure/configure_tui.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"[7m\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"[1m\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"[32m\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"[2m\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"[0m\00" }>
@.vstr.5 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"Vela Configuration\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" > \00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"   \00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"[X] \00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"[ ] \00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" *\00" }>
@.vstr.13 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"  [modified]\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [63 x i8] }> <{ i64 62, [63 x i8] c"  Up/Down: navigate  Space: toggle  s: save  q: quit  r: reset\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"[31m\00" }>
@.vstr.19 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"  Required by: \00" }>
@.vstr.20 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c" (disabled anyway)\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"[0m\00" }>
@.vstr.22 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c".velaconfig\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"[32m\00" }>
@.vstr.24 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"  Saved to .velaconfig\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"[0m\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"[31m\00" }>
@.vstr.27 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"  Save failed!\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"[0m\00" }>
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

declare void @print(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @strlen(ptr)

declare void @tui_enter_raw_mode()

declare void @tui_exit_raw_mode()

declare i64 @tui_read_key()

declare ptr @tui_esc_str()

declare void @tui_clear_screen()

declare void @tui_move_cursor(i64, i64)

declare void @tui_hide_cursor()

declare void @tui_show_cursor()

declare i64 @conf_get_count()

declare i64 @conf_get_cursor()

declare void @conf_set_cursor(i64)

declare i1 @conf_is_dirty()

declare void @conf_set_dirty(i1)

declare ptr @conf_get_name(i64)

declare ptr @conf_get_desc(i64)

declare i64 @conf_get_enabled(i64)

declare i64 @conf_get_default(i64)

declare void @conf_set_enabled(i64, i64)

declare void @conf_reset_all_defaults()

declare void @conf_resolve_deps(i64)

declare ptr @conf_check_required_by(i64)

declare i64 @conf_save_config(ptr)

define internal ptr @scat(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %r.nat = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define void @conf_render() !dbg !6 {
entry:
  %call = call ptr @tui_esc_str(), !dbg !27
  %r.nat = ptrtoint ptr %call to i64, !dbg !27
  %esc = alloca i64, align 8, !dbg !27
  store i64 %r.nat, ptr %esc, align 8, !dbg !27
    #dbg_declare(ptr %esc, !8, !DIExpression(), !28)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !29
  %call1 = call ptr @scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !29
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !29
  %rev = alloca i64, align 8, !dbg !29
  store i64 %r.nat2, ptr %rev, align 8, !dbg !29
    #dbg_declare(ptr %rev, !10, !DIExpression(), !30)
  %a.ptr3 = inttoptr i64 %r.nat to ptr, !dbg !31
  %call4 = call ptr @scat(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !31
  %r.nat5 = ptrtoint ptr %call4 to i64, !dbg !31
  %bold = alloca i64, align 8, !dbg !31
  store i64 %r.nat5, ptr %bold, align 8, !dbg !31
    #dbg_declare(ptr %bold, !11, !DIExpression(), !32)
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !33
  %call7 = call ptr @scat(ptr %a.ptr6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !33
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !33
  %green = alloca i64, align 8, !dbg !33
  store i64 %r.nat8, ptr %green, align 8, !dbg !33
    #dbg_declare(ptr %green, !12, !DIExpression(), !34)
  %a.ptr9 = inttoptr i64 %r.nat to ptr, !dbg !35
  %call10 = call ptr @scat(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !35
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !35
  %dim = alloca i64, align 8, !dbg !35
  store i64 %r.nat11, ptr %dim, align 8, !dbg !35
    #dbg_declare(ptr %dim, !13, !DIExpression(), !36)
  %a.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !37
  %call13 = call ptr @scat(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !37
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !37
  %reset = alloca i64, align 8, !dbg !37
  store i64 %r.nat14, ptr %reset, align 8, !dbg !37
    #dbg_declare(ptr %reset, !14, !DIExpression(), !38)
  %call15 = call i64 @conf_get_count(), !dbg !39
  %count = alloca i64, align 8, !dbg !39
  store i64 %call15, ptr %count, align 8, !dbg !39
    #dbg_declare(ptr %count, !15, !DIExpression(), !40)
  %call16 = call i64 @conf_get_cursor(), !dbg !41
  %cur = alloca i64, align 8, !dbg !41
  store i64 %call16, ptr %cur, align 8, !dbg !41
    #dbg_declare(ptr %cur, !16, !DIExpression(), !42)
  call void @tui_clear_screen(), !dbg !41
  call void @tui_move_cursor(i64 1, i64 1), !dbg !41
  %a.ptr17 = inttoptr i64 %r.nat5 to ptr, !dbg !41
  call void @print(ptr %a.ptr17), !dbg !41
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !41
  %a.ptr18 = inttoptr i64 %r.nat14 to ptr, !dbg !41
  call void @println(ptr %a.ptr18), !dbg !41
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !41
  %i = alloca i64, align 8, !dbg !43
  store i64 0, ptr %i, align 8, !dbg !43
    #dbg_declare(ptr %i, !17, !DIExpression(), !44)
  br label %while.cond, !dbg !45

while.cond:                                       ; preds = %merge85, %entry
  %i19 = load i64, ptr %i, align 8, !dbg !45
  %lt = icmp slt i64 %i19, %call15, !dbg !45
  %lt.i64 = zext i1 %lt to i64, !dbg !45
  %cond = trunc i64 %lt.i64 to i1, !dbg !45
  br i1 %cond, label %while.body, label %while.end, !dbg !45

while.body:                                       ; preds = %while.cond
  %i20 = load i64, ptr %i, align 8, !dbg !46
  %add = add i64 %i20, 3, !dbg !46
  %row = alloca i64, align 8, !dbg !46
  store i64 %add, ptr %row, align 8, !dbg !46
    #dbg_declare(ptr %row, !18, !DIExpression(), !47)
  call void @tui_move_cursor(i64 %add, i64 1), !dbg !46
  %i21 = load i64, ptr %i, align 8, !dbg !48
  %eq = icmp eq i64 %i21, %call16, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %is_cur = alloca i64, align 8, !dbg !48
  store i64 %eq.i64, ptr %is_cur, align 8, !dbg !48
    #dbg_declare(ptr %is_cur, !19, !DIExpression(), !49)
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond22, label %then, label %else, !dbg !48

while.end:                                        ; preds = %while.cond
  %add90 = add i64 %call15, 4, !dbg !50
  %status_row = alloca i64, align 8, !dbg !50
  store i64 %add90, ptr %status_row, align 8, !dbg !50
    #dbg_declare(ptr %status_row, !26, !DIExpression(), !51)
  call void @tui_move_cursor(i64 %add90, i64 1), !dbg !50
  %call91 = call i1 @conf_is_dirty(), !dbg !50
  %p.nat = zext i1 %call91 to i64, !dbg !50
  %cond92 = trunc i64 %p.nat to i1, !dbg !50
  br i1 %cond92, label %then93, label %else94, !dbg !50

then:                                             ; preds = %while.body
  %a.ptr23 = inttoptr i64 %r.nat2 to ptr, !dbg !48
  call void @print(ptr %a.ptr23), !dbg !48
  br label %merge, !dbg !48

else:                                             ; preds = %while.body
  br label %merge, !dbg !48

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !48
  %i24 = load i64, ptr %i, align 8, !dbg !52
  %call25 = call i64 @conf_get_enabled(i64 %i24), !dbg !52
  %ne = icmp ne i64 %call25, 0, !dbg !52
  %ne.i64 = zext i1 %ne to i64, !dbg !52
  %enabled = alloca i64, align 8, !dbg !52
  store i64 %ne.i64, ptr %enabled, align 8, !dbg !52
    #dbg_declare(ptr %enabled, !20, !DIExpression(), !53)
  %i26 = load i64, ptr %i, align 8, !dbg !54
  %call27 = call i64 @conf_get_enabled(i64 %i26), !dbg !54
  %i28 = load i64, ptr %i, align 8, !dbg !54
  %call29 = call i64 @conf_get_default(i64 %i28), !dbg !54
  %eq30 = icmp eq i64 %call27, %call29, !dbg !54
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !54
  %is_default = alloca i64, align 8, !dbg !54
  store i64 %eq.i6431, ptr %is_default, align 8, !dbg !54
    #dbg_declare(ptr %is_default, !21, !DIExpression(), !55)
  %cond32 = trunc i64 %eq.i64 to i1, !dbg !54
  br i1 %cond32, label %then33, label %else34, !dbg !54

then33:                                           ; preds = %merge
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !54
  br label %merge35, !dbg !54

else34:                                           ; preds = %merge
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !54
  br label %merge35, !dbg !54

merge35:                                          ; preds = %else34, %then33
  %ifval36 = phi i64 [ 0, %then33 ], [ 0, %else34 ], !dbg !54
  %cond37 = trunc i64 %ne.i64 to i1, !dbg !54
  br i1 %cond37, label %then38, label %else39, !dbg !54

then38:                                           ; preds = %merge35
  %a.ptr41 = inttoptr i64 %r.nat8 to ptr, !dbg !54
  call void @print(ptr %a.ptr41), !dbg !54
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !54
  br label %merge40, !dbg !54

else39:                                           ; preds = %merge35
  %a.ptr42 = inttoptr i64 %r.nat11 to ptr, !dbg !54
  call void @print(ptr %a.ptr42), !dbg !54
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !54
  br label %merge40, !dbg !54

merge40:                                          ; preds = %else39, %then38
  %ifval43 = phi i64 [ 0, %then38 ], [ 0, %else39 ], !dbg !54
  %a.ptr44 = inttoptr i64 %r.nat14 to ptr, !dbg !54
  call void @print(ptr %a.ptr44), !dbg !54
  %cond45 = trunc i64 %eq.i64 to i1, !dbg !54
  br i1 %cond45, label %then46, label %else47, !dbg !54

then46:                                           ; preds = %merge40
  %a.ptr49 = inttoptr i64 %r.nat2 to ptr, !dbg !54
  call void @print(ptr %a.ptr49), !dbg !54
  br label %merge48, !dbg !54

else47:                                           ; preds = %merge40
  br label %merge48, !dbg !54

merge48:                                          ; preds = %else47, %then46
  %ifval50 = phi i64 [ 0, %then46 ], [ 0, %else47 ], !dbg !54
  %i51 = load i64, ptr %i, align 8, !dbg !56
  %call52 = call ptr @conf_get_name(i64 %i51), !dbg !56
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !56
  %name = alloca i64, align 8, !dbg !56
  store i64 %r.nat53, ptr %name, align 8, !dbg !56
    #dbg_declare(ptr %name, !22, !DIExpression(), !57)
  %a.ptr54 = inttoptr i64 %r.nat53 to ptr, !dbg !56
  call void @print(ptr %a.ptr54), !dbg !56
  %a.ptr55 = inttoptr i64 %r.nat53 to ptr, !dbg !58
  %call56 = call i64 @strlen(ptr %a.ptr55), !dbg !58
  %nlen = alloca i64, align 8, !dbg !58
  store i64 %call56, ptr %nlen, align 8, !dbg !58
    #dbg_declare(ptr %nlen, !23, !DIExpression(), !59)
  %pad = alloca i64, align 8, !dbg !60
  %sub = sub i64 20, %call56, !dbg !60
  store i64 %sub, ptr %pad, align 8, !dbg !60
    #dbg_declare(ptr %pad, !24, !DIExpression(), !61)
  br label %while.cond57, !dbg !62

while.cond57:                                     ; preds = %while.body58, %merge48
  %pad60 = load i64, ptr %pad, align 8, !dbg !62
  %gt = icmp sgt i64 %pad60, 0, !dbg !62
  %gt.i64 = zext i1 %gt to i64, !dbg !62
  %cond61 = trunc i64 %gt.i64 to i1, !dbg !62
  br i1 %cond61, label %while.body58, label %while.end59, !dbg !62

while.body58:                                     ; preds = %while.cond57
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !62
  %pad62 = load i64, ptr %pad, align 8, !dbg !63
  %sub63 = sub i64 %pad62, 1, !dbg !63
  store i64 %sub63, ptr %pad, align 8, !dbg !63
  br label %while.cond57, !dbg !63

while.end59:                                      ; preds = %while.cond57
  %i64 = load i64, ptr %i, align 8, !dbg !64
  %call65 = call ptr @conf_get_desc(i64 %i64), !dbg !64
  %r.nat66 = ptrtoint ptr %call65 to i64, !dbg !64
  %desc = alloca i64, align 8, !dbg !64
  store i64 %r.nat66, ptr %desc, align 8, !dbg !64
    #dbg_declare(ptr %desc, !25, !DIExpression(), !65)
  %a.ptr67 = inttoptr i64 %r.nat66 to ptr, !dbg !64
  %call68 = call i64 @strlen(ptr %a.ptr67), !dbg !64
  %gt69 = icmp sgt i64 %call68, 0, !dbg !64
  %gt.i6470 = zext i1 %gt69 to i64, !dbg !64
  %cond71 = trunc i64 %gt.i6470 to i1, !dbg !64
  br i1 %cond71, label %then72, label %else73, !dbg !64

then72:                                           ; preds = %while.end59
  %a.ptr75 = inttoptr i64 %r.nat66 to ptr, !dbg !64
  call void @print(ptr %a.ptr75), !dbg !64
  br label %merge74, !dbg !64

else73:                                           ; preds = %while.end59
  br label %merge74, !dbg !64

merge74:                                          ; preds = %else73, %then72
  %ifval76 = phi i64 [ 0, %then72 ], [ 0, %else73 ], !dbg !64
  %not.cmp = icmp eq i64 %eq.i6431, 0, !dbg !64
  %not = zext i1 %not.cmp to i64, !dbg !64
  %cond77 = trunc i64 %not to i1, !dbg !64
  br i1 %cond77, label %then78, label %else79, !dbg !64

then78:                                           ; preds = %merge74
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !64
  br label %merge80, !dbg !64

else79:                                           ; preds = %merge74
  br label %merge80, !dbg !64

merge80:                                          ; preds = %else79, %then78
  %ifval81 = phi i64 [ 0, %then78 ], [ 0, %else79 ], !dbg !64
  %cond82 = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %cond82, label %then83, label %else84, !dbg !64

then83:                                           ; preds = %merge80
  %a.ptr86 = inttoptr i64 %r.nat14 to ptr, !dbg !64
  call void @print(ptr %a.ptr86), !dbg !64
  br label %merge85, !dbg !64

else84:                                           ; preds = %merge80
  br label %merge85, !dbg !64

merge85:                                          ; preds = %else84, %then83
  %ifval87 = phi i64 [ 0, %then83 ], [ 0, %else84 ], !dbg !64
  %i88 = load i64, ptr %i, align 8, !dbg !66
  %add89 = add i64 %i88, 1, !dbg !66
  store i64 %add89, ptr %i, align 8, !dbg !66
  br label %while.cond, !dbg !66

then93:                                           ; preds = %while.end
  %a.ptr96 = inttoptr i64 %r.nat5 to ptr, !dbg !50
  call void @print(ptr %a.ptr96), !dbg !50
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !50
  %a.ptr97 = inttoptr i64 %r.nat14 to ptr, !dbg !50
  call void @print(ptr %a.ptr97), !dbg !50
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !50
  br label %merge95, !dbg !50

else94:                                           ; preds = %while.end
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !50
  br label %merge95, !dbg !50

merge95:                                          ; preds = %else94, %then93
  %ifval98 = phi i64 [ 0, %then93 ], [ 0, %else94 ], !dbg !50
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !50
  %add99 = add i64 %add90, 1, !dbg !50
  call void @tui_move_cursor(i64 %add99, i64 1), !dbg !50
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !50
  ret void, !dbg !50
}

define void @conf_tui_loop() !dbg !67 {
entry:
  call void @tui_enter_raw_mode(), !dbg !50
  call void @tui_hide_cursor(), !dbg !50
  call void @conf_render(), !dbg !50
  %running = alloca i64, align 8, !dbg !79
  store i64 1, ptr %running, align 8, !dbg !79
    #dbg_declare(ptr %running, !69, !DIExpression(), !80)
  br label %while.cond, !dbg !81

while.cond:                                       ; preds = %merge, %entry
  %running1 = load i64, ptr %running, align 8, !dbg !81
  %cond = trunc i64 %running1 to i1, !dbg !81
  br i1 %cond, label %while.body, label %while.end, !dbg !81

while.body:                                       ; preds = %while.cond
  %call = call i64 @tui_read_key(), !dbg !82
  %key = alloca i64, align 8, !dbg !82
  store i64 %call, ptr %key, align 8, !dbg !82
    #dbg_declare(ptr %key, !70, !DIExpression(), !83)
  %call2 = call i64 @conf_get_count(), !dbg !84
  %count = alloca i64, align 8, !dbg !84
  store i64 %call2, ptr %count, align 8, !dbg !84
    #dbg_declare(ptr %count, !71, !DIExpression(), !85)
  %call3 = call i64 @conf_get_cursor(), !dbg !86
  %cur = alloca i64, align 8, !dbg !86
  store i64 %call3, ptr %cur, align 8, !dbg !86
    #dbg_declare(ptr %cur, !72, !DIExpression(), !87)
  %eq = icmp eq i64 %call, 113, !dbg !86
  %eq.i64 = zext i1 %eq to i64, !dbg !86
  %or.l = trunc i64 %eq.i64 to i1, !dbg !86
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !86

while.end:                                        ; preds = %while.cond
  call void @tui_show_cursor(), !dbg !88
  call void @tui_exit_raw_mode(), !dbg !88
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !88
  ret void, !dbg !88

or.rhs:                                           ; preds = %while.body
  %eq4 = icmp eq i64 %call, 81, !dbg !86
  %eq.i645 = zext i1 %eq4 to i64, !dbg !86
  br label %or.merge, !dbg !86

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %eq.i645, %or.rhs ], !dbg !86
  %cond6 = trunc i64 %or to i1, !dbg !86
  br i1 %cond6, label %then, label %else, !dbg !86

then:                                             ; preds = %or.merge
  store i64 0, ptr %running, align 8, !dbg !89
  br label %merge, !dbg !89

else:                                             ; preds = %or.merge
  %eq7 = icmp eq i64 %call, 256, !dbg !89
  %eq.i648 = zext i1 %eq7 to i64, !dbg !89
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !89
  br i1 %cond9, label %then10, label %else11, !dbg !89

merge:                                            ; preds = %merge12, %then
  %ifval138 = phi i64 [ 0, %then ], [ %ifval137, %merge12 ], !dbg !88
  br label %while.cond, !dbg !88

then10:                                           ; preds = %else
  %gt = icmp sgt i64 %call3, 0, !dbg !89
  %gt.i64 = zext i1 %gt to i64, !dbg !89
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !89
  br i1 %cond13, label %then14, label %else15, !dbg !89

else11:                                           ; preds = %else
  %eq17 = icmp eq i64 %call, 257, !dbg !89
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !89
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !89
  br i1 %cond19, label %then20, label %else21, !dbg !89

merge12:                                          ; preds = %merge22, %merge16
  %ifval137 = phi i64 [ %ifval, %merge16 ], [ %ifval136, %merge22 ], !dbg !88
  br label %merge, !dbg !88

then14:                                           ; preds = %then10
  %sub = sub i64 %call3, 1, !dbg !89
  call void @conf_set_cursor(i64 %sub), !dbg !89
  call void @conf_render(), !dbg !89
  br label %merge16, !dbg !89

else15:                                           ; preds = %then10
  br label %merge16, !dbg !89

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ 0, %then14 ], [ 0, %else15 ], !dbg !89
  br label %merge12, !dbg !89

then20:                                           ; preds = %else11
  %sub23 = sub i64 %call2, 1, !dbg !89
  %lt = icmp slt i64 %call3, %sub23, !dbg !89
  %lt.i64 = zext i1 %lt to i64, !dbg !89
  %cond24 = trunc i64 %lt.i64 to i1, !dbg !89
  br i1 %cond24, label %then25, label %else26, !dbg !89

else21:                                           ; preds = %else11
  %eq29 = icmp eq i64 %call, 32, !dbg !89
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !89
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !89
  br i1 %cond31, label %then32, label %else33, !dbg !89

merge22:                                          ; preds = %merge34, %merge27
  %ifval136 = phi i64 [ %ifval28, %merge27 ], [ %ifval135, %merge34 ], !dbg !88
  br label %merge12, !dbg !88

then25:                                           ; preds = %then20
  %add = add i64 %call3, 1, !dbg !89
  call void @conf_set_cursor(i64 %add), !dbg !89
  call void @conf_render(), !dbg !89
  br label %merge27, !dbg !89

else26:                                           ; preds = %then20
  br label %merge27, !dbg !89

merge27:                                          ; preds = %else26, %then25
  %ifval28 = phi i64 [ 0, %then25 ], [ 0, %else26 ], !dbg !89
  br label %merge22, !dbg !89

then32:                                           ; preds = %else21
  %call35 = call i64 @conf_get_enabled(i64 %call3), !dbg !89
  %ne = icmp ne i64 %call35, 0, !dbg !89
  %ne.i64 = zext i1 %ne to i64, !dbg !89
  %cond36 = trunc i64 %ne.i64 to i1, !dbg !89
  br i1 %cond36, label %then37, label %else38, !dbg !89

else33:                                           ; preds = %else21
  %eq62 = icmp eq i64 %call, 115, !dbg !90
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !90
  %or.l64 = trunc i64 %eq.i6463 to i1, !dbg !90
  br i1 %or.l64, label %or.merge66, label %or.rhs65, !dbg !90

merge34:                                          ; preds = %merge73, %merge39
  %ifval135 = phi i64 [ 0, %merge39 ], [ %ifval134, %merge73 ], !dbg !88
  br label %merge22, !dbg !88

then37:                                           ; preds = %then32
  %call40 = call ptr @conf_check_required_by(i64 %call3), !dbg !91
  %r.nat = ptrtoint ptr %call40 to i64, !dbg !91
  %required_by = alloca i64, align 8, !dbg !91
  store i64 %r.nat, ptr %required_by, align 8, !dbg !91
    #dbg_declare(ptr %required_by, !73, !DIExpression(), !92)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !91
  %call41 = call i64 @strlen(ptr %a.ptr), !dbg !91
  %gt42 = icmp sgt i64 %call41, 0, !dbg !91
  %gt.i6443 = zext i1 %gt42 to i64, !dbg !91
  %cond44 = trunc i64 %gt.i6443 to i1, !dbg !91
  br i1 %cond44, label %then45, label %else46, !dbg !91

else38:                                           ; preds = %then32
  call void @conf_set_enabled(i64 %call3, i64 1), !dbg !90
  call void @conf_resolve_deps(i64 %call3), !dbg !90
  br label %merge39, !dbg !90

merge39:                                          ; preds = %else38, %merge47
  %ifval61 = phi i64 [ 0, %merge47 ], [ 0, %else38 ], !dbg !90
  call void @conf_set_dirty(i1 true), !dbg !90
  call void @conf_render(), !dbg !90
  br label %merge34, !dbg !90

then45:                                           ; preds = %then37
  %add48 = add i64 %call2, 6, !dbg !93
  %warn_row = alloca i64, align 8, !dbg !93
  store i64 %add48, ptr %warn_row, align 8, !dbg !93
    #dbg_declare(ptr %warn_row, !74, !DIExpression(), !94)
  call void @tui_move_cursor(i64 %add48, i64 1), !dbg !93
  %call49 = call ptr @tui_esc_str(), !dbg !90
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !90
  %esc = alloca i64, align 8, !dbg !90
  store i64 %r.nat50, ptr %esc, align 8, !dbg !90
    #dbg_declare(ptr %esc, !75, !DIExpression(), !95)
  %a.ptr51 = inttoptr i64 %r.nat50 to ptr, !dbg !90
  %call52 = call ptr @scat(ptr %a.ptr51, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !90
  %a.ptr54 = inttoptr i64 %r.nat53 to ptr, !dbg !90
  call void @print(ptr %a.ptr54), !dbg !90
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %a.ptr55 = inttoptr i64 %r.nat to ptr, !dbg !90
  call void @print(ptr %a.ptr55), !dbg !90
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %a.ptr56 = inttoptr i64 %r.nat50 to ptr, !dbg !90
  %call57 = call ptr @scat(ptr %a.ptr56, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !90
  %a.ptr59 = inttoptr i64 %r.nat58 to ptr, !dbg !90
  call void @print(ptr %a.ptr59), !dbg !90
  br label %merge47, !dbg !90

else46:                                           ; preds = %then37
  br label %merge47, !dbg !90

merge47:                                          ; preds = %else46, %then45
  %ifval60 = phi i64 [ 0, %then45 ], [ 0, %else46 ], !dbg !90
  call void @conf_set_enabled(i64 %call3, i64 0), !dbg !90
  br label %merge39, !dbg !90

or.rhs65:                                         ; preds = %else33
  %eq67 = icmp eq i64 %call, 83, !dbg !90
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !90
  br label %or.merge66, !dbg !90

or.merge66:                                       ; preds = %or.rhs65, %else33
  %or69 = phi i64 [ 1, %else33 ], [ %eq.i6468, %or.rhs65 ], !dbg !90
  %cond70 = trunc i64 %or69 to i1, !dbg !90
  br i1 %cond70, label %then71, label %else72, !dbg !90

then71:                                           ; preds = %or.merge66
  %call74 = call i64 @conf_save_config(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %save_ok = alloca i64, align 8, !dbg !96
  store i64 %call74, ptr %save_ok, align 8, !dbg !96
    #dbg_declare(ptr %save_ok, !76, !DIExpression(), !97)
  %add75 = add i64 %call2, 6, !dbg !98
  %save_row = alloca i64, align 8, !dbg !98
  store i64 %add75, ptr %save_row, align 8, !dbg !98
    #dbg_declare(ptr %save_row, !77, !DIExpression(), !99)
  %call76 = call ptr @tui_esc_str(), !dbg !100
  %r.nat77 = ptrtoint ptr %call76 to i64, !dbg !100
  %esc78 = alloca i64, align 8, !dbg !100
  store i64 %r.nat77, ptr %esc78, align 8, !dbg !100
    #dbg_declare(ptr %esc78, !78, !DIExpression(), !101)
  %ne79 = icmp ne i64 %call74, 0, !dbg !100
  %ne.i6480 = zext i1 %ne79 to i64, !dbg !100
  %cond81 = trunc i64 %ne.i6480 to i1, !dbg !100
  br i1 %cond81, label %then82, label %else83, !dbg !100

else72:                                           ; preds = %or.merge66
  %eq102 = icmp eq i64 %call, 114, !dbg !100
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !100
  %or.l104 = trunc i64 %eq.i64103 to i1, !dbg !100
  br i1 %or.l104, label %or.merge106, label %or.rhs105, !dbg !100

merge73:                                          ; preds = %merge113, %merge84
  %ifval134 = phi i64 [ %ifval101, %merge84 ], [ %ifval133, %merge113 ], !dbg !88
  br label %merge34, !dbg !88

then82:                                           ; preds = %then71
  call void @conf_set_dirty(i1 false), !dbg !100
  call void @conf_render(), !dbg !100
  call void @tui_move_cursor(i64 %add75, i64 1), !dbg !100
  %a.ptr85 = inttoptr i64 %r.nat77 to ptr, !dbg !100
  %call86 = call ptr @scat(ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !100
  %r.nat87 = ptrtoint ptr %call86 to i64, !dbg !100
  %a.ptr88 = inttoptr i64 %r.nat87 to ptr, !dbg !100
  call void @print(ptr %a.ptr88), !dbg !100
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !100
  %a.ptr89 = inttoptr i64 %r.nat77 to ptr, !dbg !100
  %call90 = call ptr @scat(ptr %a.ptr89, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !100
  %r.nat91 = ptrtoint ptr %call90 to i64, !dbg !100
  %a.ptr92 = inttoptr i64 %r.nat91 to ptr, !dbg !100
  call void @print(ptr %a.ptr92), !dbg !100
  br label %merge84, !dbg !100

else83:                                           ; preds = %then71
  call void @conf_render(), !dbg !100
  call void @tui_move_cursor(i64 %add75, i64 1), !dbg !100
  %a.ptr93 = inttoptr i64 %r.nat77 to ptr, !dbg !100
  %call94 = call ptr @scat(ptr %a.ptr93, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !100
  %r.nat95 = ptrtoint ptr %call94 to i64, !dbg !100
  %a.ptr96 = inttoptr i64 %r.nat95 to ptr, !dbg !100
  call void @print(ptr %a.ptr96), !dbg !100
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !100
  %a.ptr97 = inttoptr i64 %r.nat77 to ptr, !dbg !100
  %call98 = call ptr @scat(ptr %a.ptr97, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !100
  %r.nat99 = ptrtoint ptr %call98 to i64, !dbg !100
  %a.ptr100 = inttoptr i64 %r.nat99 to ptr, !dbg !100
  call void @print(ptr %a.ptr100), !dbg !100
  br label %merge84, !dbg !100

merge84:                                          ; preds = %else83, %then82
  %ifval101 = phi i64 [ 0, %then82 ], [ 0, %else83 ], !dbg !100
  br label %merge73, !dbg !100

or.rhs105:                                        ; preds = %else72
  %eq107 = icmp eq i64 %call, 82, !dbg !100
  %eq.i64108 = zext i1 %eq107 to i64, !dbg !100
  br label %or.merge106, !dbg !100

or.merge106:                                      ; preds = %or.rhs105, %else72
  %or109 = phi i64 [ 1, %else72 ], [ %eq.i64108, %or.rhs105 ], !dbg !100
  %cond110 = trunc i64 %or109 to i1, !dbg !100
  br i1 %cond110, label %then111, label %else112, !dbg !100

then111:                                          ; preds = %or.merge106
  call void @conf_reset_all_defaults(), !dbg !100
  call void @conf_set_dirty(i1 true), !dbg !100
  call void @conf_render(), !dbg !100
  br label %merge113, !dbg !100

else112:                                          ; preds = %or.merge106
  %eq114 = icmp eq i64 %call, -1, !dbg !100
  %eq.i64115 = zext i1 %eq114 to i64, !dbg !100
  %or.l116 = trunc i64 %eq.i64115 to i1, !dbg !100
  br i1 %or.l116, label %or.merge118, label %or.rhs117, !dbg !100

merge113:                                         ; preds = %merge131, %then111
  %ifval133 = phi i64 [ 0, %then111 ], [ %ifval132, %merge131 ], !dbg !88
  br label %merge73, !dbg !88

or.rhs117:                                        ; preds = %else112
  %eq119 = icmp eq i64 %call, 3, !dbg !100
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !100
  br label %or.merge118, !dbg !100

or.merge118:                                      ; preds = %or.rhs117, %else112
  %or121 = phi i64 [ 1, %else112 ], [ %eq.i64120, %or.rhs117 ], !dbg !100
  %or.l122 = trunc i64 %or121 to i1, !dbg !100
  br i1 %or.l122, label %or.merge124, label %or.rhs123, !dbg !100

or.rhs123:                                        ; preds = %or.merge118
  %eq125 = icmp eq i64 %call, 4, !dbg !100
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !100
  br label %or.merge124, !dbg !100

or.merge124:                                      ; preds = %or.rhs123, %or.merge118
  %or127 = phi i64 [ 1, %or.merge118 ], [ %eq.i64126, %or.rhs123 ], !dbg !100
  %cond128 = trunc i64 %or127 to i1, !dbg !100
  br i1 %cond128, label %then129, label %else130, !dbg !100

then129:                                          ; preds = %or.merge124
  store i64 0, ptr %running, align 8, !dbg !88
  br label %merge131, !dbg !88

else130:                                          ; preds = %or.merge124
  br label %merge131, !dbg !88

merge131:                                         ; preds = %else130, %then129
  %ifval132 = phi i64 [ 0, %then129 ], [ 0, %else130 ], !dbg !88
  br label %merge113, !dbg !88
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/configure/configure_tui.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 37, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "conf_render", linkageName: "conf_render", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26}
!8 = !DILocalVariable(name: "esc", scope: !6, file: !1, line: 43, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "rev", scope: !6, file: !1, line: 44, type: !9)
!11 = !DILocalVariable(name: "bold", scope: !6, file: !1, line: 45, type: !9)
!12 = !DILocalVariable(name: "green", scope: !6, file: !1, line: 46, type: !9)
!13 = !DILocalVariable(name: "dim", scope: !6, file: !1, line: 47, type: !9)
!14 = !DILocalVariable(name: "reset", scope: !6, file: !1, line: 48, type: !9)
!15 = !DILocalVariable(name: "count", scope: !6, file: !1, line: 50, type: !9)
!16 = !DILocalVariable(name: "cur", scope: !6, file: !1, line: 51, type: !9)
!17 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 60, type: !9)
!18 = !DILocalVariable(name: "row", scope: !6, file: !1, line: 62, type: !9)
!19 = !DILocalVariable(name: "is_cur", scope: !6, file: !1, line: 65, type: !9)
!20 = !DILocalVariable(name: "enabled", scope: !6, file: !1, line: 68, type: !9)
!21 = !DILocalVariable(name: "is_default", scope: !6, file: !1, line: 69, type: !9)
!22 = !DILocalVariable(name: "name", scope: !6, file: !1, line: 87, type: !9)
!23 = !DILocalVariable(name: "nlen", scope: !6, file: !1, line: 91, type: !9)
!24 = !DILocalVariable(name: "pad", scope: !6, file: !1, line: 92, type: !9)
!25 = !DILocalVariable(name: "desc", scope: !6, file: !1, line: 98, type: !9)
!26 = !DILocalVariable(name: "status_row", scope: !6, file: !1, line: 112, type: !9)
!27 = !DILocation(line: 43, column: 5, scope: !6)
!28 = !DILocation(line: 43, scope: !6)
!29 = !DILocation(line: 44, column: 5, scope: !6)
!30 = !DILocation(line: 44, scope: !6)
!31 = !DILocation(line: 45, column: 5, scope: !6)
!32 = !DILocation(line: 45, scope: !6)
!33 = !DILocation(line: 46, column: 5, scope: !6)
!34 = !DILocation(line: 46, scope: !6)
!35 = !DILocation(line: 47, column: 5, scope: !6)
!36 = !DILocation(line: 47, scope: !6)
!37 = !DILocation(line: 48, column: 5, scope: !6)
!38 = !DILocation(line: 48, scope: !6)
!39 = !DILocation(line: 50, column: 5, scope: !6)
!40 = !DILocation(line: 50, scope: !6)
!41 = !DILocation(line: 51, column: 5, scope: !6)
!42 = !DILocation(line: 51, scope: !6)
!43 = !DILocation(line: 60, column: 5, scope: !6)
!44 = !DILocation(line: 60, scope: !6)
!45 = !DILocation(line: 61, column: 5, scope: !6)
!46 = !DILocation(line: 62, column: 9, scope: !6)
!47 = !DILocation(line: 62, scope: !6)
!48 = !DILocation(line: 65, column: 9, scope: !6)
!49 = !DILocation(line: 65, scope: !6)
!50 = !DILocation(line: 112, column: 5, scope: !6)
!51 = !DILocation(line: 112, scope: !6)
!52 = !DILocation(line: 68, column: 9, scope: !6)
!53 = !DILocation(line: 68, scope: !6)
!54 = !DILocation(line: 69, column: 9, scope: !6)
!55 = !DILocation(line: 69, scope: !6)
!56 = !DILocation(line: 87, column: 9, scope: !6)
!57 = !DILocation(line: 87, scope: !6)
!58 = !DILocation(line: 91, column: 9, scope: !6)
!59 = !DILocation(line: 91, scope: !6)
!60 = !DILocation(line: 92, column: 9, scope: !6)
!61 = !DILocation(line: 92, scope: !6)
!62 = !DILocation(line: 93, column: 9, scope: !6)
!63 = !DILocation(line: 95, column: 17, scope: !6)
!64 = !DILocation(line: 98, column: 9, scope: !6)
!65 = !DILocation(line: 98, scope: !6)
!66 = !DILocation(line: 108, column: 11, scope: !6)
!67 = distinct !DISubprogram(name: "conf_tui_loop", linkageName: "conf_tui_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71, !72, !73, !74, !75, !76, !77, !78}
!69 = !DILocalVariable(name: "running", scope: !67, file: !1, line: 134, type: !9)
!70 = !DILocalVariable(name: "key", scope: !67, file: !1, line: 136, type: !9)
!71 = !DILocalVariable(name: "count", scope: !67, file: !1, line: 137, type: !9)
!72 = !DILocalVariable(name: "cur", scope: !67, file: !1, line: 138, type: !9)
!73 = !DILocalVariable(name: "required_by", scope: !67, file: !1, line: 158, type: !9)
!74 = !DILocalVariable(name: "warn_row", scope: !67, file: !1, line: 160, type: !9)
!75 = !DILocalVariable(name: "esc", scope: !67, file: !1, line: 162, type: !9)
!76 = !DILocalVariable(name: "save_ok", scope: !67, file: !1, line: 178, type: !9)
!77 = !DILocalVariable(name: "save_row", scope: !67, file: !1, line: 179, type: !9)
!78 = !DILocalVariable(name: "esc", scope: !67, file: !1, line: 180, type: !9)
!79 = !DILocation(line: 134, column: 5, scope: !67)
!80 = !DILocation(line: 134, scope: !67)
!81 = !DILocation(line: 135, column: 5, scope: !67)
!82 = !DILocation(line: 136, column: 9, scope: !67)
!83 = !DILocation(line: 136, scope: !67)
!84 = !DILocation(line: 137, column: 9, scope: !67)
!85 = !DILocation(line: 137, scope: !67)
!86 = !DILocation(line: 138, column: 9, scope: !67)
!87 = !DILocation(line: 138, scope: !67)
!88 = !DILocation(line: 202, column: 21, scope: !67)
!89 = !DILocation(line: 142, column: 21, scope: !67)
!90 = !DILocation(line: 162, column: 21, scope: !67)
!91 = !DILocation(line: 158, column: 17, scope: !67)
!92 = !DILocation(line: 158, scope: !67)
!93 = !DILocation(line: 160, column: 21, scope: !67)
!94 = !DILocation(line: 160, scope: !67)
!95 = !DILocation(line: 162, scope: !67)
!96 = !DILocation(line: 178, column: 13, scope: !67)
!97 = !DILocation(line: 178, scope: !67)
!98 = !DILocation(line: 179, column: 13, scope: !67)
!99 = !DILocation(line: 179, scope: !67)
!100 = !DILocation(line: 180, column: 13, scope: !67)
!101 = !DILocation(line: 180, scope: !67)
