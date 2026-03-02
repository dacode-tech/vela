; runtime/option_result.ll — Option and Result enum variant tag accessors
; Option<T> = None(0) | Some(1)
; Result<T,E> = Ok(0) | Err(1)
; Tag encoding: value = (payload << 8) | tag

target triple = "arm64-apple-macosx14.0.0"

define i64 @Option.None() {
entry:
  ret i64 0
}

define i64 @Option.Some() {
entry:
  ret i64 1
}

define i64 @Result.Ok() {
entry:
  ret i64 0
}

define i64 @Result.Err() {
entry:
  ret i64 1
}
