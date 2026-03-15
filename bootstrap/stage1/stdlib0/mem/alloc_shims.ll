; mem/alloc_shims.ll — stage1-safe alloc wrappers

; target datalayout removed — LLC infers from host target

declare ptr @__vela_page_alloc(i64)
declare void @__vela_page_free(ptr, i64)
declare i64 @__vela_page_size()

define i64 @page_alloc(i64 %size) {
entry:
    %p = call ptr @__vela_page_alloc(i64 %size)
    %v = ptrtoint ptr %p to i64
    ret i64 %v
}

define i64 @page_free(i64 %ptr, i64 %size) {
entry:
    %p = inttoptr i64 %ptr to ptr
    call void @__vela_page_free(ptr %p, i64 %size)
    ret i64 0
}

define i64 @page_size() {
entry:
    %s = call i64 @__vela_page_size()
    ret i64 %s
}
