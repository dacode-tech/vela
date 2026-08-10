define i64 @user() {
entry:
  %r = call i64 @compute_gen_kill()
  %v = call i64 @Wrong.__field_get_gen(i64 %r)
  ret i64 %v
}
