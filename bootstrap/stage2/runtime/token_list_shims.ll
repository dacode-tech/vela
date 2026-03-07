; runtime/token_list_shims.ll — minimal token list helpers needed by parser/expr.vl

declare i64 @List.__index(i64, i64)
declare i64 @List.len(i64)
declare i64 @Token.__field_get_kind(i64)

define i64 @__list_token_kind_at(i64 %tokens, i64 %i) {
entry:
  %tok = call i64 @List.__index(i64 %tokens, i64 %i)
  %kind = call i64 @Token.__field_get_kind(i64 %tok)
  ret i64 %kind
}

define i64 @__token_list_len(i64 %tokens) {
entry:
  %len = call i64 @List.len(i64 %tokens)
  ret i64 %len
}
