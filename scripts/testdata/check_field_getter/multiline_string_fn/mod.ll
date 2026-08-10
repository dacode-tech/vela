; @produce returns Real, and the read below uses Real's own getter, so this is
; correct and must NOT be flagged. It must also be *compared*, not skipped: if
; the quoted `fn produce(x: u64) Decoy` inside the multi-line string is treated
; as a real declaration, the bare name resolves to two return types and the site
; is dropped as overloaded.
define i64 @user() {
entry:
  %r = call i64 @produce(i64 1)
  %v = call i64 @Real.__field_get_a(i64 %r)
  ret i64 %v
}
