; `i64_to_u64_bits` returns u64, not MarshalArg, so reading a field of its
; result through Other's accessor is not a wrong-getter finding.
define i64 @user() {
entry:
  %r = call i64 @i64_to_u64_bits(i64 7)
  %v = call i64 @Other.__field_get_value(i64 %r)
  ret i64 %v
}
