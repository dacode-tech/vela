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

declare i64 @println(i64)

declare i64 @print(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @strlen(i64)

declare i64 @tui_enter_raw_mode()

declare i64 @tui_exit_raw_mode()

declare i64 @tui_read_key()

declare i64 @tui_esc_str()

declare i64 @tui_clear_screen()

declare i64 @tui_move_cursor(i64, i64)

declare i64 @tui_hide_cursor()

declare i64 @tui_show_cursor()

declare i64 @conf_get_count()

declare i64 @conf_get_cursor()

declare i64 @conf_set_cursor(i64)

declare i64 @conf_is_dirty()

declare i64 @conf_set_dirty(i64)

declare i64 @conf_get_name(i64)

declare i64 @conf_get_desc(i64)

declare i64 @conf_get_enabled(i64)

declare i64 @conf_get_default(i64)

declare i64 @conf_set_enabled(i64, i64)

declare i64 @conf_reset_all_defaults()

declare i64 @conf_resolve_deps(i64)

declare i64 @conf_check_required_by(i64)

declare i64 @conf_save_config(i64)

define internal i64 @scat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @conf_render() !dbg !10 {
entry:
  %call = call i64 @tui_esc_str(), !dbg !31
  %esc = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %esc, align 8, !dbg !31
    #dbg_declare(ptr %esc, !12, !DIExpression(), !32)
  %call1 = call i64 @scat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !33
  %rev = alloca i64, align 8, !dbg !33
  store i64 %call1, ptr %rev, align 8, !dbg !33
    #dbg_declare(ptr %rev, !14, !DIExpression(), !34)
  %call2 = call i64 @scat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !35
  %bold = alloca i64, align 8, !dbg !35
  store i64 %call2, ptr %bold, align 8, !dbg !35
    #dbg_declare(ptr %bold, !15, !DIExpression(), !36)
  %call3 = call i64 @scat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !37
  %green = alloca i64, align 8, !dbg !37
  store i64 %call3, ptr %green, align 8, !dbg !37
    #dbg_declare(ptr %green, !16, !DIExpression(), !38)
  %call4 = call i64 @scat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !39
  %dim = alloca i64, align 8, !dbg !39
  store i64 %call4, ptr %dim, align 8, !dbg !39
    #dbg_declare(ptr %dim, !17, !DIExpression(), !40)
  %call5 = call i64 @scat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !41
  %reset = alloca i64, align 8, !dbg !41
  store i64 %call5, ptr %reset, align 8, !dbg !41
    #dbg_declare(ptr %reset, !18, !DIExpression(), !42)
  %call6 = call i64 @conf_get_count(), !dbg !43
  %count = alloca i64, align 8, !dbg !43
  store i64 %call6, ptr %count, align 8, !dbg !43
    #dbg_declare(ptr %count, !19, !DIExpression(), !44)
  %call7 = call i64 @conf_get_cursor(), !dbg !45
  %cur = alloca i64, align 8, !dbg !45
  store i64 %call7, ptr %cur, align 8, !dbg !45
    #dbg_declare(ptr %cur, !20, !DIExpression(), !46)
  %call8 = call i64 @tui_clear_screen(), !dbg !45
  %call9 = call i64 @tui_move_cursor(i64 1, i64 1), !dbg !45
  %call10 = call i64 @print(i64 %call2), !dbg !45
  %call11 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !45
  %call12 = call i64 @println(i64 %call5), !dbg !45
  %call13 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !45
  %i = alloca i64, align 8, !dbg !47
  store i64 0, ptr %i, align 8, !dbg !47, !tbaa !6
    #dbg_declare(ptr %i, !21, !DIExpression(), !48)
  br label %while.cond, !dbg !49

while.cond:                                       ; preds = %merge83, %entry
  %i14 = load i64, ptr %i, align 8, !dbg !49, !tbaa !6
  %lt = icmp slt i64 %i14, %call6, !dbg !49
  %lt.i64 = zext i1 %lt to i64, !dbg !49
  %cond = trunc i64 %lt.i64 to i1, !dbg !49
  br i1 %cond, label %while.body, label %while.end, !dbg !49

while.body:                                       ; preds = %while.cond
  %i15 = load i64, ptr %i, align 8, !dbg !50, !tbaa !6
  %add = add i64 %i15, 3, !dbg !50
  %row = alloca i64, align 8, !dbg !50
  store i64 %add, ptr %row, align 8, !dbg !50
    #dbg_declare(ptr %row, !22, !DIExpression(), !51)
  %call16 = call i64 @tui_move_cursor(i64 %add, i64 1), !dbg !50
  %i17 = load i64, ptr %i, align 8, !dbg !52, !tbaa !6
  %eq = icmp eq i64 %i17, %call7, !dbg !52
  %eq.i64 = zext i1 %eq to i64, !dbg !52
  %is_cur = alloca i64, align 8, !dbg !52
  store i64 %eq.i64, ptr %is_cur, align 8, !dbg !52
    #dbg_declare(ptr %is_cur, !23, !DIExpression(), !53)
  %cond18 = trunc i64 %eq.i64 to i1, !dbg !52
  br i1 %cond18, label %then, label %else, !dbg !52

while.end:                                        ; preds = %while.cond
  %add88 = add i64 %call6, 4, !dbg !54
  %status_row = alloca i64, align 8, !dbg !54
  store i64 %add88, ptr %status_row, align 8, !dbg !54
    #dbg_declare(ptr %status_row, !30, !DIExpression(), !55)
  %call89 = call i64 @tui_move_cursor(i64 %add88, i64 1), !dbg !54
  %call90 = call i64 @conf_is_dirty(), !dbg !54
  %cond91 = trunc i64 %call90 to i1, !dbg !54
  br i1 %cond91, label %then92, label %else93, !dbg !54

then:                                             ; preds = %while.body
  %call19 = call i64 @print(i64 %call1), !dbg !52
  br label %merge, !dbg !52

else:                                             ; preds = %while.body
  br label %merge, !dbg !52

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call19, %then ], [ 0, %else ], !dbg !52
  %i20 = load i64, ptr %i, align 8, !dbg !56, !tbaa !6
  %call21 = call i64 @conf_get_enabled(i64 %i20), !dbg !56
  %ne = icmp ne i64 %call21, 0, !dbg !56
  %ne.i64 = zext i1 %ne to i64, !dbg !56
  %enabled = alloca i64, align 8, !dbg !56
  store i64 %ne.i64, ptr %enabled, align 8, !dbg !56
    #dbg_declare(ptr %enabled, !24, !DIExpression(), !57)
  %i22 = load i64, ptr %i, align 8, !dbg !58, !tbaa !6
  %call23 = call i64 @conf_get_enabled(i64 %i22), !dbg !58
  %i24 = load i64, ptr %i, align 8, !dbg !58, !tbaa !6
  %call25 = call i64 @conf_get_default(i64 %i24), !dbg !58
  %eq26 = icmp eq i64 %call23, %call25, !dbg !58
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !58
  %is_default = alloca i64, align 8, !dbg !58
  store i64 %eq.i6427, ptr %is_default, align 8, !dbg !58
    #dbg_declare(ptr %is_default, !25, !DIExpression(), !59)
  %cond28 = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond28, label %then29, label %else30, !dbg !58

then29:                                           ; preds = %merge
  %call32 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !58
  br label %merge31, !dbg !58

else30:                                           ; preds = %merge
  %call33 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !58
  br label %merge31, !dbg !58

merge31:                                          ; preds = %else30, %then29
  %ifval34 = phi i64 [ %call32, %then29 ], [ %call33, %else30 ], !dbg !58
  %cond35 = trunc i64 %ne.i64 to i1, !dbg !58
  br i1 %cond35, label %then36, label %else37, !dbg !58

then36:                                           ; preds = %merge31
  %call39 = call i64 @print(i64 %call3), !dbg !58
  %call40 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !58
  br label %merge38, !dbg !58

else37:                                           ; preds = %merge31
  %call41 = call i64 @print(i64 %call4), !dbg !58
  %call42 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !58
  br label %merge38, !dbg !58

merge38:                                          ; preds = %else37, %then36
  %ifval43 = phi i64 [ %call40, %then36 ], [ %call42, %else37 ], !dbg !58
  %call44 = call i64 @print(i64 %call5), !dbg !58
  %cond45 = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond45, label %then46, label %else47, !dbg !58

then46:                                           ; preds = %merge38
  %call49 = call i64 @print(i64 %call1), !dbg !58
  br label %merge48, !dbg !58

else47:                                           ; preds = %merge38
  br label %merge48, !dbg !58

merge48:                                          ; preds = %else47, %then46
  %ifval50 = phi i64 [ %call49, %then46 ], [ 0, %else47 ], !dbg !58
  %i51 = load i64, ptr %i, align 8, !dbg !60, !tbaa !6
  %call52 = call i64 @conf_get_name(i64 %i51), !dbg !60
  %name = alloca i64, align 8, !dbg !60
  store i64 %call52, ptr %name, align 8, !dbg !60
    #dbg_declare(ptr %name, !26, !DIExpression(), !61)
  %call53 = call i64 @print(i64 %call52), !dbg !60
  %call54 = call i64 @strlen(i64 %call52), !dbg !62
  %nlen = alloca i64, align 8, !dbg !62
  store i64 %call54, ptr %nlen, align 8, !dbg !62
    #dbg_declare(ptr %nlen, !27, !DIExpression(), !63)
  %pad = alloca i64, align 8, !dbg !64
  %sub = sub i64 20, %call54, !dbg !64
  store i64 %sub, ptr %pad, align 8, !dbg !64, !tbaa !6
    #dbg_declare(ptr %pad, !28, !DIExpression(), !65)
  br label %while.cond55, !dbg !66

while.cond55:                                     ; preds = %while.body56, %merge48
  %pad58 = load i64, ptr %pad, align 8, !dbg !66, !tbaa !6
  %gt = icmp sgt i64 %pad58, 0, !dbg !66
  %gt.i64 = zext i1 %gt to i64, !dbg !66
  %cond59 = trunc i64 %gt.i64 to i1, !dbg !66
  br i1 %cond59, label %while.body56, label %while.end57, !dbg !66

while.body56:                                     ; preds = %while.cond55
  %call60 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !66
  %pad61 = load i64, ptr %pad, align 8, !dbg !67, !tbaa !6
  %sub62 = sub i64 %pad61, 1, !dbg !67
  store i64 %sub62, ptr %pad, align 8, !dbg !67, !tbaa !6
  br label %while.cond55, !dbg !67

while.end57:                                      ; preds = %while.cond55
  %i63 = load i64, ptr %i, align 8, !dbg !68, !tbaa !6
  %call64 = call i64 @conf_get_desc(i64 %i63), !dbg !68
  %desc = alloca i64, align 8, !dbg !68
  store i64 %call64, ptr %desc, align 8, !dbg !68
    #dbg_declare(ptr %desc, !29, !DIExpression(), !69)
  %call65 = call i64 @strlen(i64 %call64), !dbg !68
  %gt66 = icmp sgt i64 %call65, 0, !dbg !68
  %gt.i6467 = zext i1 %gt66 to i64, !dbg !68
  %cond68 = trunc i64 %gt.i6467 to i1, !dbg !68
  br i1 %cond68, label %then69, label %else70, !dbg !68

then69:                                           ; preds = %while.end57
  %call72 = call i64 @print(i64 %call64), !dbg !68
  br label %merge71, !dbg !68

else70:                                           ; preds = %while.end57
  br label %merge71, !dbg !68

merge71:                                          ; preds = %else70, %then69
  %ifval73 = phi i64 [ %call72, %then69 ], [ 0, %else70 ], !dbg !68
  %not.cmp = icmp eq i64 %eq.i6427, 0, !dbg !68
  %not = zext i1 %not.cmp to i64, !dbg !68
  %cond74 = trunc i64 %not to i1, !dbg !68
  br i1 %cond74, label %then75, label %else76, !dbg !68

then75:                                           ; preds = %merge71
  %call78 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !68
  br label %merge77, !dbg !68

else76:                                           ; preds = %merge71
  br label %merge77, !dbg !68

merge77:                                          ; preds = %else76, %then75
  %ifval79 = phi i64 [ %call78, %then75 ], [ 0, %else76 ], !dbg !68
  %cond80 = trunc i64 %eq.i64 to i1, !dbg !68
  br i1 %cond80, label %then81, label %else82, !dbg !68

then81:                                           ; preds = %merge77
  %call84 = call i64 @print(i64 %call5), !dbg !68
  br label %merge83, !dbg !68

else82:                                           ; preds = %merge77
  br label %merge83, !dbg !68

merge83:                                          ; preds = %else82, %then81
  %ifval85 = phi i64 [ %call84, %then81 ], [ 0, %else82 ], !dbg !68
  %i86 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %add87 = add i64 %i86, 1, !dbg !70
  store i64 %add87, ptr %i, align 8, !dbg !70, !tbaa !6
  br label %while.cond, !dbg !70

then92:                                           ; preds = %while.end
  %call95 = call i64 @print(i64 %call2), !dbg !54
  %call96 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !54
  %call97 = call i64 @print(i64 %call5), !dbg !54
  %call98 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !54
  br label %merge94, !dbg !54

else93:                                           ; preds = %while.end
  %call99 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !54
  br label %merge94, !dbg !54

merge94:                                          ; preds = %else93, %then92
  %ifval100 = phi i64 [ %call98, %then92 ], [ %call99, %else93 ], !dbg !54
  %call101 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !54
  %add102 = add i64 %add88, 1, !dbg !54
  %call103 = call i64 @tui_move_cursor(i64 %add102, i64 1), !dbg !54
  %call104 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !54
  ret i64 %call104, !dbg !54
}

define i64 @conf_tui_loop() !dbg !71 {
entry:
  %call = call i64 @tui_enter_raw_mode(), !dbg !54
  %call1 = call i64 @tui_hide_cursor(), !dbg !54
  %call2 = call i64 @conf_render(), !dbg !54
  %running = alloca i64, align 8, !dbg !83
  store i64 1, ptr %running, align 8, !dbg !83, !tbaa !6
    #dbg_declare(ptr %running, !73, !DIExpression(), !84)
  br label %while.cond, !dbg !85

while.cond:                                       ; preds = %merge, %entry
  %running3 = load i64, ptr %running, align 8, !dbg !85, !tbaa !6
  %cond = trunc i64 %running3 to i1, !dbg !85
  br i1 %cond, label %while.body, label %while.end, !dbg !85

while.body:                                       ; preds = %while.cond
  %call4 = call i64 @tui_read_key(), !dbg !86
  %key = alloca i64, align 8, !dbg !86
  store i64 %call4, ptr %key, align 8, !dbg !86
    #dbg_declare(ptr %key, !74, !DIExpression(), !87)
  %call5 = call i64 @conf_get_count(), !dbg !88
  %count = alloca i64, align 8, !dbg !88
  store i64 %call5, ptr %count, align 8, !dbg !88
    #dbg_declare(ptr %count, !75, !DIExpression(), !89)
  %call6 = call i64 @conf_get_cursor(), !dbg !90
  %cur = alloca i64, align 8, !dbg !90
  store i64 %call6, ptr %cur, align 8, !dbg !90
    #dbg_declare(ptr %cur, !76, !DIExpression(), !91)
  %eq = icmp eq i64 %call4, 113, !dbg !90
  %eq.i64 = zext i1 %eq to i64, !dbg !90
  %or.l = trunc i64 %eq.i64 to i1, !dbg !90
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !90

while.end:                                        ; preds = %while.cond
  %call150 = call i64 @tui_show_cursor(), !dbg !92
  %call151 = call i64 @tui_exit_raw_mode(), !dbg !92
  %call152 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !92
  ret i64 %call152, !dbg !92

or.rhs:                                           ; preds = %while.body
  %eq7 = icmp eq i64 %call4, 81, !dbg !90
  %eq.i648 = zext i1 %eq7 to i64, !dbg !90
  br label %or.merge, !dbg !90

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %eq.i648, %or.rhs ], !dbg !90
  %cond9 = trunc i64 %or to i1, !dbg !90
  br i1 %cond9, label %then, label %else, !dbg !90

then:                                             ; preds = %or.merge
  store i64 0, ptr %running, align 8, !dbg !93, !tbaa !6
  br label %merge, !dbg !93

else:                                             ; preds = %or.merge
  %eq10 = icmp eq i64 %call4, 256, !dbg !93
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !93
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !93
  br i1 %cond12, label %then13, label %else14, !dbg !93

merge:                                            ; preds = %merge15, %then
  %ifval149 = phi i64 [ 0, %then ], [ %ifval148, %merge15 ], !dbg !92
  br label %while.cond, !dbg !92

then13:                                           ; preds = %else
  %gt = icmp sgt i64 %call6, 0, !dbg !93
  %gt.i64 = zext i1 %gt to i64, !dbg !93
  %cond16 = trunc i64 %gt.i64 to i1, !dbg !93
  br i1 %cond16, label %then17, label %else18, !dbg !93

else14:                                           ; preds = %else
  %eq22 = icmp eq i64 %call4, 257, !dbg !93
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !93
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !93
  br i1 %cond24, label %then25, label %else26, !dbg !93

merge15:                                          ; preds = %merge27, %merge19
  %ifval148 = phi i64 [ %ifval, %merge19 ], [ %ifval147, %merge27 ], !dbg !92
  br label %merge, !dbg !92

then17:                                           ; preds = %then13
  %sub = sub i64 %call6, 1, !dbg !93
  %call20 = call i64 @conf_set_cursor(i64 %sub), !dbg !93
  %call21 = call i64 @conf_render(), !dbg !93
  br label %merge19, !dbg !93

else18:                                           ; preds = %then13
  br label %merge19, !dbg !93

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %call21, %then17 ], [ 0, %else18 ], !dbg !93
  br label %merge15, !dbg !93

then25:                                           ; preds = %else14
  %sub28 = sub i64 %call5, 1, !dbg !93
  %lt = icmp slt i64 %call6, %sub28, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond29 = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond29, label %then30, label %else31, !dbg !93

else26:                                           ; preds = %else14
  %eq36 = icmp eq i64 %call4, 32, !dbg !93
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !93
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !93
  br i1 %cond38, label %then39, label %else40, !dbg !93

merge27:                                          ; preds = %merge41, %merge32
  %ifval147 = phi i64 [ %ifval35, %merge32 ], [ %ifval146, %merge41 ], !dbg !92
  br label %merge15, !dbg !92

then30:                                           ; preds = %then25
  %add = add i64 %call6, 1, !dbg !93
  %call33 = call i64 @conf_set_cursor(i64 %add), !dbg !93
  %call34 = call i64 @conf_render(), !dbg !93
  br label %merge32, !dbg !93

else31:                                           ; preds = %then25
  br label %merge32, !dbg !93

merge32:                                          ; preds = %else31, %then30
  %ifval35 = phi i64 [ %call34, %then30 ], [ 0, %else31 ], !dbg !93
  br label %merge27, !dbg !93

then39:                                           ; preds = %else26
  %call42 = call i64 @conf_get_enabled(i64 %call6), !dbg !93
  %ne = icmp ne i64 %call42, 0, !dbg !93
  %ne.i64 = zext i1 %ne to i64, !dbg !93
  %cond43 = trunc i64 %ne.i64 to i1, !dbg !93
  br i1 %cond43, label %then44, label %else45, !dbg !93

else40:                                           ; preds = %else26
  %eq72 = icmp eq i64 %call4, 115, !dbg !94
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !94
  %or.l74 = trunc i64 %eq.i6473 to i1, !dbg !94
  br i1 %or.l74, label %or.merge76, label %or.rhs75, !dbg !94

merge41:                                          ; preds = %merge83, %merge46
  %ifval146 = phi i64 [ %call71, %merge46 ], [ %ifval145, %merge83 ], !dbg !92
  br label %merge27, !dbg !92

then44:                                           ; preds = %then39
  %call47 = call i64 @conf_check_required_by(i64 %call6), !dbg !95
  %required_by = alloca i64, align 8, !dbg !95
  store i64 %call47, ptr %required_by, align 8, !dbg !95
    #dbg_declare(ptr %required_by, !77, !DIExpression(), !96)
  %call48 = call i64 @strlen(i64 %call47), !dbg !95
  %gt49 = icmp sgt i64 %call48, 0, !dbg !95
  %gt.i6450 = zext i1 %gt49 to i64, !dbg !95
  %cond51 = trunc i64 %gt.i6450 to i1, !dbg !95
  br i1 %cond51, label %then52, label %else53, !dbg !95

else45:                                           ; preds = %then39
  %call67 = call i64 @conf_set_enabled(i64 %call6, i64 1), !dbg !94
  %call68 = call i64 @conf_resolve_deps(i64 %call6), !dbg !94
  br label %merge46, !dbg !94

merge46:                                          ; preds = %else45, %merge54
  %ifval69 = phi i64 [ %call66, %merge54 ], [ %call68, %else45 ], !dbg !94
  %call70 = call i64 @conf_set_dirty(i64 1), !dbg !94
  %call71 = call i64 @conf_render(), !dbg !94
  br label %merge41, !dbg !94

then52:                                           ; preds = %then44
  %add55 = add i64 %call5, 6, !dbg !97
  %warn_row = alloca i64, align 8, !dbg !97
  store i64 %add55, ptr %warn_row, align 8, !dbg !97
    #dbg_declare(ptr %warn_row, !78, !DIExpression(), !98)
  %call56 = call i64 @tui_move_cursor(i64 %add55, i64 1), !dbg !97
  %call57 = call i64 @tui_esc_str(), !dbg !94
  %esc = alloca i64, align 8, !dbg !94
  store i64 %call57, ptr %esc, align 8, !dbg !94
    #dbg_declare(ptr %esc, !79, !DIExpression(), !99)
  %call58 = call i64 @scat(i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !94
  %call59 = call i64 @print(i64 %call58), !dbg !94
  %call60 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !94
  %call61 = call i64 @print(i64 %call47), !dbg !94
  %call62 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !94
  %call63 = call i64 @scat(i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !94
  %call64 = call i64 @print(i64 %call63), !dbg !94
  br label %merge54, !dbg !94

else53:                                           ; preds = %then44
  br label %merge54, !dbg !94

merge54:                                          ; preds = %else53, %then52
  %ifval65 = phi i64 [ %call64, %then52 ], [ 0, %else53 ], !dbg !94
  %call66 = call i64 @conf_set_enabled(i64 %call6, i64 0), !dbg !94
  br label %merge46, !dbg !94

or.rhs75:                                         ; preds = %else40
  %eq77 = icmp eq i64 %call4, 83, !dbg !94
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !94
  br label %or.merge76, !dbg !94

or.merge76:                                       ; preds = %or.rhs75, %else40
  %or79 = phi i64 [ 1, %else40 ], [ %eq.i6478, %or.rhs75 ], !dbg !94
  %cond80 = trunc i64 %or79 to i1, !dbg !94
  br i1 %cond80, label %then81, label %else82, !dbg !94

then81:                                           ; preds = %or.merge76
  %call84 = call i64 @conf_save_config(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !100
  %save_ok = alloca i64, align 8, !dbg !100
  store i64 %call84, ptr %save_ok, align 8, !dbg !100
    #dbg_declare(ptr %save_ok, !80, !DIExpression(), !101)
  %add85 = add i64 %call5, 6, !dbg !102
  %save_row = alloca i64, align 8, !dbg !102
  store i64 %add85, ptr %save_row, align 8, !dbg !102
    #dbg_declare(ptr %save_row, !81, !DIExpression(), !103)
  %call86 = call i64 @tui_esc_str(), !dbg !104
  %esc87 = alloca i64, align 8, !dbg !104
  store i64 %call86, ptr %esc87, align 8, !dbg !104
    #dbg_declare(ptr %esc87, !82, !DIExpression(), !105)
  %ne88 = icmp ne i64 %call84, 0, !dbg !104
  %ne.i6489 = zext i1 %ne88 to i64, !dbg !104
  %cond90 = trunc i64 %ne.i6489 to i1, !dbg !104
  br i1 %cond90, label %then91, label %else92, !dbg !104

else82:                                           ; preds = %or.merge76
  %eq110 = icmp eq i64 %call4, 114, !dbg !104
  %eq.i64111 = zext i1 %eq110 to i64, !dbg !104
  %or.l112 = trunc i64 %eq.i64111 to i1, !dbg !104
  br i1 %or.l112, label %or.merge114, label %or.rhs113, !dbg !104

merge83:                                          ; preds = %merge121, %merge93
  %ifval145 = phi i64 [ %ifval109, %merge93 ], [ %ifval144, %merge121 ], !dbg !92
  br label %merge41, !dbg !92

then91:                                           ; preds = %then81
  %call94 = call i64 @conf_set_dirty(i64 0), !dbg !104
  %call95 = call i64 @conf_render(), !dbg !104
  %call96 = call i64 @tui_move_cursor(i64 %add85, i64 1), !dbg !104
  %call97 = call i64 @scat(i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !104
  %call98 = call i64 @print(i64 %call97), !dbg !104
  %call99 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !104
  %call100 = call i64 @scat(i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !104
  %call101 = call i64 @print(i64 %call100), !dbg !104
  br label %merge93, !dbg !104

else92:                                           ; preds = %then81
  %call102 = call i64 @conf_render(), !dbg !104
  %call103 = call i64 @tui_move_cursor(i64 %add85, i64 1), !dbg !104
  %call104 = call i64 @scat(i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !104
  %call105 = call i64 @print(i64 %call104), !dbg !104
  %call106 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !104
  %call107 = call i64 @scat(i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !104
  %call108 = call i64 @print(i64 %call107), !dbg !104
  br label %merge93, !dbg !104

merge93:                                          ; preds = %else92, %then91
  %ifval109 = phi i64 [ %call101, %then91 ], [ %call108, %else92 ], !dbg !104
  br label %merge83, !dbg !104

or.rhs113:                                        ; preds = %else82
  %eq115 = icmp eq i64 %call4, 82, !dbg !104
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !104
  br label %or.merge114, !dbg !104

or.merge114:                                      ; preds = %or.rhs113, %else82
  %or117 = phi i64 [ 1, %else82 ], [ %eq.i64116, %or.rhs113 ], !dbg !104
  %cond118 = trunc i64 %or117 to i1, !dbg !104
  br i1 %cond118, label %then119, label %else120, !dbg !104

then119:                                          ; preds = %or.merge114
  %call122 = call i64 @conf_reset_all_defaults(), !dbg !104
  %call123 = call i64 @conf_set_dirty(i64 1), !dbg !104
  %call124 = call i64 @conf_render(), !dbg !104
  br label %merge121, !dbg !104

else120:                                          ; preds = %or.merge114
  %eq125 = icmp eq i64 %call4, -1, !dbg !104
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !104
  %or.l127 = trunc i64 %eq.i64126 to i1, !dbg !104
  br i1 %or.l127, label %or.merge129, label %or.rhs128, !dbg !104

merge121:                                         ; preds = %merge142, %then119
  %ifval144 = phi i64 [ %call124, %then119 ], [ %ifval143, %merge142 ], !dbg !92
  br label %merge83, !dbg !92

or.rhs128:                                        ; preds = %else120
  %eq130 = icmp eq i64 %call4, 3, !dbg !104
  %eq.i64131 = zext i1 %eq130 to i64, !dbg !104
  br label %or.merge129, !dbg !104

or.merge129:                                      ; preds = %or.rhs128, %else120
  %or132 = phi i64 [ 1, %else120 ], [ %eq.i64131, %or.rhs128 ], !dbg !104
  %or.l133 = trunc i64 %or132 to i1, !dbg !104
  br i1 %or.l133, label %or.merge135, label %or.rhs134, !dbg !104

or.rhs134:                                        ; preds = %or.merge129
  %eq136 = icmp eq i64 %call4, 4, !dbg !104
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !104
  br label %or.merge135, !dbg !104

or.merge135:                                      ; preds = %or.rhs134, %or.merge129
  %or138 = phi i64 [ 1, %or.merge129 ], [ %eq.i64137, %or.rhs134 ], !dbg !104
  %cond139 = trunc i64 %or138 to i1, !dbg !104
  br i1 %cond139, label %then140, label %else141, !dbg !104

then140:                                          ; preds = %or.merge135
  store i64 0, ptr %running, align 8, !dbg !92, !tbaa !6
  br label %merge142, !dbg !92

else141:                                          ; preds = %or.merge135
  br label %merge142, !dbg !92

merge142:                                         ; preds = %else141, %then140
  %ifval143 = phi i64 [ 0, %then140 ], [ 0, %else141 ], !dbg !92
  br label %merge121, !dbg !92
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/configure/configure_tui.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 37, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "conf_render", linkageName: "conf_render", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30}
!12 = !DILocalVariable(name: "esc", scope: !10, file: !1, line: 43, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "rev", scope: !10, file: !1, line: 44, type: !13)
!15 = !DILocalVariable(name: "bold", scope: !10, file: !1, line: 45, type: !13)
!16 = !DILocalVariable(name: "green", scope: !10, file: !1, line: 46, type: !13)
!17 = !DILocalVariable(name: "dim", scope: !10, file: !1, line: 47, type: !13)
!18 = !DILocalVariable(name: "reset", scope: !10, file: !1, line: 48, type: !13)
!19 = !DILocalVariable(name: "count", scope: !10, file: !1, line: 50, type: !13)
!20 = !DILocalVariable(name: "cur", scope: !10, file: !1, line: 51, type: !13)
!21 = !DILocalVariable(name: "i", scope: !10, file: !1, line: 60, type: !13)
!22 = !DILocalVariable(name: "row", scope: !10, file: !1, line: 62, type: !13)
!23 = !DILocalVariable(name: "is_cur", scope: !10, file: !1, line: 65, type: !13)
!24 = !DILocalVariable(name: "enabled", scope: !10, file: !1, line: 68, type: !13)
!25 = !DILocalVariable(name: "is_default", scope: !10, file: !1, line: 69, type: !13)
!26 = !DILocalVariable(name: "name", scope: !10, file: !1, line: 87, type: !13)
!27 = !DILocalVariable(name: "nlen", scope: !10, file: !1, line: 91, type: !13)
!28 = !DILocalVariable(name: "pad", scope: !10, file: !1, line: 92, type: !13)
!29 = !DILocalVariable(name: "desc", scope: !10, file: !1, line: 98, type: !13)
!30 = !DILocalVariable(name: "status_row", scope: !10, file: !1, line: 112, type: !13)
!31 = !DILocation(line: 43, column: 5, scope: !10)
!32 = !DILocation(line: 43, scope: !10)
!33 = !DILocation(line: 44, column: 5, scope: !10)
!34 = !DILocation(line: 44, scope: !10)
!35 = !DILocation(line: 45, column: 5, scope: !10)
!36 = !DILocation(line: 45, scope: !10)
!37 = !DILocation(line: 46, column: 5, scope: !10)
!38 = !DILocation(line: 46, scope: !10)
!39 = !DILocation(line: 47, column: 5, scope: !10)
!40 = !DILocation(line: 47, scope: !10)
!41 = !DILocation(line: 48, column: 5, scope: !10)
!42 = !DILocation(line: 48, scope: !10)
!43 = !DILocation(line: 50, column: 5, scope: !10)
!44 = !DILocation(line: 50, scope: !10)
!45 = !DILocation(line: 51, column: 5, scope: !10)
!46 = !DILocation(line: 51, scope: !10)
!47 = !DILocation(line: 60, column: 5, scope: !10)
!48 = !DILocation(line: 60, scope: !10)
!49 = !DILocation(line: 61, column: 5, scope: !10)
!50 = !DILocation(line: 62, column: 9, scope: !10)
!51 = !DILocation(line: 62, scope: !10)
!52 = !DILocation(line: 65, column: 9, scope: !10)
!53 = !DILocation(line: 65, scope: !10)
!54 = !DILocation(line: 112, column: 5, scope: !10)
!55 = !DILocation(line: 112, scope: !10)
!56 = !DILocation(line: 68, column: 9, scope: !10)
!57 = !DILocation(line: 68, scope: !10)
!58 = !DILocation(line: 69, column: 9, scope: !10)
!59 = !DILocation(line: 69, scope: !10)
!60 = !DILocation(line: 87, column: 9, scope: !10)
!61 = !DILocation(line: 87, scope: !10)
!62 = !DILocation(line: 91, column: 9, scope: !10)
!63 = !DILocation(line: 91, scope: !10)
!64 = !DILocation(line: 92, column: 9, scope: !10)
!65 = !DILocation(line: 92, scope: !10)
!66 = !DILocation(line: 93, column: 9, scope: !10)
!67 = !DILocation(line: 95, column: 17, scope: !10)
!68 = !DILocation(line: 98, column: 9, scope: !10)
!69 = !DILocation(line: 98, scope: !10)
!70 = !DILocation(line: 108, column: 11, scope: !10)
!71 = distinct !DISubprogram(name: "conf_tui_loop", linkageName: "conf_tui_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74, !75, !76, !77, !78, !79, !80, !81, !82}
!73 = !DILocalVariable(name: "running", scope: !71, file: !1, line: 134, type: !13)
!74 = !DILocalVariable(name: "key", scope: !71, file: !1, line: 136, type: !13)
!75 = !DILocalVariable(name: "count", scope: !71, file: !1, line: 137, type: !13)
!76 = !DILocalVariable(name: "cur", scope: !71, file: !1, line: 138, type: !13)
!77 = !DILocalVariable(name: "required_by", scope: !71, file: !1, line: 158, type: !13)
!78 = !DILocalVariable(name: "warn_row", scope: !71, file: !1, line: 160, type: !13)
!79 = !DILocalVariable(name: "esc", scope: !71, file: !1, line: 162, type: !13)
!80 = !DILocalVariable(name: "save_ok", scope: !71, file: !1, line: 178, type: !13)
!81 = !DILocalVariable(name: "save_row", scope: !71, file: !1, line: 179, type: !13)
!82 = !DILocalVariable(name: "esc", scope: !71, file: !1, line: 180, type: !13)
!83 = !DILocation(line: 134, column: 5, scope: !71)
!84 = !DILocation(line: 134, scope: !71)
!85 = !DILocation(line: 135, column: 5, scope: !71)
!86 = !DILocation(line: 136, column: 9, scope: !71)
!87 = !DILocation(line: 136, scope: !71)
!88 = !DILocation(line: 137, column: 9, scope: !71)
!89 = !DILocation(line: 137, scope: !71)
!90 = !DILocation(line: 138, column: 9, scope: !71)
!91 = !DILocation(line: 138, scope: !71)
!92 = !DILocation(line: 202, column: 21, scope: !71)
!93 = !DILocation(line: 142, column: 21, scope: !71)
!94 = !DILocation(line: 162, column: 21, scope: !71)
!95 = !DILocation(line: 158, column: 17, scope: !71)
!96 = !DILocation(line: 158, scope: !71)
!97 = !DILocation(line: 160, column: 21, scope: !71)
!98 = !DILocation(line: 160, scope: !71)
!99 = !DILocation(line: 162, scope: !71)
!100 = !DILocation(line: 178, column: 13, scope: !71)
!101 = !DILocation(line: 178, scope: !71)
!102 = !DILocation(line: 179, column: 13, scope: !71)
!103 = !DILocation(line: 179, scope: !71)
!104 = !DILocation(line: 180, column: 13, scope: !71)
!105 = !DILocation(line: 180, scope: !71)
