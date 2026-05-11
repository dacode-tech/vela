; ncurses_ffi.ll — LLVM IR shims for ncurses library
;
; Provides Vela-callable wrappers around ncurses functions.
; Link with -lncurses to resolve at link time.
;
; ncurses uses a global WINDOW* (stdscr) for most operations.
; We store it after initscr() and use it implicitly.

; --- External ncurses declarations ---
declare ptr @initscr()
declare i32 @endwin()
declare i32 @refresh()
declare i32 @clear()
declare i32 @move(i32, i32)
declare i32 @addstr(ptr)
declare i32 @mvaddstr(i32, i32, ptr)
declare i32 @getch()
declare i32 @noecho()
declare i32 @cbreak()
declare i32 @raw()
declare i32 @keypad(ptr, i32)
declare i32 @curs_set(i32)
declare i32 @start_color()
declare i32 @init_pair(i16, i16, i16)
declare i32 @has_colors()
declare i32 @nodelay(ptr, i32)
declare i32 @attron(i32)
declare i32 @attroff(i32)

; ncurses LINES/COLS globals (set by initscr, updated by resize)
@LINES = external global i32
@COLS = external global i32

; stdscr pointer (set by initscr)
@.ncurses_stdscr = internal global ptr null

; --- Vela-callable wrappers ---

define i64 @ncurses_initscr() {
    %w = call ptr @initscr()
    store ptr %w, ptr @.ncurses_stdscr
    ret i64 0
}

define void @ncurses_endwin() {
    call i32 @endwin()
    ret void
}

define void @ncurses_refresh() {
    call i32 @refresh()
    ret void
}

define void @ncurses_clear() {
    call i32 @clear()
    ret void
}

define void @ncurses_move(i64 %row, i64 %col) {
    %r = trunc i64 %row to i32
    %c = trunc i64 %col to i32
    call i32 @move(i32 %r, i32 %c)
    ret void
}

define void @ncurses_addstr(ptr %s) {
    call i32 @addstr(ptr %s)
    ret void
}

define void @ncurses_mvaddstr(i64 %row, i64 %col, ptr %s) {
    %r = trunc i64 %row to i32
    %c = trunc i64 %col to i32
    call i32 @mvaddstr(i32 %r, i32 %c, ptr %s)
    ret void
}

define i64 @ncurses_getch() {
    %ch = call i32 @getch()
    %ext = sext i32 %ch to i64
    ret i64 %ext
}

define i64 @ncurses_getmaxy() {
    %v = load i32, ptr @LINES
    %ext = sext i32 %v to i64
    ret i64 %ext
}

define i64 @ncurses_getmaxx() {
    %v = load i32, ptr @COLS
    %ext = sext i32 %v to i64
    ret i64 %ext
}

define void @ncurses_attron(i64 %attr) {
    %a = trunc i64 %attr to i32
    call i32 @attron(i32 %a)
    ret void
}

define void @ncurses_attroff(i64 %attr) {
    %a = trunc i64 %attr to i32
    call i32 @attroff(i32 %a)
    ret void
}

define void @ncurses_noecho() {
    call i32 @noecho()
    ret void
}

define void @ncurses_cbreak() {
    call i32 @cbreak()
    ret void
}

define void @ncurses_raw() {
    call i32 @raw()
    ret void
}

define void @ncurses_keypad(i64 %flag) {
    %scr = load ptr, ptr @.ncurses_stdscr
    %f = trunc i64 %flag to i32
    call i32 @keypad(ptr %scr, i32 %f)
    ret void
}

define void @ncurses_curs_set(i64 %vis) {
    %v = trunc i64 %vis to i32
    call i32 @curs_set(i32 %v)
    ret void
}

define void @ncurses_start_color() {
    call i32 @start_color()
    ret void
}

define void @ncurses_init_pair(i64 %pair, i64 %fg, i64 %bg) {
    %p = trunc i64 %pair to i16
    %f = trunc i64 %fg to i16
    %b = trunc i64 %bg to i16
    call i32 @init_pair(i16 %p, i16 %f, i16 %b)
    ret void
}

define i64 @ncurses_has_colors() {
    %r = call i32 @has_colors()
    %ext = sext i32 %r to i64
    ret i64 %ext
}

; COLOR_PAIR(n) = (n << 8) in standard ncurses
define i64 @ncurses_color_pair(i64 %n) {
    %shifted = shl i64 %n, 8
    ret i64 %shifted
}

define void @ncurses_nodelay(i64 %flag) {
    %scr = load ptr, ptr @.ncurses_stdscr
    %f = trunc i64 %flag to i32
    call i32 @nodelay(ptr %scr, i32 %f)
    ret void
}
