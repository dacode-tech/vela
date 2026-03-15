; hash/hash_shims.ll — stage1-safe hash helpers

; target datalayout removed — LLC infers from host target

define i64 @hash_string(i64 %s) {
entry:
    %h = add i64 %s, 14695981039346656037
    ret i64 %h
}

define i64 @hash_u64(i64 %v) {
entry:
    %h = add i64 %v, 1099511628211
    ret i64 %h
}

define i64 @hash_i64(i64 %v) {
entry:
    %h = add i64 %v, 1099511628211
    ret i64 %h
}

define i64 @hash_bytes(i64 %data) {
entry:
    %h = add i64 %data, 14695981039346656037
    ret i64 %h
}
