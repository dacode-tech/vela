; ModuleID = 'bootstrap/stage2/src/stdlib/tui/event.vl'
source_filename = "bootstrap/stage2/src/stdlib/tui/event.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TUI_KEY_UP = constant i64 256
@TUI_KEY_DOWN = constant i64 257
@TUI_KEY_RIGHT = constant i64 258
@TUI_KEY_LEFT = constant i64 259
@TUI_KEY_ENTER = constant i64 10
@TUI_KEY_SPACE = constant i64 32
@TUI_KEY_ESC = constant i64 27
@TUI_KEY_TAB = constant i64 9
@TUI_KEY_BACKSPACE = constant i64 127
@TUI_KEY_DELETE = constant i64 330
@TUI_KEY_HOME = constant i64 262
@TUI_KEY_END = constant i64 360
@TUI_KEY_PGUP = constant i64 339
@TUI_KEY_PGDN = constant i64 338
@TUI_KEY_F1 = constant i64 265
@TUI_KEY_EOF = constant i64 -1
@TUI_EVENT_NONE = constant i64 0
@TUI_EVENT_KEY = constant i64 1
@TUI_EVENT_RESIZE = constant i64 2
@TUI_EVENT_MOUSE = constant i64 3
@TUI_MOD_NONE = constant i64 0
@TUI_MOD_CTRL = constant i64 1
@TUI_MOD_ALT = constant i64 2
@TUI_MOD_SHIFT = constant i64 4

declare i64 @println(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @strlen(i64)

define i64 @TuiEvent.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @TuiEvent.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TuiEvent.__field_get_key(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %key = load i64, ptr %f.ptr, align 8
  ret i64 %key
}

define i64 @TuiEvent.__field_set_key(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TuiEvent.__field_get_mod_flags(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %mod_flags = load i64, ptr %f.ptr, align 8
  ret i64 %mod_flags
}

define i64 @TuiEvent.__field_set_mod_flags(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TuiEvent.__field_get_rows(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %rows = load i64, ptr %f.ptr, align 8
  ret i64 %rows
}

define i64 @TuiEvent.__field_set_rows(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TuiEvent.__field_get_cols(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %cols = load i64, ptr %f.ptr, align 8
  ret i64 %cols
}

define i64 @TuiEvent.__field_set_cols(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @tui_event_key(i64 %0) !dbg !2 {
entry:
  %key = alloca i64, align 8
  store i64 %0, ptr %key, align 8
  %e = alloca i64, align 8, !dbg !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !8
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !8
  store i64 1, ptr %field, align 8, !dbg !8
  %key1 = load i64, ptr %key, align 8, !dbg !8, !tbaa !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !8
  store i64 %key1, ptr %field2, align 8, !dbg !8
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !8
  store i64 0, ptr %field3, align 8, !dbg !8
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !8
  store i64 0, ptr %field4, align 8, !dbg !8
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !8
  store i64 0, ptr %field5, align 8, !dbg !8
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !8
  store i64 %struct.i64, ptr %e, align 8, !dbg !8, !tbaa !9
    #dbg_declare(ptr %e, !6, !DIExpression(), !13)
  %e6 = load i64, ptr %e, align 8, !dbg !14, !tbaa !9
  ret i64 %e6, !dbg !14
}

declare noalias ptr @malloc(i32)

define i64 @tui_event_key_mod(i64 %0, i64 %1) !dbg !15 {
entry:
  %key = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %key, align 8, !dbg !14
  %mods = alloca i64, align 8, !dbg !14
  store i64 %1, ptr %mods, align 8, !dbg !14
  %e = alloca i64, align 8, !dbg !18
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !18
  store i64 1, ptr %field, align 8, !dbg !18
  %key1 = load i64, ptr %key, align 8, !dbg !18, !tbaa !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !18
  store i64 %key1, ptr %field2, align 8, !dbg !18
  %mods3 = load i64, ptr %mods, align 8, !dbg !18, !tbaa !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !18
  store i64 %mods3, ptr %field4, align 8, !dbg !18
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !18
  store i64 0, ptr %field5, align 8, !dbg !18
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !18
  store i64 0, ptr %field6, align 8, !dbg !18
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !18
  store i64 %struct.i64, ptr %e, align 8, !dbg !18, !tbaa !9
    #dbg_declare(ptr %e, !17, !DIExpression(), !19)
  %e7 = load i64, ptr %e, align 8, !dbg !20, !tbaa !9
  ret i64 %e7, !dbg !20
}

define i64 @tui_event_resize(i64 %0, i64 %1) !dbg !21 {
entry:
  %rows = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %rows, align 8, !dbg !20
  %cols = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %cols, align 8, !dbg !20
  %e = alloca i64, align 8, !dbg !24
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 2, ptr %field, align 8, !dbg !24
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 0, ptr %field1, align 8, !dbg !24
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 0, ptr %field2, align 8, !dbg !24
  %rows3 = load i64, ptr %rows, align 8, !dbg !24, !tbaa !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !24
  store i64 %rows3, ptr %field4, align 8, !dbg !24
  %cols5 = load i64, ptr %cols, align 8, !dbg !24, !tbaa !9
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !24
  store i64 %cols5, ptr %field6, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  store i64 %struct.i64, ptr %e, align 8, !dbg !24, !tbaa !9
    #dbg_declare(ptr %e, !23, !DIExpression(), !25)
  %e7 = load i64, ptr %e, align 8, !dbg !26, !tbaa !9
  ret i64 %e7, !dbg !26
}

define i64 @tui_event_none() !dbg !27 {
entry:
  %e = alloca i64, align 8, !dbg !30
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 0, ptr %field, align 8, !dbg !30
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 0, ptr %field1, align 8, !dbg !30
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 0, ptr %field2, align 8, !dbg !30
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !30
  store i64 0, ptr %field3, align 8, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !30
  store i64 0, ptr %field4, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  store i64 %struct.i64, ptr %e, align 8, !dbg !30, !tbaa !9
    #dbg_declare(ptr %e, !29, !DIExpression(), !31)
  %e5 = load i64, ptr %e, align 8, !dbg !32, !tbaa !9
  ret i64 %e5, !dbg !32
}

define i64 @tui_event_is_key(i64 %0, i64 %1) !dbg !33 {
entry:
  %e = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %e, align 8, !dbg !32
  %k = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %k, align 8, !dbg !32
  %e1 = load i64, ptr %e, align 8, !dbg !32, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !32
  %kind = load i64, ptr %field, align 8, !dbg !32
  %ne = icmp ne i64 %kind, 1, !dbg !32
  %ne.i64 = zext i1 %ne to i64, !dbg !32
  %cond = trunc i64 %ne.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  ret i64 0, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %e2 = load i64, ptr %e, align 8, !dbg !35, !tbaa !9
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !35
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !35
  %key = load i64, ptr %field4, align 8, !dbg !35
  %k5 = load i64, ptr %k, align 8, !dbg !35, !tbaa !9
  %eq = icmp eq i64 %key, %k5, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  ret i64 %eq.i64, !dbg !35
}

define i64 @tui_event_is_any_key(i64 %0) !dbg !36 {
entry:
  %e = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %e, align 8, !dbg !35
  %e1 = load i64, ptr %e, align 8, !dbg !37, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %kind = load i64, ptr %field, align 8, !dbg !37
  %eq = icmp eq i64 %kind, 1, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  ret i64 %eq.i64, !dbg !37
}

define i64 @tui_event_is_resize(i64 %0) !dbg !38 {
entry:
  %e = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %e, align 8, !dbg !37
  %e1 = load i64, ptr %e, align 8, !dbg !39, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %kind = load i64, ptr %field, align 8, !dbg !39
  %eq = icmp eq i64 %kind, 2, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  ret i64 %eq.i64, !dbg !39
}

define i64 @tui_event_has_ctrl(i64 %0) !dbg !40 {
entry:
  %e = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %e, align 8, !dbg !39
  %e1 = load i64, ptr %e, align 8, !dbg !39, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !39
  %mod_flags = load i64, ptr %field, align 8, !dbg !39
  %div = sdiv i64 %mod_flags, 1, !dbg !39
  %e2 = load i64, ptr %e, align 8, !dbg !39, !tbaa !9
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !39
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !39
  %mod_flags5 = load i64, ptr %field4, align 8, !dbg !39
  %div6 = sdiv i64 %mod_flags5, 2, !dbg !39
  %mul = mul i64 %div6, 2, !dbg !39
  %sub = sub i64 %div, %mul, !dbg !39
  %ne = icmp ne i64 %sub, 0, !dbg !39
  %ne.i64 = zext i1 %ne to i64, !dbg !39
  %cond = trunc i64 %ne.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i64 1, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  ret i64 0, !dbg !42
}

define i64 @tui_event_has_alt(i64 %0) !dbg !43 {
entry:
  %e = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %e, align 8, !dbg !42
  %e1 = load i64, ptr %e, align 8, !dbg !42, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !42
  %mod_flags = load i64, ptr %field, align 8, !dbg !42
  %div = sdiv i64 %mod_flags, 2, !dbg !42
  %e2 = load i64, ptr %e, align 8, !dbg !42, !tbaa !9
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !42
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !42
  %mod_flags5 = load i64, ptr %field4, align 8, !dbg !42
  %div6 = sdiv i64 %mod_flags5, 4, !dbg !42
  %mul = mul i64 %div6, 2, !dbg !42
  %sub = sub i64 %div, %mul, !dbg !42
  %ne = icmp ne i64 %sub, 0, !dbg !42
  %ne.i64 = zext i1 %ne to i64, !dbg !42
  %cond = trunc i64 %ne.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i64 1, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  ret i64 0, !dbg !45
}

define i64 @tui_event_has_shift(i64 %0) !dbg !46 {
entry:
  %e = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %e, align 8, !dbg !45
  %e1 = load i64, ptr %e, align 8, !dbg !45, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  %mod_flags = load i64, ptr %field, align 8, !dbg !45
  %div = sdiv i64 %mod_flags, 4, !dbg !45
  %e2 = load i64, ptr %e, align 8, !dbg !45, !tbaa !9
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !45
  %mod_flags5 = load i64, ptr %field4, align 8, !dbg !45
  %div6 = sdiv i64 %mod_flags5, 8, !dbg !45
  %mul = mul i64 %div6, 2, !dbg !45
  %sub = sub i64 %div, %mul, !dbg !45
  %ne = icmp ne i64 %sub, 0, !dbg !45
  %ne.i64 = zext i1 %ne to i64, !dbg !45
  %cond = trunc i64 %ne.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 1, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  ret i64 0, !dbg !48
}

define i64 @tui_event_char(i64 %0) !dbg !49 {
entry:
  %e = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %e, align 8, !dbg !48
  %e1 = load i64, ptr %e, align 8, !dbg !48, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  %kind = load i64, ptr %field, align 8, !dbg !48
  %ne = icmp ne i64 %kind, 1, !dbg !48
  %ne.i64 = zext i1 %ne to i64, !dbg !48
  %cond = trunc i64 %ne.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  ret i64 0, !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %e2 = load i64, ptr %e, align 8, !dbg !50, !tbaa !9
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !50
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !50
  %key = load i64, ptr %field4, align 8, !dbg !50
  %ge = icmp sge i64 %key, 32, !dbg !50
  %ge.i64 = zext i1 %ge to i64, !dbg !50
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !50
  br i1 %cond5, label %then6, label %else7, !dbg !50

then6:                                            ; preds = %merge
  %e9 = load i64, ptr %e, align 8, !dbg !50, !tbaa !9
  %s.ptr10 = inttoptr i64 %e9 to ptr, !dbg !50
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !50
  %key12 = load i64, ptr %field11, align 8, !dbg !50
  %lt = icmp slt i64 %key12, 127, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond13, label %then14, label %else15, !dbg !50

else7:                                            ; preds = %merge
  br label %merge8, !dbg !51

merge8:                                           ; preds = %else7, %merge16
  %ifval = phi i64 [ 0, %merge16 ], [ 0, %else7 ], !dbg !51
  ret i64 0, !dbg !52

then14:                                           ; preds = %then6
  %e17 = load i64, ptr %e, align 8, !dbg !51, !tbaa !9
  %s.ptr18 = inttoptr i64 %e17 to ptr, !dbg !51
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !51
  %key20 = load i64, ptr %field19, align 8, !dbg !51
  ret i64 %key20, !dbg !51

else15:                                           ; preds = %then6
  br label %merge16, !dbg !51

merge16:                                          ; preds = %else15
  br label %merge8, !dbg !51
}

define i64 @tui_event_is_nav(i64 %0) !dbg !53 {
entry:
  %e = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %e, align 8, !dbg !52
  %e1 = load i64, ptr %e, align 8, !dbg !52, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !52
  %kind = load i64, ptr %field, align 8, !dbg !52
  %ne = icmp ne i64 %kind, 1, !dbg !52
  %ne.i64 = zext i1 %ne to i64, !dbg !52
  %cond = trunc i64 %ne.i64 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i64 0, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %e2 = load i64, ptr %e, align 8, !dbg !54, !tbaa !9
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !54
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !54
  %key = load i64, ptr %field4, align 8, !dbg !54
  %eq = icmp eq i64 %key, 256, !dbg !54
  %eq.i64 = zext i1 %eq to i64, !dbg !54
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !54
  br i1 %cond5, label %then6, label %else7, !dbg !54

then6:                                            ; preds = %merge
  ret i64 1, !dbg !55

else7:                                            ; preds = %merge
  br label %merge8, !dbg !55

merge8:                                           ; preds = %else7
  %e9 = load i64, ptr %e, align 8, !dbg !55, !tbaa !9
  %s.ptr10 = inttoptr i64 %e9 to ptr, !dbg !55
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !55
  %key12 = load i64, ptr %field11, align 8, !dbg !55
  %eq13 = icmp eq i64 %key12, 257, !dbg !55
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !55
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !55
  br i1 %cond15, label %then16, label %else17, !dbg !55

then16:                                           ; preds = %merge8
  ret i64 1, !dbg !56

else17:                                           ; preds = %merge8
  br label %merge18, !dbg !56

merge18:                                          ; preds = %else17
  %e19 = load i64, ptr %e, align 8, !dbg !56, !tbaa !9
  %s.ptr20 = inttoptr i64 %e19 to ptr, !dbg !56
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !56
  %key22 = load i64, ptr %field21, align 8, !dbg !56
  %eq23 = icmp eq i64 %key22, 259, !dbg !56
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !56
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !56
  br i1 %cond25, label %then26, label %else27, !dbg !56

then26:                                           ; preds = %merge18
  ret i64 1, !dbg !57

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !57

merge28:                                          ; preds = %else27
  %e29 = load i64, ptr %e, align 8, !dbg !57, !tbaa !9
  %s.ptr30 = inttoptr i64 %e29 to ptr, !dbg !57
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !57
  %key32 = load i64, ptr %field31, align 8, !dbg !57
  %eq33 = icmp eq i64 %key32, 258, !dbg !57
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !57
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !57
  br i1 %cond35, label %then36, label %else37, !dbg !57

then36:                                           ; preds = %merge28
  ret i64 1, !dbg !58

else37:                                           ; preds = %merge28
  br label %merge38, !dbg !58

merge38:                                          ; preds = %else37
  %e39 = load i64, ptr %e, align 8, !dbg !58, !tbaa !9
  %s.ptr40 = inttoptr i64 %e39 to ptr, !dbg !58
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !58
  %key42 = load i64, ptr %field41, align 8, !dbg !58
  %eq43 = icmp eq i64 %key42, 262, !dbg !58
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !58
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !58
  br i1 %cond45, label %then46, label %else47, !dbg !58

then46:                                           ; preds = %merge38
  ret i64 1, !dbg !59

else47:                                           ; preds = %merge38
  br label %merge48, !dbg !59

merge48:                                          ; preds = %else47
  %e49 = load i64, ptr %e, align 8, !dbg !59, !tbaa !9
  %s.ptr50 = inttoptr i64 %e49 to ptr, !dbg !59
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !59
  %key52 = load i64, ptr %field51, align 8, !dbg !59
  %eq53 = icmp eq i64 %key52, 360, !dbg !59
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !59
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !59
  br i1 %cond55, label %then56, label %else57, !dbg !59

then56:                                           ; preds = %merge48
  ret i64 1, !dbg !60

else57:                                           ; preds = %merge48
  br label %merge58, !dbg !60

merge58:                                          ; preds = %else57
  %e59 = load i64, ptr %e, align 8, !dbg !60, !tbaa !9
  %s.ptr60 = inttoptr i64 %e59 to ptr, !dbg !60
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !60
  %key62 = load i64, ptr %field61, align 8, !dbg !60
  %eq63 = icmp eq i64 %key62, 339, !dbg !60
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !60
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !60
  br i1 %cond65, label %then66, label %else67, !dbg !60

then66:                                           ; preds = %merge58
  ret i64 1, !dbg !61

else67:                                           ; preds = %merge58
  br label %merge68, !dbg !61

merge68:                                          ; preds = %else67
  %e69 = load i64, ptr %e, align 8, !dbg !61, !tbaa !9
  %s.ptr70 = inttoptr i64 %e69 to ptr, !dbg !61
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 1, !dbg !61
  %key72 = load i64, ptr %field71, align 8, !dbg !61
  %eq73 = icmp eq i64 %key72, 338, !dbg !61
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !61
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !61
  br i1 %cond75, label %then76, label %else77, !dbg !61

then76:                                           ; preds = %merge68
  ret i64 1, !dbg !62

else77:                                           ; preds = %merge68
  br label %merge78, !dbg !62

merge78:                                          ; preds = %else77
  ret i64 0, !dbg !63
}

define i64 @tui_event_is_quit(i64 %0) !dbg !64 {
entry:
  %e = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %e, align 8, !dbg !63
  %e1 = load i64, ptr %e, align 8, !dbg !63, !tbaa !9
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %kind = load i64, ptr %field, align 8, !dbg !63
  %ne = icmp ne i64 %kind, 1, !dbg !63
  %ne.i64 = zext i1 %ne to i64, !dbg !63
  %cond = trunc i64 %ne.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  ret i64 0, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %e2 = load i64, ptr %e, align 8, !dbg !65, !tbaa !9
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !65
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !65
  %key = load i64, ptr %field4, align 8, !dbg !65
  %eq = icmp eq i64 %key, 3, !dbg !65
  %eq.i64 = zext i1 %eq to i64, !dbg !65
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !65
  br i1 %cond5, label %then6, label %else7, !dbg !65

then6:                                            ; preds = %merge
  ret i64 1, !dbg !66

else7:                                            ; preds = %merge
  br label %merge8, !dbg !66

merge8:                                           ; preds = %else7
  %e9 = load i64, ptr %e, align 8, !dbg !66, !tbaa !9
  %s.ptr10 = inttoptr i64 %e9 to ptr, !dbg !66
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !66
  %key12 = load i64, ptr %field11, align 8, !dbg !66
  %eq13 = icmp eq i64 %key12, 4, !dbg !66
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !66
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !66
  br i1 %cond15, label %then16, label %else17, !dbg !66

then16:                                           ; preds = %merge8
  ret i64 1, !dbg !67

else17:                                           ; preds = %merge8
  br label %merge18, !dbg !67

merge18:                                          ; preds = %else17
  %e19 = load i64, ptr %e, align 8, !dbg !67, !tbaa !9
  %s.ptr20 = inttoptr i64 %e19 to ptr, !dbg !67
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !67
  %key22 = load i64, ptr %field21, align 8, !dbg !67
  %eq23 = icmp eq i64 %key22, -1, !dbg !67
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !67
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !67
  br i1 %cond25, label %then26, label %else27, !dbg !67

then26:                                           ; preds = %merge18
  ret i64 1, !dbg !68

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !68

merge28:                                          ; preds = %else27
  %e29 = load i64, ptr %e, align 8, !dbg !68, !tbaa !9
  %s.ptr30 = inttoptr i64 %e29 to ptr, !dbg !68
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !68
  %key32 = load i64, ptr %field31, align 8, !dbg !68
  %eq33 = icmp eq i64 %key32, 99, !dbg !68
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !68
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !68
  br i1 %cond35, label %then36, label %else37, !dbg !68

then36:                                           ; preds = %merge28
  %e39 = load i64, ptr %e, align 8, !dbg !68, !tbaa !9
  %call = call i64 @tui_event_has_ctrl(i64 %e39), !dbg !68
  %cond40 = trunc i64 %call to i1, !dbg !68
  br i1 %cond40, label %then41, label %else42, !dbg !68

else37:                                           ; preds = %merge28
  br label %merge38, !dbg !69

merge38:                                          ; preds = %else37, %merge43
  %ifval = phi i64 [ 0, %merge43 ], [ 0, %else37 ], !dbg !69
  %e44 = load i64, ptr %e, align 8, !dbg !69, !tbaa !9
  %s.ptr45 = inttoptr i64 %e44 to ptr, !dbg !69
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !69
  %key47 = load i64, ptr %field46, align 8, !dbg !69
  %eq48 = icmp eq i64 %key47, 100, !dbg !69
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !69
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !69
  br i1 %cond50, label %then51, label %else52, !dbg !69

then41:                                           ; preds = %then36
  ret i64 1, !dbg !69

else42:                                           ; preds = %then36
  br label %merge43, !dbg !69

merge43:                                          ; preds = %else42
  br label %merge38, !dbg !69

then51:                                           ; preds = %merge38
  %e54 = load i64, ptr %e, align 8, !dbg !69, !tbaa !9
  %call55 = call i64 @tui_event_has_ctrl(i64 %e54), !dbg !69
  %cond56 = trunc i64 %call55 to i1, !dbg !69
  br i1 %cond56, label %then57, label %else58, !dbg !69

else52:                                           ; preds = %merge38
  br label %merge53, !dbg !70

merge53:                                          ; preds = %else52, %merge59
  %ifval60 = phi i64 [ 0, %merge59 ], [ 0, %else52 ], !dbg !70
  ret i64 0, !dbg !71

then57:                                           ; preds = %then51
  ret i64 1, !dbg !70

else58:                                           ; preds = %then51
  br label %merge59, !dbg !70

merge59:                                          ; preds = %else58
  br label %merge53, !dbg !70
}

define i64 @tui_event_from_raw(i64 %0) !dbg !72 {
entry:
  %raw_key = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %raw_key, align 8, !dbg !71
  %raw_key1 = load i64, ptr %raw_key, align 8, !dbg !71, !tbaa !9
  %ge = icmp sge i64 %raw_key1, 1, !dbg !71
  %ge.i64 = zext i1 %ge to i64, !dbg !71
  %cond = trunc i64 %ge.i64 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

then:                                             ; preds = %entry
  %raw_key2 = load i64, ptr %raw_key, align 8, !dbg !71, !tbaa !9
  %le = icmp sle i64 %raw_key2, 26, !dbg !71
  %le.i64 = zext i1 %le to i64, !dbg !71
  %cond3 = trunc i64 %le.i64 to i1, !dbg !71
  br i1 %cond3, label %then4, label %else5, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !75
  %raw_key8 = load i64, ptr %raw_key, align 8, !dbg !76, !tbaa !9
  %call9 = call i64 @tui_event_key(i64 %raw_key8), !dbg !76
  ret i64 %call9, !dbg !76

then4:                                            ; preds = %then
  %raw_key7 = load i64, ptr %raw_key, align 8, !dbg !77, !tbaa !9
  %add = add i64 %raw_key7, 96, !dbg !77
  %letter = alloca i64, align 8, !dbg !77
  store i64 %add, ptr %letter, align 8, !dbg !77
    #dbg_declare(ptr %letter, !74, !DIExpression(), !78)
  %call = call i64 @tui_event_key_mod(i64 %add, i64 1), !dbg !75
  ret i64 %call, !dbg !75

else5:                                            ; preds = %then
  br label %merge6, !dbg !75

merge6:                                           ; preds = %else5
  br label %merge, !dbg !75
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/tui/event.vl", directory: ".")
!2 = distinct !DISubprogram(name: "tui_event_key", linkageName: "tui_event_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "e", scope: !2, file: !1, line: 50, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 50, column: 5, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 50, scope: !2)
!14 = !DILocation(line: 51, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "tui_event_key_mod", linkageName: "tui_event_key_mod", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17}
!17 = !DILocalVariable(name: "e", scope: !15, file: !1, line: 55, type: !7)
!18 = !DILocation(line: 55, column: 5, scope: !15)
!19 = !DILocation(line: 55, scope: !15)
!20 = !DILocation(line: 56, column: 5, scope: !15)
!21 = distinct !DISubprogram(name: "tui_event_resize", linkageName: "tui_event_resize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23}
!23 = !DILocalVariable(name: "e", scope: !21, file: !1, line: 60, type: !7)
!24 = !DILocation(line: 60, column: 5, scope: !21)
!25 = !DILocation(line: 60, scope: !21)
!26 = !DILocation(line: 61, column: 5, scope: !21)
!27 = distinct !DISubprogram(name: "tui_event_none", linkageName: "tui_event_none", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "e", scope: !27, file: !1, line: 65, type: !7)
!30 = !DILocation(line: 65, column: 5, scope: !27)
!31 = !DILocation(line: 65, scope: !27)
!32 = !DILocation(line: 66, column: 5, scope: !27)
!33 = distinct !DISubprogram(name: "tui_event_is_key", linkageName: "tui_event_is_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 70, column: 34, scope: !33)
!35 = !DILocation(line: 71, column: 5, scope: !33)
!36 = distinct !DISubprogram(name: "tui_event_is_any_key", linkageName: "tui_event_is_any_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 75, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "tui_event_is_resize", linkageName: "tui_event_is_resize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 79, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "tui_event_has_ctrl", linkageName: "tui_event_has_ctrl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 84, column: 9, scope: !40)
!42 = !DILocation(line: 86, column: 5, scope: !40)
!43 = distinct !DISubprogram(name: "tui_event_has_alt", linkageName: "tui_event_has_alt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 91, column: 9, scope: !43)
!45 = !DILocation(line: 93, column: 5, scope: !43)
!46 = distinct !DISubprogram(name: "tui_event_has_shift", linkageName: "tui_event_has_shift", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 98, column: 9, scope: !46)
!48 = !DILocation(line: 100, column: 5, scope: !46)
!49 = distinct !DISubprogram(name: "tui_event_char", linkageName: "tui_event_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 104, column: 34, scope: !49)
!51 = !DILocation(line: 107, column: 13, scope: !49)
!52 = !DILocation(line: 110, column: 5, scope: !49)
!53 = distinct !DISubprogram(name: "tui_event_is_nav", linkageName: "tui_event_is_nav", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 114, column: 34, scope: !53)
!55 = !DILocation(line: 115, column: 30, scope: !53)
!56 = !DILocation(line: 116, column: 32, scope: !53)
!57 = !DILocation(line: 117, column: 32, scope: !53)
!58 = !DILocation(line: 118, column: 33, scope: !53)
!59 = !DILocation(line: 119, column: 32, scope: !53)
!60 = !DILocation(line: 120, column: 31, scope: !53)
!61 = !DILocation(line: 121, column: 32, scope: !53)
!62 = !DILocation(line: 122, column: 32, scope: !53)
!63 = !DILocation(line: 123, column: 5, scope: !53)
!64 = distinct !DISubprogram(name: "tui_event_is_quit", linkageName: "tui_event_is_quit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 127, column: 34, scope: !64)
!66 = !DILocation(line: 129, column: 21, scope: !64)
!67 = !DILocation(line: 130, column: 21, scope: !64)
!68 = !DILocation(line: 131, column: 31, scope: !64)
!69 = !DILocation(line: 134, column: 36, scope: !64)
!70 = !DILocation(line: 137, column: 36, scope: !64)
!71 = !DILocation(line: 139, column: 5, scope: !64)
!72 = distinct !DISubprogram(name: "tui_event_from_raw", linkageName: "tui_event_from_raw", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !73)
!73 = !{!74}
!74 = !DILocalVariable(name: "letter", scope: !72, file: !1, line: 145, type: !7)
!75 = !DILocation(line: 146, column: 13, scope: !72)
!76 = !DILocation(line: 149, column: 5, scope: !72)
!77 = !DILocation(line: 145, column: 13, scope: !72)
!78 = !DILocation(line: 145, scope: !72)
