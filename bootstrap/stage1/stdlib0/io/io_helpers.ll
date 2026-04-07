; io/io_helpers.ll — newline writer for io.vl (velac0 doesn't process \n escapes)

@.io_newline = private unnamed_addr constant [1 x i8] c"\0A"

declare i64 @write(i32, ptr, i64)

define void @__io_write_newline(i64 %fd_i64) {
entry:
  %fd = trunc i64 %fd_i64 to i32
  call i64 @write(i32 %fd, ptr @.io_newline, i64 1)
  ret void
}
