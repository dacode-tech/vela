# TUI Library — `std.tui` with ncurses backend + menuconfig

DEC-075 (Kconfig-style build configuration). Build a proper TUI library with
backend abstraction, then use it to implement a full `vela configure` menuconfig
dialog.

## Current State
- `configure_tui.vl` (209 LOC) — basic feature toggle TUI using raw ANSI via tui_helpers.ll
- `tui_helpers.ll` (189 LOC) — terminal primitives: raw mode, key read, cursor, ANSI write
- `configure_cli.vl` (700 LOC) — feature scanning, CLI interface, config save/load
- Tests t482–t488 cover feature/config parsing; no TUI-interaction tests exist
- No ncurses dependency anywhere in the project currently

## Architecture (3 layers)

```
┌──────────────────────────────────────────────────┐
│  Application (vela configure menuconfig)         │
├──────────────────────────────────────────────────┤
│  Widgets: Menu, Dialog, List, Input, StatusBar   │
├──────────────────────────────────────────────────┤
│  App loop: render → event → dispatch → rerender  │
├──────────────────────────────────────────────────┤
│  Backend trait: init, clear, print, color, event │
├────────────────────┬─────────────────────────────┤
│  backend_ncurses   │  backend_ansi (fallback)    │
│  (libncurses FFI)  │  (pure ANSI escape codes)   │
└────────────────────┴─────────────────────────────┘

Selected at compile time: @config("tui_backend", "ncurses")
Default: ansi (zero external deps)
```

## Design Inspirations
- **Go:** tview (flex layout + widget focus), bubbletea (Elm-like: Model/Update/View)
- **Rust:** ratatui (immediate-mode rendering to buffer, backend swap)
- **Linux:** dialog/whiptail/menuconfig (nested menus, help pane, search)

Key insight: Ratatui's "render to buffer, then flush diff" model is ideal for
Vela's explicit-cost philosophy — the buffer is arena-allocated, the diff is
the only I/O, and it's testable without a terminal.

## Tasks (T1–T8)

### T1 — Backend trait + ncurses FFI bindings
- `bootstrap/stage2/src/stdlib/tui/backend.vl` — Backend trait interface
  - `fn tui_backend_init() void`
  - `fn tui_backend_shutdown() void`
  - `fn tui_backend_clear() void`
  - `fn tui_backend_size() TuiSize` (rows, cols)
  - `fn tui_backend_move_cursor(row: i64, col: i64) void`
  - `fn tui_backend_print(s: string) void`
  - `fn tui_backend_set_attr(attr: i64) void` (bold, dim, reverse, color)
  - `fn tui_backend_read_event() TuiEvent`
  - `fn tui_backend_flush() void`
- `bootstrap/stage2/src/stdlib/tui/backend_ncurses.vl` — ncurses impl
  - Foreign declarations for: initscr, endwin, refresh, clear, mvprintw,
    getch, getmaxy, getmaxx, attron, attroff, start_color, init_pair,
    curs_set, noecho, cbreak, keypad, raw, nodelay, has_colors, COLS, LINES
  - Wraps each into tui_backend_* interface
- `bootstrap/stage2/runtime/ncurses_ffi.ll` — LLVM IR shims for C calls
  - declare ptr @initscr(), declare void @endwin(), etc.
  - Global `@stdscr` pointer storage
- Gated: only compiled when `@config("tui_backend", "ncurses")` is set
- **LOC target:** ~400
- **Deps:** none (first task)

### T2 — Event model
- `bootstrap/stage2/src/stdlib/tui/event.vl`
  - `enum TuiEventKind { Key, Mouse, Resize, None }`
  - `struct TuiEvent { kind: TuiEventKind, key: i64, mod_flags: i64 }`
  - `struct TuiSize { rows: i64, cols: i64 }`
  - Key constants: KEY_UP(256), KEY_DOWN(257), KEY_LEFT(258), KEY_RIGHT(259),
    KEY_ENTER(10), KEY_SPACE(32), KEY_ESC(27), KEY_TAB(9), KEY_BACKSPACE(127)
  - `fn tui_event_is_key(e: &TuiEvent, k: i64) bool`
  - `fn tui_event_key_char(e: &TuiEvent) i64` — get ASCII char
  - Ncurses key mapping: KEY_UP→256, KEY_DOWN→257, etc.
- **LOC target:** ~200
- **Deps:** T1

### T3 — Render buffer + Text/Box primitives
- `bootstrap/stage2/src/stdlib/tui/buffer.vl`
  - `struct TuiCell { ch: i64, attr: i64 }` — single terminal cell
  - `struct TuiBuffer { cells: &[TuiCell], width: i64, height: i64 }`
  - `fn tui_buffer_new(w: i64, h: i64) TuiBuffer`
  - `fn tui_buffer_set(buf: &mut TuiBuffer, row: i64, col: i64, ch: i64, attr: i64) void`
  - `fn tui_buffer_write_str(buf: &mut TuiBuffer, row: i64, col: i64, s: string, attr: i64) void`
  - `fn tui_buffer_draw_box(buf: &mut TuiBuffer, r: i64, c: i64, h: i64, w: i64, style: i64) void`
  - `fn tui_buffer_flush(buf: &TuiBuffer) void` — diff against prev + write changes
- `bootstrap/stage2/src/stdlib/tui/text.vl`
  - `fn tui_draw_text(buf: &mut TuiBuffer, row: i64, col: i64, s: string, max_w: i64) void`
  - `fn tui_draw_hline(buf: &mut TuiBuffer, row: i64, col: i64, w: i64, ch: i64) void`
  - `fn tui_draw_vline(buf: &mut TuiBuffer, row: i64, col: i64, h: i64, ch: i64) void`
- **LOC target:** ~350
- **Deps:** T1, T2

### T4 — Menu + List + Dialog widgets
- `bootstrap/stage2/src/stdlib/tui/menu.vl`
  - `struct TuiMenuItem { label: string, desc: string, kind: i64, enabled: bool }`
  - `struct TuiMenu { items: List<TuiMenuItem>, cursor: i64, scroll_offset: i64, title: string }`
  - `fn tui_menu_new(title: string) TuiMenu`
  - `fn tui_menu_add_item(m: &mut TuiMenu, label: string, desc: string, kind: i64) void`
  - `fn tui_menu_render(m: &TuiMenu, buf: &mut TuiBuffer, area: TuiRect) void`
  - `fn tui_menu_handle_event(m: &mut TuiMenu, e: &TuiEvent) i64` — returns selected idx or -1
- `bootstrap/stage2/src/stdlib/tui/dialog.vl`
  - `struct TuiDialog { title: string, message: string, buttons: List<string>, selected: i64 }`
  - `fn tui_dialog_confirm(title: string, msg: string) bool`
  - `fn tui_dialog_select(title: string, options: &List<string>) i64`
  - `fn tui_dialog_input(title: string, prompt: string) string`
- `struct TuiRect { row: i64, col: i64, height: i64, width: i64 }`
- **LOC target:** ~350
- **Deps:** T2, T3

### T5 — App event loop
- `bootstrap/stage2/src/stdlib/tui/app.vl`
  - `struct TuiApp { running: bool, buffer: TuiBuffer, prev_buffer: TuiBuffer }`
  - `fn tui_app_new() TuiApp`
  - `fn tui_app_run(app: &mut TuiApp) void` — init backend, loop { render, event, dispatch }
  - `fn tui_app_quit(app: &mut TuiApp) void`
  - `fn tui_app_request_redraw(app: &mut TuiApp) void`
  - Handles resize events (re-allocate buffers)
  - Panic-safe shutdown (atexit hook to restore terminal)
- **LOC target:** ~250
- **Deps:** T1, T2, T3

### T6 — ANSI fallback backend
- `bootstrap/stage2/src/stdlib/tui/backend_ansi.vl`
  - Implements same `tui_backend_*` interface using raw ANSI escape codes
  - Port logic from existing `tui_helpers.ll` into Vela
  - Uses `stty raw -echo` for terminal mode (same as current)
  - Arrow key decoding from ESC sequences
  - Terminal size via `ioctl(TIOCGWINSZ)` or env LINES/COLUMNS
- Default backend (no config tag needed)
- **LOC target:** ~300
- **Deps:** T1, T2 (uses same trait interface)

### T7 — Menuconfig widget (the kconfig-like dialog)
- `bootstrap/stage2/src/stdlib/tui/menuconfig.vl`
  - `struct MenuConfigNode { label: string, desc: string, help: string, kind: i64, children: List<MenuConfigNode>, value: i64 }`
  - `struct MenuConfig { root: MenuConfigNode, path: List<i64>, cursor: i64 }`
  - kinds: BOOL_TOGGLE, TRISTATE (y/m/n), STRING_INPUT, SUBMENU, CHOICE
  - Tree navigation: Enter = descend into submenu, Esc/Left = go up
  - Help pane: bottom 1/3 shows help text for highlighted item
  - Search: '/' activates search across all labels
  - `fn tui_menuconfig_run(root: &MenuConfigNode) MenuConfigResult`
  - Status bar: current path breadcrumb + key hints
- **LOC target:** ~400
- **Deps:** T3, T4, T5

### T8 — Port configure + integration tests
- Rewrite `tools/configure/configure_tui.vl` to use `std.tui` widgets
- Replace `tui_helpers.ll` calls with backend abstraction
- Keep `configure_cli.vl` unchanged (feature scan + save logic)
- Tests (t790–t797):
  - t790: TuiBuffer cell manipulation
  - t791: TuiEvent key mapping
  - t792: TuiMenu render + navigation
  - t793: TuiDialog confirm flow
  - t794: MenuConfig tree traversal
  - t795: ANSI backend escape output
  - t796: Config tag backend selection
  - t797: End-to-end configure with mock input
- **LOC target:** ~300
- **Deps:** T5, T6, T7

## File layout

```
bootstrap/stage2/src/stdlib/tui/
├── backend.vl          (trait interface)
├── backend_ncurses.vl  (ncurses FFI impl)
├── backend_ansi.vl     (ANSI escape impl)
├── event.vl            (event types + key constants)
├── buffer.vl           (render buffer + cell)
├── text.vl             (text/box drawing)
├── menu.vl             (list/menu widget)
├── dialog.vl           (modal dialogs)
├── menuconfig.vl       (kconfig-style tree)
└── app.vl              (event loop)
bootstrap/stage2/runtime/
└── ncurses_ffi.ll      (LLVM IR ncurses bindings)
```

## Dependencies & Config Tags

```toml
# vela.mod (project using the TUI)
[deps]
@vela/std = "*"

# .velaconfig
[features]
tui_ncurses = false   # default: use ANSI backend
```

At link time: if `tui_ncurses` is enabled, link `-lncurses`.
Otherwise, the ANSI backend has zero external deps.

## Notes
- ncurses provides: proper terminal capability detection (terminfo), mouse
  support, window layering (panels), wide-char support, proper resize handling
- ANSI backend is simpler but more fragile (assumes VT100-compatible terminal)
- Both backends produce identical widget API — application code is backend-agnostic
- Testing: buffer-based rendering is 100% testable without a terminal (just
  inspect buffer cells). Only backend_ansi and backend_ncurses need a real TTY.

## Files to touch
| File | Phase |
|---|---|
| bootstrap/stage2/src/runtime/security/violation.vl (new) | 5a |
| bootstrap/stage2/src/runtime/security/install.vl | 5a |
| bootstrap/stage2/src/parser/decl_sandbox.vl OR decl_capabilities.vl (new) | 5b |
| bootstrap/stage2/src/parser/decl.vl | 5b |
| bootstrap/stage2/src/checker/decl.vl | 5c |
| bootstrap/stage2/src/codegen/expr_calls.vl | 5d |
| bootstrap/tests/stage2/t613–t617 | 5e |
| bootstrap/tests/BUILD.bazel | 5e |

## Constraints
- Subset 1 (velac2_seed compatible)
- Per-file LOC: target 500, hard 700
- Dual-review every phase before commit
- macOS native + Linux ARM64 Docker for 5d/5e
- Parser must avoid `@` in error messages (cross-module injector quirk)

## Out of scope
- Argument-level filtering (mmap PROT_EXEC etc.) — DEC-038 future work
- Library syscall profile DB warnings — separate task
- on_violation: "log_and_kill" — only "trap" and "kill" for now
