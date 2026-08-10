define i64 @user(i64 %h) {
entry:
  %r = call i64 @Holder.produce(i64 %h)
  %v = call i64 @Holder.__field_get_n(i64 %r)
  ret i64 %v
}
