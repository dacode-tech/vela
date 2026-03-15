; mem/arena_shims.ll — stage1 bootstrap Arena implementation

; target datalayout removed — LLC infers from host target

%Arena = type { i64 }

declare ptr @malloc(i64)
declare i64 @page_alloc(i64)

define i64 @Arena.empty() {
entry:
  %p = call ptr @malloc(i64 8)
  %m = getelementptr %Arena, ptr %p, i32 0, i32 0
  store i64 0, ptr %m
  %r = ptrtoint ptr %p to i64
  ret i64 %r
}

define i64 @Arena.create() {
entry:
  %p = call ptr @malloc(i64 8)
  %m = getelementptr %Arena, ptr %p, i32 0, i32 0
  store i64 262144, ptr %m
  %r = ptrtoint ptr %p to i64
  ret i64 %r
}

define i64 @Arena.create_with_size(i64 %chunk_size) {
entry:
  %p = call ptr @malloc(i64 8)
  %m = getelementptr %Arena, ptr %p, i32 0, i32 0
  store i64 %chunk_size, ptr %m
  %r = ptrtoint ptr %p to i64
  ret i64 %r
}

define ptr @Arena.alloc(ptr %self, i64 %size, i64 %align) {
entry:
  %x = call i64 @page_alloc(i64 %size)
  %p = inttoptr i64 %x to ptr
  ret ptr %p
}

define ptr @Arena.alloc_zeroed(ptr %self, i64 %size, i64 %align) {
entry:
  %x = call i64 @page_alloc(i64 %size)
  %p = inttoptr i64 %x to ptr
  ret ptr %p
}

define void @Arena.destroy(ptr %self) {
entry:
  ret void
}

define i64 @Arena.bytes_allocated(ptr %self) {
entry:
  ret i64 0
}

define i64 @Arena.chunk_count(ptr %self) {
entry:
  ret i64 0
}

define i64 @Arena.__field_get_marker(i64 %self) {
entry:
  %p = inttoptr i64 %self to ptr
  %m = getelementptr %Arena, ptr %p, i32 0, i32 0
  %v = load i64, ptr %m
  ret i64 %v
}

define void @Arena.__field_set_marker(i64 %self, i64 %val) {
entry:
  %p = inttoptr i64 %self to ptr
  %m = getelementptr %Arena, ptr %p, i32 0, i32 0
  store i64 %val, ptr %m
  ret void
}
