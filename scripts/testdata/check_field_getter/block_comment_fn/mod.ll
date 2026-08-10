; @mk has no visible declaration at all once the comment is masked, so the
; callee's return type is unknown and the site is skipped, not flagged.
define i64 @user() {
entry:
  %r = call i64 @mk(i64 1)
  %v = call i64 @A.__field_get_x(i64 %r)
  ret i64 %v
}
