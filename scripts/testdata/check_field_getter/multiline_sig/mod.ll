define i64 @user() {
entry:
  %r = call i64 @build_wide(i64 1, i64 2)
  %v = call i64 @Narrow.__field_get_a(i64 %r)
  ret i64 %v
}
