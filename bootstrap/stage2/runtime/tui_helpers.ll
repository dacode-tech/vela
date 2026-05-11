; tui_helpers.ll — Terminal TUI primitives for vela configure
;
; Provides:
;   tui_enter_raw_mode / tui_exit_raw_mode — terminal mode switching
;   tui_read_key — key reading with arrow key decoding
;   tui_esc_str — ESC character as string (for ANSI sequences)
;   tui_clear_screen / tui_move_cursor — screen control
;   tui_hide_cursor / tui_show_cursor — cursor visibility
;   conf_buf_set / conf_buf_get — i64 array helpers
;   conf_buf_set_str — store string pointer in array

; --- External declarations ---
declare i32 @system(ptr)
declare i64 @read(i32, ptr, i64)
declare i64 @write(i32, ptr, i64)
declare i32 @atexit(ptr)
declare i32 @snprintf(ptr, i64, ptr, ...)

; --- String constants ---
@.stty_raw = private constant [15 x i8] c"stty raw -echo\00"
@.stty_sane = private constant [10 x i8] c"stty sane\00"
@.esc_s = private constant [2 x i8] c"\1B\00"
@.clear_s = private constant [8 x i8] c"\1B[2J\1B[H\00"
@.hide_cur = private constant [7 x i8] c"\1B[?25l\00"
@.show_cur = private constant [7 x i8] c"\1B[?25h\00"
@.cursor_fmt = private constant [9 x i8] c"\1B[%d;%dH\00"

; --- Raw mode tracking ---
@tui_raw_flag = internal global i8 0

define internal void @_tui_atexit() {
  %f = load i8, ptr @tui_raw_flag
  %on = icmp ne i8 %f, 0
  br i1 %on, label %restore, label %done
restore:
  call i32 @system(ptr @.stty_sane)
  store i8 0, ptr @tui_raw_flag
  call i64 @write(i32 1, ptr @.show_cur, i64 6)
  br label %done
done:
  ret void
}

define void @tui_enter_raw_mode() {
  call i32 @atexit(ptr @_tui_atexit)
  call i32 @system(ptr @.stty_raw)
  store i8 1, ptr @tui_raw_flag
  ret void
}

define void @tui_exit_raw_mode() {
  call i32 @system(ptr @.stty_sane)
  store i8 0, ptr @tui_raw_flag
  ret void
}

; --- Key reading ---
; Returns: ASCII for normal keys, 256=Up 257=Down 258=Right 259=Left, -1=EOF
define i64 @tui_read_key() {
entry:
  %buf = alloca [4 x i8]
  %n1 = call i64 @read(i32 0, ptr %buf, i64 1)
  %ok1 = icmp sgt i64 %n1, 0
  br i1 %ok1, label %byte0, label %eof
byte0:
  %b0 = load i8, ptr %buf
  %c0 = zext i8 %b0 to i64
  %esc = icmp eq i64 %c0, 27
  br i1 %esc, label %rd1, label %ret_c
rd1:
  %p1 = getelementptr i8, ptr %buf, i64 1
  %n2 = call i64 @read(i32 0, ptr %p1, i64 1)
  %ok2 = icmp sgt i64 %n2, 0
  br i1 %ok2, label %byte1, label %ret_e
byte1:
  %b1 = load i8, ptr %p1
  %c1 = zext i8 %b1 to i64
  %brk = icmp eq i64 %c1, 91
  br i1 %brk, label %rd2, label %ret_e
rd2:
  %p2 = getelementptr i8, ptr %buf, i64 2
  %n3 = call i64 @read(i32 0, ptr %p2, i64 1)
  %ok3 = icmp sgt i64 %n3, 0
  br i1 %ok3, label %byte2, label %ret_e
byte2:
  %b2 = load i8, ptr %p2
  %c2 = zext i8 %b2 to i64
  ; A=65->256(Up), B=66->257(Down), C=67->258(Right), D=68->259(Left)
  %off = sub i64 %c2, 65
  %code = add i64 %off, 256
  %v = icmp ule i64 %off, 3
  br i1 %v, label %ret_a, label %ret_e
ret_a:
  ret i64 %code
ret_e:
  ret i64 27
ret_c:
  ret i64 %c0
eof:
  ret i64 -1
}

; --- ANSI helpers ---
define ptr @tui_esc_str() {
  ret ptr @.esc_s
}

define void @tui_clear_screen() {
  call i64 @write(i32 1, ptr @.clear_s, i64 7)
  ret void
}

define void @tui_hide_cursor() {
  call i64 @write(i32 1, ptr @.hide_cur, i64 6)
  ret void
}

define void @tui_show_cursor() {
  call i64 @write(i32 1, ptr @.show_cur, i64 6)
  ret void
}

define void @tui_move_cursor(i64 %row, i64 %col) {
  %buf = alloca [32 x i8]
  %r = trunc i64 %row to i32
  %c = trunc i64 %col to i32
  %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %buf, i64 32, ptr @.cursor_fmt, i32 %r, i32 %c)
  %len = sext i32 %n to i64
  call i64 @write(i32 1, ptr %buf, i64 %len)
  ret void
}

; --- Buffer helpers for parallel array storage ---

; Store i64 at buf[idx*8]
define void @conf_buf_set(ptr %buf, i64 %idx, i64 %val) {
  %off = mul i64 %idx, 8
  %addr = getelementptr i8, ptr %buf, i64 %off
  store i64 %val, ptr %addr
  ret void
}

; Load i64 from buf[idx*8]
define i64 @conf_buf_get(ptr %buf, i64 %idx) {
  %off = mul i64 %idx, 8
  %addr = getelementptr i8, ptr %buf, i64 %off
  %val = load i64, ptr %addr
  ret i64 %val
}

; Store string data pointer at buf[idx*8]
; In typed ABI, string argument arrives as ptr to character data.
define void @conf_buf_set_str(ptr %buf, i64 %idx, ptr %str) {
  %off = mul i64 %idx, 8
  %addr = getelementptr i8, ptr %buf, i64 %off
  %val = ptrtoint ptr %str to i64
  store i64 %val, ptr %addr
  ret void
}

; --- Portable file I/O for config saving ---
; Uses fopen/fwrite/fclose instead of open() to avoid platform-specific flags.
declare ptr @fopen(ptr, ptr)
declare i64 @fwrite(ptr, i64, i64, ptr)
declare i32 @fclose(ptr)
declare i32 @ioctl(i32, i64, ...)

@.mode_w = private constant [2 x i8] c"w\00"

; --- Generic write helpers for ANSI backend ---

; Write a null-terminated string to stdout
define void @__tui_write_str(ptr %s) {
  %len = call i64 @strlen(ptr %s)
  call i64 @write(i32 1, ptr %s, i64 %len)
  ret void
}

declare i64 @strlen(ptr)

; Write a single byte to stdout
define void @__tui_write_byte(i64 %b) {
  %buf = alloca i8
  %c = trunc i64 %b to i8
  store i8 %c, ptr %buf
  call i64 @write(i32 1, ptr %buf, i64 1)
  ret void
}

; Get terminal size via ioctl TIOCGWINSZ
; struct winsize { unsigned short ws_row, ws_col, ws_xpixel, ws_ypixel; }
; TIOCGWINSZ on macOS/ARM64 = 0x40087468, on Linux = 0x5413
define void @__tui_get_terminal_size(ptr %rows, ptr %cols) {
  %ws = alloca [8 x i8]
  ; Try macOS ioctl first (0x40087468)
  %r1 = call i32 (i32, i64, ...) @ioctl(i32 1, i64 1074295912, ptr %ws)
  %ok1 = icmp eq i32 %r1, 0
  br i1 %ok1, label %read_ws, label %try_linux
try_linux:
  ; Try Linux ioctl (0x5413)
  %r2 = call i32 (i32, i64, ...) @ioctl(i32 1, i64 21523, ptr %ws)
  %ok2 = icmp eq i32 %r2, 0
  br i1 %ok2, label %read_ws, label %fallback
read_ws:
  ; ws_row at offset 0 (u16), ws_col at offset 2 (u16)
  %row_ptr = getelementptr i8, ptr %ws, i64 0
  %row16 = load i16, ptr %row_ptr
  %row = zext i16 %row16 to i64
  store i64 %row, ptr %rows
  %col_ptr = getelementptr i8, ptr %ws, i64 2
  %col16 = load i16, ptr %col_ptr
  %col = zext i16 %col16 to i64
  store i64 %col, ptr %cols
  ret void
fallback:
  ; Default 24x80
  store i64 24, ptr %rows
  store i64 80, ptr %cols
  ret void
}

; Open a file for writing (creates/truncates). Returns FILE* as i64, 0 on error.
define i64 @conf_fopen_write(ptr %path) {
  %fp = call ptr @fopen(ptr %path, ptr @.mode_w)
  %r = ptrtoint ptr %fp to i64
  ret i64 %r
}

; Write data to FILE*. Returns bytes written.
define i64 @conf_fwrite(ptr %data, i64 %len, i64 %fp_val) {
  %fp = inttoptr i64 %fp_val to ptr
  %n = call i64 @fwrite(ptr %data, i64 1, i64 %len, ptr %fp)
  ret i64 %n
}

; Close FILE*.
define void @conf_fclose(i64 %fp_val) {
  %fp = inttoptr i64 %fp_val to ptr
  call i32 @fclose(ptr %fp)
  ret void
}
