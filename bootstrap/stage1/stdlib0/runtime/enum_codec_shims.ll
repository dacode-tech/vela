; runtime/enum_codec_shims.ll — decode packed enum payload/tag values

target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"

%FnDecl = type { i1, i64, ptr, i64, i64, i64, i64, i1, i64, i64, i64 }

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

define ptr @__fndecl_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FnDecl, ptr %ptr, i32 0, i32 2
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__fndecl_params(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FnDecl, ptr %ptr, i32 0, i32 4
  %v = load i64, ptr %gep
  ret i64 %v
}

define i1 @__fndecl_has_body(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FnDecl, ptr %ptr, i32 0, i32 7
  %v = load i1, ptr %gep
  ret i1 %v
}

define i64 @__fndecl_body_block(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FnDecl, ptr %ptr, i32 0, i32 8
  %v = load i64, ptr %gep
  ret i64 %v
}
