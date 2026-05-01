; fs_helpers_stub.ll -- Sentinel stub for unsupported platforms.
;
; Selected by Bazel when neither :darwin nor :linux_(aarch64|x86_64)
; matches the current target. All five platform-specific symbols return
; an error sentinel (-1) so any caller that walks fs_stat / fs_dir_exists
; / fs_walk gracefully reports failure rather than crashing on a missing
; symbol at link time or reading a bogus struct stat layout.

define i64 @fs_stat_size(ptr %path) {
  ret i64 -1
}

define i64 @fs_stat_mode(ptr %path) {
  ret i64 -1
}

define i64 @fs_stat_kind(ptr %path) {
  ret i64 -1
}

; -1 = error. Callers treat -1 as "errno set" and surface a generic IO
; error (mapped via fs_errno() which returns 0 here, yielding code=7).
define i64 @fs_readdir_name(i64 %dir) {
  ret i64 -1
}

define i64 @fs_errno() {
  ret i64 0
}
