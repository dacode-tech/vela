; link_shims.ll -- tiny libc shims for velac2 linker dispatch.

declare i32 @system(ptr)

define i32 @__libc_system(i64 %cmd) {
entry:
  %cmd_ptr = inttoptr i64 %cmd to ptr
  %rc = call i32 @system(ptr %cmd_ptr)
  ret i32 %rc
}
