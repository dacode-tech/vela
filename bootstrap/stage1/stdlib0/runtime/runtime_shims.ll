; runtime/runtime_shims.ll — stage1 bootstrap runtime entry shims

; target datalayout removed — LLC infers from host target

@__global_arena = global i64 0
@__runtime_initialized = global i1 0

declare void @__vela_store_args(i32, ptr)

define weak void @__vela_user_main() {
entry:
  ret void
}

define void @__vela_runtime_init(i32 %argc, ptr %argv) {
entry:
  call void @__vela_store_args(i32 %argc, ptr %argv)
  ret void
}

define void @__vela_runtime_shutdown() {
entry:
  ret void
}

define i32 @__vela_bootstrap_main(i32 %argc, ptr %argv) {
entry:
  call void @__vela_runtime_init(i32 %argc, ptr %argv)
  call void @__vela_user_main()
  call void @__vela_runtime_shutdown()
  ret i32 0
}

define ptr @global_arena() {
entry:
  ret ptr null
}

define weak i64 @set(i64 %self, i64 %a, i64 %b) {
entry:
  ret i64 0
}

define weak i64 @get(i64 %self, i64 %a) {
entry:
  ret i64 0
}

define weak i64 @push(i64 %self, i64 %a) {
entry:
  ret i64 0
}

define weak i64 @len(i64 %self) {
entry:
  ret i64 0
}
