; runtime/enum_codec_shims.ll — decode packed enum payload/tag values

target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"

define i64 @__decl_tag(i64 %d) {
entry:
  %tag = and i64 %d, 255
  ret i64 %tag
}

define i64 @__decl_payload(i64 %d) {
entry:
  %p = lshr i64 %d, 8
  ret i64 %p
}

define i64 @__as_fndecl(i64 %raw) {
entry:
  ret i64 %raw
}

define i64 @__as_structdecl(i64 %raw) {
entry:
  ret i64 %raw
}

define i64 @__as_impldecl(i64 %raw) {
entry:
  ret i64 %raw
}

define i64 @__struct_methods(i64 %raw) {
entry:
  ret i64 0
}

define i64 @__impl_methods(i64 %raw) {
entry:
  ret i64 0
}
