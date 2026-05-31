; ModuleID = 'bootstrap/stage2/src/stdlib/tui/backend.vl'
source_filename = "bootstrap/stage2/src/stdlib/tui/backend.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TUI_ATTR_NORMAL = constant i64 0
@TUI_ATTR_BOLD = constant i64 1
@TUI_ATTR_DIM = constant i64 2
@TUI_ATTR_REVERSE = constant i64 4
@TUI_ATTR_UNDERLINE = constant i64 8
@TUI_COLOR_DEFAULT = constant i64 0
@TUI_COLOR_RED = constant i64 1
@TUI_COLOR_GREEN = constant i64 2
@TUI_COLOR_YELLOW = constant i64 3
@TUI_COLOR_BLUE = constant i64 4
@TUI_COLOR_MAGENTA = constant i64 5
@TUI_COLOR_CYAN = constant i64 6
@TUI_COLOR_WHITE = constant i64 7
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

declare i64 @println(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @TuiSize.__field_get_rows(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %rows = load i64, ptr %f.ptr, align 8
  ret i64 %rows
}

define i64 @TuiSize.__field_set_rows(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TuiSize.__field_get_cols(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %cols = load i64, ptr %f.ptr, align 8
  ret i64 %cols
}

define i64 @TuiSize.__field_set_cols(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/tui/backend.vl", directory: ".")
