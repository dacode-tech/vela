define i64 @user() {
entry:
  %r = call i64 @dup(i64 1)
  %v = call i64 @Q.__field_get_a(i64 %r)
  ret i64 %v
}
