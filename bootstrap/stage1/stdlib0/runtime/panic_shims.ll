; runtime/panic_shims.ll — Minimal panic handlers for strict bootstrap.

declare void @abort()

define void @__vela_panic(ptr %msg_ptr, i64 %msg_len) noreturn {
entry:
  call void @abort()
  unreachable
}

define void @__vela_panic_bounds(i64 %index, i64 %length) noreturn {
entry:
  call void @abort()
  unreachable
}

define void @__vela_panic_overflow() noreturn {
entry:
  call void @abort()
  unreachable
}

define void @__vela_panic_unreachable() noreturn {
entry:
  call void @abort()
  unreachable
}

define void @__vela_panic_assert() noreturn {
entry:
  call void @abort()
  unreachable
}
