; fmt_helpers.ll — String helpers for vela fmt
; velac2 doesn't process escape sequences in string literals,
; so "\n" compiles to literal backslash-n. These helpers provide
; real control characters.

@.newline_str = private constant [2 x i8] c"\0A\00"

define i64 @fmt_newline_str() {
  ret i64 ptrtoint (ptr @.newline_str to i64)
}
